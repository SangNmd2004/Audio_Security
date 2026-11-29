from pathlib import Path
p=Path('reports/integration_measurement_20261119/finalize.py')
s=p.read_text(encoding='utf-8-sig'); s=s[:s.index('lines=[')]+"import runpy\nrunpy.run_path(str(OUT/'make_report.py'))\nprint(json.dumps(analysis,indent=2))\n"
p.write_text(s,encoding='utf-8')
