% =========================================================================
% SCRIPT: verify_ila_dac.m
% MỤC ĐÍCH: Kiểm chứng và phân tích tín hiệu RF/IF ngõ ra DAC3171 14-bit
%           được trích xuất từ Vivado ILA (hw_ila_3: xlslice_0_Dout)
% TÁC GIẢ : Antigravity Pair-Programming
% TẦN SỐ MẪU: Fs = 200 MSPS (Clock 200 MHz của miền DAC/Mixer)
% =========================================================================

function [metrics] = verify_ila_dac(csv_filepath)
    clearvars -except csv_filepath; 
    close all; 
    clc;

    Fs = 200e6; % 200 MSPS (200 MHz Clock)
    DAC_BITS = 14;
    DAC_MAX = 2^(DAC_BITS-1) - 1;  % +8191
    DAC_MIN = -2^(DAC_BITS-1);     % -8192

    fprintf('=======================================================\n');
    fprintf('  CHƯƠNG TRÌNH PHÂN TÍCH TÍN HIỆU DAC3171 TỪ VIVADO ILA\n');
    fprintf('=======================================================\n');

    %% 1. CHỌN FILE CSV NẾU CHƯA TRUYỀN VÀO
    if nargin < 1 || isempty(csv_filepath)
        [filename, pathname] = uigetfile({'*.csv', 'Vivado ILA CSV Files (*.csv)'; ...
                                          '*.*', 'All Files (*.*)'}, ...
                                         'Chọn file CSV trích xuất từ hw_ila_3');
        if isequal(filename, 0)
            disp('-> Người dùng đã hủy chọn file. Dừng chương trình.');
            return;
        end
        csv_filepath = fullfile(pathname, filename);
    end

    fprintf('-> Đang đọc file: %s\n', csv_filepath);

    %% 2. ĐỌC DỮ LIỆU TỪ FILE CSV
    opts = detectImportOptions(csv_filepath);
    tbl = readtable(csv_filepath, opts);
    
    col_names = tbl.Properties.VariableNames;
    target_col = '';
    
    % Tìm cột chứa tín hiệu xlslice_0_Dout
    for i = 1:length(col_names)
        name_lower = lower(col_names{i});
        if contains(name_lower, 'xlslice') || contains(name_lower, 'dout') || ...
           contains(name_lower, 'dac') || contains(name_lower, 'probe')
            target_col = col_names{i};
            break;
        end
    end
    
    % Nếu không tìm thấy theo tên, lấy cột cuối cùng (thường là dữ liệu probe)
    if isempty(target_col)
        target_col = col_names{end};
    end
    
    fprintf('-> Đã phát hiện cột tín hiệu: [%s]\n', target_col);
    raw_col_data = tbl.(target_col);
    
    % Chuyển đổi dữ liệu sang dạng số thực (hỗ trợ cả Signed Decimal và Hex string)
    if isnumeric(raw_col_data)
        dac_data = double(raw_col_data);
    else
        % Nếu dữ liệu xuất ở dạng Hex string (ví dụ "0x1A2" hoặc "3FFF")
        dac_data = zeros(length(raw_col_data), 1);
        for k = 1:length(raw_col_data)
            str_val = strtrim(char(raw_col_data{k}));
            str_val = strrep(str_val, '0x', '');
            str_val = strrep(str_val, '0X', '');
            val_u16 = hex2dec(str_val);
            % Chuyển sang bù 2 (Signed 14-bit)
            if val_u16 >= 2^(DAC_BITS-1)
                dac_data(k) = val_u16 - 2^DAC_BITS;
            else
                dac_data(k) = val_u16;
            end
        end
    end

    N = length(dac_data);
    time_us = (0:N-1) * (1/Fs) * 1e6; % Trục thời gian tính bằng microsecond (us)
    time_ns = (0:N-1) * (1/Fs) * 1e9; % Trục thời gian tính bằng nanosecond (ns)

    %% 3. TÍNH TOÁN CÁC CHỈ SỐ KỸ THUẬT (METRICS)
    val_max = max(dac_data);
    val_min = min(dac_data);
    val_pk2pk = val_max - val_min;
    val_rms = rms(dac_data);
    val_mean = mean(dac_data);
    crest_factor = max(abs([val_max, val_min])) / val_rms;

    % Kiểm tra bão hòa / méo biên độ (Clipping Check)
    num_clipped_pos = sum(dac_data >= (DAC_MAX - 5));
    num_clipped_neg = sum(dac_data <= (DAC_MIN + 5));

    fprintf('\n--- KẾT QUẢ PHÂN TÍCH MIỀN THỜI GIAN ---\n');
    fprintf('  • Tổng số mẫu (Samples) : %d mẫu (%.3f us)\n', N, time_us(end));
    fprintf('  • Biên độ Max / Min     : %d / %d (Dải chuẩn: [%d, %d])\n', ...
            round(val_max), round(val_min), DAC_MIN, DAC_MAX);
    fprintf('  • Biên độ đỉnh-đỉnh (Vpp): %d LSB (%.2f%% dải DAC 14-bit)\n', ...
            round(val_pk2pk), (val_pk2pk / (2^DAC_BITS)) * 100);
    fprintf('  • Giá trị hiệu dụng (RMS): %.2f LSB\n', val_rms);
    fprintf('  • Điện áp lệch DC (Mean): %.2f LSB\n', val_mean);
    fprintf('  • Hệ số đỉnh (Crest Factor): %.2f dB\n', 20*log10(crest_factor));

    if num_clipped_pos > 0 || num_clipped_neg > 0
        warning('PHÁT HIỆN MÉO BIÊN ĐỘ (CLIPPING): Có %d mẫu chạm ngưỡng đỉnh DAC!', ...
                num_clipped_pos + num_clipped_neg);
    else
        fprintf('  [PASS] Tín hiệu an toàn, không bị tràn số / không bị cắt đỉnh (No Clipping).\n');
    end

    %% 4. PHÂN TÍCH PHỔ TẦN SỐ (FFT & PSD)
    % Cửa sổ Hanning giảm rò rỉ phổ
    win = hann(N);
    win_scale = sum(win);
    fft_raw = fft(dac_data .* win);
    fft_mag = abs(fft_raw(1:floor(N/2)+1)) / win_scale;
    fft_mag(2:end-1) = 2 * fft_mag(2:end-1); % Bù phổ 1 phía

    freq_mhz = (0:floor(N/2)) * (Fs / N) / 1e6;
    fft_db = 20 * log10(fft_mag + 1e-12);
    fft_db_norm = fft_db - max(fft_db); % Chuẩn hóa đỉnh về 0 dB

    % Tìm tần số sóng mang đỉnh (Carrier Frequency)
    [peak_val, peak_idx] = max(fft_db_norm);
    f_carrier_mhz = freq_mhz(peak_idx);

    fprintf('\n--- KẾT QUẢ PHÂN TÍCH MIỀN TẦN SỐ (RF/IF) ---\n');
    fprintf('  • Tần số sóng mang phát hiện (Peak IF): %.3f MHz\n', f_carrier_mhz);
    fprintf('  • Băng thông Nyquist tối đa          : %.1f MHz\n', (Fs/2)/1e6);

    %% 5. VẼ ĐỒ THỊ TRỰC QUAN HÓA CHUYÊN NGHIỆP
    h_fig = figure('Name', 'Phân tích Tín hiệu DAC3171 từ Vivado ILA', ...
                   'NumberTitle', 'off', 'Color', 'w', ...
                   'Position', [80, 80, 1100, 750]);

    % Subplot 1: Dạng sóng toàn dải thời gian
    subplot(3, 1, 1);
    plot(time_ns, dac_data, 'Color', [0.0, 0.6, 0.2], 'LineWidth', 1.0);
    hold on;
    yline(DAC_MAX, 'r--', 'Ngưỡng Max (+8191)', 'LineWidth', 1.2);
    yline(DAC_MIN, 'r--', 'Ngưỡng Min (-8192)', 'LineWidth', 1.2);
    yline(0, 'k:', 'LineWidth', 0.8);
    hold off;
    title(sprintf('Dạng sóng Miền thời gian DAC 14-bit (Fs = 200 MSPS) | Vpp = %d LSB', round(val_pk2pk)), ...
          'FontSize', 11, 'FontWeight', 'bold');
    xlabel('Thời gian (ns)', 'FontSize', 10);
    ylabel('Biên độ (LSB)', 'FontSize', 10);
    ylim([DAC_MIN*1.1, DAC_MAX*1.1]);
    grid on; grid minor;

    % Subplot 2: Phóng to 50 mẫu đầu tiên để quan sát sóng sin chi tiết
    subplot(3, 1, 2);
    zoom_pts = min(100, N);
    stem(time_ns(1:zoom_pts), dac_data(1:zoom_pts), 'Color', [0.1, 0.4, 0.8], ...
         'MarkerFaceColor', [0.1, 0.4, 0.8], 'MarkerSize', 4, 'LineWidth', 1.0);
    hold on;
    plot(time_ns(1:zoom_pts), dac_data(1:zoom_pts), 'b-', 'LineWidth', 1.0);
    yline(0, 'k:', 'LineWidth', 0.8);
    hold off;
    title(sprintf('Quan sát Chi tiết Lấy mẫu (Zoom %d mẫu đầu tiên | Chu kỳ sóng sin)', zoom_pts), ...
          'FontSize', 11, 'FontWeight', 'bold');
    xlabel('Thời gian (ns)', 'FontSize', 10);
    ylabel('Biên độ (LSB)', 'FontSize', 10);
    grid on; grid minor;

    % Subplot 3: Phổ tần số FFT chuẩn hóa
    subplot(3, 1, 3);
    plot(freq_mhz, fft_db_norm, 'Color', [0.8, 0.2, 0.1], 'LineWidth', 1.2);
    hold on;
    plot(f_carrier_mhz, 0, 'kp', 'MarkerFaceColor', 'y', 'MarkerSize', 10);
    text(f_carrier_mhz + 1.5, -5, sprintf('Sóng mang: %.2f MHz', f_carrier_mhz), ...
         'FontSize', 10, 'FontWeight', 'bold', 'Color', [0.6, 0.0, 0.0]);
    yline(-3, 'm--', '-3 dB BW', 'LineWidth', 1.0);
    hold off;
    title('Mật độ Phổ Công suất (FFT Normalized Spectrum)', ...
          'FontSize', 11, 'FontWeight', 'bold');
    xlabel('Tần số (MHz)', 'FontSize', 10);
    ylabel('Công suất (dBc)', 'FontSize', 10);
    xlim([0, Fs/2/1e6]);
    ylim([-80, 5]);
    grid on; grid minor;

    %% 6. TRẢ VỀ CẤU TRÚC KẾT QUẢ ĐO ĐẠC
    metrics.val_max = val_max;
    metrics.val_min = val_min;
    metrics.val_pk2pk = val_pk2pk;
    metrics.val_rms = val_rms;
    metrics.f_carrier_mhz = f_carrier_mhz;
    metrics.is_clipped = (num_clipped_pos > 0 || num_clipped_neg > 0);

    fprintf('\n-> Đã hoàn tất phân tích và vẽ biểu đồ!\n');
    fprintf('=======================================================\n');
end
