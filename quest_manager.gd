extends Node

# Quest state tracking
var quests := {
	"merchant_khenbish": false,  # Silk merchant task
	"merchant_tuya": false,       # Spice merchant task
	"merchant_erdene": false,     # Horse merchant task
	"has_recommendation": false,  # Got letter from merchants
	"met_khan": false,            # Completed Khan meeting
	"chosen_specialty": "",       # Player's trading specialty
}

# Quest item inventory
var inventory := {
	"bandit_token": false,
	"spice_sack": false,
	"lost_horse_rope": false,
}

func complete_quest(quest_name: String) -> void:
	if quest_name in quests:
		quests[quest_name] = true
		print("Quest completed: ", quest_name)
		_check_recommendation()

func add_item(item_name: String) -> void:
	if item_name in inventory:
		inventory[item_name] = true
		print("Item acquired: ", item_name)

func has_item(item_name: String) -> bool:
	return inventory.get(item_name, false)

func is_quest_complete(quest_name: String) -> bool:
	return quests.get(quest_name, false)

func _check_recommendation() -> void:
	# Need 2 of 3 merchant quests complete to get recommendation
	var completed := 0
	if quests["merchant_khenbish"]: completed += 1
	if quests["merchant_tuya"]: completed += 1
	if quests["merchant_erdene"]: completed += 1

	if completed >= 2 and not quests["has_recommendation"]:
		quests["has_recommendation"] = true
		print("Achievement: Received merchant recommendation!")

func can_enter_khan() -> bool:
	return quests["has_recommendation"]

func set_specialty(specialty: String) -> void:
	quests["chosen_specialty"] = specialty
	quests["met_khan"] = true
	print("Trading specialty chosen: ", specialty)
