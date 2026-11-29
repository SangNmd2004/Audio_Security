# Project ADPCM decoder 1.2

Generated original MATLAB HDL Coder export is preserved; original hashes and
source path are in `UPSTREAM.json`. Regenerate this copy using
`python scripts/vendor_adpcm_stream_fix.py`.

Changes from original 1.0:

- DUT valid follows `valid_in AND dut_enable`, giving one FIFO output per
  accepted input. The two-cycle valid-only delay lost finite-stream samples.
- Sign-extend four-bit codec symbols before the signed decoder. AES carries
  low nibbles: 0xf denotes -1, not +15.
- Read-only former timestamp register at byte offset0x0c identifies this
  adaptation with `0x41443132` (AD12). SD firmware rejects older bitstreams.
- IP version1.2, revision2114558734. Adaptive arithmetic is unchanged.

The generated decoder retains arithmetic sample delay. File processing flushes
the tail only at final EOF; it does not reset codec/FIR during rekeys. Detailed
scaling, alignment, source-level and full FIR simulation evidence and board
instructions: `docs/SD_AUDIO_REKEY_TEST.md` in the project root.
