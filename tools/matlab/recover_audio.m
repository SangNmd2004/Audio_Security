% script: recover_audio.m
% Đọc file input_hex.txt và output_hex.txt để so sánh chất lượng âm thanh
clear; clc; close all;

file_in  = 'D:\DownloadD\input_hex.txt';
file_out = 'D:\DownloadD\output_hex.txt';

fs = 48000; % Hãy đổi thành 16000 nếu file gốc của bạn là 16kHz

fprintf('=== CHƯƠNG TRÌNH PHÂN TÍCH ÂM THANH ===\n');

%% 1. HÀM ĐỌC FILE HEX
function audio_norm = read_and_normalize_hex(filename)
    fileID = fopen(filename, 'r');
    if fileID == -1
        error('Không thể mở file %s', filename);
    end
    hex_data_cell = textscan(fileID, '%x');
    fclose(fileID);
    
    hex_data = hex_data_cell{1};
    if isempty(hex_data)
        error('File %s rỗng!', filename);
    end
    
    % Ép kiểu sang số nguyên có dấu 32-bit
    raw_int32 = typecast(uint32(hex_data), 'int32');
    
    % Vì dữ liệu trong file đã bị nhân 32 (dịch trái 5 bit) cho ADPCM
    % Ta chia lại cho 32 để trả về đúng chuẩn 16-bit PCM (max 32767)
    pcm_recovered = double(raw_int32) / 32.0; 
    
    % Chuẩn hóa về dải [-1.0, 1.0] để MATLAB có thể phát ra loa
    audio_norm = pcm_recovered / 32768.0;
    
    % Chống vỡ tiếng (Clipping) trong MATLAB nếu có nhiễu vượt ngưỡng
    audio_norm(audio_norm > 1.0) = 1.0;
    audio_norm(audio_norm < -1.0) = -1.0;
end

%% 2. ĐỌC DỮ LIỆU
fprintf('Đang xử lý dữ liệu...\n');
audio_in  = read_and_normalize_hex(file_in);
audio_out = read_and_normalize_hex(file_out);

%% 3. ĐỒNG BỘ ĐỘ DÀI (Vì delay của FIR/ADPCM)
min_len = min(length(audio_in), length(audio_out));
audio_in  = audio_in(1:min_len);
audio_out = audio_out(1:min_len);

%% 4. VẼ ĐỒ THỊ SO SÁNH
figure('Name', 'Phân tích Âm thanh ADPCM + FIR', 'NumberTitle', 'off', 'Position', [100, 100, 1000, 600]);

subplot(2,1,1);
plot(audio_in, 'b');
title('Âm thanh GỐC (Trực tiếp từ input\_hex.txt)');
xlabel('Sample'); ylabel('Amplitude');
ylim([-1 1]); grid on;

subplot(2,1,2);
plot(audio_out, 'r');
title('Âm thanh ĐÃ QUA LỌC FIR (Từ output\_hex.txt)');
xlabel('Sample'); ylabel('Amplitude');
ylim([-1 1]); grid on;

%% 5. LƯU FILE VÀ PHÁT ÂM THANH
wav_out_file = 'D:\DownloadD\recovered_audio.wav';
audiowrite(wav_out_file, audio_out, fs);
fprintf('Đã lưu file WAV thành công: %s\n', wav_out_file);

fprintf('\nBấm [Enter] để nghe âm thanh GỐC...');
pause;
sound(audio_in, fs);
pause(length(audio_in)/fs + 0.5); % Đợi phát xong

fprintf('\nBấm [Enter] để nghe âm thanh ĐÃ LỌC...');
pause;
sound(audio_out, fs);
fprintf('\nHoàn tất!\n');
