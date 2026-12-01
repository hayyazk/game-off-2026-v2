extends Node2D

signal with_lucy

@onready var lucy = $Lucy

@export var focus_bar : ProgressBar
@export var patience_indicator : Control
var modulate_speed : float = 0.5

var lucy_visible : bool = false

var lucy_positions : Array = [Vector2(600, 352), Vector2(600, 390), Vector2(600, 349), Vector2(600, 303)]

func _process(delta):
	var holding_shift : bool = Input.is_action_pressed("Shift")
	
	if holding_shift:
		if focus_bar.value >= 85 and visible:
			focus_bar.is_frozen = true
			patience_indicator.is_frozen = true
			modulate.a = 1.0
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
	patience_indicator.is_frozen = false

func set_lucy_sprite(id: int):
	lucy.texture = load("res://Textures/Lucy/lucy_%d.png" % id)
	lucy.position = lucy_positions[id]
