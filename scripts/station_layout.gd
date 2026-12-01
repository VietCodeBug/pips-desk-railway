extends RefCounted

const CANVAS := Vector2i(400, 96)
const TASKBAR_SAFE_Y := 88
const MAILBOX := Rect2i(112, 34, 40, 40)
const PILL := Rect2i(96, 10, 80, 18)

const STAGE_A_MAILBOX := Rect2i(114, 36, 28, 34)
const STAGE_A_PILL := Rect2i(86, 8, 92, 20)
const STAGE_A_OVEN_WORKSPACE := Rect2i(178, 22, 122, 50)
const STAGE_A_OVEN_STAGING := Rect2i(178, 38, 30, 32)
const STAGE_A_OVEN_LEFT_SLOT := Rect2i(208, 36, 32, 28)
const STAGE_A_OVEN_RIGHT_SLOT := Rect2i(256, 36, 32, 28)
const STAGE_A_AWNING_ZONE := Rect2i(196, 6, 104, 66)
const STAGE_A_AWNING_CREAM_SWATCH := Rect2i(200, 6, 46, 18)
const STAGE_A_AWNING_RED_SWATCH := Rect2i(250, 6, 46, 18)
const STAGE_A_DEPOT_ZONE := Rect2i(24, 28, 118, 42)
const SUNRISE_ORDER_BUTTON := Rect2i(26, 28, 68, 17)
const STAGE_A_CARRIAGE_COUPLED := Rect2i(212, 26, 96, 46)

enum Anchor { LEFT, CENTER, RIGHT }
enum State { IDLE_NEW_MAIL, IN_TRANSIT, ARRIVED_READY, POST_DELIVERY_M2 }


static func station_rect(screen: Rect2i, work: Rect2i, dpi: int, anchor: int, auto_hide: bool) -> Rect2i:
	var scale := maxf(dpi, 1) / 96.0
	var bottom := work.end.y
	if auto_hide or bottom == screen.end.y:
		bottom = mini(bottom, screen.end.y - roundi(4 * scale))
	bottom = maxi(work.position.y + 1, bottom)
	var height := bottom - work.position.y
	scale = minf(scale, minf(float(work.size.x) / CANVAS.x, float(height) / CANVAS.y))
	var size := Vector2i((Vector2(CANVAS) * scale).round()).max(Vector2i.ONE)
	var spare := work.size.x - size.x
	var margin := mini(roundi(16 * scale), spare)
	var x := margin
	match anchor:
		Anchor.CENTER: x = floori(spare * 0.5)
		Anchor.RIGHT: x = spare - margin
	return Rect2i(work.position.x + x, bottom - size.y, size.x, size.y)


static func shows_pill(state: int) -> bool:
	return state == State.IDLE_NEW_MAIL or state == State.ARRIVED_READY


static func scale_rect(rect: Rect2i, pixels: Vector2i) -> Rect2i:
	if not rect.has_area():
		return Rect2i()
	var scale := Vector2(pixels) / Vector2(CANVAS)
	var origin := Vector2i((Vector2(rect.position) * scale).round())
	var end := Vector2i((Vector2(rect.end) * scale).round())
	return Rect2i(origin, end - origin)


static func hit_regions(size: Vector2i, state: int, passthrough: bool) -> Array[Rect2i]:
	if passthrough:
		return [Rect2i(), Rect2i()]
	var pill := scale_rect(PILL, size) if shows_pill(state) else Rect2i()
	return [scale_rect(MAILBOX, size), pill]


static func stage_a_shows_pill(event_step: String) -> bool:
	return event_step in [
		"EVT01_ARRIVAL",
		"EVT01_PLACE_OVEN",
		"EVT01_AWNING_AND_COUPLE",
		"EVT02_CHOOSE_DELIVERY",
	]


static func stage_a_logical_regions(event_step: String) -> Array[Rect2i]:
	match event_step:
		"EVT01_ARRIVAL":
			return [STAGE_A_MAILBOX, STAGE_A_PILL]
		"EVT01_PLACE_OVEN":
			return [STAGE_A_MAILBOX, STAGE_A_OVEN_WORKSPACE]
		"EVT01_AWNING_AND_COUPLE":
			return [STAGE_A_MAILBOX, STAGE_A_AWNING_ZONE]
		"EVT02_CHOOSE_DELIVERY":
			return [STAGE_A_MAILBOX, STAGE_A_PILL]
		"EVT02_TRIP_30S":
			return [STAGE_A_MAILBOX, Rect2i()]
		"STAGE_A_POST_PLAY":
			return [STAGE_A_DEPOT_ZONE, STAGE_A_CARRIAGE_COUPLED]
		_:
			return [STAGE_A_MAILBOX, STAGE_A_PILL]


static func stage_a_hit_regions(size: Vector2i, event_step: String, passthrough: bool) -> Array[Rect2i]:
	if passthrough:
		return [Rect2i(), Rect2i()]
	var logical := stage_a_logical_regions(event_step)
	return [scale_rect(logical[0], size), scale_rect(logical[1], size)]
