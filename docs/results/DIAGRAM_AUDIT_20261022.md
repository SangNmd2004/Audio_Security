# Rà soát sơ đồ và tính chính xác — 22/10/2026

Phạm vi: ba báo cáo kiến trúc/đánh giá/sơ đồ; chỉ sửa tài liệu, không đổi mã hoặc chạy board.
Mức bằng chứng: BOARD=thực nghiệm kit, SIM=RTL simulation, HOST=test/mô hình trên PC.

## Các sai lệch đã xác định

| Mục | Mô tả cần sửa | Kết quả đối chiếu mã |
|---|---|---|
| Phiên KEM board | Vẽ handshake PC–ZC702 như đang triển khai | main C KeyGen/Encaps/Decaps trên cùng ARM |
| Test hai vai trò | Gắn nhãn liên kết live/OTA | test_two_node_digital_link chạy cả vai trò A/B trên PC |
| Xóa sk PC | Vẽ xóa ngay sau Decaps | PCReceiverNode giữ sk và master_ss |
| Ratchet | Ghi firmware đã ratchet và đạt PFS | C giữ master cố định; ratchet là mô hình test riêng |
| Chứng minh PFS | Ghi đã quét sạch khóa cũ/RAM | Test giữ keys/master; except Exception nuốt cả AssertionError |
| WAV PC | Vẽ pipeline audio và fail-closed hoàn chỉnh | export_wav ghép payload, thiếu codec/FIR và guard auth_err |
| CCM | Vẽ MAC trên ciphertext, giải mã sau xác thực | RX giải mã nội bộ trước; CBC-MAC dùng plaintext; chỉ RELEASE sau VERIFY |
| RX replay/keys | Vẽ replay_err riêng và cửa sổ3 khóa | RTL có auth_error chung, active+pending; PC model khác RTL |
| Rekey | TX/RX swap cùng tick và xóa pending tức thì | TX switch theo slot; RX promote theo frame đã xác thực; TX chưa xóa mọi pending bank |
| Độ liên tục | Gọi median/P99/0.129% là thống kê đo; cam kết50ns/no-gap | Analyzer tự sinh gap bằng công thức; không đọc chuỗi timestamp thực nghiệm |
| Domain | Gán MSB=0/1 cho khóa AES | MSB tách miền thuộc block đầu vào AES; HKDF tách nhãn khóa |
| Pool | Vẽ một buffer TX chuyển thành RX | Hai lane riêng; TX FREE sau MM2S, RX FREE sau SD writer |
| Stall | Cam kết682.7ms/no-overrun từ N8 | Chỉ thời lượng danh nghĩa; test bỏ vòng writer, không wall-clock delay |
| Orphan startup | Ghi main dọn mọi TMP lúc boot | Helper cleanup chỉ được định nghĩa trong harness test |
| Abort TMP | Log ghi TMP cleaned nên sơ đồ vẽ đã unlink | Worker failed không gọi worker_finish/reader_close/writer_finish |
| SD fail-closed | Vẽ đã xử lý mọi lỗi sync/close | Streaming writer bỏ qua mã trả về f_sync/f_close |
| Tail/đếm | Vẽ đầy đủ mọi độ dài/đếm frame | Số block ceil(N/4096); tail28 và final frame/seq guard còn cần test/task |
| T5 | 4.22% tiệm cận1/64; chi-square chứng minh đều hoàn toàn | 4.22% gấp2.70 baseline; kiểm định chỉ chưa bác bỏ giả thuyết tại ngưỡng chọn |
| T7 | Dùng44B CCM làm handshake thực tế | 142 khung là giả định mô hình; chưa có transport bootstrap/xác thực peer |
| STA | Gán+0.109/+0.049ns cho bộ SG đã lưu | Receipt SG gắn bit SHAac827… ghi+0.134/+0.017ns; không trộn artifact |

## Nguồn đã đọc trực tiếp

- rekey_v3_main.c: 45–81; rekey_v3_session.c: 6–62; rekey_v3_session.h: 6–16.
- scripts/pc_receiver_node.py: 47–79, 114–144; tests/test_two_node_digital_link.py: 28–119.
- tests/test_forward_secrecy_ratchet.py: 18–49, 59–87, 100–130.
- rtl/aes_ccm_stream_wrapper_v3.v: 20–63, 120–170; rtl/loopback_rx_wrapper_v3.v: 125–195.
- rekey_v3_hw.c: 53–90; rekey_async.c: 10–60.
- sd_stream_worker.c: 13–62, 162–290; audio_ram_file.c: 148–178, 209–277.
- sg_ownership.c: 78–178; sg_xilinx.c: 157–180; tests/test_sd_stall_and_orphan.py: 27–38, 106–123, 163–194.
- scripts/analyze_dma_rekey_continuity.py: 28–55, 82–100: tự sinh gap và gán nguyên nhân SD flush.
- Receipt: STREAMING_REKEY_BOARD_20261020.json, SD_LATENCY_20261020.json, SG_BOARD_PASS_20261020.md.

## Kiểm chứng tài liệu

- 12/12 sơ đồ Mermaid render SVG thành công bằng mermaid-cli 12.0.0; kiểm ảnh kiến trúc/rekey/worker.
- Kiểm 70 liên kết nội bộ, fence/details và UTF-8 PASS; trang dài nhất 107 dòng.
- `python scripts/check_loc.py`: 0 FAIL, 7 WARN; không sửa các file ngoài phạm vi để dọn cảnh báo.
- Giữ mã nguồn hình trong 7 trang docs/diagrams; cấu hình tại [render-config.json](../diagrams/render-config.json).
- `python scripts/run_tests.py`: lần đầu 11/12 do entropy TIMEOUT; chạy riêng PASS, chạy lại 12/12 PASS.
- PASS của test ratchet vẫn có giới hạn ca âm đã nêu; không dùng số tổng làm chứng minh PFS.
- Chỉ sửa tài liệu/hình; chưa thay logic hoặc chạy lại fault injection board.
