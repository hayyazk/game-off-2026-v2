extends CharacterBody2D

signal arrived_at_table()

@export var move_speed : float = 180.0
@export var arrival_distance : float = 4.0

@onready var nav_agent : NavigationAgent2D = $NavigationAgent2D

var _target_pos: Vector2
var _is_moving: bool = false
var _has_arrived : bool = false

func _ready():
	nav_agent.target_reached.connect(_on_target_reached)

func _physics_process(delta):
	if not _is_moving:
		velocity = Vector2.ZERO
		move_and_slide()
		return
	 
	if nav_agent.is_navigation_finished():
		finish_moving()
		return
	
	var next_path_pos = nav_agent.get_next_path_position()
	var direction = global_position.direction_to(next_path_pos)
	velocity = _snap_to_cardinal(direction) * move_speed
	move_and_slide()
		
func start_moving(target_pos : Vector2):
	_target_pos = target_pos
	_is_moving = true
	nav_agent.target_position = target_pos
	_has_arrived = false

func finish_moving():
	if _has_arrived:
		return
		
	_is_moving = false
	_has_arrived = true
	velocity = Vector2.ZERO
	move_and_slide()
	arrived_at_table.emit()

func _on_target_reached():
	if _is_moving:
		finish_moving()

func _snap_to_cardinal(vec: Vector2) -> Vector2:
	if vec.length_squared() == 0.0:
		return Vector2.ZERO
	
	if absf(vec.x) >= absf(vec.y):
		return Vector2(signf(vec.x), 0.0)
	else:
		return Vector2(0.0, signf(vec.y))
