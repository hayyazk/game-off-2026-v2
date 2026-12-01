extends VBoxContainer

signal item_card_pressed(item_name)

@onready var texture = $TextureRect
@onready var label : Label = $Label

func set_info(menu_item_name : String):
	label.text = menu_item_name
	var tex = load("res://Textures/Menu/%s.png" % menu_item_name)
	if tex != null:
		texture.texture = tex
	else:
		texture.texture = load("res://Textures/Menu/not_found.png")

func _gui_input(event):
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		item_card_pressed.emit(label.text)
