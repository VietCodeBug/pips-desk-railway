extends Node2D

const Layout := preload("res://scripts/station_layout.gd")

const TEX_PLATFORM := preload("res://art/depot/depot_platform_strip.png")
const TEX_DEPOT_T1 := preload("res://art/depot/depot_tier1.png")
const TEX_DEPOT_T2 := preload("res://art/depot/depot_tier2.png")
const TEX_BENCH := preload("res://art/depot/depot_bench_empty.png")
const TEX_LOAF := preload("res://art/props/prop_loaf.png")

const MAILBOX_TEX := {
	"idle": preload("res://art/depot/mailbox_idle.png"),
	"new_mail": preload("res://art/depot/mailbox_new_mail.png"),
	"postcard": preload("res://art/depot/mailbox_postcard.png"),
}

const TEX_NOTICE := preload("res://art/depot/notice_board.png")
const TEX_NOTICE_CONTRACT := preload("res://art/depot/notice_board_contract.png")
const TEX_SIGNAL := preload("res://art/depot/signal_tower_milepost0.png")
const TEX_PIP := preload("res://art/characters/pip_idle.png")
const TEX_PIP_WAVE := preload("res://art/characters/pip_wave.png")
const TEX_PIP_RAIN := preload("res://art/characters/pip_raincoat.png")

const CH1_TILES := [
	preload("res://art/tiles/tile_ch1_meadow_fence.png"),
	preload("res://art/tiles/tile_ch1_wildflowers.png"),
	preload("res://art/tiles/tile_ch1_stone_arch.png"),
	preload("res://art/tiles/tile_ch1_creek_bridge.png"),
]
const CH2_TILES := [
	preload("res://art/tiles/tile_ch2_pine_forest.png"),
	preload("res://art/tiles/tile_ch2_coastal_cliff.png"),
	preload("res://art/tiles/tile_ch2_harbour_pilings.png"),
	preload("res://art/tiles/tile_ch2_fog_lamp.png"),
]

const OUTPOST_TEX := {
	"ch1_bakery": preload("res://art/outposts/outpost_ch1_clover_bakery.png"),
	"ch1_mill": preload("res://art/outposts/outpost_ch1_old_windmill.png"),
	"ch1_bridge": preload("res://art/outposts/outpost_ch1_sunlit_viaduct.png"),
	"ch2_pine": preload("res://art/outposts/outpost_ch2_pinewood_halt.png"),
	"ch2_cove": preload("res://art/outposts/outpost_ch2_gull_cove_pier.png"),
	"ch2_lighthouse": preload("res://art/outposts/outpost_ch2_lighthouse_pier.png"),
}

const LOCO_TEX := {
	"loco_kettle": preload("res://art/trains/loco_kettle.png"),
	"loco_puffin": preload("res://art/trains/loco_puffin.png"),
}
const CAR_TEX := {
	"car_mail": preload("res://art/trains/car_mail.png"),
	"car_bakery": preload("res://art/trains/car_bakery.png"),
	"car_tea": preload("res://art/trains/car_tea.png"),
	"car_freight": preload("res://art/trains/car_freight.png"),
}

const PILL_TEX := {
	Layout.PillKind.NEW_MAIL: [
		preload("res://art/ui/pills/pill_new_mail_normal.png"),
		preload("res://art/ui/pills/pill_new_mail_hover.png"),
	],
	Layout.PillKind.POSTCARD: [
		preload("res://art/ui/pills/pill_postcard_normal.png"),
		preload("res://art/ui/pills/pill_postcard_hover.png"),
	],
	Layout.PillKind.TRACK_EVENT: [
		preload("res://art/ui/pills/pill_track_event_normal.png"),
		preload("res://art/ui/pills/pill_track_event_hover.png"),
	],
	Layout.PillKind.CLAIM_CRATE: [
		preload("res://art/ui/pills/pill_claim_crate_normal.png"),
		preload("res://art/ui/pills/pill_claim_crate_hover.png"),
	],
	Layout.PillKind.CONTRACTS: [
		preload("res://art/ui/pills/pill_contracts_normal.png"),
		preload("res://art/ui/pills/pill_contracts_hover.png"),
	],
}

