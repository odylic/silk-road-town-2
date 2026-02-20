extends Control

const WORLD_W := 2400.0
const WORLD_H := 1800.0
const MAP_W := 160.0
const MAP_H := 112.0

@onready var player := get_tree().get_first_node_in_group("player")

func _ready() -> void:
	custom_minimum_size = Vector2(MAP_W, MAP_H)

func _draw() -> void:
	# Grassland base
	draw_rect(Rect2(0, 0, MAP_W, MAP_H), Color(0.45, 0.55, 0.35), true)

	# Darker grass patches
	draw_rect(Rect2(15, 15, 35, 25), Color(0.35, 0.50, 0.30), true)
	draw_rect(Rect2(110, 40, 30, 20), Color(0.35, 0.50, 0.30), true)
	draw_rect(Rect2(30, 70, 25, 20), Color(0.35, 0.50, 0.30), true)
	draw_rect(Rect2(120, 85, 30, 20), Color(0.35, 0.50, 0.30), true)

	# Vertical dirt road (actual position x=725-875, y=0-1400, center at 800)
	var road_x := (800.0 / WORLD_W) * MAP_W  # Center of vertical road
	var road_width := (150.0 / WORLD_W) * MAP_W  # Width of road
	var road_end_y := (1400.0 / WORLD_H) * MAP_H  # Road ends at y=1400
	draw_rect(Rect2(road_x - road_width / 2.0, 0, road_width, road_end_y), Color(0.38, 0.3, 0.18), true)

	# Horizontal road branches (actual: West x=0-875, East x=725-2000, both y=800-1000)
	var horiz_top := (800.0 / WORLD_H) * MAP_H
	var horiz_bottom := (1000.0 / WORLD_H) * MAP_H
	var horiz_height := horiz_bottom - horiz_top
	var horiz_west_right := (875.0 / WORLD_W) * MAP_W  # West ends at 875
	var horiz_east_left := (725.0 / WORLD_W) * MAP_W   # East starts at 725
	var horiz_east_right := (2000.0 / WORLD_W) * MAP_W # East ends at 2000
	draw_rect(Rect2(0, horiz_top, horiz_west_right, horiz_height), Color(0.38, 0.3, 0.18), true)  # West
	draw_rect(Rect2(horiz_east_left, horiz_top, horiz_east_right - horiz_east_left, horiz_height), Color(0.38, 0.3, 0.18), true)  # East
	var road_y := (900.0 / WORLD_H) * MAP_H  # Keep for toll gates

	# Central market plaza
	var plaza_x := MAP_W / 2.0
	var plaza_y := MAP_H / 2.0
	draw_circle(Vector2(plaza_x, plaza_y), 12, Color(0.45, 0.35, 0.25))

	# Toll gates
	var gate_height := 18.0
	draw_rect(Rect2(12, road_y - gate_height / 2.0, 8, gate_height), Color(0.6, 0.6, 0.5), true)  # West gate
	draw_rect(Rect2(MAP_W - 20, road_y - gate_height / 2.0, 8, gate_height), Color(0.6, 0.6, 0.5), true)  # East gate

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
