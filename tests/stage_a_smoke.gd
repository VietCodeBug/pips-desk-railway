extends SceneTree

const Layout := preload("res://scripts/station_layout.gd")
const StageASave := preload("res://scripts/stage_a/stage_a_save.gd")
const StageAState := preload("res://scripts/stage_a/stage_a_state.gd")

var failures := 0
var _temp_files: Array[String] = []


func _initialize() -> void:
	_run.call_deferred()


func _check(ok: bool, detail: String) -> void:
	if ok:
		print("PASS ", detail)
	else:
		failures += 1
		push_error("FAIL: " + detail)


func _temp_save(name_tag: String) -> String:
	var p := ProjectSettings.globalize_path("user://test_%s_%d.json" % [name_tag, Time.get_ticks_usec()])
	_temp_files.append(p)
	return p


func _cleanup() -> void:
	for p in _temp_files:
		for suffix in ["", ".bak", ".tmp"]:
			if FileAccess.file_exists(p + suffix):
				DirAccess.remove_absolute(p + suffix)


func _run() -> void:
	_test_hit_regions_and_safe_buffer()
	_test_fsm_paths_and_atomic_recovery()
	_test_corrupt_save_fallback_and_fixtures()
	await _test_scene_integration_zero_focus_and_hidden_pause()
	_cleanup()
	print("Failures: ", failures)
	if failures > 0:
		quit(1)
		return
	quit(0)


func _test_hit_regions_and_safe_buffer() -> void:
	var steps := [
		"EVT01_ARRIVAL",
		"EVT01_PLACE_OVEN",
		"EVT01_AWNING_AND_COUPLE",
		"EVT02_CHOOSE_DELIVERY",
		"EVT02_TRIP_30S",
		"STAGE_A_POST_PLAY",
	]
	var total_canvas := float(Layout.CANVAS.x * Layout.CANVAS.y)
	for step in steps:
		var regs := Layout.stage_a_hit_regions(Layout.CANVAS, step, false)
		var area := regs[0].get_area() + regs[1].get_area()
		var ratio := 1.0 - (float(area) / total_canvas)
		var safe := (not regs[0].has_area() or regs[0].end.y <= Layout.TASKBAR_SAFE_Y) and (not regs[1].has_area() or regs[1].end.y <= Layout.TASKBAR_SAFE_Y)
		_check(safe and ratio >= 0.75, "step %s stays above y=88 and >=75%% click-through (%.1f%%)" % [step, ratio * 100.0])

	var oven_regs := Layout.stage_a_hit_regions(Layout.CANVAS, "EVT01_PLACE_OVEN", false)
	_check(
		oven_regs[1].has_point(Layout.STAGE_A_OVEN_STAGING.position)
		and oven_regs[1].encloses(Layout.STAGE_A_OVEN_LEFT_SLOT)
		and oven_regs[1].encloses(Layout.STAGE_A_OVEN_RIGHT_SLOT),
		"EVT01_PLACE_OVEN uses one contiguous rect covering staging and both slots"
	)

	var dpi150 := Layout.stage_a_hit_regions(Vector2i(600, 144), "EVT01_ARRIVAL", false)
	_check(dpi150[0] == Rect2i(171, 54, 42, 51) and dpi150[1] == Rect2i(129, 12, 138, 30), "Stage A hit regions scale cleanly at 150% DPI")

	var hidden := Layout.stage_a_hit_regions(Layout.CANVAS, "STAGE_A_POST_PLAY", true)
	_check(not hidden[0].has_area() and not hidden[1].has_area(), "Stage A hit regions empty in passthrough/hidden")


