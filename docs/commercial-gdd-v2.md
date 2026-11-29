# Pip’s Desk Railway — Đặc tả Sản phẩm & Thiết kế Game Thương mại (GDD v2.0)

- **Phụ trách đặc tả:** NOVA (Product Manager & Product Designer, TPD)
- **Phê duyệt & Điều phối:** ATLAS (CTO & Project Manager)
- **Phạm vi tài liệu:** Chuẩn thiết kế thống nhất cho **Vertical Slice v0.2 (Ch.1 & Ch.2 hoàn chỉnh)** và lộ trình **Full Release v1.0 (Ch.1–Ch.5)** trên nền tảng Godot 4.7.2 (Windows x64).
- **Tham chiếu nền:**
  - Kế hoạch thương mại: `commercial-master-plan.md` & `task-board.md`
  - Tạo hình mascot chuẩn: **Pip Option A** (`pip_optA_chibi_tiptoe_32x32.png` — đầu tròn má hồng, mũ xanh, dáng kiễng)
  - Lớp cửa sổ Windows/khay hệ thống từ commit `b4e946d` của ORION

---

## 1. Tầm nhìn Sản phẩm & Định vị Thương mại

### 1.1 Bản sắc cốt lõi
*Pip’s Desk Railway* là tựa game **Cozy Idle Desktop Railway & Narrative Postal Sim** sống trực tiếp phía trên taskbar Windows. Người chơi đồng hành cùng **Pip** — chú mèo tam thể trưởng ga — điều hành mạng lưới đường sắt bưu chính xuyên qua 5 vùng đất, nâng cấp đầu máy & toa tàu hiển thị trực tiếp chạy hết chiều ngang màn hình, thu thập bưu thiếp minh họa phân nhánh, xây dựng tiểu cảnh sân ga và sử dụng chế độ **Focus Express** khi làm việc/học tập.

### 1.2 Nguyên tắc thiết kế thương mại ("Desktop-First Respect")
1. **Không bao giờ cướp focus (Zero Focus Steal):** Khi tàu xuất phát, tàu về ga, sự kiện đường ray hiện lên hay hết giờ Focus, mọi thứ diễn ra êm trên lớp overlay. `Control Drawer` chỉ mở hoặc lấy focus khi người chơi chủ động bấm.
2. **Không bao giờ phạt người chơi bận (Zero Punishment Rule):** Nếu người chơi đang gõ code/tài liệu hoặc chơi game khác và bỏ qua một **Trackside Event**, Pip tự xử lý an toàn để chuyến tàu vẫn hoàn tất với phần thưởng tiêu chuẩn. Tương tác chủ động chỉ mang lại **thưởng cộng thêm, bưu thiếp hiếm và nhánh truyện sâu hơn**.
3. **Minh bạch giá trị (Premium Indie, Zero MTX):**
   - **Giá bán Full:** **US$5.99** mua một lần (Tuần ra mắt giảm 15% còn **US$5.09**, bật giá vùng Steam).
   - **Free Steam Demo:** Toàn bộ **Chương 1 (Clover Valley Line)**, 2 đầu máy, 3 toa tàu, 5 món trang trí cơ bản — chuyển save liền mạch sang bản Full.
   - **Mở rộng hậu ra mắt:** DLC theo mùa (**US$2.99** mỗi gói: *Cherry Blossom Express*, *Frostpeak Winter Festival*) + Original Soundtrack (**US$2.99**). Tuyệt đối không gacha, không năng lượng, không pay-to-win.
4. **Mặc định an toàn:** 100% chữ trong game bằng **tiếng Anh tự nhiên**; âm thanh **mặc định tắt** ở lần khởi động đầu tiên; tiêu thụ RAM nhàn rỗi `< 40 MB`, tự ẩn & ngừng vẽ (`0` draw calls) khi phát hiện ứng dụng toàn màn hình.

---

## 2. Bố cục Desktop Toàn cảnh (Panoramic Desktop Anatomy)

### 2.1 Ba cấu hình kích thước (Layout Presets)
Người dùng chọn trong `Settings` (mặc định tự khớp độ rộng màn hình đang chọn):

| Preset ID | Tên hiển thị (EN) | Kích thước logic (`W × H`) | Sàn đi bộ (`Y_floor`) | Vùng đệm Taskbar (`Y_safe`) | Phân bổ 3 vùng (`Left / Center / Right`) |
|---|---|---|---|---|---|
| `full_width` *(Mặc định)* | `Full Width (Auto)` | `WorkAreaWidth × 136` *(hỗ trợ `1024..3840`, chuẩn `1920×136`)* | `y = 104` | `y = 128..135` (`8 px` rỗng) | Left `0..339` (`340`) · Center `340..(W-261)` · Right `(W-260)..(W-1)` (`260`) |
| `wide_1360` | `Wide Strip (1360px)` | `1360 × 136` | `y = 104` | `y = 128..135` (`8 px` rỗng) | Left `0..339` (`340`) · Center `340..1099` (`760`) · Right `1100..1359` (`260`) |
| `compact_720` | `Compact (720px)` | `720 × 120` | `y = 92` | `y = 112..119` (`8 px` rỗng) | Left `0..239` (`240`) · Center `240..539` (`300`) · Right `540..719` (`180`) |

> **Quy tắc neo & Taskbar Auto-Hide:**
> - Neo theo `MONITORINFO.rcWork` của màn hình đang chọn (`anchor` cho `Wide`/`Compact`: `Bottom Left`, `Bottom Center`, `Bottom Right`; `Full Width` luôn bám trọn `rcWork.left .. rcWork.right`).
> - Nếu Windows bật **Auto-Hide Taskbar** ở cạnh dưới màn hình chứa ga, đẩy cửa sổ lên thêm `4 px` (`y = rcMonitor.bottom - H - 4`) để con trỏ chạm mép đáy vẫn gọi được taskbar lên.
> - Vùng đệm `Y_safe` (`y = 128..135` hoặc `112..119`) luôn **trong suốt 100% và xuyên chuột 100%**. Không sprite, hạt mưa, tuyết hay hiệu ứng nào được phép vẽ vào vùng này.

### 2.2 Giải phẫu chi tiết theo hệ quy chiếu `136 px` (`Full Width` & `Wide 1360`)

```
Y = 0..11   : Vùng trời thoáng (trong suốt 100%, chừa chỗ cho ngọn cây/khói tàu/nhãn nổi)
Y = 12..34  : Vùng Pill & Event Bubble nổi phía trên hộp thư / toa tàu đang chạy
Y = 28..104 : Tòa nhà Ga (Left), Cảnh quan đường ray & Đoàn tàu (Center), Quầy Đích (Right)
Y = 104     : Mặt đường ray & mặt sàn đi bộ của Pip/NPC (Baseline chung)
Y = 105..127: Bệ đá ba-lát, dầm gỗ sân ga, hoa cỏ mép ray (cắt sạch ở y = 127)
Y = 128..135: Vùng đệm Taskbar (8 px trong suốt & xuyên chuột 100%)
```

#### A. Left Anchor — `Willowbrook Home Depot` (`x: 0..339`, rộng `340 px`)
| Thành phần | Tọa độ chuẩn (`x, y, w, h`) | Ghi chú |
|---|---|---|
| **Main Depot Building (Tier 1–3)** | `(16, 26, 136, 78)` | Mở rộng dần từ mái hiên gỗ (T1) -> tháp đồng hồ nhỏ (T2) -> nhà ga mái vòm hai tầng (T3). **Xuyên chuột**. |
| **Bench (`Ghế gỗ trống mặc định`)** | `(48, 88, 36, 16)` | Phải **trống hoàn toàn** khi chưa nhận/đặt đồ trang trí. |
| **Pip Character (`32×32` Option A)** | `(160, 72, 32, 32)` *(đứng chuẩn tại `x = 176, y = 104`)* | Tuần tra `x: 68..236`; vẫy cờ khi tàu đi tại `x = 204`. |
| **Mailbox & Signal Flag** | `(214, 70, 28, 34)` | Cờ nghiêng `45°` (thư mới), gập xuống (đang chạy/rảnh), dựng `90°` (bưu thiếp về). |
| **Notice Board / Contract Post** | `(256, 60, 38, 44)` | Hiển thị tờ hợp đồng nhỏ khi có Daily/Chapter Contract. |
| **Signal Tower / Milepost 0** | `(304, 52, 24, 52)` | Mốc ranh giới sang khu vực `Center Scenic Railway`. |

