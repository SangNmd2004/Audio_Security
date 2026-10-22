#!/usr/bin/env python3
"""
T7: Danh gia chi phi PQC (ML-KEM-768) so voi duong co so (X25519):
1. Kich thuoc payload va thoi gian tinh toan ARM Cortex-A9
2. Airtime tren cac muc toc do kenh truyen (10 kbps, 19.2 kbps, 64 kbps, 528 kbps)
3. Thoi gian thiet lap khoa theo ty le mat goi p in [0, 0.3] voi khung wire 44B
4. Phan tich yeu cau ky thuat cho link vo tuyen (FEC / Erasure Coding)
"""
import json, math, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

# Thong so ML-KEM-768 (FIPS 203)
MLKEM_PK_BYTES = 1184
MLKEM_CT_BYTES = 1088
MLKEM_TOTAL_BYTES = MLKEM_PK_BYTES + MLKEM_CT_BYTES # 2272 bytes
# Thoi gian thuc do tren ZC702 Cortex-A9 @ 667 MHz
MLKEM_COMPUTE_MS = 5.54 # KeyGen 1.64 + Encaps 1.83 + Decaps 2.07

# Thong so X25519 (RFC 7748)
X25519_PK_BYTES = 32
X25519_CT_BYTES = 32 # Ephemeral public key
X25519_TOTAL_BYTES = X25519_PK_BYTES + X25519_CT_BYTES # 64 bytes
X25519_COMPUTE_MS = 1.60 # Uoc tinh tren Cortex-A9 (2x ScalarMult 0.8ms)

# Khung wire cua du an: 44 bytes (12B header, 16B payload, 16B tag)
FRAME_PAYLOAD_BYTES = 16

RATES_BPS = [10000, 19200, 64000, 528000]
LOSS_RATES = [0.0, 0.01, 0.05, 0.10, 0.20, 0.30]

def calculate_airtime(bytes_len, rate_bps):
    return (bytes_len * 8.0) / rate_bps

