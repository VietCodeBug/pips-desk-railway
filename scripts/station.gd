extends Node

const Layout := preload("res://scripts/station_layout.gd")
const StageASave := preload("res://scripts/stage_a/stage_a_save.gd")
const StageAState := preload("res://scripts/stage_a/stage_a_state.gd")

const OvenOrder := preload("res://scripts/sunrise/oven_order.gd")

const TRIP_MS := 8000
const LEG_MS := 1400
const REST_X := 176
const PANEL_SIZE := Vector2i(440, 420)
const POPOVER_SIZE := Vector2i(360, 152)
const ANIM_STEP_SEC := 0.16
const ARRIVAL_ROLL_MS := 2400

enum Menu { OPEN, HIDE, THROUGH, SOUND, QUIT }

@onready var art: SubViewport = $Artwork
@onready var world: Node2D = $Artwork/World
@onready var controls: Window = $Controls
@onready var action_popover: Window = $ActionPopover
@onready var tray: StatusIndicator = $Tray
@onready var menu: PopupMenu = $Tray/Menu
@onready var state_label: Label = controls.get_node("%State")
@onready var nell_prompt_label: Label = controls.get_node("%NellPrompt")
@onready var send_button: Button = controls.get_node("%Send")
@onready var mode_button: Button = controls.get_node("%Mode")
@onready var display_button: Button = controls.get_node("%Display")
@onready var anchor_button: OptionButton = controls.get_node("%Anchor")

@onready var stage_actions_box: Control = controls.get_node("%StageActions")
@onready var btn_build_bakery: Button = controls.get_node("%BtnBuildBakery")
@onready var btn_oven_left: Button = controls.get_node("%BtnOvenLeft")
@onready var btn_oven_right: Button = controls.get_node("%BtnOvenRight")
@onready var btn_awning_cream: Button = controls.get_node("%BtnAwningCream")
@onready var btn_awning_red: Button = controls.get_node("%BtnAwningRed")
@onready var choice_prompt_label: Label = controls.get_node("%ChoicePrompt")
@onready var choice_sub_label: Label = controls.get_node("%ChoiceSub")
@onready var btn_choice_dock: Button = controls.get_node("%BtnChoiceDock")
@onready var btn_choice_birds: Button = controls.get_node("%BtnChoiceBirds")
@onready var btn_send_first_run: Button = controls.get_node("%BtnSendFirstRun")
@onready var btn_tray_door: Button = controls.get_node("%BtnTrayDoor")
@onready var btn_swap_oven: Button = controls.get_node("%BtnSwapOven")
@onready var ticket_book_box: Control = controls.get_node("%TicketBook")
@onready var btn_replay_01: Button = controls.get_node("%BtnReplay01")
@onready var btn_replay_02: Button = controls.get_node("%BtnReplay02")
@onready var qa_section_box: Control = controls.get_node("%QASection")
@onready var qa_fast_trip_check: CheckButton = controls.get_node("%QaFastTrip")
@onready var btn_reset_fresh: Button = controls.get_node("%BtnResetFresh")
@onready var btn_preset_bell: Button = controls.get_node("%BtnPresetBell")
@onready var btn_preset_birds: Button = controls.get_node("%BtnPresetBirds")

@onready var pop_title: Label = action_popover.get_node("%PopTitle")
@onready var pop_close: Button = action_popover.get_node("%PopClose")
@onready var pop_body: Label = action_popover.get_node("%PopBody")
@onready var pop_oven_row: Control = action_popover.get_node("%PopOvenRow")
@onready var pop_oven_left: Button = action_popover.get_node("%PopOvenLeft")
@onready var pop_oven_right: Button = action_popover.get_node("%PopOvenRight")
@onready var pop_awning_row: Control = action_popover.get_node("%PopAwningRow")
@onready var pop_awning_cream: Button = action_popover.get_node("%PopAwningCream")
@onready var pop_awning_red: Button = action_popover.get_node("%PopAwningRed")
@onready var pop_choice_row: Control = action_popover.get_node("%PopChoiceRow")
@onready var pop_choice_dock: Button = action_popover.get_node("%PopChoiceDock")
@onready var pop_choice_birds: Button = action_popover.get_node("%PopChoiceBirds")
@onready var pop_choice_sub: Label = action_popover.get_node("%PopChoiceSub")
@onready var pop_post_row: Control = action_popover.get_node("%PopPostRow")
@onready var pop_tray_door: Button = action_popover.get_node("%PopTrayDoor")
@onready var pop_swap_oven: Button = action_popover.get_node("%PopSwapOven")

