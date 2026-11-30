extends CanvasLayer

signal progress_cutscene_dialogue

@onready var cutscene_dialogue_pool = $CutsceneDialoguePool
@onready var lucas_box = $LucasBox
@onready var choice_container = $ChoiceContainer
@onready var customer_box = $CustomerBox

var is_in_choice : bool = false
var next_lines : Array = []
var dialogue_finished : bool = false

func _ready():
	choice_container.choice_pressed.connect(_on_choice_pressed)

func _input(event):
	if event.is_action_pressed("ProgressDialogue") and not event.echo and not dialogue_finished and not is_in_choice and visible:
		_on_progress_dialogue()

func _on_progress_dialogue():
	if len(next_lines) > 0:
		var next_lines_c = next_lines.duplicate()
		for line in next_lines_c:
			show_dialogue(line)
	else:
		progress_cutscene_dialogue.emit()

func get_convo_len(cutscene_name):
	return len(cutscene_dialogue_pool.cutscene_map[cutscene_name])

func get_dialogue(cutscene_name, bit_id):
	var dialogue_bit : DialogueBit = cutscene_dialogue_pool.get_cutscene_bit(cutscene_name, bit_id)
	
	show_dialogue(dialogue_bit)

func show_dialogue(dialogue_bit : DialogueBit):
	if dialogue_bit.hide_prev:
		hide_dialogue()
	
	next_lines = dialogue_bit.next_lines.duplicate()
	
	if dialogue_bit.type == "lucas":
		lucas_box.text = dialogue_bit.get_text()
		lucas_box.show()
	elif dialogue_bit.type == "choice":
		is_in_choice = true
		choice_container.add_choice(dialogue_bit)
		choice_container.show()
	elif dialogue_bit.type == "customer":
		customer_box.text = dialogue_bit.get_text()
		customer_box.show()
		
func hide_dialogue():
	choice_container.hide()
	lucas_box.hide()
	customer_box.hide()
	
func _on_choice_pressed(choice_bit : ChoiceDialogue):
	is_in_choice = false
	next_lines = choice_bit.next_lines
	_on_progress_dialogue()
