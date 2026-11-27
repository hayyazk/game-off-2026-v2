extends Node

@onready var convos : Array = [first_convo]

func get_lucy_bit(convo_id, bit_id) -> DialogueBit:
	return convos[convo_id][bit_id]

var first_convo : Array = [
	LucyDialogue.new("I see someone is having a hard time.", [
		ChoiceDialogue.new("Who are you?"),
		ChoiceDialogue.new("Where am I?"),
	]),
	LucyDialogue.new("Let me introduce myself. My name is Lucy!"),
	LucyDialogue.new("You must be Lucas. It's a pleasure to meet you."),
	LucasDialogue.new("That doesn't really answer my question... Lucy."),
	LucyDialogue.new("I'm just what you find when you down a bottle labelled holographic foil.", [
		ChoiceDialogue.new("What are you doing here?")
	]),
	LucyDialogue.new("To help you, of course!"),
	CustomerDialogue.new("The customer would like %s, Lucas."),
	LucyDialogue.new("You see, I happen to be an accomplished server, myself!"),
	CustomerDialogue.new("Next, the customer wants %s."),
	LucyDialogue.new("That was a long time ago, though. Now I'm the store manager."),
	LucasDialogue.new("I recognise that uniform..."),
	CustomerDialogue.new("And the customer wants %s."),
	LucyDialogue.new("Oh yes. Babeh's Chicken, right?"),
	LucasDialogue.new("Yeah, I quit after... uh... I don't remember."),
	CustomerDialogue.new("Well, the customer wants %s."),
	LucyDialogue.new("Your coworker asked you to fill in for the third time that week."),
	LucasDialogue.new("H- how did you know that?"),
	CustomerDialogue.new("The customer wants %s."),
	LucyDialogue.new("I didn't. Quit, that is."),
	LucyDialogue.new("I defended myself to the manager and got that coworker reprimanded."),
	LucasDialogue.new("What?"),
	LucyDialogue.new("That's all the time I have here. Good luck, Lucas!")
]
