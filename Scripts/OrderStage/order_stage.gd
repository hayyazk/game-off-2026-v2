extends Node2D

@onready var dialogue_ui = $OrderDialogueUI
@onready var tablet = $CanvasLayer/Tablet

var patience : float = 100.0
var current_order = [["Black Coffee", "Pasta Carbonara"], ["Gin & Tonic"], ["Batagor", "Orange Juice", "Chicken Ricebowl"]]
var pos_ids = [0, 1, 2]

var current_order_id :  int = 0
var current_item_id : int = 0
var sequence_done : bool = false

func _ready():
	tablet.tablet_visible = false
	tablet.tablet_active = true
	
	dialogue_ui.progress_dialogue.connect(continue_sequence)

func _input(event):
	if event.is_action_pressed("Testing"):
		start_ordering_sequence()

func start_ordering_sequence():
	sequence_done = false
	dialogue_ui.get_dialogue(
		"order",
		pos_ids[0],
		current_order[0][0],
		true
	)
	progress_order_sequence()

func continue_sequence():
	if not sequence_done:
		var is_misc = randf() < 0.3
		if is_misc:
			print("got it")
			dialogue_ui.get_dialogue(
				"misc",
				pos_ids[current_order_id],
			)
		else:
			dialogue_ui.get_dialogue(
				"order",
				pos_ids[current_order_id],
				current_order[current_order_id][current_item_id]
			)
			progress_order_sequence()
	else:
		dialogue_ui.hide_dialogue()
		dialogue_ui.finish_sequence()

func progress_order_sequence():
	if current_item_id < len(current_order[current_order_id]) - 1:
		current_item_id += 1
	elif current_order_id < len(current_order) - 1:
		current_order_id += 1
		current_item_id = 0
	else:
		sequence_done = true
		current_order_id = 0
		current_item_id = 0
