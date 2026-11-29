"""Read/copy only from SD; compare every PCM sample against the frozen model."""
import argparse,ctypes,hashlib,json,shutil,sys,wave
from pathlib import Path
import numpy as np

ROOT=Path(__file__).resolve().parents[2];OUT=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT/'scripts'))
from audio_reference import model_pcm


def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()


def main():
    a=argparse.ArgumentParser();a.add_argument('--drive');args=a.parse_args()
    summary=json.loads((OUT/'summary.json').read_text());protocol=json.loads((OUT/'protocol.json').read_text())
    assert summary['status']=='PILOT_COMPLETE_PC_WAV_PENDING'
    assert json.loads((OUT/'port_release.json').read_text())['last_confirmed_quiesced'] is True
    names=[r['published_file'].split('/')[-1] for r in summary['attempts']]
    roots=[Path(args.drive)] if args.drive else [Path(f'{chr(65+i)}:/') for i in range(26) if ctypes.windll.kernel32.GetLogicalDrives()&(1<<i)]
    candidates=[]
    for root in roots:
        try:
            if all((root/n).is_file() for n in names):candidates.append(root)
        except OSError:pass
    if len(candidates)!=1:
        print('WAITING_FOR_SD: expected7 campaign WAVs on exactly one drive');return 2
    card=candidates[0];backup=OUT/'card_wavs'
    backup.mkdir(exist_ok=True)
    source=Path(protocol['input']);assert sha(source)==protocol['input_sha256']
    with wave.open(str(source),'rb') as w:expected=model_pcm(np.frombuffer(w.readframes(w.getnframes()),dtype='<i2'))
    records=[]
    for name in names:
        src=card/name;dst=backup/name;before=sha(src)
        if dst.exists():assert sha(dst)==before,'Existing backup differs; do not overwrite'
        else:shutil.copy2(src,dst)
        assert sha(dst)==sha(src)==before,'Unstable SD read/copy'
        with wave.open(str(dst),'rb') as w:
            meta=(w.getnchannels(),w.getsampwidth(),w.getframerate(),w.getnframes())
            assert meta==(1,2,48000,len(expected)),(name,meta)
            pcm=np.frombuffer(w.readframes(w.getnframes()),dtype='<i2')
        bad=int(np.count_nonzero(pcm!=expected))
        records.append({'file':name,'sha256':before,'samples':len(pcm),'mismatches':bad,'status':'EXACT_PCM_PASS' if bad==0 else 'FAIL'})
        (OUT/'pc_wav_comparison.json').write_text(json.dumps({'status':'RUNNING','source_drive':str(card),'files':records},indent=2))
        assert bad==0,(name,bad)
        print('EXACT_PCM_PASS',name,'samples=',len(pcm),flush=True)
    (OUT/'pc_wav_comparison.json').write_text(json.dumps({'status':'ALL_PCM_PASS','source_drive':str(card),'files':records,'SD_modified':False},indent=2))
    print('ALL7_PCM_PASS; SD unchanged')
    return 0


if __name__=='__main__':sys.exit(main())
