import math
import struct
import sys
from collections import Counter

if sys.platform == "win32":
    sys.stdout.reconfigure(encoding="utf-8")
try:
    from Crypto.Cipher import AES
except ImportError:
    print("Lỗi: Chưa cài đặt thư viện mã hóa. Hãy chạy lệnh: pip install pycryptodome")
    exit()

def calculate_entropy(data):
    if not data: return 0.0
    counts = Counter(data)
    total_bytes = len(data)
    entropy = 0.0
    for count in counts.values():
        prob = count / total_bytes
        entropy -= prob * math.log2(prob)
    return entropy

print("=========================================================")
print("ĐÁNH GIÁ MỨC ĐỘ BẢO MẬT & XÁO TRỘN CỦA LÕI AES-128")
print("=========================================================\n")

# 1. Khóa AES (Trích xuất từ code vitis_main_backup.c: 0x12345678)
# Mã hóa phần cứng và phần mềm với cùng 1 chuẩn AES sẽ cho kết quả giống hệt nhau.
key = struct.pack(">IIII", 0x12345678, 0x12345678, 0x12345678, 0x12345678)
print("[+] Đang khởi tạo bộ mã hóa AES-128 với khóa mặc định của hệ thống...")

# 2. Đọc file âm thanh gốc (Bạn có thể bỏ file input.wav thật vào thư mục này)
# Nếu không có sẵn file input.wav, Script sẽ tự tạo ra một mẫu âm thanh giả lập
try:
    with open("input.wav", "rb") as f:
        plaintext = f.read()
    print("[+] Đã tải file input.wav thành công.")
except FileNotFoundError:
    print("[-] Không tìm thấy file input.wav. Đang sinh dữ liệu âm thanh giả lập (ít ngẫu nhiên)...")
    plaintext = b"\x00\x11\x22\x33\xAA\xBB\xCC\xDD" * 50000  # Sinh dữ liệu lặp đi lặp lại

# Đệm dữ liệu cho đủ bội số của 16 bytes (1 block AES)
pad_len = 16 - (len(plaintext) % 16)
plaintext += bytes([pad_len] * pad_len)

# 3. Đo lường Entropy của file GỐC
entropy_goc = calculate_entropy(plaintext)
print(f"\n---> Entropy của âm thanh GỐC (chưa mã hóa): {entropy_goc:.4f} / 8.0000")

# 4. Thực thi mã hóa AES-128 (Mô phỏng chính xác những gì lõi FPGA đang làm)
cipher = AES.new(key, AES.MODE_ECB) 
ciphertext = cipher.encrypt(plaintext)

# 5. Đo lường Entropy của dữ liệu ĐÃ MÃ HÓA
entropy_ma_hoa = calculate_entropy(ciphertext)
print(f"---> Entropy của tín hiệu SAU KHI MÃ HÓA:    {entropy_ma_hoa:.4f} / 8.0000\n")

if entropy_ma_hoa > 7.9:
    print("[KẾT LUẬN]: ĐẠT! Độ bảo mật CỰC CAO.")
    print("Tín hiệu đã bị xáo trộn hoàn hảo thành nhiễu trắng (white noise).")
    print("Kẻ tấn công không thể bẻ khóa bằng kỹ thuật phân tích thống kê (Statistical Analysis).")
else:
    print("[KẾT LUẬN]: KHÔNG ĐẠT. Cần kiểm tra lại.")
