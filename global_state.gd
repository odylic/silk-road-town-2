extends Node

# Set this before changing scenes to override the player's spawn position.
# (-1, -1) means "use the scene's default position".
var spawn_position: Vector2 = Vector2(-1.0, -1.0)

# Scene transition tracking for interior/exterior travel
var previous_scene: String = ""
var return_position: Vector2 = Vector2(-1.0, -1.0)

# Toll payment tracking (for future economy system)
var toll_west_paid: bool = false
var toll_east_paid: bool = false

# Khan quest tracking (for future quest system)
var has_khan_letter: bool = false
var khan_quest_stage: int = 0

# Economy (hooks for future expansion - not used yet)
var gold: int = 50  # Starting gold when system is implemented
var inventory: Array[String] = []
