"""Program a verified SG bundle and capture one bounded streaming test on COM3."""
import argparse
import datetime
import hashlib
import json
import re
import subprocess
import time
import uuid
import wave
import zlib
from pathlib import Path

import numpy as np
import serial
from audio_reference import model_pcm
from run_rekey_v3_board import Console, verify_artifacts
from run_streaming_board import loader, parse_stream_output, XSCT, PROMPT

ROOT = Path(__file__).resolve().parents[1]


def failure_details(text):
    r = {}
    m = re.search(r'STREAM_V1 FAIL phase=(\d+) auth_err=(\d+) quiesced=(\d+) files_closed=(\d+)',text)
    if m:
        r.update(fail_phase=int(m[1]),auth_err=int(m[2]),board_quiesced=m[3]=='1',files_closed=m[4]=='1')
    mount = re.search(r'FatFS mount failed: (\d+)',text)
    if mount:
        r['fatfs_mount_error'] = int(mount[1])
    return r


def validate(r, e, rekeys):
    for key in ('samples','sample_rate','input_crc32','output_crc32'):
        if r[key] != e[key]:
            raise ValueError('Reference mismatch: '+key)
    blocks = (r['samples'] + 64 + 4095)//4096
    if (r['kem_calls'] != 1 or r['blocks'] != blocks or r['rekeys'] != rekeys or
            r['auth_ok'] != blocks*128 or r['last_seq'] != blocks*128-1 or r['auth_err']):
        raise ValueError('KEM/block/frame/sequence/MAC/rekey accounting mismatch')
    events = r['rekey_events']
    if len(events) != rekeys:
        raise ValueError('Incomplete in-flight rekeys')
    for i, event in enumerate(events):
        if (event['epoch'] != i+2 or event['arm_busy'] != 3 or event['switch_busy'] != 3 or
                not 0 <= event['observed_slot']-event['target'] <= 1 or
                (i and event['target'] != events[0]['target']+16*i)):
            raise ValueError('Rekey epoch/slot/in-flight failure')


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--bundle',type=Path,required=True)
    p.add_argument('--input',type=Path,default=ROOT/'Measure/input.wav')
    p.add_argument('--port',default='COM3')
    p.add_argument('--rekeys',type=int,choices=[0,3],default=0)
    p.add_argument('--negative-control',action='store_true')
    args = p.parse_args()
    bundle = verify_artifacts(args.bundle)
    if not bundle.get('sg') or not bundle.get('stream'):
        raise ValueError('Verified SG streaming firmware required')
    with wave.open(str(args.input),'rb') as w:
        if w.getnchannels()!=1 or w.getsampwidth()!=2:
            raise ValueError('PCM16 mono input required')
        expected = dict(samples=w.getnframes(),sample_rate=w.getframerate())
        raw = w.readframes(w.getnframes())
    expected['input_crc32'] = f'{zlib.crc32(raw):08x}'
    pcm = model_pcm(np.frombuffer(raw,dtype='<i2')).tobytes()
    expected['output_crc32'] = f'{zlib.crc32(pcm):08x}'
    stamp = datetime.datetime.now().strftime('%Y%m%d_%H%M%S')+'_'+uuid.uuid4().hex[:8]
    out = ROOT/'build/security/rekey_v3_board_runs'/('hardened_'+stamp)
    out.mkdir(parents=True)
    (out/'manifest.json').write_text(json.dumps(bundle,indent=2))
    script = loader(out,bundle)
    result = dict(status='FAIL',bundle=str(args.bundle.resolve()),expected=expected,
                  input_sha256=hashlib.sha256(args.input.read_bytes()).hexdigest(),board_quiesced=False)
    process = None
    try:
        with serial.Serial(args.port,115200,timeout=.1) as port, (out/'uart.txt').open('wb') as log, (out/'program.txt').open('w') as tool:
            port.reset_input_buffer()
            con = Console(port,log)
            process = subprocess.Popen([XSCT,str(script)],stdout=tool,stderr=subprocess.STDOUT,cwd=ROOT)
            print('Programming; waiting for UART...',flush=True)
            con.wait(PROMPT,0,90)
            if process.wait(timeout=20):
                raise RuntimeError('Programmer failed')
            mark = con.command('6\r\n')
            con.wait('SESSION_READY',mark,30)
            con.wait(PROMPT,mark,15)
            command = 'X' if args.negative_control else 'K' if args.rekeys else 'T'
            print('Running streaming '+command,flush=True)
            mark = con.command(command+'\r\n')
            con.wait(r'STREAM_V1 (COMPLETE|FAIL)',mark,90)
            con.wait(PROMPT,mark,15)
            diag_mark = con.command('D\r\n')
            con.wait(PROMPT,diag_mark,15)
            text = con.text
            result.update(failure_details(text))
            if 'STREAM_V1 FAIL' in text and not args.negative_control:
                raise ValueError('Firmware stream failure: '+json.dumps(failure_details(text)))
            report = parse_stream_output(text,args.negative_control)
            if args.negative_control:
                if not re.search(r'STREAM_V1 FAIL[^\r\n]*quiesced=1 files_closed=1',text) or 'STREAM_V1 COMPLETE' in text:
                    raise ValueError('Abort cleanup/quiesce not confirmed')
            else:
                if 'STREAM_V1 FAIL' in text:
                    raise ValueError('Failure record in completed stream')
                validate(report,expected,args.rekeys)
                states = re.findall(r'KEM_CALLS=(\d+) SW_EPOCH=(\d+) TX_EPOCH=(\d+) RX_EPOCH=(\d+)',text[diag_mark:])
                counters = re.findall(r'TX_STATUS=([0-9a-f]+) RX_STATUS=([0-9a-f]+)',text[diag_mark:],re.I)
                if not states or tuple(map(int,states[-1])) != (1,args.rekeys+1,args.rekeys+1,args.rekeys+1):
                    raise ValueError('Final epoch/KEM mismatch')
                if not counters or any(int(s,16)&7 != 1 for s in counters[-1]):
                    raise ValueError('Final crypto pending/fatal/invalid')
            result.update(report,board_quiesced=True,model_crc_match=not args.negative_control)
            result['pcm_verification'] = 'board readback CRC vs independent model; PC WAV comparison pending'
    except Exception as exc:
        result.update(status='FAIL',error=repr(exc))
        raise
    finally:
        (out/'result.json').write_text(json.dumps(result,indent=2),encoding='utf-8')
        print('Receipt: '+str(out/'result.json'),flush=True)
        if process and process.poll() is None:
            try:
                process.wait(timeout=5)
            except subprocess.TimeoutExpired:
                process.terminate()


if __name__ == '__main__':
    main()
