extends Node2D

signal sent_to_kitchen(focus_val, lucy_convo, patience, correct_order, sent_order, correct_table_n, sent_table_n)

@onready var dialogue_ui = $OrderDialogueUI
@onready var tablet = $CanvasLayer/Tablet
@onready var table_scene = $TableScene
@onready var ready_button = $ChoiceBox
@onready var focus_bar = $FocusBar
@onready var lucy_scene = $LucyScene
@onready var tablet_hint = $CanvasLayer/Label
@onready var focus_hint = $Label2
@onready var lucy_dialogue_ui = $LucyDialogueUI
@onready var patience_indicator = $CanvasLayer/PatienceIndicator

var current_order = []
var pos_ids = []

var table_number : int = 0
var current_order_id :  int = 0
var current_item_id : int = 0
var sequence_done : bool = false

func _ready():
	tablet.tablet_visible = false
	tablet.tablet_active = true
	
	tablet.order_sent.connect(_on_order_sent)
	dialogue_ui.progress_dialogue.connect(continue_sequence)
	ready_button.pressed.connect(_on_ready_pressed)
	lucy_scene.with_lucy.connect(_on_with_lucy)
	lucy_dialogue_ui.progress_lucy_dialogue.connect(continue_lucy_sequence)

func _on_order_sent(table_num : int, order : Dictionary[String, int]):
	await get_tree().create_timer(0.2).timeout
	sent_to_kitchen.emit(
		focus_bar.value,
		current_lucy_convo,
		patience_indicator.patience_value + 1.0,
		current_order,
		order,
		table_number,
		table_num
	)
	queue_free()

func _input(event):
	if event.is_action_pressed("ToggleTablet") and tablet_hint.visible:
		tablet_hint.hide()
	if event.is_action_pressed("Shift") and focus_hint.visible:
		var tween = create_tween()
		tween.tween_property(focus_hint, "modulate:a", 0.0, 0.2)
		await tween.finished
		focus_hint.hide()

# ---- ORDERING -----

func _on_ready_pressed():
	start_ordering_sequence()
	ready_button.hide()

func generate_orders(n_customers : int):
	table_scene.show_table_scene(n_customers, table_number)
	pos_ids = table_scene.get_pos_ids()
	
	var order_lists : Array[Array] = []
	for i in range(n_customers):
		var order_list : Array = []
		
		# choose drink (always)
		var drink_pool = tablet.menu.keys().slice(0, 4)
		var chosen_drink_type = drink_pool.pick_random()
		var chosen_drink = tablet.menu[chosen_drink_type].pick_random()
		order_list.append(chosen_drink)
		
		# choose food (60/40 light/heavy)
		var is_light_food = randf() < 0.6
		if is_light_food:
			var light_pool = tablet.menu.keys().slice(4, 6)
			var chosen_food_type = light_pool.pick_random()
			var chosen_light_food = tablet.menu[chosen_food_type].pick_random()
			order_list.append(chosen_light_food)
			
			# decide if also get heavy food
			var get_heavy_food = randf() < 0.3
			if get_heavy_food:
				var chosen_heavy_food = tablet.menu["Meals"].pick_random()
				order_list.append(chosen_heavy_food)
			
		else:
			var chosen_heavy_food = tablet.menu["Meals"].pick_random()
			order_list.append(chosen_heavy_food)
			
			#decide if also get light food
			var get_light_food = randf() < 0.3
			if get_light_food:
				var light_pool = tablet.menu.keys().slice(4, 6)
				var chosen_food_type = light_pool.pick_random()
				var chosen_light_food = tablet.menu[chosen_food_type].pick_random()
				order_list.append(chosen_light_food)
		
		order_lists.append(order_list)
		
	current_order = order_lists

func start_ordering_sequence():
	sequence_done = false
	dialogue_ui.get_dialogue(
		"greeting",
		pos_ids[0]
	)
	table_scene.highlight_customer(0)

func continue_sequence():
	if not sequence_done:
		table_scene.highlight_customer(current_order_id)
		
		var focus = focus_bar.value
		if focus > 80.0:
			focus = 100.0
		
		var is_misc = randf() < 0.3
		if is_misc:
			dialogue_ui.get_dialogue(
				"misc",
				pos_ids[current_order_id],
				focus
			)
		else:
			dialogue_ui.get_dialogue(
				"order",
				pos_ids[current_order_id],
				focus,
				current_order[current_order_id][current_item_id]
			)
			progress_order_sequence()
	else:
		dialogue_ui.hide_dialogue()
		dialogue_ui.finish_sequence()
		#table_scene.hide_table_scene()
		table_scene.unhighlight_customers()
		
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

func get_current_order_item() -> String:
	return current_order[current_order_id][current_item_id]

# ----- LUCY -----

var current_lucy_convo : int = 0
var current_lucy_convo_id : int = 0
var lucy_sequence_done : bool = true
var has_seen_lucy : bool = false

func _on_with_lucy():
	if has_seen_lucy:
		lucy_scene.end_lucy()
	else:
		has_seen_lucy = true
		tablet.send_to_kitchen.disabled = true
		dialogue_ui.hide()
		lucy_dialogue_ui.show()
		start_lucy_sequence()

func start_lucy_sequence():
	print("hello", current_lucy_convo, current_lucy_convo_id)
	lucy_sequence_done = false
	lucy_dialogue_ui.get_dialogue(
		current_lucy_convo,
		current_lucy_convo_id
	)
	progress_lucy_sequence()

func continue_lucy_sequence():
	if not lucy_sequence_done:
		lucy_dialogue_ui.get_dialogue(
			current_lucy_convo,
			current_lucy_convo_id
		)
		progress_lucy_sequence()
	else:
		lucy_dialogue_ui.hide_dialogue()
		lucy_scene.end_lucy()
		tablet.send_to_kitchen.disabled = false
		if current_lucy_convo < 4:
			dialogue_ui.show()
		else:
			var order = {}
			for order_list in current_order:
				for o in order_list:
					if order.has(o):
						order[o] += 1
					else:
						order[o] = 1
			sent_to_kitchen.emit(
				focus_bar.value,
				current_lucy_convo,
				patience_indicator.patience_value + 1.0,
				current_order,
				order,
				table_number,
				table_number
			)
			queue_free()
		#continue_sequence()

func progress_lucy_sequence():
	if current_lucy_convo_id < lucy_dialogue_ui.get_convo_len(current_lucy_convo) - 1:
		current_lucy_convo_id += 1
	else:
		lucy_sequence_done = true
		current_lucy_convo += 1
		current_lucy_convo_id = 0
