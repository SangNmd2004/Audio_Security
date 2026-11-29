
# Hướng dẫn thiết kế mô-đun quét tần số tùy chỉnh dải tần (Zynq, 2 lõi ARM)

## 1. Mục tiêu

Xây dựng hệ thống cho phép người dùng chỉ định một dải tần mong muốn `[f_lo, f_hi]` và các tham số quét. Phần cứng PL (FPGA) thực hiện quét theo thời gian thực, còn phần mềm trên PS điều khiển và giám sát, tận dụng cả hai lõi ARM Cortex-A9.

**Giả định:** nền tảng Zynq-7000 (PS có 2 lõi ARM), giao tiếp PS–PL qua AXI4-Lite (theo template trong `ctr.v`), `ctr` và `sweep` dùng chung một miền clock.

## 2. Phân tích hai file hiện có

### 2.1 `ctr.v`: khối điều khiển AXI4-Lite

Đây là slave AXI4-Lite với 7 thanh ghi 32-bit, xuất cấu hình ra ngoài dưới dạng tín hiệu.

| Thanh ghi    | Offset | Tín hiệu          | Ý nghĩa               |
| ------------ | ------ | ------------------- | ----------------------- |
| `slv_reg0` | 0x00   | `enable = bit[0]` | Bật/tắt               |
| `slv_reg1` | 0x04   | `center_bw`       | Tần số tâm           |
| `slv_reg2` | 0x08   | `start_bw`        | Tần số đầu cửa sổ |
| `slv_reg3` | 0x0C   | `stop_bw`         | Tần số cuối cửa sổ |
| `slv_reg4` | 0x10   | `length_bw`       | Độ rộng băng        |
| `slv_reg5` | 0x14   | `step_fc`         | Bước tần số         |
| `slv_reg6` | 0x18   | `numb_step[7:0]`  | Số bước quét        |

Địa chỉ được giải mã từ `axi_awaddr[5:2]`, hỗ trợ tối đa 16 thanh ghi.

### 2.2 `sweep.v`: bộ tạo chuỗi quét tần số

Module này lưu nhiều cấu hình trong BRAM 256 × 224 bit. Mỗi cấu hình là một dải quét, và các cấu hình được duyệt lần lượt.

Bố cục một entry trong BRAM:

| Bit       | Trường        | Ghi chú                                    |
| --------- | --------------- | ------------------------------------------- |
| [223:192] | `start_init`  | Tần số đầu                              |
| [191:160] | `stop_init`   | Tần số cuối                              |
| [159:128] | `center_init` | Tần số tâm                               |
| [127:96]  | `length_init` | Độ rộng băng                            |
| [95:64]   | `step_init`   | Bước tần số                             |
| [63:32]   | `numb_init`   | Số bước                                  |
| [31:0]    | `time_init`   | Thời gian giữ mỗi bước (chu kỳ clock) |

Luồng hoạt động:

1. Ghi cấu hình vào BRAM qua `wea`, `waddr`, `wdata`.
2. Khi `w_done = 1`, `rvalid` được bật và hệ thống chạy.
3. Mỗi dwell (khi `systick` đạt `time_init - 2`), `step` tăng và cả `start`, `stop`, `center` cộng thêm `step_fc`.
4. Sau `numb` bước, chuyển sang cấu hình kế tiếp (`raddr++`), quay về 0 khi đến `w_numb - 1`.
5. Đầu ra `valid` xuất sau khoảng 2 chu kỳ clock.

**Điểm quan trọng:** `sweep` dịch chuyển cả cửa sổ (center, start, stop) lên theo từng bước. Nó không quét từ `start` đến `stop`. Cửa sổ có độ rộng cố định là `length`, còn tâm được đẩy dần từ `center_init`.

## 3. Vấn đề cần xử lý khi tích hợp

