extends RefCounted

const StageASave := preload("res://scripts/stage_a/stage_a_save.gd")

const DEFAULT_TRIP_MS := StageASave.FIRST_RUN_MS
const FAST_TRIP_MS := 2000
const MAX_LEG_MS := 1400
const CAR_UNCOUPLED_X := 200
const CAR_COUPLED_X := 212
const LOCO_REST_X := 307
const OFFSCREEN_RIGHT_CAR_X := 408
const OFFSCREEN_LEFT_CAR_X := -160
const REPLAY_01_MS := 4200
const REPLAY_02_MS := 3000

var save_path: String = StageASave.DEFAULT_SAVE_PATH
var fast_trip: bool = false
var data: Dictionary = StageASave.default_data()

var is_replay: bool = false
var replay_event_id: String = ""
var replay_elapsed_ms: int = 0
var couple_progress: float = 1.0


static func now_unix_ms() -> int:
	return roundi(Time.get_unix_time_from_system() * 1000.0)


func load_from_disk(path: String = StageASave.DEFAULT_SAVE_PATH) -> String:
	save_path = path
	var res := StageASave.load_with_recovery(save_path)
	data = res["data"]
	couple_progress = 1.0
	is_replay = false
	replay_event_id = ""
	replay_elapsed_ms = 0
	if step() == "EVT02_TRIP_30S":
		var now_ms := now_unix_ms()
		var departed := int(data.get("trip_departed_unix_ms", 0))
		if departed > now_ms:
			data["trip_departed_unix_ms"] = now_ms
			StageASave.save_atomic(data, save_path)
		tick_trip(now_ms)
	return str(res["source"])


func apply_preset(preset_id: String, persist: bool = true) -> void:
	is_replay = false
	replay_event_id = ""
	replay_elapsed_ms = 0
	var old_prefs: Dictionary = (data.get("prefs", {}) as Dictionary).duplicate(true)
	data = StageASave.preset_data(preset_id)
	if not old_prefs.is_empty():
		data["prefs"] = old_prefs
	couple_progress = 1.0
	if persist:
		StageASave.save_atomic(data, save_path)


func reset_to_fresh(persist: bool = true) -> void:
	is_replay = false
	replay_event_id = ""
	replay_elapsed_ms = 0
	var old_prefs: Dictionary = (data.get("prefs", {}) as Dictionary).duplicate(true)
	data = StageASave.reset_save(save_path)
	if not old_prefs.is_empty():
		data["prefs"] = old_prefs
	couple_progress = 0.0
	if persist:
		StageASave.save_atomic(data, save_path)


func step() -> String:
	return StageASave.normalize_step(str(data.get("event_step", "EVT01_ARRIVAL")))


func oven_slot() -> String:
	return str(data.get("oven_slot", "none"))


func awning_color() -> String:
	return str(data.get("awning_color", "none"))


func delivery_choice() -> String:
	return str(data.get("delivery_choice", "none"))


func tray_at_door() -> bool:
	return bool(data.get("tray_at_door", false))


func reward_claimed() -> bool:
	return bool(data.get("reward_claimed", false))


func oven_stamps() -> int:
	return int(data.get("oven_stamps", 0))


func award_oven_stamp(recipe: int) -> bool:
	if step() != "STAGE_A_POST_PLAY" or not reward_claimed() or is_replay or recipe < 0 or recipe > 1:
		return false
	var mask := 1 << recipe
	if oven_stamps() & mask != 0:
		return true
	# Publish the visual reward only after its save succeeds.
	var updated := data.duplicate(true)
	updated["oven_stamps"] = oven_stamps() | mask
	if not StageASave.save_atomic(updated, save_path):
		return false
	data = updated
	return true


func active_trip_id() -> int:
	return int(data.get("active_trip_id", 0))


func claimed_trip_ids() -> Array:
	return data.get("claimed_trip_ids", [])


func completed_events() -> Array:
	return data.get("completed_events", [])


func prefs() -> Dictionary:
	return data.get("prefs", {})


func can_replay_event(event_id: String) -> bool:
	return event_id in completed_events()


