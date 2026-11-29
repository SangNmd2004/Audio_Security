% Script phân tích phổ và tín hiệu từ ILA (Vivado) bằng MATLAB
% Hỗ trợ hiển thị trên công cụ Spectrum Analyzer chuyên nghiệp
clear; clc; close all;

%% ================= CẤU HÌNH THÔNG SỐ =================
fs_rf = 200e6;       % Tốc độ lấy mẫu miền RF (200 MHz)
fs_baseband = 20e6;  % Tốc độ lấy mẫu miền Baseband (20 MHz)

%% ================= 1. ĐỌC DỮ LIỆU ILA_1 (Miền RF 200MHz) =================
disp('Đang đọc dữ liệu iladata1.csv...');
% Bỏ qua 2 dòng header đầu tiên
opts1 = detectImportOptions('iladata1.csv', 'NumHeaderLines', 2);
data1 = readtable('iladata1.csv', opts1);

% Cột 4 là CIC, Cột 5 là DDS (Dựa vào header: SIGNED)
cic_rf_data = data1{:, 4};
dds_rf_data = data1{:, 5};

% Ghép tín hiệu (Mixer ảo trong MATLAB để xem phổ cuối cùng nếu cần)
% Trong thực tế mạch của bạn đã nhân CIC với DDS. Ở đây ta có thể tính:
mixer_rf_data = double(cic_rf_data) .* double(dds_rf_data);

%% ================= 2. ĐỌC DỮ LIỆU ILA_2 (Miền Baseband 20MHz) =================
disp('Đang đọc dữ liệu iladata2.csv...');
opts2 = detectImportOptions('iladata2.csv', 'NumHeaderLines', 2);
% Vì cột TDATA của ILA2 xuất ra dạng HEX (string), ta đọc thô dạng table
data2 = readtable('iladata2.csv', opts2);

% Cột 4 là TDATA của FIR (dạng Hex String)
fir_hex_str = data2{:, 4};
% Chuyển từ chuỗi HEX sang Signed 32-bit Integer
fir_baseband_data = zeros(length(fir_hex_str), 1);
for i = 1:length(fir_hex_str)
    hex_val = fir_hex_str{i};
    % Nếu có chứa nháy kép hoặc dấu _, xóa đi
    hex_val = strrep(hex_val, '"', '');
    hex_val = strrep(hex_val, '_', '');
    
    % Ép kiểu Hex -> uint32 -> int32 (số có dấu)
    u32_val = uint32(hex2dec(hex_val));
    fir_baseband_data(i) = typecast(u32_val, 'int32');
end

%% ================= 3. VẼ ĐỒ THỊ MIỀN THỜI GIAN (OSCILLOSCOPE) =================
figure('Name', 'Phân tích Miền thời gian (Oscilloscope)', 'NumberTitle', 'off', 'Position', [100, 100, 1000, 600]);

subplot(3,1,1);
t_bb = (0:length(fir_baseband_data)-1) / fs_baseband;
plot(t_bb * 1e6, fir_baseband_data, 'b', 'LineWidth', 1.5);
title('Sóng Baseband (Đầu ra FIR - 20MHz)');
xlabel('Thời gian (\mus)'); ylabel('Biên độ');
grid on;

subplot(3,1,2);
t_rf = (0:length(cic_rf_data)-1) / fs_rf;
plot(t_rf * 1e6, cic_rf_data, 'g', 'LineWidth', 1.5);
title('Sóng CIC Interpolator (Đã nâng lên 200MHz)');
xlabel('Thời gian (\mus)'); ylabel('Biên độ');
grid on;

subplot(3,1,3);
plot(t_rf * 1e6, dds_rf_data, 'r', 'LineWidth', 1.5);
title('Sóng mang DDS (200MHz) - Dải quét Radar 10-90MHz');
xlabel('Thời gian (\mus)'); ylabel('Biên độ');
grid on;

%% ================= 4. GỌI MÁY PHÂN TÍCH PHỔ (DSP SPECTRUM ANALYZER) =================
% Đây là công cụ mô phỏng y hệt máy phân tích phổ thực tế của Simulink/DSP Toolbox
disp('Đang mở máy phân tích phổ...');

% Phân tích phổ tín hiệu Baseband (FIR)
spectrum_bb = dsp.SpectrumAnalyzer('SampleRate', fs_baseband, ...
    'Title', 'Phổ tín hiệu Baseband (FIR)', ...
    'ShowLegend', true, ...
    'YLimits', [-120, 20]);

% Phân tích phổ tín hiệu RF (DDS)
spectrum_dds = dsp.SpectrumAnalyzer('SampleRate', fs_rf, ...
    'Title', 'Phổ sóng mang DDS (Radar Mode)', ...
    'ShowLegend', true, ...
    'YLimits', [-120, 20]);

% Phân tích phổ hỗn hợp (Mixer Output = CIC * DDS)
spectrum_mixer = dsp.SpectrumAnalyzer('SampleRate', fs_rf, ...
    'Title', 'Phổ Tín hiệu Truyền (Mixer Output = CIC * DDS)', ...
    'ShowLegend', true, ...
    'YLimits', [-120, 40]);

% Nạp dữ liệu vào máy phân tích phổ
spectrum_bb(double(fir_baseband_data));
spectrum_dds(double(dds_rf_data));
spectrum_mixer(mixer_rf_data);

disp('Hoàn thành! Bạn có thể xem kết quả trên các cửa sổ đồ thị.');
