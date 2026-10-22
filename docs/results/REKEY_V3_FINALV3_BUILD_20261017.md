# Rekey V3 — firmware ghép platform finalv3

Ngày 2026-10-17. **ARM_BUILD_PASS / XSA_BSP_ARM_PAIRING_PREPARED**; chưa nạp board.

- Platform: `D:/VitisFinal/finalv3`.
- BSP: `export/finalv3/sw/finalv3/standalone_domain`, có libxil và libxilffs.
- XSA: `export/finalv3/hw/design_2_wrapper.xsa`, có bitstream trong archive.
- XSA SHA-256: `b81e41d21e30fa323e44ada89c6992de5cb851ee91accfc51781b16b67e70113`.
- HWH metadata: TX/RX module V3, full AXI read/write, đúng địa chỉ 0x40020000/0x40030000;
  TRNG 0x40050000, ADPCM decoder1.2, clock20/200 MHz.
- BSP stdout UART1 0xE0001000, DDR tới 0x3FFFFFFF; firmware dùng console115200/8N1.
- Lệnh: `python scripts/build_rekey_v3.py --bsp D:/VitisFinal/finalv3/export/finalv3/sw/finalv3/standalone_domain --nominal-lab`.
- Link vẫn dùng Xilinx.spec/lscript của final1; địa chỉ DDR kiểm tra tương thích, chưa xác nhận chạy board.
- ELF SHA-256: `239927174441371eced7429013c31f07e1bab9a7b8bf9242171869b216dbc63f`.

Bộ nạp: `build/security/rekey_v3_deploy/{rekey_v3.bit,ps7_init.tcl,rekey_v3.elf}`.
Bit và PS init lấy trực tiếp từ XSA trên; manifest có hash từng artifact và trạng thái chưa nạp.
Chưa có xác nhận setup/hold STA hoặc SD/PCM board V3. Cần test 6→B, nạp lại PL/ELF rồi 6→S.
Policy nominal chỉ dành thí nghiệm; không thay trạng thái đánh giá entropy toàn dải vận hành.
