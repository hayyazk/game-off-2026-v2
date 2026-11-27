extends DialogueBit
class_name ChoiceDialogue

func _init(
	inp_text: String = "",
	inp_next_lines: Array[DialogueBit] = [],
	inp_hide_prev: bool = false,
):
	type = "choice"
	text = inp_text
	hide_prev = inp_hide_prev
	next_lines = inp_next_lines
