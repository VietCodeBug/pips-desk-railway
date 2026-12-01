extends RefCounted
## A deliberately short, opt-in timing toy. No currency, streak, or penalty.

const RECIPES := ["Honey Bun", "Berry Roll"]
const READY_FROM := [1.45, 2.1]
const READY_UNTIL := [3.05, 3.65]
const COOL_AT := [4.0, 4.65]

var active := false
var recipe := 0
var elapsed := 0.0
var feedback := ""


func reset() -> void:
	active = false
	recipe = 0
	elapsed = 0.0
	feedback = ""


func start(stamps: int) -> void:
	if active:
		return
	if stamps & 1 == 0:
		recipe = 0
	elif stamps & 2 == 0:
		recipe = 1
	active = true
	elapsed = 0.0
	feedback = ""


func advance(delta: float) -> bool:
	if not active:
		return false
	# Long frames cannot skip the gold band.
	elapsed = minf(elapsed + clampf(delta, 0.0, 0.12), COOL_AT[recipe])
	if elapsed < COOL_AT[recipe]:
		return false
	active = false
	feedback = "Try again"
	return true


func lift() -> int:
	if not active:
		return -1
	active = false
	if not is_ready():
		feedback = "Try again"
		return -1
	feedback = "Baked!"
	return recipe


func is_ready() -> bool:
	return elapsed >= READY_FROM[recipe] and elapsed <= READY_UNTIL[recipe]


func after_success(stamps: int) -> void:
	if stamps == 3:
		recipe = 1 - recipe


func meter() -> Vector3:
	var duration: float = COOL_AT[recipe]
	return Vector3(elapsed / duration, READY_FROM[recipe] / duration, READY_UNTIL[recipe] / duration)
