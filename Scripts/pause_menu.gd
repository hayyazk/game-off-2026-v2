extends Control

@onready var resume_button : Button = $Control/Button

func _ready():
	resume_button.pressed.connect(_on_resume_pressed)
	hide()

func _input(event):
	if event.is_action_pressed("Pause"):
		if not get_parent().get_parent().main_menu.visible:
			var paused = not get_tree().paused
			get_tree().paused = paused
			visible = paused

func _on_resume_pressed():
	get_tree().paused = false
	visible = false
