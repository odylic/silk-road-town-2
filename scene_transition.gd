extends Area2D

@export_file("*.tscn") var target_scene: String
@export var spawn_position: Vector2 = Vector2(-1, -1)

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.is_in_group("player"):
		GlobalState.spawn_position = spawn_position
		get_tree().change_scene_to_file(target_scene)
