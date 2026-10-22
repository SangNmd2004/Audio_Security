# Rekey bất đồng bộ: board PASS 2026-10-17

## Phạm vi
ZC702, V3 clock20/200MHz, DMA Simple, preload WAV vào DDR rồi ghi SD sau DMA.
Giữ bit đã PASS; không chạy synthesis/implementation trong chặng này.
Không phải đo DAC/LO, audio live hoặc DMA Scatter-Gather.

## Bằng chứng
- Baseline: `build/security/rekey_v3_board_runs/20261017_192207_3bd75717_ram_baseline`.
- Async: `build/security/rekey_v3_board_runs/20261017_192234_0471f5ca_async`.
- Mỗi thư mục chứa result.json, UART, script nạp và kết quả XSCT; exit0/ID V3/AD12 đúng.
- Input PCM16 mono: 1,248,533 mẫu/48kHz; input CRC32 91b24bc7.
- Baseline AR0001.WAV: epoch1, không rekey; async AR0002.WAV: epoch4, ba rekey.
- Cả hai: 39,019 frame xác thực, sequence cuối39,018, không lỗi MAC, không clipping.
- Output CRC32 8c2eec53 bằng nhau và khớp mô hình codec/FIR độc lập trên PC.
- SD đã đọc lại CRC trước khi rename TMP thành WAV; cuối test thẻ đã đóng/unmount.
- Chưa chạy so từng mẫu hai WAV lấy từ SD trên PC; CRC không thay thế phép so đó.

| Epoch | Slot đích | Slot quan sát | ARM busy | Switch busy |
|---|---:|---:|---:|---:|
| 2 | 92 | 92 | 3 | 3 |
| 3 | 108 | 108 | 3 | 3 |
| 4 | 124 | 124 | 3 | 3 |

busy=3 nghĩa là cả MM2S và S2MM còn hoạt động khi ARM/quan sát chuyển epoch.
Slot quan sát qua ARM, chưa phải phép đo ILA của cạnh chuyển khóa.
KEM chỉ gọi một lần; TX/RX/software cùng epoch4, không còn pending cuối lượt.

## Số đo lượt async
- DMA elapsed 2,832,853us; baseline 2,832,845us.
- Max scheduler step104us; max khoảng poll155us; baseline tương ứng5us/55us.
- KEM5589us, khởi tạo KDF154us. Đây là số đo một lượt, không phải giới hạn worst-case.
- wait_us156823/159968/159916 là thời gian từ arm tới xác nhận, không phải CPU block.
- Scheduler poll chung vòng DMA, không in UART/ghi SD trong khoảng transfer.

## Bộ nạp và checkpoint
Bundle: `build/security/rekey_async_deploy/manifest.json` (async_rekey=true).
- Bit SHA256: ceaedb888a1b042787dd12a585574715205dadc8f79294ebcbe30a9ccf7aac9f
- ELF SHA256: 03744e4fc94736f00ee9c6afd5bbab2d9767e638387563965688084efb572075
- PS init SHA256: 1887ec423b2be956ce4bfec8968d8fc5d368645e27731d58b8ef2d6824693f60
- Snapshot trước sửa: `archive/validated_runs/pre_task014_rekey_v3_20261017.zip`.
- Checkpoint chặng này: `archive/validated_runs/async_rekey_board_20261017.zip` + .sha256.
  Nguồn/receipt/bộ nạp và hai lượt board được đóng gói; nguồn PQC ngoài snapshot, chỉ ghi dependency.

## Tiếp theo
Chuẩn bị SG riêng: descriptor ownership/cache/IRQ, test wrap và fault trước khi build bit mới.
Giữ nguyên mốc V3 và checkpoint này để hồi quy. Chưa đánh dấu SG/long-stall/hopping V3 PASS.