func begin_bakery_setup() -> bool:
	if step() != "EVT01_ARRIVAL":
		return false
	data["event_step"] = "EVT01_PLACE_OVEN"
	return StageASave.save_atomic(data, save_path)


func place_oven(slot: String) -> bool:
	if not (slot in ["left", "right"]):
		return false
	var current := step()
	if current in ["EVT01_ARRIVAL", "EVT01_PLACE_OVEN"]:
		data["oven_slot"] = slot
		data["event_step"] = "EVT01_AWNING_AND_COUPLE"
		couple_progress = 0.0
		return StageASave.save_atomic(data, save_path)
	if current in ["EVT01_AWNING_AND_COUPLE", "EVT02_CHOOSE_DELIVERY", "STAGE_A_POST_PLAY"]:
		data["oven_slot"] = slot
		return StageASave.save_atomic(data, save_path)
	return false


func swap_oven_side() -> bool:
	var current_oven := oven_slot()
	if current_oven == "none":
		return false
	var next_slot := "right" if current_oven == "left" else "left"
	return place_oven(next_slot)


func choose_awning(color: String) -> bool:
	if not (color in ["cream", "red"]):
		return false
	var current := step()
	if current == "EVT01_AWNING_AND_COUPLE":
		data["awning_color"] = color
		data["event_step"] = "EVT02_CHOOSE_DELIVERY"
		var completed: Array = completed_events()
		if not ("01" in completed):
			completed.append("01")
		data["completed_events"] = completed
		couple_progress = 0.0
		return StageASave.save_atomic(data, save_path)
	if current in ["EVT02_CHOOSE_DELIVERY", "STAGE_A_POST_PLAY"]:
		data["awning_color"] = color
		return StageASave.save_atomic(data, save_path)
	return false


func select_delivery(choice: String) -> bool:
	if not (choice in ["dock_keeper", "birds"]):
		return false
	if step() != "EVT02_CHOOSE_DELIVERY":
		return false
	data["delivery_choice"] = choice
	return StageASave.save_atomic(data, save_path)


func choose_delivery(choice: String, current_unix_ms: int = -1) -> bool:
	if not (choice in ["dock_keeper", "birds"]):
		return false
	if step() != "EVT02_CHOOSE_DELIVERY":
		return false
	var now_ms := current_unix_ms if current_unix_ms >= 0 else now_unix_ms()
	var duration := FAST_TRIP_MS if fast_trip else DEFAULT_TRIP_MS
	data["delivery_choice"] = choice
	data["active_trip_id"] = 1
	data["trip_departed_unix_ms"] = now_ms
	data["trip_duration_ms"] = duration
	data["event_step"] = "EVT02_TRIP_30S"
	couple_progress = 1.0
	return StageASave.save_atomic(data, save_path)


func start_selected_run(current_unix_ms: int = -1) -> bool:
	var choice := delivery_choice()
	if not (choice in ["dock_keeper", "birds"]):
		choice = "dock_keeper"
	return choose_delivery(choice, current_unix_ms)


func trip_leg_ms(duration_ms: int) -> int:
	return mini(MAX_LEG_MS, maxi(200, roundi(float(duration_ms) * 0.35)))


func tick_trip(current_unix_ms: int = -1) -> Dictionary:
	if step() != "EVT02_TRIP_30S":
		return { "active": false, "completed": false, "elapsed_ms": 0, "train_x": carriage_x(current_unix_ms) }
	var now_ms := current_unix_ms if current_unix_ms >= 0 else now_unix_ms()
	var departed := int(data.get("trip_departed_unix_ms", 0))
	if departed <= 0:
		departed = now_ms
		data["trip_departed_unix_ms"] = departed
	elif departed > now_ms:
		departed = now_ms
		data["trip_departed_unix_ms"] = departed
	var duration := maxi(200, int(data.get("trip_duration_ms", DEFAULT_TRIP_MS)))
	var elapsed := maxi(0, now_ms - departed)
	if elapsed >= duration:
		var did_complete := complete_trip()
		return { "active": false, "completed": did_complete, "elapsed_ms": elapsed, "train_x": CAR_COUPLED_X }
	return { "active": true, "completed": false, "elapsed_ms": elapsed, "train_x": _trip_car_x(elapsed, duration) }


