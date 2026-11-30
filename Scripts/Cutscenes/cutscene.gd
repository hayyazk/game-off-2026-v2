extends Node2D

signal cutscene_finished(cutscene : String)

@export var cutscene_name : String

@onready var cutscene_dialogue_ui = $CutsceneDialogueUI

var current_bit_id : int = 0
var sequence_done : bool = true

func _ready():
	cutscene_dialogue_ui.progress_cutscene_dialogue.connect(continue_sequence)

func start_sequence():
	sequence_done = false
	cutscene_dialogue_ui.get_dialogue(
		cutscene_name,
		current_bit_id
	)
	progress_sequence()

func continue_sequence():
	if not sequence_done:
		cutscene_dialogue_ui.get_dialogue(
			cutscene_name,
			current_bit_id
		)
		progress_sequence()
	else:
		cutscene_dialogue_ui.hide_dialogue()

func progress_sequence():
	if current_bit_id < cutscene_dialogue_ui.get_convo_len(cutscene_name) - 1:
		current_bit_id += 1
	else:
		sequence_done = true
		cutscene_finished.emit(cutscene_name)
		queue_free()
