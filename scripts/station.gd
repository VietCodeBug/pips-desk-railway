extends Node

signal zone_activated(zone: int, quick_action: int)

const Layout := preload("res://scripts/station_layout.gd")
const TRIP_MS := 8000
const LEG_MS := 2800
const PANEL_SIZE := Layout.DRAWER_SIZE
const WEATHERS := ["sun", "mist", "rain", "night"]

enum Menu { OPEN, AUTO_DISPATCH, FOCUS_RUN, HIDE, THROUGH, SOUND, QUIT }

@onready var art: SubViewport = $Artwork
@onready var world: Node2D = $Artwork/World
@onready var controls: Window = $Controls
@onready var tray: StatusIndicator = $Tray
@onready var menu: PopupMenu = $Tray/Menu

var station_state := Layout.State.IDLE_NEW_MAIL
var preset := Layout.Preset.FULL_WIDTH
var anchor := Layout.Anchor.CENTER
var click_through := false
var station_hidden := false
var sound_enabled := false
var auto_dispatch := false
var focus_active := false
var focus_remaining_sec := 1500
var auto_hide_fullscreen := true
var train_clickable := false
var screen_index := 0

var work_area := Rect2i()
var dock := Rect2i()
var _canvas_size := Layout.WIDE_SIZE
var _screen_count := 0
var _dpi := 96
var _departed_ms := -1
var _train_x := Layout.train_rest_x(Layout.WIDE_SIZE, 1)
var _train_facing_right := true
var _frame_pending := false
var _fullscreen := false
var _desktop := false
var _layer: RefCounted
var _owner_handle := 0

var _depot_tier := 1
var _loco_id := "loco_kettle"
var _car_ids := ["car_mail"]
var _outpost_id := "ch1_bakery"
var _chapter := 1
var _coins := 0
var _stamps := 0
var _depot_pill_kind := Layout.PillKind.NEW_MAIL
var _track_event_active := false
var _track_event_x := 680
var _track_event_expires_ms := -1
var _weather := "sun"
var _hover_zone := -1
var _hover_quick_idx := -1
var _show_post_loaf := false


func _ready() -> void:
	if DisplayServer.get_name() == "headless" and "--check-overlay-extension" in OS.get_cmdline_user_args():
		var loaded := ClassDB.class_has_method("PipLayer", "set_hit_rects") or ClassDB.class_has_method("PipLayer", "set_hit_regions")
		if loaded:
			print("Overlay extension verified.")
		get_tree().quit(0 if loaded else 2)
		return

	_build_tray_menu()
	tray.pressed.connect(_on_tray_pressed)
	_connect_controls()

	AudioServer.set_bus_mute(0, true)
	_desktop = DisplayServer.get_name().to_lower() == "windows"
	if _desktop:
		if not ClassDB.class_exists("PipLayer"):
			_fail("The Windows artwork extension could not be loaded.")
			return
		_layer = ClassDB.instantiate("PipLayer")
		_owner_handle = DisplayServer.window_get_native_handle(DisplayServer.WINDOW_HANDLE)
		RenderingServer.frame_post_draw.connect(_present_frame)
		$LayoutTimer.timeout.connect(refresh_layout)
		$LayoutTimer.start()
		refresh_layout()
	else:
		_configure_canvas(Layout.WIDE_SIZE)

	_sync_controls()
	_paint_world()


func _build_tray_menu() -> void:
	menu.clear()
	menu.add_item("Open Control Drawer", Menu.OPEN)
	menu.add_item("Auto-Dispatch: Off", Menu.AUTO_DISPATCH)
	menu.add_item("Focus Run: Start 25m", Menu.FOCUS_RUN)
	menu.add_item("Hide Station", Menu.HIDE)
	menu.add_check_item("Click-Through Mode", Menu.THROUGH)
	menu.add_item("Audio: Muted", Menu.SOUND)
	menu.add_separator()
	menu.add_item("Quit Game", Menu.QUIT)
	menu.id_pressed.connect(_on_menu)


