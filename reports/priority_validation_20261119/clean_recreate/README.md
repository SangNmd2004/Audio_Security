# Clean observer project recipe

Destination: D:/PVHop/pvhop.xpr. The directory must not already exist.
Save the current Vivado project before closing it.
In Vivado2020.2 Tcl Console:

```tcl
close_project
source {D:/XilinxProjects/project_3/reports/priority_validation_20261119/clean_recreate/recreate_project.tcl}
```

The recipe imports19 RTL/COE sources and3 constraints into the new project.
It reconstructs the BD from the exported Tcl, preserving SG and20/200MHz clocks.
The one derived-BD edit makes rrc_filter.coe absolute; original export is unchanged.
The old generated wrapper/BD/XCI/DCP metadata is not imported.
A local HDL wrapper is created by Vivado; original disabled-XDC/Tcl constraints are preserved.
Success marker: PV_CLEAN_PROJECT_READY.
No synth/implementation/programming command is executed by the recipe.
Test scope: Tcl syntax, real input existence/hashes, open-project/version guards.
Actual Vivado recreation and the in-memory synthesis-file registration still require validation.
If the recipe errors, keep the partial project and share the first error; do not delete it blindly.

## Tiếp tục project đã import dở
Giữ project D:/PVHop/pvhop.xpr đang mở, rồi chạy trong Tcl Console:
```tcl
source {D:/XilinxProjects/project_3/reports/priority_validation_20261119/clean_recreate/resume_setup.tcl}
```
Helper kiểm tra property được hỗ trợ theo loại file;HDL không bị ép USED_IN_IMPLEMENTATION.
Đã kiểm tra bằng Vivado2020.2 thật trên project thử;không sửa project user hoặc tự build.
