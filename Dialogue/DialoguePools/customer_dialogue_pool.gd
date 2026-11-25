extends Node

var chosen_order_bits : Array = []
var chosen_misc_bits : Array = []

func get_order_bit(item_name : String, first_order : bool = false) -> CustomerDialogue:
	var pool = order_pool["either"].duplicate(true)
	if first_order:
		pool.append_array(order_pool["first"])
	else:
		pool.append_array(order_pool["next"])
	
	for order_bit in chosen_order_bits:
		pool.erase(order_bit)
	
	if len(pool) > 0:
		var chosen_bit : CustomerDialogue = pool.pick_random()
		chosen_order_bits.append(chosen_bit)
		chosen_bit.item = item_name
		return chosen_bit
	else:
		return null

func get_misc_bit() -> CustomerDialogue:
	var pool = misc_pool.duplicate()
	
	for misc_bit in chosen_misc_bits:
		pool.erase(misc_bit)
	
	if len(pool) > 0:
		var chosen_bit = pool.pick_random()
		chosen_misc_bits.append(chosen_bit)
		return chosen_bit
	else:
		return null

# ----- DIALOGUE POOLS -----

var order_pool : Dictionary[String, Array] = {
	"first": [
		CustomerDialogue.new("Yeah, I'll have the %s."),
		CustomerDialogue.new("So, I'll have the %s."),
		CustomerDialogue.new("I'll have a %s."),
		CustomerDialogue.new("Well, first off, I'll have a %s."),
	],
	"either": [
		CustomerDialogue.new("Do you guys have %s? I'll have that, if you do."),
		CustomerDialogue.new("What do you think of %s? It's good, right? I'll have it."),
		CustomerDialogue.new("I heard your %s is great. I'll have that."),
		CustomerDialogue.new("I've just been craving %s! I'll have that."),
		CustomerDialogue.new("I think I'll have %s, if you have it."),
		CustomerDialogue.new("I heard this place is known for their %s. I think I'll have it."),
	],
	"next": [
		CustomerDialogue.new("And I'll also have the %s."),
		CustomerDialogue.new("And I'll have a %s."),
		CustomerDialogue.new("And then I'll have the %s, please."),
		CustomerDialogue.new("And then... uhhh... I'll have the %s."),
		CustomerDialogue.new("Next, I'll take the %s."),
		CustomerDialogue.new("And then I think I'll have the %s."),
	]
}

var misc_pool : Array = [
		CustomerDialogue.new("Say, how long have you been working here?", [
			OrderChoiceDialogue.new("I've been here about... 5 months?", 0, [
				CustomerDialogue.new("Uh huh. Guess you've been at it for a while, huh?", [
					LucasDialogue.new("Yeah...")
				])
			]),
			OrderChoiceDialogue.new("Why do you wanna know?", -10, [
				CustomerDialogue.new("I'm just asking...", [
					LucasDialogue.new("Right... sorry.")
				])
			])]
		),
		CustomerDialogue.new("Is your hair dyed? Is that allowed?", [
			OrderChoiceDialogue.new("Management encourages self expression, to a extent.", 10, [
				CustomerDialogue.new("Really? Cool. Seems like fun.")
			]),
			OrderChoiceDialogue.new("No, and I do a million things I'm not supposed to either.", -10, [
				CustomerDialogue.new("Uh... like what? You don't spit on food, do you?")
			])
		])
]
