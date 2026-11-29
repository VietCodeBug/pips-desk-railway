# Đánh giá sẵn sàng GDK / MSIXVC (Microsoft Store PC)

## 1. Yêu cầu chính thức theo Microsoft Learn

Qua đối chiếu tài liệu chính thức trên `learn.microsoft.com`:

1. **Định dạng gói Store cho game PC (GDK):**
   - Dùng gói `.msixvc` tạo bằng `makepkg.exe` (`/pc`, hoặc `/pc /msixvc2` từ bản October 2026 GDK trở đi).
   - File manifest bắt buộc ở thư mục gốc nội dung là `MicrosoftGame.config` với `<Game configVersion="1">` (bắt buộc từ bản October 2023 GDK).
   - Vì *Pip's Desk Railway* là game PC thuần không dùng Xbox services, tài liệu Microsoft yêu cầu **loại bỏ** `<MSAAppId>`, `<TitleId>`, và `<ExtendedAttributeList>` khỏi `MicrosoftGame.config`.
   - `<ShellVisuals>` cần 3 ảnh PNG đóng gói (`StoreLogo` 100x100, `Square150x150Logo` 150x150, `Square44x44Logo` 44x44); `SplashScreenImage` không bắt buộc cho PC-only.
   - Không được chứa file `.pdb`, dấu vết UWP/APPX (`AppxSignature.p7x`, `AppxBlockMap.xml`), hoặc file của store khác trong thư mục nguồn khi chạy `makepkg pack`.
2. **Tài khoản Partner Center:**
   - Cần tài khoản Developer trên Partner Center để giữ tên game (Product Name), nhận `Identity Name`, `Publisher` (`CN=...`) và `StoreId`.
   - Theo tài liệu hiện hành của Microsoft, tài khoản **Individual developer** được miễn phí đăng ký (`$0`, bỏ phí $19 trước đây) khi đi đúng luồng `storedeveloper.microsoft.com`, nhưng yêu cầu tài khoản Microsoft cá nhân (MSA) và xác minh danh tính (giấy tờ tùy thân có ảnh + selfie trên điện thoại).
3. **Cài thử cục bộ trên Windows 11 (`wdapp install`):**
   - Hỗ trợ Windows 11 x64 Home/Pro/Enterprise (và Windows 10 build 18362+).
   - Bắt buộc bật **Windows Developer Mode** (`Settings > System > Advanced` trên Windows 11 25H2+ hoặc registry `AllowDevelopmentWithoutDevLicense = 1`).
   - Bắt buộc cài gói `Microsoft.GamingServices` (Appx) để `wdapp install <file>.msixvc` hoạt động.
   - Nếu thử **MSIXVC2**, cần thêm registry key Developer Mode dành riêng cho MSIXVC2 trên máy thử.
4. **Kiểm chứng máy Windows thứ hai:**
   - Bản `.msixvc` cài qua Store / bootstrapper / sandbox và bản ZIP chạy trực tiếp phải được theo dõi và xác minh độc lập trên máy Windows 11 sạch thứ hai (không có công cụ dev).

## 2. Trạng thái kiểm tra thực tế trên máy hiện tại

Môi trường kiểm tra: `Microsoft Windows 11 Home`, `10.0.26200` (x64).

- **Đã chuẩn bị trong nhánh này:**
  - Template manifest chuẩn `configVersion="1"` tại `packaging/gdk/MicrosoftGame.config.template`.
  - Script kiểm tra điều kiện & đóng gói `tools/package_msixvc.ps1`.
- **Đã chạy thử kiểm tra điều kiện (`package_msixvc.ps1 -CheckOnly`) và xác nhận bị chặn ở các điểm sau:**
  1. **Thiếu Microsoft GDK:** Không có `C:\Program Files (x86)\Microsoft GDK` / `C:\Program Files\Microsoft GDK`; không có `makepkg.exe` và `wdapp.exe` trên hệ thống (cũng không có Windows SDK `Windows Kits\10\bin`).
  2. **Chưa bật Windows Developer Mode:** Registry `HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\AppModelUnlock\AllowDevelopmentWithoutDevLicense` chưa được thiết lập (`!= 1`), cần quyền quản trị / người dùng bật trong Settings.
  3. **Thiếu `Microsoft.GamingServices`:** `Get-AppxPackage Microsoft.GamingServices` trả về rỗng.
  4. **Thiếu Partner Center Identity & tài khoản:** Chưa có `Name`, `Publisher`, `StoreId` từ Partner Center (và không tự ý đăng ký/mua trong bước này).
  5. **Thiếu bộ icon đóng gói Store từ PIXEL:** Chưa có `Assets\StoreLogo.png` (100x100), `Assets\Logo.png` (150x150), `Assets\SmallLogo.png` (44x44).
  6. **Chưa có máy Windows 11 thứ hai:** Không thể xác minh cài đặt/chạy trên máy sạch khác trong phạm vi môi trường hiện tại.

## 3. Điều kiện cần để tiếp tục đường GDK/MSIXVC

1. Cài **Public GDK** từ GitHub chính thức của Microsoft trên máy build (cung cấp `makepkg.exe` và `wdapp.exe`).
2. Người dùng/chủ dự án bật **Developer Mode** trong Windows Settings và cài **Gaming Services** nếu cần `wdapp install`.
3. Người dùng hoàn tất đăng ký **Partner Center (Individual developer)** qua `storedeveloper.microsoft.com`, giữ tên sản phẩm để lấy `Identity Name`, `Publisher`, `StoreId` điền vào `packaging/gdk/MicrosoftGame.config`.
4. PIXEL bổ sung 3 ảnh PNG chuẩn kích thước (`100x100`, `150x150`, `44x44`).
5. Sau khi đóng `.msixvc`, chạy `makepkg validate`, `wdapp install` trên máy dev, rồi kiểm thử vòng Sandbox/Store trên máy Windows 11 thứ hai (lưu ý đặc biệt hành vi tray icon, passthrough, ghi save vào `AppData`/sandbox virtualization của MSIXVC trên commit tích hợp).
