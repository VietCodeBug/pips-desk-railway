# Pip’s Desk Railway · Sprint đầu

Mục tiêu là hai bản Windows 11 x64, dùng Godot 4.x và GDScript. Toàn bộ chữ trong game dùng tiếng Anh, âm thanh mặc định tắt. US$0.99 là giá Mỹ mục tiêu cho 1.0. Mốc 2 là điểm duyệt tạo hình và cảm giác chơi trước khi sản xuất 11 bưu thiếp tiếp theo.

## Mốc 1 · Ga trên desktop

Ga nháp khoảng 400 × 96 đơn vị hiển thị. Tàu chạy và về khi một ứng dụng khác đang có focus. Vùng trong suốt cho click, kéo chọn và cuộn đi xuyên. Menu khay mở lại điều khiển và thoát được kể cả khi toàn ga xuyên chuột. Dùng vùng làm việc theo màn hình để neo ngay trên taskbar. Ghi rõ ca DPI, đa màn hình, auto-hide hoặc fullscreen nào đã chạy và ca nào còn mở. Ưu tiên xử lý focus và chuột trước khi đầu tư thêm art.

## Mốc 2 · Chuyến Clover Bakery

Open Mail → chọn Warm Tea hoặc Blue Ribbon → Send Train → 45 giây → Read Postcard → đặt bánh mì lên ghế. Lá thư mở đầu là “My bakery opens before sunrise. My paws are freezing!” Hai lựa chọn có hồi âm riêng và cùng mở Before Sunrise và bánh mì. Cả hai nhận một tem, trà được thêm một tem. Tàu về dựng cờ, không bật cửa sổ. Đóng giữa chuyến rồi mở lại vẫn nhận đúng một lần. Lưu ID chuyến, quà, thời điểm đi/đến UTC, trạng thái, album, tem và bánh trong dữ liệu có phiên bản. Ghi thay thế an toàn, giữ bản sao và lưu việc nhận cùng phần thưởng. Thử với năm người dùng Windows dùng giao diện tiếng Anh, mục tiêu bốn người nhận được bưu thiếp trong hai phút.

## Bảng việc và phụ thuộc

| Phụ trách | Đầu ra | Phụ thuộc |
|---|---|---|
| NOVA | Bố cục 400 × 96, vùng tương tác, luồng UX, chữ tiếng Anh và tiêu chí nghiệm thu | Plan |
| ORION | Mẫu Godot xuất Windows có cửa sổ trong suốt, neo taskbar, passthrough, không giành focus và menu khay | Plan |
| CIPHER | Scene và chuyến tàu nháp, sau đó hoàn thiện vòng chơi Clover Bakery và save | Đặc tả NOVA, mẫu ORION |
| PIXEL | PNG trong suốt của Pip, đầu máy, toa, hộp thư, ghế, bánh mì và các động tác đóng dấu, vẫy cờ, vểnh tai | Bố cục NOVA và kích thước scene |
| MUSE | English copy cho thư, hai hồi âm và Before Sunrise | Khung chữ NOVA, luồng đã tích hợp |
| SENTINEL | Báo cáo pass/fail trên bản Windows export, cấu hình và bước tái hiện | Bản export ứng viên và nội dung tương ứng |
| PHOENIX | Quy trình export Windows x64, ZIP chạy được sau nghiệm thu, kết quả thử GDK/MSIXVC | Có thể chuẩn bị export và nghiên cứu đóng gói sớm. Bản bàn giao lấy commit đã qua QA |
| ATLAS | Tích hợp, kiểm đúng commit, tổng hợp trạng thái và bàn giao | Các đầu ra tương ứng |

## Hồ sơ bàn giao mỗi mốc

- ZIP Windows x64, commit hoặc PR, hướng dẫn chạy và cách thoát.
- Kết quả test gắn với commit, ghi rõ máy, Windows, DPI và ca còn chờ. Đính clip ngắn nếu quay được trên desktop Windows thật.
- Mốc 1 cần bằng chứng gõ qua thời điểm tàu về, kéo chọn qua vùng trống và mở/thoát được từ khay. Mốc 2 bổ sung hai nhánh hồi âm, bánh đặt được và đóng/mở giữa chuyến, kể cả bấm nhận lặp.
- Thử GDK/MSIXVC sớm, ghi kết quả hoặc điều kiện thiếu rõ ràng. Đóng gói Store và xác minh trên máy Windows thứ hai theo dõi riêng với ZIP chạy trực tiếp.
