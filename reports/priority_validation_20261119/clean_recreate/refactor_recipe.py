from pathlib import Path
p=Path('reports/priority_validation_20261119/clean_recreate');old=(p/'recreate_project.tcl').read_text()
proc_at=old.index('proc pv_import_inputs ');tail_at=old.index('\npv_import_inputs sources_1 ')
(p/'finish_setup.tcl').write_text('# Shared continuation; expects validated pv_recipe/pv_dest/inputs/helper.\n'+old[tail_at+1:],encoding='ascii')
new=old[:proc_at]+"source [file join $pv_recipe setup_helpers.tcl]\nsource [file join $pv_recipe finish_setup.tcl]\n"
(p/'recreate_project.tcl').write_text(new,encoding='ascii')
