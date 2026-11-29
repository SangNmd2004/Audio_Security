# TỔNG MỤC HỒ SƠ KIỂM THỬ VÀ KẾT QUẢ ĐO ĐẠC HỆ THỐNG

## Kiểm thử security v2 (14/10/2026, chưa có bo)

- Hướng dẫn và thanh ghi: `docs/SECURITY_V2_BUILD_GUIDE.md`.
- Crypto: `python tests/test_security_crypto.py` → `build/security/crypto_results.json`.
- RTL xsim: `python tests/run_rtl_security.py` → `build/security/rtl/simulation.log`;
  CCM đối chiếu độc lập, MAC gating, replay, khung sai, rekey, backpressure,
  counter exhaustion, serializer và 10.000 PRF hops.
- FTW/dwell: `python tests/test_frequency_config.py` → `build/security/frequency/results.txt`.
- ARM ELF: `python scripts/build_firmware_security.py` → `build/security/firmware/`.
- Vivado: `scripts/build_vivado_security.tcl` → project và reports trong
  `build/security/vivado/`, XSA trong `build/security/security_v2.xsa` khi build đạt.
- Vitis platform/BSP: `scripts/update_vitis_platform.tcl` (không kết nối bo).
- Hash source/artifact: `python scripts/security_manifest.py` → `build/security/manifest.json`.
- `fpga_hops.txt`, `ref_hops.txt` và testbench cũ thuộc giao thức cũ. Với v2 dùng
  `scripts/generate_hops_v2.py` và `scripts/compare_hops_strict.py`.

Các kiểm thử trên không thay thế đánh giá entropy/TRNG hoặc đo RF trên bo.

## Dự Án: Hệ Thống Nhảy Tần & Truyền Tin Âm Thanh Bảo Mật (Kyber768 + AES-128 + DDS/DAC3171 + RF LO 2.47 GHz)
*Cập nhật sau dọn dẹp: Tháng 10/2026*

---

## 1. Bản Đồ Thư Mục Sau Dọn Dẹp (Clean Workspace Layout)

```
d:\XilinxProjects\project_3\
├── TEST_AND_RESULTS_INDEX.md      # [MỚI] Tài liệu chỉ mục toàn bộ file test và kết quả đo
├── README.md                      # Giới thiệu đồ án
├── project_3.xpr                  # Dự án Vivado chính (Zynq-7000 xc7z020clg484-1)
├── dac3171_constraints.xdc       # Ràng buộc chân FPGA (DAC LVDS, SPI, PLLs)
├── rrc_filter.coe                 # Hệ số bộ lọc RRC x4 nội suy
│
├── [MÃ NGUỒN FIRMWARE VITIS]
│   ├── vitis_main_custom_board.c  # Firmware điều khiển chính: SPI DAC, PLL1/2, ML-KEM-768, Menu 1-8
│   ├── vitis_main.c               # Firmware chế độ đọc/ghi file WAV từ SD Card qua FatFs
│   ├── board_config.h             # Cấu hình thanh ghi tần số LO (2470 MHz) cho 8V97051 / MAX2871
│   ├── api.h                      # Khai báo API ML-KEM-768
│   └── mlkem_src/                 # Thư viện chuẩn mã hóa hậu lượng tử ML-KEM-768 (C source + header)
│
├── [HARDWARE PLATFORM EXPORT]
│   ├── design_1_wrapper.xsa       # Bản phần cứng XSA mới nhất tích hợp ILA 200MHz và DAC pipeline
│   └── final.xsa                  # Bản platform XSA chuẩn đang liên kết với Vitis Workspace
│
├── [KỊCH BẢN KIỂM THỬ (TEST SCRIPTS)]
│   ├── verify_ila_dac.m           # MATLAB: Đo kiểm Vpp, RMS, Crest Factor, FFT phổ DAC 14-bit
│   ├── verify_hopping_and_sweep.m # MATLAB: Phân tích phổ thời gian STFT & bám vết tần số nhảy
│   ├── recover_audio.m            # MATLAB: Giải điều chế & khôi phục tín hiệu âm thanh
│   ├── compare_hops.py            # Python: Đối sánh 10,000 bước nhảy tần FPGA vs Tham chiếu PC
│   ├── gen_ref_hops.py            # Python: Sinh dãy tần số nhảy tham chiếu lý thuyết
│   ├── generate_rrc.py            # Python: Sinh hệ số bộ lọc RRC (Root-Raised Cosine)
│   ├── prepare_mlkem_src.py       # Python: Chuẩn bị mã nguồn Kyber/ML-KEM từ PQClean
│   └── fix_jtag.tcl               # TCL: Kịch bản can thiệp phục hồi JTAG Hardware Manager
│
├── [DỮ LIỆU ĐO & KẾT QUẢ TEST (TEST DATA & RESULTS)]
│   ├── iladata.csv                # Dữ liệu ILA trích xuất mới nhất (Probe DDS 56MHz, FTW, DAC)
│   ├── ila_data.csv               # Dữ liệu ILA chụp dạng sóng băng gốc và điều chế BPSK
│   ├── fpga_hops.txt              # 10,000 mẫu tần số nhảy trích xuất thực tế từ phần cứng FPGA
│   ├── ref_hops.txt               # 10,000 mẫu tần số nhảy mô phỏng lý thuyết trên PC (Khớp 100%)
│   ├── Measure/                   # Thư mục lưu trữ toàn bộ hồ sơ đo kiểm phòng Lab (xem mục 3)
│   ├── images/                    # 9 ảnh chụp màn hình máy đo phổ FieldFox & máy hiện sóng
│   ├── images_DAC/                # 8 ảnh chụp dạng sóng ngõ ra tương tự của DAC3171
│   └── DATN/                      # Toàn bộ slide thuyết trình (LaTeX Beamer) và báo cáo đồ án
│
└── archive/                       # [KHU VỰC LƯU TRỮ DỌN DẸP AN TOÀN]
    ├── old_xsa/                   # 5 file .xsa cũ (1.xsa, custom.xsa, design_2_wrapper.xsa, final1.xsa, final2.xsa)
    ├── misc_backup/               # Bản sao lưu cũ (ctr.v, sweep.v, vitis_main_backup.c, ip_upgrade.log, review.txt...)
    └── mlkem_headers_backup/      # 18 file header ML-KEM trùng lặp đã được gom gọn
```

