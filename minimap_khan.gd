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
	draw_rect(Rect2(25, 60, 30, 25), Color(0.35, 0.50, 0.30), true)
	draw_rect(Rect2(105, 70, 35, 20), Color(0.35, 0.50, 0.30), true)
	draw_rect(Rect2(40, 95, 25, 20), Color(0.35, 0.50, 0.30), true)

	# Road from south (actual position x=725-875, y=600-1200)
	var road_left := (725.0 / WORLD_W) * MAP_W
	var road_right := (875.0 / WORLD_W) * MAP_W
	var road_top := (600.0 / WORLD_H) * MAP_H
	var road_bottom := (1200.0 / WORLD_H) * MAP_H
	draw_rect(Rect2(road_left, road_top, road_right - road_left, road_bottom - road_top), Color(0.38, 0.3, 0.18), true)

	# Khan's compound area (highlighted) - Khan's yurt at (800, 300)
	var compound_x := (800.0 / WORLD_W) * MAP_W
	var compound_y := (300.0 / WORLD_H) * MAP_H
	draw_circle(Vector2(compound_x, compound_y), 15, Color(0.6, 0.4, 0.3))  # Compound
	draw_rect(Rect2(compound_x - 3, compound_y - 8, 6, 8), Color(0.8, 0.2, 0.2), true)  # Red banner

	# NPCs (guards)
	var npcs := get_tree().get_nodes_in_group("npcs")
	for npc in npcs:
		var npc_pos := _world_to_map(npc.global_position)
		draw_circle(npc_pos, 2, Color(0.5, 0.5, 0.8))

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
