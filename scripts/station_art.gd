extends Node2D

const Layout := preload("res://scripts/station_layout.gd")

const LEGACY_PLATFORM := preload("res://art/preview/station.png")
const STAGE_A_PLATFORM := preload("res://art/sunrise/sunrise_depot.svg")
const MAILBOX_FRAMES := [
	preload("res://art/preview/mailbox_mail.png"),
	preload("res://art/preview/mailbox_transit.png"),
	preload("res://art/preview/mailbox_postcard.png"),
	preload("res://art/preview/mailbox_done.png"),
]
const STAGE_A_MAILBOX_SHEET := preload("res://art/depot/mailbox_sheet.png")
const AWNING_CREAM := preload("res://art/sunrise/awning_cream.svg")
const AWNING_RED := preload("res://art/sunrise/awning_red.svg")
const NELL_BAKE_SHEET := preload("res://art/stage_a/nell_bake_loop_sheet.png")
const NELL_SERVE_SHEET := preload("res://art/stage_a/nell_serve_door_sheet.png")
const PIP_IDLE_SHEET := preload("res://art/characters/pip_idle_sheet.png")
const PIP_TAIL_BLOCK_SHEET := preload("res://art/stage_a/pip_tail_block_sheet.png")
const PIP_CRUMB_HAPPY_SHEET := preload("res://art/stage_a/pip_crumb_happy_sheet.png")

@onready var stage_a_root: Node2D = $StageA
@onready var dock_bell: Sprite2D = $StageA/DockBell
@onready var carriage: Node2D = $StageA/Carriage
@onready var slot_left_outline: Panel = $StageA/Carriage/SlotLeftOutline
@onready var slot_right_outline: Panel = $StageA/Carriage/SlotRightOutline
@onready var prep_table: Sprite2D = $StageA/Carriage/PrepTable
@onready var oven: Sprite2D = $StageA/Carriage/Oven
@onready var door_loaf: Sprite2D = $StageA/Carriage/DoorLoaf
@onready var nell_inside: Sprite2D = $StageA/Carriage/NellInside
@onready var awning: Sprite2D = $StageA/Carriage/Awning
@onready var wheels: Sprite2D = $StageA/Carriage/Wheels
@onready var sparrows: Sprite2D = $StageA/Carriage/Sparrows
@onready var loco: Sprite2D = $StageA/Loco
@onready var smoke_puff: Sprite2D = $StageA/SmokePuff
@onready var suitcase: Sprite2D = $StageA/Suitcase
@onready var loaf_roll: Sprite2D = $StageA/LoafRoll
@onready var nell_platform: Sprite2D = $StageA/NellPlatform
@onready var pip: Sprite2D = $StageA/Pip
@onready var oven_staging: Sprite2D = $StageA/OvenStaging
@onready var awning_swatches: Node2D = $StageA/AwningSwatches


@onready var bakery_counter: Node2D = $SunriseCounter


func update_station(state: int, train_x: int) -> void:
	stage_a_root.visible = false
	bakery_counter.hide()
	$Platform.texture = LEGACY_PLATFORM
	$Train.visible = train_x < Layout.CANVAS.x
	$Train.position = Vector2(train_x, 40)
	$Mailbox.texture = MAILBOX_FRAMES[state]
	$Mailbox.hframes = 1
	$Mailbox.frame = 0
	$Mailbox.position = Vector2(112, 34)
	$Loaf.visible = state == Layout.State.POST_DELIVERY_M2
	$Pill.visible = Layout.shows_pill(state)
	$Pill.offset_left = 96.0
	$Pill.offset_top = 10.0
	$Pill.offset_right = 176.0
	$Pill.offset_bottom = 28.0
	$Pill/Text.text = "Read Postcard" if state == Layout.State.ARRIVED_READY else "Open Mail"


