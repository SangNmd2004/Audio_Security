import csv,datetime,json,serial
from pathlib import Path
ROOT=Path('D:/XilinxProjects/project_3'); OUT=ROOT/'reports/integration_measurement_20261119_resume'
summary=json.loads((OUT/'summary.json').read_text())
assert summary['status']=='COMPLETE_PC_WAV_COMPARISON_PENDING'
rows=list(csv.DictReader((OUT/'runs.csv').open(encoding='utf-8')))
assert len(rows)==31 and rows[-1]['mode']=='restoration'
restored=json.loads(Path(rows[-1]['receipt']).read_text())
assert restored['status']=='BOARD_STREAMING_PASS' and restored['board_quiesced'] and restored['rekeys']==0
with serial.Serial('COM3',115200,timeout=.2) as port:
    data=port.read(4096)
record={'com3_released':True,'check':'exclusive open/read/close succeeded','received_bytes':len(data),
        'timestamp':datetime.datetime.now(datetime.timezone(datetime.timedelta(hours=7))).isoformat(),
        'baseline_restored':True,'restoration_receipt':rows[-1]['receipt'],'restoration_wav':restored['published_file'],
        'board_quiesced':True,'sd_safe_for_physical_transfer':True}
(OUT/'port_release.json').write_text(json.dumps(record,indent=2),encoding='utf-8')
print(json.dumps(record,indent=2))
