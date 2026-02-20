extends CanvasLayer

@onready var label: Label = $NotificationLabel
var display_time: float = 0.0

func _ready() -> void:
	label.visible = false

func _process(delta: float) -> void:
	if display_time > 0:
		display_time -= delta
		if display_time <= 0:
			label.visible = false

func show_pickup(item_name: String) -> void:
	label.text = "Picked up: " + item_name
	label.visible = true
	display_time = 2.5  # Show for 2.5 seconds