#### B. Center Span — `Scenic Railway` (`x: 340 .. W - 261`)
- Chia thành các **Scenic Segment Tiles** rộng `160 px` ghép liền mạch theo chiều rộng `W_center = W - 600`:
  - Độ dài tối thiểu ở `Wide 1360`: `760 px` (`4` segment đầy đủ + `120 px` đoạn chuyển tiếp).
  - Trên `Full Width 1920`: `1320 px` (`8` segment đầy đủ + `40 px` đoạn chuyển tiếp).
  - Trên `Compact 720`: `300 px` (`x: 240..539`, hiển thị `2` segment rút gọn `150 px`).
- **Hiệu ứng đoàn tàu chạy ngang desktop:**
  - Khi ở ga: Đầu máy + tối đa `4` toa tàu xếp hàng từ `x = 340` trở về phải (hoặc đầu máy đỗ tại `x = 340..396`, toa nối dài sang trái/phải tùy hướng khởi hành).
  - **Quy tắc ghép hướng chuẩn (không gây che nhà ga):** Tàu **hướng mặt sang phải**, đỗ chờ tại `x_head = 356` (đầu máy nằm ở `300..356`, các toa nối lùi về `x = 180..298` phía trước mặt đường ray trống hoặc chạy ra từ hầm/bến trái `x = 330`). *Chuẩn thống nhất:* Để không che `Mailbox (214..242)` và `Notice Board (256..294)`, **đoàn tàu đỗ tại đường ray khởi hành ở `x_tail >= 310`**. Khi có `1–4` toa, toa cuối bắt đầu từ `x = 312`, đầu máy vươn về bên phải (`x = 312 + consist_length`). Khi xuất phát, toàn bộ đoàn tàu chạy xuyên suốt `Center Span` tới `Destination Outpost` tại `x = W - 220`, quay đầu/đổi hướng hoặc chạy vòng về từ cạnh trái/phải theo trạng thái chuyến!

#### C. Right Anchor — `Destination Outpost` (`x: W - 260 .. W - 1`, rộng `260 px`)
| Thành phần | Tọa độ tương đối (`dx` từ `W - 260`) | Ghi chú |
|---|---|---|
| **Arrival Buffer / Track End** | `(220, 88, 28, 16)` | Chặn cuối ray hoặc cổng hầm/bến tàu tùy chương. |
| **Outpost Facade (Thay đổi theo Route)** | `(64, 30, 152, 74)` | Đổi hình ngay khi người chơi chọn điểm đến: *Clover Bakery*, *Old Mill*, *Sunlit Bridge*, *Pinewood Halt*, *Gull Cove*, *Lighthouse Pier*... |
| **Town Signboard** | `(20, 56, 36, 48)` | Biển tên thị trấn đích + biểu tượng trạng thái đơn hàng. |

### 2.3 Hệ thống Hitbox & Mặt nạ Xuyên chuột Động (Dynamic Multi-Zone Passthrough)
Mục tiêu bắt buộc: **tối thiểu 85% diện tích dải overlay luôn xuyên chuột** ngay cả khi không bật `Click-Through Mode`.

| Vùng Hitbox | Tọa độ (`136 px` height) | Khi nào hoạt động? | Hành vi khi Click |
|---|---|---|---|
| `MailboxHitbox` | `Rect2i(204, 58, 48, 48)` | Luôn bật (trừ khi `click_through = true`) | Mở `Control Drawer` tại tab **`Mail & Events`** (nếu có thư/bưu thiếp) hoặc **`Routes`**. |
| `DepotPillHitbox` | `Rect2i(176, 14, 108, 22)` | Chỉ bật khi có thư mới (`New Mail!`), bưu thiếp về (`Postcard!`), hoặc hợp đồng hoàn thành (`Claim Crate!`) | Mở thẳng màn xử lý tương ứng trong `Control Drawer`. |
| `NoticeHitbox` | `Rect2i(254, 54, 44, 50)` | Luôn bật (trừ khi `click_through = true`) | Mở `Control Drawer` tại tab **`Routes`** (phần Dispatch Contracts). |
| `OutpostHitbox` | `Rect2i(W - 242, 48, 64, 56)` | Luôn bật (trừ khi `click_through = true`) | Mở `Control Drawer` tại tab **`Routes`** (focus vào thị trấn đích hiện tại). |
| `TrackEventPillHitbox` | **Động:** `Rect2i(clamp(event_x - 58, 344, W - 380), 16, 116, 22)` | Chỉ bật trong `18 giây` khi có **Trackside Event** đang kích hoạt trên đường ray | Mở pop-in/tab **`Mail & Events`** với 2 lựa chọn xử lý sự kiện. Tự tắt sau `18s` nếu người dùng không bấm. |
| `TrainInspectHitbox` *(Tùy chọn)* | **Động:** bám theo `Locomotive` (`w=56, h=40`) | Tắt mặc định (`train_clickable = false` trong Settings để không cản thao tác giữa màn hình; bật nếu user muốn bấm trực tiếp lên tàu) | Mở tab **`Trains`**. |

> **Chế độ `Click-Through Mode` (từ Tray hoặc Settings):** Toàn bộ 6 vùng trên biến mất (`passthrough = 100%`). Mọi thao tác thực hiện qua `TrayIcon` hoặc phím tắt toàn cục tùy chọn (mặc định tắt để tránh xung đột).

### 2.4 Menu Khay Hệ thống (`TrayIcon`) — Tiếng Anh Cố định
1. `Open Control Drawer` *(Click / Double-click vào icon khay thực thi mục này)*
2. `Auto-Dispatch: On` / `Auto-Dispatch: Off` *(Bật/tắt chạy nền nhanh mà không cần mở cửa sổ)*
3. `Focus Run: Start 25m` / `Focus Run: 14:22 left (Stop)` *(Truy cập nhanh Pomodoro)*
4. `Hide Station` / `Show Station`
5. `[ ] Click-Through Mode`
6. `Audio: Muted` / `Audio: Active`
7. `---`
8. `Quit Game` *(Lưu nguyên tử trước khi thoát)*

---

## 3. Vòng lặp Gameplay Song song & Cân bằng Kinh tế (15–30+ Giờ)

### 3.1 Dual-Tempo Loop (Idle Backbone + Active Depth)
1. **Nhịp Idle (`Auto-Dispatch Loop`):**
   - Người chơi gán một **Đội tàu (Consist)** vào **Tuyến (Route)** đã mở khóa và bật `Auto-Dispatch: On`.
   - Tàu chạy từ `Home Depot` -> `Destination Outpost` (lượt đi) -> bốc bưu kiện/bưu thiếp -> quay về `Home Depot` (lượt về).
   - Mỗi chuyến hoàn tất tự động cộng **Coins** và **Town Reputation XP** vào kho (kèm **100% giá trị** khi chạy nền, không cần canh bấm).
