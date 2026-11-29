"""Exercise real SD workflow C against a host FatFs shim and delayed DMA mock."""
from pathlib import Path
import json, os, re, shutil, struct, subprocess, tempfile, wave, zlib
ROOT=Path(__file__).resolve().parents[1]
OUT=ROOT/'build/security/sd_audio_tests'; OUT.mkdir(parents=True,exist_ok=True)
exe=OUT/'sd_mock.exe'
subprocess.run(['gcc','-std=c11','-Wall','-Wextra','-Werror','-O2','-I'+str(ROOT/'tests/sd_stubs'),'-I'+str(ROOT), '-I'+str(ROOT/'firmware/include'), '-I'+str(ROOT/'firmware/src'),
                str(ROOT/'firmware/src/audio_sd_loopback.c'),str(ROOT/'tests/sd_file_mock.c'),'-o',str(exe)],check=True)
count=0
def execute(content,mode=0,success=True,existing=False):
    global count
    with tempfile.TemporaryDirectory(dir=OUT) as temp:
        temp=Path(temp); (temp/'input.wav').write_bytes(content)
        if existing:
            (temp/'LB0001.WAV').write_bytes(b'preserved')
            (temp/'LB0002.TMP').write_bytes(b'partial-preserved')
        p=subprocess.run([str(exe),str(mode)],cwd=temp,text=True,capture_output=True)
        assert (p.returncode==0)==success,p.stdout+p.stderr
        files=[f for f in temp.glob('LB*.WAV') if f.read_bytes()!=b'preserved']
        if success:
            assert len(files)==1,p.stdout
            with wave.open(str(temp/'input.wav')) as inp,wave.open(str(files[0])) as out:
                expected=inp.readframes(inp.getnframes()); actual=out.readframes(out.getnframes())
                assert (inp.getnframes(),inp.getframerate(),inp.getnchannels())==(out.getnframes(),out.getframerate(),out.getnchannels())
                assert actual==expected,'Chunk, pause, tail or signed scaling corrupted PCM in file workflow'
                match=re.search(r'output_crc32=([0-9a-f]+)',p.stdout)
                assert match and int(match[1],16)==zlib.crc32(actual)
        else:
            assert not files,'Failure published a completed WAV'
            assert 'SDLOOP_V1 COMPLETE' not in p.stdout
        assert (temp/'input.wav').read_bytes()==content
        if existing:
            assert (temp/'LB0001.WAV').read_bytes()==b'preserved'
            assert (temp/'LB0002.TMP').read_bytes()==b'partial-preserved'
        (OUT/f'case_{count:02}.log').write_text(p.stdout+p.stderr)
        count+=1
def wav_bytes(n,rate=48000):
    pcm=struct.pack('<'+'h'*n,*[((i*131)%65536)-32768 for i in range(n)])
    return b'RIFF'+struct.pack('<I',36+len(pcm))+b'WAVEfmt '+struct.pack('<IHHIIHH',16,1,1,rate,rate*2,2,16)+b'data'+struct.pack('<I',len(pcm))+pcm
for n in [1,31,32,32740,32768,32781,65536,65537]: execute(wav_bytes(n),existing=n==32781)
execute((ROOT/'Measure/input.wav').read_bytes())
# Odd ancillary RIFF chunks, extra metadata and arbitrary sample rates are kept safe.
data=wav_bytes(33,16000); odd=data[:12]+b'JUNK'+struct.pack('<I',1)+b'x\0'+data[12:]
odd=odd[:4]+struct.pack('<I',len(odd)-8)+odd[8:]; execute(odd)
for mode in range(1,8): execute(wav_bytes(32781),mode,False)
execute(wav_bytes(31)[:-1],success=False)
execute(wav_bytes(0),success=False)
bad=bytearray(wav_bytes(33));bad[22]=2;execute(bad,success=False)
bad=bytearray(wav_bytes(33));bad[40:44]=struct.pack('<I',65);execute(bad,success=False)
(OUT/'results.json').write_text(json.dumps({'status':'PASS','cases':count,
    'scope':'Real WAV/SD C workflow, host files and delayed DMA mock; separate real-RTL audio test required'},indent=2))
print(f'SD_AUDIO_PASS: {count} cases, exact counts/tail/readback/CRC, short I/O/DMA/rekey failures, malformed WAV, preserves existing files')
