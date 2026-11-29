# Pip’s Desk Railway — Thiết kế sản phẩm và kế hoạch sản xuất V2 (Chính thức từ Project Owner)

**Ngày chốt từ Project Owner:** 2026-11-30  
**Nhánh làm việc Chặng A:** `prototype/stage-a-v2` (tạo từ `milestone-1` commit `bdad035`)  
**Quyết định đề xuất:** Xây một game lắp đoàn tàu mô hình sống trên desktop. Pip là trưởng tàu. Người chơi quyết định ai đi cùng, mang gì và giúp ai trước. Những người từng được giúp sẽ ghé chơi giữa các toa. Giá Mỹ mục tiêu **US$0.99**, mua một lần. Windows PC, 2D nhìn ngang, **toàn bộ nội dung người chơi thấy viết bằng tiếng Anh**.

**Lời hứa trên trang bán:**  
> “Build a tiny train on your taskbar. Give a baker, a beachcomber, and a night gardener a home on board.”

---

## 1. Người mua, lý do mua, lý do mở lại

Người mua mục tiêu đầu tiên là người dùng Windows hay để một góc màn hình cho đồ chơi desktop, thích lắp mô hình và quan sát những nhân vật bé xíu tự sinh hoạt. Người thích đọc thư là nhóm thứ hai. Clip mở bán phải hiểu được khi tắt tiếng. Người đang làm việc phải có thể nhìn đi bất cứ lúc nào và quay lại đúng chỗ.

| Câu hỏi của người mua | Bằng chứng game phải cho thấy |
|---|---|
| **Tôi nhận được gì với một đô?** | Một đầu máy, ba toa có người ở, quyền sắp toa, 12 tình huống có tác giả, một chuyến cuối và chế độ chơi tự do sau phần kết. Chỉ ghi những mục đã hoàn thành lên Store. |
| **Vì sao đoàn tàu này là của tôi?** | Hai người có thể có thứ tự toa, mái hiên, cách bố trí và cảnh cư dân gặp nhau khác nhau. Thay đổi đầu tiên xuất hiện trong 90 giây. |
| **Tôi nhìn nó trong lúc làm việc để làm gì?** | Mỗi toa có một việc đang diễn ra và một kết quả nhìn thấy được. Thỏ lấy bánh khỏi lò, hải âu tìm thấy chiếc cúc rồi mang sang toa bên. |
| **Mai mở lại có gì để làm?** | Bảng ga nhắc việc đang dang dở bằng hình. Ví dụ một gói hạt đã khô còn đợi chọn chỗ trồng. Người mua có thể tiếp tục bất cứ lúc nào, không mất thưởng khi nghỉ. |

- **Đối chiếu thị trường:** *Rusty’s Retirement* giới thiệu thẳng việc trồng trọt ở cạnh dưới màn hình. Bài học áp dụng là ảnh đầu tiên phải cho thấy một hành động cụ thể. Với Pip, đó là kéo một toa vào đường ray, ghép nó vào đầu máy và nhìn thỏ tiếp tục nướng bánh khi cả căn bếp chuyển động. Dữ liệu Steam chỉ dùng để tham khảo cách trình bày. Nhu cầu trên Microsoft Store phải kiểm tra riêng.
- **Điểm xuất phát kỹ thuật:** Phần cảnh trên nhánh `milestone-1` đã đổi hình hộp thư và cập nhật vị trí tàu theo trạng thái; luồng gửi tàu đang dựa vào thời gian. Giữ nền cửa sổ và tích hợp lại luồng tàu. Đánh giá từng sprite ở kích thước thật trước khi chốt dùng lại.

---

## 2. Năm phút đầu có thể dựng ngay (Chặng A)

| Thời điểm | Hình ảnh và thao tác | Điều người chơi học được |
|---|---|---|
| `0:00–0:15` | Đầu máy dừng cạnh taskbar. Thỏ **Nell** bước xuống với vali bung khóa. Ổ bánh lăn đi, **Pip** chặn bằng đuôi. Cảnh kết tự giữ đến lúc người chơi rảnh. | Đây là một món đồ chơi sống trên desktop. |
| `0:15–0:50` | Nell nhìn một toa trống. *“I brought the oven. I seem to have forgotten the bakery.”* Kéo bếp vào một trong hai vị trí. Có nút `Place Oven` cho bàn phím. | Vị trí lò là quyết định của mình. |
| `0:50–1:30` | Chọn mái hiên **kem** hoặc **đỏ**. Móc nối khép lại, bánh xe lăn, Nell vẫn ngồi trong toa lấy mẻ bánh đầu tiên. | Hình dáng đoàn tàu thay đổi ngay và được lưu. |
| `1:30–2:30` | Nhận hai yêu cầu dễ hiểu bằng hình: giao bánh cho **người gác bến**, hoặc mang bánh vỡ cho **chim**. Có đủ bánh cho một điểm dừng. Chọn việc còn lại sau. | Đường đi quyết định ai sẽ tìm đến ga trước. |
| `2:30–4:00` | Chuyến đầu mất 30 giây. Khi trở về, nếu chọn người gác bến thì một chiếc **chuông cập bến** được treo lên; nếu chọn chim thì **hai con chim sẻ** đậu trên mái toa. | Cùng một chuyến có hai hậu quả nhìn thấy, không cần mở album để hiểu. |
| `4:00–5:00` | Người chơi có thể chuyển bánh sang phía cửa toa để Pip nhận ở sân ga, hoặc đơn giản thu ga về góc màn hình. | Chủ động lắp đặt và ngắm cảnh đều là cách chơi hợp lệ. |