def main():
    print("=== T7: DANH GIA CHI PHI PQC (ML-KEM-768) SO VOI X25519 ===")
    
    # 1. So sanh kich thuoc va airtime
    print(f"\n1. SO SANH KICH THUOC KHOA VA AIRTIME:")
    print(f"| {'Toc do kenh':<12} | {'Airtime X25519 (s)':<20} | {'Airtime ML-KEM (s)':<20} | {'He so tang':<12} |")
    print(f"|{'-'*14}|{'-'*22}|{'-'*22}|{'-'*14}|")
    
    rate_results = []
    for r in RATES_BPS:
        t_x25519 = calculate_airtime(X25519_TOTAL_BYTES, r)
        t_mlkem = calculate_airtime(MLKEM_TOTAL_BYTES, r)
        ratio = t_mlkem / t_x25519
        rate_results.append({
            "rate_bps": r,
            "x25519_airtime_s": round(t_x25519, 4),
            "mlkem_airtime_s": round(t_mlkem, 4),
            "airtime_ratio": round(ratio, 2)
        })
        print(f"| {r/1000:6.1f} kb/s  | {t_x25519:18.4f} s | {t_mlkem:18.4f} s | {ratio:10.1f}x |")
    
    # 2. Phan manh goi tin voi khung wire 44B
    frags_ct_mlkem = math.ceil(MLKEM_CT_BYTES / FRAME_PAYLOAD_BYTES) # 68 goi
    frags_pk_mlkem = math.ceil(MLKEM_PK_BYTES / FRAME_PAYLOAD_BYTES) # 74 goi
    total_frags_mlkem = frags_ct_mlkem + frags_pk_mlkem # 142 goi
    
    frags_ct_x25519 = math.ceil(X25519_CT_BYTES / FRAME_PAYLOAD_BYTES) # 2 goi
    frags_pk_x25519 = math.ceil(X25519_PK_BYTES / FRAME_PAYLOAD_BYTES) # 2 goi
    total_frags_x25519 = frags_ct_x25519 + frags_pk_x25519 # 4 goi
    
    print(f"\n2. PHAN MANH GIAO TIEP VOI KHUNG WIRE 44B (16B PAYLOAD):")
    print(f"- ML-KEM-768: {frags_pk_mlkem} goi (PK) + {frags_ct_mlkem} goi (CT) = {total_frags_mlkem} goi")
    print(f"- X25519:     {frags_pk_x25519} goi (PK) + {frags_ct_x25519} goi (CT) = {total_frags_x25519} goi")
    
    # 3. Mo hinh hoa thoi gian thiet lap theo ty le mat goi (Loss Rate)
    # Gia dinh kenh truyen 19.2 kbps, ARQ Selective Repeat
    base_rate = 19200
    frame_airtime = (44 * 8.0) / base_rate # ~18.33 ms moi khung wire
    
    loss_results = []
    print(f"\n3. THOI GIAN THIET LAP KHOA TAI 19.2 KBPS THEO TY LE MAT GOI (ARQ):")
    print(f"| {'Mat goi (p)':<12} | {'ML-KEM Goy Ky Vong':<20} | {'ML-KEM Thoi Gian':<18} | {'X25519 Thoi Gian':<18} |")
    print(f"|{'-'*14}|{'-'*22}|{'-'*20}|{'-'*20}|")
    
    for p in LOSS_RATES:
        eff = 1.0 - p if p < 1.0 else 0.001
        exp_pkts_mlkem = total_frags_mlkem / eff
        time_mlkem = (exp_pkts_mlkem * frame_airtime) + (MLKEM_COMPUTE_MS / 1000.0)
        
        exp_pkts_x25519 = total_frags_x25519 / eff
        time_x25519 = (exp_pkts_x25519 * frame_airtime) + (X25519_COMPUTE_MS / 1000.0)
        
        # Xac suat nhan nguyen ven ca khoi CT (khong ARQ)
        p_burst_ct_mlkem = (1.0 - p) ** frags_ct_mlkem
        p_burst_ct_x25519 = (1.0 - p) ** frags_ct_x25519
        
        loss_results.append({
            "packet_loss_rate": p,
            "mlkem_expected_packets": round(exp_pkts_mlkem, 1),
            "mlkem_handshake_time_s": round(time_mlkem, 3),
            "x25519_expected_packets": round(exp_pkts_x25519, 1),
            "x25519_handshake_time_s": round(time_x25519, 3),
            "ct_burst_success_mlkem": round(p_burst_ct_mlkem, 5),
            "ct_burst_success_x25519": round(p_burst_ct_x25519, 5)
        })
        print(f"| {p*100:6.1f}%       | {exp_pkts_mlkem:18.1f}  | {time_mlkem:16.3f} s | {time_x25519:16.3f} s |")
    
    # 4. Xuat bao cao JSON
    output_report = {
        "metric": "T7_PQC_LINK_OVERHEAD_ANALYSIS",
        "parameters": {
            "mlkem768_bytes": {"pk": MLKEM_PK_BYTES, "ct": MLKEM_CT_BYTES, "total": MLKEM_TOTAL_BYTES},
            "x25519_bytes": {"pk": X25519_PK_BYTES, "ct": X25519_CT_BYTES, "total": X25519_TOTAL_BYTES},
            "cortex_a9_compute_ms": {"mlkem768": MLKEM_COMPUTE_MS, "x25519": X25519_COMPUTE_MS},
            "wire_frame_bytes": 44,
            "wire_payload_bytes": 16
        },
        "airtime_comparison": rate_results,
        "packet_loss_analysis_at_19k2": loss_results,
        "key_takeaway": (
            "Kich thuoc CT ML-KEM-768 (1088B) yeu cau 68 khung wire 44B. "
            "Khi mat goi p=10%, xac suat truyen thanh cong nguyen ven ca khoi khong ARQ chi la 0.076% (0.9^68), "
            "doi hoi bat buoc phai co co che ARQ phan manh hoac FEC Erasure Coding tren link vo tuyen."
        )
    }
    
    out_file = ROOT / 'docs/results/T7_PQC_LINK_OVERHEAD_ANALYSIS.json'
    out_file.parent.mkdir(parents=True, exist_ok=True)
    out_file.write_text(json.dumps(output_report, indent=2))
    print(f"\nBao cao T7 da duoc luu tai: {out_file}")
    return 0

if __name__ == '__main__':
    sys.exit(main())
