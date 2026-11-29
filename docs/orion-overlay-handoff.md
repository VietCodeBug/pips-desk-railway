# Pip’s Desk Railway · Ghép lớp Windows Mốc 1

Mẫu Godot **4.7.2.stable.official.ed1daf0bf** cho Windows x64 dựa trên `5ec298c`. Ga khởi động ở màn chính, góc dưới trái, âm tắt. Bản kiểm thử chạy chuyến 8 giây để SENTINEL tái hiện nhanh. Scene minh họa trong `art/preview/` dùng Pip tam thể, mái ga xanh, đèn ấm, hộp thư và tàu đưa thư. PIXEL và CIPHER có thể thay toàn bộ scene minh họa bằng hình đã duyệt.

## Ghép scene vẽ

1. Chạy `git am <tệp.patch>` trên một nhánh dựa trên `5ec298c`.
2. Giữ `scenes/station.tscn` làm scene gốc. Thay instance `Station/Artwork/World` bằng scene `Node2D` của CIPHER. `Artwork` là `SubViewport` trong suốt 400 × 96. Dùng lọc nearest cho sprite và để trống hàng pixel `y=88..95`.
3. Scene vẽ cung cấp `update_station(state: int, train_x: int)` để cập nhật sprite, pill, tàu và bánh theo trạng thái. Bốn trạng thái trong `scripts/station_layout.gd` theo thứ tự `IDLE_NEW_MAIL`, `IN_TRANSIT`, `ARRIVED_READY`, `POST_DELIVERY_M2`. Scene vẽ không mở UI hoặc quản lý focus.
4. Khi state machine CIPHER đổi trạng thái hoặc vị trí tàu, gọi `set_station_state(state, train_x)` trên root `Station`. Hoạt ảnh dựng trong scene gọi `request_art_frame()` khi khung thay đổi. Nối nút gửi với state machine CIPHER để thay chuyến thử và logic UI tạm. Giữ riêng `open_controls()` cho hành động bấm hộp thư, pill hoặc khay.

## Lớp Windows

| Bề mặt | Trách nhiệm |
| --- | --- |
| `Station/Artwork` | Vẽ alpha toàn bộ 400 × 96 và chỉ yêu cầu lại khung khi nội dung/vị trí đổi. Tạm dừng yêu cầu khung khi ga bị ẩn. |
| Cửa sổ gốc Godot | `WS_EX_NOACTIVATE`, vùng nhận chuột là hợp của hai hình chữ nhật Win32 tách nhau. Hộp thư `(112,34,40,40)` luôn có khi bật tương tác. Pill `(96,10,80,18)` chỉ có lúc chờ thư hoặc postcard. |
| Cửa sổ artwork Win32 | Window layered riêng, xuyên chuột và không nhận focus. Cập nhật bitmap alpha theo client rect của Godot. Khi toàn phần xuyên chuột, vùng cửa sổ gốc rỗng và artwork vẫn được vẽ. |
| Điều khiển và khay | `Controls` là cửa sổ OS riêng. `StatusIndicator` giữ sáu dòng theo đặc tả, gồm dấu phân cách. Thay đổi màn/neo nằm trong Controls. |

Chu kỳ 400 ms đọc work area, DPI, appbar auto-hide và kiểm độ phủ của cửa sổ foreground. Khi số màn thay đổi, mẫu quay về màn chính. Khi fullscreen cùng màn, ga ẩn tạm và giữ lựa chọn `Hide Station` của người dùng. Phát hiện fullscreen hiện dùng kích thước cửa sổ và kiểu maximize qua Win32. Bản mẫu lưu tùy chọn trong RAM. CIPHER nối lưu game, khóa một phiên chạy và nội dung Clover Bakery ở phần triển khai gameplay.

## Build

ZIP nguồn và patch chứa DLL x64 đã biên dịch. Khi sửa C++ cần MinGW-w64 x64, SCons 4.9.1 và `godot-cpp` tag `godot-4.5-stable`. Build hiện dùng w64devkit 2.4.0. Từ gốc repo, dùng PowerShell 5.1.

```powershell
$env:GODOT_CPP_DIR = (Resolve-Path ..\godot-cpp-pips).Path
$profile = (Resolve-Path native\profile.json).Path
scons -C native -j4 platform=windows arch=x86_64 target=template_release use_mingw=yes "build_profile=$profile"
.\tools\build_win64_zip.ps1 -Channel internal -GodotBin $GodotConsole -TemplateDir $WindowsTemplates
& $GodotConsole --headless --path . --script res://tests/overlay_smoke.gd
```

`$GodotConsole` trỏ tới Godot 4.7.2 console và `$WindowsTemplates` trỏ tới thư mục template cùng phiên bản. Pipeline gốc của PHOENIX xuất EXE, PCK và DLL, thêm manifest `PerMonitorV2`, kiểm DLL khi chạy headless và ghi SHA-256 vào `BUILD_MANIFEST.json`. Giải nén cả thư mục để chạy. Thoát từ khay bằng **Quit Game**.

## Ca giao SENTINEL

1. Gõ liên tục trong Notepad lúc gửi và lúc tàu về. Kiểm đủ ký tự, focus và caret. Cờ và **Read Postcard** hiện trên ga.
2. Qua vùng trời, đường ray, tàu, khoảng giữa hai vùng bấm và dải đáy 8 px, kéo chọn và cuộn vào ứng dụng bên dưới. Thử hộp thư và pill lúc chờ, thử vị trí pill lúc tàu đang chạy.
3. Bật **Click-Through Mode**, tiếp tục kéo qua hộp thư và pill. Từ khay mở **Open Controls** rồi thử **Hide Station**, **Show Station** và **Quit Game**, gồm icon trong nhóm ẩn. Kiểm thoát và biến mất icon.
4. Chạy 100%, 125%, 150%, 200%, màn trái/phải khác DPI và rút/cắm màn khi tàu đang chạy. Kiểm vị trí neo, fit chữ, vùng bấm và tiến độ chuyến.
5. Xác nhận auto-hide taskbar, app maximized, trình duyệt F11 và game fullscreen. Ga tự ẩn đúng màn khi ứng dụng phủ màn, hồi lại nếu người dùng đang cho hiện. Kiểm tiến độ và số lần vẽ bằng profiler nếu cần đo ngân sách render.
