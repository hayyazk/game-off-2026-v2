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
]
