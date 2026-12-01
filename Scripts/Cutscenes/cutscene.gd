extends Node2D

signal cutscene_finished(cutscene : String)

@export var cutscene_name : String

@onready var cutscene_dialogue_ui = $CutsceneDialogueUI
@onready var skip_button = $SkipButton

var current_bit_id : int = 0
var sequence_done : bool = true

func _ready():
	skip_button.disabled = true
	await get_tree().create_timer(1.0).timeout
	skip_button.disabled = false
	
	skip_button.pressed.connect(_on_skip)
	cutscene_dialogue_ui.progress_cutscene_dialogue.connect(continue_sequence)

func _on_skip():
	cutscene_dialogue_ui.hide_dialogue()
	cutscene_finished.emit(cutscene_name)
	queue_free()

func start_sequence():
	sequence_done = false
	cutscene_dialogue_ui.get_dialogue(
		cutscene_name,
		current_bit_id
	)
	progress_sequence()

func continue_sequence():
	if not sequence_done:
		
		if cutscene_name == "kitchen":
			if current_bit_id == 1:
				await show_manager()
			elif current_bit_id == 10:
				await hide_manager()
				await get_tree().create_timer(1.0).timeout
		elif cutscene_name == "shelves":
			if current_bit_id == 4:
				await show_mystery_booze()
				get_parent().audio_player.stream = load("res://Audio/booze_background.ogg")
				get_parent().audio_player.play()
			elif current_bit_id == 13:
				$AudioStreamPlayer2D.play()
				await  $AudioStreamPlayer2D.finished
				await hide_mystery_booze()
				await start_blackout()
			elif current_bit_id == 17:
				await end_blackout()
			elif current_bit_id == 18:
				await show_manager()
			elif current_bit_id == 25:
				await hide_manager()
		
		cutscene_dialogue_ui.get_dialogue(
			cutscene_name,
			current_bit_id
		)
		progress_sequence()
	else:
		cutscene_dialogue_ui.hide_dialogue()
		cutscene_finished.emit(cutscene_name)
		queue_free()

func progress_sequence():
	if current_bit_id < cutscene_dialogue_ui.get_convo_len(cutscene_name) - 1:
		current_bit_id += 1
	else:
		sequence_done = true

# ----- CUTSCENE SPECIFIC FUNCTIONS -----

func show_manager():
	var manager = $Manager
	var tween = create_tween()
	tween.tween_property(manager, "position:y", 365, 0.2)
	await tween.finished

func hide_manager():
	cutscene_dialogue_ui.hide_dialogue()
	
	var manager = $Manager
	var tween = create_tween()
	tween.tween_property(manager, "position:y", 1000, 0.2)
	await tween.finished

func show_mystery_booze():
	var mystery_booze = $MysteryBooze
	var tween = create_tween()
	tween.tween_property(mystery_booze, "modulate:a", 1.0, 0.2)
	await tween.finished

func hide_mystery_booze():
	var mystery_booze = $MysteryBooze
	var tween = create_tween()
	tween.tween_property(mystery_booze, "modulate:a", 0.0, 0.2)
	await tween.finished

func start_blackout():
	var blackout = $Blalckout
	var tween = create_tween()
	tween.tween_property(blackout, "modulate:a", 0.7, 0.3)
	tween.tween_property(blackout, "modulate:a", 0.5, 0.2)
	tween.tween_property(blackout, "modulate:a", 0.5, 0.5)
	tween.tween_property(blackout, "modulate:a", 0.8, 0.2)
	tween.tween_property(blackout, "modulate:a", 0.8, 0.5)
	tween.tween_property(blackout, "modulate:a", 1.0, 0.5)
	await tween.finished

func end_blackout():
	var blackout = $Blalckout
	var tween = create_tween()
	tween.tween_property(blackout, "modulate:a", 0.0, 1.0)
	await tween.finished
