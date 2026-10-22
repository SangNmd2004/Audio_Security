"""Synthetic file/UART fixtures only; never treated as board capture evidence."""
from pathlib import Path
import json, subprocess, sys, tempfile, wave, zlib
ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'build/security/audio_verifier_tests'; OUT.mkdir(parents=True,exist_ok=True)
with tempfile.TemporaryDirectory(dir=OUT) as folder:
    folder=Path(folder); inp=folder/'input.wav'; out=folder/'LB0001.WAV'; log=folder/'synthetic_uart.txt'
    with wave.open(str(ROOT/'Measure/input.wav')) as w:
        data=w.readframes(1027)
    with wave.open(str(inp),'wb') as w:
        w.setparams((1,2,48000,0,'NONE','not compressed')); w.writeframes(data)
    out.write_bytes((ROOT/'build/security/audio_rekey_sim/recovered.wav').read_bytes())
    with wave.open(str(out)) as w: decoded=w.readframes(1027)
    record=f'SDLOOP_V1 COMPLETE samples=1027 rate=48000 rekeys=4 input_crc32={zlib.crc32(data):08x} output_crc32={zlib.crc32(decoded):08x} clips=0 file=0:/LB0001.WAV\n'
    log.write_text(record)
    command=[sys.executable,str(ROOT/'scripts/verify_sd_loopback.py'),'--input',str(inp),'--output',str(out),'--log',str(log),'--report',str(OUT/'fixture_report.json')]
    p=subprocess.run(command,text=True,capture_output=True); assert p.returncode==0,p.stderr
    assert json.loads((OUT/'fixture_report.json').read_text())['status']=='PASS'
    log.write_text(record.replace('rekeys=4','rekeys=0'))
    assert subprocess.run(command,capture_output=True).returncode!=0
    log.write_text(record.replace(f'{zlib.crc32(decoded):08x}','00000000'))
    assert subprocess.run(command,capture_output=True).returncode!=0
    log.write_text(record)
    bad=bytearray(out.read_bytes()); bad[46]^=1;out.write_bytes(bad)
    assert subprocess.run(command,capture_output=True).returncode!=0
(OUT/'results.json').write_text(json.dumps({'status':'PASS','scope':'synthetic fixtures, real RTL output file; not board evidence','cases':4},indent=2))
print('AUDIO_VERIFIER_PASS: exact reference and CRC; rejects no-rekey/bad-CRC/altered-audio fixtures')
