extends HBoxContainer

signal x_pressed(item_name : String)

@onready var label : Label = $Label
@onready var amount_label : Label = $Amount
@onready var x_button : Button = $Button

var amount : int = 0:
	set(value):
		amount = value
		amount_label.text = str(amount)

func _ready():
	x_button.pressed.connect(func () : x_pressed.emit(label.text))

func set_info(menu_item_name : String):
	amount += 1
	label.text = menu_item_name

func add_amount():
	amount += 1
