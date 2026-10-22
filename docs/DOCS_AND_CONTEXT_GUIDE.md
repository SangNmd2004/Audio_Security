# HƯỚNG DẪN TỔ CHỨC DOCS VÀ CODE ĐỂ AGENT LÀM VIỆC TRONG CONTEXT < 100K

Áp dụng cho dự án PQ-keyed FHSS Audio Link (RTL Verilog + firmware C + script Python trên Zynq-7020). Có thể dùng cho agent như Claude Code (đặt `AGENTS.md` hoặc `CLAUDE.md` ở gốc repo).

---

## 0. Kỳ vọng thực tế (đọc trước)

Mục tiêu "nhanh gấp đôi, khôn gấp đôi, tiết kiệm 80% usage, ít bug" là **mục tiêu cần đo, không phải kết quả được đảm bảo**. Cơ chế thật sự có tác dụng:

| Cơ chế | Tác dụng | Mức chắc chắn |
|---|---|---|
| Agent chỉ đọc đúng file cần (không quét cả repo) | Giảm token, ít nhiễu nên ít sai | Cao |
| Docs ngắn, có "hợp đồng" giao diện và bất biến | Ít phải đọc code cài đặt, ít vi phạm ràng buộc | Cao |
| Tóm tắt báo cáo/log lớn bằng script | Tránh nạp hàng chục nghìn token rác | Cao |
| Mỗi task một phiên, có tiêu chí xong | Context không phình, ít vòng lặp | Cao |
| Kiểm thử tự động cho mỗi tính năng | Bắt bug sớm, ít sửa đi sửa lại | Cao |
| Con số "80%" và "gấp đôi" | Phụ thuộc baseline của bạn | **Phải đo** (mục 9) |

Docs cũ hoặc sai còn tệ hơn không có docs. Mọi doc phải có ngày kiểm chứng và, nếu được, được sinh tự động từ nguồn.

---

## 1. Nguyên tắc

1. **Tiết lộ dần (progressive disclosure):** `AGENTS.md` (mục lục, quy tắc cứng) → doc của tính năng → file code liên quan. Agent không đọc doc của tính năng khác.
2. **Một tính năng, một doc, một nhóm file nhỏ.** Doc nói rõ file nào thuộc tính năng và giao diện của nó.
3. **Giao diện trước, cài đặt sau.** Nếu doc đã nêu cổng, thanh ghi, API và bất biến, agent không cần đọc phần cài đặt để dùng nó.
4. **Một nguồn sự thật.** Bản đồ thanh ghi sinh từ một file YAML; không chép tay vào nhiều doc.
5. **File nhỏ.** File code ngắn thì agent đọc nguyên file mà không tốn kém, và sửa gọn.
6. **Giữ output công cụ nhỏ.** Mọi script/lệnh in tối đa ~30 dòng (PASS/FAIL, số liệu chính). Chi tiết ghi ra file, chỉ đọc khi cần.
7. **Không đọc file sinh tự động hay thư viện bên thứ ba** (xem mục 6).

Ước lượng token (thô, cần kiểm bằng bộ đếm của bạn): khoảng 10–12 token mỗi dòng code, nên 300 dòng ≈ 3–4K token.

---

## 2. CẤU TRÚC THƯ MỤC

    AGENTS.md                  # <= 80 dòng: mục lục + quy tắc cứng
    docs/
      00_overview.md           # <= 100 dòng: kiến trúc tổng, sơ đồ khối, luồng khóa
      features/
        hop-prf.md             # mỗi file <= 120 dòng
        stream-cipher.md       # CTR + MAC (hoặc CCM chuẩn)
        key-mgmt.md            # thanh ghi khóa, epoch, rekey
        pqc-kem.md             # ML-KEM, KDF, randombytes
        framing.md             # header, preamble, CRC, nonce
        duc-chain.md           # RRC, CIC, DDS, DAC
        loopback-dma.md        # AXI DMA, SD, loopback
        rf-frontend.md         # LO, mixer, đo phổ
        menu-firmware.md
      interfaces/
        regmap.yaml            # nguồn sự thật của thanh ghi AXI-Lite
        regmap.md              # sinh từ regmap.yaml
        sw-api.md              # hàm C công khai của từng module
      decisions/
        ADR-001-key-separation.md   # mỗi quyết định <= 40 dòng
      status/
        STATUS.md              # <= 60 dòng: đang làm gì, lỗi đã biết
      tasks/
        TEMPLATE.md            # mẫu phiếu việc
    scripts/
      check_loc.py             # kiểm tra giới hạn dòng
      summarize_util.py        # tóm tắt báo cáo Vivado thành bảng nhỏ
      run_tests.sh             # in PASS/FAIL ngắn

