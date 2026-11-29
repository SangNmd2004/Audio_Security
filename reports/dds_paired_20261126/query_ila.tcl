open_project D:/FHPair_20261126/fhpair.xpr
open_bd_design [get_files */paired.bd]
set f [open D:/XilinxProjects/project_3/reports/dds_paired_20261126/ila_configuration.tsv w]
set c [get_bd_cells capture]
foreach p [list_property $c] {if {[regexp {CONFIG.*(PROBE|MONITOR|NUM|ALL)} $p]} {puts $f "$p\t[get_property $p $c]"}}
foreach name {probe0 probe1 probe2} {set p [get_bd_pins capture/$name];puts $f "PIN_$name\t[get_property LEFT $p]\t[get_property RIGHT $p]"}
close $f
close_project
