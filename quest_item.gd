extends Area2D

@export var item_name: String = "bandit_token"
@export var display_text: String = "Bandit Token"
@export var hint_text: String = "Press E to pick up"

var player_nearby := false
var picked_up := false

@onready var indicator: Label = $InteractIndicator

func _ready() -> void:
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player") and not picked_up:
		player_nearby = true
		if indicator:
			indicator.visible = true
		print(hint_text)

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		player_nearby = false
		if indicator:
			indicator.visible = false

func _process(_delta: float) -> void:
	if player_nearby and Input.is_action_just_pressed("ui_accept") and not picked_up:
		_pickup()

func _pickup() -> void:
	picked_up = true
	if has_node("/root/QuestManager"):
		get_node("/root/QuestManager").add_item(item_name)

	# Show pickup notification
	var notification = get_tree().get_first_node_in_group("pickup_notification")
	if notification:
		notification.show_pickup(display_text)
	else:
		print("Picked up: ", display_text)

	queue_free()