---

## 2. Danh Mục Các Công Cụ Kiểm Thử & Hướng Dẫn Chạy Nhanh

| Tên File | Công Cụ | Chức Năng Kiểm Thử | Lệnh Chạy / Cách Dùng |
| :--- | :---: | :--- | :--- |
| **`compare_hops.py`** | Python | Đối soát 10,000 slot nhảy tần trích từ FPGA với mô hình toán | `python compare_hops.py` $\rightarrow$ Kết quả: **PASS (0 sai khác)** |
| **`Measure/danh_gia_entropy.py`** | Python | Đo chỉ số Entropy (độ xáo trộn bảo mật) của luồng mã hóa AES | `cd Measure && python danh_gia_entropy.py` $\rightarrow$ **7.9999/8.0 (ĐẠT)** |
| **`verify_ila_dac.m`** | MATLAB | Kiểm tra mức điện áp, chống xén đỉnh (clipping), phổ FFT ngõ ra DAC | Mở MATLAB $\rightarrow$ chạy `verify_ila_dac('iladata.csv')` |
| **`verify_hopping_and_sweep.m`** | MATLAB | Vẽ phổ thời gian STFT (Spectrogram), kiểm tra cầu thang nhảy tần | Mở MATLAB $\rightarrow$ chạy `verify_hopping_and_sweep('iladata.csv')` |
| **`recover_audio.m`** | MATLAB | Nghe thử và đối chiếu tín hiệu audio sau giải nén ADPCM / Loopback | Mở MATLAB $\rightarrow$ chạy `recover_audio` |
| **`generate_rrc.py`** | Python | Tái tạo hệ số `rrc_filter.coe` cho khối lọc định hình phổ | `python generate_rrc.py` |
| **`tb_prf_hopper.v`** | Vivado | Mô phỏng RTL kiểm tra máy sinh mã giả ngẫu nhiên PRF | Chạy Behavioral Simulation trên Vivado |
| **`tb_aes_loopback.v`** | Vivado | Mô phỏng mã hóa - giải mã khép vòng AES qua stream AXI | Chạy Behavioral Simulation trên Vivado |

---

## 3. Kho Báo Cáo Đo Kiểm Chi Tiết (`Measure/`)

Thư mục `Measure/` chứa trọn vẹn các kết quả đo đạc chính thức dùng cho nghiệm thu Đồ án tốt nghiệp:

1. **`De_cuong_do_an_tot_nghiep_v2.docx` & `Tong_hop_ket_qua_do_kiem_v2.docx`**: Tài liệu đề cương và thuyết minh kết quả đo kiểm hoàn chỉnh.
2. **`Ket_qua_Do_kiem_Tong_hop.txt`**: Tổng hợp các chỉ số kỹ thuật thực nghiệm đo được trên máy đo FieldFox và Oscilloscope.
3. **`SNR.txt`**: Tỷ số tín hiệu trên nhiễu (Signal-to-Noise Ratio) đo tại ngõ ra tương tự.
4. **`power_report.rpt`**: Báo cáo tiêu thụ công suất chi tiết của FPGA từ Vivado Implementation.
5. **`timing_report.rpt`**: Báo cáo phân tích thời gian (Timing Analysis) đảm bảo không vi phạm Setup/Hold ở miền clock 200 MHz.
6. **`utilization_report.rpt`**: Báo cáo tài nguyên chiếm dụng (LUT, FF, BRAM, DSP) trên dòng chip Zynq xc7z020.
7. **`input.wav` & `OUTPUT.WAV`**: Cặp file âm thanh chuẩn đầu vào và đầu ra sau khi lội ngược toàn bộ đường ống truyền tin.
8. **`system_impl.bit`**: File Bitstream nạp phần cứng thực nghiệm đã qua kiểm chứng.

---

## 4. Ghi Chú Đảm Bảo Tính Toàn Vẹn Hệ Thống

- **Biên dịch Vitis:** Không bị ảnh hưởng. File `vitis_main_custom_board.c` vẫn liên kết nguyên vẹn với `board_config.h` và `api.h` tại thư mục gốc, cùng thư viện `mlkem_src/`.
- **Dữ liệu ILA và Hop:** Cả hai file `iladata.csv`, `ila_data.csv`, `fpga_hops.txt`, `ref_hops.txt` vừa có mặt ở thư mục gốc để script chạy ngay, vừa được nhân bản vào `Measure/` để lưu trữ vĩnh viễn.
- **Dọn dẹp an toàn:** Không có bất kỳ file nhị phân hay mã nguồn nào bị xóa vĩnh viễn; tất cả file phụ và các bản XSA cũ được lưu giữ gọn gàng trong `archive/`.

## ADPCM finite-stream regression

- python tests/run_adpcm_stream.py: full AXI decoder, counts/TLAST/data/stalls/gaps, PASS.
- python tests/run_adpcm_stream.py --original: reproduces 64 input / 62 output / no TLAST.
- 	ests/prepare_adpcm_smoke.tcl: isolated Vivado catalog/BD upgrade smoke test, no synthesis.
- Build and board retest: docs/ADPCM_LOOPBACK_FIX.md.

## SD audio across rekeys (2026-10-15)

**Board milestone PASS, including baseline equality:** [docs/SD_AUDIO_PASS_BASELINE.md](docs/SD_AUDIO_PASS_BASELINE.md).

- `tests/run_audio_rekey.py`: real encoder/CCM/decoder/FIR, 1120 exact output words, 4 rekeys, independent integer reference, PASS.
- `tests/test_sd_audio.py`: 21 host file-workflow cases, PASS; FatFs/DMA mock is not board evidence.
- `tests/test_audio_verifier.py`: 4 synthetic-fixture verification cases, PASS.
- `scripts/verify_sd_loopback.py`: validates actual SD WAVs, UART CRC/count/rekeys and all samples against the reference.
- Board instructions: `docs/SD_AUDIO_REKEY_TEST.md`; board confirmation pending.

## Internal hopping setup (ZC702, DAC/LO not required)

- Guide: [docs/HOPPING_KIT_TEST_GUIDE.md](docs/HOPPING_KIT_TEST_GUIDE.md).
- `scripts/prepare_hop_ila.tcl`: passive probes in the current validated audio project; no synth/impl.
- Separate ELF: `scripts/build_hop_diagnostic.py`, public test keys, no audio/SD.
- `scripts/verify_hop_ila.py`: PRF/FTW/CDC/dwell/64 channels; `scripts/verify_dds_ila.py`: internal DDS sine.
- RTL128 hops PASS; CSV checker12 cases, DDS checker7 cases, C firmware6 modes PASS.
- Board capture pending; synthetic fixtures and simulation are not board evidence.