func update_stage_a(snapshot: Dictionary) -> void:
	stage_a_root.visible = true
	$Platform.texture = STAGE_A_PLATFORM
	$Train.visible = false
	$Loaf.visible = false

	var step: String = str(snapshot.get("event_step", "EVT01_ARRIVAL"))
	var oven_slot: String = str(snapshot.get("oven_slot", "none"))
	var awning_color: String = str(snapshot.get("awning_color", "none"))
	var delivery: String = str(snapshot.get("delivery_choice", "none"))
	var tray_at_door: bool = bool(snapshot.get("tray_at_door", false))
	var reward_claimed: bool = bool(snapshot.get("reward_claimed", false))
	var is_replay: bool = bool(snapshot.get("is_replay", false))
	var replay_id: String = str(snapshot.get("replay_event_id", ""))
	var replay_ms: int = int(snapshot.get("replay_elapsed_ms", 0))
	var anim_tick: int = int(snapshot.get("anim_tick", 0))
	var car_x: int = int(snapshot.get("carriage_x", 200))
	var loco_x: int = int(snapshot.get("loco_x", 307))
	var dragging_oven: bool = bool(snapshot.get("dragging_oven", false))
	var drag_pos: Vector2 = snapshot.get("drag_pos", Vector2(176, 42))
	bakery_counter.visible = step == "STAGE_A_POST_PLAY" and reward_claimed and not is_replay
	if bakery_counter.visible:
		bakery_counter.update_order(snapshot)
	var arrival_roll_t: float = float(snapshot.get("arrival_roll_t", 1.0))

	# Mailbox (28x34 @ 114, 36)
	$Mailbox.texture = STAGE_A_MAILBOX_SHEET
	$Mailbox.hframes = 3
	$Mailbox.position = Vector2(114, 36)
	if step == "STAGE_A_POST_PLAY" and reward_claimed:
		$Mailbox.frame = 2
	elif step in ["EVT01_ARRIVAL", "EVT01_PLACE_OVEN", "EVT01_AWNING_AND_COUPLE", "EVT02_CHOOSE_DELIVERY"]:
		$Mailbox.frame = 1
	else:
		$Mailbox.frame = 0

	# Pill (92x20 @ 86, 8)
	$Pill.offset_left = 86.0
	$Pill.offset_top = 8.0
	$Pill.offset_right = 178.0
	$Pill.offset_bottom = 28.0
	if is_replay:
		$Pill.visible = false
	else:
		$Pill.visible = Layout.stage_a_shows_pill(step)
		match step:
			"EVT01_ARRIVAL":
				$Pill/Text.text = "Build Bakery"
			"EVT01_PLACE_OVEN":
				$Pill/Text.text = "Place Oven"
			"EVT01_AWNING_AND_COUPLE":
				$Pill/Text.text = "Pick Awning"
			"EVT02_CHOOSE_DELIVERY":
				$Pill/Text.text = "Two Breakfasts"
			_:
				$Pill.visible = false

	# Carriage & Locomotive positions
	carriage.position = Vector2(car_x, 26)
	carriage.visible = car_x < Layout.CANVAS.x and car_x > -104
	loco.position = Vector2(loco_x, 36)
	loco.visible = loco_x < Layout.CANVAS.x and loco_x > -64
	var moving := step == "EVT02_TRIP_30S" or (is_replay and replay_id == "02" and car_x < 212) or (car_x > 200 and car_x < 212)
	loco.frame = (anim_tick % 2) if moving or step != "EVT01_ARRIVAL" else 0
	wheels.frame = (anim_tick % 4) if moving else 0

	# Smoke puff above locomotive chimney
	smoke_puff.visible = loco.visible
	smoke_puff.position = Vector2(loco_x + 30, 20 - (anim_tick % 3))
	smoke_puff.frame = anim_tick % 4

	# Event 01 replay override
	var show_arrival_props := (step == "EVT01_ARRIVAL") or (is_replay and replay_id == "01")
	var show_setup_props := (step in ["EVT01_PLACE_OVEN", "EVT01_AWNING_AND_COUPLE"]) and not is_replay

	# Interior slots & oven
	slot_left_outline.visible = (step == "EVT01_PLACE_OVEN") and not is_replay
	slot_right_outline.visible = (step == "EVT01_PLACE_OVEN") and not is_replay

	var effective_oven := "none" if show_arrival_props else oven_slot
	oven.visible = effective_oven in ["left", "right"]
	if oven.visible:
		oven.position = Vector2(8 if effective_oven == "left" else 56, 10)
		var is_baking := step in ["EVT02_CHOOSE_DELIVERY", "EVT02_TRIP_30S", "STAGE_A_POST_PLAY"]
		oven.frame = (1 + (anim_tick % 3)) if is_baking else 0

	prep_table.visible = effective_oven in ["left", "right"]
	if prep_table.visible:
		prep_table.position = Vector2(56 if effective_oven == "left" else 8, 10)
		var has_loaves := step in ["EVT02_CHOOSE_DELIVERY", "EVT02_TRIP_30S", "STAGE_A_POST_PLAY"]
		prep_table.frame = 1 if has_loaves else 0

	var serving_at_door := (step == "STAGE_A_POST_PLAY") and tray_at_door and not is_replay
	door_loaf.visible = serving_at_door and effective_oven in ["left", "right"]

	# Nell inside carriage
	nell_inside.visible = effective_oven in ["left", "right"]
	if nell_inside.visible:
		if serving_at_door:
			nell_inside.texture = NELL_SERVE_SHEET
			nell_inside.hframes = 4
			nell_inside.flip_h = false
			nell_inside.position = Vector2(8, 7)
			nell_inside.frame = anim_tick % 4
		else:
			nell_inside.texture = NELL_BAKE_SHEET
			nell_inside.hframes = 6
			nell_inside.flip_h = (effective_oven == "right")
			nell_inside.position = Vector2(38 if effective_oven == "right" else 26, 7)
			nell_inside.frame = anim_tick % 6

	# Awning & Swatches
	var effective_awning := "none" if show_arrival_props else awning_color
	awning.visible = effective_awning in ["cream", "red"]
	if effective_awning == "cream":
		awning.texture = AWNING_CREAM
	elif effective_awning == "red":
		awning.texture = AWNING_RED
	awning_swatches.visible = (step == "EVT01_AWNING_AND_COUPLE") and not is_replay

	# Staging oven (during EVT01_PLACE_OVEN)
	oven_staging.visible = (step == "EVT01_PLACE_OVEN") and not is_replay
	if oven_staging.visible:
		if dragging_oven:
			oven_staging.position = drag_pos - Vector2(16, 14)
		else:
			oven_staging.position = Vector2(176, 42)
		oven_staging.frame = 0

	# Platform arrival props (Suitcase, LoafRoll, NellPlatform)
	suitcase.visible = show_arrival_props or show_setup_props
	nell_platform.visible = show_arrival_props or (step == "EVT01_PLACE_OVEN" and not is_replay)
	if nell_platform.visible:
		nell_platform.frame = anim_tick % 4

	loaf_roll.visible = show_arrival_props
	if loaf_roll.visible:
		var t := clampf(float(replay_ms) / 2200.0, 0.0, 1.0) if (is_replay and replay_id == "01") else arrival_roll_t
		loaf_roll.position = Vector2(roundi(lerpf(202.0, 168.0, t)), 58)
		loaf_roll.frame = (anim_tick % 4) if t < 1.0 else 0

	# Pip on platform
	if show_arrival_props:
		pip.texture = PIP_TAIL_BLOCK_SHEET
		pip.hframes = 4
		pip.position = Vector2(146, 38)
		pip.frame = anim_tick % 4
	elif serving_at_door:
		pip.texture = PIP_CRUMB_HAPPY_SHEET
		pip.hframes = 4
		pip.position = Vector2(180, 38)
		pip.frame = anim_tick % 4
	else:
		pip.texture = PIP_IDLE_SHEET
		pip.hframes = 4
		pip.position = Vector2(154, 38)
		pip.frame = anim_tick % 4

	# Consequences (Outcome A: Dock Bell @ 96,28 | Outcome B: 2 Roof Sparrows @ car + (24,-14) = 236,12)
	var show_outcome := reward_claimed and (not is_replay or (replay_id == "02" and replay_ms >= 1800))
	dock_bell.visible = show_outcome and delivery == "dock_keeper"
	if dock_bell.visible:
		dock_bell.frame = anim_tick % 4

	sparrows.visible = show_outcome and delivery == "birds"
	if sparrows.visible:
		sparrows.frame = anim_tick % 4
