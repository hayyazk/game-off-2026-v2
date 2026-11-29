extends CanvasLayer

signal progress_dialogue

@onready var dialogue_pool = $CustomerDialoguePool
@onready var customer_box = $CustomerBox
@onready var choice_container = $ChoiceContainer
@onready var lucas_box = $LucasBox

@export var patience_indicator : Control

var next_lines : Array[DialogueBit]
var current_pos_id : int 
var dialogue_finished : bool = true
var is_in_choice : bool = false

func _ready():
	choice_container.order_choice_pressed.connect(_on_choice_pressed)

func _input(event):
	if event.is_action_pressed("ProgressDialogue") and not event.echo and not dialogue_finished and not get_parent().tablet.tablet_visible and not is_in_choice and visible:
		if not Input.is_action_pressed("Shift"):
			_on_progress_dialogue()

func _on_progress_dialogue():
	if len(next_lines) > 0:
		var next_lines_c = next_lines.duplicate()
		for line in next_lines_c:
			show_dialogue(line)
	else:
		progress_dialogue.emit()

func get_dialogue(type : String, pos_id : int, focus : float = 100.0, item_name : String = ""):
	current_pos_id = pos_id
	
	var dialogue_bit : CustomerDialogue
	if type == "order":
		dialogue_bit = dialogue_pool.get_order_bit(item_name)
	elif type == "misc":
		dialogue_bit = dialogue_pool.get_misc_bit()
	elif type == "greeting":
		dialogue_bit = dialogue_pool.get_greeting_bit()
	
	if dialogue_bit == null:
		progress_dialogue.emit()
		return
	
	show_dialogue(dialogue_bit, focus)

func show_dialogue(dialogue_bit : DialogueBit, focus : float = 100.0):
	dialogue_finished = false
	
	if dialogue_bit.hide_prev:
		hide_dialogue()
	
	next_lines = dialogue_bit.next_lines.duplicate()
	
	if dialogue_bit.type == "customer":
		customer_box.pos_id = current_pos_id
		customer_box.text = obscure_text(dialogue_bit.get_text(), focus)
		customer_box.reset_size()
		customer_box.show()
	elif dialogue_bit.type == "lucas":
		lucas_box.text = dialogue_bit.get_text()
		lucas_box.show()
	elif dialogue_bit.type == "order_choice":
		is_in_choice = true
		choice_container.add_order_choice(dialogue_bit)
		choice_container.show()

func obscure_text(text : String, focus : float):
	var result : String = ""
	var perc : float = focus / 100.0
	for ch in text:
		if randf() > perc:
			result += "~"
		else:
			result += ch
	return result

func hide_dialogue():
	customer_box.hide()
	choice_container.hide()
	lucas_box.hide()

func finish_sequence():
	dialogue_pool.chosen_order_bits.clear()
	dialogue_pool.chosen_misc_bits.clear()
	dialogue_finished = true
	
func _on_choice_pressed(order_choice_bit : OrderChoiceDialogue):
	is_in_choice = false
	#var raw : float = get_parent().patience + float(order_choice_bit.outcome)
	#get_parent().patience = clampf(raw, 0, 100)
	patience_indicator.adjust_patience(float(order_choice_bit.outcome))
	next_lines = order_choice_bit.next_lines
	_on_progress_dialogue()

#func _on_visibility_changed():
	#hide_dialogue()
