# Kiểm tra thẻ SD trên PC — 18/11/2026

## Đã xác nhận
- Windows nhận E:,FAT32,phân vùng khoảng7.94GB,trên USB Mass Storage khoảng31.9GB,MBR.
- Volume HealthStatus=Warning,Win32_LogicalDisk.VolumeDirty=True.
- Danh sách có mục input.wav/OUTPUT.WAV trùng tên và một tên USBC bất thường không stat/read được.
  Chưa có kết quả CHKDSK để chốt lỗi cấu trúc hoặc nguyên nhân vật lý.
- E:/input.wav đọc được,trùng SHA256 với Measure/input.wav:
  88638e63464f47b57ab3af6f54f105302e122eac484892872ea6f32fb81f1c99.
- WAV PCM16 mono48kHz,1,248,533 mẫu;không cần thay file đầu vào.

## Sao lưu và kiểm chứng
- build/security/sd_card_inspection_20261118_172604/inspection.json ghi40 directory entries.
- Sao lưu/hash verify37 mục đọc được vào card_files/;bỏ qua2 directory,một entry lỗi.
- API đường dẫn Windows không phân biệt được các directory entry trùng tên;
  bản sao các tên này có thể cùng trỏ tới file đầu tiên,không phải disk image đầy đủ.
- volume_state.json lưu dirty flag;không format,xóa hoặc sửa thẻ trong phiên này.
- historical_stream_wav_pc.json:AR0023/AR0024 cũ mỗi file1,248,533 mẫu48kHz,
  sai khác0 so model_pcm,CRC8c2eec53. Đây là bằng chứng streaming20/10,chưa là test firmware18/11.

## Việc cần làm
Lệnh CHKDSK đọc kiểm bị Windows từ chối Access is denied;phiên hiện tại không chạy được công cụ.
User mở Command Prompt bằng Run as administrator,rồi chạy:

```bat
chkdsk E: /f
```

Giữ thẻ trên PC đến khi hoàn tất.Gửi kết quả cuối để kiểm tra trước khi tháo an toàn/cắm lại kit.
Đã có backup các file đọc được;entry không đọc được chưa được khôi phục.
Không suy VolumeDirty là nguyên nhân chắc chắn của FR_NOT_READY trên kit;
sau sửa filesystem vẫn phải kiểm lại mount trên board trước baseline/rekey.
