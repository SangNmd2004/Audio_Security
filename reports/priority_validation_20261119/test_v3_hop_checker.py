import importlib.util,json
from pathlib import Path
p=Path('D:/XilinxProjects/project_3/reports/priority_validation_20261119')
spec=importlib.util.spec_from_file_location('checker',p/'verify_v3_hop.py');m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
count=128;session=bytes.fromhex('0123456789abcdef');targets=[37,53,69];ref=m.reference(session,targets,count)
lo=10000000*(1<<28)//200000000;hi=30000000*(1<<28)//200000000;step=(hi-lo)//63
a=[(i,1000+i*200000,x) for i,x in enumerate(ref)];b=[(i,10020+i*2000000,lo+step*x) for i,x in enumerate(ref)]
assert m.verify_records(a,b,session,targets,count)['status']=='V3_PUBLIC_PRF_CDC_FTW_PASS'
cases=[]
for kind in ['prf','ftw','missing','duplicate','clock','wrong_targets']:
    x=list(a);y=list(b);t=list(targets)
    if kind=='prf': x[50]=(50,x[50][1],x[50][2]^1)
    if kind=='ftw': y[50]=(50,y[50][1],y[50][2]+1)
    if kind=='missing':x=x[:-1]
    if kind=='duplicate':x[50]=x[49]
    if kind=='clock':y[50]=(50,y[50][1]+100,y[50][2])
    if kind=='wrong_targets':t[0]+=1
    try:m.verify_records(x,y,session,t,count)
    except AssertionError:cases.append(kind)
    else:raise AssertionError(kind+' was accepted')
(p/'v3_hop_checker_tests.json').write_text(json.dumps({'status':'HOST_CHECKER_PASS','positive':1,'negative':cases,'synthetic_only':True}),encoding='utf-8')
print('HOST_CHECKER_PASS: 1 positive, 6 meaningful negative controls; synthetic only')
