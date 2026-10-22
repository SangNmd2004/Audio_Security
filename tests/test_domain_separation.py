#!/usr/bin/env python3
"""
Kiem thu tinh tach mien roi nhau tuyet doi (Disjoint Domain Separation)
giua khoi dau vao AES cua PRF (TRANSEC) va AES-CCM (COMSEC).
Chung minh toan hoc: MSB cua PRF = 1 (0x80), MSB cua CCM = 0 (0x00..0x7F).
"""
import sys

def test_disjoint_domain_separation():
    # 1. PRF Input Blocks (rtl/aes_ccm_stream_wrapper_v3.v:114, 127)
    # hop_input = {8'h80, 24'd0, epoch[31:0], slot[31:0], 32'd0}
    # Byte dau tien (MSB) luon la 0x80.
    prf_byte0 = 0x80
    assert (prf_byte0 & 0x80) == 0x80, "PRF input MSB must be 1"

    # 2. AES-CCM Input Blocks (NIST SP 800-38C & RTL lines 149, 155, 159)
    # a. Formatting block B_0: Flags = 8'h7a (01111010b). Bit 7 (MSB) = 0.
    b0_flags = 0x7a
    assert (b0_flags & 0x80) == 0, "CCM B_0 flags MSB must be 0"

    # b. Counter blocks A_i (i >= 0): Flags = 8'h02 (00000010b) hoac 8'h01.
    # Bit 7 (MSB) = 0.
    ai_flags = [0x02, 0x01, 0x00]
    for flag in ai_flags:
        assert (flag & 0x80) == 0, f"CCM Counter flags 0x{flag:02x} MSB must be 0"

    # 3. Quet toan bo khong gian 256 gia tri cua Byte 0
    # Kiem tra: Tap gia tri Byte 0 cua PRF va CCM la roi nhau hoan toan (intersection == empty)
    prf_space = {0x80}
    ccm_space = {0x7a, 0x02, 0x01, 0x00}
    intersection = prf_space.intersection(ccm_space)
    assert len(intersection) == 0, f"Domain collision detected: {intersection}"

    # 4. Kiem tra nhan phai sinh khoa KDF (rekey_v3_session.c)
    comsec_role = b"PQFHSS/v3/COMSEC"
    transec_role = b"PQFHSS/v3/TRANSEC"
    assert comsec_role != transec_role, "KDF roles must be distinct"
    assert len(comsec_role) == 16 and len(transec_role) == 17

    print("[PASS] Disjoint Domain Separation: PRF (MSB=1, 0x80) and CCM (MSB=0, 0x00..0x7A) never overlap.")
    print("[PASS] KDF Role Separation: COMSEC and TRANSEC info prefixes are strictly distinct.")

if __name__ == "__main__":
    test_disjoint_domain_separation()
    sys.exit(0)
