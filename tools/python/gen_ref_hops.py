import os
from cryptography.hazmat.primitives.ciphers import Cipher, algorithms, modes
from cryptography.hazmat.backends import default_backend

def generate_hops():
    # Khóa = Toàn bộ 0 (Giống trong TB)
    key = bytes([0] * 16)
    cipher = Cipher(algorithms.AES(key), modes.ECB(), backend=default_backend())
    
    # Ở TB, chúng ta nạp cấu hình:
    # Epoch = 1
    epoch = 1
    
    print("Sinh 10,000 hops tham chiếu từ AES-128...")
    with open('ref_hops.txt', 'w') as f:
        for slot in range(10000):
            # Trong Verilog, bản rõ là {95'd0, epoch, hop_slot_index}
            # Độ dài: 95 + 1 + 32 = 128 bit = 16 byte
            # Dạng số nguyên: (epoch << 32) | slot
            pt_int = (epoch << 32) | slot
            
            # Chuyển thành mảng 16 byte theo thứ tự Big-Endian (phù hợp với Verilog)
            pt_bytes = pt_int.to_bytes(16, byteorder='big')
            
            # Mã hóa AES-ECB
            encryptor = cipher.encryptor()
            ct = encryptor.update(pt_bytes) + encryptor.finalize()
            
            # Trong Verilog, hop_index = aes_ciphertext_out[5:0]
            # Ở dạng Big-Endian, aes_ciphertext_out[5:0] chính là 6 bit cuối cùng của byte cuối cùng
            hop = ct[-1] & 0x3F
            f.write(f"{hop}\n")
            
    print("Đã ghi xong ref_hops.txt")

if __name__ == "__main__":
    generate_hops()
