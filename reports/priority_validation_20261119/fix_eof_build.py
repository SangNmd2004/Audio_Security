from pathlib import Path
p=Path('reports/priority_validation_20261119/build_eof.py');s=p.read_text(encoding='utf-8-sig')
s=s.replace("dest.mkdir(exist_ok=False); obj=dest/'input_select.o'; elf=dest/'rekey_v3.elf'", "dest.mkdir(exist_ok=True); obj=dest/'input_select.o'; elf=dest/'rekey_v3.elf'; assert not elf.exists() and not (dest/'manifest.json').exists()\n    config=dest/'fixture_config.h'; config.write_text('#define PV_INPUT_PATH \\\"0:/'+fixture['card_name']+'\\\"\\n'.replace('\\\\\\\"','\\\"'),encoding='ascii')")
old="'-DPV_INPUT_PATH=\"0:/'+fixture['card_name']+'\"'"
s=s.replace(old,"'-include',str(config)")
p.write_text(s,encoding='utf-8')
