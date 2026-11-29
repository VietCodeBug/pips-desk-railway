extends RefCounted

const STRIP_HEIGHT := 136
const COMPACT_HEIGHT := 120
const SAFE_BUFFER_HEIGHT := 8

const FULL_MIN_WIDTH := 1024
const FULL_MAX_WIDTH := 3840
const WIDE_SIZE := Vector2i(1360, 136)
const COMPACT_SIZE := Vector2i(720, 120)
const CANVAS := WIDE_SIZE # Default fallback before first work-area layout pass

const LEFT_WIDTH := 340
const RIGHT_WIDTH := 260
const LEFT_WIDTH_COMPACT := 240
const RIGHT_WIDTH_COMPACT := 180

const FLOOR_Y := 104
const COMPACT_FLOOR_Y := 92
const TILE_WIDTH := 160
const TRAIN_TAIL_REST_X := 312
const TRAIN_TAIL_REST_COMPACT_X := 244
const TRAIN_OUTPOST_MARGIN := 220

const DRAWER_SIZE := Vector2i(680, 460)
const DRAWER_MIN_SIZE := Vector2i(580, 400)
const TRACK_EVENT_TTL_SEC := 18.0

enum Preset { FULL_WIDTH, WIDE_1360, COMPACT_720 }
enum Anchor { LEFT, CENTER, RIGHT }
enum State { IDLE_NEW_MAIL, IN_TRANSIT, ARRIVED_READY, POST_DELIVERY_M2 }
enum HitZone { MAILBOX, DEPOT_PILL, NOTICE, OUTPOST, TRACK_EVENT_PILL, TRAIN_INSPECT, QUICK_BAR }
enum QuickAction { DRAWER, WHISTLE, AUTO_DISPATCH, FOCUS, MUTE, WEATHER }
enum PillKind { NONE, NEW_MAIL, POSTCARD, TRACK_EVENT, CLAIM_CRATE, CONTRACTS }
enum DrawerTab { ROUTES, TRAINS, MAIL, DECOR, ALBUM, FOCUS, SETTINGS }


static func safe_top_y(canvas: Vector2i) -> int:
	return canvas.y - SAFE_BUFFER_HEIGHT


static func safe_buffer_rect(canvas: Vector2i) -> Rect2i:
	return Rect2i(0, safe_top_y(canvas), canvas.x, SAFE_BUFFER_HEIGHT)


static func floor_y_for_canvas(canvas: Vector2i) -> int:
	return COMPACT_FLOOR_Y if canvas.y <= COMPACT_HEIGHT else FLOOR_Y


static func canvas_size_for_preset(work: Rect2i, dpi: int, preset: int) -> Vector2i:
	match preset:
		Preset.WIDE_1360:
			return WIDE_SIZE
		Preset.COMPACT_720:
			return COMPACT_SIZE
		_:
			var scale := maxf(dpi, 1) / 96.0
			var logical_w := clampi(roundi(float(maxi(1, work.size.x)) / scale), FULL_MIN_WIDTH, FULL_MAX_WIDTH)
			return Vector2i(logical_w, STRIP_HEIGHT)


static func station_rect(screen: Rect2i, work: Rect2i, dpi: int, anchor: int, auto_hide: bool, preset: int = Preset.FULL_WIDTH) -> Rect2i:
	var scale := maxf(dpi, 1) / 96.0
	var bottom := work.end.y
	if auto_hide or bottom == screen.end.y:
		bottom = mini(bottom, screen.end.y - roundi(4 * scale))
	bottom = maxi(work.position.y + 1, bottom)
	var avail_height := bottom - work.position.y
	var canvas := canvas_size_for_preset(work, dpi, preset)
	var effective_scale := minf(scale, minf(float(work.size.x) / float(canvas.x), float(avail_height) / float(canvas.y)))
	var size := Vector2i((Vector2(canvas) * effective_scale).round()).max(Vector2i.ONE)
	if preset == Preset.FULL_WIDTH and work.size.x <= roundi(float(FULL_MAX_WIDTH) * effective_scale) and absi(size.x - work.size.x) <= 2:
		size.x = work.size.x
	var spare := maxi(0, work.size.x - size.x)
	var x := 0
	if not (preset == Preset.FULL_WIDTH and spare == 0):
		var margin := mini(roundi(16 * effective_scale), spare)
		x = margin
		match anchor:
			Anchor.CENTER:
				x = floori(spare * 0.5)
			Anchor.RIGHT:
				x = spare - margin
	return Rect2i(work.position.x + x, bottom - size.y, size.x, size.y)