2. **Nhịp Active (`Active Dispatch`, `Trackside Events`, `Contracts`):**
   - Khi người chơi chủ động mở `Control Drawer` để: (a) chọn **Gói hàng/Quà đặc biệt** phù hợp thời tiết/thị trấn, (b) thực hiện **Mini-action nhẹ** (`Signal Timing` hoặc `Express Seal`), hoặc (c) bấm vào **Trackside Event Pill** dọc đường ray -> nhận thêm **+35% Coins**, **Postage Stamps** (chỉ số mở khóa tiến trình chính), **+50% Reputation XP**, và mở khóa **Postcard Variants**.
   - **Daily / Chapter Contracts:** Mỗi chương có chuỗi hợp đồng nhiều chuyến (ví dụ: *Deliver 3 Warm Loaves to Gull Cove during Rain*) giúp người chơi có mục tiêu cụ thể giữa các buổi làm việc.

### 3.2 Hệ thống 3 Chỉ số Kinh tế
| Chỉ số | Biểu tượng & Tên EN | Nguồn nhận | Công dụng |
|---|---|---|---|
| **Coins** | `Coins` (`c`) | Tự động mỗi chuyến đi/về, bán hàng hóa từ toa tàu (`Bakery Car`, `Freight`), Focus Crate | Mua & nâng cấp **Locomotives**, **Carriages**, nâng cấp **Home Depot Tier**, mua **Common Decor Props**. |
| **Postage Stamps** | `★ Stamps` | Chuyến Active đầu tiên mỗi điểm dừng, Trackside Events, hoàn thành Contracts, Focus Run, thành tựu Rep Lv | Mở khóa **Chapter & Route mới**, mở khóa **Rare Postcard Frames**, mua **Landmark / Rare Decor Props**. |
| **Town Reputation** | `Rep Lv1–Lv5` *(riêng từng điểm dừng)* | Hoàn thành chuyến tới điểm dừng đó + lựa chọn đúng sở thích thị trấn | Lv2: `+15% Coins` tuyến đó; Lv3: Mở khóa **Rare Postcard Variant** & NPC ghé ga; Lv4: Mở khóa **Express Contract**; Lv5 (*Mastered*): Thưởng **Golden Town Crest** (`+★3 Stamps` + huy hiệu Album). |

### 3.3 Công thức Tính toán Chuẩn (Cho CIPHER)
1. **Thời gian 1 chuyến khứ hồi (giây):**
   - `raw_sec = route.base_duration_sec / (loco.speed_mult * weather_speed_mod * grade_penalty)`
   - Trong đó:
     - `grade_penalty`: Nếu `route.required_grade > loco.grade_power`, tốc độ bị giảm còn `0.70` (hiển thị cảnh báo *"Steep grade! Upgrade loco power"* nhưng vẫn cho chạy, không chặn cứng).
     - `weather_speed_mod`: `Clear Sun = 1.00`, `Morning Mist = 0.95`, `Light Rain = 0.90`, `Heavy Snow = 0.85`.
     - Kẹp tối thiểu: `trip_duration_sec = max(18, round(raw_sec))` *(hoặc `8s` khi bật `Quick Preview QA` trong Settings)*.
   - **Thời gian lượt đi** = `50%` `trip_duration_sec` (tàu chạy từ `x_start` -> `x_outpost`), dừng bốc hàng `2s` tại `Destination Outpost`, **lượt về** = `50%` (chạy từ `x_outpost` -> `x_start`).
2. **Phần thưởng Coins mỗi chuyến:**
   - `base_yield = route.base_coins + sum(attached_car.coin_bonus_for(route.biome_tag))`
   - `rep_mult = 1.0 + 0.15 * max(0, town_rep_level - 1)` *(tối đa `1.60x` ở Lv5)*
   - `active_mult = 1.35` nếu là **Active Dispatch** có chọn đúng gói hàng/quà; `1.00` nếu **Auto-Dispatch**.
   - `coins_reward = round(base_yield * rep_mult * active_mult)`
3. **Thang kinh nghiệm Town Reputation (`Lv1 -> Lv5`):**
   - `Lv1 -> Lv2`: `60 XP` (~3 chuyến)
   - `Lv2 -> Lv3`: `150 XP` (~6–7 chuyến)
   - `Lv3 -> Lv4`: `300 XP` (~10–12 chuyến)
   - `Lv4 -> Lv5`: `500 XP` (~15–18 chuyến)
   - Mỗi chuyến Auto: `+15 XP`; Active: `+25 XP`; Event thành công: `+15 XP`.
4. **Đường cong Tiến trình (Pacing 15–30+ Giờ):**
   - **0–10 phút (Onboarding + Ch.1 Stop 1):** Mở `Clover Bakery`, mua toa thứ 2 (`Bakery Car`), kiếm ~`120 Coins` & `3 Stamps`.
   - **30–90 phút (Hoàn thành Ch.1):** Mở 3 điểm dừng Ch.1, lên `Depot Tier 2`, mở đầu máy thứ 2 (`Harbour Puffin`), bước sang **Ch.2**.
   - **2–4 giờ (Vertical Slice Ch.1–2):** Chinh phục đủ 6 điểm dừng Ch.1–2, nâng tối đa `4` toa, thử các nhánh Event & nhận ~`8–10` biến thể Bưu thiếp.
   - **15–30+ giờ (Full 1.0 Ch.1–5):** Đưa cả `15` thị trấn lên `Rep Lv5`, sở hữu đủ `4` Đầu máy Lv3, `6` Toa tàu, `14+` Diorama Props và trọn bộ `24+` Bưu thiếp trong Album.

---

## 4. Đội tàu: Đầu máy & Toa tàu (Locomotives & Carriages)

### 4.1 Bốn Đầu máy (4 Locomotives — Ch.1–2 triển khai 2 mẫu đầu)
Mỗi đầu máy có **3 cấp nâng cấp (`Lv1 -> Lv3`)** dùng `Coins`: mỗi cấp tăng `+12% speed_mult` và `+1 Grade Power` (từ Lv2).

| ID | Tên tiếng Anh | Phạm vi | Giá mở khóa | Chỉ số gốc (`Lv1`) | Hình ảnh & Hiệu ứng Desktop |
|---|---|---|---|---|---|
| `loco_kettle` | **Teapot Kettle 0-4-0** | **VS (Ch.1)** | Miễn phí *(Mặc định)* | `speed: 1.0x`, `grade: 1`, `max_cars: 2` | Thân xanh teal + ống khói đồng thau ấm áp; nhả khói tròn trắng nhịp nhàng. |
| `loco_puffin` | **Harbour Puffin 2-4-0** | **VS (Ch.2)** | `280 Coins` + `★ 4` | `speed: 1.25x`, `grade: 2`, `max_cars: 3` | Sơn xanh biển đậm + viền kem, đèn pha vàng chiếu sương mù, còi tàu trầm. |
| `loco_climber` | **Amber Climber 2-6-0** | Full (Ch.3) | `750 Coins` + `★ 10` | `speed: 1.35x`, `grade: 4`, `max_cars: 4` | Đầu máy leo dốc màu đỏ đồng + đầu bò gạt tuyết nhỏ, bánh xe nhiều trục, ống khói đôi. |
| `loco_starlight` | **Starlight Hudson 4-6-4** | Full (Ch.5) | `1,800 Coins` + `★ 20` | `speed: 1.60x`, `grade: 5`, `max_cars: 4` | Thân đen ánh sao viền vàng kim, đèn đầu máy tỏa quầng sáng ấm chạy đêm. |

> **Giới hạn số toa hiển thị trực quan:** `Depot Tier 1` hỗ trợ tối đa `2` toa trên đường ray; `Depot Tier 2` hỗ trợ `3` toa; `Depot Tier 3` hỗ trợ `4` toa (phải đồng thời thỏa mãn `loco.max_cars`).

### 4.2 Sáu Toa tàu (6 Carriages — Ch.1–2 triển khai 4 mẫu đầu)
Người chơi tự chọn thứ tự toa trong tab **`Trains`**, tất cả toa đã gắn **hiển thị nối đuôi theo đúng thứ tự** trên dải desktop!

