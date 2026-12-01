extends Node

@onready var cutscene_map : Dictionary = {
	"intro": intro,
	"kitchen": kitchen,
	"shelves": shelves
}

func get_cutscene_bit(cutscene_name : String, bit_id : int):
	var dialogue = cutscene_map[cutscene_name]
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

var kitchen : Array = [
	LucasDialogue.new("Alright. Work ti- gah!"),
	CustomerDialogue.new("Lucas! You're late."),
	LucasDialogue.new("Yeah, I- I'm aware. I mean, that's what happens when I get called in TWENTY MINUTES-"),
	CustomerDialogue.new("Don't raise your voice at me, or your paycheck is getting cut."),
	LucasDialogue.new("You mean last month's paycheck that's been held up for weeks? You have it? Where is it then?"),
	CustomerDialogue.new("Ugh! Be grateful I even still let you work here."),
	LucasDialogue.new("I know. I am. Really grateful."),
	CustomerDialogue.new("*Sigh*. Our liquor order just came in. Go grab the boxes downstairs and restock our shelves."),
	LucasDialogue.new("..."),
	LucasDialogue.new("Yeah, fine, whatever. On it, boss!"),
	LucasDialogue.new("I *just* got up here. Stupid boss, stupid job. Restocking isn't even my job!", [], true),
	LucasDialogue.new("*Sigh*..."),
	LucasDialogue.new("Right. On it..."),
]

var shelves : Array = [
	LucasDialogue.new("..aaaand that's the last one."),
	LucasDialogue.new("Ugh, my back..."),
	LucasDialogue.new("Now I guess I should be heading out."),
	LucasDialogue.new("But..."),
	LucasDialogue.new("I found this pretty little thing. No label. No idea where to put it."),
	LucasDialogue.new("Well, no, I guess it does have a label. Useless, though. What is it made of, holo-something?"),
	LucasDialogue.new("It's thick. *Viscous*. Weird. And it's sparkling?"),
	LucasDialogue.new("I wonder what it is...?"),
	ChoiceDialogue.new("Drink it.", [], true),
	LucasDialogue.new("No. No, I can't. I don't even know what it is! I shouldn't!"),
	ChoiceDialogue.new("Drink it.", [], true),
	LucasDialogue.new("This is a bad idea."),
	ChoiceDialogue.new("Open it up. And drink.", [], true),
	LucasDialogue.new("..."),
	LucasDialogue.new("..."),
	LucasDialogue.new("..."),
	CustomerDialogue.new("...as? LUCAS!"),
	LucasDialogue.new("Hmm?"),
	CustomerDialogue.new("The hell did you just do, Lucas? I told you to restock the shelves, not sample it!"),
	LucasDialogue.new("Really? Oh..."),
	CustomerDialogue.new("That's it. I've had it with you. This is your last shift."),
	CustomerDialogue.new("When you're done, I'll hand you last month's payment."),
	CustomerDialogue.new("And every mistake you make, I'm taking a cut from it."),
	LucasDialogue.new("Whaa...?"),
	CustomerDialogue.new("Now get up and get out of here!"),
	LucasDialogue.new("Huh...? Oh, I guess I gotta get to work..."),
	LucasDialogue.new("Last shift, huh? Finally..."),
]
