# Chuỗi DUC và giao diện DAC3171

Cập nhật: 2026-10-15. BPSK idle-zero đã sửa; chưa xác nhận phổ analog trên kit hiện tại.

## File sở hữu và phạm vi
- `project_3.srcs/sources_1/new/bpsk_mapper.v`: serialize word 32-bit thành ký hiệu BPSK.
- `rrc_filter.coe`: hệ số RRC; chưa rà soát lại hệ số trong đợt này.
- FIR/CIC/DDS/multiplier là các khối IP trong thiết kế; không mở BD/XCI theo AGENTS.md.
- `dac3171_constraints.xdc`: ràng buộc DAC; cần đối chiếu khi có board analog thực tế.
- `scripts/verify_dds_ila.py`: kiểm chứng capture DDS số.

## Hành vi BPSK hiện tại
- Mapper chốt word khi `s_axis_tvalid && s_axis_tready`, phát MSB trước.
- Khi còn bit trong word, tiếp tục phát dữ liệu đã nhận dù upstream hạ valid.
- Khi `bits_left==0`, `m_axis_tdata=0`; không giữ hằng số +32767.
- `m_axis_tvalid=aresetn`: các mẫu 0 hợp lệ giúp xả đuôi bộ lọc.
- Khi downstream stall và còn bit, dữ liệu giữ ổn định theo giao thức AXI Stream.
- Upstream hạ valid không đồng nghĩa mapper đã rỗng: có thể còn tối đa 32 bit đang phát.
- Không suy mức 0 tại mapper thành RF tắt tức thì: bộ lọc còn đáp ứng quá độ,
  và rò LO analog không được xử lý bằng cách đặt mapper về 0.

## Luồng chức năng
```text
Word mã hóa -> BPSK -> bộ lọc/nội suy RRC/CIC
            -> nhân với DDS -> giao diện LVDS -> DAC3171 (khi có phần cứng)
```

Miền hopper/DDS thiết kế là 200 MHz. Dải 10–90 MHz là IF, không phải RF.
Không dùng số liệu phổ hoặc tốc độ ký hiệu từ báo cáo cũ làm bằng chứng cho build mới.

## Bằng chứng và kiểm thử tiếp
- `python tests/run_rtl_security.py`: PASS, gồm serializer và các trường hợp AXI stall.
- `python scripts/run_tests.py`: có checker DDS với dữ liệu giả lập.
- Capture DDS trên kit theo `docs/HOPPING_KIT_TEST_GUIDE.md` còn chờ.
- Khi có DAC/LO, đo IF, biên ảnh và rò LO riêng; lưu cấu hình đo cùng kết quả.

## Bất biến phần cứng
- Giữ `DAC3171_Write(&SpiInstance, 0x46FC, 0x00)` ở trạng thái comment.
- Không gọi `ATT_Init`; board tùy biến không lắp chip suy hao số.
- Không đoán pin hoặc thay ràng buộc điện từ việc hai board cùng dùng Zynq-7020.
- Tính liên tục pha DDS không bảo đảm không có quá độ phổ khi chuyển tần số.

## RF DSB và cách ghi số đo
Với mixer thực và LO 2.47 GHz, IF 10–90 MHz tạo hai dải:
2.38–2.46 GHz và 2.48–2.56 GHz; lọc analog quyết định thành phần nào ra cổng đo.
Mức rò LO -44 dBm là số đo tuyệt đối. Tỷ lệ dBc phải ghi rõ công suất tham chiếu
và cùng điều kiện đo; chỉ là 0 dBc nếu tín hiệu tham chiếu cũng -44 dBm.
Đợt rà soát này không tái xác nhận số đo LO từ báo cáo lịch sử.
