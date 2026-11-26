extends Node2D

@export var focus_bar : ProgressBar
var modulate_speed : float = 2.0

func _process(delta):
	var holding_shift : bool = Input.is_action_pressed("Shift")
	
	if holding_shift:
		if focus_bar.value >= 85 and visible:
			focus_bar.is_frozen = true
		elif focus_bar.value < 80 or visible:
			show()
			if modulate.a < 1.0:
				modulate.a += _get_modulate_speed(focus_bar.value) * delta
	else:
		if focus_bar.value < 80:
			if modulate.a > 0.0:
				modulate.a -= modulate_speed * delta
			else:
				hide()

func _get_modulate_speed(focus: float):
	var frames : float = (80.0 - focus) / focus_bar.fill_rate
	return 1.0 / frames
	
