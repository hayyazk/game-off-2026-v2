extends Node2D

@onready var tables = $Tables
@onready var lucas = $RestoLucas

var chosen_table_n : int
var chosen_cust_n : int

func _ready():
	lucas.arrived_at_table.connect(_on_arrived_at_table)
	for child in tables.get_children():
		child.want_order.connect(_on_want_order)

func _on_want_order(table_n: int, cust_n: int, lucas_pos : Vector2):
	chosen_cust_n = cust_n
	chosen_table_n = table_n
	lucas.start_moving(lucas_pos)

func _on_arrived_at_table():
	print("Go to order stage")