var station_state := Layout.State.IDLE_NEW_MAIL
var click_through := false
var station_hidden := false
var sound_enabled := false
var screen_index := 0
var anchor := Layout.Anchor.LEFT
var work_area := Rect2i()
var dock := Rect2i()
var _screen_count := 0
var _dpi := 96
var _departed_ms := -1
var _train_x := REST_X
var _frame_pending := false
var _fullscreen := false
var _desktop := false
var _layer: RefCounted
var _owner_handle := 0

var stage_a := StageAState.new()
var order := OvenOrder.new()
var _order_button := Button.new()
var _stage_a_active := false
var _legacy_m1_mode := false
var _anim_accum := 0.0
var _anim_tick := 0
var _arrival_elapsed_ms := 0
var _dragging_oven := false
var _drag_pos := Vector2(176, 42)
var _last_trip_car_x := 212


func _ready() -> void:
	if DisplayServer.get_name() == "headless" and "--check-overlay-extension" in OS.get_cmdline_user_args():
		var loaded := ClassDB.class_has_method("PipLayer", "set_hit_regions")
		if loaded:
			print("Overlay extension verified.")
		get_tree().quit(0 if loaded else 2)
		return

	menu.add_item("Open Controls", Menu.OPEN)
	menu.add_item("Hide Station", Menu.HIDE)
	menu.add_check_item("Click-Through Mode", Menu.THROUGH)
	menu.add_item("Sound: Off", Menu.SOUND)
	menu.add_separator()
	menu.add_item("Quit Game", Menu.QUIT)
	menu.id_pressed.connect(_on_menu)
	tray.pressed.connect(_on_tray_pressed)
	controls.close_requested.connect(controls.hide)
	controls.window_input.connect(_on_controls_window_input)
	action_popover.close_requested.connect(action_popover.hide)
	action_popover.unfocusable = true
	action_popover.set_flag(Window.FLAG_NO_FOCUS, true)

	anchor_button.add_item("Bottom Left")
	anchor_button.add_item("Bottom Center")
	anchor_button.add_item("Bottom Right")
	anchor_button.select(anchor)
	anchor_button.item_selected.connect(_set_anchor)
	send_button.pressed.connect(send_train)
	mode_button.pressed.connect(toggle_click_through)
	display_button.pressed.connect(next_display)

	_connect_stage_a_ui()
	stage_actions_box.add_child(_order_button)
	stage_actions_box.move_child(_order_button, 0)
	_order_button.pressed.connect(_on_oven_order_pressed)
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

	var user_args := OS.get_cmdline_user_args()
	if get_tree().current_scene == self or _has_stage_a_cli_flags(user_args):
		activate_stage_a(user_args)
	else:
		_sync_controls()
		_paint_world()
		_boot_stage_a_deferred.call_deferred()


func _has_stage_a_cli_flags(args: PackedStringArray) -> bool:
	for arg in args:
		if arg == "--fast-trip" or arg == "--reset-save" or arg.begins_with("--save-path=") or arg.begins_with("--stage-a-preset=") or arg.begins_with("--preset="):
			return true
	return false


func _boot_stage_a_deferred() -> void:
	if _legacy_m1_mode or _stage_a_active:
		return
	activate_stage_a(OS.get_cmdline_user_args())


func activate_stage_a(args: PackedStringArray = PackedStringArray()) -> void:
	_legacy_m1_mode = false
	_stage_a_active = true
	var save_path := StageASave.DEFAULT_SAVE_PATH
	var preset := ""
	var do_reset := false
	var fast_trip := false

	for arg in args:
		if arg.begins_with("--save-path="):
			save_path = arg.substr("--save-path=".length())
		elif arg.begins_with("--stage-a-preset="):
			preset = arg.substr("--stage-a-preset=".length())
		elif arg.begins_with("--preset="):
			preset = arg.substr("--preset=".length())
		elif arg == "--reset-save":
			do_reset = true
		elif arg == "--fast-trip":
			fast_trip = true

	order.reset()
	stage_a.fast_trip = fast_trip
	stage_a.load_from_disk(save_path)
	if do_reset:
		stage_a.reset_to_fresh(true)
	elif not preset.is_empty():
		if preset.to_lower() == "fresh":
			stage_a.reset_to_fresh(true)
		else:
			stage_a.apply_preset(preset, true)

	_apply_loaded_prefs()
	_arrival_elapsed_ms = 0 if stage_a.step() == "EVT01_ARRIVAL" else ARRIVAL_ROLL_MS
	_apply_hit_region()
	_sync_controls()
	_paint_world()