static func train_rest_x(canvas: Vector2i, car_count: int = 1) -> int:
	var compact := canvas.y <= COMPACT_HEIGHT
	var tail_base := TRAIN_TAIL_REST_COMPACT_X if compact else TRAIN_TAIL_REST_X
	var outpost_x := canvas.x - (140 if compact else TRAIN_OUTPOST_MARGIN)
	var clamped_cars := clampi(car_count, 0, 4)
	return mini(tail_base + clamped_cars * 44 + 28, maxi(tail_base + 28, outpost_x - 32))


static func zones_for_canvas(canvas: Vector2i) -> Dictionary:
	var compact := canvas.y <= COMPACT_HEIGHT
	var lw := LEFT_WIDTH_COMPACT if compact else LEFT_WIDTH
	var rw := RIGHT_WIDTH_COMPACT if compact else RIGHT_WIDTH
	var cw := maxi(0, canvas.x - lw - rw)
	var fy := floor_y_for_canvas(canvas)
	return {
		"compact": compact,
		"left_rect": Rect2i(0, 0, lw, canvas.y),
		"center_rect": Rect2i(lw, 0, cw, canvas.y),
		"right_rect": Rect2i(canvas.x - rw, 0, rw, canvas.y),
		"floor_y": fy,
		"safe_rect": safe_buffer_rect(canvas),
		"train_tail_x": TRAIN_TAIL_REST_COMPACT_X if compact else TRAIN_TAIL_REST_X,
		"train_rest_x": train_rest_x(canvas, 1),
		"train_outpost_x": canvas.x - (140 if compact else TRAIN_OUTPOST_MARGIN),
	}


static func shows_pill(state: int) -> bool:
	return state == State.IDLE_NEW_MAIL or state == State.ARRIVED_READY


static func default_depot_pill_for_state(state: int) -> int:
	match state:
		State.IDLE_NEW_MAIL:
			return PillKind.NEW_MAIL
		State.ARRIVED_READY:
			return PillKind.POSTCARD
		_:
			return PillKind.NONE


static func logical_hitboxes(canvas: Vector2i, opts: Dictionary = {}) -> Dictionary:
	if bool(opts.get("passthrough", false)):
		return {}
	var compact := canvas.y <= COMPACT_HEIGHT
	var boxes := {}
	var depot_pill_active := bool(opts.get("depot_pill_active", false))
	var track_event_active := bool(opts.get("track_event_active", false))
	var train_clickable := bool(opts.get("train_clickable", false))
	var include_quickbar := bool(opts.get("include_quickbar", true))
	var event_x := int(opts.get("track_event_x", canvas.x / 2))
	var train_x := int(opts.get("train_x", train_rest_x(canvas, 1)))

	if compact:
		boxes[HitZone.MAILBOX] = Rect2i(144, 52, 34, 38)
		if depot_pill_active:
			boxes[HitZone.DEPOT_PILL] = Rect2i(110, 12, 96, 20)
		boxes[HitZone.NOTICE] = Rect2i(188, 50, 34, 40)
		boxes[HitZone.OUTPOST] = Rect2i(maxi(420, canvas.x - 168), 46, 48, 44)
		if track_event_active:
			var tx := clampi(event_x - 48, 244, maxi(244, canvas.x - 280))
			boxes[HitZone.TRACK_EVENT_PILL] = Rect2i(tx, 12, 96, 20)
		if train_clickable:
			var lx := clampi(train_x - 28, 0, maxi(0, canvas.x - 56))
			boxes[HitZone.TRAIN_INSPECT] = Rect2i(lx, 56, 56, 40)
		if include_quickbar:
			boxes[HitZone.QUICK_BAR] = Rect2i(10, 86, 122, 22)
	else:
		boxes[HitZone.MAILBOX] = Rect2i(204, 58, 48, 48)
		if depot_pill_active:
			boxes[HitZone.DEPOT_PILL] = Rect2i(176, 14, 108, 22)
		boxes[HitZone.NOTICE] = Rect2i(254, 54, 44, 50)
		boxes[HitZone.OUTPOST] = Rect2i(maxi(340, canvas.x - 242), 48, 64, 56)
		if track_event_active:
			var tx := clampi(event_x - 58, 344, maxi(344, canvas.x - 380))
			boxes[HitZone.TRACK_EVENT_PILL] = Rect2i(tx, 16, 116, 22)
		if train_clickable:
			var lx := clampi(train_x - 28, 0, maxi(0, canvas.x - 56))
			boxes[HitZone.TRAIN_INSPECT] = Rect2i(lx, 68, 56, 40)
		if include_quickbar:
			boxes[HitZone.QUICK_BAR] = Rect2i(16, 98, 144, 26)

	var max_y := safe_top_y(canvas)
	for zone in boxes.keys():
		var r: Rect2i = boxes[zone]
		if r.end.y > max_y:
			r.size.y = maxi(0, max_y - r.position.y)
			boxes[zone] = r
	return boxes


