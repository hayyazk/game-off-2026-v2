extends DialogueBit
class_name OrderChoiceDialogue

var outcome : int

func _init(
	inp_text: String = "",
	inp_outcome: int = 0,
	inp_next_lines: Array[DialogueBit] = [],
	inp_hide_prev: bool = false,
):
	type = "order_choice"
	text = inp_text
	outcome = inp_outcome
	hide_prev = inp_hide_prev
	next_lines = inp_next_lines
