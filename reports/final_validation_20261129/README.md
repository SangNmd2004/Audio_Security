# Kiểm chứng cuối hệ thống số ZC702 — 29/11/2026

Một ZC702, loopback audio từ SD; không DAC/LO/RF, audio live hoặc peer độc lập. Không sửa logic RTL/firmware, không chạy synthesis/implementation. Giữ cả attempt lỗi công cụ/kết nối.

## Hoàn thành các đầu việc

| Task | Kết quả và bằng chứng |
|---|---|
| 1. Timing đúng bit | `timing_02/summary.json`, `timing_scope.json`: bit046b2e… khớp run gốc và payload re-export từ checkpoint khớp hoàn toàn |
| 2. CCM/RX gating | `ccm/summary.json`, fixture và test:4vector TX khớp,4frame RX đúng,20frame sửa epoch/seq/slot/ciphertext/tag không RELEASE |
| 3. Phạm vi DDS | `dds_scope.json`, `dds_hop_grid_calculated.csv`: ba TW lẻ là một lớp pha; không nhận SFDR native FTW28 từ fixture lưới chung |
| 4. Rekey | `rekey_scope.json`: phân biệt guard2/8,spacing16,slot phần mềm/ILA và không đổi tiêu chí cohort cũ |
| 5. Kiểm thử | `host_final/receipt.json`, source hashes và log; `v3_regression/summary.json` cho4unit RTL; kết quả chức năng tách LOC |
| 6. Tài liệu | README chính, STATUS, đặc tả cuối và nhãn V2 tại regmap/YAML/API cũ đã cập nhật |
| 7. Demo kit | `demo_02/summary.json`, `raw_replay.json`:baseline/rekey/restoration PASS,AR0122/123/124,COM3 nhả |
| 8. Bàn giao | `release_manifest.json`, hướng dẫn `docs/DIGITAL_RELEASE.md`, gói core local và Git source snapshot/hash |

## Timing/DRC/CDC

- Bit SHA-256: `046b2ea1632202718acf1f06eee7cac03d1f332323aeab10f9fb0cc2c06ff42d`.
- Routed DCP SHA-256: `b6966a9991435f54b5d3ed0de72b1d6fc8049b058bef4f29072b1cab864a885f`.
- Payload gốc và re-export cùng SHA-256: `fa9b0887e0472aef452cd1016c41092dc7cfb531f7bee3627b9e0152407fd264`.
- Setup slack +0,150 ns, hold +0,011 ns; các constraint timing hiện có được đáp ứng.
- DRC:0Error/0Critical Warning,79Warning/22Advisory.78warning về DSP pipelining/asynchronous-load,1no-routable-load; không che warning.
- CDC:0Critical,10CDC-6 và150CDC-15 Warning ở cặp clock debug-hub; các cặp chức năng20/200MHz có cấu trúc synchronized.
- 96no_clock/192internal-unconstrained thuộcRO-TRNG;DAC_SDO thiếu input delay,17output DAC thiếu output delay. Không gọi đây là fullRO/analogIOclosure,entropy certification hoặc đoFmax.
- Attempt1 dừng vì Tcl redirect không được hỗ trợ;attempt2 đổi cú pháp và hoàn tất. Hai bộ log được giữ;không thay checkpoint hoặc bit gốc.

## Mật mã

Bốn vector cố định cónonce12/AAD12/payload16/tag16;cryptography vàPyCryptodome cùng xác nhận ciphertext/tag.1.408lỗi mộtbit của toàn bộ frame bị oracle phần mềm từ chối;không ghi thành1.408testRTL.

Mẫu ACVP NIST được pin commit và hash để kiểm softwareoracle ởpayload32/AAD32 riêng của mẫu. Không gọi vector dự án là vector NIST cấp hoặc chứng nhận. TX RTL KAT có inject seq/slot trong testbench để kiểm byte layout;4unitV3 gốc bổ sung stall/rekey/replay/expiry/overflow theo phạm vi test.

## Demo cuối và attempt lỗi

Attempt đầu `demo/` dừng ở guard "Expected exactly one APU" trước reset/nạp/audio;target inspection thấy DAP AP transaction error0x30000021. Kết nối lại1MHz chưa khắc phục;user tắt/bật nguồn,APU/core0 trở lại rồi mới mở `demo_02/`. Không xóa receipt FAIL hoặc gọi thành lỗi dữ liệu audio.

| Lượt | WAV | Worker µs | Frame xác thực | Lỗi MAC |
|---|---|---:|---:|---:|
| Baseline |AR0122|3.707.951|39.040|0|
| Ba rekey |AR0123|2.839.822|39.040|0|
| Phục hồi |AR0124|2.872.810|39.040|0|

Ba rekey target/quan sát phần mềm74/74,90/90,106/106;busy mask3 tại các điểm kiểm. Mỗi lượt1.248.533mẫu/305block,CRC đầu ra8c2eec53,phiênKEM mới.117.120frame tổng,MAC0;UART replay độc lập PASS.

Giữ lượt baseline chậm3,708s,không loại hoặc quy nguyên nhân khi chưa có đối chứng. Đây là một demo theo thứ tựB/R/B,không phải ba cặp thống kê hoặc speedup do rekey.

Board cuối quiesced,baselineAR0124 hoàn tất,COM3 đã mở/đóng lại và nhả. SD giữ trong kit. AR0122–124 chỉ kiểm readbackCRC/model,chưa so mẫuPC và không cộng vào16WAV cũ đã soPC.

## Giới hạn và tái lập

- Không có entropy assessed toàn dải,RF/BER,audio pacing,PFS,peer handshake hoặc boundabort worst-case.
- Hồ sơ DDS vẫn chỉ kết luận SFDR ở các cấu hình/tone đã thử;64FTW hopplan nằm ngoài lưới chung và sai sốP10 làm tròn trongCSV là số tính toán.
- Host receipt có hash nguồn của working tree mới;không dùng basecommit làm định danh duy nhất. LOC FAIL được ghi riêng,không sửa checker để biến thànhPASS.
- Gói core chứa bit/XSA/ELF/PSinit/DCP,input và16WAV cũ đã kiểmPC. Không mặc định chứa toàn bộ dữ liệu chiến dịch cũ hoặc BSP/toolchain sạch.
- [Hướng dẫn bàn giao](../../docs/DIGITAL_RELEASE.md), [đặc tả đợt kiểm](../../docs/features/final-validation.md). Git giữ dữ liệu văn bản;binary theo release manifest được giữ local.
