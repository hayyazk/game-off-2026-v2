extends Control

@onready var texture : TextureRect = $PatienceTexture
@onready var label : Label = $PatienceLabel

@export var drain_rate : float = 1.0
var is_draining : bool = false
var is_frozen : bool = false

# TODO: change patience texture according to value
var patience_value : float = 100:
	set(val):
		patience_value = val
		label.text = str(int(val)) + "%"

func _process(delta):
	if is_frozen:
		return
	patience_value -= drain_rate * delta
	if patience_value <= 0.0:
		patience_value = 0.0
		is_draining = false

func adjust_patience(val : float):
	patience_value += val
	patience_value = clampf(patience_value, 0.0, 100.0)
	