func _test_fsm_paths_and_atomic_recovery() -> void:
	# Path A: Dock Keeper -> Bell
	var save_a := _temp_save("path_a")
	var st_a := StageAState.new()
	st_a.fast_trip = true
	st_a.load_from_disk(save_a)
	_check(st_a.step() == "EVT01_ARRIVAL", "fresh state begins at EVT01_ARRIVAL")
	_check(st_a.begin_bakery_setup() and st_a.step() == "EVT01_PLACE_OVEN", "begin_bakery_setup enters EVT01_PLACE_OVEN")
	_check(st_a.place_oven("left") and st_a.step() == "EVT01_AWNING_AND_COUPLE" and st_a.oven_slot() == "left", "place_oven(left) persists and advances")
	_check(st_a.choose_awning("red") and st_a.step() == "EVT02_CHOOSE_DELIVERY" and st_a.is_coupled(), "choose_awning(red) couples carriage")
	st_a.couple_progress = 1.0
	_check(st_a.carriage_x() == 212, "coupled carriage settles at x=212")

	var t0 := 1700000000000
	_check(st_a.choose_delivery("dock_keeper", t0) and st_a.step() == "EVT02_TRIP_30S", "choose_delivery(dock_keeper) starts trip")
	var mid := st_a.tick_trip(t0 + 1000)
	_check(bool(mid["active"]) and not bool(mid["completed"]), "trip stays active mid-run")
	var done := st_a.tick_trip(t0 + 2100)
	_check(bool(done["completed"]) and st_a.step() == "STAGE_A_POST_PLAY" and st_a.reward_claimed() and st_a.claimed_trip_ids() == [1], "fast trip completes to Bell outcome once")

	# Path B: Birds -> 2 Sparrows + Door Crumbs
	var save_b := _temp_save("path_b")
	var st_b := StageAState.new()
	st_b.fast_trip = true
	st_b.load_from_disk(save_b)
	st_b.place_oven("right")
	# Crash recovery check #1: immediately after place_oven
	var st_b_reloaded := StageAState.new()
	st_b_reloaded.fast_trip = true
	st_b_reloaded.load_from_disk(save_b)
	_check(st_b_reloaded.step() == "EVT01_AWNING_AND_COUPLE" and st_b_reloaded.oven_slot() == "right", "crash recovery after Place Oven preserves right slot")

	st_b_reloaded.choose_awning("cream")
	st_b_reloaded.choose_delivery("birds", t0)
	st_b_reloaded.tick_trip(t0 + 2500)
	_check(st_b_reloaded.delivery_choice() == "birds" and st_b_reloaded.reward_claimed(), "Path B completes Birds outcome")
	_check(st_b_reloaded.toggle_tray_at_door() and st_b_reloaded.tray_at_door(), "post-play toggles tray_at_door for Pip crumbs")

	# Crash recovery #2: kill right before reward arrival + zero duplicate guard
	var save_c := _temp_save("crash_reward")
	var raw_c := StageASave.default_data()
	raw_c["event_step"] = "EVT02_TRIP_30S"
	raw_c["oven_slot"] = "left"
	raw_c["awning_color"] = "red"
	raw_c["delivery_choice"] = "dock_keeper"
	raw_c["active_trip_id"] = 1
	raw_c["trip_departed_unix_ms"] = StageAState.now_unix_ms() - 31000
	raw_c["trip_duration_ms"] = 30000
	raw_c["reward_claimed"] = false
	StageASave.save_atomic(raw_c, save_c)

	var st_c := StageAState.new()
	st_c.load_from_disk(save_c)
	_check(st_c.step() == "STAGE_A_POST_PLAY" and st_c.reward_claimed() and st_c.claimed_trip_ids() == [1], "crash right at arrival grants reward exactly once on relaunch")
	_check(not st_c.complete_trip() and st_c.claimed_trip_ids() == [1], "idempotency guard prevents duplicate reward")


func _test_corrupt_save_fallback_and_fixtures() -> void:
	var save_bak := _temp_save("corrupt_bak")
	var d1 := StageASave.preset_data("bell")
	StageASave.save_atomic(d1, save_bak)
	var d2 := StageASave.preset_data("birds")
	StageASave.save_atomic(d2, save_bak) # now .bak has bell, primary has birds

	# Corrupt primary and leave orphaned .tmp
	var f := FileAccess.open(save_bak, FileAccess.WRITE)
	f.store_string("{broken json!!")
	f = null
	var ftmp := FileAccess.open(save_bak + ".tmp", FileAccess.WRITE)
	ftmp.store_string("partial")
	ftmp = null

	var st := StageAState.new()
	var source := st.load_from_disk(save_bak)
	_check(source == "backup" and st.delivery_choice() == "dock_keeper", "corrupt primary falls back cleanly to .bak")
	_check(not FileAccess.file_exists(save_bak + ".tmp"), "orphaned .tmp removed on load")

	for pair in [
		["res://tests/fixtures/preset_fresh.json", "EVT01_ARRIVAL", "none"],
		["res://tests/fixtures/preset_bell.json", "STAGE_A_POST_PLAY", "dock_keeper"],
		["res://tests/fixtures/preset_birds.json", "STAGE_A_POST_PLAY", "birds"],
	]:
		var raw := JSON.parse_string(FileAccess.get_file_as_string(pair[0])) as Dictionary
		var sanitized := StageASave.sanitize(raw)
		_check(sanitized["event_step"] == pair[1] and sanitized["delivery_choice"] == pair[2], "fixture %s valid" % pair[0])


