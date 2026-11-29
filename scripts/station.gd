extends Node

const Layout := preload("res://scripts/station_layout.gd")
const TRIP_MS := 8000
const LEG_MS := 1400
const REST_X := 176
const PANEL_SIZE := Vector2i(440, 340)
enum Menu { OPEN, HIDE, THROUGH, SOUND, QUIT }

@onready var art: SubViewport = $Artwork
@onready var world: Node2D = $Artwork/World
@onready var controls: Window = $Controls
@onready var tray: StatusIndicator = $Tray
@onready var menu: PopupMenu = $Tray/Menu
@onready var state_label: Label = controls.get_node("%State")
@onready var send_button: Button = controls.get_node("%Send")
@onready var mode_button: Button = controls.get_node("%Mode")
@onready var display_button: Button = controls.get_node("%Display")
@onready var anchor_button: OptionButton = controls.get_node("%Anchor")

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
	anchor_button.add_item("Bottom Left")
	anchor_button.add_item("Bottom Center")
	anchor_button.add_item("Bottom Right")
	anchor_button.select(anchor)
	anchor_button.item_selected.connect(_set_anchor)
	send_button.pressed.connect(send_train)
	mode_button.pressed.connect(toggle_click_through)
	display_button.pressed.connect(next_display)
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
	_sync_controls()
	_paint_world()


func refresh_layout() -> void:
	var count := DisplayServer.get_screen_count()
	if count < 1:
		return
	if count != _screen_count or screen_index >= count:
		screen_index = DisplayServer.get_primary_screen()
		_screen_count = count
	display_button.disabled = count < 2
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
	var rect := Layout.station_rect(screen, work, dpi, anchor, auto_hide)
	if dock != rect or work_area != work or _dpi != dpi or root.size != rect.size or root.position != rect.position:
		work_area = work
		dock = rect
		_dpi = dpi
		root.position = rect.position
		root.size = rect.size
		_apply_hit_region()
		if controls.visible:
			_place_controls()
		request_art_frame()
	var fullscreen: bool = _layer.call("has_fullscreen_window", _owner_handle)
	if fullscreen != _fullscreen:
		_fullscreen = fullscreen
		_sync_visibility()


func _apply_hit_region() -> void:
	if not _desktop:
		return
	var regions := Layout.hit_regions(get_window().size, station_state, click_through or _is_hidden())
	if not _layer.call("set_hit_regions", _owner_handle, regions[0], regions[1]):
		_fail("Could not set the station input region.")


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
	if click_through or _is_hidden() or not event is InputEventMouseButton:
		return
	if event.button_index != MOUSE_BUTTON_LEFT or not event.pressed:
		return
	var point := Vector2i(event.position)
	var regions := Layout.hit_regions(Layout.CANVAS, station_state, false)
	if regions[0].has_point(point) or regions[1].has_point(point):
		get_viewport().set_input_as_handled()
		open_controls()


func _place_controls() -> void:
	var scale := _dpi / 96.0
	var decoration := (controls.get_size_with_decorations() - controls.size).max(Vector2i.ZERO)
	controls.size = Vector2i((Vector2(PANEL_SIZE) * scale).round()).min(work_area.size - decoration)
	var frame_offset := controls.position - controls.get_position_with_decorations()
	var outer_size := controls.size + decoration
	var desired := Vector2i(dock.position.x, dock.position.y - outer_size.y - roundi(8 * scale))
	var max_origin := (work_area.end - outer_size).max(work_area.position)
	controls.position = desired.clamp(work_area.position, max_origin) + frame_offset


func open_controls() -> void:
	if _desktop and work_area.has_area():
		_place_controls()
		controls.show()
		_place_controls()
		controls.grab_focus()


func toggle_click_through() -> void:
	click_through = not click_through
	_apply_hit_region()
	_sync_controls()


func next_display() -> void:
	if _desktop:
		screen_index = (screen_index + 1) % maxi(1, DisplayServer.get_screen_count())
		refresh_layout()


func _set_anchor(index: int) -> void:
	anchor = index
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
			_sync_visibility()
			_sync_controls()
		Menu.THROUGH: toggle_click_through()
		Menu.SOUND:
			sound_enabled = not sound_enabled
			AudioServer.set_bus_mute(0, not sound_enabled)
			_sync_controls()
		Menu.QUIT: get_tree().quit()


func set_station_state(state: int, train_x: int = REST_X) -> void:
	var state_changed := state != station_state
	station_state = state
	_train_x = train_x
	if state_changed:
		_apply_hit_region()
		_sync_controls()
	_paint_world()


func _paint_world() -> void:
	world.call("update_station", station_state, _train_x)
	request_art_frame()


func send_train() -> void:
	if station_state != Layout.State.IN_TRANSIT:
		_departed_ms = Time.get_ticks_msec()
		set_station_state(Layout.State.IN_TRANSIT)
		controls.hide()


func _process(_delta: float) -> void:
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


func _sync_controls() -> void:
	var messages := ["A letter is waiting", "On the mail run", "A postcard has arrived!", "Delivery complete"]
	state_label.text = messages[station_state]
	send_button.disabled = station_state == Layout.State.IN_TRANSIT
	mode_button.text = "Enable Station Clicks" if click_through else "Click-Through Mode"
	menu.set_item_text(menu.get_item_index(Menu.HIDE), "Show Station" if station_hidden else "Hide Station")
	menu.set_item_checked(menu.get_item_index(Menu.THROUGH), click_through)
	menu.set_item_text(menu.get_item_index(Menu.SOUND), "Sound: On" if sound_enabled else "Sound: Off")
