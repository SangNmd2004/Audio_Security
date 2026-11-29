# Sơ đồ khối hệ thống TRNG QKD-1

Thiết kế đen trắng, khối bo góc và mũi tên giao tiếp theo hình mẫu người dùng.

- QKD1_SO_DO_KHOI.png: 3600 × 2200 px, dùng chèn Word/PowerPoint.
- QKD1_SO_DO_KHOI.svg: bản vector giữ chữ và đường nét để chỉnh sửa, phóng to hoặc in.
- draw_diagram.py: source dựng sơ đồ; chạy bằng Python + Pillow trên Windows có font Arial.

Sơ đồ gồm nguồn cấp riêng từng kit, ZC702, STM32 và PC; không nối trực tiếp hai board.
ZC702: nguồn RO/XOR → lấy mẫu/RCT/APT/FIFO → PS đọc AXI4-Lite/MMIO → UART/USB → PC.
Nhánh STM32 là cấu trúc chức năng theo task, chưa khẳng định nguồn jitter hoặc đường chân cụ thể.
Không ghi điện áp, mã chip STM32 hoặc chân capture khi chưa có hồ sơ xác nhận.
Nét liền: đường ZC702 → PC đã có capture; các mũi tên nguồn và nội bộ là quan hệ chức năng.
Nét đứt: đường tích hợp STM32 và công cụ PC chưa được xác nhận bằng hồ sơ hiện có.
CRC16/sequence, thống kê và biểu đồ trên PC hiện nghiệm thu riêng bằng fixture.
Không ngụ ý UART ZC702 đang có CRC16 hoặc file board đã nối trực tiếp vào công cụ của Vũ/Hùng.
Không biểu diễn DMA vật lý, bộ thu/phát QKD hoặc đánh giá entropy đã nghiệm thu.

Đối chiếu:
- deliverables/FPGA_20261122/README.md: capture vật lý MMIO, UART và cấu hình ZC702.
- docs/tasks/SPRINT-20261117-22-BACH.md: phạm vi chức năng nhánh STM32.
- docs/tasks/SPRINT-20261117-22-VU.md và HUNG.md: công cụ PC dùng fixture.
- build/reviews/TRNG_PC_20261123/REVIEW.md: review các công cụ PC ngày 23/11/2026.

Nguồn cấp là khối chức năng: không phải sơ đồ đấu dây hay chỉ định dùng chung một bộ nguồn.