const QUICK_ICONS := [
	[
		preload("res://art/ui/quickbar/quick_drawer_normal.png"),
		preload("res://art/ui/quickbar/quick_drawer_hover.png"),
		preload("res://art/ui/quickbar/quick_drawer_active.png"),
	],
	[
		preload("res://art/ui/quickbar/quick_whistle_normal.png"),
		preload("res://art/ui/quickbar/quick_whistle_hover.png"),
		preload("res://art/ui/quickbar/quick_whistle_active.png"),
	],
	[
		preload("res://art/ui/quickbar/quick_auto_normal.png"),
		preload("res://art/ui/quickbar/quick_auto_hover.png"),
		preload("res://art/ui/quickbar/quick_auto_active.png"),
	],
	[
		preload("res://art/ui/quickbar/quick_focus_normal.png"),
		preload("res://art/ui/quickbar/quick_focus_hover.png"),
		preload("res://art/ui/quickbar/quick_focus_active.png"),
	],
	[
		preload("res://art/ui/quickbar/quick_mute_normal.png"),
		preload("res://art/ui/quickbar/quick_mute_hover.png"),
		preload("res://art/ui/quickbar/quick_mute_active.png"),
	],
	[
		preload("res://art/ui/quickbar/quick_weather_normal.png"),
		preload("res://art/ui/quickbar/quick_weather_hover.png"),
		preload("res://art/ui/quickbar/quick_weather_active.png"),
	],
]

const HOVER_BADGES := {
	Layout.HitZone.MAILBOX: preload("res://art/ui/quickbar/badge_hover_mailbox.png"),
	Layout.HitZone.NOTICE: preload("res://art/ui/quickbar/badge_hover_notice.png"),
	Layout.HitZone.OUTPOST: preload("res://art/ui/quickbar/badge_hover_outpost.png"),
	Layout.HitZone.TRAIN_INSPECT: preload("res://art/ui/quickbar/badge_hover_pip.png"),
}

const WEATHER_MIST := preload("res://art/weather/weather_morning_mist.png")
const WEATHER_RAIN := preload("res://art/weather/weather_light_rain.png")
const WEATHER_SUN := preload("res://art/weather/weather_sunbeam.png")
const TOD_NIGHT := preload("res://art/weather/tod_night_stars.png")

@onready var safe_clip: Control = $SafeClip
@onready var world_layer: Node2D = $SafeClip/WorldLayer
@onready var left_platform: Sprite2D = $SafeClip/WorldLayer/LeftPlatform
@onready var depot_building: Sprite2D = $SafeClip/WorldLayer/DepotBuilding
@onready var bench: Sprite2D = $SafeClip/WorldLayer/Bench
@onready var loaf: Sprite2D = $SafeClip/WorldLayer/Loaf
@onready var pip_sprite: Sprite2D = $SafeClip/WorldLayer/Pip
@onready var mailbox: Sprite2D = $SafeClip/WorldLayer/Mailbox
@onready var notice_board: Sprite2D = $SafeClip/WorldLayer/NoticeBoard
@onready var signal_tower: Sprite2D = $SafeClip/WorldLayer/SignalTower
@onready var center_clip: Control = $SafeClip/WorldLayer/CenterClip
@onready var center_tiles: Node2D = $SafeClip/WorldLayer/CenterClip/Tiles
@onready var outpost_clip: Control = $SafeClip/WorldLayer/OutpostClip
@onready var outpost_sprite: Sprite2D = $SafeClip/WorldLayer/OutpostClip/Outpost
@onready var train_consist: Node2D = $SafeClip/WorldLayer/TrainConsist
@onready var weather_layer: Node2D = $SafeClip/WorldLayer/WeatherLayer
@onready var depot_pill: Sprite2D = $SafeClip/DepotPill
@onready var track_event_pill: Sprite2D = $SafeClip/TrackEventPill
@onready var hover_badge: Sprite2D = $SafeClip/HoverBadge
@onready var quickbar_bg: NinePatchRect = $SafeClip/QuickBar

