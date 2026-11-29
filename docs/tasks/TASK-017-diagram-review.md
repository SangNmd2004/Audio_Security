# TASK-017: Rà soát và vẽ lại sơ đồ hệ thống

Ngày 2026-10-22. User yêu cầu đối chiếu kiến trúc/thuật toán/giao thức với mã hiện tại.
Chỉ sửa tài liệu và hình; không đổi firmware/RTL,không build/nạp board.

## Phạm vi
- Ba báo cáo: BAO_CAO_KIEN_TRUC_HE_THONG,SO_DO_THUAT_TOAN_VA_GIAO_THUC_HE_THONG,
  BAO_CAO_DANH_GIA_HE_THONG_20261020; tách từng trang <=120 dòng.
- Mermaid ngắn,nội dung tiếng Việt; xuất SVG và kiểm parser/render trước bàn giao.
- Không đọc mlkem_src,BD/XCI,runs/gen,Vivado raw logs,ILA dump,build/archive.

## Đơn vị đọc mã và sửa tài liệu
1. Session: rekey_v3_main.c,rekey_v3_session.h/.c,scripts/pc_receiver_node.py,
   tests/test_forward_secrecy_ratchet.py; sửa trang session/ratchet +feature/status <=5 file.
2. Framing/gating: RTL TX/RX V3,driver rekey_v3_hw.c và tối đa2 file trợ giúp;
   sửa trang frame,RX,rekey +feature/status <=5 file.
3. Streaming: sd_stream_worker.c,sg_ownership.h/.c,audio_ram_file.c,sg_xilinx.c;
   sửa trang streaming/kiến trúc +feature/status <=5 file.
4. Bằng chứng: chỉ receipt docs/results cụ thể và test chỉ rõ trong báo cáo;
   sửa audit/evaluation/STATUS và chỉ mục <=5 file.
5. Render: mỗi đợt <=5 SVG; kiểm links/fences/LOC/parser và ảnh tổng quan.

## Tiêu chí
- Clock20/200MHz; DMA nằm PL; ARM điều khiển và chạy worker cooperative.
- CCM MAC plaintext nội bộ; chỉ RELEASE sau tag/header hợp lệ; file commit thuộc PS.
- Tách TX/RX ownership,TX slot switch/RX promote; không suy busy snapshot thành không có gap.
- Phân biệt single-node KEM self-test,PC receiver model và trao đổi live/OTA chưa được chứng minh.
- Ratchet/zeroization/PFS mô tả đúng mã và giới hạn kiểm chứng; không dùng tuyên bố tuyệt đối.
- Ghi nguồn cho mỗi sơ đồ; mọi tài liệu sửa <=120 dòng,check_loc0FAIL.

## Bàn giao
- 3 báo cáo chính được viết lại; 7 trang chi tiết,12 SVG; cấu hình docs/diagrams/render-config.json.
- Chỉ mục: docs/SO_DO_THUAT_TOAN_VA_GIAO_THUC_HE_THONG.md.
- Audit: docs/results/DIAGRAM_AUDIT_20261022.md; STATUS và feature docs đã cập nhật GAP.
- Mermaid-cli12.0.0 render PASS; đã kiểm ảnh UTF-8,kiến trúc,rekey,vòng worker/commit.
- run_tests: lần đầu entropy timeout; chạy riêng PASS,rồi toàn bộ12/12 PASS.
- check_loc:0 FAIL,7 WARN; 70 local links PASS; trang dài nhất107 dòng.
- Tái tạo: trích từng fence Mermaid thành .mmd; dùng mmdc với lệnh mẫu dưới.
```powershell
mmdc -i chart.mmd -o chart.svg -c docs/diagrams/render-config.json -b white
```
- Không đổi RTL/C/test logic,bitstream hoặc trạng thái board.
