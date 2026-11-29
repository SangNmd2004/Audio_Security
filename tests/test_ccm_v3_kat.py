"""Fixed project vectors plus a pinned NIST sample for the software oracles."""
from pathlib import Path
import json
from cryptography.hazmat.primitives.ciphers.aead import AESCCM
from cryptography.exceptions import InvalidTag
from Crypto.Cipher import AES

ROOT = Path(__file__).resolve().parents[1]
FIXTURE = ROOT / 'tests/fixtures/ccm_v3_kat.json'


def both(key, nonce, plaintext, aad):
    first = AESCCM(key, tag_length=16).encrypt(nonce, plaintext, aad)
    second = AES.new(key, AES.MODE_CCM, nonce=nonce, mac_len=16)
    second.update(aad)
    assert first == second.encrypt(plaintext) + second.digest()
    return first


def main():
    fixture = json.loads(FIXTURE.read_text())
    official = fixture['nist_oracle_reference']
    values = [bytes.fromhex(official[k]) for k in ('key', 'nonce', 'plaintext', 'aad')]
    assert both(*values).hex() == official['ciphertext_and_tag'].lower()
    count = 0
    nonces = set()
    for case in fixture['project_cases']:
        key, nonce, pt, aad = [bytes.fromhex(case[k]) for k in
                               ('key', 'nonce', 'plaintext', 'aad')]
        assert (len(nonce), len(pt), len(aad)) == (12, 16, 12)
        assert aad == b''.join(case[k].to_bytes(4, 'big') for k in
                              ('epoch', 'sequence', 'slot'))
        assert nonce == bytes.fromhex(case['session']) + aad[4:8]
        assert (key, nonce) not in nonces
        nonces.add((key, nonce))
        expected = bytes.fromhex(case['ciphertext'] + case['tag'])
        assert both(key, nonce, pt, aad) == expected
        frame = aad + expected
        for bit in range(len(frame) * 8):
            bad = bytearray(frame)
            bad[bit // 8] ^= 1 << (bit % 8)
            bad_nonce = bytes.fromhex(case['session']) + bytes(bad[4:8])
            try:
                AESCCM(key, tag_length=16).decrypt(bad_nonce, bytes(bad[12:]), bytes(bad[:12]))
            except InvalidTag:
                count += 1
            else:
                raise AssertionError('Modified frame authenticated')
    assert count == 1408
    print('PASS: 4 fixed project KATs, 1408 single-bit rejects; pinned NIST oracle vector')


if __name__ == '__main__':
    main()
