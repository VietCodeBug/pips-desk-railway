# Quy trình xuất ZIP Windows x64 (Lặp lại được)

## 1. Phiên bản Godot chuẩn & Export Template

- **Phiên bản Godot chuẩn:** `Godot 4.7.2-stable` (bản **Standard / GDScript**, không dùng `.NET / Mono`).
  - Lý do: `4.7.2-stable` là bản ổn định 4.x mới nhất (phát hành 18/08/2026; `4.8` mới ở `RC1`). Bản Standard không kéo theo `GodotSharp` / runtime .NET nên gói ZIP gọn nhẹ hơn cho game GDScript thuần.
  - Chuỗi nhận diện kỳ vọng từ CLI: `4.7.2.stable.official.ed1daf0bf`.
- **Export Template chuẩn:** `4.7.2.stable` (gói `Godot_v4.7.2-stable_export_templates.tpz`), cần `windows_release_x86_64.exe` (và `windows_debug_x86_64.exe` nếu xuất debug).
  - Đường dẫn mặc định của Godot trên Windows: `%APPDATA%\Godot\export_templates\4.7.2.stable\`.
  - Script `tools/build_win64_zip.ps1` tự động ưu tiên template tại `%APPDATA%\Godot\export_templates\4.7.2.stable\`, hoặc nhận `-TemplateDir <thư_mục>` / biến môi trường `GODOT_TEMPLATE_DIR` và cô lập vào `build/.godot-appdata` (không ghi đè cấu hình người dùng), hoặc tự tải bản chính thức từ GitHub khi truyền `-DownloadTemplates`.

## 2. Preset xuất (`export_presets.cfg`)

Preset chuẩn trong repo là `"Windows Desktop"`:
- Kiến trúc: `binary_format/architecture="x86_64"`
- `binary_format/embed_pck=false` (tách riêng `.exe` + `.pck` theo khuyến nghị của tài liệu Godot cho Windows để tránh cảnh báo giả từ antivirus và giữ tương thích với ký số / đóng gói MSIXVC).
- `debug/export_console_wrapper=0` (không bật cửa sổ console phụ khi phát hành desktop toy).
- `application/modify_resources=false` (mặc định khi chưa cấu hình `rcedit` và icon `.ico` riêng; sẽ bật lại khi có icon/resource chính thức trên commit tích hợp).

## 3. Lệnh xuất lặp lại được

Chạy từ thư mục gốc repo (trên commit sạch đối với bản `release`):

```powershell
# Xuất bản mẫu nội bộ (internal)
.\tools\build_win64_zip.ps1 -Channel internal -Version 0.1.0

# Xuất bản ứng viên gửi SENTINEL QA (candidate)
.\tools\build_win64_zip.ps1 -Channel candidate -Version 0.1.0

# Xuất bản bàn giao chính thức sau khi SENTINEL nghiệm thu (yêu cầu working tree sạch)
.\tools\build_win64_zip.ps1 -Channel release -Version 0.1.0
```

Tuỳ chọn bổ sung:
- `-GodotBin "D:\...\Godot_v4.7.2-stable_win64_console.exe"` (hoặc đặt biến `GODOT_BIN`).
- `-TemplateDir "<path>"` hoặc `-DownloadTemplates`.
- `-Mode debug` nếu cần bản debug cho QA.
- `-SmokeTest:$false` để bỏ qua bước chạy thử headless `--quit-after 3`.

## 4. Đầu ra, tên build, manifest và checksum

Mỗi lần chạy tạo ra trong `build/releases/` (đã nằm trong `.gitignore`):
- File ZIP: `pips-desk-railway-<version>-<channel>-<short_sha>-win64.zip`
- File checksum: `pips-desk-railway-<version>-<channel>-<short_sha>-win64.zip.sha256`

Bên trong ZIP có đúng một thư mục gốc `pips-desk-railway/` gồm:
- `pips-desk-railway.exe`
- `pips-desk-railway.pck`
- `BUILD_MANIFEST.json` (ghi `version`, `channel`, `git_commit`, `git_short_commit`, `git_branch`, `git_dirty`, `godot_version`, `built_at_utc`, kích thước và SHA-256 từng file).
- `README-RUN.txt` (hướng dẫn chạy, cách thoát và lưu ý Windows SmartScreen khi chưa ký số).

Kiểm tra checksum trên Windows PowerShell:
```powershell
Get-FileHash .\pips-desk-railway-<...>-win64.zip -Algorithm SHA256
Get-Content .\pips-desk-railway-<...>-win64.zip.sha256
```

## 5. Phân biệt bản nội bộ và bản bàn giao

- **ZIP mẫu nội bộ (`internal`):** Dùng kiểm tra pipeline build trên commit nền (`5b2cbf1`) hoặc nhánh thử nghiệm; không dùng thay cho bản bàn giao Mốc 1/Mốc 2.
- **ZIP ứng viên (`candidate`):** Xuất từ commit tích hợp gửi SENTINEL kiểm thử pass/fail.
- **ZIP bàn giao (`release`):** Chỉ xuất sau khi SENTINEL nghiệm thu đạt trên đúng commit tích hợp (working tree sạch, `git_dirty=false`).

## 6. Cần xác nhận lại trên commit tích hợp (ORION / CIPHER / PIXEL / MUSE)

1. `application/icon` (`.ico`) và `application/modify_resources=true` + `rcedit` nếu gắn icon/version metadata vào file `.exe`.
2. Cấu hình cửa sổ trong suốt / passthrough / không giành focus / tray menu trong `project.godot` và kiểm tra hoạt động thực tế trên desktop Windows 11 (không chỉ `--headless`).
3. Kiểm tra lại size và danh sách asset được pack trong `.pck` (icon tray, sprite PNG trong suốt của PIXEL, file text/save) khi đã tích hợp nội dung Mốc 1 & Mốc 2.
4. Cập nhật `README-RUN.txt` nếu luồng thoát hoặc thao tác người dùng thay đổi (vd: chuột phải tray icon -> Quit).
5. Cập nhật `Version` tương ứng với mốc (`0.1.0` / `0.2.0` / `1.0.0`) và kiểm tra chữ ký số nếu phát hành công khai ngoài Store.
