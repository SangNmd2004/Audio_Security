# Sửa TX complete nhưng RX pending

Status `MM2S=00001002 S2MM=00000000` cho biết TX đã xong, RX còn chờ.
Đã tái hiện lỗi ở IP ADPCM decoder bằng mô phỏng toàn bộ IP có AXI/FIFO:
gửi 64 mẫu, chỉ nhận 62 mẫu, không có TLAST.

Decoder chỉ bật `dut_enable` khi có mẫu đầu vào. `Out1` là giá trị predictor
tổ hợp hiện tại, nhưng `valid_out` cũ lại trễ hai chu kỳ được enable. Vì không
còn đầu vào sau EOF, valid không thể chạy tiếp để đủ số mẫu cho bộ đếm TLAST.

IP riêng trong `ip_repo/ADPCMDeco_ip_v1_2` sửa valid theo mẫu được nhận:

```vhdl
valid_out <= valid_in AND dut_enable;
```

Giữ nguyên thuật toán và trạng thái thích nghi ADPCM, FIFO, register packet size,
MAC gating, clock 20/200 MHz và DAC/PLL. Predictor ban đầu bằng 0 cũng được xuất
như các mẫu khác; mỗi input tương ứng đúng một output. Firmware tiếp tục gửi và
chờ cùng 1.000.000 mẫu, không thêm dummy padding để bù latency.

## Kiểm chứng đã chạy

- IP cũ: 64 input → 62 output, 0 packet hoàn tất: **REPRODUCED**.
- IP sửa: 1, 32, 64 mẫu và ba packet liên tiếp × 1024 mẫu: **PASS**.
- Có khoảng trống input, nghẽn output; kiểm tra số mẫu, vị trí TLAST, giữ data/last
  khi stalled và đối chiếu predictor theo từng input handshake: **PASS**.
- Script nâng cấp IP 1.0 → 1.1 và Generate Output Products được chạy thành công
  trong project Vivado thử riêng; không mở/sửa project đang chạy trong GUI.

Log ở `build/security/adpcm_original_sim/xsim.log`,
`build/security/adpcm_stream_sim/xsim.log` và
`build/security/adpcm_prepare_smoke.log`.
Chưa xác nhận trên bo và chưa đánh giá chất lượng audio.

## Bạn thực hiện trong Vivado

1. Mở project TRNG bạn đang dùng để tạo bitstream, thường là
   `build/security/zc702_trng/zc702_trng.xpr`. Trong Tcl Console chạy:

   ```tcl
   source D:/XilinxProjects/project_3/scripts/refresh_adpcm_stream_fix.tcl
   ```

   Phải thấy `ADPCM_STREAM_FIX_PREPARED` và decoder phiên bản **1.2** trong
   Report IP Status. Script chỉ nâng cấp decoder và tạo output products.
2. Reset run synthesis OOC của `ADPCMDeco_ip_0` cùng run `synth_1` và run
   implementation phụ thuộc. Chạy lại Synthesis → Implementation → Generate
   Bitstream, `jobs=1` như cấu hình 8 GB RAM trước đó. Bitstream cũ chưa có sửa này.
3. Export Hardware **Include bitstream** thành XSA mới. Trong Vitis cập nhật
   platform theo XSA đó và kiểm tra cấu hình debug trỏ đến bitstream mới.

## Test lại trong Vitis

1. Dùng ELF lab `build/security/firmware_nominal/final1_nominal_loopback.elf`.
   Sửa này không đổi register map hay firmware; nếu regenerate BSP, build lại bằng
   `python scripts/build_firmware_security.py --nominal-lab`.
2. Nạp bitstream **mới** để reset sạch FIFO/codec, download ELF rồi Resume.
3. Chọn **6**, đợi cài khóa thành công; chọn **1**, đợi và chọn **D**.
4. Kỳ vọng cả hai DMA có Idle + IOC, thường `MM2S=00001002 S2MM=00001002`,
   cùng `DMA_COMPLETE`, `actual_bytes=4000000` và `nonzero_words > 0`.
   Gửi log từ boot → 6 → 1 → D để xác nhận trên phần cứng.

DMA hoàn tất là kiểm tra đường truyền nội bộ. Việc đánh giá codec/audio và phép
thử sửa MAC trên bo là các kiểm chứng riêng; bộ test MAC trong RTL vẫn giữ nguyên.