func _connect_controls() -> void:
	controls.dispatch_requested.connect(send_train)
	controls.auto_dispatch_toggled.connect(set_auto_dispatch)
	controls.focus_toggle_requested.connect(toggle_focus_run)
	controls.preset_selected.connect(set_preset)
	controls.anchor_selected.connect(_set_anchor)
	controls.next_display_requested.connect(next_display)
	controls.click_through_toggled.connect(toggle_click_through)
	controls.mute_toggled.connect(toggle_sound)
	controls.weather_cycle_requested.connect(cycle_weather)
	controls.clickable_train_toggled.connect(set_train_clickable)
	controls.auto_hide_fullscreen_toggled.connect(set_auto_hide_fullscreen)


func _configure_canvas(canvas_size: Vector2i) -> void:
	_canvas_size = canvas_size
	if art.size != canvas_size:
		art.size = canvas_size
	var root := get_window()
	if root != null:
		root.content_scale_mode = Window.CONTENT_SCALE_MODE_CANVAS_ITEMS
		root.content_scale_size = canvas_size
	if station_state != Layout.State.IN_TRANSIT:
		_train_x = Layout.train_rest_x(_canvas_size, _car_ids.size())
	world.call("configure_canvas", _canvas_size)


func refresh_layout() -> void:
	var count := DisplayServer.get_screen_count()
	if count < 1:
		return
	if count != _screen_count or screen_index >= count:
		screen_index = DisplayServer.get_primary_screen()
		_screen_count = count
	var work := DisplayServer.screen_get_usable_rect(screen_index)
	if not work.has_area():
		return
	var screen := Rect2i(DisplayServer.screen_get_position(screen_index), DisplayServer.screen_get_size(screen_index))
	var dpi := maxi(1, DisplayServer.screen_get_dpi(screen_index))
	var root := get_window()
	# First cross the monitor boundary. AppBar and fullscreen queries use the actual HWND.
	if root.current_screen != screen_index:
		root.position = screen.position + (screen.size - root.size) / 2
	var auto_hide: bool = _layer.call("has_bottom_auto_hide_bar", _owner_handle)
	var canvas := Layout.canvas_size_for_preset(work, dpi, preset)
	var rect := Layout.station_rect(screen, work, dpi, anchor, auto_hide, preset)
	if dock != rect or work_area != work or _dpi != dpi or _canvas_size != canvas or root.size != rect.size or root.position != rect.position:
		work_area = work
		dock = rect
		_dpi = dpi
		_configure_canvas(canvas)
		root.position = rect.position
		root.size = rect.size
		_apply_hit_region()
		if controls.visible:
			_place_controls()
		_paint_world()

	var fullscreen := false
	if auto_hide_fullscreen:
		fullscreen = _layer.call("has_fullscreen_window", _owner_handle)
	if fullscreen != _fullscreen:
		_fullscreen = fullscreen
		_sync_visibility()


func _hitbox_opts() -> Dictionary:
	return {
		"passthrough": click_through or _is_hidden(),
		"depot_pill_active": _depot_pill_kind != Layout.PillKind.NONE,
		"track_event_active": _track_event_active,
		"track_event_x": _track_event_x,
		"train_clickable": train_clickable,
		"train_x": _train_x,
		"include_quickbar": true,
	}


func get_hitboxes() -> Dictionary:
	return Layout.logical_hitboxes(_canvas_size, _hitbox_opts())


func get_canvas_size() -> Vector2i:
	return _canvas_size


func _apply_hit_region() -> void:
	if not _desktop:
		return
	var win_size := get_window().size
	var regions := Layout.hit_regions(win_size, _canvas_size, _hitbox_opts())
	if _layer.has_method("set_hit_rects"):
		var typed_rects: Array[Rect2i] = regions
		if not _layer.call("set_hit_rects", _owner_handle, typed_rects):
			_fail("Could not set the panoramic station input regions.")
		return
	if _layer.has_method("set_hit_region_rects"):
		var typed_rects: Array[Rect2i] = regions
		if not _layer.call("set_hit_region_rects", _owner_handle, typed_rects):
			_fail("Could not set the panoramic station input regions.")
		return

	if regions.is_empty():
		DisplayServer.window_set_mouse_passthrough(Layout.regions_to_polygon(regions))
		if not _layer.call("set_hit_regions", _owner_handle, Rect2i(), Rect2i()):
			_fail("Could not clear the station input regions.")
	else:
		DisplayServer.window_set_mouse_passthrough(Layout.regions_to_polygon(regions))