func complete_trip() -> bool:
	var trip_id := active_trip_id()
	var claimed := claimed_trip_ids()
	if reward_claimed() or trip_id <= 0 or (trip_id in claimed):
		return false
	claimed.append(trip_id)
	data["claimed_trip_ids"] = claimed
	data["reward_claimed"] = true
	data["active_trip_id"] = 0
	data["trip_departed_unix_ms"] = 0
	data["event_step"] = "STAGE_A_POST_PLAY"
	data["completed_events"] = ["01", "02"]
	return StageASave.save_atomic(data, save_path)


func toggle_tray_at_door() -> bool:
	if step() != "STAGE_A_POST_PLAY":
		return false
	data["tray_at_door"] = not tray_at_door()
	return StageASave.save_atomic(data, save_path)


func set_pref(key: String, value: Variant) -> bool:
	var p: Dictionary = prefs()
	if p.get(key) == value:
		return true
	p[key] = value
	data["prefs"] = p
	return StageASave.save_atomic(data, save_path)


func start_replay(event_id: String) -> bool:
	if not can_replay_event(event_id):
		return false
	is_replay = true
	replay_event_id = event_id
	replay_elapsed_ms = 0
	return true


func stop_replay() -> void:
	is_replay = false
	replay_event_id = ""
	replay_elapsed_ms = 0


func tick_replay(delta_ms: int) -> bool:
	if not is_replay:
		return false
	replay_elapsed_ms += maxi(0, delta_ms)
	var limit := REPLAY_01_MS if replay_event_id == "01" else REPLAY_02_MS
	if replay_elapsed_ms >= limit:
		stop_replay()
		return false
	return true


func _trip_car_x(elapsed: int, duration: int) -> int:
	var leg := trip_leg_ms(duration)
	if elapsed < leg:
		return roundi(lerpf(float(CAR_COUPLED_X), float(OFFSCREEN_RIGHT_CAR_X), float(elapsed) / float(leg)))
	if elapsed > duration - leg:
		return roundi(lerpf(float(OFFSCREEN_LEFT_CAR_X), float(CAR_COUPLED_X), float(elapsed - duration + leg) / float(leg)))
	return OFFSCREEN_RIGHT_CAR_X


func is_coupled() -> bool:
	if is_replay:
		return replay_event_id == "02"
	return step() in ["EVT02_CHOOSE_DELIVERY", "EVT02_TRIP_30S", "STAGE_A_POST_PLAY"]


func carriage_x(current_unix_ms: int = -1) -> int:
	if is_replay:
		if replay_event_id == "01":
			return CAR_UNCOUPLED_X
		var t := clampf(float(replay_elapsed_ms) / float(REPLAY_02_MS), 0.0, 1.0)
		return roundi(lerpf(float(OFFSCREEN_LEFT_CAR_X), float(CAR_COUPLED_X), minf(1.0, t * 1.6)))
	match step():
		"EVT01_ARRIVAL", "EVT01_PLACE_OVEN", "EVT01_AWNING_AND_COUPLE":
			return CAR_UNCOUPLED_X
		"EVT02_TRIP_30S":
			var now_ms := current_unix_ms if current_unix_ms >= 0 else now_unix_ms()
			var departed := int(data.get("trip_departed_unix_ms", now_ms))
			var duration := maxi(200, int(data.get("trip_duration_ms", DEFAULT_TRIP_MS)))
			return _trip_car_x(maxi(0, now_ms - departed), duration)
		_:
			return roundi(lerpf(float(CAR_UNCOUPLED_X), float(CAR_COUPLED_X), couple_progress))


func loco_x(current_unix_ms: int = -1) -> int:
	if is_replay:
		if replay_event_id == "01":
			return LOCO_REST_X
		return carriage_x(current_unix_ms) + (LOCO_REST_X - CAR_COUPLED_X)
	if step() == "EVT02_TRIP_30S":
		return carriage_x(current_unix_ms) + (LOCO_REST_X - CAR_COUPLED_X)
	return LOCO_REST_X