static func quickbar_button_rects(bar_rect: Rect2i) -> Array[Rect2i]:
	var buttons: Array[Rect2i] = []
	if not bar_rect.has_area():
		return buttons
	var compact := bar_rect.size.y <= 24
	var btn_w := 16 if compact else 20
	var btn_h := 16 if compact else 20
	var pad_x := 8 if compact else 7
	var pad_y := 3
	var step := btn_w + 2
	for i in range(6):
		buttons.append(Rect2i(bar_rect.position.x + pad_x + i * step, bar_rect.position.y + pad_y, btn_w, btn_h))
	return buttons


static func scale_rect(rect: Rect2i, pixels: Vector2i, canvas: Vector2i = WIDE_SIZE) -> Rect2i:
	if not rect.has_area():
		return Rect2i()
	var scale := Vector2(pixels) / Vector2(canvas)
	var origin := Vector2i((Vector2(rect.position) * scale).round())
	var end := Vector2i((Vector2(rect.end) * scale).round())
	return Rect2i(origin, (end - origin).max(Vector2i.ZERO))


static func hit_regions(window_size: Vector2i, canvas: Vector2i, opts: Dictionary = {}) -> Array[Rect2i]:
	var out: Array[Rect2i] = []
	var boxes := logical_hitboxes(canvas, opts)
	if boxes.is_empty():
		return out
	var order := [
		HitZone.QUICK_BAR,
		HitZone.MAILBOX,
		HitZone.DEPOT_PILL,
		HitZone.NOTICE,
		HitZone.OUTPOST,
		HitZone.TRACK_EVENT_PILL,
		HitZone.TRAIN_INSPECT,
	]
	for zone in order:
		if boxes.has(zone):
			var scaled := scale_rect(boxes[zone], window_size, canvas)
			if scaled.has_area():
				out.append(scaled)
	return out


static func regions_to_polygon(rects: Array[Rect2i]) -> PackedVector2Array:
	var poly := PackedVector2Array()
	if rects.is_empty():
		poly.append(Vector2(-4, -4))
		poly.append(Vector2(-2, -4))
		poly.append(Vector2(-4, -2))
		return poly
	var anchor := Vector2(rects[0].position)
	for i in range(rects.size()):
		var r := rects[i]
		if not r.has_area():
			continue
		var x0 := float(r.position.x)
		var y0 := float(r.position.y)
		var x1 := float(r.end.x)
		var y1 := float(r.end.y)
		if i > 0:
			poly.append(Vector2(x0, y0))
		poly.append(Vector2(x0, y0))
		poly.append(Vector2(x1, y0))
		poly.append(Vector2(x1, y1))
		poly.append(Vector2(x0, y1))
		poly.append(Vector2(x0, y0))
		if i > 0:
			poly.append(anchor)
	return poly


static func hit_test_point(canvas: Vector2i, point: Vector2i, opts: Dictionary = {}) -> Dictionary:
	var boxes := logical_hitboxes(canvas, opts)
	var priority := [
		HitZone.DEPOT_PILL,
		HitZone.TRACK_EVENT_PILL,
		HitZone.QUICK_BAR,
		HitZone.MAILBOX,
		HitZone.NOTICE,
		HitZone.OUTPOST,
		HitZone.TRAIN_INSPECT,
	]
	for zone in priority:
		if boxes.has(zone):
			var r: Rect2i = boxes[zone]
			if r.has_point(point):
				if zone == HitZone.QUICK_BAR:
					var btns := quickbar_button_rects(r)
					for idx in range(btns.size()):
						if btns[idx].has_point(point):
							return { "zone": zone, "quick_action": idx }
					return { "zone": zone, "quick_action": -1 }
				return { "zone": zone, "quick_action": -1 }
	return {}


static func passthrough_ratio(canvas: Vector2i, boxes: Dictionary) -> float:
	var total := float(maxi(1, canvas.x * canvas.y))
	var covered := 0
	for zone in boxes.keys():
		var r: Rect2i = boxes[zone]
		covered += maxi(0, r.size.x) * maxi(0, r.size.y)
	return clampf(1.0 - float(covered) / total, 0.0, 1.0)
