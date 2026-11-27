extends DialogueBit
class_name LucyDialogue

var item: String

func _init(
	inp_text: String = "",
	inp_next_lines: Array[DialogueBit] = [],
	inp_hide_prev: bool = true,
):
	type = "lucy"
	text = inp_text
	hide_prev = inp_hide_prev
	next_lines = inp_next_lines
