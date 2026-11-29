# Đối chứng BPSK–DDS theo bài báo: đã dựng và kiểm tra

Thực hiện đêm25–26/11/2026. Chỉ dựng một đối chứng chính để giữ phạm vi gọn.

## Nguồn và mức bám sát

Beritelli, Capizzi, Rametta và Napoli: [FPGA Implementation of a BPSK Modulator with Frequency Hopping](https://ceur-ws.org/Vol-3118/p06.pdf), ICYRIME2021, CEUR-WS3118, trang40–44.
Đã kiểm PDF,metadata đại học và tìm theo tên bài/code/RTL/GitHub;chưa thấy liên kết RTL tác giả trong các nguồn đã kiểm.
Đây là bản tái dựng từ mô tả,không khẳng định tương đương từng bit với thiết kế gốc.
Bản PDF đã lưu tại `paper.pdf`,SHA256:e9711a5a50eec70030f4f299f8954d53d7cb14429b1dcdef31a6102f1dd563c2.

## Phần đã dựng

```mermaid
flowchart LR
  TW[Tuning word 10 bit] --> A[Cộng vòng modulo 1024]
  A --> P[Thanh ghi pha 10 bit]
  P --> A
  P --> B[Cộng dịch pha]
  SEL[SEL: 0 hoặc 512] --> B
  B --> ROM[ROM sine 1024 x 10 bit]
  ROM --> Y[Mẫu số 10 bit]
```

Giữ độ rộng pha/ROM và điều chế0°/180° theo Hình4. TW là đầu vào;không tự thêm PRF hoặc LFSR rồi coi là giải pháp của bài.
Chưa đưa tín hiệu qua DAC,LO hoặc bộ lọc analog.

Với pha p,bit b và TW u:

- p tiếp theo=(p+u) mod1024;reset đặt p=0.
- Địa chỉ a=(p+512b) mod1024.
- Q[a]=clip(floor(511.5×(1+sin(2πa/1024))+0.5),0,1023).
- Tần số danh định=u×fclk/1024;phổ thực bị alias nếu vượt Nyquist.

Unsigned offset-binary được chọn phù hợp dáng đồ thị Hình5;reset đồng bộ,ROM đọc đồng bộ có thanh ghi đầu ra.
Đây là các giả thiết được công bố vì bài không cho bảng ROM,rounding/reset/latency chính xác.
Đầu ra đọc pha trước cạnh clock;sample tại cạnh reset đầu tiên còn phản ánh pha cũ.
Tác giả dùngVHDL;bản này dùngVerilog,full-cycleROM và thuộc tính `rom_style="block"`.

## Bằng chứng mới

| Kiểm tra | Kết quả | Ý nghĩa |
|---|---:|---|
| Mẫu RTL so công thức độc lập |70570;0 sai|Đúng mô hình tái dựng đã khai báo|
| Địa chỉ ROM và tuning word phủ |1024 và1024|Kiểm wrap,đổiTW/SEL,reset và pha liên tục|
| FFT coherent |16384 mẫu;bin1168 vớiTW73|Đúng tần số danh định14.2578125MHz tại200MHz|
| SFDR lượng tử hóa mô phỏng |76.642dBc|Một ca TW73;không phải SFDR RF hay bảo đảm cho mọiTW|
| Vivado2020.2,xc7z020clg484-1 |11LUT;10FF;1RAMB18;0DSP|Lõi riêng,không gồm IOB/ILA/PS|
| Sau route,chu kỳ5ns |setup+2.536ns;hold+0.128ns|Đường thanh ghi đến thanh ghi đạt timing nội bộ|
| Sau route,chu kỳ3ns |setup+0.536ns;hold+0.128ns|Đạt mục tiêu STA nội bộ cùng chu kỳ bài báo|

1RAMB18 tương đương0.5BRAM tile;thanh ghi bên trong BRAM không được đếm thành FF rời.
Timing OOC chưa có ràng buộc IO bên ngoài và cây clock đầy đủ của board;không gọi đây là Fmax đo được hoặc full-board timing PASS.
Không lấy200MHz làm tốc độ bit/hop;đó là clock mẫu trong mô phỏng và ràng buộc thành phần.

## Đối chiếu với bài báo

| Chỉ tiêu | Bài báo | Bản tái dựng |
|---|---:|---:|
| LUT |13|11|
| FF rời |31|10|
| BRAM tile |0.5|0.5|
| Chu kỳ STA |3ns|3ns và5ns|
| Setup slack tại3ns |+0.426ns|+0.536ns,chỉ đường nội bộ OOC|
| Điện năng |120mW có hoạt động mô phỏng;147mW vectorless|Chưa đo hoặc ước lượng|

Số của bài lấy từ Hình6–9. Pipeline,IO constraints,package/speed grade và phiên bản tool gốc chưa đủ rõ.
Chênh lệch FF/LUT/timing chưa chứng minh cải tiến;cần giữ khác biệt cấu hình và mapping trong bảng so sánh.
120mW của bài là ước lượng tool,không dùng như số đo điện năng trên kit.
Không so11LUT của lõi này với toàn bộ hệ thống mã hóa/DMA/ILA.

## File và cách dựng lại

- RTL:`research/paper_bpsk/beritelli_bpsk.v`.
- ROM/mô hình/giả thiết:`research/paper_bpsk/reference.py`.
- Test:`research/paper_bpsk/test_reconstruction.py`;kết quả:`simulation_235522/results.json`.
- Script component:`research/paper_bpsk/build_component.tcl`;phải dùng output directory mới.
- Hai bản route/receipt đã sao lưu tại `component_200/` và `component_3ns/` trong hồ sơ này.
- `artifact_hashes.json` giữ hash nguồn,ROM,PDF,receipt và checkpoint.

Chạy từ PowerShell:

```powershell
Set-Location D:/XilinxProjects/project_3
python research/paper_bpsk/test_reconstruction.py
$fhStamp = Get-Date -Format yyyyMMdd_HHmmss
& D:/Xilinx/Vivado/2020.2/bin/vivado.bat -mode batch -source research/paper_bpsk/build_component.tcl -tclargs "D:/FHRef_$fhStamp" 5.000
```

## Bước tiếp theo để lấy số liệu so sánh

1. Tạo harness đo riêng dùng clock200MHz,stimulusTW/SEL và ILA;giữ nguyên lõi đối chứng,đếm riêng chi phí công cụ quan sát.
2. Nạp kit,capture TW/SEL/mẫu thực và kiểm lại bằng công thức;đo độ trễ/cycle khi đổiTW/SEL.Không cần DAC/LO hoặc đổi input SD.
3. Cấp cùng bộTW/SEL/clock/cửa sổ đo cho khối DDS/BPSK tương ứng của hệ thống hiện tại;so riêng độ phân giải,tài nguyên,timing và đáp ứng đổi tần/pha.
4. Báo cáo chức năng bổ sung của hệ thống hiện tại(mã hóa,xác thực,rekey,hopping có khóa) cùng chi phí;không gán chúng cho bài đối chứng.

Chưa có capture vật lý của lõi đối chứng,chưa có BER/điện năng/khả năng chống nhiễu đo mới.
Lượt này không nạp hoặc reset kit,không mở COM3 và không thao tác SD;hệ thống đang có trên board được giữ nguyên.
