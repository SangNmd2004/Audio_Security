# Protocol: ZC702 integration measurements, 19/11/2026

- Scope: internal digital SD/SG loopback; unchanged hardened SG bundle.
- Hardware: ZC702, control/audio 20 MHz, hopper/DDS 200 MHz per bundle.
- Input: Measure/input.wav, PCM16 mono 48000 Hz, 1248533 samples.
- Input SHA256: 88638e63464f47b57ab3af6f54f105302e122eac484892872ea6f32fb81f1c99.
- Plan: 30 ordered pairs, baseline followed by three in-flight rekeys.
- Every run reloads the same PL/ELF and creates a fresh KEM session.
- Stop at the first runner/replay/CRC/accounting failure; preserve partial data.
- After all pairs, run one extra baseline to restore the validated operational state.
- The extra baseline is excluded from paired baseline/rekey statistics.
- Retain failed negative-control behavior separately from ordinary successful runs.
- Quantiles use NumPy linear interpolation over per-run observations.
- Ordered pairs are a pragmatic repeated test; they are not randomized trials.
- Results apply to one board/card/input/bundle under the observed conditions.

## Metrics and interpretation

- elapsed_us starts after sgx_start and covers the main streaming worker loop.
- It excludes KEM/session setup, final verification and WAV publication work.
- It is not end-to-end latency, RF latency, or a continuously paced audio test.
- max_gap_us is the largest interval between worker observations of RX reap progress.
- That timestamp is sampled at the loop head, before intervening SD work.
- It is not a sample timestamp, pure DMA latency, or measured audible dropout.
- P95(max_gap_us) is a quantile across run maxima, not across every block/event.
- keygen/encaps/decaps/kem/init_kdf timings are firmware session measurements.
- Per-run throughput N/(elapsed_us/1e6) is effective original-sample throughput.
- Compare each pair's rekey time minus baseline time; retain signed differences.

## Acceptance

- One KEM/session; exact expected sample/rate/CRC.
- 305 blocks, 39040 authenticated frames, last sequence 39039, MAC errors zero.
- Baseline has zero rekeys; rekey has three epochs 2/3/4.
- Rekey ARM and switch busy masks both 3, observed slot target or target+1.
- Final software/TX/RX epochs agree and crypto status passes the existing guard.
- Raw UART is reparsed independently of the saved result.json and validated again.
- PC comparison of all output PCM samples remains a separate gate.

## Remaining gates

- Retrieve new WAVs from the SD card and compare samples against the model.
- Change fixtures only after backing up the original input on the physical SD.
- Execute large-file/EOF tests after physical card preparation.
- Capture integrated V3/SG hopping around rekey using a matching observation bundle.
- Do not infer RF, peer authentication, PFS, or entropy certification from this test.
