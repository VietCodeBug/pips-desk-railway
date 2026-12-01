extends RefCounted

const DEFAULT_SAVE_PATH := "user://sunrise_stage_a_save.json"
const SCHEMA_VERSION := 1
const FIRST_RUN_MS := 8000

const VALID_STEPS := [
	"EVT01_ARRIVAL",
	"EVT01_PLACE_OVEN",
	"EVT01_AWNING_AND_COUPLE",
	"EVT02_CHOOSE_DELIVERY",
	"EVT02_TRIP_30S",
	"STAGE_A_POST_PLAY",
]
const VALID_OVENS := ["none", "left", "right"]
const VALID_AWNINGS := ["none", "cream", "red"]
const VALID_DELIVERIES := ["none", "dock_keeper", "birds"]


static func resolve_path(raw_path: String) -> String:
	var target := raw_path.strip_edges()
	if target.is_empty():
		target = DEFAULT_SAVE_PATH
	if target.begins_with("user://") or target.begins_with("res://"):
		return ProjectSettings.globalize_path(target)
	return target


static func default_data() -> Dictionary:
	return {
		"schema_version": SCHEMA_VERSION,
		"save_seq": 0,
		"event_step": "EVT01_ARRIVAL",
		"oven_slot": "none",
		"awning_color": "none",
		"delivery_choice": "none",
		"tray_at_door": false,
		"active_trip_id": 0,
		"trip_departed_unix_ms": 0,
		"trip_duration_ms": FIRST_RUN_MS,
		"reward_claimed": false,
		"oven_stamps": 0,
		"claimed_trip_ids": [],
		"completed_events": [],
		"prefs": {
			"anchor": 0,
			"screen_index": 0,
			"sound_enabled": false,
			"station_hidden": false,
			"click_through": false,
		},
	}


static func preset_data(preset_id: String) -> Dictionary:
	var data := default_data()
	match preset_id.to_lower().strip_edges():
		"bell":
			data["event_step"] = "STAGE_A_POST_PLAY"
			data["oven_slot"] = "left"
			data["awning_color"] = "red"
			data["delivery_choice"] = "dock_keeper"
			data["tray_at_door"] = false
			data["reward_claimed"] = true
			data["claimed_trip_ids"] = [1]
			data["completed_events"] = ["01", "02"]
		"birds":
			data["event_step"] = "STAGE_A_POST_PLAY"
			data["oven_slot"] = "right"
			data["awning_color"] = "cream"
			data["delivery_choice"] = "birds"
			data["tray_at_door"] = true
			data["reward_claimed"] = true
			data["claimed_trip_ids"] = [1]
			data["completed_events"] = ["01", "02"]
		_:
			pass
	return data


static func normalize_step(step: String) -> String:
	match step:
		"EVT01_AWNING":
			return "EVT01_AWNING_AND_COUPLE"
		"EVT02_CHOICE":
			return "EVT02_CHOOSE_DELIVERY"
		"EVT02_IN_TRANSIT":
			return "EVT02_TRIP_30S"
		"STAGE_A_COMPLETE":
			return "STAGE_A_POST_PLAY"
		_:
			return step if step in VALID_STEPS else "EVT01_ARRIVAL"


