extends Control

@onready var texture : TextureRect = $PatienceTexture
@onready var label : Label = $PatienceLabel

@export var high_patience_texture : Texture
@export var mid_patience_texture : Texture
@export var low_patience_texture : Texture

@export var drain_rate : float = 0.8
var is_draining : bool = false
var is_frozen : bool = false

var patience_value : float = 100:
	set(val):
		patience_value = val
		label.text = str(int(val)) + "%"
		if val >= 75:
			texture.texture = high_patience_texture
		elif val < 75 and val >= 40:
			texture.texture = mid_patience_texture
		else:
			texture.texture = low_patience_texture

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
	