func _apply_loaded_prefs() -> void:
	var p := stage_a.prefs()
	anchor = clampi(int(p.get("anchor", Layout.Anchor.LEFT)), 0, 2)
	anchor_button.select(anchor)
	screen_index = maxi(0, int(p.get("screen_index", 0)))
	sound_enabled = bool(p.get("sound_enabled", false))
	AudioServer.set_bus_mute(0, not sound_enabled)
	station_hidden = bool(p.get("station_hidden", false))
	click_through = bool(p.get("click_through", false))
	if _desktop:
		refresh_layout()
		_sync_visibility()


func _connect_stage_a_ui() -> void:
	btn_build_bakery.pressed.connect(_on_build_bakery_pressed)
	btn_oven_left.pressed.connect(func(): _on_place_oven("left"))
	btn_oven_right.pressed.connect(func(): _on_place_oven("right"))
	btn_awning_cream.pressed.connect(func(): _on_choose_awning("cream"))
	btn_awning_red.pressed.connect(func(): _on_choose_awning("red"))
	btn_choice_dock.pressed.connect(func(): _on_select_delivery_in_controls("dock_keeper"))
	btn_choice_birds.pressed.connect(func(): _on_select_delivery_in_controls("birds"))
	btn_send_first_run.pressed.connect(_on_send_first_run_pressed)
	btn_tray_door.pressed.connect(_on_toggle_tray_at_door)
	btn_swap_oven.pressed.connect(_on_swap_oven_side)
	btn_replay_01.pressed.connect(func(): _on_replay_event("01"))
	btn_replay_02.pressed.connect(func(): _on_replay_event("02"))
	qa_fast_trip_check.toggled.connect(_on_qa_fast_trip_toggled)
	btn_reset_fresh.pressed.connect(func(): _on_qa_load_preset("fresh"))
	btn_preset_bell.pressed.connect(func(): _on_qa_load_preset("bell"))
	btn_preset_birds.pressed.connect(func(): _on_qa_load_preset("birds"))

	pop_close.pressed.connect(action_popover.hide)
	pop_oven_left.pressed.connect(func(): _on_place_oven("left"))
	pop_oven_right.pressed.connect(func(): _on_place_oven("right"))
	pop_awning_cream.pressed.connect(func(): _on_choose_awning("cream"))
	pop_awning_red.pressed.connect(func(): _on_choose_awning("red"))
	pop_choice_dock.pressed.connect(func(): _on_commit_delivery_from_popover("dock_keeper"))
	pop_choice_birds.pressed.connect(func(): _on_commit_delivery_from_popover("birds"))
	pop_tray_door.pressed.connect(_on_toggle_tray_at_door)
	pop_swap_oven.pressed.connect(_on_swap_oven_side)


func refresh_layout() -> void:
	var count := DisplayServer.get_screen_count()
	if count < 1:
		return
	if count != _screen_count or screen_index >= count:
		screen_index = DisplayServer.get_primary_screen()
		_screen_count = count
		if _stage_a_active:
			stage_a.set_pref("screen_index", screen_index)
	display_button.disabled = count < 2
	var work := DisplayServer.screen_get_usable_rect(screen_index)
	if not work.has_area():
		return
	var screen := Rect2i(DisplayServer.screen_get_position(screen_index), DisplayServer.screen_get_size(screen_index))
	var dpi := maxi(1, DisplayServer.screen_get_dpi(screen_index))
	var root := get_window()
	if root.current_screen != screen_index:
		root.position = screen.position + (screen.size - root.size) / 2
	var auto_hide: bool = _layer.call("has_bottom_auto_hide_bar", _owner_handle)
	var rect := Layout.station_rect(screen, work, dpi, anchor, auto_hide)
	if dock != rect or work_area != work or _dpi != dpi or root.size != rect.size or root.position != rect.position:
		work_area = work
		dock = rect
		_dpi = dpi
		root.position = rect.position
		root.size = rect.size
		_apply_hit_region()
		if controls.visible:
			_place_window_above_dock(controls, PANEL_SIZE)
		if action_popover.visible:
			_place_window_above_dock(action_popover, POPOVER_SIZE)
		request_art_frame()
	var fullscreen: bool = _layer.call("has_fullscreen_window", _owner_handle)
	if fullscreen != _fullscreen:
		_fullscreen = fullscreen
		_sync_visibility()


