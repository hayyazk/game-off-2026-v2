extends CanvasLayer

signal progress_dialogue

@onready var dialogue_pool = $CustomerDialoguePool
@onready var customer_box = $CustomerBox

func _input(event):
	if event.is_action_pressed("ProgressDialogue") and customer_box.visible:
		progress_dialogue.emit()

func show_dialogue(pos_id : int, item_name : String, first : bool = false):
	var dialogue_bit : CustomerDialogue = dialogue_pool.get_order_bit(item_name, first)
	customer_box.pos_id = pos_id
	customer_box.text = dialogue_bit.get_text()
	customer_box.show()

func hide_dialogue():
	customer_box.hide()
