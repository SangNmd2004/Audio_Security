import datetime,json,re,serial
from pathlib import Path
out=Path('reports/integration_measurement_20261119')
with serial.Serial('COM3',115200,timeout=.2) as port:
    data=port.read(4096)
record={'com3_released':True,'check':'exclusive open/read/close succeeded','received_bytes':len(data),
        'timestamp':datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=7))).isoformat(),
        'baseline_restored':False,'last_board_state':'mount failure before DMA; quiesced=1 files_closed=1'}
(out/'port_release.json').write_text(json.dumps(record,indent=2),encoding='utf-8')
p=out/'seal.py'; s=p.read_text(encoding='utf-8-sig')
s=s.replace("manifest={str(p.relative_to(ROOT)).replace('\\\\','/'):","manifest={p.relative_to(ROOT).as_posix():")
s=s.replace('manifest={',"failed=json.loads((OUT/'summary.json').read_text())['failed_receipt']\npaths.update(p for p in Path(failed).parent.iterdir() if p.is_file())\nmanifest={",1)
p.write_text(s,encoding='utf-8')
print(json.dumps(record))
