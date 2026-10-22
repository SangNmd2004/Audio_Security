import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parents[1]/'scripts'))
from capture_trng_serial import MenuTrigger
t=MenuTrigger(True)
assert not t.feed(b'Booting\r\n Select (1-9')
assert not t.feed(b'/R)')
assert t.feed(b': ')
assert not t.feed(b'Select (1-9/R): ')
t=MenuTrigger(True)
assert not t.feed(b'Select (1-9): ')
assert t.feed(b'\r\n Select (1-9/R): ')
t=MenuTrigger(True)
assert t.feed(b'Select (1-9/R/D): ')
t=MenuTrigger(True)
assert t.feed(b'Select (1-9/R/D/S/B): ')
t=MenuTrigger(False)
assert t.feed(b'Select (1-9/R/D/S/B): ')
print('MENU_TRIGGER_PASS: split prompt, no newline, old menu rejection, one-shot trigger.')