func _apply_hit_region() -> void:
	if not _desktop:
		return
	var regions: Array[Rect2i]
	if _stage_a_active:
		regions = Layout.stage_a_hit_regions(get_window().size, stage_a.step(), click_through or _is_hidden())
	else:
		regions = Layout.hit_regions(get_window().size, station_state, click_through or _is_hidden())
	if not _layer.call("set_hit_regions", _owner_handle, regions[0], regions[1]):
		_fail("Could not set the station input region.")


func _is_hidden() -> bool:
	return station_hidden or _fullscreen


func _sync_visibility() -> void:
	_apply_hit_region()
	if _is_hidden():
		_frame_pending = false
		art.render_target_update_mode = SubViewport.UPDATE_DISABLED
		if action_popover.visible:
			action_popover.hide()
		if _desktop:
			_layer.call("hide_artwork")
		return
	if _stage_a_active and stage_a.step() == "EVT02_TRIP_30S":
		stage_a.tick_trip()
		_sync_controls()
	_paint_world()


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
	if _stage_a_active:
		_handle_stage_a_input(event)
		return
	if not event is InputEventMouseButton:
		return
	if event.button_index != MOUSE_BUTTON_LEFT or not event.pressed:
		return
	var point := Vector2i(event.position)
	var regions := Layout.hit_regions(Layout.CANVAS, station_state, false)
	if regions[0].has_point(point) or regions[1].has_point(point):
		get_viewport().set_input_as_handled()
		open_controls()


func _handle_stage_a_input(event: InputEvent) -> void:
	var step := stage_a.step()
	if event is InputEventMouseMotion and _dragging_oven and step == "EVT01_PLACE_OVEN":
		var pos := Vector2(event.position)
		if Layout.STAGE_A_OVEN_WORKSPACE.has_point(Vector2i(pos)):
			_drag_pos = pos
			_paint_world()
		return
	if not event is InputEventMouseButton or event.button_index != MOUSE_BUTTON_LEFT:
		return

	var point := Vector2i(event.position)
	var regions := Layout.stage_a_logical_regions(step)

	if not event.pressed:
		if _dragging_oven and step == "EVT01_PLACE_OVEN":
			_dragging_oven = false
			if Layout.STAGE_A_OVEN_LEFT_SLOT.has_point(point) or (point.x >= 200 and point.x <= 248 and point.y >= 22 and point.y <= 72):
				_on_place_oven("left")
			elif Layout.STAGE_A_OVEN_RIGHT_SLOT.has_point(point) or (point.x > 248 and point.x <= 298 and point.y >= 22 and point.y <= 72):
				_on_place_oven("right")
			else:
				_paint_world()
			get_viewport().set_input_as_handled()
		return

	if not (regions[0].has_point(point) or regions[1].has_point(point)):
		return

	get_viewport().set_input_as_handled()
	match step:
		"EVT01_ARRIVAL":
			stage_a.begin_bakery_setup()
			_apply_hit_region()
			_sync_controls()
			_paint_world()
			_show_action_popover()
		"EVT01_PLACE_OVEN":
			if regions[0].has_point(point):
				_toggle_action_popover()
			elif Layout.STAGE_A_OVEN_STAGING.has_point(point):
				_dragging_oven = true
				_drag_pos = Vector2(point)
				_paint_world()
			elif Layout.STAGE_A_OVEN_LEFT_SLOT.has_point(point):
				_on_place_oven("left")
			elif Layout.STAGE_A_OVEN_RIGHT_SLOT.has_point(point):
				_on_place_oven("right")
			else:
				_show_action_popover()
		"EVT01_AWNING_AND_COUPLE":
			if Layout.STAGE_A_AWNING_CREAM_SWATCH.has_point(point):
				_on_choose_awning("cream")
			elif Layout.STAGE_A_AWNING_RED_SWATCH.has_point(point):
				_on_choose_awning("red")
			else:
				_toggle_action_popover()
		"EVT02_CHOOSE_DELIVERY":
			_toggle_action_popover()
		"EVT02_TRIP_30S":
			if regions[0].has_point(point):
				_toggle_action_popover()
		"STAGE_A_POST_PLAY":
			if not stage_a.is_replay and Layout.SUNRISE_ORDER_BUTTON.has_point(point):
				_on_oven_order_pressed()
			elif regions[1].has_point(point):
				_on_toggle_tray_at_door()
			elif regions[0].has_point(point):
				_toggle_action_popover()


