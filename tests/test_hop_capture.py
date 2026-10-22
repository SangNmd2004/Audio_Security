"""Mock UART/process pipeline with synthetic captures; no board connection."""
import csv
import io
import math
from pathlib import Path
import sys
import tempfile
import unittest
from unittest.mock import Mock
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "scripts"))
import run_hop_capture as app
from cryptography.hazmat.primitives.ciphers import Cipher, algorithms, modes


def fixtures(output, corrupt=False, bad_dds=False, retry=False):
    enc = Cipher(algorithms.AES(bytes(range(16))), modes.ECB()).encryptor()
    hops = [enc.update(b'\x80' + bytes.fromhex('0123456789abcdef') +
                       b'\0\0\1' + i.to_bytes(4, 'big'))[-1] & 63 for i in range(1024)]
    for side, magic in [('src', 0x48535231), ('dst', 0x48445231)]:
        with (output / f'{side}.csv').open('w', newline='') as f:
            w = csv.writer(f); w.writerow(['Sample', 'probe0[127:0]', 'probe1'])
            w.writerow(['Radix - UNSIGNED', 'HEX', 'HEX'])
            for i, hop in enumerate(hops[:1023 if corrupt and side == 'src' else 1024]):
                cycle = (100 + i * 200001 * (1 if side == 'src' else 10)) & 0xffffffff
                value = hop if side == 'src' else 13421772 + 426088 * hop
                word = (magic << 96) | (i << 64) | (cycle << 32) | value
                w.writerow([i, f'{word:032x}', '1'])
        (output / f'{side}.ila').write_text('MOCK_ONLY')
    for attempt in (1, 2):
        with (output / f'dds_{attempt}.csv').open('w', newline='') as f:
            w = csv.writer(f); w.writerow(['Sample', 'probe0[15:0]', 'probe1[31:0]'])
            w.writerow(['Radix - UNSIGNED', 'HEX', 'HEX'])
            for i in range(1024):
                ftw = 13421772 + (i > 500 if retry and attempt == 1 else 0)
                sample = 0 if bad_dds else round(1800 * math.sin(2 * math.pi * 13421772 / 2**28 * i))
                w.writerow([i, f'{sample & 65535:04x}', f'{ftw:08x}'])
    (output / 'capture_status.txt').write_text('COMPLETE\n')


class Port:
    def __init__(self, ready_mode=1, old=False, silent=False, **kwargs):
        self.buffer = b''; self.writes = []; self.closed = False
        self.ready_mode = ready_mode; self.old = old; self.silent = silent

    @property
    def in_waiting(self): return len(self.buffer)
    def read(self, n):
        data, self.buffer = self.buffer[:n], self.buffer[n:]; return data
    def write(self, data):
        self.writes.append(data)
        if self.silent: return
        if data == b'G': self.buffer += b'HOPTEST_V1 BEGIN mode=1 public_key=test\r\n'
        else:
            self.buffer += (f'HOPTEST_V1 READY mode={self.ready_mode} start_ftw=13421772 '
                            'step_ftw=426088 period20=200000 epoch=1 '
                            'session=0123456789abcdef\r\n').encode()
            if self.old: self.buffer += b'HOPTEST_V1 BEGIN mode=1\r\n'
    def flush(self): pass
    def close(self): self.closed = True


class Process:
    pid = None
    def __init__(self, lines, code=0):
        self.stdout = io.StringIO(lines); self.returncode = code; self.stopped = False
    def poll(self): return self.returncode
    def wait(self, timeout=None): return self.returncode
    def terminate(self): self.stopped = True; self.returncode = -1