func _is_hidden() -> bool:
	return station_hidden or _fullscreen


func _sync_visibility() -> void:
	_apply_hit_region()
	if _desktop and _is_hidden():
		_frame_pending = false
		art.render_target_update_mode = SubViewport.UPDATE_DISABLED
		_layer.call("hide_artwork")
	request_art_frame()


func request_art_frame() -> void:
	if _desktop and not _is_hidden():
		_frame_pending = true
		art.render_target_update_mode = SubViewport.UPDATE_ONCE


func _present_frame() -> void:
	if not _frame_pending:
		return
	_frame_pending = false
	var frame := art.get_texture().get_image()
	if frame != null and frame.get_format() != Image.FORMAT_RGBA8:
		frame.convert(Image.FORMAT_RGBA8)
	if not _layer.call("present", _owner_handle, frame):
		_fail("Could not present the desktop artwork.")


func _fail(message: String) -> void:
	push_error(message)
	get_tree().quit(2)


func _unhandled_input(event: InputEvent) -> void:
	if click_through or _is_hidden():
		return
	if event is InputEventMouseMotion:
		var hit := Layout.hit_test_point(_canvas_size, Vector2i(event.position), _hitbox_opts())
		var next_zone := int(hit.get("zone", -1))
		var next_q := int(hit.get("quick_action", -1))
		if next_zone != _hover_zone or next_q != _hover_quick_idx:
			_hover_zone = next_zone
			_hover_quick_idx = next_q
			_paint_world()
		return
	if not event is InputEventMouseButton:
		return
	if event.button_index != MOUSE_BUTTON_LEFT or not event.pressed:
		return
	var point := Vector2i(event.position)
	var hit := Layout.hit_test_point(_canvas_size, point, _hitbox_opts())
	if hit.is_empty():
		return
	get_viewport().set_input_as_handled()
	var zone := int(hit["zone"])
	var q_action := int(hit.get("quick_action", -1))
	zone_activated.emit(zone, q_action)
	_handle_zone_click(zone, q_action)


func _handle_zone_click(zone: int, quick_action: int) -> void:
	match zone:
		Layout.HitZone.QUICK_BAR:
			match quick_action:
				Layout.QuickAction.DRAWER:
					open_controls(Layout.DrawerTab.ROUTES)
				Layout.QuickAction.WHISTLE:
					send_train()
				Layout.QuickAction.AUTO_DISPATCH:
					set_auto_dispatch(not auto_dispatch)
				Layout.QuickAction.FOCUS:
					toggle_focus_run()
				Layout.QuickAction.MUTE:
					toggle_sound()
				Layout.QuickAction.WEATHER:
					cycle_weather()
				_:
					open_controls(Layout.DrawerTab.ROUTES)
		Layout.HitZone.MAILBOX:
			var tab := Layout.DrawerTab.MAIL if _depot_pill_kind != Layout.PillKind.NONE else Layout.DrawerTab.ROUTES
			open_controls(tab)
		Layout.HitZone.DEPOT_PILL:
			match _depot_pill_kind:
				Layout.PillKind.CLAIM_CRATE:
					open_controls(Layout.DrawerTab.FOCUS)
				Layout.PillKind.CONTRACTS:
					open_controls(Layout.DrawerTab.ROUTES)
				_:
					open_controls(Layout.DrawerTab.MAIL)
		Layout.HitZone.NOTICE, Layout.HitZone.OUTPOST:
			open_controls(Layout.DrawerTab.ROUTES)
		Layout.HitZone.TRACK_EVENT_PILL:
			open_controls(Layout.DrawerTab.MAIL)
		Layout.HitZone.TRAIN_INSPECT:
			open_controls(Layout.DrawerTab.TRAINS)


