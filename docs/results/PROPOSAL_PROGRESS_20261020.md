# Đối chiếu đề cương v2 với tiến độ — 20/10/2026

Nguồn: `Measure/De_cuong_do_an_tot_nghiep_v2.docx`, mục2/4/5/6/7/8; không sửa bản đề cương.
Kết luận: đường số SD/DMA/audio/crypto và hopping riêng đã có bằng chứng phần cứng;
chưa khép phạm vi SD->DAC và bộ phép đo FIR/phổ/độ trễ mà đề cương yêu cầu.
Không quy đổi tiến độ thành phần trăm khi chưa có trọng số/tiêu chí nghiệm thu.

## 1. Phạm vi thật của đề cương
- Mục7: dừng ở baseband/IF, xuất DAC; chưa có khuếch đại công suất/anten phát xạ.
- Mục6: sản phẩm gồm bitstream với DAC3171, C/menu/SD/DMA, luồng SD->DAC và bộ số liệu.
- Hai nút Initiator/Responder và OTA không phải tiêu chí bắt buộc được nêu trong đề cương v2.
- ML-KEM/HKDF/TRNG,AEAD,epoch32/rekey,SG/N8 là phần mở rộng so với mô tả ban đầu.

## 2. Đối chiếu các mục tiêu
| Hạng mục đề cương | Bằng chứng hiện có | Kết luận |
|---|---|---|
| FATFS,WAV,AXI DMA/Stream,menu ARM | SG streaming N8,305 BD,AR0023,WAV48kHz; receipt streaming | Đạt trên loopback số hữu hạn |
| ADPCM encoder/decoder,FIR | AR0003/4 baseline/rekey khớp từng mẫu mô hình; các lượt SG tiếp theo có hồ sơ riêng | Đúng chức năng số; chưa đủ phép đo lợi ích FIR |
| AES phần cứng và thử sai khóa | CCM gating/wrong-key/tag/replay đã có simulation; board hợp lệ MAC0 | Cần ca âm tính board với bằng chứng không publish |
| DDS/hopping,clock200MHz,IF tới90MHz | Board16/10 mode1/4/7,1024 hop/64 kênh mỗi mode,FTW/CDC/sin PASS | Đạt đường số trên bit diagnostic riêng |
| Toàn luồng SD->DAC3171 | Streaming20/10 là loopback; chưa có hồ sơ DAC/analog hiện tại | Chưa xác nhận mục tiêu tích hợp đến DAC |
| Bộ số liệu ILA/phổ/chất lượng/độ trễ | Có hopping số,CRC/model,SD latency; số liệu audio/phổ cũ chưa gắn với bit SG mới | Còn cần chuẩn hóa và đo bổ sung |

## 3. Bốn câu hỏi nghiên cứu
| RQ | Trạng thái | Phép kiểm còn thiếu để trả lời đúng phạm vi |
|---|---|---|
| RQ1: liên tục,không mất mẫu/overflow đến DAC | Đạt một phần:1,248,533 mẫu,39,040 auth frame,MAC0,3 rekey,CRC8c2eec53 | So từng mẫu AR0023; soak streaming; quan sát FIFO/backpressure và pacing/đầu ra DAC |
| RQ2: chỉ khóa đúng phục hồi nội dung | Đường hợp lệ board PASS; ca sai khóa/Tag có simulation | Board wrong-key/Tag lỗi: không giải phóng dữ liệu sai,không WAV lỗi,TMP được xử lý sạch |
| RQ3: FIR cải thiện so với không FIR | Chưa có bộ A/B có truy vết cho build hiện tại | Cùng input/codec,so trước/sau FIR,căn delay/gain; SNR/MSE và phổ cùng dải đo |
| RQ4: phổ DDS đúng mode/dải IF | Mode1/4/7 số đã PASS trên bản diagnostic | Liệt kê đầy đủ mode cam kết; phổ IF/DAC và kiểm tích hợp audio+hopping trên build cuối |

## 4. Số liệu đã đối chiếu và giới hạn
- STREAMING_REKEY_BOARD_20261020.json:1,248,533 mẫu/48kHz,305 block,39,040 auth,MAC0.
  Epoch2/3/4 chốt slot37/53/69; ARM/switch đều busy3; output0:/AR0023.WAV,CRC8c2eec53.
