# ADR-002: Băng Thông Phủ Kênh và Tốc Độ Nhảy Tần

## Trạng thái
Đã chấp thuận (Accepted) | Ngày: 2026-10-15

## Ngữ cảnh
Với bus kênh 6-bit (tối đa 64 kênh, index 0..63), cài đặt cũ của Mode 1 (bước 10 kHz) chỉ phủ được $64 \times 10\text{ kHz} = 630\text{ kHz}$ (từ 10.0 đến 10.63 MHz), không phủ trọn vẹn dải 10-30 MHz như mô tả trong báo cáo. Tương tự, Mode 3 chỉ phủ được 1.575 MHz. Ngoài ra, tốc độ nhảy 76,923 hops/s (dwell 13 us) chỉ tương đương 16 ký hiệu BPSK, không đủ thời gian để bám pha Costas Loop và truyền dữ liệu.

## Quyết định
1. Phân định rõ chức năng:
   - Tốc độ **76,923 hops/s**: Chỉ dùng làm chế độ phát xung quét dải rộng / minh họa gây nhiễu (Jamming Demo).
   - Tốc độ **100 hops/s** (SINCGARS rate) và **1,600 hops/s** (Have Quick rate): Là các chế độ chuẩn được sử dụng để truyền dữ liệu âm thanh số bảo mật.
2. Để phủ trọn vẹn băng thông dải rộng 10-30 MHz hoặc 60-90 MHz với 64 kênh, bước nhảy tần số $\Delta f_{\text{step}}$ phải được tính lại:
   $$\Delta f_{\text{step}} = \frac{f_{\text{stop}} - f_{\text{start}}}{63}$$
   (Ví dụ: với dải 10-30 MHz, $\Delta f_{\text{step}} \approx 317.46\text{ kHz}$; với dải 60-90 MHz, $\Delta f_{\text{step}} \approx 476.19\text{ kHz}$).

## Hệ quả
- Khắc phục hoàn toàn lỗi co cụm phổ tần, đảm bảo năng lượng phát phân bố đồng đều trên toàn bộ dải băng thông mục tiêu.