func _place_window_above_dock(win: Window, logical_size: Vector2i) -> void:
	if not work_area.has_area():
		return
	var scale := _dpi / 96.0
	var decoration := (win.get_size_with_decorations() - win.size).max(Vector2i.ZERO)
	win.size = Vector2i((Vector2(logical_size) * scale).round()).min(work_area.size - decoration)
	var frame_offset := win.position - win.get_position_with_decorations()
	var outer_size := win.size + decoration
	var desired := Vector2i(dock.position.x, dock.position.y - outer_size.y - roundi(8 * scale))
	var max_origin := (work_area.end - outer_size).max(work_area.position)
	win.position = desired.clamp(work_area.position, max_origin) + frame_offset


func _show_action_popover() -> void:
	_sync_action_popover()
	if _desktop and work_area.has_area() and not _is_hidden():
		_place_window_above_dock(action_popover, POPOVER_SIZE)
		action_popover.show()
		_place_window_above_dock(action_popover, POPOVER_SIZE)


func _toggle_action_popover() -> void:
	if action_popover.visible:
		action_popover.hide()
	else:
		_show_action_popover()


func open_controls() -> void:
	_sync_controls()
	if _desktop and work_area.has_area():
		_place_window_above_dock(controls, PANEL_SIZE)
		controls.show()
		_place_window_above_dock(controls, PANEL_SIZE)
		controls.grab_focus()


func toggle_click_through() -> void:
	click_through = not click_through
	if _stage_a_active:
		stage_a.set_pref("click_through", click_through)
	_apply_hit_region()
	_sync_controls()


func next_display() -> void:
	if _desktop:
		screen_index = (screen_index + 1) % maxi(1, DisplayServer.get_screen_count())
		if _stage_a_active:
			stage_a.set_pref("screen_index", screen_index)
		refresh_layout()


func _set_anchor(index: int) -> void:
	anchor = index
	if _stage_a_active:
		stage_a.set_pref("anchor", anchor)
	if _desktop:
		refresh_layout()


func _on_tray_pressed(button: int, _position: Vector2i) -> void:
	if button == MOUSE_BUTTON_LEFT:
		open_controls()


func _on_menu(id: int) -> void:
	match id:
		Menu.OPEN: open_controls()
		Menu.HIDE:
			station_hidden = not station_hidden
			if _stage_a_active:
				stage_a.set_pref("station_hidden", station_hidden)
			_sync_visibility()
			_sync_controls()
		Menu.THROUGH: toggle_click_through()
		Menu.SOUND:
			sound_enabled = not sound_enabled
			AudioServer.set_bus_mute(0, not sound_enabled)
			if _stage_a_active:
				stage_a.set_pref("sound_enabled", sound_enabled)
			_sync_controls()
		Menu.QUIT: get_tree().quit()


func set_station_state(state: int, train_x: int = REST_X) -> void:
	_legacy_m1_mode = true
	_stage_a_active = false
	var state_changed := state != station_state
	station_state = state
	_train_x = train_x
	if state_changed:
		_apply_hit_region()
		_sync_controls()
	_paint_world()


