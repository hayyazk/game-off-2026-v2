extends HBoxContainer

signal order_choice_pressed(order_choice_bit : OrderChoiceDialogue)
signal choice_pressed(choice_bit : ChoiceDialogue)

var choice_box = preload("uid://bpo3ex2pkdnls")

func add_order_choice(choice_bit : OrderChoiceDialogue):
	var inst = choice_box.instantiate()
	add_child(inst)
	inst.text = choice_bit.get_text()
	inst.order_choice_bit = choice_bit
	inst.pressed.connect(_on_order_choice_pressed.bind(inst.order_choice_bit))
	inst.reset_size()

func _on_order_choice_pressed(order_choice_bit : OrderChoiceDialogue):
	order_choice_pressed.emit(order_choice_bit)
	for child in get_children():
		child.queue_free()

func add_choice(choice_bit : ChoiceDialogue):
	var inst = choice_box.instantiate()
	add_child(inst)
	inst.text = choice_bit.get_text()
	inst.choice_bit = choice_bit
	inst.pressed.connect(_on_choice_pressed.bind(inst.choice_bit))
	inst.reset_size()

func _on_choice_pressed(choice_bit : ChoiceDialogue):
	choice_pressed.emit(choice_bit)
	for child in get_children():
		child.queue_free()