| ID | Tên tiếng Anh | Phạm vi | Giá mở khóa | Hiệu ứng Gameplay & Tương tác Event | Ngoại hình Pixel |
|---|---|---|---|---|---|
| `car_mail` | **Postal Mail Van** | **VS (Ch.1)** | Miễn phí *(Mặc định)* | `+10 Coins/chuyến`; mở khóa tùy chọn *Express Mail* ở Event | Toa đỏ gạch có khe thư & logo phong bì vàng. |
| `car_bakery` | **Clover Bakery Car** | **VS (Ch.1)** | `140 Coins` | `+15 Coins/chuyến` (+`25` tại Ch.1); tỏa mùi bánh giải quyết event đói bụng/lạnh | Toa kem mái vòm có ô cửa sổ ấm sáng & ống khói bánh nhỏ. |
| `car_tea` | **Chamomile Tea Lounge** | **VS (Ch.2)** | `240 Coins` + `★ 2` | `+20% Rep XP` mỗi chuyến; thưởng `+1 Stamp` khi gặp NPC rét/mưa | Toa gỗ xanh rêu có cửa kính nhìn thấy bàn trà ấm bên trong. |
| `car_freight` | **Harbour Freight Flatbed** | **VS (Ch.2)** | `360 Coins` + `★ 3` | `+25 Coins/chuyến` (+`40` tại Ch.2–3); chở gỗ/bột/dầu đèn | Toa sàn gỗ thấp chở thùng hàng, bao bột & dây thừng (đổi hàng theo tuyến). |
| `car_greenhouse` | **Botanical Greenhouse** | Full (Ch.3) | `620 Coins` + `★ 6` | `+30 Coins` + tăng `+15%` tỉ lệ xuất hiện Event hiếm & hoa nở dọc ray | Toa mái kính trong suốt chứa chậu cây xanh & hoa phát sáng nhẹ. |
| `car_caboose` | **Observation Caboose** | Full (Ch.4) | `950 Coins` + `★ 10` | `+1 ★ Stamp` mỗi 4 chuyến Auto; mở khóa ảnh bưu thiếp góc toàn cảnh | Toa đuôi tàu có ban công đèn lồng đỏ & Pip nhỏ đứng ngắm cảnh khi tàu về. |

---

## 5. Bản đồ 5 Chương & 12+ Trackside Events

### 5.1 Chi tiết Chương 1 & Chương 2 (Phạm vi Vertical Slice v0.2)

#### Chương 1 — `Clover Valley Line` *(Free Demo + Vertical Slice)*
- **Bầu không khí:** Đồng cỏ xanh dịu, hàng rào gỗ, cầu đá nhỏ; thời tiết luân chuyển `Morning Mist` <-> `Clear Sun`.
- **NPC chủ chốt:** **Baker Rabbit** (*tiệm bánh Clover Bakery*).

| Stop ID | Tên Điểm dừng | Mở khóa | Thời gian gốc | Thưởng gốc | Quà / Hàng Active Dispatch | Outpost Facade (Cạnh phải) | Bưu thiếp & Biến thể |
|---|---|---|---|---|---|---|---|
| `ch1_bakery` | **Clover Bakery** | Mặc định | `30s` | `20 Coins`, `★1` (lần đầu + Active) | `Warm Tea` vs `Blue Ribbon` | Quầy bánh mì mái ngói xanh | `Before Sunrise` *(2 biến thể: Góc trà / Dải nơ)* |
| `ch1_mill` | **Old Windmill** | `Rep Lv2` ở Bakery + `★2` | `45s` | `32 Coins`, `★1` | `Stone-Ground Flour` vs `Cinnamon Bundle` | Cối xay gió quay cánh trên đồi | `Flour & Dawn` *(2 biến thể)* |
| `ch1_bridge` | **Sunlit Viaduct** | `Rep Lv2` ở Mill + `★3` | `60s` | `45 Coins`, `★2` | `Honey Brioche` vs `Postmaster Seal` | Đầu cầu đá vòm ánh nắng | `The Morning Table` *(3 biến thể tổng hợp Ch.1)* |

#### Chương 2 — `Misty Pine & Harbour` *(Vertical Slice)*
- **Bầu không khí:** Rừng thông sương mù chuyển sang bến cảng gỗ & sóng biển lăn tăn; thời tiết `Morning Mist` & `Light Rain`.
- **NPC chủ chốt:** **Pier-Keeper Gull** & **Captain Barnaby** (hoặc **Night-Gardener Mole** ở ngã rẽ hầm ven đồi).

| Stop ID | Tên Điểm dừng | Mở khóa | Thời gian gốc | Thưởng gốc | Quà / Hàng Active Dispatch | Outpost Facade (Cạnh phải) | Bưu thiếp & Biến thể |
|---|---|---|---|---|---|---|---|
| `ch2_pine` | **Pinewood Halt** | Hoàn thành `Sunlit Viaduct` + `★4` | `75s` | `58 Coins`, `★2` | `Dry Kindling` vs `Pine Resin Lantern` | Trạm gỗ giữa rừng thông sương | `Mist Over the Pines` *(2 biến thể)* |
| `ch2_cove` | **Gull Cove Pier** | `Rep Lv2` ở Pinewood + `★5` | `90s` | `75 Coins`, `★2` | `Dry Flour Sack` vs `Hot Chowder Flask` | Bến tàu gỗ + thuyền nhỏ bập bềnh | `Rain Over Gull Cove` *(2 biến thể)* |
| `ch2_lighthouse` | **Lighthouse Pier** | `Rep Lv2` ở Gull Cove + `★6` | `105s` | `95 Coins`, `★3` | `Spare Brass Wick` vs `Star Chart Mail` | Ngọn hải đăng chớp đèn vàng ấm | `Beacon in the Squall` *(2 biến thể)* |

### 5.2 Ma trận Chương 3–5 (Phạm vi Full Release v1.0)
Tổng toàn game đạt **15 điểm dừng** across **5 chương**:

| Chương | Tên vùng & Biome | 3 Điểm dừng (Stops) | Thời tiết & Chu kỳ mới | Cơ chế cốt lõi bổ sung |
|---|---|---|---|---|
| **Ch. 3** | **Amber Maple Mountain** *(Đèo lá phong)* | 1. `Maple Crossing`<br>2. `Mossy Hill Tunnel`<br>3. `Tea Summit Pavilion` | Lá phong rơi (`Autumn Breeze`) + Chiều tà vàng | Yêu cầu `Grade Power >= 3` để không bị giảm tốc; nâng cấp đèn đầu máy soi trong hầm tối. |
| **Ch. 4** | **Lantern Canal Night Line** *(Kênh đèn lồng đêm)* | 1. `Willow Wharf`<br>2. `Paper Lantern Market`<br>3. `Old Clocktower Quay` | **Night Cycle** + Đom đóm & Đèn lồng phản chiếu | Hợp đồng giao đêm khẩn cấp (*Midnight Express Contracts*) trả gấp đôi Stamps nếu hoàn thành trong khung giờ hẹn. |
| **Ch. 5** | **Frostpeak Starlight Express** *(Đỉnh tuyết & Đài thiên văn)* | 1. `Pinecrest Lodge`<br>2. `Hot Spring Inn`<br>3. `Northern Observatory` | **Light Snow** + Ánh cực quang nhẹ | Yêu cầu Consist 4 toa hạng nặng (`Grade Power 5`); mở khóa Lễ hội Thư Mùa Đông & **Endless Mastery Contracts**. |

