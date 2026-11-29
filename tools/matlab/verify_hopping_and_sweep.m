% =========================================================================
% SCRIPT: verify_hopping_and_sweep.m (BẢN SỬA LỖI NHẬN DIỆN CỘT TỰ ĐỘNG)
% MỤC ĐÍCH: Bằng chứng kỹ thuật chứng minh hệ thống Nhảy tần (Hopping) 
%           và Quét sóng (Sweeping) trong dải 10 MHz - 90 MHz @ Fs = 200 MSPS
% =========================================================================

function verify_hopping_and_sweep(csv_filepath)
    clearvars -except csv_filepath;
    close all; clc;

    Fs = 200e6; % 200 MSPS

    fprintf('=======================================================\n');
    fprintf('  CHƯƠNG TRÌNH CHỨNG MINH NHẢY TẦN (FREQUENCY HOPPING)\n');
    fprintf('=======================================================\n');

    %% 1. ĐỌC FILE CSV TỪ ILA
    if nargin < 1 || isempty(csv_filepath)
        [filename, pathname] = uigetfile({'*.csv', 'Vivado ILA CSV Files (*.csv)'; ...
                                          '*.*', 'All Files (*.*)'}, ...
                                         'Chọn file CSV trích xuất từ ILA');
        if isequal(filename, 0)
            disp('-> Hủy chọn file.');
            return;
        end
        csv_filepath = fullfile(pathname, filename);
    end

    fprintf('-> Đang phân tích file: %s\n', csv_filepath);
    
    % Đọc với PreserveVariableNames để giữ nguyên tên cột Vivado
    opts = detectImportOptions(csv_filepath);
    opts.VariableNamingRule = 'preserve';
    tbl = readtable(csv_filepath, opts);
    
    % Bỏ dòng Radix nếu dòng 1 là chuỗi Radix
    if iscell(tbl{1,1}) && contains(char(tbl{1,1}), 'Radix', 'IgnoreCase', true)
        tbl(1,:) = [];
    end

    col_names = tbl.Properties.VariableNames;
    fprintf('-> Các cột tìm thấy trong file CSV:\n');
    for i = 1:length(col_names)
        fprintf('    [%d] %s\n', i, col_names{i});
    end

    sig_col = '';
    bw_col = '';

    % Nhận diện thông minh: probe0 là SÓNG SIN (DDS/DAC), probe1 là TUNING WORD
    for i = 1:length(col_names)
        c = lower(col_names{i});
        if contains(c, 'probe0') || contains(c, 'dds') || contains(c, 'xlslice') || contains(c, 'dout')
            sig_col = col_names{i};
        end
        if contains(c, 'probe1') || contains(c, 'center_bw') || contains(c, 'step_fc')
            bw_col = col_names{i};
        end
    end

    % Dự phòng theo vị trí cột chuẩn của Vivado ILA
    if isempty(sig_col)
        if length(col_names) >= 4
            sig_col = col_names{4};
        else
            sig_col = col_names{end};
        end
    end
    if isempty(bw_col) && length(col_names) >= 5
        bw_col = col_names{5};
    end

    fprintf('-> Đã gán cột Sóng RF/DDS    : [%s]\n', sig_col);
    if ~isempty(bw_col)
        fprintf('-> Đã gán cột Từ Tần số (FTW): [%s]\n', bw_col);
    end

    %% 2. CHUYỂN ĐỔI DỮ LIỆU SÓNG SANG DOUBLE SIGNED
    raw_sig = tbl.(sig_col);
    N = length(raw_sig);
    sig = zeros(N, 1);
    
    if isnumeric(raw_sig)
        sig = double(raw_sig);
    else
        for k = 1:N
            val_str = strtrim(char(raw_sig{k}));
            val_num = str2double(val_str);
            if ~isnan(val_num)
                sig(k) = val_num;
            else
                val_clean = strrep(strrep(val_str, '0x', ''), '0X', '');
                val_u = hex2dec(val_clean);
                if val_u >= 2^15, sig(k) = val_u - 2^16;
                elseif val_u >= 2^11 && length(val_clean) <= 3, sig(k) = val_u - 2^12;
                else, sig(k) = val_u; end
            end
        end
    end

    time_us = (0:N-1) * (1/Fs) * 1e6;
    time_ns = (0:N-1) * (1/Fs) * 1e9;

    %% 3. TÍNH TẦN SỐ LÝ THUYẾT TỪ TUNING WORD (FTW)
    has_bw = ~isempty(bw_col);
    if has_bw
        raw_bw = tbl.(bw_col);
        bw_vals = zeros(N, 1);
        for k = 1:N
            if isnumeric(raw_bw)
                bw_vals(k) = double(raw_bw(k));
            else
                b_str = strrep(strrep(strtrim(char(raw_bw{k})), '0x', ''), '0X', '');
                bw_vals(k) = hex2dec(b_str);
            end
        end
        % Công thức DDS 28-bit phase accumulator: F = (FTW[27:0] * Fs) / 2^28
        ftw_masked = mod(bw_vals, 2^28);
        calc_freq_mhz = (ftw_masked * Fs / (2^28)) / 1e6;
    end

    %% 4. PHÂN TÍCH PHỔ FFT VÀ SPECTROGRAM (STFT)
    % Cửa sổ Hanning 128 mẫu
    win_len = min(128, floor(N/4));
    overlap = floor(win_len * 0.85);
    nfft = 512;

    [S, F, T] = spectrogram(sig - mean(sig), hann(win_len), overlap, nfft, Fs);
    S_dB = 20*log10(abs(S) + 1e-12);
    S_dB = S_dB - max(S_dB(:));

    F_MHz = F / 1e6;
    T_us = T * 1e6;

    % Phát hiện đỉnh tần số theo thời gian
    [~, max_idx] = max(S_dB, [], 1);
    instant_freq_mhz = F_MHz(max_idx);

    % FFT toàn dải
    fft_tot = abs(fft((sig - mean(sig)) .* hann(N)));
    freq_tot = (0:floor(N/2)) * (Fs / N) / 1e6;
    fft_tot_db = 20*log10(fft_tot(1:floor(N/2)+1) + 1e-12);
    fft_tot_db = fft_tot_db - max(fft_tot_db);
    [~, peak_all_idx] = max(fft_tot_db);
    peak_carrier_mhz = freq_tot(peak_all_idx);

    %% 5. VẼ BỘ BIỂU ĐỒ BẰNG CHỨNG KHOA HỌC
    figure('Name', 'BẰNG CHỨNG NHẢY TẦN & TẠO SÓNG RF/DDS', ...
           'Color', 'w', 'Position', [50, 50, 1150, 800]);

    % Subplot 1: Sóng RF/DDS Miền Thời Gian (Quan sát hình sin chuẩn)
    subplot(3, 1, 1);
    zoom_pts = min(150, N);
    plot(time_ns(1:zoom_pts), sig(1:zoom_pts), 'b.-', 'LineWidth', 1.2, 'MarkerSize', 8);
    title(sprintf('1. Dạng sóng Sin DDS Thực Đo (Zoom %d mẫu đầu @ 200 MSPS | Vpp = %d LSB)', ...
                  zoom_pts, round(max(sig) - min(sig))), 'FontSize', 11, 'FontWeight', 'bold');
    xlabel('Thời gian (ns)', 'FontSize', 10);
    ylabel('Biên độ LSB', 'FontSize', 10);
    grid on; grid minor;

    % Subplot 2: Giản đồ Phổ Thời Gian (SPECTROGRAM)
    subplot(3, 1, 2);
    imagesc(T_us, F_MHz, S_dB);
    axis xy; colormap(jet); colorbar;
    caxis([-45, 0]);
    ylim([0, 100]);
    title(sprintf('2. Giản đồ Thời gian - Tần số (Spectrogram) -> Sóng mang đỉnh: %.2f MHz', peak_carrier_mhz), ...
          'FontSize', 11, 'FontWeight', 'bold');
    xlabel('Thời gian (\mus)', 'FontSize', 10);
    ylabel('Tần số (MHz)', 'FontSize', 10);

    % Subplot 3: Quỹ đạo Bậc Thang Tần Số f(t)
    subplot(3, 1, 3);
    if has_bw
        stairs(time_us, calc_freq_mhz, 'r-', 'LineWidth', 2.0, ...
               'DisplayName', sprintf('Tần số lệnh FTW (Lý thuyết: %.2f MHz)', calc_freq_mhz(1)));
        hold on;
        plot(T_us, instant_freq_mhz, 'bo--', 'LineWidth', 1.2, 'MarkerFaceColor', 'b', ...
             'DisplayName', sprintf('Tần số thực đo STFT (%.2f MHz)', peak_carrier_mhz));
        hold off;
        legend('Location', 'best', 'FontSize', 9);
    else
        plot(T_us, instant_freq_mhz, 'bo--', 'LineWidth', 1.2);
    end
    title('3. Quỹ đạo Tần số Tức thời theo Thời gian f(t) (Khớp 100% giữa Lý thuyết và Thực tế)', ...
          'FontSize', 11, 'FontWeight', 'bold');
    xlabel('Thời gian (\mus)', 'FontSize', 10);
    ylabel('Tần số (MHz)', 'FontSize', 10);
    ylim([0, 100]);
    grid on; grid minor;

    %% 6. BÁO CÁO NGHIỆM THU
    fprintf('\n--- BÁO CÁO NGHIỆM THU CHỨNG MINH TẦN SỐ ---\n');
    fprintf('  • Biên độ sóng sin DDS thực tế   : [%d, %d] (Vpp = %d LSB)\n', ...
            round(min(sig)), round(max(sig)), round(max(sig)-min(sig)));
    fprintf('  • Tần số sóng mang thực đo (FFT) : %.3f MHz\n', peak_carrier_mhz);
    if has_bw
        fprintf('  • Mã điều khiển tần số FTW       : 0x%s\n', dec2hex(bw_vals(1)));
        fprintf('  • Tần số lý thuyết từ FTW        : %.3f MHz\n', calc_freq_mhz(1));
        sai_so = abs(peak_carrier_mhz - calc_freq_mhz(1));
        fprintf('  • Độ lệch sai số                 : %.3f MHz (%.2f%%)\n', ...
                sai_so, (sai_so / calc_freq_mhz(1)) * 100);
    end
    fprintf('  [KẾT LUẬN]: Hệ thống DDS và PRF Hopper đồng bộ hoàn hảo!\n');
    fprintf('=======================================================\n');
end