- Receipt ghi CRC output khớp model; không chứa phép so từng mẫu WAV AR0023 trên PC.
- Thời lượng audio=26.0111s; elapsed vòng worker=2.839737s (không gồm toàn bộ setup/finalize).
  Đây là processing throughput; chưa suy ra pacing48kHz hoặc độ trễ audio đầu-cuối qua DAC.
- SD_LATENCY_20261020.json:10,313 thao tác,max stall26.543ms; số đo thẻ/cấu hình của lượt probe.
  So với85.333ms/block là ngân sách tham khảo,không phải bảo đảm mọi stall tương lai đều được chặn.
- Hopping16/10 dùng bit SHA d5395fba...; SG20/10 dùng ac82777b...; là hai mốc khác nhau.
  PASS hai phân hệ riêng chưa thay phép thử tích hợp audio/hopping/DAC trên cùng build.
- Measure/SNR.txt có MSE0.006120,SNR5.745016dB,delay130 mẫu nhưng thiếu cặp không-FIR.
  Không dùng SNR đơn lẻ để kết luận FIR cải thiện; cần truy vết input,bit,script,cấu hình đo.
- Số LUT/FF/BRAM/DSP,WNS,công suất và phổ trong đề cương/mẫu báo cáo cũ chưa được xác nhận lại
  cho SG build hiện tại; không suy công suất dBm từ ILA khi thiếu hiệu chuẩn chuỗi đo.

## 5. Những mô tả cần đồng bộ khi viết báo cáo
1. Diagram đề cương đặt AES trước ADPCM nhưng phần lời nói nén trước mã hóa;
   dùng đúng luồng hiện tại:ADPCM->AES-CCM->RX verify->ADPCM decode->FIR.
2. Nạp khóa AES từ SD đã được thay bởi KEM/session/HKDF; mô tả thay đổi kiến trúc này rõ ràng.
3. Sai khóa với AEAD phải bị từ chối trước công bố bản rõ; tiêu chí nghe nhiễu không đủ.
4. Nêu tên mode như profile thử nghiệm; giới hạn phát biểu theo capture và phép đo thực có.
   Phân biệt IF10–90MHz (span80MHz) với tần số cực đại90MHz và clock danh định200MHz.
5. GAP-01 trong STATUS đang mô tả V2; đặc tả V3 đã epoch32,rekey theo slot và test carry255->256.
   Cần phân biệt lịch sử V2 với trạng thái V3 thay vì coi đây là thiếu sót chung của bản đang chạy.
6. Feature SD ghi FreeRTOS nhưng bàn giao/mã worker là baremetal cooperative; đã sửa mô tả này.

## 6. Thứ tự đề xuất trước khi mở rộng
1. Lưu mốc PASS và chuẩn hóa bảng bằng chứng; lấy AR0023 so từng mẫu PC.
2. Soak/fail-closed trên streaming hiện tại,thêm A/B FIR và đo delay có định nghĩa rõ.
3. Xác nhận điều kiện phần cứng DAC3171; hoàn tất phép thử SD->DAC/IF và phổ theo đề cương.
4. Chốt báo cáo:binding bit/ELF/input/script/receipt,STA/utilization hiện hành qua API/tóm tắt hợp lệ.
5. Hai nút/OTA là hướng mở rộng sau khi thống nhất điều chỉnh phạm vi; chưa ưu tiên trước các RQ còn thiếu.

Giữ nguyên bit SG đã xác thực; không chạy board,build hoặc sửa logic trong đợt đối chiếu này.

## Hồ sơ tham chiếu
- `../AI_HANDOVER_STREAMING_REKEY_20261020.md`; `STREAMING_REKEY_BOARD_20261020.json`.
- `HOPPING_BOARD_PASS_20261016.md`; `SD_LATENCY_20261020.json`; `SG_WAV_PC_20261020.json`.
- `../features/rekey-v3.md`; `../features/duc-chain.md`; `../features/sd-multibuffer.md`.
