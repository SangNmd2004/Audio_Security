# Hướng dẫn Kỹ thuật Sử dụng Vivado ILA (Integrated Logic Analyzer)

Sau khi bạn đã nạp file Bitstream (có chứa ILA) xuống mạch Zynq, khối ILA sẽ trở thành một chiếc "Máy hiện sóng tàng hình" (Oscilloscope) nằm sâu bên trong lõi FPGA. Dưới đây là cách sử dụng nó để soi tín hiệu và chụp ảnh báo cáo.

## 1. Mở giao diện Hardware Manager
1. Bật nguồn board Zynq và cắm cáp JTAG vào máy tính.
2. Trên Vivado, ở thanh menu bên trái (Flow Navigator), kéo xuống dưới cùng và nhấn vào **Open Hardware Manager**.
3. Nhấp vào dòng chữ màu xanh **Open target** $\rightarrow$ chọn **Auto Connect**.
4. Lúc này, bên thẻ *Hardware* (góc trái), bạn sẽ thấy chip FPGA của mình (`xc7z020...`). Dưới con chip đó sẽ xuất hiện các khối ILA (ví dụ `hw_ila_1`, `hw_ila_2` tương ứng với miền 20MHz và 250MHz).

## 2. Giao diện chính của ILA Dashboard
Khi click đúp vào một khối `hw_ila_1`, bảng điều khiển ILA sẽ hiện ra gồm 3 phần chính:
- **Settings:** Nơi chọn độ sâu bộ nhớ (Data Depth) - tức là số lượng mẫu muốn chụp (ví dụ 1024, 4096, 8192 mẫu).
- **Trigger Setup:** Nơi cài đặt "Bẫy" (Điều kiện để ILA bắt đầu chụp ảnh mạch).
- **Waveform:** Cửa sổ đen xì để hiển thị sóng tín hiệu.

## 3. Cách đặt "Bẫy" (Trigger Setup)
Vì tín hiệu chạy ở 250 MHz cực kỳ nhanh, nếu bạn cứ bấm chụp bừa thì sẽ toàn chụp vào khoảng không (lúc không có dữ liệu). Bạn cần dạy ILA cách rình rập:
1. Ở cửa sổ **Trigger Setup**, nhấn nút dấu `+` để thêm một điều kiện.
2. Tìm đến tín hiệu **`TVALID`** của khối DDS hoặc FIR (ví dụ: `dds_compiler_0_m_axis_data_tvalid`).
3. Đặt cột **Value** của tín hiệu đó thành **`1`** (hoặc `R` - Rising Edge).
*Ý nghĩa:* Bạn đang ra lệnh cho ILA: *"Chỉ được bắt đầu chụp hình ngay khi thấy đường truyền dữ liệu VALID bật lên mức 1!"*.

## 4. Chụp tín hiệu (Arm ILA)
1. Hãy đảm bảo bạn đã mở phần mềm **Vitis** và bấm nút Run để nạp Code C (cho hệ thống bắt đầu chạy).
2. Quay lại Vivado, trên thanh công cụ của ILA, có nút hình phím **Play (Run Trigger)**. Bấm vào đó!
3. Chữ `Status` sẽ chuyển thành **Waiting for Trigger** (Đang rình mồi).
4. Bạn gõ số 1, 2, 3, 4 trên bàn phím Terminal (TeraTerm) để ra lệnh cho máy phát bắn sóng.
5. Ngay lập tức, ILA sẽ "sập bẫy", bắt trọn gói dữ liệu và vẽ lên cửa sổ Waveform.

## 5. Tuyệt chiêu hiển thị sóng Analog (Dành riêng cho Đồ án Viễn thông)
Mặc định, ILA sẽ hiển thị tín hiệu DDS hoặc Mixer dưới dạng các con số Nhị phân (Binary) hoặc Hexa rất khó hiểu. Để xem được đường cong hình Sin tuyệt đẹp:
1. Trong cửa sổ **Waveform**, click chuột phải vào tín hiệu Data của DDS (VD: `dds_compiler...tdata`).
2. Chọn **Radix** $\rightarrow$ **Signed Decimal** (Hệ thập phân có dấu).
3. Click chuột phải lần nữa vào tín hiệu đó, chọn **Waveform Style** $\rightarrow$ **Analog**.
4. Ngay lập tức, các con số khô khan sẽ biến thành **một đường sóng Sin cong vút**. Bạn có thể dùng chuột bôi đen để Zoom in / Zoom out và chụp ảnh màn hình đưa vào slide báo cáo!

*(Lưu ý: Bạn có thể bật Analog cho cả tín hiệu đầu ra của FIR, CIC, và Mixer để so sánh sự thay đổi tần số khi chuyển các chế độ 1, 2, 3, 4).*
