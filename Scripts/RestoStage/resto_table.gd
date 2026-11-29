extends Node2D

signal want_order(table_n: int, cust_n: int, lucas_pos : Vector2)

@export var empty_texture : Texture
@export var filled_texture : Texture
@export var n_customers : int
@export var table_number : int
@export var order_wait_time : float

enum TableState {EMPTY, FILLED, WANT_ORDER, WANT_SERVE}
var state : TableState = TableState.EMPTY

@onready var sprite : Sprite2D = $Sprite2D
@onready var balloon : Area2D = $Balloon
@onready var marker : Marker2D = $Marker2D
@onready var table_area : Area2D = $Area2D
@onready var table_number_label : Label = $Label

func _ready():
	balloon.hide()
	
	table_area.input_event.connect(_on_clicked)
	balloon.input_event.connect(_on_clicked)
	
	table_number_label.text = str(table_number)
	
	make_filled()

func make_filled():
	state = TableState.FILLED
	balloon.hide()
	
	sprite.texture = filled_texture
	
	await get_tree().create_timer(order_wait_time).timeout
	if state == TableState.FILLED:
		make_want_order()

func make_want_order():
	state = TableState.WANT_ORDER
	balloon.show()

func _on_clicked(_viewport: Node, event: InputEvent, _shape_idx: int):
	if state == TableState.EMPTY or state == TableState.FILLED:
		return
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		get_viewport().set_input_as_handled()
		if state == TableState.WANT_ORDER:
			balloon.hide()
			want_order.emit(table_number, n_customers, marker.global_position)