- Nếu người dùng bỏ chuột giữa chừng, game dừng ở điểm chờ kế. Cờ thư và biểu tượng trên toa lưu lại những gì họ đã bỏ lỡ.
- Tua lại được cảnh quan trọng từ cuốn vé.
- **Không âm thanh hoặc hộp thoại bật lên khi người dùng đang gõ.**

---

## 3. Luật chơi tạo ra tình huống (Bản 1.0)

Một chuyến có hai quyết định. Chọn tối đa hai trong ba toa cho dịch vụ giao hàng, rồi chọn đơn ở ga đến. Ba toa đều có thể trưng bày khi đỗ. Thay toa miễn phí. Nếu quên một món, game giữ đơn cho lần sau và gợi ý bằng hình.

| Toa | Việc riêng | Khi đi cùng một toa khác |
|---|---|---|
| **Nell’s Bakery** | Lò tạo một khay bánh trên một chuyến thích hợp. Khi đỗ, Nell thử bánh và chia vụn cho Pip. | Bên toa vườn: Nell nhận lá thơm qua cửa và nướng bánh thảo mộc. |
| **Kit’s Lost & Found** | Hải âu Kit sửa và trả đồ thất lạc. Người chơi ghép hai dấu hiệu dễ nhận (màu dây, hình đánh dấu). | Bên toa bánh: Kit lấy khuôn đồng trong đống đồ nhặt được sang cho Nell. |
| **Fern’s Night Garden** | Chuột chũi Fern ươm cây trong đèn kính. Vị trí chậu đổi dáng dây leo và màu cửa sổ. | Bên toa đồ thất lạc: Fern biến lọ thủy tinh Kit nhặt được thành đèn dẫn đường. |

- **Nhịp tương tác:** 15–60 giây chủ động cho một việc, 2–8 phút chạy nền ở các chuyến thường. Mỗi khoang có một ô hàng; sản phẩm tạo ở ga/chuyến đủ điều kiện, không ép người chơi bấm thu mỗi phút. Tua nhanh dành cho QA. Game tính tiến trình một chuyến khi đóng/mở lại và trao thưởng đúng một lần.
- **Kinh tế nhỏ:** Mở ba cư dân bằng cốt truyện. Mỗi tình huống chính lần đầu thưởng một vé trang trí (12 tình huống = 12 vé; 6 món tự chọn giá `1, 1, 2, 2, 3, 3` vé = 12). Đổi thứ tự hay bố trí toa miễn phí. Quà cốt truyện (chuông, chim sẻ, lọ đèn) được ghi riêng. Free Play cho chơi hướng còn lại để sưu tầm dấu tích không cần tạo save mới.

---

## 4. Bốn chương và 12 tình huống đã định nghĩa

**Premise:** Tấm vé cũ của Pip ghi *Lantern Market*. Đầu máy vẫn chạy qua đó mỗi tối nhưng sân ga đã tắt đèn, vì ba người từng lo thức ăn, bảng chỉ đường và vườn đèn đều đã rời đi.

1. `01 · The Runaway Roll` (Ch.1 — Stage A)
2. `02 · Two Breakfasts` (Ch.1 — Stage A)
3. `03 · A Seat for Tomorrow` (Ch.1)
4. `04 · The Wrong Suitcase` (Ch.2)
5. `05 · A Bell Without a Boat` (Ch.2)
6. `06 · The Copper Cutter` (Ch.2)
7. `07 · A Garden in a Jar` (Ch.3)
8. `08 · Rain on the Seed Tin` (Ch.3)
9. `09 · The Night Windows` (Ch.3)
10. `10 · Set the Table` (Ch.4)
11. `11 · The Way Home` (Ch.4)
12. `12 · One Last Stop` (Ch.4)

