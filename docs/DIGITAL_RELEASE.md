# Bàn giao và tái lập hệ thống miền số

Đợt kiểm chứng cuối ngày 29/11/2026. Phạm vi một ZC702, SD/file loopback; không RF, audio live hoặc peer authentication. Xem [kết quả](../reports/final_validation_20261129/README.md), [đặc tả](features/final-validation.md) và [phụ thuộc](DEPENDENCIES.md).

## Các thành phần bàn giao

- Git commit/tag cuối chứa firmware/RTL,test,fixture,script và các receipt văn bản. Hash nguồn của snapshot được ghi cùng test receipt;base commit trước test không đại diện cho toàn bộ working tree mới.
- Gói binary local trong `archive/releases/zc702_digital_validation_20261129/`,không upload Git:bit/XSA/ELF/PSinit đúngbundle, routedDCP,input và16WAV đã kiểmPC,Git source ZIP và manifest hash.
- File `reports/final_validation_20261129/release_manifest.json` chỉ định SHA/size của từngartifact,bundle và phạm vi dữ liệu. Những artifact chưa có trên Git cần nhận thêm theo manifest.
- Các chiến dịch cũE1–E8 giữ dữ liệu tại thư mục gốc của chúng;gói lõi không mặc định chứa mọiWAV của chiến dịch30cặp hoặc mọibuildtool/BSP.

## Chạy lại host và RTL KAT

```powershell
Set-Location D:/XilinxProjects/project_3
python scripts/run_tests.py
python tests/test_ccm_v3_kat.py
python scripts/final_ccm_kat.py build/security/reproduce_final/ccm
```

Dùng thư mục output mới, không ghi đè checkpoint đã seal. KAT yêu cầu cryptography/PyCryptodome theo phiên bản fixture và Xsim 2020.2. Đợt cuối có 19 nhóm chức năng PASS; kiểm LOC FAIL được ghi riêng. Runner exit 1 vì LOC không đồng nghĩa các nhóm chức năng thất bại.

Vector dự án nonce12/AAD12/payload16/tag16 đã đóng băng. Mẫu NIST chỉ kiểm softwareoracle ở cấu hình riêng;không gọi thành chứng nhận NIST hoặc boardKAT. RTL TXbench injectseq/slot để kiểm serialization,không thay testrekey.

## Kiểm lại đúng checkpoint/bit

```powershell
python scripts/final_timing_audit.py build/security/reproduce_final/timing artifacts/run artifacts/run/design_1_wrapper.bit
python scripts/final_evidence_scope.py build/security/reproduce_final
```

Ví dụ trên giả định `artifacts/` ở cwd; nếu gói ở nơi khác, dùng đường dẫn đầy đủ. `artifacts/run` chứa bit và routed checkpoint. Script không synth/impl: nó re-export bit sang output mới, so payload rồi xuất báo cáo. Giữ DRC/CDC warning và các ngoại lệ RO/DAC IO trong kết luận, không thêm false-path để làm đẹp số.

## Build lại khi cần

1. Đọc `AGENTS.md`,XSA/BSP metadata và manifest của đúng cấu hình. FirmwareV3 không đi với bitV2.
2. User tự build Vivado2020.2,jobs1/maxThreads1;không gọi một build lại là cùng bit khi chưa so hash/payload.
3. ExportXSA cóbit,generate BSP standalone phù hợp:HasSg1,HasStsCntrlStrm0,SGLength26;kiểm memorymap vàIRQ.
4. Build plan hiện hành: `python scripts/build_rekey_v3.py --plan --nominal-lab --sg --stream --bsp <BSP>`;bỏ `--plan` chỉ khi tool/BSP/linker đã đủ.
5. Script build còn cần Xilinx.spec/lscript.ld và toolchain theoAPP/VITIS được khai báo trong script. Gói cung cấp bản sao linker nếu tìm thấy,không nhận đã clean-room rebuildBSP/firmware từclone.
6. Không sửa bản ELF/bit đã nghiệm thu để thử build. Tạo bundle/output mới và kiểm hồi quy riêng.

## Nạp và demo

Kit bật nguồn, hai USB và SD ở kit, không có transfer đang chạy; COM3 không có owner khác. Kiểm artifact theo manifest, khởi động hw_server và nhận diện đúng một APU/core0. Khi lỗi DAP/AP transaction, dừng và giữ receipt, không nạp vào target không rõ.

Sau khi giải nén gói binary, tạo manifest đường dẫn local bằng helper có kiểm hash. Ví dụ:

```powershell
$releaseRoot = 'D:/XilinxProjects/project_3/archive/releases/zc702_digital_validation_20261129'
python scripts/relocate_release_bundle.py "$releaseRoot/deployment_manifest.template.json" --out "$releaseRoot/deployment_manifest.local.json"
python scripts/run_streaming_hardened.py --bundle "$releaseRoot/deployment_manifest.local.json" --input "$releaseRoot/audio/input.wav" --rekeys 0
```

Đổi `--rekeys 0` thành `--rekeys 3` cho lượt rekey. Mỗi lần runner nạp và tạo phiên KEM mới, không tái dùng key/nonce. Demo theo thứ tự baseline/rekey/restoration; không gọi thành cohort thống kê hiệu năng mới.

Chỉ PASS khi đủ sample/frame/sequence, MAC=0, CRC/model đúng, rekey đạt tiêu chí đã khóa, board quiesced và COM3 nhả. WAV mới chỉ được tính PC-verified sau đối soát từng mẫu trên PC. Giữ mọi lượt fail; khi quiescence chưa rõ, không reset để retry.

## Điều còn giới hạn

Entropy chưa ASSESSED toàn dải; RO và I/O ngoài STA thông thường; DAC/LO/RF chưa đo; KEM cục bộ, không PFS; chưa có bound abort realtime hoặc độ bền filesystem khi mất nguồn. Không đổi các giới hạn này thành PASS vì demo loopback chạy được.
