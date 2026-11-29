extends RefCounted

const CANVAS := Vector2i(400, 96)
const MAILBOX := Rect2i(112, 34, 40, 40)
const PILL := Rect2i(96, 10, 80, 18)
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
	var scale := Vector2(pixels) / Vector2(CANVAS)
	var origin := Vector2i((Vector2(rect.position) * scale).round())
	var end := Vector2i((Vector2(rect.end) * scale).round())
	return Rect2i(origin, end - origin)


static func hit_regions(size: Vector2i, state: int, passthrough: bool) -> Array[Rect2i]:
	if passthrough:
		return [Rect2i(), Rect2i()]
	var pill := scale_rect(PILL, size) if shows_pill(state) else Rect2i()
	return [scale_rect(MAILBOX, size), pill]