| # | Vấn đề                                                                                               | Đề xuất                                                                                               |
| - | ------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------- |
| 1 | `ctr` không có thanh ghi thời gian dwell, nhưng `sweep` cần trường `time_init`             | Thêm`slv_reg7 = DWELL_TIME`                                                                           |
| 2 | Không có khối nối`ctr` với `sweep` (không ai phát `wea`, `waddr`, `wdata`, `w_done`) | Thêm FSM "config loader": khi bit start được ghi, copy các thanh ghi vào BRAM rồi phát`w_done` |
| 3 | `enable` không được dùng trong `sweep`                                                         | Dùng`enable` để gate `w_done`                                                                     |
| 4 | `f_mode` khai báo nhưng không dùng, hệ thống chỉ quét tăng                                   | Bỏ đi hoặc thêm chế độ giảm bằng`step` âm                                                    |
| 5 | Không kiểm tra biên:`numb = 0` làm `n_def` thành 255, `time < 2` gây tràn số              | Kiểm tra ở phần mềm và chặn ở PL                                                                  |
| 6 | `start`, `stop`, `center`, `length` có tính dư thừa                                         | Phần mềm tự tính`start = center - length/2`, `stop = center + length/2`                          |
| 7 | `numb_step` 8-bit, tối đa 256 bước                                                                | Ghi rõ giới hạn trong tài liệu và kiểm tra khi nhập                                              |

## 4. Kiến trúc đề xuất

```
 ┌──────────────── PS (Zynq) ────────────────┐         ┌──────────────── PL ─────────────────┐
 │ CPU0: điều khiển, tính tham số            │ AXI-GP0 │ ctr (AXI4-Lite slave)               │
 │ CPU1: giám sát, log, hoặc kênh quét thứ 2├────────►│   └─► config loader FSM             │
 │ OCM: bộ đệm chia sẻ, IPI/SGI              │         │         └─► sweep (BRAM + bộ quét) │
 │                                           │◄── IRQ ─┤ valid → IRQ_F2P                    │
 └───────────────────────────────────────────┘         └───────────────┬─────────────────────┘
                                                                        │ start/stop/center
                                                                        ▼
                                                             DDS / PLL / bộ tổng hợp RF
```

## 5. Bản đồ thanh ghi đề xuất (sau khi sửa `ctr`)

| Offset | Tên   | Bit                                    | Chức năng                                   |
| ------ | ------ | -------------------------------------- | --------------------------------------------- |
| 0x00   | CTRL   | bit0 = enable, bit1 = start (tự xóa) | Điều khiển                                 |
| 0x04   | CENTER | [31:0]                                 | `center_init`                               |
| 0x08   | START  | [31:0]                                 | `start_init`                                |
| 0x0C   | STOP   | [31:0]                                 | `stop_init`                                 |
| 0x10   | LENGTH | [31:0]                                 | `length_init`                               |
| 0x14   | STEP   | [31:0]                                 | `step_init`                                 |
| 0x18   | NUMB   | [7:0]                                  | `numb_init`                                 |
| 0x1C   | TIME   | [31:0]                                 | `time_init` (số chu kỳ clock mỗi bước) |

Cả 8 thanh ghi trên khớp với 7 trường của một entry BRAM (224 bit) cộng thêm bit điều khiển.

## 6. Tính tham số từ dải tần mong muốn

Đầu vào: dải cần phủ `[f_lo, f_hi]`, độ rộng cửa sổ `L` (`L ≤ f_hi - f_lo`), bước dịch `S`, tần số clock `f_clk`, thời gian dwell `T`.

| Tham số        | Công thức                            |
| --------------- | -------------------------------------- |
| `center_init` | `f_lo + L/2`                         |
| `start_init`  | `center_init - L/2` (= `f_lo`)     |
| `stop_init`   | `center_init + L/2` (= `f_lo + L`) |
| `length`      | `L`                                  |
| `step`        | `S`                                  |
| `numb`        | `ceil((f_hi - f_lo - L) / S) + 1`    |
| `time_init`   | `T × f_clk`                         |

Thời gian quét: `T_dwell = time_init / f_clk`, `T_sweep = numb × T_dwell`.

**Ví dụ:** `f_lo = 100 MHz`, `f_hi = 200 MHz`, `L = 20 MHz`, `S = 10 MHz`, `f_clk = 100 MHz`, `T = 1 ms`

| Tham số                       | Giá trị                                |
| ------------------------------ | ---------------------------------------- |
| `center_init`                | 110 MHz                                  |
| `start_init` / `stop_init` | 100 MHz / 120 MHz                        |
| `numb`                       | ceil(80/10) + 1 = 9                      |
| Tâm cuối                     | 110 + 8 × 10 = 190 MHz (stop = 200 MHz) |
| `time_init`                  | 100 000 chu kỳ                          |
| `T_sweep`                    | 9 ms                                     |

