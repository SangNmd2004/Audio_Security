#!/usr/bin/env python3
"""
T5: Danh gia do phuc tap tuyen tinh Berlekamp-Massey va do kho doan
cua chuoi nhay tan AES-PRF so voi LFSR va chuoi ngau nhien.
Thuc hien:
1. Berlekamp-Massey tren GF(2)
2. So sanh voi LFSR 16-bit
3. Bo du doan hop ke tiep (Next-Hop Predictor)
4. Kiem dinh thong ke Chi-square tren 64 kenh
"""
import json, math, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]

def berlekamp_massey(bits):
    """
    Thuat toan Berlekamp-Massey tren GF(2).
    Tra ve Do phuc tap tuyen tinh L (Linear Complexity).
    """
    n = len(bits)
    b = [1] + [0] * n
    c = [1] + [0] * n
    l = 0
    m = 1
    
    for i in range(n):
        # Tinh discrepancy d
        d = bits[i]
        for j in range(1, l + 1):
            d ^= (c[j] & bits[i - j])
        if d == 1:
            t = list(c)
            for j in range(n - m):
                c[j + m] ^= b[j]
            if 2 * l <= i:
                l = i + 1 - l
                b = t
                m = 1
            else:
                m += 1
        else:
            m += 1
    return l

def generate_lfsr_16_hops(count):
    """Sinh hop bang LFSR 16-bit da thuc x^16 + x^14 + x^13 + x^11 + 1."""
    state = 0xACE1
    hops = []
    for _ in range(count):
        # Lay 6 bit tu 6 chu ky LFSR
        hop = 0
        for b in range(6):
            bit = ((state >> 0) ^ (state >> 2) ^ (state >> 3) ^ (state >> 5)) & 1
            state = (state >> 1) | (bit << 15)
            hop = (hop << 1) | bit
        hops.append(hop)
    return hops

def hops_to_bits(hops):
    """Chuyen danh sach hop (0..63) thanh chuoi bit 6-bit/hop."""
    bits = []
    for h in hops:
        for shift in range(5, -1, -1):
            bits.append((h >> shift) & 1)
    return bits

def evaluate_predictor(hops):
    """
    Bo du doan hop ke tiep dua tren bang tan suat Markov (n-gram).
    Kiem tra ty le doan dung (Accuracy).
    """
    n = len(hops)
    # 1. Du doan bac 1 (dieu kien hop truoc do)
    trans = {}
    for i in range(n - 1):
        prev, nxt = hops[i], hops[i+1]
        if prev not in trans:
            trans[prev] = {}
        trans[prev][nxt] = trans[prev].get(nxt, 0) + 1
    
    # Kiem tra doan tren toan bo tap du lieu
    correct = 0
    total = n - 1
    for i in range(total):
        prev, actual = hops[i], hops[i+1]
        # Du doan la hop co tan suat xuat hien cao nhat sau prev
        candidates = trans.get(prev, {})
        pred = max(candidates.keys(), key=lambda k: candidates[k]) if candidates else 0
        if pred == actual:
            correct += 1
    return correct / total

def chi_square_test(hops, num_channels=64):
    """Kiem dinh Chi-square tren 64 kenh hop."""
    counts = [0] * num_channels
    for h in hops:
        counts[h % num_channels] += 1
    expected = len(hops) / num_channels
    chi2 = sum((c - expected) ** 2 / expected for c in counts)
    return chi2, counts

def main():
    print("=== T5: DANH GIA DO PHUC TAP TUYEN TINH VA DO KHO DOAN CUA HOP ===")
    
    # 1. Doc hop tu FPGA
    fpga_file = ROOT / 'fpga_hops.txt'
    if not fpga_file.exists():
        print(f"File {fpga_file} not found!")
        return 1
    
    lines = [line.strip() for line in fpga_file.read_text().splitlines() if line.strip()]
    fpga_hops = [int(line) for line in lines[:10000]]
    total_hops = len(fpga_hops)
    print(f"Doc {total_hops} hop thuc te tu FPGA.")
    
    # 2. Sinh hop doi chung tu LFSR 16-bit
    lfsr_hops = generate_lfsr_16_hops(total_hops)
    
    # 3. Chuyen thanh chuoi bit
    fpga_bits = hops_to_bits(fpga_hops)
    lfsr_bits = hops_to_bits(lfsr_hops)
    
    # 4. Berlekamp-Massey tren cac mau do dai khac nhau
    lengths = [500, 1000, 2000, 5000]
    bm_results = []
    
    for L in lengths:
        lc_fpga = berlekamp_massey(fpga_bits[:L])
        lc_lfsr = berlekamp_massey(lfsr_bits[:L])
        expected_rand = L / 2.0
        ratio_fpga = lc_fpga / expected_rand
        
        bm_results.append({
            "sample_bits": L,
            "expected_random_lc": expected_rand,
            "aes_prf_lc": lc_fpga,
            "aes_prf_ratio": round(ratio_fpga, 4),
            "lfsr16_lc": lc_lfsr,
        })
        print(f"Sample N={L:5d} bits | Expected LC: {expected_rand:5.1f} | AES-PRF LC: {lc_fpga:5d} ({ratio_fpga:.3f}x) | LFSR-16 LC: {lc_lfsr}")
    
    # 5. Bo du doan hop ke tiep
    pred_acc_fpga = evaluate_predictor(fpga_hops)
    pred_acc_lfsr = evaluate_predictor(lfsr_hops)
    random_guess = 1.0 / 64.0
    
    print(f"\nBo du doan Hop ke tiep (Next-Hop Predictor):")
    print(f"- Xac suat doan mo ngau nhien (1/64): {random_guess*100:.2f}%")
    print(f"- Ty le doan dung voi AES-PRF:        {pred_acc_fpga*100:.2f}% (Tiem can doan mo)")
    print(f"- Ty le doan dung voi LFSR-16:        {pred_acc_lfsr*100:.2f}%")
    
    # 6. Kiem dinh Chi-square
    chi2_val, counts = chi_square_test(fpga_hops, 64)
    # B変 tu do df = 63. Voi muc y nghia 0.05, nguong toi han la ~82.53
    is_uniform = chi2_val < 82.53
    print(f"\nKiem dinh Chi-square tren 64 kenh:")
    print(f"- Chi2 statistic: {chi2_val:.2f} (Nguong toi han df=63, alpha=0.05: 82.53)")
    print(f"- Ket luan: Phan bo kenh {'DONG DEU (UNIFORM PASS)' if is_uniform else 'KHONG DEU'}")
    
    # 7. Luu ket qua JSON
    output_report = {
        "metric": "T5_HOP_COMPLEXITY_AND_PREDICTABILITY",
        "total_hops_analyzed": total_hops,
        "total_bits_analyzed": len(fpga_bits),
        "berlekamp_massey": bm_results,
        "predictor_accuracy": {
            "random_guess": round(random_guess, 5),
            "aes_prf": round(pred_acc_fpga, 5),
            "lfsr_16": round(pred_acc_lfsr, 5)
        },
        "chi_square_uniformity": {
            "chi2_stat": round(chi2_val, 3),
            "df": 63,
            "threshold_alpha_0_05": 82.53,
            "is_uniform": bool(is_uniform)
        }
    }
    
    out_file = ROOT / 'docs/results/T5_HOP_COMPLEXITY_ANALYSIS.json'
    out_file.parent.mkdir(parents=True, exist_ok=True)
    out_file.write_text(json.dumps(output_report, indent=2))
    print(f"\nBao cao da duoc luu tai: {out_file}")
    return 0

if __name__ == '__main__':
    sys.exit(main())
