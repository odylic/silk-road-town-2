extends Control

const WORLD_W := 2400.0
const WORLD_H := 1800.0
const MAP_W := 160.0
const MAP_H := 120.0

@onready var player := get_tree().get_first_node_in_group("player")

func _ready() -> void:
	custom_minimum_size = Vector2(MAP_W, MAP_H)

func _draw() -> void:
	# Grassland base
	draw_rect(Rect2(0, 0, MAP_W, MAP_H), Color(0.45, 0.55, 0.35), true)

	# Darker grass patches
	draw_rect(Rect2(20, 20, 40, 30), Color(0.35, 0.50, 0.30), true)
	draw_rect(Rect2(100, 50, 35, 25), Color(0.35, 0.50, 0.30), true)
	draw_rect(Rect2(40, 80, 30, 20), Color(0.35, 0.50, 0.30), true)

	# Vertical dirt road
	var road_x := MAP_W / 2.0 - 7.5
	draw_rect(Rect2(road_x, 0, 15, MAP_H), Color(0.38, 0.3, 0.18), true)

	# Small market area
	var market_y := 70.0
	draw_circle(Vector2(MAP_W / 2, market_y), 8, Color(0.45, 0.35, 0.25))

	# NPCs
	var npcs := get_tree().get_nodes_in_group("npcs")
	for npc in npcs:
		var npc_pos := _world_to_map(npc.global_position)
		draw_circle(npc_pos, 2, Color(0.8, 0.5, 0.2))

	# Player
	if player:
		var player_pos := _world_to_map(player.global_position)
		draw_circle(player_pos, 3, Color(0.2, 0.8, 0.3))

func _process(_delta: float) -> void:
	queue_redraw()

func _world_to_map(world_pos: Vector2) -> Vector2:
	var x := (world_pos.x / WORLD_W) * MAP_W
	var y := (world_pos.y / WORLD_H) * MAP_H
	return Vector2(x, y)
