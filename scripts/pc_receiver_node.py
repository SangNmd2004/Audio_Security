#!/usr/bin/env python3
"""
PC Independent Receiver Node (Digital Two-Node Architecture).
Trien khai ben thu doc lap hoan toan tren PC bang Python:
- ML-KEM-768 Decaps (PQClean DLL)
- Multi-Epoch Key Management (HKDF-SHA256 RFC 5869)
- Wire Header AAD & Key Selection theo epoch
- AES-CCM-128 MAC Tag Authentication (NIST SP 800-38C)
- Strict Replay Protection (last_seq cap nhat SAU KHI xac thuc tag thanh cong)
- Fail-Closed Audio Publisher
"""
import struct, ctypes as c, wave
from pathlib import Path
from cryptography.hazmat.primitives.ciphers.aead import AESCCM
from cryptography.hazmat.primitives.kdf.hkdf import HKDF
from cryptography.hazmat.primitives import hashes

ROOT = Path(__file__).resolve().parents[1]
DLL_PATH = ROOT / 'build/security/security_test.dll'

class PCReceiverNode:
    def __init__(self):
        self._lib = c.CDLL(str(DLL_PATH))
        self.B = c.c_ubyte
        self.pk = (self.B * 1184)()
        self.sk = (self.B * 2400)()
        self.master_ss = None
        self.session_id = None
        self.epoch_keys = {}
        self.last_seq = -1
        self.last_slot = -1
        self.auth_ok_cnt = 0
        self.auth_err_cnt = 0
        self.replay_err_cnt = 0
        self.received_payloads = []

    def _buf(self, d):
        return (self.B * len(d)).from_buffer_copy(d)

    def generate_keypair(self) -> bytes:
        """Sinh cap khoa ML-KEM-768 tren PC: (pk, sk)."""
        ret = self._lib.PQCLEAN_MLKEM768_CLEAN_crypto_kem_keypair(self.pk, self.sk)
        if ret != 0:
            raise RuntimeError("KeyGen failed")
        return bytes(self.pk)

    def decapsulate_session(self, ct: bytes, session_id: bytes) -> bytes:
        """Giai ma ciphertext KEM thanh Shared Secret SS va khoi tao KDF."""
        if len(ct) != 1088 or len(session_id) != 8:
            raise ValueError("Invalid CT or Session ID length")
        ss_out = (self.B * 32)()
        ret = self._lib.PQCLEAN_MLKEM768_CLEAN_crypto_kem_dec(ss_out, self._buf(ct), self.sk)
        if ret != 0:
            raise RuntimeError("Decaps failed")
        self.master_ss = bytes(ss_out)
        self.session_id = session_id
        self.epoch_keys.clear()
        self.last_seq = -1
        self.last_slot = -1
        self.auth_ok_cnt = 0
        self.auth_err_cnt = 0
        self.replay_err_cnt = 0
        self.received_payloads.clear()
        # Khoi tao khoa Epoch 1
        self.get_or_derive_key(1)
        return self.master_ss

    def get_or_derive_key(self, epoch: int) -> bytes:
        """Phai sinh khoa COMSEC cho epoch bang HKDF-SHA256 (RFC 5869)."""
        if epoch in self.epoch_keys:
            return self.epoch_keys[epoch]
        if not self.master_ss or not self.session_id:
            raise RuntimeError("Session not initialized")
        salt = b"PQFHSS/v3/session"
        info = b"PQFHSS/v3/COMSEC" + bytes([0]) + self.session_id + struct.pack('>I', epoch)
        hkdf = HKDF(algorithm=hashes.SHA256(), length=16, salt=salt, info=info)
        key = hkdf.derive(self.master_ss)
        self.epoch_keys[epoch] = key
        return key

    def process_wire_frame(self, frame_bytes: bytes) -> tuple[bool, bytes, str]:
        """
        Xu ly khung wire 44-byte:
        [0..3]: epoch (uint32_be)
        [4..7]: seq (uint32_be)
        [8..11]: slot (uint32_be)
        [12..27]: ciphertext (16B)
        [28..43]: tag (16B)
        """
        if len(frame_bytes) != 44:
            self.auth_err_cnt += 1
            return False, b'', "BAD_FRAME_LEN"

        epoch, seq, slot = struct.unpack('>III', frame_bytes[0:12])
        ciphertext = frame_bytes[12:28]
        tag = frame_bytes[28:44]

        # 1. Kiem tra so thu tu (Replay Guard so bo)
        if self.last_seq >= 0 and seq <= self.last_seq:
            self.replay_err_cnt += 1
            return False, b'', "REPLAY_DETECTED"

        # 2. Chon khoa theo epoch trong header
        try:
            key = self.get_or_derive_key(epoch)
        except Exception:
            self.auth_err_cnt += 1
            return False, b'', "KEY_DERIVATION_FAIL"

        # 3. Nonce = session_id (8B) || seq (4B)
        nonce = self.session_id + struct.pack('>I', seq)
        aad = frame_bytes[0:12] # AAD gom epoch, seq, slot

        # 4. Xac thuc MAC Tag va giai ma AES-CCM
        aesccm = AESCCM(key, tag_length=16)
        try:
            plaintext = aesccm.decrypt(nonce, ciphertext + tag, aad)
        except Exception:
            # MAC Tag khong khop!
            self.auth_err_cnt += 1
            # BAT BIEN: Khong cap nhat last_seq khi xac thuc that bai!
            return False, b'', "AUTH_TAG_MISMATCH"

        # 5. Xac thuc thanh cong -> Cap nhat seq va luu payload
        self.auth_ok_cnt += 1
        self.last_seq = seq
        self.last_slot = slot
        self.received_payloads.append(plaintext)
        return True, plaintext, "OK"

    def export_wav(self, output_path: str, sample_rate: int = 48000) -> dict:
        """Ghi cac mau am thanh da giai ma ra tep WAV va tinh CRC32."""
        if not self.received_payloads:
            return {"status": "EMPTY", "frames": 0, "crc32": 0}

        raw_data = b''.join(self.received_payloads)
        out_p = Path(output_path)
        out_p.parent.mkdir(parents=True, exist_ok=True)

        with wave.open(str(out_p), 'wb') as wf:
            wf.setnchannels(1)
            wf.setsampwidth(2)
            wf.setframerate(sample_rate)
            wf.writeframes(raw_data)

        # Tinh CRC32
        crc = 0xFFFFFFFF
        for b in raw_data:
            crc ^= b
            for _ in range(8):
                crc = (crc >> 1) ^ (0xEDB88320 if (crc & 1) else 0)
        crc = (~crc) & 0xFFFFFFFF

        return {
            "status": "PASS",
            "frames": len(self.received_payloads),
            "bytes": len(raw_data),
            "crc32": f"{crc:08x}",
            "file": str(out_p)
        }

if __name__ == "__main__":
    node = PCReceiverNode()
    pk = node.generate_keypair()
    print(f"[PC_NODE] Generated ML-KEM-768 PK ({len(pk)} bytes)")
