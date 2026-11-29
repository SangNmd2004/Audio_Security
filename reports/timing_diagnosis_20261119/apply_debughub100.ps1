$ErrorActionPreference = 'Stop'
$target = 'D:\PVHop\pvhop.srcs\constrs_1\imports\dac3171_constraints.xdc'
$original = 'D:\XilinxProjects\project_3\reports\timing_diagnosis_20261119\debughub20_trial\original_dac3171_constraints.xdc.snapshot'
$proof = 'D:\XilinxProjects\project_3\reports\timing_diagnosis_20261119\debughub100_trial\status.txt'
if (!(Test-Path -LiteralPath $proof)) { throw 'No clock preflight evidence' }
if (!(Select-String -LiteralPath $proof -SimpleMatch 'DEBUG_HUB_100MHZ_NETLIST_PREFLIGHT_PASS' -Quiet)) { throw 'Clock preflight has not passed; do not apply yet' }
$old = [System.IO.File]::ReadAllText($original)
$new = $old.Replace('C_CLK_INPUT_FREQ_HZ 300000000', 'C_CLK_INPUT_FREQ_HZ 200000000').Replace('C_ENABLE_CLK_DIVIDER false', 'C_ENABLE_CLK_DIVIDER true').Replace('connect_debug_port dbg_hub/clk [get_nets clk]', 'connect_debug_port dbg_hub/clk [get_nets {design_1_i/processing_system7_0/inst/FCLK_CLK1}]')
if ($new -eq $old) { throw 'Expected original debug configuration not found' }
$current = [System.IO.File]::ReadAllText($target)
if ($current -eq $new) { Write-Output 'DEBUGHUB100_XDC_ALREADY_APPLIED'; exit 0 }
if ($current -ne $old) { throw 'Target XDC changed since snapshot; preserve user edits and review' }
[System.IO.File]::WriteAllText($target, $new, [System.Text.UTF8Encoding]::new($false))
if ([System.IO.File]::ReadAllText($target) -ne $new) { throw 'XDC readback mismatch' }
Write-Output 'DEBUGHUB100_XDC_APPLIED: 200MHz input, real 100MHz MMCM divider; processing and sample clocks unchanged'
Write-Output 'Existing impl_1 metrics describe the old run. Rebuild impl_1 or inspect the separate corrected routed checkpoint.'