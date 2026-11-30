extends Node

@onready var cutscene_map : Dictionary = {
	"intro": intro
}

func get_cutscene_bit(cutscene_name : String, bit_id : int):
	var dialogue = cutscene_map[cutscene_name]
	print(cutscene_name, bit_id, len(dialogue))
	if bit_id < len(dialogue):
		return dialogue[bit_id]
	else:
		return null

var intro : Array = [
	LucasDialogue.new("..."),
	LucasDialogue.new("I should quit."),
	LucasDialogue.new("..."),
	LucasDialogue.new("I mean quit the job. Not..."),
	LucasDialogue.new("...the smoking too, I guess."),
	LucasDialogue.new("But what the hell else am I gonna do? I'm lucky I even got this job."),
	LucasDialogue.new("..."),
	LucasDialogue.new("I didn't think finding work in the city would be so hard... It's the city for goodness' sake! That's where jobs are!"),
	LucasDialogue.new("I left home with nothing and now I talk to myself every night."),
	LucasDialogue.new("I'm not even supposed to be in tonight... ugh!"),
	LucasDialogue.new("Whatever. Enough self pity, Lucas. Let's just get tonight over with."),
	LucasDialogue.new("And tomorrow... maybe tomorrow I'll quit."),
]