var _canvas := Layout.WIDE_SIZE
var _snapshot := {
	"state": Layout.State.IDLE_NEW_MAIL,
	"train_x": 384,
	"train_facing_right": true,
	"depot_tier": 1,
	"loco_id": "loco_kettle",
	"car_ids": ["car_mail"],
	"outpost_id": "ch1_bakery",
	"chapter": 1,
	"depot_pill_kind": Layout.PillKind.NEW_MAIL,
	"track_event_active": false,
	"track_event_x": 640,
	"auto_dispatch": false,
	"focus_active": false,
	"muted": true,
	"weather": "sun",
	"hover_zone": -1,
	"hover_quick_idx": -1,
	"has_contract": true,
	"show_post_loaf": false,
}


func _ready() -> void:
	configure_canvas(_canvas)
	apply_visual_snapshot(_snapshot)


func configure_canvas(canvas_size: Vector2i) -> void:
	_canvas = canvas_size
	var zones := Layout.zones_for_canvas(canvas_size)
	var compact: bool = zones["compact"]
	var safe_top := Layout.safe_top_y(canvas_size)
	safe_clip.position = Vector2.ZERO
	safe_clip.size = Vector2(canvas_size.x, safe_top)

	world_layer.position = Vector2(0, -12 if compact else 0)
	var left_w: int = zones["left_rect"].size.x
	var center_w: int = zones["center_rect"].size.x
	var right_w: int = zones["right_rect"].size.x

	if compact:
		left_platform.position = Vector2(-52, 0)
		depot_building.position = Vector2(8, 26)
		bench.position = Vector2(40, 88)
		loaf.position = Vector2(54, 78)
		pip_sprite.position = Vector2(104, 72)
		mailbox.position = Vector2(148, 70)
		notice_board.position = Vector2(186, 60)
		signal_tower.position = Vector2(220, 52)
	else:
		left_platform.position = Vector2(0, 0)
		depot_building.position = Vector2(16, 26)
		bench.position = Vector2(48, 88)
		loaf.position = Vector2(62, 78)
		pip_sprite.position = Vector2(160, 72)
		mailbox.position = Vector2(214, 70)
		notice_board.position = Vector2(256, 60)
		signal_tower.position = Vector2(304, 52)

	center_clip.position = Vector2(left_w, 0)
	center_clip.size = Vector2(center_w, Layout.STRIP_HEIGHT)
	outpost_clip.position = Vector2(canvas_size.x - right_w, 0)
	outpost_clip.size = Vector2(right_w, Layout.STRIP_HEIGHT)
	outpost_sprite.position = Vector2(right_w - 260, 0)

	_rebuild_tiles(center_w, int(_snapshot.get("chapter", 1)))
	_rebuild_weather_tiles(canvas_size.x, String(_snapshot.get("weather", "sun")))
	_layout_quickbar()


func _rebuild_tiles(center_w: int, chapter: int) -> void:
	for child in center_tiles.get_children():
		center_tiles.remove_child(child)
		child.queue_free()
	var palette: Array = CH2_TILES if chapter == 2 else CH1_TILES
	var needed := ceili(float(maxi(1, center_w)) / float(Layout.TILE_WIDTH)) + 1
	for i in range(needed):
		var s := Sprite2D.new()
		s.centered = false
		s.texture = palette[i % palette.size()]
		s.position = Vector2(i * Layout.TILE_WIDTH, 0)
		center_tiles.add_child(s)


func _rebuild_weather_tiles(width: int, weather: String) -> void:
	for child in weather_layer.get_children():
		weather_layer.remove_child(child)
		child.queue_free()
	var tex: Texture2D = null
	match weather:
		"mist":
			tex = WEATHER_MIST
		"rain":
			tex = WEATHER_RAIN
		"night":
			tex = TOD_NIGHT
		"sun":
			tex = WEATHER_SUN
	if tex == null:
		return
	var needed := ceili(float(maxi(1, width)) / float(Layout.TILE_WIDTH)) + 1
	for i in range(needed):
		var s := Sprite2D.new()
		s.centered = false
		s.texture = tex
		s.position = Vector2(i * Layout.TILE_WIDTH, 0)
		weather_layer.add_child(s)


