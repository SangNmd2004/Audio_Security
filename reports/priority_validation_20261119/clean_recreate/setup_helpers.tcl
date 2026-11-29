# Use only properties actually supported by each Vivado file object.
proc pv_set_supported {f property value required} {
 set properties [list_property $f]
 set at [lsearch -nocase -exact $properties $property]
 if {$at<0} {
  if {$required} {error "Required property $property unavailable on $f"}
  return 0
 }
 set_property [lindex $properties $at] $value $f
 return 1
}
proc pv_apply_input_properties {f type used disabled order constraint} {
 if {$type ne {}} {pv_set_supported $f FILE_TYPE $type 1}
 foreach stage {synthesis implementation simulation} {
  set property USED_IN_[string toupper $stage]
  set required [expr {$constraint && $stage ne "simulation"}]
  pv_set_supported $f $property [expr {$stage in $used}] $required
 }
 pv_set_supported $f IS_ENABLED [expr {!$disabled}] $disabled
 if {$order ne {}} {pv_set_supported $f PROCESSING_ORDER $order 1}
}
proc pv_find_input {fileset path} {
 set matches {}
 foreach f [get_files -quiet -of_objects [get_filesets $fileset]] {
  if {[file tail $f] eq [file tail $path]} {lappend matches $f}
 }
 if {[llength $matches]>1} {error "Ambiguous input: $path"}
 return $matches
}
proc pv_import_inputs {fileset rows} {
 set missing {}
 foreach row $rows {
  set path [lindex $row 0]
  if {![file isfile $path]} {error "Missing input: $path"}
  if {![llength [pv_find_input $fileset $path]]} {lappend missing $path}
 }
 if {[llength $missing]} {import_files -fileset $fileset -flat -norecurse $missing}
 foreach row $rows {
  lassign $row path type used disabled order
  set matches [pv_find_input $fileset $path]
  if {[llength $matches]!=1} {error "Imported input missing: $path"}
  pv_apply_input_properties [lindex $matches 0] $type $used $disabled $order [expr {$fileset eq "constrs_1"}]
 }
}
