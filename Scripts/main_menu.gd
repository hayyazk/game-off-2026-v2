extends Node2D

signal start_pressed

@onready var ui_elements : Control = $Control
@onready var start_button : Button  = $Control/Button

func _ready():
	start_button.pressed.connect(transition)

func transition():
	start_button.disabled = true
	var tween = create_tween()
	tween.tween_property(ui_elements, "position:x", 20, 0.2)
	tween.tween_property(ui_elements, "position:x", -500, 0.5)
	await tween.finished
	start_button.disabled = false
	start_pressed.emit()
	ui_elements.position.x = 0
