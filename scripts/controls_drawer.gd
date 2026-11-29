extends Window

signal dispatch_requested()
signal auto_dispatch_toggled(enabled: bool)
signal focus_toggle_requested()
signal preset_selected(preset_index: int)
signal anchor_selected(anchor_index: int)
signal next_display_requested()
signal click_through_toggled()
signal mute_toggled()
signal weather_cycle_requested()
signal clickable_train_toggled(enabled: bool)
signal auto_hide_fullscreen_toggled(enabled: bool)
signal tab_changed(tab_index: int)

const Layout := preload("res://scripts/station_layout.gd")

const TAB_NAMES := ["Routes", "Trains", "Mail", "Decor", "Album", "Focus", "Settings"]

@onready var coins_label: Label = %CoinsLabel
@onready var stamps_label: Label = %StampsLabel
@onready var focus_badge: Label = %FocusBadge
@onready var mute_header_btn: Button = %MuteHeaderBtn
@onready var tab_container: TabContainer = %TabPages

@onready var state_label: Label = %State
@onready var send_button: Button = %Send
@onready var auto_check: CheckButton = %AutoDispatchCheck
@onready var focus_btn: Button = %FocusBtn
@onready var preset_button: OptionButton = %Preset
@onready var anchor_button: OptionButton = %Anchor
@onready var display_button: Button = %Display
@onready var mode_button: Button = %Mode
@onready var train_click_check: CheckButton = %TrainClickCheck
@onready var fullscreen_hide_check: CheckButton = %FullscreenHideCheck
@onready var weather_btn: Button = %WeatherBtn
@onready var tab_buttons_box: VBoxContainer = %TabButtons

var current_tab := 0
var _tab_buttons: Array[Button] = []


func _ready() -> void:
	close_requested.connect(hide)
	for i in range(TAB_NAMES.size()):
		var btn: Button = tab_buttons_box.get_node("TabBtn%d" % i)
		btn.pressed.connect(select_tab.bind(i))
		_tab_buttons.append(btn)

	preset_button.clear()
	preset_button.add_item("Full Width (Auto)", Layout.Preset.FULL_WIDTH)
	preset_button.add_item("Wide Strip (1360x136)", Layout.Preset.WIDE_1360)
	preset_button.add_item("Compact (720x120)", Layout.Preset.COMPACT_720)
	preset_button.item_selected.connect(func(idx: int) -> void: preset_selected.emit(idx))

	anchor_button.clear()
	anchor_button.add_item("Bottom Left", Layout.Anchor.LEFT)
	anchor_button.add_item("Bottom Center", Layout.Anchor.CENTER)
	anchor_button.add_item("Bottom Right", Layout.Anchor.RIGHT)
	anchor_button.item_selected.connect(func(idx: int) -> void: anchor_selected.emit(idx))

	send_button.pressed.connect(func() -> void: dispatch_requested.emit())
	auto_check.toggled.connect(func(on: bool) -> void: auto_dispatch_toggled.emit(on))
	focus_btn.pressed.connect(func() -> void: focus_toggle_requested.emit())
	display_button.pressed.connect(func() -> void: next_display_requested.emit())
	mode_button.pressed.connect(func() -> void: click_through_toggled.emit())
	mute_header_btn.pressed.connect(func() -> void: mute_toggled.emit())
	weather_btn.pressed.connect(func() -> void: weather_cycle_requested.emit())
	train_click_check.toggled.connect(func(on: bool) -> void: clickable_train_toggled.emit(on))
	fullscreen_hide_check.toggled.connect(func(on: bool) -> void: auto_hide_fullscreen_toggled.emit(on))

	select_tab(Layout.DrawerTab.ROUTES)


func _unhandled_key_input(event: InputEvent) -> void:
	if not visible or not event is InputEventKey or not event.pressed or event.echo:
		return
	var key := event as InputEventKey
	if key.keycode == KEY_ESCAPE:
		hide()
		get_viewport().set_input_as_handled()
		return
	if key.keycode >= KEY_1 and key.keycode <= KEY_7:
		select_tab(key.keycode - KEY_1)
		get_viewport().set_input_as_handled()


func select_tab(index: int) -> void:
	current_tab = clampi(index, 0, TAB_NAMES.size() - 1)
	tab_container.current_tab = current_tab
	for i in range(_tab_buttons.size()):
		_tab_buttons[i].button_pressed = (i == current_tab)
	tab_changed.emit(current_tab)


func get_tab_count() -> int:
	return tab_container.get_tab_count()


func get_tab_page(index: int) -> Control:
	return tab_container.get_tab_control(index)


func sync_shell_state(snapshot: Dictionary) -> void:
	var state := int(snapshot.get("state", Layout.State.IDLE_NEW_MAIL))
	var messages := ["A letter is waiting", "On the mail run", "A postcard has arrived!", "Delivery complete"]
	state_label.text = messages[clampi(state, 0, messages.size() - 1)]
	send_button.disabled = state == Layout.State.IN_TRANSIT

	var coins := int(snapshot.get("coins", 0))
	var stamps := int(snapshot.get("stamps", 0))
	coins_label.text = "%d Coins" % coins
	stamps_label.text = "★ %d Stamps" % stamps

	var focus_active := bool(snapshot.get("focus_active", false))
	var focus_rem := int(snapshot.get("focus_remaining_sec", 0))
	if focus_active:
		var mins := focus_rem / 60
		var secs := focus_rem % 60
		focus_badge.text = "Focus: %02d:%02d" % [mins, secs]
		focus_btn.text = "Stop Focus Run"
	else:
		focus_badge.text = "Focus: Off"
		focus_btn.text = "Start Express Run (25m)"

	var muted := bool(snapshot.get("muted", true))
	mute_header_btn.text = "Muted" if muted else "Audio On"

	auto_check.set_pressed_no_signal(bool(snapshot.get("auto_dispatch", false)))
	var preset := int(snapshot.get("preset", Layout.Preset.FULL_WIDTH))
	if preset_button.selected != preset:
		preset_button.select(preset)
	var anchor := int(snapshot.get("anchor", Layout.Anchor.CENTER))
	if anchor_button.selected != anchor:
		anchor_button.select(anchor)
	anchor_button.disabled = (preset == Layout.Preset.FULL_WIDTH)
	display_button.disabled = int(snapshot.get("screen_count", 1)) < 2

	var through := bool(snapshot.get("click_through", false))
	mode_button.text = "Enable Station Clicks" if through else "Click-Through Mode"
	train_click_check.set_pressed_no_signal(bool(snapshot.get("train_clickable", false)))
	fullscreen_hide_check.set_pressed_no_signal(bool(snapshot.get("auto_hide_fullscreen", true)))
	weather_btn.text = "Weather: %s" % String(snapshot.get("weather", "sun")).capitalize()
