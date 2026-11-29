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
	_check(Layout.station_rect(screen, work, 96, Layout.Anchor.LEFT, false) == Rect2i(16, 936, 400, 96), "96 DPI fixed bottom taskbar")
	_check(Layout.station_rect(screen, screen, 120, Layout.Anchor.CENTER, true) == Rect2i(710, 955, 500, 120), "120 DPI auto-hide margin and center anchor")
	var left := Rect2i(-2560, -80, 2560, 1440)
	var left_work := Rect2i(-2560, -80, 2560, 1380)
	_check(Layout.station_rect(left, left_work, 144, Layout.Anchor.RIGHT, false) == Rect2i(-624, 1156, 600, 144), "144 DPI right anchor on left display")
	_check(Layout.station_rect(screen, screen, 192, Layout.Anchor.LEFT, false) == Rect2i(32, 880, 800, 192), "192 DPI and no taskbar inset")
	var regions := Layout.hit_regions(Layout.CANVAS, Layout.State.IDLE_NEW_MAIL, false)
	_check(regions[0] == Rect2i(112, 34, 40, 40) and regions[1] == Rect2i(96, 10, 80, 18) and not regions[0].intersects(regions[1]), "normal hitboxes and transparent six-pixel gap")
	regions = Layout.hit_regions(Vector2i(600, 144), Layout.State.ARRIVED_READY, false)
	_check(regions[0] == Rect2i(168, 51, 60, 60) and regions[1] == Rect2i(144, 15, 120, 27), "scaled arrival hitboxes at 150%")
	for state in [Layout.State.IN_TRANSIT, Layout.State.POST_DELIVERY_M2]:
		regions = Layout.hit_regions(Layout.CANVAS, state, false)
		_check(regions[0].has_area() and not regions[1].has_area(), "mailbox only in state %d" % state)
	regions = Layout.hit_regions(Layout.CANVAS, Layout.State.ARRIVED_READY, true)
	_check(not regions[0].has_area() and not regions[1].has_area(), "both hitboxes empty in full passthrough")
	_check(ClassDB.class_has_method("PipLayer", "set_hit_regions"), "x64 GDExtension exports region support")
	var scene := load("res://scenes/station.tscn") as PackedScene
	if scene == null:
		quit(2)
		return
	var station := scene.instantiate()
	root.add_child(station)
	var pill: Panel = station.world.get_node("Pill")
	var label: Label = pill.get_node("Text")
	_check(pill.visible and label.text == "Open Mail", "art defaults to Open Mail")
	_check(not station.controls.visible and station.menu.get_item_count() == 6, "controls hidden and six tray rows")
	station.menu.id_pressed.emit(station.Menu.THROUGH)
	_check(station.click_through and station.menu.is_item_checked(2), "tray checks full passthrough")
	station.menu.id_pressed.emit(station.Menu.THROUGH)
	station.menu.id_pressed.emit(station.Menu.HIDE)
	_check(station.station_hidden and station.menu.get_item_text(1) == "Show Station", "tray hides the station")
	station._fullscreen = true
	station.menu.id_pressed.emit(station.Menu.HIDE)
	_check(not station.station_hidden and station._is_hidden(), "fullscreen overrides user show")
	station._fullscreen = false
	_check(not station._is_hidden(), "station restores user's show preference")
	station.menu.id_pressed.emit(station.Menu.SOUND)
	_check(station.sound_enabled and not AudioServer.is_bus_mute(0), "tray toggles master mute")
	var start := Time.get_ticks_msec()
	station.send_train()
	_check(not pill.visible and not station.controls.visible, "departure hides pill and controls")
	while station.station_state == Layout.State.IN_TRANSIT and Time.get_ticks_msec() - start < 9200:
		await process_frame
	var elapsed := Time.get_ticks_msec() - start
	_check(station.station_state == Layout.State.ARRIVED_READY and elapsed >= 8000 and elapsed < 9200, "train arrives at %d ms" % elapsed)
	_check(pill.visible and label.text == "Read Postcard" and not station.controls.visible, "arrival shows postcard pill without controls")
	station.set_station_state(Layout.State.POST_DELIVERY_M2)
	_check(not pill.visible and station.world.get_node("Loaf").visible, "completed visual state can be driven by CIPHER")
	print("Failures: ", failures)
	if failures:
		quit(1)
		return
	print("Exiting via Quit Game action")
	station.menu.id_pressed.emit(station.Menu.QUIT)
