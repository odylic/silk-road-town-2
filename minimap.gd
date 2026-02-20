extends Control

func _process(_delta: float) -> void:
	queue_redraw()

func _draw() -> void:
	var w := size.x
	var h := size.y
	var scene_path: String = get_tree().current_scene.scene_file_path

	# Detect which scene we're in and delegate to appropriate drawing function
	if scene_path.ends_with("mongolian_steppe_entry.tscn"):
		_draw_entry_map(w, h)
	elif scene_path.ends_with("mongolian_steppe_plaza.tscn"):
		_draw_plaza_map(w, h)
	elif scene_path.ends_with("mongolian_steppe_khan.tscn"):
		_draw_khan_map(w, h)

func _draw_entry_map(w: float, h: float) -> void:
	const WORLD_W := 2400.0
	const WORLD_H := 1800.0

	# Grassland base
	draw_rect(Rect2(0, 0, w, h), Color(0.45, 0.55, 0.35))

	# Darker grass patches
	draw_rect(Rect2(w * 0.125, h * 0.111, w * 0.104, h * 0.111), Color(0.35, 0.5, 0.3))
	draw_rect(Rect2(w * 0.75, h * 0.167, w * 0.125, h * 0.111), Color(0.35, 0.5, 0.3))
	draw_rect(Rect2(w * 0.167, h * 0.722, w * 0.125, h * 0.111), Color(0.35, 0.5, 0.3))
	draw_rect(Rect2(w * 0.708, h * 0.694, w * 0.125, h * 0.111), Color(0.35, 0.5, 0.3))

	# Horizontal dirt road (center)
	var road_y := h * 0.444
	draw_rect(Rect2(0, road_y, w, h * 0.111), Color(0.38, 0.3, 0.18))

	# Buildings from "buildings" group
	for b in get_tree().get_nodes_in_group("buildings"):
		if b is StaticBody2D:
			var gp := (b as StaticBody2D).global_position
			var map_pos := Vector2(gp.x / WORLD_W * w, gp.y / WORLD_H * h)
			draw_circle(map_pos, 3, Color(0.5, 0.3, 0.15))

	_draw_npcs_and_player(WORLD_W, WORLD_H, w, h)
	draw_rect(Rect2(0, 0, w, h), Color(0.7, 0.7, 0.7), false, 1.0)

func _draw_plaza_map(w: float, h: float) -> void:
	const WORLD_W := 2400.0
	const WORLD_H := 1800.0

	# Grassland base
	draw_rect(Rect2(0, 0, w, h), Color(0.45, 0.55, 0.35))

	# Darker grass patches
	draw_rect(Rect2(w * 0.0938, h * 0.125, w * 0.1458, h * 0.139), Color(0.35, 0.5, 0.3))
	draw_rect(Rect2(w * 0.6875, h * 0.333, w * 0.125, h * 0.111), Color(0.35, 0.5, 0.3))
	draw_rect(Rect2(w * 0.1875, h * 0.583, w * 0.104, h * 0.111), Color(0.35, 0.5, 0.3))

	# Vertical dirt road (center)
	var road_x := w * 0.5 - w * 0.05
	draw_rect(Rect2(road_x, 0, w * 0.1, h), Color(0.38, 0.3, 0.18))

	# Horizontal road branches to toll gates
	var road_y := h * 0.5 - h * 0.0536
	draw_rect(Rect2(0, road_y, road_x, h * 0.1071), Color(0.38, 0.3, 0.18))  # West
	draw_rect(Rect2(road_x + w * 0.1, road_y, w - road_x - w * 0.1, h * 0.1071), Color(0.38, 0.3, 0.18))  # East

	# Central market plaza
	draw_circle(Vector2(w * 0.5, h * 0.5), w * 0.075, Color(0.45, 0.35, 0.25))

	# Toll gates
	draw_rect(Rect2(w * 0.075, road_y - h * 0.0268, w * 0.05, h * 0.1607), Color(0.6, 0.6, 0.5))  # West
	draw_rect(Rect2(w * 0.875, road_y - h * 0.0268, w * 0.05, h * 0.1607), Color(0.6, 0.6, 0.5))  # East

	_draw_npcs_and_player(WORLD_W, WORLD_H, w, h)
	draw_rect(Rect2(0, 0, w, h), Color(0.7, 0.7, 0.7), false, 1.0)

func _draw_khan_map(w: float, h: float) -> void:
	const WORLD_W := 2400.0
	const WORLD_H := 1800.0

	# Grassland base
	draw_rect(Rect2(0, 0, w, h), Color(0.45, 0.55, 0.35))

	# Darker grass patches
	draw_rect(Rect2(w * 0.1563, h * 0.5, w * 0.1563, h * 0.1736), Color(0.35, 0.5, 0.3))
	draw_rect(Rect2(w * 0.6563, h * 0.583, w * 0.1458, h * 0.139), Color(0.35, 0.5, 0.3))
	draw_rect(Rect2(w * 0.25, h * 0.792, w * 0.1042, h * 0.139), Color(0.35, 0.5, 0.3))

	# Road from south
	var road_x := w * 0.5 - w * 0.0469
	draw_rect(Rect2(road_x, h * 0.417, w * 0.0938, h * 0.583), Color(0.38, 0.3, 0.18))

	# Khan's compound area (highlighted)
	var compound_x := w * 0.5
	var compound_y := h * 0.208
	draw_circle(Vector2(compound_x, compound_y), w * 0.0938, Color(0.6, 0.4, 0.3))
	draw_rect(Rect2(compound_x - w * 0.0188, compound_y + h * 0.0833, w * 0.0375, h * 0.0556), Color(0.8, 0.2, 0.2))

	_draw_npcs_and_player(WORLD_W, WORLD_H, w, h)
	draw_rect(Rect2(0, 0, w, h), Color(0.7, 0.7, 0.7), false, 1.0)

func _draw_npcs_and_player(world_w: float, world_h: float, w: float, h: float) -> void:
	# NPCs
	for npc in get_tree().get_nodes_in_group("npcs"):
		var gp := (npc as Node2D).global_position
		var map_pos := Vector2(gp.x / world_w * w, gp.y / world_h * h)
		draw_circle(map_pos, 2, Color(0.8, 0.5, 0.2))

	# Player
	var players := get_tree().get_nodes_in_group("player")
	if players.size() > 0:
		var gp := (players[0] as Node2D).global_position
		var map_pos := Vector2(gp.x / world_w * w, gp.y / world_h * h)
		draw_circle(map_pos, 3, Color(0.2, 0.8, 0.3))
