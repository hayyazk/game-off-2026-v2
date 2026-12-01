extends PanelContainer

signal order_sent(table_num : int, order : Dictionary[String, int])

@onready var menu_nav_buttons = $Panel/Control/HBoxContainer/LeftSidebar/VBoxContainer/MenuNav
@onready var scroll_container = $Panel/Control/HBoxContainer/ScrollContainer
@onready var menu_sections = $Panel/Control/HBoxContainer/ScrollContainer/VBoxContainer
@onready var ordered_items = $Panel/Control/HBoxContainer/RightSidebar/VBoxContainer/ScrollContainer/OrderedItems
@onready var table_number = $Panel/Control/HBoxContainer/RightSidebar/VBoxContainer/TableNumber/LineEdit
@onready var send_to_kitchen = $Panel/Control/HBoxContainer/RightSidebar/VBoxContainer/Button
@onready var warning_popup = $Panel/Control/WarningPopup
@onready var audio_player = $AudioStreamPlayer2D
@onready var secondary_audio_player = $AudioStreamPlayer2D2


var menu_item_card = preload("uid://c8pceoqospdr3")
var ordered_item = preload("uid://be8st5weivlp6")

var menu : Dictionary[String, Array] = {
	"Alcoholic": ["Whiskey", "Gin", "Vodka", "Tequila", "Rum", "Red Wine", "White Wine", "Sparkling Wine", "Beer", "Soju"],
	"Cocktails": ["Mojito", "Gin & Tonic", "Cosmopolitan", "Tequila Sunrise", "Pina Colada", "Espresso Martini", "Whiskey Sour", "Negroni"],
	"Nonalcoholic": ["Jasmine Tea", "Lemon Tea", "Lychee Tea", "Black Coffee", "Cafe Latte", "Cappuccino", "Iced Chocolate", "Orange Juice", "Avocado Juice", "Dragon Fruit Juice"],
	"Mocktails": ["Virgin Mojito", "Lychee Mojito", "Strawberry Mojito", "Shirley Temple", "Sunset Breeze", "Fresh Summer", "Blue Lagoon", "Pink Jasmine"],
	"Snacks": ["Salt and Pepper Tofu", "Cheesy Fries", "Chicken Wings", "Dimsum", "Batagor", "Nachos", "Mix Platter"],
	"Dessert": ["Cheesecake", "Tiramisu", "Chocolate Cake", "Lava Cake", "Churros", "Creme Brulee", "Fried Banana"],
	"Meals": ["Pasta Bolognaise", "Pasta Carbonara", "Aglio Olio", "Chicken Burger", "Beef Burger", "Fried Rice", "Fried Noodles", "Chicken Ricebowl"]
}

var tablet_visible : bool = true
var tablet_active : bool = true
var ordered_items_tracker : Dictionary[String, int] = {}

# ----- CORE MECHANICS -----

func _ready():
	_instantiate_nav_to_scroll()
	_instantiate_menu_items()
	send_to_kitchen.pressed.connect(_send_to_kitchen)

func _instantiate_nav_to_scroll():
	for nav_button in menu_nav_buttons.find_children("NavOption*", "Button"):
		var nav_button_name : String = nav_button.name
		nav_button.pressed.connect(_on_nav_button_pressed.bind(int(nav_button_name[-1]) - 1))

func _on_nav_button_pressed(section_id: int):
	var target_section = menu_sections.get_child(section_id)
	var tween = create_tween()
	tween.set_trans(Tween.TRANS_SINE)
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(scroll_container, "scroll_vertical", int(target_section.position.y), 0.15)

func _instantiate_menu_items():
	for menu_section in menu_sections.get_children():
		var section_name : String = menu_section.get_child(0).text
		var container : HFlowContainer = menu_section.get_child(1)
		
		for item in menu[section_name]:
			var inst = menu_item_card.instantiate()
			container.add_child(inst)
			inst.set_info(item)
			inst.item_card_pressed.connect(_add_order)

func _add_order(item_name : String):
	audio_player.play()
	if ordered_items_tracker.has(item_name):
		ordered_items_tracker[item_name] += 1
		var idx : int = ordered_items_tracker.keys().find(item_name)
		var child = ordered_items.get_child(idx)
		child.add_amount()
	else:
		ordered_items_tracker[item_name] = 1
		var inst = ordered_item.instantiate()
		ordered_items.add_child(inst)
		inst.set_info(item_name)
		inst.x_pressed.connect(_delete_order)

func _delete_order(item_name : String):
	var idx : int = ordered_items_tracker.keys().find(item_name)
	var child = ordered_items.get_child(idx)
	child.queue_free()
	ordered_items_tracker.erase(item_name)

# ----- SEND TO KITCHEN / POPUP -----

var warning_texts = [
	{"text": "Warning! Table number must not be empty", "color": "f46667"},
	{"text": "Warning! Order list must not be empty", "color": "f46667"},
	{"text": "Success! Order sent", "color": "3db478"},
	{"text": "Warning! Table number is not valid", "color": "f46667"},
]

func _send_to_kitchen():
	if table_number.text == "":
		show_popup(0)
	elif not table_number.text.is_valid_int():
		show_popup(3)
	elif len(ordered_items_tracker) == 0:
		show_popup(1)
	else:
		secondary_audio_player.play()
		await show_popup(2)
		order_sent.emit(int(table_number.text), ordered_items_tracker)
		hide_tablet()
		tablet_active = false
		
func show_popup(id : int):
	warning_popup.text = warning_texts[id]["text"]
	warning_popup.reset_size()
	var style_box = warning_popup.get_theme_stylebox("normal")
	style_box.bg_color = Color(warning_texts[id]["color"])
	warning_popup.add_theme_stylebox_override("normal", style_box)
	
	audio_player.play()
	
	var tween = create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(warning_popup, "position:x", 25, 0.2)
	tween.tween_interval(1.5)
	tween.tween_property(warning_popup, "position:x", -450, 0.2)
	await tween.finished

# ----- SHOW/HIDE TABLET -----

func _input(event):
	if event.is_action("ToggleTablet") and tablet_active:
		if tablet_visible:
			hide_tablet()
		else:
			show_tablet()

func show_tablet():
	var tween = create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "position:y", 75, 0.2)
	await tween.finished
	tablet_visible = true

func hide_tablet():
	var tween = create_tween()
	tween.set_ease(Tween.EASE_OUT)
	tween.tween_property(self, "position:y", 650, 0.2)
	await tween.finished
	tablet_visible = false
