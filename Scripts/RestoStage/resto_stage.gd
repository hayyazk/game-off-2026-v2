extends Node2D

@onready var tables = $Tables
@onready var lucas = $RestoLucas

func _ready():
	for child in tables.get_children():
		child.want_order.connect(_on_want_order)

func _on_want_order(table_n: int, cust_n: int, lucas_pos : Vector2):
	print("Order: ", table_n, " ", cust_n, " ", lucas_pos)
	lucas.start_moving(lucas_pos)
