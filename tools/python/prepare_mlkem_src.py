import os
import shutil

def main():
    src_dir = "PQClean/crypto_kem/ml-kem-768/clean"
    common_dir = "PQClean/common"
    dest_dir = "mlkem_src"
    
    if not os.path.exists(dest_dir):
        os.makedirs(dest_dir)
        
    print("Dang copy file C cua ML-KEM-768 (Kyber768)...")
    for f in os.listdir(src_dir):
        if f.endswith(".c") or f.endswith(".h"):
            if f == "kem.c" and os.path.exists(os.path.join(dest_dir, f)):
                print("Preserving hardened kem.c (RNG error propagation)")
                continue
            shutil.copy(os.path.join(src_dir, f), dest_dir)
            
    print("Dang copy file thu vien dung chung (common)...")
    for f in os.listdir(common_dir):
        if f.endswith(".c") or f.endswith(".h"):
            if f == "randombytes.c":
                print("Preserving target entropy/DRBG provider")
                continue
            shutil.copy(os.path.join(common_dir, f), dest_dir)
            
    print("Hoan tat! Thu muc 'mlkem_src' da san sang cho Vitis.")

if __name__ == "__main__":
    main()
