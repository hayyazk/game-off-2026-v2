extends Label

var id_to_pos : Dictionary[int, float] = {
	0: 250.0,
	1: 500.0,
	2: 750.0
}

var pos_id : int = 0:
	set(value):
		pos_id = value
		position.x = id_to_pos[pos_id]
