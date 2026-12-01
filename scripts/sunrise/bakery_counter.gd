extends Node2D
## Lightweight taskbar HUD, drawn only for unlocked post-play.

const INK := Color("#263037")
const CREAM := Color("#fff0c6")
const GOLD := Color("#e5ab58")
const MINT := Color("#203f36")
const BERRY := Color("#b9516d")
const Layout := preload("res://scripts/station_layout.gd")
const COUNTER := Rect2(Layout.SUNRISE_ORDER_BUTTON)

var _active := false
var _stamps := 0
var _meter := Vector3.ZERO
var _title := "Bake Order"
var _recipe := ""


func update_order(snapshot: Dictionary) -> void:
	_active = snapshot.get("order_active", false)
	_stamps = snapshot.get("oven_stamps", 0)
	_meter = snapshot.get("order_meter", Vector3.ZERO)
	_recipe = snapshot.get("order_recipe", "")
	var feedback: String = snapshot.get("order_feedback", "")
	if _active:
		_title = "Lift Now!" if _meter.x >= _meter.y and _meter.x <= _meter.z else "Lift at Gold"
	elif feedback == "Baked!":
		_title = "Next Order"
	elif feedback == "Try again":
		_title = "Retry Order"
	else:
		_title = "Bake Order"
	queue_redraw()


func _draw() -> void:
	var font := ThemeDB.fallback_font
	draw_rect(COUNTER, INK)
	draw_rect(COUNTER.grow(-1), GOLD if _title == "Lift Now!" else CREAM)
	draw_rect(Rect2(28, 30, 2, 13), GOLD)
	draw_rect(Rect2(90, 30, 2, 13), GOLD)
	draw_string(font, Vector2(30, 40), _title, HORIZONTAL_ALIGNMENT_CENTER, 60, 10, INK)

	if _active:
		draw_rect(Rect2(26, 45, 68, 20), INK)
		var bar := Rect2(30, 57, 60, 5)
		draw_rect(bar, Color("#638580"))
		draw_rect(Rect2(bar.position.x + floorf(bar.size.x * _meter.y), bar.position.y, ceilf(bar.size.x * (_meter.z - _meter.y)), bar.size.y), GOLD)
		draw_rect(Rect2(bar.position.x + roundf((bar.size.x - 1) * _meter.x), bar.position.y - 2, 2, 9), CREAM)
		draw_string(font, Vector2(27, 54), _recipe, HORIZONTAL_ALIGNMENT_CENTER, 66, 8, CREAM)
		return

	if _stamps & 1:
		_draw_stamp(Vector2(54, 57), GOLD, false)
	if _stamps & 2:
		_draw_stamp(Vector2(72, 57), BERRY, true)


func _draw_stamp(point: Vector2, color: Color, berry: bool) -> void:
	draw_rect(Rect2(point - Vector2(7, 7), Vector2(14, 15)), INK)
	draw_rect(Rect2(point - Vector2(6, 6), Vector2(12, 13)), color)
	draw_rect(Rect2(point - Vector2(4, 1), Vector2(8, 5)), CREAM)
	draw_rect(Rect2(point - Vector2(3, 3), Vector2(6, 2)), CREAM)
	draw_rect(Rect2(point - Vector2(1, 2), Vector2(2, 4)), BERRY if berry else MINT)
