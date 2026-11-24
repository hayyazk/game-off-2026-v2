extends Node2D

@onready var dialogue_ui = $OrderDialogueUI
@onready var tablet = $CanvasLayer/Tablet

var patience : int = 100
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
	dialogue_ui.show_dialogue(
		pos_ids[0],
		current_order[0][0],
		true
	)
	progress_order_sequence()

func continue_sequence():
	if not sequence_done:
		dialogue_ui.show_dialogue(
			pos_ids[current_order_id],
			current_order[current_order_id][current_item_id],
			false
		)
		progress_order_sequence()
	else:
		dialogue_ui.hide_dialogue()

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
