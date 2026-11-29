# Đã nạp và đo lõi đối chứng BPSK/DDS trên ZC702

Ngày26/11/2026. Kết quả cuối: **BOARD_PAPER_BPSK_DIGITAL_REANALYSIS_PASS**.

## Kết quả chính

| Phép đo vật lý | Kết quả |
|---|---:|
| Tổng mẫu số đã đối chiếu | 12.288 |
| Mẫu sai so công thức | 0 |
| Qualified lần1 | 4.095 record qualified +1record trigger |
| Qualified lặp | 4.095 record qualified +1record trigger |
| Độ phủ mỗi cửa sổ qualified | 1.024TW ×2SEL =2.048 cặp |
| Dense | 4.096 mẫu liên tiếp,đúng từng cycle |
| Chuyển TW/SEL trong dense | 64/128 lần |
| Clock mẫu | 200MHz danh định từ PSFCLK1 |

Các mẫu vật lý khớp công thức tích lũy pha và ROM đã khai báo cho bản tái dựng.
Không lấy kết quả mô phỏng thay cho capture kit;CSV gốc và bit/LTX/XSA đều được giữ trong thư mục này.
Hai cửa sổ qualified dùng cùng stimulus xác định trước,không phải hai tập thử ngẫu nhiên độc lập.

## Lõi và fixture

Lõi tái dựng theo [Beritelli và cs., FPGA Implementation of a BPSK Modulator with Frequency Hopping](https://ceur-ws.org/Vol-3118/p06.pdf).
Giữ pha10bit,ROM1024×10bit và dịch pha0/512;không thêm PRF/LFSR vào thuật toán của bài.
Tác giả không cung cấp RTL tại các nguồn đã kiểm;bảng ROM/reset/latency của bản dựng được khai báo tại `docs/features/paper-bpsk.md`.
Stimulus đo:TW=cycle[15:6],SEL=cycle[5].Dwell64clock và symbol32clock là lựa chọn kiểm thử,không phải thông số tác giả.
Probe vật lý0 có64bit;metadata n/TW/SEL được chốt cùng cạnh clock với mẫu ROM.
Pha kiểm độc lập:p=(32w(w−1)+rw) mod1024,với w=(n>>6)&1023,r=n&63.
Mẫu kiểm:clip(floor(511.5×(1+sin(2π(p+512SEL)/1024))+0.5),0,1023).
SHA256 lõi:8de7b0bc20640071fe5cfb99a358f9daddae462647ca0c42bed8e5bd0076c531.
SHA256 bit:4d484b08a86b1a3fdb0b85f45480957e517beb254f7d749d5fda79f173dcb8b9.

## Vì sao receipt đầu báo FAIL nhưng dữ liệu được xác nhận đúng

Controller ban đầu yêu cầu cả4096 record trong qualified đều có n mod32=15.
Capture dùng trigger all-X tức thời;CSV cho thấy đúng1cờTRIGGER tại record0,record này nằm ngoài pha qualified.
Lần1:record0 có n mod32=10,lần lặp=24;4095record sau mỗi cửa sổ đều có n mod32=15 và cách nhau đúng32cycle.
Dense có4096record liên tiếp,cách nhau đúng1cycle.
Đã kiểm toàn bộ mẫu,metadata và bước cycle,kể cả2record trigger;không xóa hoặc bỏ mẫu nào.
Checker sửa chỉ chấp nhận ngoại lệ record0 khi CSV chứng minh đúng1TRIGGER ở đó;các lỗi mẫu/TW/SEL/valid/thiếu-lặp cycle vẫn bị từ chối.
Test dùng fixture công khai đã PASS,bao gồm trường hợp trigger và các lỗi chủ động.
`result.json` giữ nguyên FAIL ban đầu;`reanalysis.json` lưu kết quả kiểm lại và lý do. Không ghi đè lịch sử đo.

## Timing và trạng thái cuối

Người dùng tự build bit mới và xác nhận timing đạt;theo yêu cầu,agent không chạy lại timing/DRC.
Đã xuất bit/LTX/XSA từ cùng run và xác nhận bit nhúng trong XSA khớp file thực nạp.
Các file `timing.tsv`,`TIMING_CHECK.md`,`timing_check.json` là lần build cũ bị vi phạm ILA;không dùng chúng làm timing của bit mới.
Không gán số slack cũ cho bản mới;chưa có số timing mới được agent kiểm độc lập.

Sau capture đã nạp lại bundle vận hành bit046b2e… và chạy SG baseline bằng phiên KEM mới:

- BOARD_STREAMING_PASS;board_quiesced=true,MAC0,CRC8c2eec53 khớp mô hình.
- WAV mới:`0:/AR0112.WAV`;input SD không thay đổi.
- Receipt:`build/security/rekey_v3_board_runs/hardened_20261126_102330_f630148f/result.json`.
- COM3 đã mở lại và đóng thành công;không để fixture đối chứng chạy thay hệ thống vận hành.

## Giới hạn và bước tiếp

Đây là xác nhận độ đúng của lõi đối chứng trên phần cứng,trước DAC/LO;chưa có RF,BER,điện năng hoặc Fmax đo thực.
Chưa chép WAV mới về PC để so từng mẫu;baseline phục hồi hiện được xác nhận qua readbackCRC và mô hình.
Chưa kết luận hệ thống mình tốt hơn bài báo,tài nguyên của ILA/harness không tính vào lõi bài báo.
Bước tiếp:cấp cùng TW/SEL/clock và cửa sổ đo cho DDS/BPSK tương ứng của hệ thống mình;rồi so độ phân giải,tài nguyên,đáp ứng đổi tần/pha.
Mã hóa/xác thực/rekey/hopping có khóa được báo cáo như chức năng bổ sung kèm chi phí,không coi là chức năng của bài đối chứng.