func _place_controls() -> void:
	var scale := _dpi / 96.0
	var decoration := (controls.get_size_with_decorations() - controls.size).max(Vector2i.ZERO)
	controls.size = Vector2i((Vector2(PANEL_SIZE) * scale).round()).min(work_area.size - decoration)
	var frame_offset := controls.position - controls.get_position_with_decorations()
	var outer_size := controls.size + decoration
	var desired := Vector2i(dock.position.x, dock.position.y - outer_size.y - roundi(8 * scale))
	var max_origin := (work_area.end - outer_size).max(work_area.position)
	controls.position = desired.clamp(work_area.position, max_origin) + frame_offset


func open_controls(tab_index: int = -1) -> void:
	if tab_index >= 0:
		controls.select_tab(tab_index)
	if _desktop and work_area.has_area():
		_place_controls()
		controls.show()
		_place_controls()
		controls.grab_focus()


func set_preset(preset_index: int) -> void:
	var clamped := clampi(preset_index, Layout.Preset.FULL_WIDTH, Layout.Preset.COMPACT_720)
	if preset == clamped:
		return
	preset = clamped
	if _desktop:
		refresh_layout()
	else:
		_configure_canvas(Layout.canvas_size_for_preset(Rect2i(0, 0, 1920, 1032), 96, preset))
	_sync_controls()
	_paint_world()


func set_auto_dispatch(enabled: bool) -> void:
	auto_dispatch = enabled
	_sync_controls()
	_paint_world()
	if auto_dispatch and station_state != Layout.State.IN_TRANSIT:
		send_train()


func toggle_focus_run() -> void:
	focus_active = not focus_active
	if focus_active:
		focus_remaining_sec = 1500
	_sync_controls()
	_paint_world()


func toggle_sound() -> void:
	sound_enabled = not sound_enabled
	AudioServer.set_bus_mute(0, not sound_enabled)
	_sync_controls()
	_paint_world()


func cycle_weather() -> void:
	var idx := WEATHERS.find(_weather)
	_weather = WEATHERS[(idx + 1) % WEATHERS.size()]
	_sync_controls()
	_paint_world()


func set_train_clickable(enabled: bool) -> void:
	if train_clickable == enabled:
		return
	train_clickable = enabled
	_apply_hit_region()
	_sync_controls()


func set_auto_hide_fullscreen(enabled: bool) -> void:
	auto_hide_fullscreen = enabled
	if _desktop:
		refresh_layout()
	elif not enabled and _fullscreen:
		_fullscreen = false
		_sync_visibility()
	_sync_controls()


func toggle_click_through() -> void:
	click_through = not click_through
	if click_through:
		_hover_zone = -1
		_hover_quick_idx = -1
	_apply_hit_region()
	_sync_controls()
	_paint_world()


func next_display() -> void:
	if _desktop:
		screen_index = (screen_index + 1) % maxi(1, DisplayServer.get_screen_count())
		refresh_layout()


func _set_anchor(index: int) -> void:
	anchor = clampi(index, Layout.Anchor.LEFT, Layout.Anchor.RIGHT)
	if _desktop:
		refresh_layout()
	_sync_controls()


func _on_tray_pressed(button: int, _position: Vector2i) -> void:
	if button == MOUSE_BUTTON_LEFT:
		open_controls(Layout.DrawerTab.ROUTES)


func _on_menu(id: int) -> void:
	match id:
		Menu.OPEN:
			open_controls(Layout.DrawerTab.ROUTES)
		Menu.AUTO_DISPATCH:
			set_auto_dispatch(not auto_dispatch)
		Menu.FOCUS_RUN:
			toggle_focus_run()
		Menu.HIDE:
			station_hidden = not station_hidden
			_sync_visibility()
			_sync_controls()
		Menu.THROUGH:
			toggle_click_through()
		Menu.SOUND:
			toggle_sound()
		Menu.QUIT:
			get_tree().quit()