**Chuyển sang mã tuning word cho DDS** (phase accumulator `PHASE_W` bit):

`FTW = round(f × 2^PHASE_W / f_clk)`

Ví dụ: `f = 30 MHz`, `f_clk = 100 MHz`, `PHASE_W = 32` → `FTW = round(0.3 × 4 294 967 296) = 1 288 490 189`. Độ phân giải tần số là `f_clk / 2^32 ≈ 0.023 Hz` khi `f_clk = 100 MHz`. Lưu ý `f < f_clk / 2` để không vi phạm Nyquist.

## 7. Phân công phần mềm trên hai lõi ARM

| Lõi | Vai trò             | Công việc cụ thể                                                                         |
| ---- | -------------------- | -------------------------------------------------------------------------------------------- |
| CPU0 | Điều khiển        | Nhận dải tần từ người dùng, tính tham số, ghi thanh ghi AXI, bật`start`          |
| CPU1 | Giám sát / xử lý | Nhận ngắt khi`valid` lên, ghi log hoặc đo thực tế, hoặc chạy kênh quét thứ hai |

**Đồng bộ giữa hai lõi:**

- Dùng bộ đệm chia sẻ trong OCM với hai bản tham số (double buffer) và cờ `ready` để tránh đọc dở.
- Dùng IPI/SGI để báo hiệu giữa hai lõi.
- Cache: khai báo biến chia sẻ là `volatile`, hoặc flush cache trước khi đọc/ghi vùng nhớ chia sẻ.

**Ví dụ ghi thanh ghi (bare-metal):**

```c
#define SWEEP_BASE  0x43C00000u   /* Kiểm tra lại trong Vivado Address Editor */
#define REG_CTRL    0x00u
#define REG_CENTER  0x04u
#define REG_START   0x08u
#define REG_STOP    0x0Cu
#define REG_LENGTH  0x10u
#define REG_STEP    0x14u
#define REG_NUMB    0x18u
#define REG_TIME    0x1Cu

static inline void wr(uint32_t off, uint32_t v) {
    Xil_Out32(SWEEP_BASE + off, v);
}

void set_band(uint32_t f_lo, uint32_t f_hi, uint32_t L,
              uint32_t S, uint32_t time_cycles) {
    uint32_t center = f_lo + L / 2;
    uint32_t numb   = (f_hi - f_lo - L + S - 1) / S + 1;  /* ceil */

    if (numb == 0 || numb > 256 || time_cycles < 2) return;  /* chặn đầu vào */

    wr(REG_CENTER, center);
    wr(REG_START,  center - L / 2);
    wr(REG_STOP,   center + L / 2);
    wr(REG_LENGTH, L);
    wr(REG_STEP,   S);
    wr(REG_NUMB,   numb);
    wr(REG_TIME,   time_cycles);
    wr(REG_CTRL,   0x3);  /* enable=1, start=1 */
}
```

## 8. Kiểm thử

- **Testbench:** kiểm tra chuỗi `start`, `stop`, `center` theo đúng bước `step`, số bước bằng `numb`, chuyển cấu hình đúng, và reset giữa chừng.
- **Trường hợp biên:** `numb = 1`, `numb = 256`, `time_init < 2`, `step = 0`, và `L` lớn hơn băng cần phủ.
- **Trên phần cứng:** dùng máy phân tích phổ hoặc SDR để đo tần số thực tế và so với FTW tính được.
- **Gỡ lỗi:** chèn ILA lên `start_bw`, `stop_bw`, `center_bw`, `valid`.

## 9. Mẫu prompt để giao cho AI

```
Thiết kế mô-đun quét tần số trên Zynq-7000 với PL + PS (2 lõi Cortex-A9).
- Đầu vào: dải [f_lo, f_hi], cửa sổ L, bước S, thời gian dwell T, f_clk.
- Dùng ctr.v (AXI4-Lite) mở rộng thêm thanh ghi TIME và bit start trong CTRL.
- Thêm config loader FSM để copy thanh ghi vào BRAM của sweep.v và phát w_done.
- Kiểm tra biên: numb ∈ [1, 256], time ≥ 2, L ≤ f_hi - f_lo.
- Phần mềm: CPU0 điều khiển và tính tham số, CPU1 nhận IRQ khi valid và ghi log.
- Xuất: Verilog (top wrapper + ctr + sweep + FSM), testbench, và C bare-metal.
```
