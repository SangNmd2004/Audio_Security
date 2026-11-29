# 07. Vòng đời khóa: firmware hiện tại và mô hình ratchet

Nguồn: [session C](../../rekey_v3_session.c), [context](../../rekey_v3_session.h),
[test ratchet](../../tests/test_forward_secrecy_ratchet.py). Rà soát22/10/2026.

![KDF hiện tại và mô hình ratchet độc lập](svg/07-key-lifecycle.svg)

<details><summary>Mã Mermaid</summary>

```mermaid
flowchart TD
    subgraph CURRENT["FIRMWARE C HIỆN TẠI"]
        M["master = SS; giữ trong rv3_session"]
        M --> K1["HKDF context epoch 1: enc / hop"]
        M --> K2["HKDF context epoch 2: next_enc / next_hop"]
        M --> K3["HKDF context epoch kế tiếp"]
        K2 --> P["Activate: chép next sang active"]
        P --> Z["Xóa next_enc và next_hop"]
        M -. "rv3_session_clear" .-> C["Xóa toàn context khi đóng phiên"]
    end
    subgraph MODEL["MÔ HÌNH RIÊNG TRONG TEST PYTHON"]
        C0["CK_i"] --> H["Hai lời gọi HKDF: key và step"]
        H --> E["Key epoch mới"]
        H --> C1["CK tiếp theo"]
        C1 --> Q["Ghi đè bytearray CK cũ"]
        Q --> T["Tiếp tục mô hình"]
    end
    classDef model fill:#f1f1f4,stroke:#717184,color:#303043
    class C0,H,E,C1,Q,T model
```

</details>

## Công thức thực sự trong C

`HKDF-SHA256(IKM=master, salt="PQFHSS/v3/session", info, L=16)`

`info = role || direction8 || session_id64 || epoch32_be`.
Role gồm `PQFHSS/v3/COMSEC` hoặc `PQFHSS/v3/TRANSEC`.
Đây là HKDF Extract+Expand theo API `security_hkdf`, không chỉ một phép băm SS.

## Giới hạn phải giữ trong báo cáo

- Firmware chưa ratchet `master`; người có master và session context có thể derive lại các epoch.
- Mô hình `IntraSessionRatchet` chỉ nằm trong test Python, không được gọi bởi firmware C.
- Test giữ `master_ss` và dictionary `keys`; không mô phỏng xóa toàn bộ bản sao trong RAM.
- Khối `except Exception` của test bắt cả `AssertionError`, nên ca giải mã sai khóa có thể PASS giả.
- Test xóa buffer sk KEM chỉ kiểm một thao tác zeroization; không chứng minh PFS của giao thức.
- Không suy xóa một buffer thành xóa mọi bản sao Python, stack, cache, log hoặc RTL key bank.
- Không có entropy mới trong quá trình rekey tất định; không tuyên bố phục hồi sau lộ trạng thái.

Đây là mô tả hiện trạng và giới hạn chứng cứ; đợt rà soát chỉ sửa tài liệu, không thay mật mã.
Nguồn lý thuyết: [RFC5869](https://www.rfc-editor.org/rfc/rfc5869.html),
[NIST SP800-227](https://csrc.nist.gov/pubs/sp/800/227/final).
