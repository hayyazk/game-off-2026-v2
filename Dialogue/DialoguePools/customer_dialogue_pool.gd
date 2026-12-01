extends Node

var chosen_order_bits : Array = []
var chosen_misc_bits : Array = []

func get_greeting_bit() -> CustomerDialogue:
	return greeting_pool.pick_random()

func get_order_bit(item_name : String) -> CustomerDialogue:
	var pool = order_pool.duplicate()
	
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

var greeting_pool : Array = [
	CustomerDialogue.new("Ready as I'll ever be!"),
	CustomerDialogue.new("Yup!"),
	CustomerDialogue.new("I'm ready to order."),
]

var order_pool : Array = [
	CustomerDialogue.new("Do you guys have %s? I'll have that, if you do."),
	CustomerDialogue.new("What do you think of %s? It's good, right? I'll have it."),
	CustomerDialogue.new("I heard your %s is great. I'll have that."),
	CustomerDialogue.new("I've just been craving %s! I'll have that."),
	CustomerDialogue.new("I think I'll have %s, if you have it."),
	CustomerDialogue.new("I heard this place is known for their %s. I think I'll have it."),
	CustomerDialogue.new("And I'll also have the %s."),
	CustomerDialogue.new("And I'll have a %s."),
	CustomerDialogue.new("And then I'll have the %s, please."),
	CustomerDialogue.new("And then... uhhh... I'll have the %s."),
	CustomerDialogue.new("Next, I'll take the %s."),
	CustomerDialogue.new("And then I think I'll have the %s."),
	CustomerDialogue.new("I'll have a %s."),
	CustomerDialogue.new("Hmm... should I? Yeah, okay, I'll have the %s."),
]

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
		]),
		CustomerDialogue.new("Hey, um... I got dared by a friend... to ask, are you taken?", [
			OrderChoiceDialogue.new("Oh, uh, no. No, I'm not.", 10, [
				CustomerDialogue.new("O-okay! Okay. Cool. Sorry for asking.", [
					LucasDialogue.new("I'm not interested either, though... sorry.")
				])
			]),
			OrderChoiceDialogue.new("What's it to you?", -10, [
				CustomerDialogue.new("Jeez, sorry...")
			])
		]),
		CustomerDialogue.new("Should I get this...? No, no, nevermind."),
		CustomerDialogue.new("Oh, hey I know this song!", [
			CustomerDialogue.new("Ladadadadaaa ladadadadaaa.", [
				CustomerDialogue.new("Ahem. Anyways.")
			])
		]),
		CustomerDialogue.new("How old are you, if you don't mind me asking?", [
			OrderChoiceDialogue.new("I do mind.", -10, [
				CustomerDialogue.new("Oh, alright....")
			]),
			OrderChoiceDialogue.new("Sorry, we don't disclose personal info to customers.", 0, [
				CustomerDialogue.new("Oh, alright....")
			])
		]),
		CustomerDialogue.new("Oh, hold on a minute, I just gotta answer this.", [
			CustomerDialogue.new("*Phone call noises*", [
				CustomerDialogue.new("*More phone call noises*", [
					CustomerDialogue.new("*Phone call goodbye noises*", [
						CustomerDialogue.new("Right, okay, for my order...")
					])
				])
			])
		]),
		CustomerDialogue.new("The stuff here is way too overpriced, wouldn't you agree?", [
			OrderChoiceDialogue.new("But you're gonna pay anyways.", -10, [
				CustomerDialogue.new("...")
			]),
			OrderChoiceDialogue.new("Oh, absolutely.", 10, [
				CustomerDialogue.new("Right? Glad you think so. Think you could give me a discount?", [
					OrderChoiceDialogue.new("Hah. No. As if!", -10, [
						CustomerDialogue.new("I was kidding, jeez.")
					]),
					OrderChoiceDialogue.new("Sorry, I can't.", 0, [
						CustomerDialogue.new("That's alright.")
					])
				])
			]),
			OrderChoiceDialogue.new("I can neither agree nor disagree.", 0, [
				CustomerDialogue.new("Oh, alright...")
			]),
		]),
		CustomerDialogue.new("Oh, I just can't choose!"),
		CustomerDialogue.new("I think I'll have- no, no, that's way too expensive."),
		CustomerDialogue.new("It's a really nice night out, I just noticed."),
		CustomerDialogue.new("Eenie, meenie, miney, mo."),
		CustomerDialogue.new("I could have this... or I could have that! Choices, choices."),
		CustomerDialogue.new("Oh, this song is nice. I wonder what it's called."),
]
