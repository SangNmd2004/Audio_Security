# Tóm Tắt Khối & Giao Diện Block Design (`design_1.bd`)

Cập nhật lần cuối: 2026-10-15 | File gốc: `project_3.srcs/sources_1/bd/design_1/design_1.bd`

## 1. Danh sách Khối IP Chính & Miền Địa Chỉ (Address Map)
| IP Cell | Loại IP / Thư viện | Địa chỉ Base | Miền Clock | Vai trò |
|---|---|---|---|---|
| `processing_system7_0` | Zynq-7000 PS | M_AXI_GP0 | 50M / 200M | CPU ARM Cortex-A9 điều khiển hệ thống |
| `axi_dma_0` | Xilinx AXI DMA 7.1 | `0x40000000` | 50 MHz | Truyền nhận âm thanh giữa DDR RAM và PL |
| `adpcm_encoder_0` | Custom RTL | `0x40010000` | 50 MHz | Nén âm thanh PCM 16-bit sang ADPCM 4-bit |
| `aes_ccm_stream_wrapp_0` | Custom RTL | `0x40020000` | 50M / 200M | Mã hóa AES-CTR, MAC tag và sinh chỉ số hop |
| `loopback_rx_wrapper_0` | Custom RTL | `0x40030000` | 50M / 200M | Giải mã AES-CTR và tách khung phía thu |
| `ADPCMDeco_ip_0` | Custom RTL (VHDL) | `0x40040000` | 50 MHz | Giải mã ADPCM 4-bit phục hồi âm thanh 16-bit |
| `security_trng_axi_0` | Custom RTL (neoTRNG) | `0x40050000` | 50 MHz | Bộ sinh số ngẫu nhiên vật lý Ring-Oscillator |
| `prf_hopper_top_0` | Custom RTL | `0x43C00000` | 200 MHz | Bộ điều khiển tần số DDS theo chỉ số hop |
| `fir_compiler_0` | Xilinx FIR Compiler 7.2 | AXI Stream | 5 MSPS | Bộ lọc RRC nội suy x4, alpha = 0.35 |
| `cic_compiler_0` | Xilinx CIC Compiler 4.0 | AXI Stream | 200 MSPS | Bộ lọc nội suy CIC x40 đưa lên 200 MSPS |
| `dds_compiler_0` | Xilinx DDS Compiler 6.0 | AXI Stream | 200 MSPS | Bộ tổng hợp số trực tiếp (28-bit phase continuous) |
| `mult_gen_0` | Xilinx Multiplier 12.0 | Pipeline | 200 MSPS | Nhân tín hiệu băng gốc đã lọc với sóng mang IF DDS |
| `axi_quad_spi_0` | Xilinx AXI QSPI 3.2 | `0x41E00000` | 50 MHz | Giao tiếp cấu hình thanh ghi chip DAC3171 |

## 2. Kết Nối Luồng Dữ Liệu Phát (TX Stream Path)
`axi_dma_0/M_AXIS_MM2S` (50 MHz)
  -> `adpcm_encoder_0/s_axis`
  -> `aes_ccm_stream_wrapp_0/s_axis`
  -> `bpsk_mapper_0/s_axis` (1.25 Msps)
  -> `fir_compiler_0/S_AXIS_DATA` (RRC x4 -> 5 Msps)
  -> `cic_compiler_0/S_AXIS_DATA` (CIC x40 -> 200 Msps)
  -> `mult_gen_0/A` (200 Msps)

`aes_ccm_stream_wrapp_0/hop_index[5:0]`
  -> (CDC 50M -> 200M) -> `prf_hopper_top_0/hop_index[5:0]`
  -> `dds_compiler_0/s_axis_phase` (PINC 28-bit)
  -> `dds_compiler_0/m_axis_data_tdata`
  -> `mult_gen_0/B` (200 Msps)

`mult_gen_0/P` -> `dac3171_interface` -> Cổng vật lý LVDS DAC3171 (14-bit @ 200 MSPS).

## 3. Kết Nối Phía Thu Kiểm Chứng (Loopback RX Path)
`aes_ccm_stream_wrapp_0/m_axis`
  -> `loopback_rx_wrapper_0/s_axis`
  -> `ADPCMDeco_ip_0/s_axis`
  -> `fir_compiler_1` (Lọc làm mịn âm thanh)
  -> `axi_dma_0/S_AXIS_S2MM` (50 MHz) -> DDR Memory.
