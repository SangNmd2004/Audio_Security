# Kiểm chứng cuối miền số — 29/11/2026

Hồ sơ duy nhất của đợt bổ sung: `reports/final_validation_20261129/`. Không sửa logic RTL/firmware, không chạy synth/impl hoặc mở RF/audio live.

## Bằng chứng timing đúng bit

`scripts/final_timing_audit.py` và `.tcl` mở routed checkpoint D:/PVHop, xuất báo cáo và re-export bit sang folder mới. Bit run gốc khớp SHA-256046b2e…; payload cấu hình re-export khớp hoàn toàn payload bit đã đo. Không chỉ suy quan hệ từ tên file hoặc vị trí checkpoint.

Attempt1 dừng vì Tcl redirect không được hỗ trợ; giữ log, sửa cú pháp và attempt2 hoàn tất. Setup+0,150ns/hold+0,011ns trên các đường được ràng buộc; DRC0Error/0Critical,CDC0Critical. Có79DRCWarning/22Advisory và160CDCWarning, không suppress.

96no_clock/192internal-unconstrained thuộc RO-TRNG. DAC_SDO thiếu input delay,17output DAC thiếu output delay. CDC-6/15 warning ở các cặp clock debug-hub; cặp chức năng20/200MHz có cấu trúc synchronized. Không coi đây là full analog IO/RO timing closure hoặc chứng nhận entropy.

## CCM KAT và RX gating

- Fixture `tests/fixtures/ccm_v3_kat.json`:4vector cố định của dự án, ciphertext/tag được kiểm bởi cryptography và PyCryptodome.
- Mẫu ACVP NIST được pin commit/hash để kiểm software oracle; payload32/AAD32 của mẫu đó khác payload16/AAD12 của RTL. Không gọi4vector dự án là KAT NIST chính thức.
- `tests/test_ccm_v3_kat.py`:4vector PASS,1408single-bit corruption bị oracle từ chối.
- `scripts/final_ccm_kat.py`:TX khớp4frame cố định;RX chỉ release4frame hợp lệ,không release20frame sửaepoch/sequence/slot/ciphertext/tag.
- Testbench TX inject trạng thái seq/slot để kiểm encoding byte-level; không dùng test đó làm chứng minh lịch rekey. Giữ test V3 gốc cho stall/rekey/expiry/overflow.
- Endianness wire là big-endian choepoch/sequence/slot; MMIO key word0LSB là giao diện khác,không được nhầm.

## DDS và rekey

`scripts/final_evidence_scope.py` tính một lớp hoán vị pha chung choTW53/73/151 và phân biệt SFDR đã đo với bướcFTW tính toán. Không thêm số SFDR cho nativeFTW28 chưa đo. HopplanP28 có64FTW ngoài lưới chung;P10 làm tròn vẫn có64tần số riêng nhưng có sai số lượng tử. Các số này là tính toán,không phải capture mới.

RTL guard≥2slot,driver guard≥8slot sau staging,target cách nhau16slot là ba đại lượng khác nhau. Slot software đọc sau khi nhận epoch đổi không phải timestamp switch phần cứng; giữ tiêu chí0..1của cohort cũ và các chứng cứILA riêng. Số MAC fail trước CPU abort là số frame bị loại,không phải plaintext lọt. Worst-case abort latency chưa đo và không có hard-real-time claim.

## Receipt và demo

Host receipt gắn UTC, base commit và hash nguồn của working tree có test mới; không coi base commit là toàn bộ thay đổi. Đợt cuối có19/19nhóm chức năngPASS,4/4unitRTL V3PASS và KAT bổ sungPASS; LOCFAIL được ghi riêng. Receipt kỹ thuật được publish,khác audit dọn thư mục đangignore. Bảng đối chiếu blobGit/workingtree giải thích khác biệt line ending khi có.

Protocol demo khóa thứ tựbaseline/3rekey/baseline,phiênKEM mới mỗi lượt,giữ mọi attempt. Lượt đầu guard không nhậnAPU,dừng trước reset/nạp/audio; sau power-cycle do user xác nhận mới mởattempt2. Trạng thái cuối xem `demo_02/summary.json`;không thay lượt fail bằng lượt pass trong hồ sơ.

WAV demo mới chỉ kiểm board readbackCRC/model trừ khi có PC comparison riêng;không gộp vào16WAV cũ. Nạp bundle lab hiện có với nguồnTRNG chưaASSESSED;không nhận an toàn production hoặc peer authentication.