### 5.3 Thiết kế 12 Trackside Events (Sự kiện Ngẫu nhiên & Phân nhánh)
- **Cơ chế chung:** Khi tàu chạy qua `35%–70%` quãng đường (tối đa `1` event mỗi chuyến, cooldown `60s`), `TrackEventPill` (`"Track Event!"` hoặc nhãn ngắn đặc trưng) hiện phía trên đoàn tàu trong **`18 giây`**.
  - **Nếu bỏ qua:** Hết `18s` tự biến mất, ghi nhận *"Pip handled it quietly"* -> nhận phần thưởng chuẩn của chuyến (không phạt).
  - **Nếu bấm:** Mở nhanh thẻ sự kiện trong `Control Drawer` (tạm giữ đếm ngược sự kiện, không làm lỗi tàu chạy), cho 2 lựa chọn rõ ràng:

| ID | Tên Sự kiện (EN) | Điều kiện | Tương tác & 2 Lựa chọn | Thưởng khi tương tác |
|---|---|---|---|---|
| `evt_fog_signal` | **Signal Through the Fog** | Ch.1–2, `Mist` | **A:** *Hold to Sound Foghorn* (canh vùng xanh 1.2s)<br>**B:** *Crawl Slowly Through* | **A:** `+★1 Stamp, +20 Coins, +15 Rep`<br>**B:** `+10 Coins, +10 Rep` |
| `evt_lost_hat` | **Gull's Windblown Cap** | Ch.2, `Rain/Wind` | **A:** *Catch the Cap with Mail Hook*<br>**B:** *Lend Pip's Spare Scarf* | **A:** `+★1 Stamp, +15 Rep`<br>**B:** `+★1 Stamp` + Mở khóa hội thoại Gull tại ga |
| `evt_bakery_rush` | **Morning Rush Crate** | Ch.1, có `car_bakery` | **A:** *Fire Up Bakery Oven* *(cần Bakery Car)*<br>**B:** *Pack Extra Flour* | **A:** `+35 Coins, +★1 Stamp`<br>**B:** `+20 Coins` |
| `evt_sleepy_mole` | **Lantern for Mole** | Ch.1–3, `Mist/Night` | **A:** *Flash Train Headlamp*<br>**B:** *Share Warm Tea* *(bonus nếu có Tea Lounge)* | **A:** `+15 Rep, +15 Coins`<br>**B:** `+★2 Stamps` (nếu có Tea Lounge) |
| `evt_stray_kittens` | **Kittens on the Ties** | Ch.1–2, `Sun/Mist` | **A:** *Toss Dried Fish Treat*<br>**B:** *Ring Soft Brass Bell* | **A:** `+★1 Stamp` + Kittens vẫy đuôi trên postcard<br>**B:** `+20 Coins, +10 Rep` |
| `evt_soaked_parcel` | **Rain-Soaked Parcel** | Ch.2–4, `Rain` | **A:** *Wrap in Waxed Cloth*<br>**B:** *Dry by Boiler Steam* | **A:** `+25 Coins, +★1 Stamp`<br>**B:** `+15 Coins, +15 Rep` |
| `evt_lighthouse_beam` | **Dim Harbour Beacon** | Ch.2 (`Lighthouse`) | **A:** *Deliver Brass Wick Early*<br>**B:** *Signal Morse from Cab* | **A:** `+★2 Stamps`<br>**B:** `+30 Coins, +15 Rep` |
| `evt_broken_rail` | **Loose Track Bolt** | Bất kỳ | **A:** *Stop & Tighten Bolt* *(+5s chuyến)*<br>**B:** *Flag Maintenance Crew* | **A:** `+★1 Stamp, +25 Coins`<br>**B:** `+15 Coins, +10 Rep` |
| `evt_maple_gust` | **Maple Leaf Drift** | Full Ch.3 | **A:** *Sweep with Steam Jet*<br>**B:** *Press Leaf into Postcard* | **A:** `+30 Coins`<br>**B:** `+★1 Stamp` + Biến thể Lá phong trong Album |
| `evt_firefly_escort` | **Firefly Escort** | Full Ch.4 (`Night`) | **A:** *Dim Cab Lamps to Follow*<br>**B:** *Catch One in Glass Jar* | **A:** `+★2 Stamps, +25 Rep`<br>**B:** `+45 Coins` |
| `evt_snow_drift` | **Powder Snowbank** | Full Ch.5 (`Snow`) | **A:** *Full Steam Ram!* *(Grade ≥ 4)*<br>**B:** *Shovel with Pip* | **A:** `+60 Coins, +★1 Stamp`<br>**B:** `+★2 Stamps` |
| `evt_express_wax` | **Royal Wax Seal** | Hợp đồng khẩn cấp | **A:** *Stamp Express Seal (Tap 3x)*<br>**B:** *Standard Postmark* | **A:** `+★2 Stamps, +40 Coins`<br>**B:** `+15 Coins` |

---

## 6. Sân ga Diorama, Thời tiết, NPC & Productivity Companion

### 6.1 Nâng cấp Nhà ga & 14 Vật phẩm Diorama (Không có đồ vẽ sẵn trên nền trống)
- **Home Depot Upgrades:**
  - `Tier 1 (Mặc định)`: Mái hiên gỗ xanh teal đơn giản (`2` toa tàu, `3` slot trang trí mở).
  - `Tier 2 (350 Coins + ★5)`: Mở rộng thêm gác mái + đồng hồ ga (`3` toa tàu, `6` slot trang trí Home Depot).
  - `Tier 3 (1,100 Coins + ★14)`: Nhà ga gạch ấm hai tầng + đèn lồng vòm (`4` toa tàu, mở khóa tất cả slot + hiệu ứng khói ống lò sưởi).

- **14 Diorama Props (8 món triển khai trước trong Vertical Slice Ch.1–2):**

| ID | Tên Prop (EN) | Phạm vi | Vị trí (Slot) | Giá mở khóa | Hiệu ứng trên Desktop |
|---|---|---|---|---|---|
| `prop_teapot` | **Steaming Teapot** | **VS** | `depot_bench_left` | Thưởng Ch.1 / `60 Coins` | Bốc khói trắng mảnh nhẹ trên mặt ghế. |
| `prop_bunting` | **Festive Bunting** | **VS** | `depot_roof_eaves` | Thưởng Ch.1 / `60 Coins` | Dây cờ màu đung đưa nhẹ dưới mái hiên. |
| `prop_loaf` | **Fresh Clover Loaf** | **VS** | `depot_bench_right` | Thưởng Ch.1 / `80 Coins` | Ổ bánh mì vàng ươm trên ghế gỗ. |
| `prop_driftwood_sign` | **Gull Cove Signpost** | **VS** | `depot_post_hook` | Thưởng Ch.2 / `★2` | Biển gỗ chỉ đường hướng cảng biển. |
| `prop_clover_pot` | **Four-Leaf Clover Pot** | **VS** | `depot_platform_edge` | `120 Coins` | Chậu cỏ ba lá rung nhẹ; `+5% Coins` thụ động. |
| `prop_rain_umbrella` | **Yellow Umbrella Stand** | **VS** | `depot_door_side` | `140 Coins` + `★1` | Ô vàng dựng cạnh cửa; Pip đội nón mưa khi trời mưa. |
| `prop_milepost_lantern` | **Warm Track Lantern** | **VS** | `track_slot_1` | `180 Coins` + `★2` | Đèn đường vàng hắt sáng nhẹ xuống thanh ray. |
| `prop_windmill_mini` | **Mini Weathervane** | **VS** | `track_slot_2` | `220 Coins` + `★2` | Chong chóng gió quay theo tốc độ thời tiết. |
| `prop_flower_box` | **Lavender Planter** | Full | `track_slot_3` | `300 Coins` | Thu hút bướm/đom đóm nhỏ quanh đường ray. |
| `prop_cat_cushion` | **Sunbeam Cat Cushion** | Full | `depot_bench_left` | `★4` | Pip cuộn tròn ngủ trưa trên nệm khi rảnh. |
| `prop_bell_arch` | **Brass Station Bell** | Full | `track_slot_4` | `450 Coins` + `★4` | Chuông rung nhẹ khi tàu vào ga. |
| `prop_clock_post` | **Clocktower Pillar** | Full | `track_slot_5` | `600 Coins` + `★6` | Đồng hồ chỉ đúng giờ hệ thống của người chơi! |
| `prop_lighthouse_model` | **Beacon Miniature** | Full | `outpost_accent_1` | `Rep Lv5 Ch.2` | Đèn hải đăng tí hon xoay sáng ở ga đích. |
| `prop_snow_globe` | **Starlight Snowman** | Full | `outpost_accent_2` | `Ch.5` | Người tuyết đội mũ bưu tá vẫy tay mùa đông. |

