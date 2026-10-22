"""Restore 0:/SGORIG.WAV to 0:/input.wav on ZC702 board SD card via firmware."""
import json, re, subprocess, time
from pathlib import Path
import serial

ROOT = Path(__file__).resolve().parents[1]
XSCT = 'D:/Xilinx/Vitis/2020.2/bin/xsct.bat'
PROMPT = r'Select \(6=session, S=SD rekey, B=SD baseline, D=status\): '

def main():
    bundle_path = ROOT / 'build/security/streaming_sg_probe_deploy/manifest.json'
    bundle = json.loads(bundle_path.read_text())
    out = ROOT / 'build/security/rekey_v3_board_runs' / 'restore_input'
    out.mkdir(parents=True, exist_ok=True)

    def path(name): return Path(bundle['artifacts'][name]['path']).as_posix()
    body = f'''connect -url tcp:127.0.0.1:3121
targets -set -nocase -filter {{name =~ "APU*"}}
rst -system
after 1000
targets -set -nocase -filter {{name =~ "ARM*#0"}}
catch {{stop}}
fpga -file {{{path('rekey_v3.bit')}}}
uplevel #0 [list source {{{path('ps7_init.tcl')}}}]
ps7_init
ps7_post_config
rst -processor
bpremove -all
dow {{{path('rekey_v3.elf')}}}
con
after 1000
puts "V3_PROGRAM_PASS"
disconnect
'''
    script = out / 'program_restore.tcl'
    script.write_text('if {[catch {\n' + body + '\n} message]} {puts "V3_PROGRAM_ERROR=$message";exit 1}\nexit 0\n')

    with serial.Serial('COM3', 115200, timeout=0.1) as port, open(out / 'uart.txt', 'wb') as log, open(out / 'program.txt', 'w') as tool:
        port.reset_input_buffer()
        print('Programming board with restore firmware...')
        p = subprocess.Popen([XSCT, str(script)], stdout=tool, stderr=subprocess.STDOUT, cwd=ROOT)
        text = ''
        t_end = time.monotonic() + 90
        while not re.search(PROMPT, text):
            if time.monotonic() > t_end: raise TimeoutError('Timeout waiting for UART prompt')
            b = port.read(4096)
            if b: log.write(b); log.flush(); text += b.decode('ascii', 'replace')

        print('UART ready! Sending O (restore original input)...')
        port.write(b'O\r\n')
        port.flush()

        t_end = time.monotonic() + 60
        while not re.search(r'\[RESTORE\] RESULT=(PASS|FAIL)', text):
            if time.monotonic() > t_end: raise TimeoutError('Timeout waiting for restore result')
            b = port.read(4096)
            if b: log.write(b); log.flush(); text += b.decode('ascii', 'replace')

        code = p.wait(timeout=20)
        print('Programmer exit code:', code)

    for line in text.splitlines():
        if '[RESTORE]' in line:
            print(line)

    if 'RESULT=PASS' in text:
        print('RESTORE_ORIGINAL_INPUT_PASS')
    else:
        raise RuntimeError('Restore failed or incomplete')

if __name__ == '__main__':
    main()
