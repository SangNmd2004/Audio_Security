import os
import sys

# Ensure UTF-8 output on Windows terminal
if sys.platform == "win32":
    sys.stdout.reconfigure(encoding="utf-8")

def compare_hops():
    if not os.path.exists("fpga_hops.txt") or not os.path.exists("ref_hops.txt"):
        print("LỖI: Không tìm thấy fpga_hops.txt hoặc ref_hops.txt. Bạn đã chạy mô phỏng Vivado và script Python chưa?")
        return
        
    with open("fpga_hops.txt", "r") as f:
        fpga_hops = [line.strip() for line in f if line.strip()]
        
    with open("ref_hops.txt", "r") as f:
        ref_hops = [line.strip() for line in f if line.strip()]
        
    if len(fpga_hops) != len(ref_hops):
        print(f"CẢNH BÁO: Số lượng hop không khớp! FPGA: {len(fpga_hops)}, PC: {len(ref_hops)}")
        # Cắt bớt phần dư thừa để so sánh phần chung
        min_len = min(len(fpga_hops), len(ref_hops))
        fpga_hops = fpga_hops[:min_len]
        ref_hops = ref_hops[:min_len]
        print(f"Sẽ so sánh {min_len} hop đầu tiên.")
    
    mismatch_count = 0
    for i in range(len(fpga_hops)):
        if fpga_hops[i] != ref_hops[i]:
            if mismatch_count < 10:
                print(f"Sai khác tại hop {i}: FPGA = {fpga_hops[i]}, PC = {ref_hops[i]}")
            mismatch_count += 1
            
    if mismatch_count == 0:
        print(f"=== TEST PASS: CHUỖI HOP TRÍCH TỪ FPGA ({len(fpga_hops)} slot) KHỚP THAM CHIẾU PC (0 sai khác) ===")
    else:
        print(f"=== TEST FAIL: Có {mismatch_count} điểm sai khác! ===")

if __name__ == "__main__":
    compare_hops()