---

## 3. QUY TẮC GIỚI HẠN SỐ DÒNG

| Loại file | Cảnh báo | Cứng (không được vượt) |
|---|---|---|
| Module Verilog (`.v`, `.sv`) | 300 | 500 |
| File C (`.c`) / header (`.h`) | 300 / 200 | 500 / 300 |
| Script Python | 200 | 300 |
| Hàm C / Python | 50 | 80 |
| `always` block / FSM Verilog | 100 | 150 |
| Doc tính năng | 120 | 150 |
| `AGENTS.md`, `STATUS.md` | 80, 60 | 100, 80 |
| Mỗi commit/PR | 200 dòng đổi | 400 |

Quy tắc kèm theo:
- Một module làm một việc. Quá giới hạn thì **tách trước, thêm tính năng sau**.
- Một task chỉ sửa tối đa 3–5 file.
- Thư mục bên thứ ba (`mlkem_src/`), file sinh tự động (`*.bd`, `*.xci`, `*.runs`) được miễn, nhưng agent không đọc chúng.
- Chạy `python scripts/check_loc.py` trong CI hoặc trước mỗi commit. Script ở phụ lục A.

### Tách các file lớn hiện có (ví dụ)
- `aes_ccm_stream_wrapper.v` hiện gộp: FSM thời gian, sinh hop, mã hóa luồng, MAC, khóa active/pending, epoch. Nên tách thành:
  - `key_regs.v` (khóa ACTIVE/PENDING, epoch, chốt ở ranh giới)
  - `aes_arbiter.v` (chia sẻ lõi AES, ưu tiên hop)
  - `hop_gen.v` (PRF → `hop_index`)
  - `ctr_engine.v` (keystream và XOR)
  - `mac_unit.v` (MAC/CMAC)
  - `frame_fsm.v` (khung, header, nonce)
- `vitis_main_custom_board.c`: tách `menu.c`, `kem_session.c`, `kdf.c`, `dma_audio.c`, `sd_audio.c`, `key_regs_drv.c`.

---

## 4. TEMPLATE