func _paint_world() -> void:
	if _stage_a_active:
		var snap := {
			"event_step": stage_a.step(),
			"oven_slot": stage_a.oven_slot(),
			"awning_color": stage_a.awning_color(),
			"delivery_choice": stage_a.delivery_choice(),
			"tray_at_door": stage_a.tray_at_door(),
			"reward_claimed": stage_a.reward_claimed(),
			"is_replay": stage_a.is_replay,
			"replay_event_id": stage_a.replay_event_id,
			"replay_elapsed_ms": stage_a.replay_elapsed_ms,
			"anim_tick": _anim_tick,
			"carriage_x": stage_a.carriage_x(),
			"loco_x": stage_a.loco_x(),
			"dragging_oven": _dragging_oven,
			"drag_pos": _drag_pos,
			"oven_stamps": stage_a.oven_stamps(),
			"order_active": order.active,
			"order_meter": order.meter(),
			"order_feedback": order.feedback,
			"order_recipe": order.RECIPES[order.recipe],
			"arrival_roll_t": clampf(float(_arrival_elapsed_ms) / float(ARRIVAL_ROLL_MS), 0.0, 1.0),
		}
		world.call("update_stage_a", snap)
	else:
		world.call("update_station", station_state, _train_x)
	request_art_frame()


func send_train() -> void:
	_legacy_m1_mode = true
	_stage_a_active = false
	if station_state != Layout.State.IN_TRANSIT:
		_departed_ms = Time.get_ticks_msec()
		set_station_state(Layout.State.IN_TRANSIT)
		controls.hide()


func _process(delta: float) -> void:
	if _is_hidden():
		return
	if _stage_a_active:
		_process_stage_a(delta)
		return
	if station_state != Layout.State.IN_TRANSIT or _departed_ms < 0:
		return
	var elapsed := Time.get_ticks_msec() - _departed_ms
	if elapsed >= TRIP_MS:
		_departed_ms = -1
		set_station_state(Layout.State.ARRIVED_READY)
		return
	var x := 408
	if elapsed < LEG_MS:
		x = roundi(lerpf(REST_X, 408, float(elapsed) / LEG_MS))
	elif elapsed > TRIP_MS - LEG_MS:
		x = roundi(lerpf(-96, REST_X, float(elapsed - TRIP_MS + LEG_MS) / LEG_MS))
	if x != _train_x:
		set_station_state(station_state, x)


func _process_stage_a(delta: float) -> void:
	var needs_paint := false
	var step := stage_a.step()

	if step == "EVT01_ARRIVAL" and _arrival_elapsed_ms < ARRIVAL_ROLL_MS:
		_arrival_elapsed_ms = mini(ARRIVAL_ROLL_MS, _arrival_elapsed_ms + roundi(delta * 1000.0))
		needs_paint = true

	if stage_a.is_coupled() and stage_a.couple_progress < 1.0:
		stage_a.couple_progress = minf(1.0, stage_a.couple_progress + delta * 1.6)
		needs_paint = true

	if order.active:
		if order.advance(delta):
			_sync_controls()
		elif controls.visible:
			_update_order_prompt()
		needs_paint = true

	if stage_a.is_replay:
		var prev_replay := stage_a.is_replay
		var still_playing := stage_a.tick_replay(roundi(delta * 1000.0))
		needs_paint = true
		if prev_replay and not still_playing:
			_sync_controls()

	if step == "EVT02_TRIP_30S" and not stage_a.is_replay:
		var res := stage_a.tick_trip()
		if bool(res["completed"]):
			_last_trip_car_x = StageAState.CAR_COUPLED_X
			_apply_hit_region()
			_sync_controls()
			needs_paint = true
		elif int(res["train_x"]) != _last_trip_car_x:
			_last_trip_car_x = int(res["train_x"])
			needs_paint = true

	_anim_accum += delta
	if _anim_accum >= ANIM_STEP_SEC:
		_anim_accum -= ANIM_STEP_SEC
		_anim_tick = (_anim_tick + 1) % 240
		needs_paint = true

	if needs_paint:
		_paint_world()


func _on_oven_order_pressed() -> void:
	if stage_a.step() != "STAGE_A_POST_PLAY" or not stage_a.reward_claimed() or stage_a.is_replay:
		return
	if order.active:
		var recipe := order.lift()
		if recipe >= 0:
			if stage_a.award_oven_stamp(recipe):
				order.after_success(stage_a.oven_stamps())
			else:
				order.feedback = "Save failed"
	else:
		order.start(stage_a.oven_stamps())
		if action_popover.visible:
			action_popover.hide()
	_sync_controls()
	_paint_world()


func _on_build_bakery_pressed() -> void:
	if stage_a.begin_bakery_setup():
		_apply_hit_region()
		_sync_controls()
		_paint_world()


