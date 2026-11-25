extends Node2D

@onready var one_table = $OneTable
@onready var two_table = $TwoTable
@onready var four_table = $FourTable
@onready var black_rect = $ColorRect

@onready var cust_n_mapping = {
	1: {"scene": one_table, "pos_ids": [0]},
	2: {"scene": two_table, "pos_ids": [0, 2]},
	4: {"scene": four_table, "pos_ids": [0, 1, 1, 2]}
}

var current_n : int

func show_table_scene(n : int):
	cust_n_mapping[n]["scene"].show()
	current_n = n

func hide_table_scene():
	cust_n_mapping[current_n]["scene"].hide()

func get_pos_ids() -> Array:
	return cust_n_mapping[current_n]["pos_ids"]

func highlight_customer(n : int):
	for i in range(current_n):
		var cust = cust_n_mapping[current_n]["scene"].get_child(i)
		if i == n:
			cust.z_index = 1
		else:
			cust.z_index = 0
	black_rect.show()

func unhighlight_customers():
	for i in range(current_n):
		var cust = cust_n_mapping[current_n]["scene"].get_child(i)
		cust.z_index = 0
	black_rect.hide()
