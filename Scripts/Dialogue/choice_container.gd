extends HBoxContainer

signal choice_pressed(order_choice_bit : OrderChoiceDialogue)

var choice_box = preload("uid://bpo3ex2pkdnls")

func add_order_choice(choice_bit : OrderChoiceDialogue):
	var inst = choice_box.instantiate()
	add_child(inst)
	inst.text = choice_bit.get_text()
	inst.order_choice_bit = choice_bit
	inst.pressed.connect(_on_order_choice_pressed.bind(inst.order_choice_bit))
	inst.reset_size()

func _on_order_choice_pressed(order_choice_bit : OrderChoiceDialogue):
	choice_pressed.emit(order_choice_bit)
	for child in get_children():
		child.queue_free()