func _on_place_oven(slot: String) -> void:
	if stage_a.place_oven(slot):
		_dragging_oven = false
		_apply_hit_region()
		_sync_controls()
		if action_popover.visible:
			_sync_action_popover()
		_paint_world()


func _on_choose_awning(color: String) -> void:
	if stage_a.choose_awning(color):
		_apply_hit_region()
		_sync_controls()
		if action_popover.visible:
			_sync_action_popover()
		_paint_world()


func _on_select_delivery_in_controls(choice: String) -> void:
	if stage_a.select_delivery(choice):
		_sync_controls()


func _on_send_first_run_pressed() -> void:
	if stage_a.start_selected_run():
		_last_trip_car_x = StageAState.CAR_COUPLED_X
		action_popover.hide()
		controls.hide()
		_apply_hit_region()
		_sync_controls()
		_paint_world()


func _on_commit_delivery_from_popover(choice: String) -> void:
	if stage_a.choose_delivery(choice):
		_last_trip_car_x = StageAState.CAR_COUPLED_X
		action_popover.hide()
		_apply_hit_region()
		_sync_controls()
		_paint_world()


func _on_toggle_tray_at_door() -> void:
	if stage_a.toggle_tray_at_door():
		_sync_controls()
		if action_popover.visible:
			_sync_action_popover()
		_paint_world()


func _on_swap_oven_side() -> void:
	if stage_a.swap_oven_side():
		_sync_controls()
		if action_popover.visible:
			_sync_action_popover()
		_paint_world()


func _on_replay_event(event_id: String) -> void:
	if stage_a.start_replay(event_id):
		order.reset()
		_sync_controls()
		_paint_world()


func _on_qa_fast_trip_toggled(pressed: bool) -> void:
	stage_a.fast_trip = pressed
	_sync_controls()


func _on_qa_load_preset(preset_id: String) -> void:
	order.reset()
	_dragging_oven = false
	if preset_id == "fresh":
		stage_a.reset_to_fresh(true)
		_arrival_elapsed_ms = 0
	else:
		stage_a.apply_preset(preset_id, true)
		_arrival_elapsed_ms = ARRIVAL_ROLL_MS
	_apply_hit_region()
	_sync_controls()
	if action_popover.visible:
		_sync_action_popover()
	_paint_world()


func _sync_action_popover() -> void:
	var step := stage_a.step()
	pop_oven_row.visible = false
	pop_awning_row.visible = false
	pop_choice_row.visible = false
	pop_choice_sub.visible = false
	pop_post_row.visible = false
	match step:
		"EVT01_ARRIVAL", "EVT01_PLACE_OVEN":
			pop_title.text = "Build Bakery"
			pop_body.text = "I brought the oven. I seem to have forgotten the bakery.\nPlace the oven left or right"
			pop_oven_row.visible = true
		"EVT01_AWNING_AND_COUPLE":
			pop_title.text = "Pick Awning"
			pop_body.text = "Pick a bakery awning to couple the carriage."
			pop_awning_row.visible = true
		"EVT02_CHOOSE_DELIVERY":
			pop_title.text = "Two Breakfasts"
			pop_body.text = "Enough loaves for one stop first."
			pop_choice_row.visible = true
			pop_choice_sub.visible = true
		"EVT02_TRIP_30S":
			pop_title.text = "First Run"
			pop_body.text = "Nell is baking while Pip watches the line."
		"STAGE_A_POST_PLAY":
			pop_title.text = "Nell's Bakery"
			pop_body.text = "Bake Order: lift the loaf while the marker is in gold.
Each recipe earns a stamp on the station."
			pop_post_row.visible = true
			pop_tray_door.text = "Tray to Counter" if stage_a.tray_at_door() else "Share Crumbs at Door"


