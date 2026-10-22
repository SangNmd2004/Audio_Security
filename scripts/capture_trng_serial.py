"""Capture physical serial directly to disk; no terminal scrollback limit.
Close PuTTY/Vitis Serial Terminal before opening the same COM port.
The board must be running the menu firmware; --start sends menu selection 9.
"""
import argparse
from pathlib import Path
import time
from datetime import datetime
import os
import re
import serial
from decode_trng_capture import decode
from decode_trng_restart import decode_restart

class MenuTrigger:
    """Detect prompts even when split across reads and lacking a newline."""
    def __init__(self,restart):
        self.prompt=rb'Select \(1-9/R(?:/D)?(?:/S/B)?\):' if restart else rb'Select \(1-9(?:/R(?:/D)?(?:/S/B)?)?\):'
        self.tail=b'';self.sent=False
    def feed(self,chunk):
        self.tail=(self.tail+chunk)[-256:]
        if not self.sent and re.search(self.prompt,self.tail):
            self.sent=True;return True
        return False

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument('--port',default='COM3')
    p.add_argument('--baud',type=int,default=115200)
    p.add_argument('--output',type=Path,default=Path('uart_com3.txt'))
    p.add_argument('--samples-output',type=Path,default=Path('raw_samples.bin'))
    p.add_argument('--timeout',type=float,default=240)
    p.add_argument('--start',action='store_true',help='Send 9 once after opening the port')
    p.add_argument('--restart',action='store_true',help='Capture restart menu R instead of menu9')
    p.add_argument('--wait-menu',action='store_true',help='With --start, send only after UART menu prompt appears')
    p.add_argument('--new-session',action='store_true',help='Generate unique log/sample paths under build/security/captures')
    args=p.parse_args()
    if args.new_session:
        folder=Path(__file__).resolve().parents[1]/'build/security/captures'
        stamp=datetime.now().strftime('%Y%m%d_%H%M%S_%f')+f'_{os.getpid()}'
        name=('restart_' if args.restart else 'raw_')+stamp
        args.output=folder/(name+'.txt')
        args.samples_output=folder/(name+'.bin')
    if args.wait_menu and not args.start:p.error('--wait-menu requires --start')
    trigger=MenuTrigger(args.restart)
    prefix=b'TRNGRESTART_V1' if args.restart else b'TRNGRAW_V1'
    if args.output.exists() and args.output.stat().st_size:
        p.error('Output already contains data; choose a new --output path.')
    if args.samples_output.exists():
        p.error('Samples output exists; choose a new --samples-output path.')
    args.output.parent.mkdir(parents=True,exist_ok=True)
    # Keep modem control inactive; no board reset or FPGA programming.
    link=serial.Serial(port=None,baudrate=args.baud,timeout=0.2,write_timeout=2,
                       bytesize=8,parity='N',stopbits=1,xonxoff=False,rtscts=False,dsrdtr=False)
    link.port=args.port;link.dtr=False;link.rts=False
    started=time.monotonic();last_report=started;received=0;pending=b'';began=False;ended=False
    try:
        link.open()
        print(f'Opened {args.port}, {args.baud} baud, 8N1. Saving to {args.output.resolve()}',flush=True)
        with args.output.open('wb') as log:
            if args.start and not args.wait_menu:
                link.write(b'R' if args.restart else b'9');link.flush()
                print('Sent menu R.' if args.restart else 'Sent menu 9.',flush=True)
            elif args.wait_menu:
                print('Listening BEFORE trigger. Restart/run the application now; waiting for its UART menu.',flush=True)
            else:
                print('Listening; trigger the selected capture menu on the board.',flush=True)
            while time.monotonic()-started<args.timeout:
                chunk=link.read(min(max(link.in_waiting,1),65536))
                if chunk:
                    log.write(chunk);log.flush();received+=len(chunk);pending+=chunk
                    if args.wait_menu and trigger.feed(chunk):
                        link.write(b'R' if args.restart else b'9');link.flush()
                        started=time.monotonic();last_report=started
                        print('Menu detected; capture command sent. Timeout restarted.',flush=True)
                    while b'\n' in pending:
                        line,pending=pending.split(b'\n',1)
                        if prefix+b' BEGIN ' in line:
                            began=True;print(line.decode('ascii',errors='replace'),flush=True)
                        if began and prefix+b' END ' in line:
                            print(line.decode('ascii',errors='replace'),flush=True);ended=True;break
                    if ended:break
                    if len(pending)>65536:
                        raise ValueError('No line delimiters in incoming data; check baud rate/format.')
                now=time.monotonic()
                if now-last_report>=5:
                    print(f'{now-started:.0f}s: {received:,} bytes saved; BEGIN={began}',flush=True)
                    last_report=now
        if not ended:
            raise ValueError(f'Capture timed out without complete BEGIN/END; partial log preserved at {args.output}.')
        decoder=decode_restart if args.restart else decode
        data=decoder(args.output.read_text(encoding='ascii'))
        if len(data)!=1000000:
            raise ValueError(f'Expected 1,000,000 samples, received {len(data)}.')
        args.samples_output.parent.mkdir(parents=True,exist_ok=True)
        args.samples_output.write_bytes(data)
        detail='1000 source restarts x 1000 samples' if args.restart else '31,250 words'
        print(f'CAPTURE_COMPLETE: {detail} / {len(data):,} raw samples -> {args.samples_output.resolve()}')
        print('Transport completeness confirmed; entropy assessment is still required.')
    except (serial.SerialException,ValueError,OSError) as exc:
        raise SystemExit(str(exc))
    except KeyboardInterrupt:
        raise SystemExit(f'Stopped; partial log preserved at {args.output}.')
    finally:
        link.close()

if __name__=='__main__':main()