func set_station_state(state: int, train_x: int = -1) -> void:
	var state_changed := state != station_state
	var old_pill := _depot_pill_kind
	station_state = state
	var rest_x := Layout.train_rest_x(_canvas_size, _car_ids.size())
	_train_x = rest_x if train_x < 0 else train_x
	if state_changed:
		_depot_pill_kind = Layout.default_depot_pill_for_state(state)
		_show_post_loaf = state == Layout.State.POST_DELIVERY_M2
		if state != Layout.State.IN_TRANSIT:
			_train_facing_right = true
		if old_pill != _depot_pill_kind or train_clickable:
			_apply_hit_region()
		_sync_controls()
	elif train_clickable:
		_apply_hit_region()
	_paint_world()


func set_overlay_snapshot(snapshot: Dictionary) -> void:
	var region_dirty := false
	if snapshot.has("state"):
		station_state = int(snapshot["state"])
	if snapshot.has("car_ids"):
		_car_ids = snapshot["car_ids"]
		if station_state != Layout.State.IN_TRANSIT and not snapshot.has("train_x"):
			_train_x = Layout.train_rest_x(_canvas_size, _car_ids.size())
	if snapshot.has("train_x"):
		_train_x = int(snapshot["train_x"])
	if snapshot.has("train_facing_right"):
		_train_facing_right = bool(snapshot["train_facing_right"])
	if snapshot.has("depot_tier"):
		_depot_tier = int(snapshot["depot_tier"])
	if snapshot.has("loco_id"):
		_loco_id = String(snapshot["loco_id"])
	if snapshot.has("outpost_id"):
		_outpost_id = String(snapshot["outpost_id"])
	if snapshot.has("chapter"):
		_chapter = int(snapshot["chapter"])
	if snapshot.has("coins"):
		_coins = int(snapshot["coins"])
	if snapshot.has("stamps"):
		_stamps = int(snapshot["stamps"])
	if snapshot.has("auto_dispatch"):
		auto_dispatch = bool(snapshot["auto_dispatch"])
	if snapshot.has("focus_active"):
		focus_active = bool(snapshot["focus_active"])
	if snapshot.has("focus_remaining_sec"):
		focus_remaining_sec = int(snapshot["focus_remaining_sec"])
	if snapshot.has("weather"):
		_weather = String(snapshot["weather"])
	if snapshot.has("show_post_loaf"):
		_show_post_loaf = bool(snapshot["show_post_loaf"])
	if snapshot.has("depot_pill_kind"):
		var pk := int(snapshot["depot_pill_kind"])
		if pk != _depot_pill_kind:
			_depot_pill_kind = pk
			region_dirty = true
	if snapshot.has("track_event_active"):
		var te := bool(snapshot["track_event_active"])
		if te != _track_event_active:
			_track_event_active = te
			region_dirty = true
	if snapshot.has("track_event_x"):
		var tx := int(snapshot["track_event_x"])
		if tx != _track_event_x:
			_track_event_x = tx
			if _track_event_active:
				region_dirty = true
	if train_clickable:
		region_dirty = true
	if region_dirty:
		_apply_hit_region()
	_sync_controls()
	_paint_world()


func trigger_track_event(event_x: int = -1) -> void:
	var zones := Layout.zones_for_canvas(_canvas_size)
	var center: Rect2i = zones["center_rect"]
	_track_event_x = center.position.x + center.size.x / 2 if event_x < 0 else event_x
	_track_event_active = true
	_track_event_expires_ms = Time.get_ticks_msec() + int(Layout.TRACK_EVENT_TTL_SEC * 1000.0)
	_apply_hit_region()
	_paint_world()


func clear_track_event() -> void:
	if not _track_event_active:
		return
	_track_event_active = false
	_track_event_expires_ms = -1
	_apply_hit_region()
	_paint_world()