func _sync_controls() -> void:
	mode_button.text = "Enable Station Clicks" if click_through else "Click-Through Mode"
	menu.set_item_text(menu.get_item_index(Menu.HIDE), "Show Station" if station_hidden else "Hide Station")
	menu.set_item_checked(menu.get_item_index(Menu.THROUGH), click_through)
	menu.set_item_text(menu.get_item_index(Menu.SOUND), "Sound: On" if sound_enabled else "Sound: Off")

	if not _stage_a_active:
		var messages := ["A letter is waiting", "On the mail run", "A postcard has arrived!", "Delivery complete"]
		state_label.text = messages[station_state]
		nell_prompt_label.visible = false
		send_button.visible = true
		send_button.disabled = station_state == Layout.State.IN_TRANSIT
		stage_actions_box.visible = false
		ticket_book_box.visible = false
		qa_section_box.visible = false
		return

	send_button.visible = false
	stage_actions_box.visible = true
	ticket_book_box.visible = true
	qa_section_box.visible = true
	nell_prompt_label.visible = true

	var step := stage_a.step()
	match step:
		"EVT01_ARRIVAL":
			state_label.text = "01 · The Runaway Roll"
			nell_prompt_label.text = "I brought the oven. I seem to have forgotten the bakery."
		"EVT01_PLACE_OVEN":
			state_label.text = "01 · The Runaway Roll"
			nell_prompt_label.text = "Place the oven left or right"
		"EVT01_AWNING_AND_COUPLE":
			state_label.text = "01 · The Runaway Roll"
			nell_prompt_label.text = "Pick a bakery awning"
		"EVT02_CHOOSE_DELIVERY":
			state_label.text = "02 · Two Breakfasts"
			nell_prompt_label.text = "Enough loaves for one stop first."
		"EVT02_TRIP_30S":
			state_label.text = "First run · Baking..."
			nell_prompt_label.text = "Nell is baking while Pip watches the line."
		"STAGE_A_POST_PLAY":
			var outcome := "Landing Bell hung at the station" if stage_a.delivery_choice() == "dock_keeper" else "Two sparrows perched on the roof"
			state_label.text = "Nell's Bakery · " + outcome
			nell_prompt_label.text = "Pip and Nell are settled on the line."

	btn_build_bakery.visible = step == "EVT01_ARRIVAL"
	var show_oven := step in ["EVT01_PLACE_OVEN", "EVT01_AWNING_AND_COUPLE"]
	btn_oven_left.get_parent().visible = show_oven
	var show_awning := step == "EVT01_AWNING_AND_COUPLE"
	btn_awning_cream.get_parent().visible = show_awning
	var show_choice := step == "EVT02_CHOOSE_DELIVERY"
	choice_prompt_label.visible = show_choice
	choice_sub_label.visible = show_choice
	btn_choice_dock.get_parent().visible = show_choice
	btn_send_first_run.visible = show_choice
	if show_choice:
		var chosen := stage_a.delivery_choice()
		btn_choice_dock.text = "Selected: Dock Keeper" if chosen == "dock_keeper" else "Dock Keeper"
		btn_choice_birds.text = "Selected: Feed the Birds" if chosen == "birds" else "Feed the Birds"
		btn_send_first_run.disabled = not (chosen in ["dock_keeper", "birds"])
		btn_send_first_run.text = ("Send First Run (2s)" if stage_a.fast_trip else "Send First Run (%ds)" % (StageAState.DEFAULT_TRIP_MS / 1000.0))

	var show_post := step == "STAGE_A_POST_PLAY"
	_order_button.visible = show_post and stage_a.reward_claimed()
	_order_button.disabled = stage_a.is_replay
	_order_button.text = ("Lift " if order.active else "Bake ") + order.RECIPES[order.recipe if order.active or stage_a.oven_stamps() != 1 else 1]
	_order_button.tooltip_text = "Watch the station meter and lift when the marker reaches gold."
	if _order_button.visible and order.active:
		_update_order_prompt()
	elif _order_button.visible and not order.feedback.is_empty():
		nell_prompt_label.text = order.feedback
	btn_tray_door.get_parent().visible = show_post
	btn_tray_door.text = "Tray to Counter" if stage_a.tray_at_door() else "Share Crumbs at Door"

	btn_replay_01.disabled = not stage_a.can_replay_event("01") or stage_a.is_replay
	btn_replay_02.disabled = not stage_a.can_replay_event("02") or stage_a.is_replay
	qa_fast_trip_check.set_pressed_no_signal(stage_a.fast_trip)


func _update_order_prompt() -> void:
	if order.is_ready():
		nell_prompt_label.text = "Golden! Lift now."
	elif order.elapsed > order.READY_UNTIL[order.recipe]:
		nell_prompt_label.text = "A little too toasted."
	else:
		nell_prompt_label.text = "Warming up… lift when the marker reaches gold."


func _on_controls_window_input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_ESCAPE:
		controls.hide()
