# TASK-013: Rekey hai tầng V3

Ngày: 2026-10-16. User đã chọn rekey trước SG; agent chuẩn bị và mô phỏng,
người dùng generate bitstream khi được thông báo. Không đo DAC/LO/RF.

## Mục tiêu
ML-KEM một lần mỗi phiên; HKDF chuẩn bị hai khóa epoch; PL chốt theo slot.
Epoch 32-bit, nonce không lặp, RX chỉ nhả dữ liệu sau xác thực.
Không reset ADPCM/FIR. Giữ checkpoint V2, triển khai V3 riêng.

## Các đơn vị công việc có giới hạn
Mỗi đơn vị sửa <=5 file, đọc <=5 source, test trước logic; các cập nhật doc/status
là một phần của từng đơn vị, không mở các nguồn bị AGENTS.md cấm.

1. Đặc tả: phiếu này, features/rekey-v3.md, status/STATUS.md.
2. Session/KDF: rekey_v3_session.h/.c, test, doc tính năng, STATUS.
3. AXI adapter: RTL, test, doc tính năng, STATUS.
4. TX V3: RTL, test/runner, doc tính năng, STATUS.
5. RX V3: RTL, test/runner, doc tính năng, STATUS.
6. Firmware: app/driver/build theo các đơn vị <=3 source + doc/STATUS.
7. Vivado prepare/guide/regression: chia theo ranh giới module, <=5 file/đơn vị.

## Phạm vi đọc
Doc: features/rekey-v3.md; đề cương V3 mục 5.3–5.6 và T8.
Source mỗi đơn vị được liệt kê trong doc tính năng khi có module tương ứng.
Không đọc mlkem_src, BD/XCI, runs/gen, log Vivado thô hoặc dump ILA.

## Kiến trúc được chọn
- Khung CCM: epoch32 || seq32 || slot32 || payload128 || tag128 = 44 byte.
- Nonce: session64 || seq32; seq không reset trong cùng phiên.
- PRF: 0x80 || zero24 || epoch32 || slot32 || zero32, khóa gắn với session qua HKDF.
- ARM dẫn xuất riêng COMSEC/TRANSEC theo session, hướng và epoch.
- TX switch tại slot đích, khóa frame/hop được latch để không đổi giữa phép AES.
- RX có pending key, chỉ chuyển active sau khung epoch mới xác thực thành công.

## Tiêu chí hoàn thành
- KDF cross-check độc lập; test lỗi, epoch/counter overflow và xóa khóa.
- RTL CCM khớp tham chiếu; tag/header/key sai không xuất plaintext.
- Rekey giữa frame/stall không mất/thêm/đảo mẫu; slot chuyển đúng, seq liên tục.
- Firmware build riêng, kiểm tra ID V3 và MMIO; prepare Vivado không chạy synth/impl.
- Báo user generate bit/XSA/LTX mới sau khi các kiểm thử cần thiết PASS.
- Chưa tuyên bố audio liên tục thời gian thực trước chặng DMA SG.

## Kết quả trước build phần cứng
- Session/driver/app/backend, 4 RTL unit và prepare BD đã PASS; hai ELF ARM build PASS.
- RX pending timeout có giới hạn; CLEAR đóng được core busy/armed, giữ lịch sử session.
- Epoch carry 255→256 kiểm tra bằng trạng thái khởi đầu tăng tốc trong testbench.
- Receipt: `build/security/rekey_v3_regression/result.json`; báo cáo trong `docs/results/`.
- Chưa generate bit hoặc nạp V3. User thực hiện guide `docs/REKEY_V3_BUILD_AND_TEST.md`.
- Chưa có PCM/SD board V3 PASS, timing V3 hay kết quả RF; DMA SG vẫn ở chặng sau.