func _layout_quickbar() -> void:
	var boxes := Layout.logical_hitboxes(_canvas, { "include_quickbar": true })
	if not boxes.has(Layout.HitZone.QUICK_BAR):
		quickbar_bg.visible = false
		return
	var bar_rect: Rect2i = boxes[Layout.HitZone.QUICK_BAR]
	quickbar_bg.visible = true
	quickbar_bg.position = Vector2(bar_rect.position)
	quickbar_bg.size = Vector2(bar_rect.size)
	var btn_rects := Layout.quickbar_button_rects(bar_rect)
	for i in range(6):
		var btn: TextureRect = quickbar_bg.get_node("Btn%d" % i)
		var r := btn_rects[i]
		btn.position = Vector2(r.position - bar_rect.position)
		btn.size = Vector2(r.size)
		btn.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		btn.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED


func update_station(state: int, train_x: int) -> void:
	_snapshot["state"] = state
	_snapshot["train_x"] = train_x
	_snapshot["depot_pill_kind"] = Layout.default_depot_pill_for_state(state)
	_snapshot["show_post_loaf"] = state == Layout.State.POST_DELIVERY_M2
	apply_visual_snapshot(_snapshot)


func apply_visual_snapshot(data: Dictionary) -> void:
	var prev_chapter := int(_snapshot.get("chapter", 1))
	var prev_weather := String(_snapshot.get("weather", "sun"))
	for k in data.keys():
		_snapshot[k] = data[k]

	var chapter := int(_snapshot.get("chapter", 1))
	var weather := String(_snapshot.get("weather", "sun"))
	if chapter != prev_chapter:
		var zones := Layout.zones_for_canvas(_canvas)
		_rebuild_tiles(zones["center_rect"].size.x, chapter)
	if weather != prev_weather:
		_rebuild_weather_tiles(_canvas.x, weather)

	var tier := int(_snapshot.get("depot_tier", 1))
	depot_building.texture = TEX_DEPOT_T2 if tier >= 2 else TEX_DEPOT_T1
	if tier >= 2:
		depot_building.position.y = 16
	else:
		depot_building.position.y = 26

	var state := int(_snapshot.get("state", Layout.State.IDLE_NEW_MAIL))
	match state:
		Layout.State.IDLE_NEW_MAIL:
			mailbox.texture = MAILBOX_TEX["new_mail"]
		Layout.State.ARRIVED_READY:
			mailbox.texture = MAILBOX_TEX["postcard"]
		_:
			mailbox.texture = MAILBOX_TEX["idle"]

	notice_board.texture = TEX_NOTICE_CONTRACT if bool(_snapshot.get("has_contract", true)) else TEX_NOTICE
	loaf.visible = bool(_snapshot.get("show_post_loaf", false))

	if weather == "rain":
		pip_sprite.texture = TEX_PIP_RAIN
	elif state == Layout.State.IN_TRANSIT:
		pip_sprite.texture = TEX_PIP_WAVE
	else:
		pip_sprite.texture = TEX_PIP

	var outpost_id := String(_snapshot.get("outpost_id", "ch1_bakery"))
	outpost_sprite.texture = OUTPOST_TEX.get(outpost_id, OUTPOST_TEX["ch1_bakery"])

	_render_consist()
	_render_pills_and_hover()
	_render_quickbar_icons()


