extends Node2D

@onready var transition = $Transition
@onready var main_menu = $MainMenu
@onready var audio_player = $AudioStreamPlayer2D
@onready var secondary_audio_player = $AudioStreamPlayer2D

var intro_cutscene = preload("uid://dp0hlcrqkf2w5")
var kitchen_cutscene = preload("uid://b20nmyvf2u5tj")
var shelves_cutscene = preload("uid://7i0vyjqjtxnu")

var resto_stage_scene = preload("uid://t2slgguumjgc")
var order_stage_scene = preload("uid://c0jnega14lety")
var end_screen = preload("uid://du8n343jscp23")

var order_results : Array = []
var lucy_convos : int = 0
var current_focus_val : float = 100

func _ready():
	main_menu.start_pressed.connect(_on_start_game_pressed)
	transition.modulate.a = 1.0
	await do_transition(0.0)

func _on_start_game_pressed():
	order_results.clear()
	lucy_convos = 0
	current_focus_val = 100
	main_menu.hide()
	var inst = intro_cutscene.instantiate()
	add_child(inst)
	move_child(inst, 0)
	inst.cutscene_finished.connect(_on_cutscene_finished)
	inst.start_sequence()

func _on_cutscene_finished(cutscene_name : String):
	if cutscene_name == "intro":
		transition.modulate.a = 1.0
		audio_player.stream = load("res://Audio/interior_background.ogg")
		audio_player.play()
		var inst = kitchen_cutscene.instantiate()
		add_child(inst)
		move_child(inst, 0)
		inst.cutscene_finished.connect(_on_cutscene_finished)
		await do_transition(0.0)
		inst.start_sequence()
		
	elif cutscene_name == "kitchen":
		transition.modulate.a = 1.0
		var inst = shelves_cutscene.instantiate()
		add_child(inst)
		move_child(inst, 0)
		inst.cutscene_finished.connect(_on_cutscene_finished)
		await do_transition(0.0)
		inst.start_sequence()
	
	elif cutscene_name == "shelves":
		transition.modulate.a = 1.0
		audio_player.stream = load("res://Audio/booze_background.ogg")
		audio_player.play()
		var inst = resto_stage_scene.instantiate()
		add_child(inst)
		inst.set_time(len(order_results))
		move_child(inst, 0)
		inst.start_order_stage.connect(_on_start_order_stage)
		await do_transition(0.0)

func _on_start_order_stage(table_n : int, cust_n : int):
	transition.modulate.a = 1.0
	var inst = order_stage_scene.instantiate()
	add_child(inst)
	move_child(inst, 0)
	inst.table_number = table_n
	inst.current_lucy_convo = lucy_convos
	inst.lucy_scene.set_lucy_sprite(lucy_convos)
	inst.focus_bar.value = current_focus_val
	inst.generate_orders(cust_n)
	inst.sent_to_kitchen.connect(_on_sent_to_kitchen)
	await do_transition(0.0)

func _on_sent_to_kitchen(focus_val, lucy_convo, patience, correct_order, sent_order, correct_table_n, sent_table_n):
	transition.modulate.a = 1.0
	order_results.append({
		"patience": patience,
		"correct_order": correct_order,
		"sent_order": sent_order,
		"correct_table_n": correct_table_n,
		"sent_table_n": sent_table_n
	})
	print(order_results)
	lucy_convos = lucy_convo
	current_focus_val = focus_val
	
	if lucy_convos == 4:
		audio_player.stream = load("res://Audio/ending_background.ogg")
		audio_player.play()
		var inst = end_screen.instantiate()
		add_child(inst)
		secondary_audio_player.play()
		inst.back_to_menu.connect(_on_back_to_menu)
		inst.calculate_results(order_results)
		inst.set_ending_info(2)
		await do_transition(0.0)
		return
	
	if len(order_results) < 7:
		var inst = resto_stage_scene.instantiate()
		add_child(inst)
		inst.set_time(len(order_results))
		inst.start_order_stage.connect(_on_start_order_stage)
		await do_transition(0.0)
	elif len(order_results) == 7:
		audio_player.stream = load("res://Audio/ending_background.ogg")
		audio_player.play()
		secondary_audio_player.play()
		var inst = end_screen.instantiate()
		add_child(inst)
		inst.back_to_menu.connect(_on_back_to_menu)
		inst.calculate_results(order_results)
		inst.set_ending_info(1)
		await do_transition(0.0)

func _on_back_to_menu():
	audio_player.stream = load("res://Audio/intro_background.ogg")
	audio_player.play()
	transition.modulate.a = 1.0
	main_menu.show()
	await do_transition(0.0)

func do_transition(target_value : float):
	var tween = create_tween()
	tween.tween_property(transition, "modulate:a", target_value, 1.0)
	await tween.finished