### 4.1. AGENTS.md (≤ 80 dòng)

    # Dự án: PQ-keyed FHSS Audio Link (Zynq-7020, ZC702)
    Đọc file này trước. Rồi chỉ đọc doc của tính năng đang làm trong docs/features/.

    ## Bản đồ
    - Tổng quan: docs/00_overview.md
    - Tính năng: docs/features/*.md (mỗi doc liệt kê file mã nguồn của nó)
    - Thanh ghi: docs/interfaces/regmap.md   API C: docs/interfaces/sw-api.md
    - Trạng thái và lỗi đã biết: docs/status/STATUS.md
    - Phiếu việc: docs/tasks/

    ## Lệnh
    - Kiểm thử tất cả: scripts/run_tests.sh   (in tối đa 30 dòng)
    - Mô phỏng một module: make sim MOD=<tên>
    - Giới hạn LOC: python scripts/check_loc.py
    - Tóm tắt tài nguyên Vivado: python scripts/summarize_util.py <rpt>

    ## Quy tắc làm việc
    1. Đọc tối đa: AGENTS.md + 1 doc tính năng + file trong phiếu việc. Không quét cả repo; tìm kiếm có giới hạn thư mục.
    2. Không đọc: mlkem_src/, *.bd, *.xci, *.runs/, *.gen/, báo cáo Vivado nguyên bản, dump ILA.
    3. File vượt giới hạn LOC thì tách trước (xem docs). Một task sửa <= 5 file.
    4. Viết hoặc cập nhật kiểm thử trước khi sửa RTL/firmware. Chạy kiểm thử trước khi báo xong.
    5. Cập nhật doc tính năng và STATUS.md khi đổi giao diện hoặc hành vi.
    6. Hỏi người dùng khi thiếu thông tin hoặc có nhiều lựa chọn thiết kế; không đoán về RTL.

    ## Bất biến mật mã (không được vi phạm)
    - Không bao giờ dùng lại cặp (khóa, nonce). Bộ đếm nonce không reset khi khởi động lại với cùng khóa.
    - k_hop và k_enc là hai khóa riêng; đầu vào AES của PRF hop và CTR có nhãn tách miền.
    - Epoch >= 32-bit; ranh giới đổi khóa tính theo chỉ số slot.
    - Không xuất bản rõ ra trước khi kiểm tag thành công.
    - randombytes không được xác định (không hạt giống cố định) trong mọi phép đo cuối.
    - Không viết "chống nhiễu", "LPI/LPD", "chuẩn Link-16/SINCGARS", "100%" trong báo cáo hay doc.

### 4.2. Doc tính năng (≤ 120 dòng)

    # <Tên tính năng>
    Cập nhật lần cuối: <ngày> | Trạng thái: <đang làm / ổn định>

    ## Mục đích (2-3 câu)
    ## File sở hữu
    | File | LOC | Vai trò |
    ## Giao diện
    - Cổng/tín hiệu: <tên, độ rộng, miền xung nhịp>
    - Thanh ghi: xem regmap.md (mục <...>)
    - API C: <hàm, tham số, giá trị trả về>
    ## Bất biến (phải luôn đúng)
    ## Luồng dữ liệu / FSM (tối đa 10 dòng hoặc một sơ đồ ASCII)
    ## Cách kiểm thử
    - Lệnh: <...>   Kết quả mong đợi: <...>
    ## Lỗi đã biết / việc dang dở (tối đa 5 dòng)
    ## Ngoài phạm vi

### 4.3. Phiếu việc (docs/tasks/TEMPLATE.md, ≤ 40 dòng)

    # Task: <tên ngắn>
    Mục tiêu (1-3 câu):
    Doc cần đọc: docs/features/<...>.md
    File cần đọc (tối đa 5): ...
    File được sửa (tối đa 5): ...
    Ngoài phạm vi:
    Tiêu chí xong (lệnh kiểm tra + kết quả mong đợi):
    Rủi ro / ràng buộc (bất biến liên quan):
    Sau khi xong: cập nhật doc tính năng, STATUS.md, chạy check_loc.py

---

## 5. QUY TRÌNH MỘT TASK ĐỂ GIỮ DƯỚI 100K

Ngân sách tham khảo cho một phiên:

| Thành phần | Mục tiêu |
|---|---|
| AGENTS.md + doc tính năng | ≤ 5K |
| File code đọc (≤ 5 file × 300 dòng) | ≤ 20K |
| Đầu ra công cụ (test, build, tìm kiếm) | ≤ 20K |
| Suy luận và diff | ≤ 30K |
| Dự phòng | ≥ 25K |

Các bước:
1. Người dùng (hoặc agent lập kế hoạch) tạo phiếu việc theo mẫu.
2. Mở **phiên mới** cho mỗi task. Không tái dùng phiên đã phình to.
3. Agent đọc AGENTS.md, doc tính năng, các file trong phiếu. Dùng tìm kiếm có phạm vi nếu thiếu thông tin.
4. Viết hoặc cập nhật kiểm thử, chạy cho thấy thất bại đúng chỗ (nếu là sửa lỗi).
5. Sửa nhỏ, chạy `run_tests.sh` và `check_loc.py`.
6. Cập nhật doc, ghi "việc dang dở" ngắn vào STATUS.md.
7. Nếu context vượt ~70K: dừng, ghi tóm tắt bàn giao vào STATUS.md, mở phiên mới.

Việc khám phá lớn (đọc nhiều file để trả lời một câu hỏi) nên giao cho phiên/subagent riêng, trả về tóm tắt ≤ 30 dòng.

---

## 6. GIẢM RÁC TRONG CONTEXT

- Đặt file bỏ qua (ví dụ `.claudeignore`/`.gitignore` hoặc cấu hình công cụ): `mlkem_src/`, `*.bd`, `*.xci`, `*.runs/`, `*.gen/`, `*.cache/`, `*.ip_user_files/`, `*.sim/`, `build/`, `data/raw/`.
- Báo cáo Vivado: dùng `summarize_util.py` để trích LUT/FF/BRAM/DSP, WNS/TNS, công suất thành bảng ≤ 15 dòng. Không nạp `.rpt` nguyên bản.
- Sơ đồ khối: sinh `docs/interfaces/block_design_ports.md` từ Tcl/script (danh sách khối, cổng, địa chỉ), thay vì đọc file `.bd` JSON.
- Kết quả đo: script phân tích in bảng tóm tắt, lưu dữ liệu thô vào `data/`.
- Log dài: chuyển vào file, chỉ in dòng lỗi đầu tiên và 20 dòng quanh nó.

---

## 7. GIẢM BUG

- **Bất biến ghi trong doc và AGENTS.md** (mục 4.1) để agent khỏi suy ra lại.
- **Test đi kèm tính năng:** testbench Verilog có kiểm tra tự động; vector chuẩn (NIST AES/CCM, ACVP cho ML-KEM, RFC 5869 cho HKDF); mô hình tham chiếu Python để đối chiếu đầu ra FPGA.
- **Test hợp đồng:** một test kiểm tra không có va chạm đầu vào AES giữa PRF hop và CTR; một test kiểm tra nonce không lặp qua reset; một test kiểm tra không có bản rõ ra trước khi tag đúng.
- **Diff nhỏ, commit nhỏ**, mỗi commit qua kiểm thử.
- **Đối chiếu doc và code:** sinh regmap từ YAML cho cả Verilog (localparam) và C (header) để không lệch nhau.
- Người dùng xem diff, không chỉ xem kết quả "đã xong".

---

## 8. THỨ TỰ TRIỂN KHAI (khoảng một tuần)

1. Viết `AGENTS.md` và `00_overview.md` (ngắn).
2. Thêm `scripts/check_loc.py`, `run_tests.sh`, `summarize_util.py`, file bỏ qua.
3. Viết doc cho 3 tính năng đang nóng: `key-mgmt`, `stream-cipher`, `pqc-kem` (chứa bất biến, vì chúng liên quan các lỗi P0).
4. Tách `aes_ccm_stream_wrapper.v` và `vitis_main_custom_board.c` theo gợi ý ở mục 3.
5. Sinh `regmap.md` từ `regmap.yaml`.
6. Viết doc cho các tính năng còn lại khi chạm tới chúng (đừng viết hết một lúc).
7. Chạy thử 5 task nhỏ và đo (mục 9).

---

## 9. ĐO HIỆU QUẢ

Trước khi đổi, chọn 5 task nhỏ tiêu biểu, chạy với cách làm cũ để có baseline. Sau đó chạy 5 task tương đương với cách mới. Ghi vào bảng:

| Chỉ số | Cách đo |
|---|---|
| Token tổng mỗi task (đầu vào + đầu ra) | Số liệu usage của công cụ/API |
| Số lần gọi công cụ, số file đã đọc | Log phiên |
| Số vòng sửa đến khi qua kiểm thử | Đếm lần chạy test |
| Bug phát hiện sau khi "xong" | Review hoặc test bổ sung |
| Thời gian hoàn thành | Đồng hồ |
| Dung lượng context cao nhất | Công cụ hiển thị context |

So sánh trung bình. Chỉ kết luận "tiết kiệm bao nhiêu phần trăm" khi có số liệu của chính dự án. Nếu một chỉ số không cải thiện, xem lại mục 1 và 6 (thường do đọc nhiều file hoặc output công cụ quá dài).

---

## PHỤ LỤC A: scripts/check_loc.py

    #!/usr/bin/env python3
    """Kiem tra gioi han so dong (LOC). Chay: python scripts/check_loc.py [thu_muc]. Exit 1 neu vuot gioi han cung."""
    import sys, pathlib

    LIMITS = {  # ext: (canh bao, cung)
        ".v": (300, 500), ".sv": (300, 500), ".c": (300, 500), ".h": (200, 300),
        ".py": (200, 300), ".tcl": (150, 250), ".md": (150, 200),
    }
    SPECIAL = {"AGENTS.md": (80, 100), "CLAUDE.md": (80, 100), "STATUS.md": (60, 80)}
    SKIP_DIRS = {".git", "build", "vendor", "mlkem_src", "node_modules", "__pycache__"}
    SKIP_PARTS = (".runs", ".gen", ".cache", ".ip_user_files", ".sim", ".srcs/sources_1/bd")

    def skip(p: pathlib.Path) -> bool:
        s = p.as_posix()
        return any(d in p.parts for d in SKIP_DIRS) or any(x in s for x in SKIP_PARTS)

    def main(root: str) -> int:
        warn, hard = [], []
        for p in pathlib.Path(root).rglob("*"):
            if not p.is_file() or skip(p):
                continue
            lim = SPECIAL.get(p.name) or LIMITS.get(p.suffix)
            if not lim:
                continue
            try:
                n = sum(1 for _ in p.open(encoding="utf-8", errors="ignore"))
            except OSError:
                continue
            if n > lim[1]:
                hard.append((n, lim[1], p))
            elif n > lim[0]:
                warn.append((n, lim[0], p))
        for n, l, p in sorted(warn, reverse=True):
            print(f"WARN {p}: {n} dong (> {l})")
        for n, l, p in sorted(hard, reverse=True):
            print(f"FAIL {p}: {n} dong (> {l})")
        print(f"tong: {len(hard)} FAIL, {len(warn)} WARN")
        return 1 if hard else 0

    if __name__ == "__main__":
        sys.exit(main(sys.argv[1] if len(sys.argv) > 1 else "."))

(Đã thử trên dữ liệu mẫu: báo đúng WARN/FAIL và bỏ qua thư mục `vendor/`.)