func _test_scene_integration_zero_focus_and_hidden_pause() -> void:
	var scene := load("res://scenes/station.tscn") as PackedScene
	_check(scene != null, "station.tscn loads")
	if scene == null:
		return
	var station := scene.instantiate()
	root.add_child(station)

	var tmp := _temp_save("scene_run")
	station.activate_stage_a(PackedStringArray(["--save-path=" + tmp, "--fast-trip", "--reset-save"]))

	var pill: Panel = station.world.get_node("Pill")
	var pill_label: Label = pill.get_node("Text")
	var platform: Sprite2D = station.world.get_node("Platform")
	_check(platform.texture.resource_path.ends_with("sunrise_depot.svg") and platform.texture.get_size() == Vector2(400, 96), "Stage A uses the Sunrise depot at native overlay size")
	_check(pill.visible and pill_label.text == "Build Bakery", "Stage A starts with Build Bakery pill")
	_check(not station.controls.visible and not station.action_popover.visible, "startup opens zero popups or controls")
	_check(station.action_popover.unfocusable, "ActionPopover is strictly unfocusable (zero focus steal)")
	_check(not station.sound_enabled and AudioServer.is_bus_mute(0), "Stage A starts muted (Sound: Off)")

	# Drive Event 01 -> 02 via UI buttons
	station.btn_build_bakery.pressed.emit()
	_check(station.stage_a.step() == "EVT01_PLACE_OVEN" and pill_label.text == "Place Oven", "Build Bakery advances to Place Oven")
	station.btn_oven_left.pressed.emit()
	_check(station.stage_a.step() == "EVT01_AWNING_AND_COUPLE" and station.world.get_node("StageA/Carriage/Oven").visible, "Place Oven (Left) mounts oven in cutaway carriage")
	station.btn_awning_red.pressed.emit()
	_check(station.stage_a.step() == "EVT02_CHOOSE_DELIVERY" and station.world.get_node("StageA/Carriage/Awning").visible, "Red Awning mounts awning & couples carriage")
	station.btn_choice_dock.pressed.emit()
	station.btn_send_first_run.pressed.emit()
	_check(station.stage_a.step() == "EVT02_TRIP_30S" and not station.controls.visible and not station.action_popover.visible, "Send First Run hides popups and starts trip")

	var start_ms := Time.get_ticks_msec()
	while station.stage_a.step() == "EVT02_TRIP_30S" and Time.get_ticks_msec() - start_ms < 3200:
		await process_frame

	_check(station.stage_a.step() == "STAGE_A_POST_PLAY", "2s fast trip completes via station._process")
	_check(not station.controls.visible and not station.action_popover.visible, "arrival NEVER opens Controls or ActionPopover (zero focus steal)")
	_check(station.world.get_node("StageA/DockBell").visible and not station.world.get_node("StageA/Carriage/Sparrows").visible, "Dock Keeper outcome renders Brass Bell and hides Sparrows")

	# Ticket Book Replay (non-mutating)
	var seq_before := int(station.stage_a.data["save_seq"])
	station.btn_replay_01.pressed.emit()
	_check(station.stage_a.is_replay and station.stage_a.replay_event_id == "01", "Ticket Book Replay 01 activates transient replay")
	_check(station.world.get_node("StageA/Suitcase").visible and station.world.get_node("StageA/LoafRoll").visible, "Replay 01 shows open suitcase & rolling loaf")
	station.stage_a.stop_replay()
	_check(int(station.stage_a.data["save_seq"]) == seq_before and station.stage_a.step() == "STAGE_A_POST_PLAY", "Ticket Book Replay never mutates save")

	# Preset Birds CLI & UI check
	var tmp_birds := _temp_save("preset_birds_cli")
	station.activate_stage_a(PackedStringArray(["--save-path=" + tmp_birds, "--stage-a-preset=bell"]))
	_check(station.stage_a.delivery_choice() == "dock_keeper" and station.world.get_node("StageA/DockBell").visible, "--stage-a-preset=bell loads Dock Keeper bell outcome")
	station.activate_stage_a(PackedStringArray(["--save-path=" + tmp_birds, "--preset=birds"]))
	_check(
		station.stage_a.delivery_choice() == "birds"
		and station.world.get_node("StageA/Carriage/Sparrows").visible
		and not station.world.get_node("StageA/DockBell").visible
		and station.world.get_node("StageA/Carriage/NellInside").texture.resource_path.ends_with("nell_serve_door_sheet.png"),
		"Preset Birds shows 2 roof sparrows and Nell serving crumbs at doorway"
	)
	_check(
		station.stage_a.step() == "STAGE_A_POST_PLAY"
		and station.stage_a.oven_slot() == "right"
		and station.stage_a.tray_at_door()
		and station.world.get_node("StageA/Carriage/DoorLoaf").visible,
		"Preset B (oven_slot == right, tray_at_door == true) shows DoorLoaf at doorway"
	)

	# Hidden / Fullscreen pauses SubViewport rendering and skips _process animation
	station.menu.id_pressed.emit(station.Menu.HIDE)
	_check(station._is_hidden() and station.art.render_target_update_mode == SubViewport.UPDATE_DISABLED, "Hide Station disables SubViewport rendering")
	var tick_before: int = station._anim_tick
	station._process(0.5)
	_check(station._anim_tick == tick_before, "Hidden station stops animation ticks and frame requests")
	station.menu.id_pressed.emit(station.Menu.HIDE)
	station._fullscreen = true
	station._sync_visibility()
	_check(station._is_hidden() and station.art.render_target_update_mode == SubViewport.UPDATE_DISABLED, "Fullscreen window disables SubViewport rendering")

	station.queue_free()
