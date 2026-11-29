# So sánh DDS trên cùng điều kiện: mô phỏng đã PASS

Ngày26/11/2026. Project chuẩn bị:`D:/FHPair_20261126/fhpair.xpr`.
Chưa build bitstream mới và chưa đo cặp lõi trên kit;không thay bản hệ thống đang nạp.

## Phạm vi đúng của phép so sánh

Bài [Beritelli và cs.](https://ceur-ws.org/Vol-3118/p06.pdf) dùng tích lũy pha10bit,ROM1024×10bit và dịch pha0/180°.
Hệ thống hiện tại dùng DDS Compiler IP;BPSK nằm ở nhánh serializer → lọc/nội suy → nhân với DDS.
Do hai cách điều chế khác nhau,giai đoạn này so riêng **bộ tạo sóng mang DDS**,giữSEL=0.
Không gọi DDS IP thương mại là thuật toán mới của đồ án;đóng góp tích hợp/mã hóa/xác thực/rekey được báo riêng kèm chi phí.

## Điều kiện chung

- Cùng FPGA xc7z020clg484-1 và clock mẫu thiết kế200MHz.
- Cùng lịch tuning word tại từng clock;TW28=TW10×2^18 nên tần số trên lưới chung trùng nhau.
- Cửa sổ TW73 cố định đểFFT,cửa sổ quét1024TW để kiểm đổi tần và pha liên tục.
- ROM/reset của paper giữ nguyên hợp đồng tái dựng;DDS giữ đúng cấu hình project,trong đó không có chân reset.
- Metadata cycle và đầu ra phase DDS dùng để xác định độ lệch pipeline trước khi so mẫu.
- Các TW vượt Nyquist dùng kiểm hoạt động số;không coi1024TW là1024kênh RF độc lập.

## Cấu hình lấy trực tiếp từ project

| Thông số | Bản tái dựng bài báo | DDS hiện tại |
|---|---:|---:|
| Độ rộng pha |10bit|28bit|
| Mẫu hữu ích |10bit unsigned|12bit signed|
| Bus mẫu |10bit|16bit có12bit hữu ích|
| Tuning word |10bit|28bit,trên bus32bit|
| Output |Sine|Sine,Full Range|
| Reset |Reset thanh ghi pha|Has_ARESETn=false|
| Pipeline |Đã khai báo trong mô hình|Latency config9,Auto|

Đã lấy103tham số qua API Vivado,tái tạo IP thật và đối chiếu lại102tham số không gồm Component_Name.
Không đọc/sửa nội dung BD/XCI gốc;không thay IP bằng module sine tự viết.
ACLK metadata gốc là200MHz;GUI DDS_Clock_Rate=100 được giữ nguyên để không thay cấu hình nội bộ.
Trong fixture,clock thực cấp theo thiết kế là200MHz;không dùng100MHz của GUI để quy đổi tần số.
Xem định nghĩa [độ rộng phần cứng](https://docs.amd.com/r/en-US/pg141-dds-compiler/Hardware-Parameters) và [pipeline DDS](https://docs.amd.com/r/en-US/pg141-dds-compiler/Performance) của AMD.

## Kết quả mới: mô phỏng RTL với IP DDS thật

| Chỉ tiêu | Kết quả |
|---|---:|
| Mẫu so sánh |244.934|
| TW đã phủ |1.024|
| Mẫu paper sai so công thức |0|
| Pha DDS so lịch đầu vào |Khớp toàn bộ sau căn pipeline|
| Độ lệch tag của phase và sine DDS |7mẫu|
| RMS chuẩn hóa paper,fit gain/DC |0,000545355|
| RMS chuẩn hóa DDS,fit gain/DC |0,000561042|
| FFT coherent |16.384mẫu,TW10=73,tần số14,2578125MHz|
| SFDR số paper |76,642dBc|
| SFDR số DDS |90,217dBc|

Độ lệch7tag được định nghĩa:đầu ra gắn tag n so với pha lý thuyết tại n−7.
Đây không phải độ trễ audio;không thay giá trị Latency9 của IP bằng7 mà bỏ qua cách gắn tag/chu kỳ nhận dữ liệu.
Mẫu paper được so từng bit;DDS sine được kiểm theo mô hình số và sai số RMS,không khẳng định tương đương từng bit với một ROM lý tưởng.
SFDR cao hơn13,575dB trong **một ca mô phỏng**;RMS tổng thể lại hơi cao hơn.Không kết luận tốt hơn toàn diện hoặc suy SFDR RF.
Hình phổ:[simulation_spectrum.png](simulation_spectrum.png);bản vector:[simulation_spectrum.pdf](simulation_spectrum.pdf).

## Độ phân giải tần số: số tính toán từ mô hình

| Chỉ tiêu tại200MHz | Pha10bit | Pha28bit |
|---|---:|---:|
| Bước tần số fclk/2^N |195.312,5Hz|0,745058Hz|
| Tần số danh định gần20MHz nhất |19.921.875Hz|20.000.000,298023Hz|
| Sai lệch làm tròn |−78.125Hz|+0,298023Hz|

Lưới tần số mịn hơn262.144lần là hệ quả độ rộng pha,không phải số đo độ chính xác oscillator hay sáng tạo thuật toán.

## Project để đo phần cứng tiếp

Hai lõi cùng nằm trong một fixture,được cấp chung TW/clock;PS dùng preset ZC702,không đoán chân DDR.
ILA Native gồm probe0=64bit(paper+cycle+TW),probe1=64bit(DDS sample+phase+valid),probe2=1bit(tick).
Input pipeline ILA1stage áp dụng đồng đều cho các probe;không sửa pipeline thuật toán.
Đã phát hiện ILA defaultAXI làm pin probe1 chỉ32bit dù cấu hình hiển thị64;script sửa Native và kiểm pin thực trước bàn giao.
Reset ngoài đi qua2FF đồng bộ nhả trong RTL;BD có cảnh báo reset nguồn bất đồng bộ,không tự nới timing bằng false path.
Không có DAC/LO/RF hoặc thay input SD trong bước chuẩn bị.

Mở project rồi chạy Tcl Console:

```tcl
source {D:/XilinxProjects/project_3/research/paper_bpsk/build_paired_manually.tcl}
```

Script chạy synthesis rồi implementation/bitstream,jobs1,maxThreads1,strategy Performance_ExplorePostRoutePhysOpt.
Sau khi người dùng build xong:mới xuất bộ bit/LTX/XSA,chụp đồng thời hai đầu ra và kiểm lại trên kit.
Tài nguyên và timing của DDS hiện tại ở cùng phạm vi vẫn cần thu thập;chưa điền số ước đoán.
Baseline vận hành AR0112 từ lượt trước giữ nguyên;COM3 không mở trong lượt chuẩn bị này.
