extends Node2D

signal start_order_stage(table_n : int, cust_n : int)

@onready var tables = $Tables
@onready var lucas = $RestoLucas
@onready var time = $Time

var chosen_table_n : int
var chosen_cust_n : int

func _ready():
	lucas.arrived_at_table.connect(_on_arrived_at_table)
	for child in tables.get_children():
		child.want_order.connect(_on_want_order)
	spawn_customers()

func _on_want_order(table_n: int, cust_n: int, lucas_pos : Vector2):
	chosen_cust_n = cust_n
	chosen_table_n = table_n
	lucas.start_moving(lucas_pos)

func _on_arrived_at_table():
	await get_tree().create_timer(0.2).timeout
	start_order_stage.emit(chosen_table_n, chosen_cust_n)
	queue_free()

func spawn_customers():
	var spawned : bool = false
	while not spawned:
		for child in tables.get_children():
			if randf() < 0.2:
				spawned = true
				child.make_filled()

func set_time(order_id : int):
	var hour : int = order_id + 19
	if hour < 24:
		time.text = "%d:00" % hour
	else:
		hour = hour % 24
		time.text = "0%d:00" % hour
