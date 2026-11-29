# ADPCM decoder: finite AXI streams

Project-local copy of the project's MATLAB HDL Coder 25.1 export. Original files
remain in `D:/DownloadD/New folder/adpcm_de/ipcore/ADPCMDeco_ip_v1_0`.
`UPSTREAM.json` records original file hashes. Regenerate the copy with
`python scripts/vendor_adpcm_stream_fix.py` from the repository root.

Changed packaged IP version to 1.1 and changed `ADPCMDeco_ip_dut.vhd` output
valid to `valid_in AND dut_enable`. The arithmetic, adaptive state updates,
AXI interfaces and packet-size register are unchanged.

`Out1` is the combinational current predictor, captured into the AXI output
FIFO on an accepted input cycle. The original valid signal instead used a
two-enabled-cycle shift register. Because the DUT is enabled only while input
is valid, a finite 64-word input produced 62 output words and never reached
the configured TLAST count of 64. Version 1.1 exposes one predictor sample per
accepted input, including the initial zero predictor samples, and needs no
dummy input to drain the stream. This corrects stream accounting; it does not
change the codec algorithm or claim a measured audio quality result.

`python tests/run_adpcm_stream.py` simulates the complete packaged AXI decoder.
It checks input/output counts, TLAST position, data stability while stalled,
and arithmetic against the same unchanged predictor sampled once per accepted
input. Cases: 1, 32, 64 and three successive 1024-word packets, with gaps and
backpressure. `--original` reproduces the original 64-in/62-out timeout.

In Vivado, source `scripts/refresh_adpcm_stream_fix.tcl` in the actual project
you will rebuild. The script upgrades only this decoder to 1.1 and generates
output products. It does not launch synthesis or implementation. Reset the
decoder OOC and dependent top runs before building a new bitstream.