---

## 5. Sau phần kết: đời sống có quy luật
- 6 hoạt cảnh lõi sử dụng vị trí toa và đồ đã lắp; một cư dân chỉ tham gia một cảnh tại một thời điểm; giãn cách tối thiểu 90 giây cho cùng một cảnh.
- 9 mẫu đơn tự do có kiểm soát (2 đơn cơ bản/cư dân + 1 đơn phối hợp/cặp).

---

## 6. Phạm vi, tài nguyên và bài toán chiều ngang
- **Prototype thương mại (Chặng A):** Một ga, một toa, Nell và Pip; Sự kiện `01–02`, hai hậu quả chuông/chim; tùy chỉnh vị trí lò + hai màu mái (được lưu); Art: **một toa cắt ngang, vòng nướng bánh, một cảnh bánh lăn**; thời lượng 5–8 phút đầu chơi được.
- **Bài toán chiều ngang:** Thử ngay ở vùng `400 × 96` đang dùng trên `milestone-1`. Prototype dùng đầu máy và một toa. Không thu nhỏ sprite tới mức cư dân mất mặt và động tác. Ảnh Store đầu tiên phải chụp ở tỷ lệ màn hình thật.

---

## 7. Kế hoạch sản xuất và cổng đầu tư

| Chặng | Giờ | Phụ trách & đầu ra | Cổng quyết định |
|---|---|---|---|
| **A · Thử lý do mua** | 28–36 | ATLAS khóa scope; NOVA dựng 5 phút đầu; PIXEL làm một toa cắt ngang và vòng nướng; MUSE viết 2 sự kiện; ORION/CIPHER tích hợp; SENTINEL/PHOENIX bàn giao ZIP Windows và clip thật. | Qua kiểm thử hiểu clip (`>=7/10`), tự chơi (`>=7/10` lắp trong 90s, `>=6/10` kể đúng hậu quả) và quan tâm `$0.99` (`>=3/10`). |
| **B · Chứng minh chiều sâu** | 32–44 | Ghép toa, đơn hàng, Chương 1–2 đầy đủ. | Người chơi khám phá cảnh Nell chuyền khuôn với Kit. |
| **C · Chương 3–4** | 48–66 | Toa vườn, chọn 2 trong 3 toa, mưa, đèn, hội chợ. | QA chạy cả 2 nhánh mưa & 2 thực đơn; tương thích save B. |
| **D · Hoàn thiện bản bán** | 32–44 | Hoạt cảnh, Free Play, âm thanh, phụ đề, bàn phím, DPI/fullscreen. | Tắt âm/giảm chuyển động/bàn phím; đo CPU/GPU khi ẩn. |
| **E · Beta & Store** | 20–30 | Gói Store, regression, trang bán khớp build cuối. | Cài sạch/cập nhật đạt, xác nhận giá & thanh toán. |

---

## 9. Brief giao ATLAS ngay bây giờ (Chặng A)
- Đọc V2 và nhánh `milestone-1`. Mở một nhánh prototype từ đó (`prototype/stage-a-v2`).
- Chặng đầu chỉ làm **“The Runaway Roll”** và **“Two Breakfasts”**, đủ để người chơi xây toa bánh, thực hiện hai lựa chọn và thấy hai kết quả khác nhau. Tận dụng tray, vị trí màn, sprite và đầu máy hiện có sau khi kiểm tra trên desktop thật. Báo cáo tiếng Việt; **mọi chữ người chơi thấy là tiếng Anh**.
- **Đầu ra bắt buộc Chặng A:**
  - **PHOENIX:** ZIP Windows chạy được và định danh commit.
  - **SENTINEL:** Cấu hình máy và kết quả test.
  - **ATLAS:** Hai save hoặc đường reset riêng cho tester, **một clip 8 giây không chữ**, **một clip chơi 5 phút chưa cắt**, và **hai ảnh chụp cùng góc desktop của hai đoàn tàu khác nhau sau hai lựa chọn**. Báo riêng phần chưa xác minh; không biến ý kiến nội bộ thành dữ liệu khách hàng.
- **Nghiệm thu kỹ thuật:**
  - Đang gõ vẫn giữ focus khi tàu về.
  - Vùng trống xuyên chuột.
  - Khay luôn mở/thoát được; khôi phục đúng sau fullscreen và rút màn hình thứ hai.
  - Đóng app ngay sau đặt lò hoặc sát lúc nhận quà vẫn khôi phục được và không nhân đôi.
  - Khi chạy ẩn, ngừng vẽ khung mới.
  - Duyệt đồ họa ở `100%` và `150%` DPI trên nền sáng/tối.
