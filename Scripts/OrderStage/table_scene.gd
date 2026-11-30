extends Node2D

@onready var one_table = $OneTable
@onready var two_table = $TwoTable
@onready var four_table = $FourTable
@onready var one_table_label = $OneTable/Label
@onready var two_table_label = $TwoTable/Label
@onready var four_table_label = $FourTable/Label
@onready var black_rect = $ColorRect

@onready var cust_n_mapping = {
	1: {"scene": one_table, "pos_ids": [0], "label": one_table_label},
	2: {"scene": two_table, "pos_ids": [0, 2], "label": two_table_label},
	4: {"scene": four_table, "pos_ids": [0, 1, 1, 2], "label": four_table_label}
}

var current_n : int

func show_table_scene(n : int, table_n : int = 0):
	cust_n_mapping[n]["label"].text = str(table_n)
	cust_n_mapping[n]["scene"].show()
	current_n = n

func hide_table_scene():
	cust_n_mapping[current_n]["scene"].hide()

func get_pos_ids() -> Array:
	return cust_n_mapping[current_n]["pos_ids"]

func highlight_customer(n : int):
	for i in range(current_n):
		var cust = cust_n_mapping[current_n]["scene"].get_child(i+1)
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
