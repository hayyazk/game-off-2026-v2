extends Resource
class_name DialogueBit

var type: String
var text: String
var hide_prev: bool
var next_lines: Array[DialogueBit] = []

func _init(
	inp_text: String = "",
	inp_next_lines: Array[DialogueBit] = [],
	inp_hide_prev: bool = true,
	inp_type: String = "",
):
	type = inp_type
	text = inp_text
	hide_prev = inp_hide_prev
	next_lines = inp_next_lines

func get_text():
	return text

func has_next_lines():
	return len(next_lines) > 0
