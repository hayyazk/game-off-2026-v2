extends Node2D

@onready var dialogue_ui = $OrderDialogueUI
@onready var tablet = $CanvasLayer/Tablet
@onready var table_scene = $TableScene

var patience : float = 100.0
var current_order = []
var pos_ids = []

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

func generate_orders():
	var n_customers = [1, 2, 4].pick_random()
	table_scene.show_table_scene(n_customers)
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
	generate_orders()
	
	sequence_done = false
	dialogue_ui.get_dialogue(
		"order",
		pos_ids[0],
		current_order[0][0],
		true
	)
	table_scene.highlight_customer(0)
	progress_order_sequence()

func continue_sequence():
	if not sequence_done:
		table_scene.highlight_customer(current_order_id)
		
		var is_misc = randf() < 0.3
		if is_misc:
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
		table_scene.hide_table_scene()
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
