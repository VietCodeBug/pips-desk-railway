extends SceneTree

const Layout := preload("res://scripts/station_layout.gd")
var failures := 0


func _initialize() -> void:
	_run.call_deferred()


func _check(ok: bool, detail: String) -> void:
	if ok:
		print("PASS ", detail)
	else:
		failures += 1
		push_error(detail)


func _run() -> void:
	var screen := Rect2i(0, 0, 1920, 1080)
	var work := Rect2i(0, 0, 1920, 1032)

	# 1. Panoramic Layout Presets & DPI / Multi-Monitor / Auto-Hide Taskbar
	var full_96 := Layout.station_rect(screen, work, 96, Layout.Anchor.CENTER, false, Layout.Preset.FULL_WIDTH)
	_check(full_96 == Rect2i(0, 896, 1920, 136), "Full Width 96 DPI spans workarea (1920x136)")

	var full_120_autohide := Layout.station_rect(screen, screen, 120, Layout.Anchor.CENTER, true, Layout.Preset.FULL_WIDTH)
	_check(full_120_autohide == Rect2i(0, 905, 1920, 170), "Full Width 120 DPI auto-hide leaves 5px bottom gap")

	var wide_144_left := Layout.station_rect(Rect2i(-2560, -80, 2560, 1440), Rect2i(-2560, -80, 2560, 1380), 144, Layout.Anchor.RIGHT, false, Layout.Preset.WIDE_1360)
	_check(wide_144_left == Rect2i(-2064, 1096, 2040, 204), "Wide 1360x136 at 144 DPI right-anchored on left display")

	var compact_96 := Layout.station_rect(screen, work, 96, Layout.Anchor.CENTER, false, Layout.Preset.COMPACT_720)
	_check(compact_96 == Rect2i(600, 912, 720, 120), "Compact 720x120 centered at 96 DPI")

	# 2. Safe Buffer, Train Tail Clearance & >85% Passthrough Across All Presets
	for csize in [Vector2i(1920, 136), Vector2i(1360, 136), Vector2i(720, 120)]:
		var safe := Layout.safe_buffer_rect(csize)
		var boxes := Layout.logical_hitboxes(csize, {
			"depot_pill_active": true,
			"track_event_active": true,
			"track_event_x": csize.x / 2,
			"train_clickable": false,
			"include_quickbar": true,
		})
		var safe_clean := true
		for z in boxes.keys():
			if safe.intersects(boxes[z]):
				safe_clean = false
		_check(safe_clean, "no hitbox intersects 8px taskbar safe zone for %s" % csize)
		var ratio := Layout.passthrough_ratio(csize, boxes)
		_check(ratio >= 0.85, "passthrough ratio %.2f%% >= 85%% for %s" % [ratio * 100.0, csize])

	var rx_4 := Layout.train_rest_x(Vector2i(1360, 136), 4)
	var tail_4 := rx_4 - 28 - 4 * 44
	_check(tail_4 >= Layout.TRAIN_TAIL_REST_X, "4-car consist tail %d >= 312 (clears Mailbox & Notice)" % tail_4)

	# 3. 6 Hitboxes + QuickBar (6 buttons) + Dynamic TrackEventPillHitbox + Polygon Conversion
	var canvas_wide := Vector2i(1360, 136)
	var boxes_all := Layout.logical_hitboxes(canvas_wide, {
		"depot_pill_active": true,
		"track_event_active": true,
		"track_event_x": 700,
		"train_clickable": true,
		"train_x": 520,
		"include_quickbar": true,
	})
	_check(boxes_all.size() == 7, "all 6 hitzones + quickbar present when enabled")
	_check(boxes_all[Layout.HitZone.TRACK_EVENT_PILL] == Rect2i(642, 16, 116, 22), "dynamic TrackEventPillHitbox positioned at event_x")
	var qbtns := Layout.quickbar_button_rects(boxes_all[Layout.HitZone.QUICK_BAR])
	_check(qbtns.size() == 6, "Quick-Control Bar has 6 buttons")
	var hit_q3 := Layout.hit_test_point(canvas_wide, qbtns[3].position + Vector2i(4, 4), {
		"depot_pill_active": true, "track_event_active": true, "track_event_x": 700, "include_quickbar": true
	})
	_check(hit_q3.get("zone") == Layout.HitZone.QUICK_BAR and hit_q3.get("quick_action") == Layout.QuickAction.FOCUS, "quickbar hit-test resolves Focus button")

	var scaled := Layout.hit_regions(Vector2i(2040, 204), canvas_wide, {
		"depot_pill_active": true, "track_event_active": false, "train_clickable": false, "include_quickbar": true
	})
	_check(scaled.size() == 5 and scaled[1] == Rect2i(306, 87, 72, 72), "150% DPI scaling applied to multi-zone hitboxes")
	var poly := Layout.regions_to_polygon(scaled)
	_check(poly.size() > 10, "multi-rect polygon built for Win32 passthrough")
	var empty_regions := Layout.hit_regions(canvas_wide, canvas_wide, { "passthrough": true })
	_check(empty_regions.is_empty(), "all hitboxes empty in full passthrough")

	# 4. GDExtension Check
	_check(ClassDB.class_has_method("PipLayer", "set_hit_regions"), "x64 GDExtension exports region support")

	# 5. Live Scene & Panoramic Shell Integration
	var scene := load("res://scenes/station.tscn") as PackedScene
	if scene == null:
		quit(2)
		return
	var station := scene.instantiate()
	root.add_child(station)

	_check(station.controls.size == Vector2i(680, 460), "Control Drawer size is 680x460")
	_check(station.controls.get_tab_count() == 7, "Control Drawer has 7 tabs")
	_check(not station.controls.visible and station.menu.get_item_count() == 8, "controls hidden and 8 tray rows")

	var depot_pill: Sprite2D = station.world.get_node("SafeClip/DepotPill")
	var track_pill: Sprite2D = station.world.get_node("SafeClip/TrackEventPill")
	var safe_clip: Control = station.world.get_node("SafeClip")
	_check(depot_pill.visible, "default IDLE_NEW_MAIL shows DepotPill")
	_check(int(safe_clip.size.y) == 128, "SafeClip cuts cleanly at y=128 (y=128..135 empty)")

	# Test all 5 Action Pills & QuickBar & TrackEvent
	for kind in [Layout.PillKind.NEW_MAIL, Layout.PillKind.POSTCARD, Layout.PillKind.CLAIM_CRATE, Layout.PillKind.CONTRACTS]:
		station.set_overlay_snapshot({ "depot_pill_kind": kind })
		_check(depot_pill.visible, "Action Pill kind %d renders on DepotPill" % kind)
	station.trigger_track_event(660)
	_check(track_pill.visible and station.get_hitboxes().has(Layout.HitZone.TRACK_EVENT_PILL), "TrackEventPill activates dynamic hitbox")
	station.clear_track_event()
	_check(not track_pill.visible and not station.get_hitboxes().has(Layout.HitZone.TRACK_EVENT_PILL), "TrackEventPill clears cleanly")

	# Test Preset Switching + Consist (1 Loco + 4 Cars)
	station.set_preset(Layout.Preset.COMPACT_720)
	_check(station.get_canvas_size() == Vector2i(720, 120) and int(safe_clip.size.y) == 112, "Compact 720x120 resizes SafeClip to y=112")
	station.set_preset(Layout.Preset.WIDE_1360)
	_check(station.get_canvas_size() == Vector2i(1360, 136) and int(safe_clip.size.y) == 128, "Wide 1360x136 restores SafeClip to y=128")
	station.set_overlay_snapshot({
		"loco_id": "loco_puffin",
		"car_ids": ["car_mail", "car_bakery", "car_tea", "car_freight"],
		"outpost_id": "ch2_lighthouse",
		"chapter": 2,
		"coins": 240,
		"stamps": 6,
	})
	_check(station.world.get_node("SafeClip/WorldLayer/TrainConsist").get_child_count() == 5, "TrainConsist renders 1 loco + 4 carriages")

	# Tray Actions
	station.menu.id_pressed.emit(station.Menu.THROUGH)
	_check(station.click_through and station.menu.is_item_checked(4), "tray checks full passthrough")
	station.menu.id_pressed.emit(station.Menu.THROUGH)
	station.menu.id_pressed.emit(station.Menu.HIDE)
	_check(station.station_hidden and station.menu.get_item_text(3) == "Show Station", "tray hides the station")
	station._fullscreen = true
	station.menu.id_pressed.emit(station.Menu.HIDE)
	_check(not station.station_hidden and station._is_hidden(), "fullscreen overrides user show")
	station._fullscreen = false
	_check(not station._is_hidden(), "station restores user's show preference")
	station.menu.id_pressed.emit(station.Menu.SOUND)
	_check(station.sound_enabled and not AudioServer.is_bus_mute(0), "tray toggles master mute")

	# Panoramic Transit & Arrival
	station.set_overlay_snapshot({ "depot_pill_kind": Layout.PillKind.NEW_MAIL, "state": Layout.State.IDLE_NEW_MAIL })
	var start := Time.get_ticks_msec()
	station.send_train()
	_check(not depot_pill.visible and not station.controls.visible, "departure hides pill and controls")
	while station.station_state == Layout.State.IN_TRANSIT and Time.get_ticks_msec() - start < 9200:
		await process_frame
	var elapsed := Time.get_ticks_msec() - start
	_check(station.station_state == Layout.State.ARRIVED_READY and elapsed >= 8000 and elapsed < 9200, "panoramic train arrives at %d ms" % elapsed)
	_check(depot_pill.visible and not station.controls.visible, "arrival shows postcard pill without stealing focus")
	station.set_station_state(Layout.State.POST_DELIVERY_M2)
	_check(not depot_pill.visible and station.world.get_node("SafeClip/WorldLayer/Loaf").visible, "completed visual state can be driven by CIPHER")

	print("Failures: ", failures)
	if failures:
		quit(1)
		return
	print("Exiting via Quit Game action")
	station.menu.id_pressed.emit(station.Menu.QUIT)
