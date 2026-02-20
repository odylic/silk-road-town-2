extends CharacterBody2D

@export var npc_name: String = "Wanderer"
@export var dialogue_lines: Array[String] = ["Hello, traveler."]
@export var wander_enabled: bool = true
@export var wander_radius: float = 150.0
@export var wander_speed: float = 30.0
@export var pause_time_min: float = 2.0
@export var pause_time_max: float = 5.0

var start_position: Vector2
var target_position: Vector2
var is_paused: bool = false
var pause_timer: float = 0.0
var current_dialogue_index: int = 0
var player_nearby: bool = false

@onready var talk_indicator: Label = $TalkIndicator

func _ready() -> void:
	start_position = global_position
	_pick_new_target()

	# Connect to area entered/exited for talk indicator
	var area := Area2D.new()
	var shape := CollisionShape2D.new()
	var circle := CircleShape2D.new()
	circle.radius = 50.0
	shape.shape = circle
	area.add_child(shape)
	add_child(area)
	area.body_entered.connect(_on_player_nearby)
	area.body_exited.connect(_on_player_left)

func _process(_delta: float) -> void:
	if player_nearby and Input.is_action_just_pressed("interact"):
		var dialogue_box = get_tree().get_first_node_in_group("dialogue_box")
		if dialogue_box and not dialogue_box.is_open():
			interact()

func _physics_process(delta: float) -> void:
	if not wander_enabled:
		return

	if is_paused:
		pause_timer -= delta
		if pause_timer <= 0:
			is_paused = false
			_pick_new_target()
		return

	var direction := (target_position - global_position).normalized()
	var distance := global_position.distance_to(target_position)

	if distance < 5.0:
		_start_pause()
	else:
		velocity = direction * wander_speed
		move_and_slide()

func _pick_new_target() -> void:
	var angle := randf() * TAU
	var distance := randf() * wander_radius
	target_position = start_position + Vector2(cos(angle), sin(angle)) * distance

func _start_pause() -> void:
	is_paused = true
	velocity = Vector2.ZERO
	pause_timer = randf_range(pause_time_min, pause_time_max)

func interact() -> void:
	# Show dialogue when player interacts
	var dialogue_box = get_tree().get_first_node_in_group("dialogue_box")
	if dialogue_box:
		dialogue_box.show_dialogue(npc_name, dialogue_lines)

	# Pause wandering briefly during interaction
	_start_pause()

func _on_player_nearby(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_nearby = true
		if talk_indicator:
			talk_indicator.visible = true
		if body.has_node("InteractIndicator"):
			body.get_node("InteractIndicator").visible = true

func _on_player_left(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_nearby = false
		if talk_indicator:
			talk_indicator.visible = false
		if body.has_node("InteractIndicator"):
			body.get_node("InteractIndicator").visible = false
