extends DialogueBit
class_name LucasDialogue

func _init(
	inp_text: String = "",
	inp_next_lines: Array[DialogueBit] = [],
	inp_hide_prev: bool = false,
):
	type = "lucas"
	text = inp_text
	hide_prev = inp_hide_prev
	next_lines = inp_next_lines
