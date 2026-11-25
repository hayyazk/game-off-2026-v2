extends CanvasLayer

signal progress_dialogue

@onready var dialogue_pool = $CustomerDialoguePool
@onready var customer_box = $CustomerBox
@onready var choice_container = $ChoiceContainer
@onready var lucas_box = $LucasBox

var next_lines : Array[DialogueBit]
var current_pos_id : int 

func _ready():
	choice_container.choice_pressed.connect(_on_choice_pressed)

func _input(event):
	if event.is_action_pressed("ProgressDialogue") and customer_box.visible and not get_parent().tablet.tablet_visible:
		_on_progress_dialogue()

func _on_progress_dialogue():
	if len(next_lines) > 0:
		var next_lines_c = next_lines.duplicate()
		for line in next_lines_c:
			show_dialogue(line)
	else:
		progress_dialogue.emit()

func get_dialogue(type : String, pos_id : int, item_name : String = "", first : bool = false):
	current_pos_id = pos_id
	
	var dialogue_bit : CustomerDialogue
	if type == "order":
		dialogue_bit = dialogue_pool.get_order_bit(item_name, first)
	elif type == "misc":
		dialogue_bit = dialogue_pool.get_misc_bit()
	
	if dialogue_bit == null:
		progress_dialogue.emit()
		return
	
	show_dialogue(dialogue_bit)

func show_dialogue(dialogue_bit : DialogueBit):
	if dialogue_bit.hide_prev:
		hide_dialogue()
	
	next_lines = dialogue_bit.next_lines.duplicate()
	
	if dialogue_bit.type == "customer":
		customer_box.pos_id = current_pos_id
		customer_box.text = dialogue_bit.get_text()
		customer_box.reset_size()
		customer_box.show()
	elif dialogue_bit.type == "lucas":
		lucas_box.text = dialogue_bit.get_text()
		lucas_box.show()
	elif dialogue_bit.type == "order_choice":
		choice_container.add_order_choice(dialogue_bit)
		choice_container.show()

func hide_dialogue():
	customer_box.hide()
	choice_container.hide()
	lucas_box.hide()

func finish_sequence():
	dialogue_pool.chosen_order_bits.clear()
	dialogue_pool.chosen_misc_bits.clear()
	
func _on_choice_pressed(order_choice_bit : OrderChoiceDialogue):
	var raw : float = get_parent().patience + float(order_choice_bit.outcome)
	get_parent().patience = clampf(raw, 0, 100)
	next_lines = order_choice_bit.next_lines
	_on_progress_dialogue()
