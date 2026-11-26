extends ProgressBar

var base_drain_rate: float = 0.5
var max_drain_rate: float = 1.0
var fill_rate: float = 2.0
var is_draining: bool = true
var is_frozen : bool = false

func _process(delta: float):
	if is_frozen:
		return
	
	var holding_shift = Input.is_action_pressed("Shift")
	
	if holding_shift:
		value = min(value + fill_rate * delta, max_value)
		is_draining = true
	elif is_draining and value > min_value:
		var current_drain = _get_current_drain_rate()
		value -= current_drain * delta
		if value <= min_value:
			value = min_value
			is_draining = false

func _get_current_drain_rate() -> float:
	var emptiness = inverse_lerp(max_value, min_value, value)
	return lerp(base_drain_rate, max_drain_rate, clampf(emptiness, 0.0, 1.0))