### 6.2 Thời tiết & Chu kỳ Ngày/Đêm
- **4 Thời tiết:** `Clear Sun` (bụi nắng vàng nhẹ), `Morning Mist` (sương mỏng trôi ngang `y: 48..104`), `Light Rain` (hạt mưa pixel xiên `y: 0..124`, gợn nước nhỏ trên mái hiên), `Starry Snow / Fireflies` (bông tuyết rơi chậm hoặc đom đóm lượn ban đêm).
- **Chu kỳ Ngày / Chiều tà / Đêm:**
  - Chế độ `Sync with PC Clock` (Sáng `06:00–16:59`, Chiều tà `17:00–19:29`, Đêm `19:30–05:59`) hoặc chọn tay cố định (`Always Dawn / Dusk / Night`).
  - Dùng bảng tint nhẹ (`Day: neutral`, `Dusk: warm amber`, `Night: deep indigo + bật sáng đèn cửa sổ ga & đèn đầu máy`) — **tuyệt đối không phủ nền mờ lên khoảng trời trong suốt**.

### 6.3 Bốn NPC Ghé thăm Sân ga (4 Visiting NPCs)
1. **Baker Rabbit** *(Thỏ làm bánh — mở từ Ch.1)*: Mang giỏ bánh mới đứng bên ghế ở `Home Depot` (`x: 96, y: 104`), tặng `+10 Coins` mỗi lần người chơi mở mail khi cậu ghé.
2. **Pier-Keeper Gull** *(Hải âu giữ bến — mở từ Ch.2)*: Đậu trên cột biển hiệu hoặc lan can bến (`x: 248`), thỉnh thoảng nhặt vỏ sò mang về (`+1 ★ Stamp` hiếm).
3. **Night-Gardener Mole** *(Chuột chũi vườn đêm — mở từ Ch.2/3)*: Xuất hiện lúc chạng vạng/tối với đèn lồng đội đầu, mang hạt giống hoa phát sáng.
4. **Master Clockmaker Barnaby** *(Cú thợ đồng hồ — mở từ Ch.4)*: Ghé kiểm tra đúng giờ của các chuyến `Express Focus Run` và `Midnight Contracts`.

### 6.4 Productivity Companion: Focus Express Run & Audio Mixer
- **Focus Express Run:**
  - Chọn mốc thời gian: **`15m`**, **`25m`** *(mặc định)*, **`45m`**, **`60m`**.
  - Khi bấm **`Start Express Run`**: Đầu máy chạy hành trình tốc hành liên tục xuyên desktop (mỗi vòng qua màn hình mất ~25s êm dịu, không hộp thoại, không pop-up).
  - Hoàn thành 100%: Tạo **Focus Crate** tại `Mailbox` / `DepotPill` (`"Claim Crate!"`, không tự bật cửa sổ). Mở hộp nhận **`+40–120 Coins`** và **`+1–3 ★ Stamps`** tỷ lệ theo thời lượng.
  - Bấm `Cancel Early`: Dừng an toàn không phạt; nếu đã qua 50% thời lượng vẫn nhận phần nhỏ Coins theo phút.
- **Audio Mixer (4 kênh độc lập):**
  1. `Train Chug & Rails` (tiếng xình xịch êm & ray sắt)
  2. `Station Rain & Wind` (tiếng mưa rơi mái hiên / gió thông)
  3. `Cozy Depot Ambience` (tiếng ấm trà sôi nhẹ / tiệm bánh)
  4. `Soft Lo-Fi Chimes` (giai điệu lo-fi nhẹ nhàng không lời)
  - Mỗi kênh có thanh trượt `0–100%` + nút `Mute All` nhanh trên header/tray. **Lần mở game đầu tiên: `master_muted = true` (`Sound: Muted`).**

---

## 7. Giao diện Control Drawer (7 Tab), Onboarding 90s & Copy Budget

### 7.1 Khung cửa sổ `Control Drawer`
- **Kích thước:** `680 × 460` px chuẩn (tối thiểu `580 × 400` px), cửa sổ OS riêng biệt có thanh tiêu đề, neo phía trên sân ga hoặc ở giữa màn hình.
- **Header chung (`52 px`):** `[Logo & Pip's Desk Railway]` | **`🪙 240 Coins`** | **`★ 6 Stamps`** | **`Focus: Off`** | `[Mute Toggle]`
- **Thanh 7 Tab bên trái (`132 px` rộng) hoặc trên cùng:** `Routes` · `Trains` · `Mail & Events` · `Decor` · `Album` · `Focus & Audio` · `Settings`
- **Điều hướng phím:** `Tab` / `Shift+Tab`, `1–7` nhảy nhanh giữa 7 tab, `Arrow` chọn thẻ, `Enter`/`Space` xác nhận, `Esc` thu gọn cửa sổ trả focus về app làm việc.

#### Wireframe rút gọn 7 Tab
1. **Tab 1 — `Routes` (Bản đồ tuyến & Điều phối):**
   - Cột trái: Danh sách Chương (`Ch.1 Clover Valley`, `Ch.2 Misty Harbour`, `Ch.3–5 Locked/Coming`) + các điểm dừng kèm thanh `Rep Lv1–5`.
   - Cột phải: Thông tin điểm dừng đang chọn, **Auto-Dispatch Switch** (`[x] Auto-Dispatch Loop`), chọn gói hàng/quà **Active Dispatch** (2 thẻ radio), và nút lớn **`Dispatch Train`** (tự đóng Drawer sau 0.4s khi bấm!).
2. **Tab 2 — `Trains` (Đội tàu & Nâng cấp):**
   - Phần trên: Xem trước **Consist Preview** trực quan (Đầu máy + 1..4 Toa nối liền).
   - Phần giữa: Thẻ chọn & nâng cấp **Locomotives (`Lv1–3`)**.
   - Phần dưới: Lưới chọn/sắp xếp thứ tự **Carriages** (`Slot 1..4`) và nút mua toa mới.
3. **Tab 3 — `Mail & Events` (Hộp thư, Sự kiện & Hợp đồng):**
   - Hiển thị lá thư đến từ điểm dừng, **Thẻ Event giữa chuyến** (khi bấm từ `Track Event!`), hoặc **Bưu thiếp mới về** kèm nút **`Accept & Claim`**.
   - Khối dưới: **Active Dispatch Contracts (3 ô)** hiển thị tiến độ (`2/3 trips`) và nút nhận thưởng.
4. **Tab 4 — `Decor` (Trang trí Sân ga):**
   - Thẻ nâng cấp **Willowbrook Depot Tier 1 -> 3**.
   - Lưới chọn Slot (`Bench Left`, `Bench Right`, `Roof Eaves`, `Post Hook`, `Platform Edge`, `Door Side`, `Track 1–5`, `Outpost`) và bật/tắt/mua `Diorama Props`.