class Pipeline(unittest.TestCase):
    def setUp(self):
        self.temp = tempfile.TemporaryDirectory(); self.addCleanup(self.temp.cleanup)
        self.root = Path(self.temp.name)
        self.ltx = self.root / 'matching.ltx'; self.ltx.write_text('hop_ila_src hop_ila_dst system_ila_1')
        self.vivado = self.root / 'vivado.bat'; self.vivado.write_text('MOCK_ONLY')
        self.args = app.parser().parse_args(['--ltx', str(self.ltx), '--vivado', str(self.vivado),
                                            '--output-root', str(self.root / 'runs'), '--dds', '2'])
        self.args.ready_timeout = 0.05; self.args.timeout = 0.1
        self.port = Port(); self.proc = Process('HOP_AUTO_ARMED\nHOP_AUTO_COMPLETE\n')
        self.serial = Mock(return_value=self.port)
        self.corrupt = self.bad_dds = self.retry = False

    def launch(self, command, **kwargs):
        self.assertEqual(self.port.writes, [b'1'])
        fixtures(Path(kwargs['env']['HOP_AUTO_OUTPUT']), self.corrupt, self.bad_dds, self.retry)
        return self.proc

    def run_job(self):
        return app.run_capture(self.args, serial_factory=self.serial, popen=self.launch)

    def test_success_and_order(self):
        report = self.run_job()
        self.assertEqual(report['status'], 'PASS')
        self.assertEqual(self.port.writes, [b'1', b'G'])
        self.assertTrue(self.port.closed)
        self.assertEqual(report['hopping']['channels_seen'], 64)
        self.assertIn('src.csv', report['sha256'])

    def test_wrong_ready_mode_does_not_start(self):
        self.port.ready_mode = 2
        self.assertEqual(self.run_job()['status'], 'FAIL')
        self.assertNotIn(b'G', self.port.writes)

    def test_running_firmware_rejected(self):
        self.port.old = True
        self.assertEqual(self.run_job()['status'], 'FAIL')
        self.assertNotIn(b'G', self.port.writes)

    def test_ready_timeout(self):
        self.port.silent = True
        self.assertEqual(self.run_job()['status'], 'FAIL')
        self.assertTrue(self.port.closed)

    def test_backend_error(self):
        self.proc.stdout = io.StringIO('HOP_AUTO_ERROR=wrong LTX\n')
        self.assertEqual(self.run_job()['status'], 'FAIL')
        self.assertNotIn(b'G', self.port.writes)

    def test_no_armed_marker_rejected(self):
        self.proc.stdout = io.StringIO('HOP_AUTO_COMPLETE\n')
        self.assertEqual(self.run_job()['status'], 'FAIL')

    def test_nonzero_process_rejected(self):
        self.proc.returncode = 1
        self.assertEqual(self.run_job()['status'], 'FAIL')

    def test_duplicate_arm_rejected(self):
        self.proc.stdout = io.StringIO('HOP_AUTO_ARMED\nHOP_AUTO_ARMED\nHOP_AUTO_COMPLETE\n')
        self.assertEqual(self.run_job()['status'], 'FAIL')
        self.assertEqual(self.port.writes.count(b'G'), 1)

    def test_dds_disabled_scope(self):
        self.args.dds = 0
        report = self.run_job()
        self.assertEqual(report['status'], 'PASS')
        self.assertFalse(report['dds_requested'])
        self.assertNotIn('dds', report)

    def test_truncated_capture_rejected(self):
        self.corrupt = True
        self.assertEqual(self.run_job()['status'], 'FAIL')

    def test_bad_dds_rejected(self):
        self.bad_dds = True
        report = self.run_job()
        self.assertEqual(report['status'], 'FAIL')
        self.assertEqual(report['hopping']['status'], 'PASS')

    def test_dds_retry(self):
        self.retry = True
        report = self.run_job()
        self.assertEqual(report['status'], 'PASS')
        self.assertEqual(report['dds']['capture'], 'dds_2.csv')

    def test_wrong_ltx_rejected_before_uart(self):
        self.ltx.write_text('old system_ila_1 only')
        self.assertEqual(self.run_job()['status'], 'FAIL')
        self.serial.assert_not_called()

    def test_process_timeout_cleanup(self):
        self.proc.returncode = None; self.proc.stdout = io.StringIO('')
        self.assertEqual(self.run_job()['status'], 'FAIL')
        self.assertTrue(self.proc.stopped)


if __name__ == '__main__': unittest.main()
