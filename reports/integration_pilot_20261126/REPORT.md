# Pilot tích hợp PRF/rekey và kiểm WAV — 26/11/2026

**Hoàn tất3cặp pilot trên bit hiện tại;WAV đã sao lưu và so từng mẫu trên PC.**
Không đo RF,không sửa RTL/firmware hoặc input SD trong lượt này.

## Cấu hình và phạm vi

S1:audio nén/mã hóa/xác thực,hoppingPRF hoạt động,không rekey trong lượt.
S2:giốngS1,thêm3rekey in-flight.S1/S2 đo ảnh hưởng rekey,không tách riêng ảnh hưởng PRF.
Bundle:`reports/new_image_board_20261125_231625/manifest.json`,bit046b2e…;ELF/PSinit/input giữ nguyên và kiểm hash.
PCM16 mono48kHz,1248533mẫu;clock20/200MHz danh định,64kênh IF10–30MHz,100hop/s danh định.
Protocol khóa trước khi đo:`protocol.json`;3cặp theo thứ tựB/R,R/B,B/R,mỗi lượt nạp/tạo phiênKEM mới.
Thêm1baseline phục hồi,không tính vào thống kê3cặp;không có attempt thất bại trong pilot này.

## Kết quả trên board

| Chỉ tiêu | Kết quả |
|---|---:|
| Cặp pilot thành công |3/3|
| Lượt chính thành công |6/6|
| Rekey in-flight |9/9|
| Sai lệch observed−target |0slot,cả9lần|
| Khung xác thực mỗi lượt |39040|
| Lỗi MAC |0|
| CRC đầu ra |8c2eec53,đúng mô hình|
| KEM mỗi lượt |1phiên mới|

Raw UART đã được bộ phân tích độc lập đối chiếu với từng receipt:số mẫu/block/frame/sequence,
CRC,epoch,target/observed slot,busy và trạng thái cuối đều đúng.Test chèn lỗi đã PASS trước khi chạy kit.

| Cặp | Baseline worker µs | 3rekey worker µs | Rekey−baseline µs |
|---|---:|---:|---:|
|1|2847916|2839737|−8179|
|2|2845543|2839899|−5644|
|3|2839775|2839781|+6|

Median worker:baseline2845543µs,rekey2839781µs.Median chênh lệch theo cặp là−5644µs.
Đây là pilot n3,có dao độngI/O;số âm không chứng minh rekey làm hệ thống nhanh hơn hoặc không tốn tài nguyên.
Worker time không gồm KEM và publishfile;không phải độ trễ audio thời gian thực.
KEM đo được5526–5530µs,KDF khởi tạo200–201µs.
max_gap_us là cực đại khoảng worker quan sát RX reap:baseline16328–41396µs,rekey11445–23351µs;không phải dropout audio đã đo.
Trường wait_us của9rekey là152461–165028µs,bao gồm quá trình chờ chuyển theo slot;không dùng như thời gianCPU tính khóa hoặc chi phíAES riêng.

## Đối soát WAV trên PC

Đã chuyển SD sang PC sau khi baseline cuối dừng sạch.Sao lưu trước khi phân tích;không sửa thẻ hoặc filesystem.

| Nhóm tệp | Số tệp | Mẫu/tệp | Mẫu sai |
|---|---:|---:|---:|
| Pilot và baseline phục hồi:AR0114–AR0120 |7|1248533|0|
| Lượt bản mới còn chờ:AR0105–AR0113 |9|1248533|0|

Mỗi tệp được kiểm mono/PCM16/48kHz/đúng chiều dài,so toàn bộ PCM với mô hình codec/FIR từ input gốc.
Hash nguồn SD,bản sao và đọc lại phải khớp;kết quả này mạnh hơn chỉ kiểm CRC trên board.
Không tính hàng triệu mẫu tương quan thành số thử độc lập;thống kê pilot vẫn là3cặp.
Backup:`card_wavs/`,`earlier_new_image_wavs/`;kết quả máy đọc:`pc_wav_comparison.json`,`earlier_pc_wav_comparison.json`.

## Chi phí phần cứng PRF đã tách được

Đã sao bit từ run production và kiểm SHA256 khớp đúng bit046b2e… của pilot trước khi đếm netlist.

| Phạm vi | LUT | FF | BRAM | DSP |
|---|---:|---:|---:|---:|
| EngineAES riêng choPRF:hop_core |2227|1693|0|0|

Đây là số in-situ theo hierarchy,không bao scheduler/timer,CDC,bảngFTW,HKDF ởARM hoặc ILA.
Không phải chênh lệch tài nguyên khi tắtPRF;flow synthesis có thể tối ưu khác khi loại một khối.
Chưa cóS0bypass/trace replay giữ nguyên lịch hop,nên chưa kết luận throughput/điện năng tăng riêng doPRF.
Không cộng sốPRF vào bảng DDS rồi gọi là cùng chức năng với lõi bài báo13LUT.

## Đối chiếu bộ dữ liệu30cặp đã có

`reports/integration_measurement_20261119_resume/analysis_all.json` xác nhận60lượt chính thành công/30cặp,
chia2cohort trước/sau lỗi mount;1attempt mount thất bại được giữ riêng,không xóa khỏi lịch sử.
Hồ sơ cũ đã kiểm raw UART và WAV trên PC;không cần chạy lại chỉ vì bản ghi nhớ ban đầu dừng ở15cặp.
Bit cũac8277b… khác bit mới046b2e…;không gộp pilot mới như cùng cấu hình hoặc gọi pilot n3 là30cặp mới.
Nếu cần CI/P95 riêng của bit mới thì phải mở cohort đủ số lượt,khóa lịch trước;chưa suy từ pilot.

## Trạng thái cuối và bước tiếp

Baseline phục hồi AR0120.WAV PASS,quiesced=true,COM3 đã mở lại và nhả.SD hiện ở PC,đã backup xong.
Không có tiến trình đo board của agent đang chạy;không tự đóng GUI Vivado của user.
Đã đủ để lập bảng DDS cùng điều kiện,bảng tài nguyênPRF,bằng chứng rekey đúng và WAV không sai mẫu.
Bước tiếp là chốt báo cáo/slide/đóng góp với bộ dữ liệu30cặp cũ tách riêng pilot mới.
S0PRFoff chỉ cần bổ sung nếu muốn kết luận nhân quả về overheadPRF;RF và thuật toán mới ngoài phạm vi hiện tại.

Bản tổng hợp2trang dùng cho báo cáo:`TONG_HOP_KET_QUA_DOI_CHUNG_ZC702_20261126.docx` và bảnPDF cùng tên.