5. **Tab 5 — `Album` (Bộ sưu tập Bưu thiếp & Từ điển):**
   - Lưới thẻ bưu thiếp (`392 × 160` px khi bấm phóng to), huy hiệu số biến thể đã mở (`2/2 Variants Unlocked`), và tab phụ **Field Guide** (thông tin 4 Đầu máy, 6 Toa, 4 NPC).
6. **Tab 6 — `Focus & Audio`:**
   - Bộ chọn **`15m / 25m / 45m / 60m`**, nút **`Start Express Run`** / **`Cancel`**, thanh tiến trình Focus Crate.
   - 4 thanh trượt **Audio Mixer** (`0–100%`) + nút **`Mute All`**.
7. **Tab 7 — `Settings`:**
   - `Layout Preset`: `Full Width (Auto)` / `Wide (1360x136)` / `Compact (720x120)`
   - `Monitor` & `Anchor` (cho Wide/Compact)
   - `Weather & Time`: `Sync with PC Clock` / chọn thủ công
   - `Desktop Behavior`: `Click-Through Mode`, `Auto-Hide on Fullscreen`, `Clickable Moving Train`, `Reduce Motion`
   - `QA / Demo`: `Quick Preview (8s trips)` + `Reset Save Data` (có xác nhận 2 bước).

### 7.2 Luồng Onboarding 90 Giây Đầu Tiên
| Mốc thời gian | Trạng thái & Hành động | Kết quả người chơi thấy |
|---|---|---|
| **0–15s** | Khởi động lần đầu trên `WorkAreaWidth × 136`. Đường ray trống trải dài hết màn hình. Một phong bì từ **Baker Rabbit** rơi xuống, Pip đẩy vào hộp thư, pill **`New Mail!`** hiện lên. | Nhận biết ngay không gian đường ray toàn cảnh & điểm bấm duy nhất không làm phiền. |
| **15–35s** | Bấm `New Mail!` -> Drawer mở ở `Mail & Events` với hướng dẫn 1 dòng: *"Pick a gift and send Pip's first train across your desk!"* Người chơi chọn `Warm Tea` hoặc `Blue Ribbon` và bấm **`Dispatch Train`**. | Drawer tự ẩn để trả lại màn hình làm việc; Pip đóng dấu, vẫy cờ, đoàn tàu nhả khói chạy suốt chiều ngang màn hình tới `Clover Bakery` bên phải. |
| **35–65s** | Giữa đường (`~16s`), `Track Event!` hiện nhẹ phía trên tàu (*Signal Through the Fog* hoặc *Stray Kittens*). Bấm để tương tác nhanh (hoặc bỏ qua vẫn an toàn). | Hiểu được cơ chế Dual-Tempo: rảnh thì bấm tương tác kiếm Stamps, bận thì cứ làm việc. |
| **65–90s** | Tàu về ga bên trái (`Postcard!`). Mở nhận Bưu thiếp #1 (`Before Sunrise`) + `Steaming Teapot` / `Bunting Flags` + `★2 Stamps` + hướng dẫn bật **`Auto-Dispatch: On`** để tàu tự chạy kiếm Coins trong nền. | Hiểu trọn vẹn vòng lặp thương mại: Idle chạy nền + Trang trí ga + Mở khóa Tuyến/Toa tàu. |

### 7.3 Bảng Giới hạn Ký tự Tiếng Anh (English Copy Budget)
Toàn bộ UI dùng font pixel/sans sắc nét ở `100%–200%` DPI, **không tràn hộp, không cắt chữ `...` ngoài ý muốn**:

| Vị trí UI | Chuỗi mẫu chuẩn (English) | Giới hạn ký tự |
|---|---|---|
| `DepotPill` / `TrackEventPill` | `New Mail!` · `Postcard!` · `Claim Crate!` · `Track Event!` | `≤ 14` ký tự *(1 dòng)* |
| 7 Tab Header | `Routes`, `Trains`, `Mail`, `Decor`, `Album`, `Focus`, `Settings` | `≤ 10` ký tự / tab |
| Tiêu đề Route Card | `Clover Bakery · 30s` | `≤ 26` ký tự |
| Tên Đầu máy / Toa tàu | `Teapot Kettle 0-4-0`, `Clover Bakery Car` | `≤ 24` ký tự |
| Mô tả ngắn thẻ quà / toa | `Warm spice & +15 Coins on Ch.1 runs` | `≤ 44` ký tự *(1–2 dòng)* |
| Nội dung thư mở đầu | `"The dawn mist reached our ovens early. Could Pip send something warm?"` | `≤ 115` ký tự *(2–3 dòng)* |
| Thẻ Trackside Event (Title + Prompt) | `Title ≤ 26`, `Prompt ≤ 120`, `Button ≤ 24` | Cố định trong modal `360px` |
| Lời hồi âm Postcard | `"We tied your blue ribbon above the bread counter. Neighbors loved it!"` | `≤ 140` ký tự *(3 dòng)* |
| Nút hành động chính | `Dispatch Train` · `Accept & Claim` · `Start Express Run` | `≤ 20` ký tự *(1 dòng)* |
| Thông báo lỗi khôi phục save | `"Save file could not be read. Restored from your latest backup."` | `≤ 90` ký tự |

---

## 8. Kiến trúc Lưu trữ `save_v2.json` & Migration từ `save_v1.json`

### 8.1 Quy tắc Lưu Nguyên tử & Đồng bộ Thời gian
- Đường dẫn chính: `user://save_v2.json` + bản sao dự phòng `user://save_v2.bak.json`.
- Mọi thao tác ghi đều ghi vào `user://save_v2.tmp`, `flush()`, rồi thay thế `save_v2.json` (và copy thành `.bak.json` sau khi xác thực JSON hợp lệ).
- **Idempotency:** Mọi yêu cầu nhận thưởng (`active_trip.claimed`, `focus_run.crate_ready`, `contract.claimed`) phải kiểm tra cờ `== false` và cập nhật tiền/tem/bưu thiếp trong **1 lần ghi nguyên tử duy nhất**.
- **Resume giữa chuyến:** Nếu đóng app khi `IN_TRANSIT`, tính `remaining = arrives_at_utc - now_utc`. Khi `now_utc >= arrives_at_utc`, nếu `auto_dispatch == true` thì tự hoàn tất **tối đa 1 chuyến đang chạy** (không cộng dồn offline vô hạn để giữ nhịp desktop companion, hoặc ghi nhận phần thưởng của chuyến đã khởi hành đó + sẵn sàng cho chuyến tiếp theo).

### 8.2 Schema `user://save_v2.json`
```json
{
  "save_version": 2,
  "onboarding_completed": false,
  "economy": {
    "coins": 0,
    "stamps": 0,
    "total_trips": 0
  },
  "depot": {
    "tier": 1,
    "unlocked_props": [],
    "placed_props": {
      "depot_bench_left": null,
      "depot_bench_right": null,
      "depot_roof_eaves": null,
      "depot_post_hook": null,
      "depot_platform_edge": null,
      "depot_door_side": null,
      "track_slot_1": null,
      "track_slot_2": null
    }
  },
  "fleet": {
    "active_loco_id": "loco_kettle",
    "unlocked_locos": {
      "loco_kettle": { "level": 1 }
    },
    "active_cars": ["car_mail"],
    "unlocked_cars": ["car_mail"]
  },
  "world": {
    "unlocked_chapters": [1],
    "unlocked_routes": ["ch1_bakery"],
    "route_reputation": {
      "ch1_bakery": { "level": 1, "xp": 0 }
    },
    "active_route_id": "ch1_bakery",
    "auto_dispatch": false
  },
  "active_trip": {
    "trip_id": "",
    "route_id": "ch1_bakery",
    "mode": "IDLE_MAIL",
    "is_active_dispatch": true,
    "gift_id": "",
    "departed_at_utc": 0,
    "arrives_at_utc": 0,
    "duration_sec": 30,
    "event_id": "",
    "event_triggered": false,
    "event_resolved": false,
    "event_choice": "",
    "claimed": false
  },
  "contracts": [
    { "id": "c_ch1_01", "progress": 0, "target": 3, "claimed": false }
  ],
  "album": {
    "postcards": {
      "before_sunrise": { "unlocked": false, "variants": [] }
    }
  },
  "focus": {
    "active": false,
    "duration_min": 25,
    "started_at_utc": 0,
    "ends_at_utc": 0,
    "crate_ready": false
  },
  "audio": {
    "master_muted": true,
    "chug_vol": 0.70,
    "rain_vol": 0.60,
    "ambience_vol": 0.55,
    "lofi_vol": 0.50
  },
  "settings": {
    "layout_preset": "full_width",
    "anchor": "bottom_center",
    "monitor_index": 0,
    "weather_mode": "auto",
    "day_night_mode": "auto",
    "click_through": false,
    "station_hidden": false,
    "auto_hide_fullscreen": true,
    "train_clickable": false,
    "reduce_motion": false,
    "quick_preview_8s": false
  }
}
```

