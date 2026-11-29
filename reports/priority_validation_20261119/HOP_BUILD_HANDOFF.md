# Hopping V3/SG observer build handoff

Prepared clone: D:/XilinxProjects/project_3/build/security/sg_hop_observed_20261119/sg_hop_observed.xpr.
Original SG data endpoints were checked preserved; observer has no feedback into the data path.
Clock20/200MHz and SG Control/Status Stream disabled are unchanged.
No synthesis or implementation has been run for this clone yet.

Build command (one heavy task; jobs=1):

```powershell
& D:/Xilinx/Vivado/2020.2/bin/vivado.bat -mode batch -source reports/priority_validation_20261119/build_observed.tcl
```

The script exports matching observed_sg.xsa and observed_sg.ltx under observed_export/.
It refuses a stale/incomplete run or negative setup/hold slack.
No programming or baseline artifact replacement is performed by this script.

Firmware: public_hop_firmware/public_hop.elf; public master a0..bf, fresh board-RNG session, KEM_CALLS=0.
Scope: public functional PRF/CDC/FTW verification across three rekeys, not secure-channel certification.
Arm both event-qualified ILAs before sending G; capture1024 source/destination events.
The checker derives V3 epoch-specific keys and PRF inputs independently from public fixture/session.
Source event counter0 maps to slot0; epoch transitions are taken from STREAM_V1 REKEY target records.
Restore the original hardened SG bit/ELF and run baseline after any observed-bit test.

Checker: verify_v3_hop.py; host tests passed1 positive/6 negative synthetic cases.
Hardware PRF/CDC/FTW status remains pending until matching bit/LTX capture is verified.
