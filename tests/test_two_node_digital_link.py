#!/usr/bin/env python3
"""
Unit test: Kiem chung lien ket 2 nut o tang so (Digital Two-Node Verification).
- Node B (Receiver - PC): Doc lap hoan toan bang Python (scripts/pc_receiver_node.py)
- Node A (Transmitter): Dong vai tro Bo ZC702 phat ct va cac khung 44B
- Kiem tra:
  1. Bat tay ML-KEM-768 2 nut doc lap (Decaps tren B voi sk_B).
  2. Multi-epoch in-flight streaming: B tu dong chon khoa theo epoch trong header.
  3. Chong tan cong Dong bang Cua so (Window Freezing): Giam mao seq cuc lon khong anh huong he thong.
  4. Chong phat lai (Replay Protection).
"""
import sys, struct, ctypes as c
from pathlib import Path
from cryptography.hazmat.primitives.ciphers.aead import AESCCM
from cryptography.hazmat.primitives.kdf.hkdf import HKDF
from cryptography.hazmat.primitives import hashes

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / 'scripts'))
from pc_receiver_node import PCReceiverNode, DLL_PATH

def derive_tx_key(master_ss: bytes, session_id: bytes, epoch: int) -> bytes:
    salt = b"PQFHSS/v3/session"
    info = b"PQFHSS/v3/COMSEC" + bytes([0]) + session_id + struct.pack('>I', epoch)
    hkdf = HKDF(algorithm=hashes.SHA256(), length=16, salt=salt, info=info)
    return hkdf.derive(master_ss)

def test_two_node_digital_link():
    print("=== BAT DAU KIEM CHUNG LIEN KET 2 NUT SO (DIGITAL TWO-NODE) ===")
    lib = c.CDLL(str(DLL_PATH))
    B = c.c_ubyte
    def buf(d): return (B * len(d)).from_buffer_copy(d)

    # 1. PHA BAT TAY KEM (HANDSHAKE)
    # Node B (PC) sinh (pk_B, sk_B)
    node_b = PCReceiverNode()
    pk_b = node_b.generate_keypair()
    assert len(pk_b) == 1184
    print("[1] Node B (PC) sinh cap khoa ML-KEM-768 thanh cong.")

    # Node A (Transmitter) nhan pk_B, goi Encaps sinh ct va SS_A
    ct_a = (B * 1088)()
    ss_a = (B * 32)()
    assert lib.PQCLEAN_MLKEM768_CLEAN_crypto_kem_enc(ct_a, ss_a, buf(pk_b)) == 0
    ss_a_bytes = bytes(ss_a)
    ct_a_bytes = bytes(ct_a)
    session_id = b'\x01\x23\x45\x67\x89\xab\xcd\xef'
    print("[2] Node A (Transmitter) Encaps tao Ciphertext 1088B va SS.")

    # Node B nhan ct_a va session_id, goi Decaps sinh SS_B
    ss_b_bytes = node_b.decapsulate_session(ct_a_bytes, session_id)
    assert ss_a_bytes == ss_b_bytes, "Shared Secret mismatch giua 2 nut!"
    print("[3] Node B (PC) Decaps thanh cong: SS_A == SS_B (100% MATCH).")

    # 2. STREAMING KHUNG 44B QUA NHIEU EPOCH
    # Phat 256 khung qua 4 epoch: 1, 2, 3, 4
    total_frames = 256
    frames_per_epoch = 64
    tx_keys = {ep: derive_tx_key(ss_a_bytes, session_id, ep) for ep in range(1, 5)}

    for seq in range(total_frames):
        epoch = (seq // frames_per_epoch) + 1
        slot = seq * 2
        key = tx_keys[epoch]
        payload = struct.pack('>4I', seq, seq + 1, seq + 2, seq + 3) # 16B payload

        # Node A ma hoa AES-CCM
        nonce = session_id + struct.pack('>I', seq)
        aad = struct.pack('>III', epoch, seq, slot)
        aesccm = AESCCM(key, tag_length=16)
        wire_enc = aesccm.encrypt(nonce, payload, aad)
        ciphertext = wire_enc[:16]
        tag = wire_enc[16:]

        # Khung wire 44-byte: Header(12B) || Ciphertext(16B) || Tag(16B)
        frame_44b = aad + ciphertext + tag
        assert len(frame_44b) == 44

        # Node B tiep nhan va xu ly
        ok, dec_payload, msg = node_b.process_wire_frame(frame_44b)
        assert ok, f"Node B fail tai frame seq={seq}: {msg}"
        assert dec_payload == payload, f"Payload mismatch tai seq={seq}"

    assert node_b.auth_ok_cnt == total_frames
    assert node_b.auth_err_cnt == 0
    assert node_b.last_seq == total_frames - 1
    print(f"[4] Da stream {total_frames} khung 44B qua 4 Epoch. Node B xac thuc 100% OK.")

    # 3. KIEM TRA CHONG TAN CONG DONG BANG CUA SO (WINDOW FREEZING ATTACK)
    # Ke tan cong gui goi tin voi seq cuc lon (seq=999999) nhung sai MAC tag
    bad_aad = struct.pack('>III', 4, 999999, 5000)
    fake_frame = bad_aad + bytes(16) + bytes([0xAA] * 16)
    last_seq_before = node_b.last_seq
    ok, _, msg = node_b.process_wire_frame(fake_frame)
    assert not ok and msg == "AUTH_TAG_MISMATCH"
    assert node_b.last_seq == last_seq_before, "LOI: last_seq bi thay doi boi goi tin gia mao!"
    print("[5] Chong Window Freezing: Goi tin gia mao seq lon bi loai, last_seq giu nguyen.")

    # 4. TIEP TUC PHAT KHUNG HOP LE SAU TAN CONG
    next_seq = total_frames
    next_payload = b'VALID_POST_ATK__'
    next_nonce = session_id + struct.pack('>I', next_seq)
    next_aad = struct.pack('>III', 4, next_seq, 600)
    wire_next = AESCCM(tx_keys[4], tag_length=16).encrypt(next_nonce, next_payload, next_aad)
    ok, dec_p, _ = node_b.process_wire_frame(next_aad + wire_next)
    assert ok and dec_p == next_payload
    print("[6] He thong duy tri hoat dong binh thuong sau khi ngan chan goi tin gia.")

    # 5. KIEM TRA CHONG PHAT LAI (REPLAY PROTECTION)
    replay_frame = frame_44b # Khung cu da phat
    ok, _, msg = node_b.process_wire_frame(replay_frame)
    assert not ok and msg == "REPLAY_DETECTED"
    assert node_b.replay_err_cnt == 1
    print("[7] Chong phat lai: Phat lai khung cu bi Node B tu choi dung nhu thiet ke.")

    # 6. XUAT FILE AM THANH
    res = node_b.export_wav(str(ROOT / 'build/security/two_node_audio.wav'))
    assert res['status'] == 'PASS'
    print(f"[8] Xuat audio WAV thanh cong ({res['frames']} frames, CRC32: {res['crc32']}).")
    print("ALL DIGITAL TWO-NODE VERIFICATION CHECKS PASS (100% SUCCESS)!")

if __name__ == '__main__':
    test_two_node_digital_link()
