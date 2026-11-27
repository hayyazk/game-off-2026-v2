extends Node2D

signal with_lucy

@onready var lucy = $Lucy

@export var focus_bar : ProgressBar
var modulate_speed : float = 2.0

var lucy_visible : bool = false

func _process(delta):
	var holding_shift : bool = Input.is_action_pressed("Shift")
	
	if holding_shift:
		if focus_bar.value >= 85 and visible:
			focus_bar.is_frozen = true
			if not lucy_visible:
				var tween = create_tween()
				lucy.show()
				tween.tween_property(lucy, "modulate:a", 1.0, 0.2)
				with_lucy.emit()
				lucy_visible = true
		elif focus_bar.value < 80 or visible:
			show()
			if modulate.a < 1.0:
				modulate.a += _get_modulate_speed(focus_bar.value) * delta
	else:
		if focus_bar.value < 85:
			if modulate.a > 0.0:
				modulate.a -= modulate_speed * delta
			else:
				lucy_visible = false
				lucy.hide()
				hide()

func _get_modulate_speed(focus: float):
	var frames : float = (80.0 - focus) / focus_bar.fill_rate
	return 1.0 / frames
	
func end_lucy():
	focus_bar.is_frozen = false

func _input(event):
	if event.is_action_pressed("Testing"):
		end_lucy()
