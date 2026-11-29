import hashlib,json,re,xml.etree.ElementTree as E
from pathlib import Path
root=Path('D:/XilinxProjects/project_3');old=root/'build/security/sg_hop_observed_20261119';out=root/'reports/priority_validation_20261119/clean_recreate'
tree=E.parse(old/'sg_hop_observed.xpr');sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def resolve(value):return Path(value.replace('$PSRCDIR',str(old/'sg_hop_observed.srcs')).replace('$PPRDIR',str(old))).resolve()
def brace(value):
    text=str(value).replace('\\','/')
    assert not any(c in text for c in '{}\n\r')
    return '{'+text+'}'
sources=[];constraints=[]
for fs in tree.findall('.//FileSet'):
    if fs.get('Name') not in ('sources_1','constrs_1'):continue
    for entry in fs.findall('File'):
        attrs=[(a.get('Name'),a.get('Val')) for a in entry.findall('./FileInfo/Attr')]
        if ('AutoDisabled','1') in attrs:continue
        path=resolve(entry.get('Path'));ext=path.suffix.lower()
        if fs.get('Name')=='sources_1':
            if ext not in ('.v','.sv','.vhd','.vh','.coe'):continue
            if any(x.endswith(('.gen','.runs')) for x in path.parts) or path.name=='design_1_wrapper.v':continue
            if ('UsedIn','synthesis') not in attrs:continue
        assert path.is_file(),path
        sf=entry.find('FileInfo');filetype=sf.get('SFType') if sf is not None else None
        if fs.get('Name')=='constrs_1' and ext=='.tcl':filetype='Tcl'
        record={'path':path.as_posix(),'sha256':sha(path),'filetype':filetype,'used_in':[v for k,v in attrs if k=='UsedIn'],
                'disabled':('UserDisabled','1') in attrs,'processing_order':next((v for k,v in attrs if k=='ProcessingOrder'),None)}
        (sources if fs.get('Name')=='sources_1' else constraints).append(record)
repos=[]
for option in tree.findall('.//Configuration/Option'):
    if option.get('Name')=='IPRepoPath':
        path=resolve(option.get('Val'));assert path.is_dir(),path
        if any(path.is_relative_to(p) for p in repos):continue
        repos.append(path)
original=root/'reports/priority_validation_20261119/observed_design_recreate.tcl';text=original.read_text(encoding='utf-8-sig')
coe='../../../../../../../../../rrc_filter.coe';assert text.count(coe)==1
clean=text.replace(coe,(root/'rrc_filter.coe').as_posix());(out/'design_1_clean.tcl').write_text(clean,encoding='utf-8')
manifest={'source_project':str(old/'sg_hop_observed.xpr'),'new_project':'D:/PVHop/pvhop.xpr','sources':sources,'constraints':constraints,
          'ip_repositories':[p.as_posix() for p in repos],'bd_original':str(original),'bd_original_sha256':sha(original),
          'bd_derived_sha256':sha(out/'design_1_clean.tcl'),'only_bd_edit':'rrc_filter.coe relative path replaced by existing absolute path'}
(out/'input_manifest.json').write_text(json.dumps(manifest,indent=2),encoding='utf-8')
lines=['# Generated input list; no BD/XCI/DCP/wrapper copied from the old project.','set pv_repos [list '+' '.join(brace(p) for p in repos)+']']
for key,records in [('pv_sources',sources),('pv_constraints',constraints)]:
    lines.append('set '+key+' [list \\')
    for r in records:
        ft='VHDL 2008' if r['filetype']=='VHDL2008' else r['filetype'] or ''
        order=r['processing_order'] or ''
        lines.append(' [list '+brace(r['path'])+' '+brace(ft)+' '+brace(' '.join(r['used_in']))+' '+str(int(r['disabled']))+' '+brace(order)+'] \\')
    lines.append(']')
# Tcl line continuations contain exactly one backslash, never a literal doubled escape.
lines=[l[:-1] if l.endswith('\\\\') else l for l in lines]
(out/'inputs.tcl').write_text('\n'.join(lines)+'\n',encoding='ascii')
print(json.dumps({'rtl_and_coe_sources':len(sources),'constraints':len(constraints),'repositories':len(repos),'all_inputs_exist':True,'original_bd_unchanged':sha(original)==manifest['bd_original_sha256']}))