func _paint_world() -> void:
	world.call("apply_visual_snapshot", {
		"state": station_state,
		"train_x": _train_x,
		"train_facing_right": _train_facing_right,
		"depot_tier": _depot_tier,
		"loco_id": _loco_id,
		"car_ids": _car_ids,
		"outpost_id": _outpost_id,
		"chapter": _chapter,
		"depot_pill_kind": _depot_pill_kind,
		"track_event_active": _track_event_active,
		"track_event_x": _track_event_x,
		"auto_dispatch": auto_dispatch,
		"focus_active": focus_active,
		"muted": not sound_enabled,
		"weather": _weather,
		"hover_zone": _hover_zone,
		"hover_quick_idx": _hover_quick_idx,
		"show_post_loaf": _show_post_loaf,
	})
	request_art_frame()


func send_train() -> void:
	if station_state != Layout.State.IN_TRANSIT:
		_departed_ms = Time.get_ticks_msec()
		_train_facing_right = true
		set_station_state(Layout.State.IN_TRANSIT, Layout.train_rest_x(_canvas_size, _car_ids.size()))
		controls.hide()


func _process(_delta: float) -> void:
	var now_ms := Time.get_ticks_msec()
	if _track_event_active and _track_event_expires_ms > 0 and now_ms >= _track_event_expires_ms:
		clear_track_event()

	if station_state != Layout.State.IN_TRANSIT or _departed_ms < 0:
		return

	var elapsed := now_ms - _departed_ms
	if elapsed >= TRIP_MS:
		_departed_ms = -1
		_train_facing_right = true
		set_station_state(Layout.State.ARRIVED_READY)
		if auto_dispatch:
			send_train()
		return

	var zones := Layout.zones_for_canvas(_canvas_size)
	var rest_x := Layout.train_rest_x(_canvas_size, _car_ids.size())
	var outpost_x: int = zones["train_outpost_x"]
	var half := TRIP_MS / 2
	var x := outpost_x
	var facing := true
	if elapsed < LEG_MS:
		x = roundi(lerpf(float(rest_x), float(outpost_x), float(elapsed) / float(LEG_MS)))
		facing = true
	elif elapsed < half:
		x = outpost_x
		facing = true
	elif elapsed > TRIP_MS - LEG_MS:
		var ret_t := float(elapsed - (TRIP_MS - LEG_MS)) / float(LEG_MS)
		x = roundi(lerpf(float(outpost_x), float(rest_x), ret_t))
		facing = false
	else:
		x = outpost_x
		facing = false

	if x != _train_x or facing != _train_facing_right:
		_train_facing_right = facing
		set_station_state(station_state, x)


func _sync_controls() -> void:
	controls.sync_shell_state({
		"state": station_state,
		"coins": _coins,
		"stamps": _stamps,
		"focus_active": focus_active,
		"focus_remaining_sec": focus_remaining_sec,
		"muted": not sound_enabled,
		"auto_dispatch": auto_dispatch,
		"preset": preset,
		"anchor": anchor,
		"screen_count": maxi(1, DisplayServer.get_screen_count()),
		"click_through": click_through,
		"train_clickable": train_clickable,
		"auto_hide_fullscreen": auto_hide_fullscreen,
		"weather": _weather,
	})

	menu.set_item_text(menu.get_item_index(Menu.AUTO_DISPATCH), "Auto-Dispatch: On" if auto_dispatch else "Auto-Dispatch: Off")
	if focus_active:
		var mins := focus_remaining_sec / 60
		var secs := focus_remaining_sec % 60
		menu.set_item_text(menu.get_item_index(Menu.FOCUS_RUN), "Focus Run: %02d:%02d left (Stop)" % [mins, secs])
	else:
		menu.set_item_text(menu.get_item_index(Menu.FOCUS_RUN), "Focus Run: Start 25m")
	menu.set_item_text(menu.get_item_index(Menu.HIDE), "Show Station" if station_hidden else "Hide Station")
	menu.set_item_checked(menu.get_item_index(Menu.THROUGH), click_through)
	menu.set_item_text(menu.get_item_index(Menu.SOUND), "Audio: Active" if sound_enabled else "Audio: Muted")