func _render_consist() -> void:
	for child in train_consist.get_children():
		train_consist.remove_child(child)
		child.queue_free()
	var loco_id := String(_snapshot.get("loco_id", "loco_kettle"))
	var car_ids: Array = _snapshot.get("car_ids", ["car_mail"])
	var train_x := int(_snapshot.get("train_x", 384))
	var facing_right := bool(_snapshot.get("train_facing_right", true))
	var loco_tex: Texture2D = LOCO_TEX.get(loco_id, LOCO_TEX["loco_kettle"])
	var dir := 1 if facing_right else -1

	var loco := Sprite2D.new()
	loco.centered = false
	loco.texture = loco_tex
	loco.flip_h = not facing_right
	loco.position = Vector2(train_x - 28, Layout.FLOOR_Y - 34)
	train_consist.add_child(loco)

	var cursor_x := train_x - dir * 30
	var count := mini(4, car_ids.size())
	for i in range(count):
		var cid := String(car_ids[i])
		var ctex: Texture2D = CAR_TEX.get(cid, CAR_TEX["car_mail"])
		var car := Sprite2D.new()
		car.centered = false
		car.texture = ctex
		car.flip_h = not facing_right
		var car_left := cursor_x - 42 if facing_right else cursor_x
		car.position = Vector2(car_left, Layout.FLOOR_Y - 24)
		train_consist.add_child(car)
		cursor_x -= dir * 44


func _render_pills_and_hover() -> void:
	var pill_kind := int(_snapshot.get("depot_pill_kind", Layout.PillKind.NONE))
	var hover_zone := int(_snapshot.get("hover_zone", -1))
	var boxes := Layout.logical_hitboxes(_canvas, {
		"depot_pill_active": pill_kind != Layout.PillKind.NONE,
		"track_event_active": bool(_snapshot.get("track_event_active", false)),
		"track_event_x": int(_snapshot.get("track_event_x", _canvas.x / 2)),
		"train_clickable": true,
		"train_x": int(_snapshot.get("train_x", 384)),
	})

	if pill_kind != Layout.PillKind.NONE and PILL_TEX.has(pill_kind) and boxes.has(Layout.HitZone.DEPOT_PILL):
		var pair: Array = PILL_TEX[pill_kind]
		depot_pill.texture = pair[1] if hover_zone == Layout.HitZone.DEPOT_PILL else pair[0]
		depot_pill.position = Vector2(boxes[Layout.HitZone.DEPOT_PILL].position)
		depot_pill.visible = true
	else:
		depot_pill.visible = false

	if bool(_snapshot.get("track_event_active", false)) and boxes.has(Layout.HitZone.TRACK_EVENT_PILL):
		var pair: Array = PILL_TEX[Layout.PillKind.TRACK_EVENT]
		var tr: Rect2i = boxes[Layout.HitZone.TRACK_EVENT_PILL]
		track_event_pill.texture = pair[1] if hover_zone == Layout.HitZone.TRACK_EVENT_PILL else pair[0]
		track_event_pill.position = Vector2(tr.position.x + (tr.size.x - 108) / 2, tr.position.y)
		track_event_pill.visible = true
	else:
		track_event_pill.visible = false

	if HOVER_BADGES.has(hover_zone) and boxes.has(hover_zone):
		var hr: Rect2i = boxes[hover_zone]
		hover_badge.texture = HOVER_BADGES[hover_zone]
		hover_badge.position = Vector2(hr.position.x + hr.size.x / 2 - 12, maxi(0, hr.position.y - 22))
		hover_badge.visible = true
	else:
		hover_badge.visible = false


func _render_quickbar_icons() -> void:
	var hover_idx := int(_snapshot.get("hover_quick_idx", -1))
	var active_flags := [
		false,
		int(_snapshot.get("state", Layout.State.IDLE_NEW_MAIL)) == Layout.State.IN_TRANSIT,
		bool(_snapshot.get("auto_dispatch", false)),
		bool(_snapshot.get("focus_active", false)),
		not bool(_snapshot.get("muted", true)),
		String(_snapshot.get("weather", "sun")) != "sun",
	]
	for i in range(6):
		var btn: TextureRect = quickbar_bg.get_node("Btn%d" % i)
		var trio: Array = QUICK_ICONS[i]
		if hover_idx == i:
			btn.texture = trio[1]
		elif active_flags[i]:
			btn.texture = trio[2]
		else:
			btn.texture = trio[0]
