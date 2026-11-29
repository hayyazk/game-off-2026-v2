extends Node2D

var resto_stage_scene = preload("uid://t2slgguumjgc")
var order_stage_scene = preload("uid://c0jnega14lety")

func _ready():
	var inst = resto_stage_scene.instantiate()
	add_child(inst)
	inst.start_order_stage.connect(_on_start_order_stage)

func _on_start_order_stage(table_n : int, cust_n : int):
	var inst = order_stage_scene.instantiate()
	add_child(inst)
	inst.generate_orders(cust_n)
	inst.table_number = table_n
