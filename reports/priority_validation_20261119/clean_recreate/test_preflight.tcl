# Guard tests only. Source preflight uses real input-file existence checks.
set here [file normalize [file dirname [info script]]]
set target [file join $here recreate_project.tcl]
set mode open
proc get_projects args {global mode;return [expr {$mode eq "open"?"old_project":""}]}
proc version args {global mode;return [expr {$mode eq "wrong_version"?"2021.1":"2020.2"}]}
proc create_project args {error "Guard test must not create a project"}
proc launch_runs args {error "Preparation must not launch any run"}
if {![catch {source $target} msg] || ![string match *close* $msg]} {error "Open-project guard failed"}
set mode wrong_version
if {![catch {source $target} msg] || ![string match *2020.2* $msg]} {error "Version guard failed"}
set mode ready
set ::pv_clean_preflight_only 1
source $target
puts "PV_CLEAN_GUARDS_PASS: open project and wrong version rejected; all real input paths validated; no build"
