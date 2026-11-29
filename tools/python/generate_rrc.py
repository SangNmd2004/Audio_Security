import numpy as np

def rrcosfilter(N, alpha, Ts, Fs):
    T_delta = 1/Fs
    time_idx = np.arange(-N//2, N//2 + 1) * T_delta
    sample_num = np.arange(N+1)
    h_rrc = np.zeros(N+1, dtype=float)
    
    for x in sample_num:
        t = time_idx[x]
        if t == 0.0:
            h_rrc[x] = 1.0 - alpha + (4*alpha/np.pi)
        elif alpha != 0 and abs(t) == Ts / (4*alpha):
            h_rrc[x] = (alpha/np.sqrt(2))*(((1+2/np.pi)*np.sin(np.pi/(4*alpha))) + ((1-2/np.pi)*np.cos(np.pi/(4*alpha))))
        else:
            h_rrc[x] = (np.sin(np.pi*t*(1-alpha)/Ts) + 4*alpha*(t/Ts)*np.cos(np.pi*t*(1+alpha)/Ts)) / (np.pi*t/Ts * (1 - (4*alpha*t/Ts)**2))
    
    return h_rrc

def main():
    # Thông số bộ lọc RRC
    N = 32          # Số lượng Taps (Bậc bộ lọc) - 33 taps
    alpha = 0.5     # Hệ số cuộn (Roll-off factor)
    sps = 4         # Số mẫu trên mỗi symbol (Oversampling)
    
    # Tính toán hệ số (Dùng Fs = sps, Ts = 1 để chuẩn hóa)
    taps = rrcosfilter(N, alpha, 1, sps)
    
    # Chuẩn hóa về số nguyên 16-bit (cho Vivado FIR Compiler)
    taps = taps / np.max(np.abs(taps))
    taps_int = np.round(taps * 32767).astype(int)
    
    # Ghi ra file .coe
    with open('rrc_filter.coe', 'w') as f:
        f.write('radix=10;\n')
        f.write('coefdata=\n')
        f.write(',\n'.join(map(str, taps_int)))
        f.write(';\n')
        
    print("Đã tạo thành công file rrc_filter.coe!")

if __name__ == "__main__":
    main()
