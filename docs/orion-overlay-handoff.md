# Pip’s Desk Railway · Ghép lớp Windows & Khung Toàn cảnh (v2.0)

Phiên bản nâng cấp từ nhánh nền `milestone-1` (`bdad035`), chuẩn hóa theo `docs/commercial-gdd-v2.md` và `docs/technical-architecture-v2.md` trên Godot **4.7.2-stable** (Windows x64).

## Kiến trúc Khung Toàn cảnh (`T1-ORION`)

1. **Ba Preset kích thước trong `scripts/station_layout.gd`:**
   - `Preset.FULL_WIDTH` *(Mặc định)*: `WorkAreaWidth × 136` (logical `W = clamp(round(work.w / scale), 1024, 3840)`), `Y_floor = 104`, vùng đệm taskbar `y = 128..135` (`8 px`).
   - `Preset.WIDE_1360`: `1360 × 136`, `Y_floor = 104`, `Y_safe = 128..135`.
   - `Preset.COMPACT_720`: `720 × 120`, `Y_floor = 92`, `Y_safe = 112..119`.
2. **Xuyên chuột đa vùng động (`>= 85%` diện tích):**
   - `StationLayout.logical_hitboxes()` trả về tối đa 7 vùng động: `MAILBOX`, `DEPOT_PILL` (5 loại Action Pills), `NOTICE`, `OUTPOST`, `TRACK_EVENT_PILL` (động theo `event_x`, tự tắt sau `18s`), `TRAIN_INSPECT` (mặc định tắt, bật trong Settings), và `QUICK_BAR` (6 nút thao tác nhanh không cướp focus).
   - `native/pip_layer.cpp` đã bổ sung `set_hit_rects(owner_handle, TypedArray<Rect2i>)` (và giữ `set_hit_regions` cũ để tương thích ngược). Khi chạy với `addons/pip_station/pip_layer.dll` dựng sẵn từ `b4e946d`, `scripts/station.gd` tự động chuyển sang mặt nạ đa giác nối cầu không diện tích qua `DisplayServer.window_set_mouse_passthrough(Layout.regions_to_polygon(...))`.
3. **Giao diện ghép nối cho `T2-CIPHER`:**
   - Gọi `Station.set_overlay_snapshot(dict)` để cập nhật đồng bộ tàu (`loco_id`, `car_ids` tối đa 4 toa, `train_x` với `train_rest_x` đảm bảo đuôi tàu `>= 312` không che Mailbox/Notice), điểm dừng (`outpost_id`, `chapter`), `depot_tier`, `depot_pill_kind`, `track_event_*`, `coins`, `stamps`, `weather`, `auto_dispatch`, `focus_active`.
   - Lắng nghe `Station.zone_activated(zone, quick_action)` và các signal trên `Controls` (`scripts/controls_drawer.gd`), lấy từng trang tab qua `Controls.get_tab_page(0..6)`.
   - Khay hệ thống (`StatusIndicator`) giữ đúng 8 dòng theo GDD mục 2.4.

## Build C++ & Kiểm tra

```powershell
# Kiểm tra headless smoke test trên Godot 4.7.2-stable:
Godot_v4.7.2-stable_win64_console.exe --headless --path . --script res://tests/overlay_smoke.gd
```

Khi PHOENIX build lại `pip_layer.dll` từ `native/pip_layer.cpp` (cần `w64devkit` + `SCons` + `godot-cpp` tag `godot-4.5-stable`), `Station` sẽ tự động ưu tiên gọi trực tiếp `PipLayer.set_hit_rects`.
