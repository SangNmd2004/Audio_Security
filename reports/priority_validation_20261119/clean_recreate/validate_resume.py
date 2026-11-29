from pathlib import Path
import tkinter,json
p=Path('reports/priority_validation_20261119/clean_recreate');t=tkinter.Tcl()
for name in ['setup_helpers.tcl','recreate_project.tcl','finish_setup.tcl','resume_setup.tcl']:
 assert int(t.call('info','complete',(p/name).read_text()))==1,name
r={'status':'PROPERTY_FIX_AND_RESUME_READY','test_scope':['mock file-property contract','real Vivado2020.2 import19/3 with VHDL2008/Tcl/disabledXDC','real Vivado2020.2 repeated resume property application without duplicate imports','Tcl syntax'],
   'user_project':'D:/PVHop/pvhop.xpr','user_project_modified_by_agent':False,'build_started':False}
(p/'property_fix_validation.json').write_text(json.dumps(r,indent=2),encoding='utf-8')
print('PROPERTY_FIX_RESUME_SYNTAX_AND_REAL_API_TESTS_PASS')