### 8.3 Quy tắc Migration tự động từ `save_v1.json`
Khi khởi động nếu chưa có `save_v2.json` nhưng tồn tại `user://save_v1.json`:
1. Đọc `save_v1.json` (hoặc `save_v1.bak.json` nếu lỗi), giữ nguyên bản gốc không xóa ngay.
2. Ánh xạ:
   - `stamps` -> `economy.stamps` (tặng thêm `+40 Coins` khởi đầu nếu đã có `stamps > 0`).
   - `album.*` -> `album.postcards.*` (giữ nguyên các biến thể `before_sunrise` đã mở).
   - `unlocked_decor` & `placed_decor` -> `depot.unlocked_props` & `depot.placed_props` theo bảng map (`bench_left -> depot_bench_left`, `roof_eaves -> depot_roof_eaves`, `bench_right -> depot_bench_right`, `post_hook -> depot_post_hook`, `platform_edge -> depot_platform_edge`).
   - `settings` (`reduce_motion`, `click_through`, `station_hidden`, `monitor_index`, `quick_preview_8s`) -> `settings.*` tương ứng; giữ `audio.master_muted = !v1.sound_enabled`.
3. Lưu thành `save_v2.json` nguyên tử.

---

## 9. Bảng Bàn giao Đội ngũ & Tiêu chí Nghiệm thu

### 9.1 Bảng Asset List cho PIXEL (`T2-PIXEL`)
- **Quy chuẩn chung:** PNG trong suốt, lọc `Nearest` (không làm mờ cạnh), viền ngoài mận sẫm `#3B2330` kết hợp pixel bắt sáng cạnh trên (`#FFF8EB` / `#E07662` / `#D9A05B`) để đọc rõ trên cả nền trắng lẫn VS Code tối.

| Nhóm Asset | Danh sách & Kích thước (Vertical Slice v0.2) | Mở rộng Full 1.0 |
|---|---|---|
| **Mascot & NPC (`32×32`)** | **Pip Option A** (`idle`, `walk`, `stamp`, `wave`, `ear_perk`, `nap`, `raincoat`), **Baker Rabbit**, **Pier-Keeper Gull**, **Night-Gardener Mole** | **Clockmaker Barnaby** + animation lễ hội |
| **Home Depot (`136 px` strip)** | Depot **Tier 1** (`136×78`) + **Tier 2**, Bench trống (`36×16`), Mailbox 3 trạng thái (`28×34`), Notice Board (`38×44`), Signal Tower (`24×52`) | Depot **Tier 3** (`136×88`), đồng hồ động |
| **Scenic Track Tiles (`160×136`)** | 4 segment Ch.1 (Meadow Fence, Wildflowers, Stone Arch, Creek Bridge) + 4 segment Ch.2 (Pine Forest, Coastal Cliff, Harbour Pilings, Fog Lamp) | Segment Ch.3 (Maple/Tunnel), Ch.4 (Canal), Ch.5 (Snow) |
| **Destination Outposts (`260×136`)** | `Clover Bakery Stall`, `Old Windmill`, `Sunlit Viaduct`, `Pinewood Halt`, `Gull Cove Pier`, `Lighthouse Pier` | 9 Outpost còn lại của Ch.3–5 |
| **Train Consist** | 2 Đầu máy (`loco_kettle`, `loco_puffin` — `56×36`, tách bánh quay & khói) + 4 Toa (`car_mail`, `car_bakery`, `car_tea`, `car_freight` — `42×26`) | 2 Đầu máy (`climber`, `starlight`) + 2 Toa (`greenhouse`, `caboose`) |
| **Decor, Weather & Postcards** | 8 Diorama Props (mục 6.1), lớp Mưa/Sương/Nắng (`y < 128`), 6 khung Postcard (`392×160`) kèm lớp biến thể | 6 Props còn lại, Tuyết/Đom đóm, 18 Postcards còn lại |

### 9.2 Bảng Copy List cho MUSE (`T3-MUSE`)
1. **Onboarding & UI Chrome:** Toàn bộ nhãn 7 tab, tooltips, Tray Menu, Focus Express strings, thông báo lỗi save.
2. **Routes & Contracts (Ch.1–2):** Mô tả 6 điểm dừng, 12 lựa chọn quà/hàng hóa, 6 Dispatch Contracts, tiểu sử ngắn 2 Đầu máy & 4 Toa tàu.
3. **8+ Trackside Events (Ch.1–2):** Tiêu đề, lời dẫn bối cảnh, 2 nhãn nút hành động, kết quả tương tác và dòng nhật ký *auto-resolve* khi người chơi bận.
4. **6+ Postcards & Variants (12+ đoạn hồi âm):** Mỗi điểm dừng tối thiểu 2 biến thể hồi âm phản ánh lựa chọn quà/sự kiện của người chơi, giọng văn *warm, cozy, witty*.
5. **NPC Quips:** 12 câu thoại ngắn (`≤ 80` ký tự) cho Baker Rabbit, Gull và Mole.

### 9.3 Tiêu chí Nghiệm thu Chính thức (SENTINEL & Wave 1/2/3)
1. **Panoramic & Windows Compliance (ORION + SENTINEL):**
   - `StationOverlay` trải đúng `WorkAreaWidth × 136` (và chuyển mượt giữa `Full Width`, `1360×136`, `720×120`), vùng `Y_safe` (`8 px` đáy) không vẽ đè và xuyên chuột 100%.
   - Gõ văn bản và kéo chọn vùng trong app nền ngay trên vùng `Center Scenic Railway` khi tàu đang chạy xuyên màn hình -> **0 mất ký tự, 0 cướp focus, >85% diện tích xuyên chuột**.
   - Fullscreen video/game tự ẩn overlay (`0` draw calls) và khôi phục đúng trạng thái khi thoát; rút/cắm màn phụ không làm kẹt hay mất tàu.
2. **Commercial Core Loop (CIPHER + SENTINEL):**
   - Hoàn thành luồng 90s đầu tiên bằng tiếng Anh tự nhiên; bật `Auto-Dispatch` thấy tàu tự chạy nhiều vòng và cộng `Coins` + `Rep XP`.
   - Ghép 1 Đầu máy + tối đa 4 Toa tàu trong tab `Trains` thấy đúng số lượng và thứ tự toa nối đuôi chạy ngang desktop.
   - Bỏ qua `TrackEventPill` (`18s`) không bị phạt hay kẹt; bấm vào chọn nhánh cho thưởng `Stamps` và biến thể `Postcard`.
   - `Focus Express Run` và `Audio Mixer` (mặc định muted) hoạt động đúng, `save_v2.json` ghi nguyên tử không nhân đôi thưởng khi tắt đột ngột, và migrate thành công từ `save_v1.json`.
