extends VBoxContainer

signal item_card_pressed(item_name)

# TODO: use textures

@onready var texture = $TextureRect
@onready var label : Label = $Label

func set_info(menu_item_name : String):
	label.text = menu_item_name

func _gui_input(event):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		item_card_pressed.emit(label.text)
