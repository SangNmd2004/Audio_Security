import hashlib,json,re
from pathlib import Path
root=Path('D:/XilinxProjects/project_3/reports/timing_diagnosis_20261119')
p=root/'debughub100_trial'
assert 'VERIFIED_TIMING_DRC_BITSTREAM_PASS' in (p/'export_status.txt').read_text()
report=(p/'verified_timing.rpt').read_text(); rows=report.splitlines()
i=next(i for i,v in enumerate(rows) if 'WNS(ns)' in v and 'WPWS(ns)' in v)
names=['wns_ns','tns_ns','setup_failing_endpoints','setup_total_endpoints','whs_ns','ths_ns','hold_failing_endpoints','hold_total_endpoints','wpws_ns','tpws_ns','pulse_failing_endpoints','pulse_total_endpoints']
values=rows[i+2].split(); assert len(values)==12
metrics={k:float(v) if k.endswith('_ns') else int(v) for k,v in zip(names,values)}
assert all(metrics[k]>=0 for k in ['wns_ns','whs_ns','wpws_ns'])
assert all(metrics[k]==0 for k in ['tns_ns','ths_ns','tpws_ns','setup_failing_endpoints','hold_failing_endpoints','pulse_failing_endpoints'])
coverage={key:int(re.search(r'checking '+key+r' \((\d+)\)',report).group(1)) for key in ['no_clock','unconstrained_internal_endpoints','no_input_delay','no_output_delay','multiple_clock','generated_clocks']}
util=(p/'final_utilization.rpt').read_text(); resources={}
for label in ['Slice LUTs','Slice Registers','Block RAM Tile','DSPs','BUFGCTRL','MMCME2_ADV']:
 m=re.search(r'^\|\s*'+re.escape(label)+r'\s*\|\s*(\S+)\s*\|\s*\S+\s*\|\s*(\S+)\s*\|\s*(\S+)',util,re.M);assert m,label
 resources[label]=dict(zip(['used','available','percent'],map(float,m.groups())))
artifacts={}
for name in ['pvhop_debughub100_routed.dcp','pvhop_debughub100.bit','pvhop_debughub100.ltx','verified_timing.rpt','verified_drc.rpt','implement.tcl','export_verified.tcl']:
 f=p/name;assert f.stat().st_size>0
 artifacts[name]={'path':str(f),'bytes':f.stat().st_size,'sha256':hashlib.sha256(f.read_bytes()).hexdigest()}
xdc=Path('D:/PVHop/pvhop.srcs/constrs_1/imports/dac3171_constraints.xdc')
source=xdc.read_text();assert 'C_CLK_INPUT_FREQ_HZ 200000000' in source and 'C_ENABLE_CLK_DIVIDER true' in source
result={'status':'BOUNDED_TIMING_DRC_BITSTREAM_PASS','project':'D:/PVHop/pvhop.xpr','old_impl_1':'Retains pre-fix negative timing; use corrected checkpoint/artifacts or rebuild','timing':metrics,'coverage':coverage,'coverage_scope':'Positive slacks only cover constrained paths; RO-TRNG and IO delay coverage remain explicit','resources':resources,'fix':'Correct 200MHz debug hub input declaration and enable real 100MHz MMCM divider; 85 XSDB address registers verified at period 10ns; functional/sample clocks remain 20/200MHz','fixed_xdc':{'path':str(xdc),'sha256':hashlib.sha256(xdc.read_bytes()).hexdigest()},'drc_errors':0,'drc_critical_warnings':0,'artifacts':artifacts,'board_verified':False,'xsa_exported':False,'production_baseline_changed':False}
(root/'observer_result.json').write_text(json.dumps(result,indent=2),encoding='utf-8')
print(json.dumps({'status':result['status'],'timing':metrics,'coverage':coverage,'resources':resources},ensure_ascii=True))