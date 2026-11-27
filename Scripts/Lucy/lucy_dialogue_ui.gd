extends CanvasLayer

signal progress_lucy_dialogue

@onready var lucy_dialogue_pool = $LucyDialoguePool
@onready var lucy_box = $LucyBox
@onready var cust_box = $CustomerBox
@onready var choice_container = $ChoiceContainer
@onready var lucas_box = $LucasBox

@export var order_stage : Node2D

var is_in_choice : bool = false
var next_lines : Array = []
var dialogue_finished : bool = false

func _ready():
	choice_container.choice_pressed.connect(_on_choice_pressed)

func _input(event):
	if event.is_action_pressed("ProgressDialogue") and not event.echo and not dialogue_finished and not get_parent().tablet.tablet_visible and not is_in_choice and visible:
		_on_progress_dialogue()

func _on_progress_dialogue():
	if len(next_lines) > 0:
		var next_lines_c = next_lines.duplicate()
		for line in next_lines_c:
			show_dialogue(line)
	else:
		progress_lucy_dialogue.emit()

func get_convo_len(convo_id):
	return len(lucy_dialogue_pool.convos[convo_id])

func get_dialogue(convo_id, bit_id):
	var dialogue_bit : DialogueBit = lucy_dialogue_pool.get_lucy_bit(convo_id, bit_id)
	
	show_dialogue(dialogue_bit)

func show_dialogue(dialogue_bit : DialogueBit):
	if dialogue_bit.hide_prev:
		hide_dialogue()
	
	next_lines = dialogue_bit.next_lines.duplicate()
	
	if dialogue_bit.type == "lucy":
		lucy_box.text = dialogue_bit.get_text()
		lucy_box.show()
	elif dialogue_bit.type == "lucas":
		lucas_box.text = dialogue_bit.get_text()
		lucas_box.show()
	elif dialogue_bit.type == "choice":
		is_in_choice = true
		choice_container.add_choice(dialogue_bit)
		choice_container.show()
	elif dialogue_bit.type == "customer":
		if order_stage.sequence_done:
			var next_id = order_stage.current_lucy_convo_id + 1
			if next_id < get_convo_len(order_stage.current_lucy_convo):
				order_stage.current_lucy_convo_id = next_id
				get_dialogue(order_stage.current_lucy_convo, order_stage.current_lucy_convo_id)
			else:
				order_stage.lucy_sequence_done = true
				order_stage.current_lucy_convo += 1
				order_stage.current_lucy_convo_id = 0
		else:
			var item_name = order_stage.get_current_order_item()
			order_stage.progress_order_sequence()
			dialogue_bit.item = item_name
			cust_box.text = dialogue_bit.get_text()
			cust_box.show()
		
func hide_dialogue():
	lucy_box.hide()
	cust_box.hide()
	choice_container.hide()
	lucas_box.hide()
	
func _on_choice_pressed(choice_bit : ChoiceDialogue):
	is_in_choice = false
	next_lines = choice_bit.next_lines
	_on_progress_dialogue()
