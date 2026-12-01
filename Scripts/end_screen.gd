extends Node2D

signal back_to_menu

@onready var mistakes = $PanelContainer/PanelContainer/VBoxContainer/HBoxContainer2/Mistakes
@onready var tips = $PanelContainer/PanelContainer/VBoxContainer/HBoxContainer3/Tips
@onready var total = $PanelContainer/PanelContainer/VBoxContainer/HBoxContainer4/Total
@onready var back_button = $PanelContainer/PanelContainer/VBoxContainer/Button

@onready var ending_cg = $Sprite2D
@onready var ending_label = $Label

func _ready():
	back_button.pressed.connect(_on_back_to_menu_pressed)

func _on_back_to_menu_pressed():
	back_to_menu.emit()
	queue_free()

func calculate_results(order_results):
	var m : int = 0
	var base : int = 6000000
	var t : int = 0
	for result in order_results:
		var current_m = calculate_mistakes(result)
		m += current_m
		t += calculate_tips(result["patience"], current_m)
	
	var tot : int = base + t - (m * 50000)
	
	mistakes.text = "-%d x 50.000" % m
	tips.text = str(t)
	total.text = str(tot)

func calculate_tips(patience : float, m : int) -> int:
	if m > 0:
		return 0
	if patience >= 75:
		return 40000
	elif patience < 75 and patience >= 45:
		return 10000
	else:
		return 0

func calculate_mistakes(result) -> int:
	var m : int = 0
	if result["correct_table_n"] != result["sent_table_n"]:
		m += 1
	for order_list in result["correct_order"]:
		for order in order_list:
			if order in result["sent_order"]:
				if result["sent_order"][order] > 0:
					result["sent_order"][order] -= 1
				else:
					m += 1
			else:
				m += 1
	for order in result["sent_order"]:
		if result["sent_order"][order] != 0:
			m += 1
	return m

func set_ending_info(id : int):
	ending_cg.texture = load("res://Textures/BG/ending_%d.png" % id)
	ending_label.text = "Ending %d/2" % id
