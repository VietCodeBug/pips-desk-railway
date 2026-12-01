extends SceneTree

const OvenOrder := preload("res://scripts/sunrise/oven_order.gd")
const State := preload("res://scripts/stage_a/stage_a_state.gd")
const Save := preload("res://scripts/stage_a/stage_a_save.gd")
const Layout := preload("res://scripts/station_layout.gd")

var failures := 0


func _initialize() -> void:
	_run.call_deferred()


func _check(condition: bool, description: String) -> void:
	print(("PASS " if condition else "FAIL ") + description)
	if not condition:
		failures += 1


func _click_order(station: Node) -> void:
	var click := InputEventMouseButton.new()
	click.button_index = MOUSE_BUTTON_LEFT
	click.pressed = true
	click.position = Vector2(Layout.SUNRISE_ORDER_BUTTON.get_center())
	station._unhandled_input(click)


func _tick_order(station: Node, steps: int) -> void:
	for i in range(steps):
		station._process(0.1)


func _run() -> void:
	var oven := OvenOrder.new()
	_check(oven.lift() == -1, "oven cannot award from idle")
	oven.start(0)
	oven.advance(3.0)
	_check(oven.elapsed <= 0.12 and oven.lift() == -1, "hitch and early lift cannot accidentally award")
	oven.start(0)
	for i in range(35):
		oven.advance(0.12)
	_check(not oven.active and oven.feedback == "Try again", "timeout has no failure penalty")
	oven.start(1)
	_check(oven.recipe == 1 and oven.active, "next order unlocks Berry Roll")
	oven.advance(0.12)
	oven.start(1)
	_check(oven.elapsed > 0.0, "re-entry cannot restart the timer")

	var fresh := State.new()
	_check(not fresh.award_oven_stamp(0), "no pre-delivery reward")
	var legacy := Save.preset_data("birds")
	legacy.erase("oven_stamps")
	_check(Save.sanitize(legacy)["oven_stamps"] == 0 and Save.sanitize(legacy)["delivery_choice"] == "birds", "old saves default to no stamps without losing the selected route")

	var scene := load("res://scenes/station.tscn") as PackedScene
	var station := scene.instantiate()
	root.add_child(station)
	station.set_process(false)
	var save_path := "user://sunrise_qa_%s.json" % str(Time.get_ticks_usec())
	station.activate_stage_a(PackedStringArray(["--save-path=" + save_path, "--stage-a-preset=bell"]))
	var counter: Node2D = station.world.get_node("SunriseCounter")
	var regions := Layout.stage_a_logical_regions("STAGE_A_POST_PLAY")
	_check(regions.size() == 2 and regions[0].encloses(Layout.SUNRISE_ORDER_BUTTON), "order uses the existing two-hitbox Windows contract")
	_check(counter.visible and station.world.get_node("StageA/DockBell").visible, "order and first delivery prop coexist")
	station.click_through = true
	_click_order(station)
	_check(not station.order.active, "click-through intercepts no oven input")
	station.click_through = false
	_click_order(station)
	_check(station.order.active and station.stage_a.oven_stamps() == 0, "desktop click starts the Honey Bun order only")
	station.station_hidden = true
	_tick_order(station, 10)
	_check(is_zero_approx(station.order.elapsed), "hidden station pauses the voluntary oven timer")
	station.station_hidden = false
	_tick_order(station, 20)
	_click_order(station)
	_check(station.stage_a.oven_stamps() == 1, "gold-window click awards Honey Bun")
	station._order_button.pressed.emit()
	_check(station.order.active and station.order.recipe == 1, "Controls button starts Berry Roll")
	_tick_order(station, 26)
	station._order_button.pressed.emit()
	_check(station.stage_a.oven_stamps() == 3 and counter._stamps == 3, "both badges reach actual station UI")
	_check(not station.controls.visible and not station.action_popover.visible, "award opens no window")
	var write_seq := int(station.stage_a.data["save_seq"])
	_check(station.stage_a.award_oven_stamp(1) and int(station.stage_a.data["save_seq"]) == write_seq, "duplicate success creates no extra write or reward")
	station._on_replay_event("02")
	_click_order(station)
	_check(not station.order.active and not counter.visible and not station.stage_a.award_oven_stamp(0), "Ticket Book replay neither displays nor awards orders")
	station.activate_stage_a(PackedStringArray(["--save-path=" + save_path]))
	_check(station.stage_a.oven_stamps() == 3 and not station.order.active and counter._stamps == 3, "both stamps reload, timer does not")
	station._on_qa_load_preset("fresh")
	_check(station.stage_a.oven_stamps() == 0 and not counter.visible, "fresh reset clears stamps and hides bakery orders")

	var demo := State.new()
	demo.save_path = save_path
	demo.place_oven("left")
	demo.choose_awning("red")
	demo.choose_delivery("birds", 10000)
	_check(demo.tick_trip(17999)["active"] and demo.tick_trip(18000)["completed"], "first delivery finishes after eight seconds")
	Save.reset_save(save_path)
	root.remove_child(station)
	station.free()
	print("Failures: ", failures)
	quit(failures)