static func sanitize(raw: Dictionary) -> Dictionary:
	var out := default_data()
	out["schema_version"] = SCHEMA_VERSION
	out["save_seq"] = maxi(0, int(raw.get("save_seq", 0)))
	out["event_step"] = normalize_step(str(raw.get("event_step", "EVT01_ARRIVAL")))

	var oven := str(raw.get("oven_slot", "none"))
	out["oven_slot"] = oven if oven in VALID_OVENS else "none"

	var awning := str(raw.get("awning_color", "none"))
	out["awning_color"] = awning if awning in VALID_AWNINGS else "none"

	var delivery := str(raw.get("delivery_choice", "none"))
	out["delivery_choice"] = delivery if delivery in VALID_DELIVERIES else "none"

	out["tray_at_door"] = bool(raw.get("tray_at_door", false))
	out["active_trip_id"] = maxi(0, int(raw.get("active_trip_id", 0)))
	out["trip_departed_unix_ms"] = maxi(0, int(raw.get("trip_departed_unix_ms", 0)))
	out["trip_duration_ms"] = maxi(100, int(raw.get("trip_duration_ms", 30000)))
	out["reward_claimed"] = bool(raw.get("reward_claimed", false))
	var stamps: Variant = raw.get("oven_stamps", 0)
	if (stamps is int or stamps is float) and out["event_step"] == "STAGE_A_POST_PLAY" and out["reward_claimed"]:
		out["oven_stamps"] = clampi(int(stamps), 0, 3)

	var claimed: Array = []
	var raw_claimed: Variant = raw.get("claimed_trip_ids", [])
	if raw_claimed is Array:
		for item in raw_claimed:
			var id_val := int(item)
			if id_val > 0 and not (id_val in claimed):
				claimed.append(id_val)
	out["claimed_trip_ids"] = claimed

	var completed: Array = []
	var raw_completed: Variant = raw.get("completed_events", [])
	if raw_completed is Array:
		for item in raw_completed:
			var ev := str(item)
			if ev in ["01", "02"] and not (ev in completed):
				completed.append(ev)
	out["completed_events"] = completed

	var prefs: Dictionary = out["prefs"]
	var raw_prefs: Variant = raw.get("prefs", {})
	if raw_prefs is Dictionary:
		prefs["anchor"] = clampi(int(raw_prefs.get("anchor", 0)), 0, 2)
		prefs["screen_index"] = maxi(0, int(raw_prefs.get("screen_index", 0)))
		prefs["sound_enabled"] = bool(raw_prefs.get("sound_enabled", false))
		prefs["station_hidden"] = bool(raw_prefs.get("station_hidden", false))
		prefs["click_through"] = bool(raw_prefs.get("click_through", false))
	out["prefs"] = prefs
	return out


static func _try_read_valid(abs_path: String) -> Variant:
	if not FileAccess.file_exists(abs_path):
		return null
	var text := FileAccess.get_file_as_string(abs_path)
	if text.strip_edges().is_empty():
		return null
	var json := JSON.new()
	if json.parse(text) != OK or not (json.data is Dictionary):
		return null
	var dict := json.data as Dictionary
	if int(dict.get("schema_version", 0)) != SCHEMA_VERSION:
		return null
	if not dict.has("event_step"):
		return null
	return sanitize(dict)


static func save_atomic(data: Dictionary, path: String = DEFAULT_SAVE_PATH) -> bool:
	var abs_path := resolve_path(path)
	var parent_dir := abs_path.get_base_dir()
	if not parent_dir.is_empty():
		DirAccess.make_dir_recursive_absolute(parent_dir)

	var payload := sanitize(data)
	payload["save_seq"] = int(payload.get("save_seq", 0)) + 1
	var text := JSON.stringify(payload, "\t") + "\n"

	var tmp_path := abs_path + ".tmp"
	var file := FileAccess.open(tmp_path, FileAccess.WRITE)
	if file == null:
		return false
	file.store_string(text)
	file.flush()
	file = null

	if _try_read_valid(tmp_path) == null:
		DirAccess.remove_absolute(tmp_path)
		return false

	if FileAccess.file_exists(abs_path) and _try_read_valid(abs_path) != null:
		DirAccess.copy_absolute(abs_path, abs_path + ".bak")

	var err := DirAccess.rename_absolute(tmp_path, abs_path)
	if err != OK:
		return false
	data["save_seq"] = payload["save_seq"]
	return true


static func load_with_recovery(path: String = DEFAULT_SAVE_PATH) -> Dictionary:
	var abs_path := resolve_path(path)
	var tmp_path := abs_path + ".tmp"
	if FileAccess.file_exists(tmp_path):
		DirAccess.remove_absolute(tmp_path)

	var primary: Variant = _try_read_valid(abs_path)
	if primary is Dictionary:
		return { "data": primary, "source": "primary" }

	var backup: Variant = _try_read_valid(abs_path + ".bak")
	if backup is Dictionary:
		var restored := (backup as Dictionary).duplicate(true)
		save_atomic(restored, abs_path)
		return { "data": restored, "source": "backup" }

	return { "data": default_data(), "source": "fresh" }


static func reset_save(path: String = DEFAULT_SAVE_PATH) -> Dictionary:
	var abs_path := resolve_path(path)
	for suffix in ["", ".bak", ".tmp"]:
		var candidate: String = abs_path + str(suffix)
		if FileAccess.file_exists(candidate):
			DirAccess.remove_absolute(candidate)
	return default_data()
