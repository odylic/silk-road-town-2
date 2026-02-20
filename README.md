# Mongolian Steppe - Silk Road Journey (Part 2)

A Godot 4.3 top-down exploration game set in the Mongolian steppe, the second major region in the Silk Road journey series. Navigate through interconnected scenes from the entry market to the Great Khan's compound.

## Overview

This project builds on the silk-road-journey-game foundation with a **multi-scene architecture**. Three interconnected scenes represent different areas of the Mongolian steppe:

1. **Entry Area** - Small market at the southern entrance
2. **Market Plaza** - Bustling central market with toll roads
3. **Khan's Compound** - The Great Khan's restricted compound

## Features

### Multi-Scene World
- **Scene Transitions**: Walk through transition zones to seamlessly move between areas
- **Persistent State**: Player progress and flags tracked via QuestManager across all scenes
- **Optimized Performance**: Smaller world sizes per scene (1600-2000px) for better FPS

### Quest System
- **Quest Manager**: Singleton autoload tracking quest progress and inventory
- **Collectible Items**: 3 quest items scattered across the world (Bandit Token, Spice Sack, Horse Rope)
- **Pickup Notifications**: Visual feedback when collecting items
- **Interconnected Storylines**: NPCs reference each other and provide hints about quest items

### NPCs & Dialogue
- **30+ NPCs across 3 scenes** with unique personalities and dialogue
- **Stationary NPCs**: Merchants, toll keepers, and guards at fixed locations
- **Wandering NPCs**: 18 dynamic characters who patrol areas and can be approached anywhere
- **Children NPCs**: Smaller, faster playful children (scaled to 0.6) who run around the plaza
- **Interaction Indicators**: "!" appears above NPCs and player when interaction is available

### Scene Breakdown

#### Scene 1: Entry Area (mongolian_steppe_entry.tscn)
- **World Size**: 2400x1800
- **Stationary NPCs**: Food Vendor Narangerel, Supplies Trader Bataar, Injured Merchant Ganzorig
- **Wandering NPCs**: Worried Mother Oyunaa, Scholar Enkhtaivan, Young Herder Batbayar, Old Caravan Master Ganbaatar, Musician Tserendorj
- **Quest Items**: All three collectibles located here (Bandit Token, Spice Sack, Horse Rope)
- **Features**: Small market, road leading to plaza, rocks and decorations
- **Transitions**: East → Market Plaza

#### Scene 2: Market Plaza (mongolian_steppe_plaza.tscn)
- **World Size**: 2400x1800
- **Stationary NPCs**: Merchant Khenbish (quest giver - silk), Merchant Tuya (quest giver - spices), Merchant Erdene (quest giver - livestock), Toll Keeper Batu (west), Toll Keeper Gerel (east), Local Herder, Traveling Monk
- **Wandering NPCs**: Shopper Sarangerel, Playful Children (Altantsetseg & Dorjsuren), Noble Lady Bolormaa, Small Trader Jargal, Seer Narantsetseg, Off-Duty Guard Batzorig
- **Features**: Central market plaza with merchant stalls, toll roads branching east/west, rocks and decorations
- **Transitions**: West → Entry Area, North → Khan's Compound

#### Scene 3: Khan's Compound (mongolian_steppe_khan.tscn)
- **World Size**: 2400x1800
- **Stationary NPCs**: Guard Captain Temujin, Guard Khulan
- **Wandering NPCs**: Patrol Guards (Altan & Tseren), Servants (Chimeg & Cook Naran), Foreign Diplomat Rashid, Chinese Scholar Li Wei, Stable Hand Dorj
- **Features**: Khan's large yurt, guards blocking entrance (requires recommendation), red banners, horses
- **Transitions**: South → Market Plaza

### Visual Theme
- **Grassland Terrain**: Green/tan base with darker grass patches
- **Dirt Roads**: Brown pathways connecting scenes
- **Yurts**: Circular felt structures (Mongolian traditional housing)
- **Cultural Elements**: Red banners, Mongolian horses, traditional names

### Minimap
- **Scene-Specific**: Each scene has its own minimap showing terrain and layout
- **Real-Time Updates**: Shows player position and NPCs
- **Adaptive Sizing**: Matches world dimensions per scene

## Controls

- **WASD / Arrow Keys**: Move player
- **E / Space**: Interact with NPCs and objects
- **Mouse**: Click dialogue to advance

## How to Play

1. Open the project in Godot 4.3
2. Run the project (F5) - starts in Entry Area scene
3. Explore the market and talk to NPCs
4. Walk north through transition zones to reach the Market Plaza
5. Continue north to reach the Khan's Compound
6. Try to enter the compound (guards will block you - quest content for future!)

## Game Systems

### Scene Transition System
- **Automatic Transitions**: Walk into blue transition zones on roads
- **Spawn Positioning**: Player appears at designated position in target scene
- **Bidirectional**: Can travel back and forth between scenes

### Dialogue System
- **Multiple Lines**: Each NPC has 4-5 dialogue lines that cycle
- **Context-Aware**: NPCs provide hints about quests, items, and other characters
- **Proximity-Based**: "!" indicator appears when near interactive NPCs
- **Visual Feedback**: Indicators on both NPC and player when interaction is available

### Quest & Item System
- **Quest Manager**: Central tracking system for quests and inventory
- **Three Main Quests**: Each major merchant offers a quest requiring item retrieval
- **Quest Items**: Bandit Token (red cloth), Spice Sack, Horse Lead Rope
- **Pickup Notifications**: Golden text notification appears at bottom of screen when collecting items
- **Interconnected Stories**: NPCs reference quest items and provide hints to their locations

### Toll System (Hooks for Future)
- **Current**: Toll keepers explain the concept via dialogue
- **Future**: Will require gold payment to access toll roads
- **Flags Ready**: `toll_west_paid` and `toll_east_paid` in GlobalState

## Current Quest System

### "Gain Audience with Khan" Quest Chain
1. **Talk to Merchants**: Three merchants (Khenbish, Tuya, Erdene) each offer quests
2. **Collect Quest Items**: Find three items scattered in Entry Area
   - Bandit Token (red cloth) - proof of courage
   - Spice Sack - stolen by bandits
   - Horse Lead Rope - from Erdene's lost horse
3. **Return Items**: Complete quests to earn merchant recommendations
4. **Access Khan**: Guards allow entry with merchant support

### Quest Items Location Guide
- **Bandit Token**: Western area of Entry scene near left border
- **Spice Sack**: Southern area of Entry scene
- **Horse Rope**: Eastern area of Entry scene near rocks

## Future Expansion

### Complete Quest Turn-In System
- Implement merchant quest completion dialogue
- Remove guard blocker when player has recommendations
- Add Khan NPC who offers specialty choice (Silk, Spices, or Horses)

### Economy System
- Add gold currency tracking
- Implement actual toll payment mechanics
- Enable trading with merchants for goods
- Physical barriers at toll gates until payment

### Additional Scenes
- **West Toll Road**: Bandit encounters, nomadic traders
- **East Toll Road**: Additional merchants, quest givers
- **Khan's Interior**: Enter the yurt, meet the Khan, choose specialty
- **More Regions**: Continue the Silk Road journey eastward

### Enhanced Systems
- Visual inventory UI showing collected items
- Quest log tracking active and completed quests
- More interconnected NPC storylines
- Dynamic world events based on quest progress

## NPCs by Scene

### Entry Area (8 NPCs)
**Stationary:**
- **Food Vendor Narangerel**: Sells food and mare's milk
- **Supplies Trader Bataar**: Sells tools and equipment
- **Injured Merchant Ganzorig**: Tells of bandit attack, hints about Bandit Token

**Wandering:**
- **Worried Mother Oyunaa**: Concerned about her missing husband
- **Scholar Enkhtaivan**: Documenting the Silk Road trade routes
- **Young Herder Batbayar**: Learning to tend herds, mentions lost horses
- **Old Caravan Master Ganbaatar**: Veteran traveler with 40 years experience
- **Musician Tserendorj**: Street performer who turns news into songs

### Market Plaza (13 NPCs)
**Stationary:**
- **Merchant Khenbish**: Quest giver - wants Bandit Token to prove courage
- **Merchant Tuya**: Quest giver - needs stolen Spice Sack recovered
- **Merchant Erdene**: Quest giver - lost her prize horse's Lead Rope
- **Toll Keeper Batu**: Guards western toll road
- **Toll Keeper Gerel**: Guards eastern toll road
- **Local Herder**: Gossips about Merchant Erdene's lost horse
- **Traveling Monk**: Warns about bandits on western road

**Wandering:**
- **Shopper Sarangerel**: Looking for wedding silk, complains about prices
- **Child Altantsetseg**: Playful merchant's daughter (scaled smaller, runs fast)
- **Child Dorjsuren**: Fastest runner in the plaza (scaled smaller, runs fast)
- **Noble Lady Bolormaa**: Wealthy visitor from the capital
- **Small Trader Jargal**: Anxious about late caravan shipment
- **Seer Narantsetseg**: Fortune teller who senses great changes coming
- **Guard Batzorig**: Off-duty Khan's guard taking a break

### Khan's Compound (9 NPCs)
**Stationary:**
- **Guard Captain Temujin**: Blocks compound entrance, requires recommendation
- **Guard Khulan**: Hints at gaining audience with Khan through merchants

**Wandering:**
- **Guard Altan**: Patrol guard keeping compound secure
- **Guard Tseren**: Patrol guard, trained by Captain Temujin
- **Servant Chimeg**: Household servant preparing for audiences
- **Cook Naran**: Chef preparing feast, needs spices from Merchant Tuya
- **Diplomat Rashid**: Persian envoy seeking trade agreement
- **Scholar Li Wei**: Chinese observer studying Khan's governance
- **Stable Hand Dorj**: Tends to Khan's prize horses

## Technical Details

### Reused Systems
- Player movement (WASD controls, collision)
- NPC interaction (proximity-based, E/Space to interact)
- Dialogue box (cycling text display)
- Global state (scene transitions, flag tracking)
- Minimap (real-time world view)

### New Systems
- Scene transition (Area2D-based scene loading)
- Multi-scene architecture (separate scenes, spawn positioning)
- Quest manager singleton (inventory and quest tracking)
- Wandering NPC AI (patrol behavior, pause mechanics, interaction zones)
- Item pickup system (collectible items with visual feedback)
- Interaction indicators (visual "!" markers for all interactables)
- Pickup notifications (on-screen golden text feedback)

### Color Palette
- Grassland: `Color(0.45, 0.55, 0.35)`
- Dark Grass: `Color(0.35, 0.50, 0.30)`
- Dirt Road: `Color(0.38, 0.3, 0.18)`
- Yurt Felt: `Color(0.95, 0.92, 0.85)`
- Guards: `Color(0.5, 0.5, 0.8)`
- Merchants: `Color(0.8, 0.5, 0.2)`

## Implementation Guide

This section provides detailed technical specifications for recreating the game systems.

### Player System (player.gd/tscn)

**Node Structure:**
```
Player (CharacterBody2D) - in group "player"
├── Sprite (Polygon2D) - 30x30 rectangle
├── CollisionShape2D (RectangleShape2D 30x30)
└── InteractIndicator (Label)
    - text: "!"
    - visible: false
    - offset: (-8, -50) relative to player
    - font_size: 32
    - color: Color(1, 1, 0, 1) yellow
```

**Player Movement:**
```gdscript
extends CharacterBody2D

const SPEED = 200.0

func _physics_process(_delta: float) -> void:
    var input_vector := Vector2.ZERO
    input_vector.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
    input_vector.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")

    velocity = input_vector.normalized() * SPEED
    move_and_slide()
```

### Stationary NPC System (npc.gd/tscn)

**Node Structure:**
```
NPC (StaticBody2D) - in group "npcs"
├── Sprite (Polygon2D) - 30x30 rectangle
├── CollisionShape2D (RectangleShape2D 30x30)
├── TalkIndicator (Label)
│   - text: "!"
│   - visible: false
│   - offset: (-8, -50)
│   - font_size: 32
│   - color: Color(1, 1, 0, 1)
└── InteractionArea (Area2D)
    └── CollisionShape2D (RectangleShape2D 80x80)
```

**Export Variables:**
```gdscript
@export var npc_name: String = "Villager"
@export var dialogue_lines: Array[String] = ["Hello!", "Nice day!", "Visit again!"]
@export var interaction_offset: Vector2 = Vector2.ZERO
@export var interaction_size: Vector2 = Vector2(80, 80)
```

**Interaction Logic:**
```gdscript
func _process(_delta):
    if player_nearby and Input.is_action_just_pressed("interact"):
        var dialogue_box = get_tree().get_first_node_in_group("dialogue_box")
        if dialogue_box and not dialogue_box.is_open():
            interact()

func _on_body_entered(body):
    if body.name == "Player":
        player_nearby = true
        if body.has_node("InteractIndicator"):
            body.get_node("InteractIndicator").visible = true
        if has_node("TalkIndicator"):
            $TalkIndicator.visible = true
```

### Wandering NPC System (wandering_npc.gd/tscn)

**Node Structure:**
```
WanderingNPC (CharacterBody2D) - in group "wandering"
├── Sprite (Polygon2D) - 30x30 rectangle
├── CollisionShape2D (RectangleShape2D 30x30)
└── TalkIndicator (Label)
    - text: "!"
    - visible: false
    - offset: (-8, -50)
```

**Export Variables with Typical Values:**
```gdscript
@export var npc_name: String = "Wanderer"
@export var dialogue_lines: Array[String] = ["Hello, traveler."]
@export var wander_enabled: bool = true
@export var wander_radius: float = 150.0      # Range: 60-150
@export var wander_speed: float = 30.0        # Range: 20-60
@export var pause_time_min: float = 2.0       # Range: 0.8-3.5
@export var pause_time_max: float = 5.0       # Range: 1.8-6.0
```

**NPC Speed Profiles:**
- **Slow (elderly, noble)**: speed 20-24, radius 60-75, pause 3-6s
- **Normal (adults)**: speed 28-35, radius 80-120, pause 2-4.5s
- **Fast (children)**: speed 55-60, radius 140-150, pause 0.8-2s, scale 0.6

**Wandering AI:**
```gdscript
func _ready() -> void:
    start_position = global_position
    _pick_new_target()

    # Create dynamic interaction area
    var area := Area2D.new()
    var shape := CollisionShape2D.new()
    var circle := CircleShape2D.new()
    circle.radius = 50.0
    shape.shape = circle
    area.add_child(shape)
    add_child(area)
    area.body_entered.connect(_on_player_nearby)
    area.body_exited.connect(_on_player_left)

func _pick_new_target() -> void:
    var angle := randf() * TAU
    var distance := randf() * wander_radius
    target_position = start_position + Vector2(cos(angle), sin(angle)) * distance

func _physics_process(delta: float) -> void:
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
```

**Interaction Triggering:**
```gdscript
func _process(_delta: float) -> void:
    if player_nearby and Input.is_action_just_pressed("interact"):
        var dialogue_box = get_tree().get_first_node_in_group("dialogue_box")
        if dialogue_box and not dialogue_box.is_open():
            interact()

func interact() -> void:
    var dialogue_box = get_tree().get_first_node_in_group("dialogue_box")
    if dialogue_box:
        dialogue_box.show_dialogue(npc_name, dialogue_lines)
    _start_pause()  # Stop wandering during conversation
```

### Quest Item System (quest_item.gd/tscn)

**Node Structure:**
```
QuestItem (Area2D)
├── Sprite (Polygon2D) - distinctive shape/color per item
├── CollisionShape2D (CircleShape2D radius 30)
└── InteractIndicator (Label)
    - text: "!"
    - visible: false
    - offset: (-8, -40)
```

**Export Variables:**
```gdscript
@export var item_name: String = "bandit_token"
@export var display_text: String = "Bandit Token"
@export var hint_text: String = "Press E to pick up"
```

**Pickup Logic:**
```gdscript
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

    queue_free()
```

**Quest Items Configuration:**
- **BanditToken**: position Vector2(150, 900), display "Red Bandit Token"
- **SpiceSack**: position Vector2(200, 1100), display "Stolen Spice Sack"
- **HorseRope**: position Vector2(1850, 550), display "Lost Horse Lead Rope"

### Quest Manager System (quest_manager.gd)

**Autoload Singleton** - Add to Project Settings → Autoload as "QuestManager"

```gdscript
extends Node

var quests := {
    "merchant_khenbish": false,
    "merchant_tuya": false,
    "merchant_erdene": false,
    "has_recommendation": false,
}

var inventory := {
    "bandit_token": false,
    "spice_sack": false,
    "lost_horse_rope": false,
}

func add_item(item_name: String) -> void:
    if item_name in inventory:
        inventory[item_name] = true
        print("Added to inventory: ", item_name)

func has_item(item_name: String) -> bool:
    return inventory.get(item_name, false)

func complete_quest(quest_name: String) -> void:
    if quest_name in quests:
        quests[quest_name] = true

func is_quest_complete(quest_name: String) -> bool:
    return quests.get(quest_name, false)
```

### Dialogue Box System (dialogue_box.gd/tscn)

**Node Structure:**
```
DialogueBox (CanvasLayer) - layer 20, in group "dialogue_box"
└── Panel (Panel)
    - anchored to bottom
    - offset_top: -200
    - height: 200
    └── MarginContainer
        - margins: left 230, top/bottom/right 20
        └── VBoxContainer
            ├── NameLabel (Label)
            │   - font_size: 24
            │   - color: Color(1, 0.8, 0.2, 1)
            └── TextLabel (Label)
                - font_size: 18
                - autowrap_mode: 3
```

**Dialogue Management:**
```gdscript
var is_showing := false
var current_lines: Array[String] = []
var current_index := 0

func show_dialogue(npc_name: String, lines: Array[String]) -> void:
    is_showing = true
    current_lines = lines
    current_index = 0
    $Panel/MarginContainer/VBoxContainer/NameLabel.text = npc_name
    _display_current_line()
    visible = true

func _display_current_line() -> void:
    $Panel/MarginContainer/VBoxContainer/TextLabel.text = current_lines[current_index]

func _input(event):
    if is_showing and event.is_action_pressed("ui_accept"):
        current_index = (current_index + 1) % current_lines.size()
        if current_index == 0:
            close_dialogue()
        else:
            _display_current_line()

func is_open() -> bool:
    return is_showing
```

### Pickup Notification System (pickup_notification.gd/tscn)

**Node Structure:**
```
PickupNotification (CanvasLayer) - layer 100, in group "pickup_notification"
└── NotificationLabel (Label)
    - anchored to bottom center
    - anchor_top: 1.0
    - offset_top: -220
    - offset_bottom: -200
    - font_size: 20
    - color: Color(1, 0.9, 0.3, 1) golden
    - shadow_color: Color(0, 0, 0, 1)
    - shadow_offset: (2, 2)
    - horizontal_alignment: 1 (center)
```

**Display Logic:**
```gdscript
@onready var label: Label = $NotificationLabel
var display_time: float = 0.0

func show_pickup(item_name: String) -> void:
    label.text = "Picked up: " + item_name
    label.visible = true
    display_time = 2.5

func _process(delta: float) -> void:
    if display_time > 0:
        display_time -= delta
        if display_time <= 0:
            label.visible = false
```

### Scene Transition System (scene_transition.gd/tscn)

**Node Structure:**
```
SceneTransition (Area2D) - in group "transitions"
├── TransitionZone (ColorRect)
│   - color: Color(0.2, 0.5, 0.8, 0.3) semi-transparent blue
│   - size: 100x100 typical
└── CollisionShape2D (RectangleShape2D matching ColorRect)
```

**Export Variables:**
```gdscript
@export var target_scene: String = ""
@export var spawn_position: Vector2 = Vector2.ZERO
```

**Transition Logic:**
```gdscript
func _ready() -> void:
    body_entered.connect(_on_body_entered)

func _on_body_entered(body: Node2D) -> void:
    if body.is_in_group("player") and target_scene != "":
        get_tree().change_scene_to_file(target_scene)
        # Note: spawn_position handled by target scene's _ready()
```

**Typical Transition Configurations:**
- Entry → Plaza: position (1900, 900), target "mongolian_steppe_plaza.tscn", spawn (200, 900)
- Plaza → Entry: position (200, 900), target "mongolian_steppe_entry.tscn", spawn (1900, 900)
- Plaza → Khan: position (800, 200), target "mongolian_steppe_khan.tscn", spawn (800, 1050)
- Khan → Plaza: position (800, 1150), target "mongolian_steppe_plaza.tscn", spawn (800, 200)

### Minimap System (minimap.gd)

**Node Structure:**
```
Minimap (Control)
├── Background (ColorRect)
│   - size: 240x180
│   - color: Color(0.2, 0.2, 0.2, 0.8)
└── MapCanvas (Control)
    - custom draw using _draw()
```

**Coordinate Transformation:**
```gdscript
const WORLD_WIDTH = 2400
const WORLD_HEIGHT = 1800
const MAP_WIDTH = 240
const MAP_HEIGHT = 180

func _draw() -> void:
    var w = MAP_WIDTH
    var h = MAP_HEIGHT

    # Draw grassland
    draw_rect(Rect2(0, 0, w, h), Color(0.45, 0.55, 0.35))

    # Draw roads (centered example)
    var road_x := w * 0.5 - w * 0.05  # Center minus half road width
    draw_rect(Rect2(road_x, 0, w * 0.1, h), Color(0.38, 0.3, 0.18))

    # Draw player
    var player = get_tree().get_first_node_in_group("player")
    if player:
        var player_map_pos = Vector2(
            (player.global_position.x / WORLD_WIDTH) * MAP_WIDTH,
            (player.global_position.y / WORLD_HEIGHT) * MAP_HEIGHT
        )
        draw_circle(player_map_pos, 3, Color(1, 0, 0))

    # Draw NPCs
    for npc in get_tree().get_nodes_in_group("npcs"):
        var npc_map_pos = Vector2(
            (npc.global_position.x / WORLD_WIDTH) * MAP_WIDTH,
            (npc.global_position.y / WORLD_HEIGHT) * MAP_HEIGHT
        )
        draw_circle(npc_map_pos, 2, Color(0, 1, 0))
```

### Scene Structure Template

**Each Scene Contains:**
```
SceneName (Node2D)
├── Ground (ColorRect) - grassland color, 2400x1800
├── Roads (Node2D)
│   └── [Multiple ColorRect for dirt roads]
├── Decorations (Node2D)
│   ├── Yurt1, Yurt2 (StaticBody2D + Polygon2D + CollisionPolygon2D)
│   ├── Rock1, Rock2 (StaticBody2D + Polygon2D + CollisionPolygon2D)
│   └── GrassTuft1, GrassTuft2 (Polygon2D only, decorative)
├── NPCs (Node2D)
│   ├── [Stationary NPCs - instance of npc.tscn]
│   └── [Wandering NPCs - instance of wandering_npc.tscn]
├── QuestItems (Node2D) - only in Entry scene
│   ├── BanditToken (instance of quest_item.tscn)
│   ├── SpiceSack (instance of quest_item.tscn)
│   └── HorseRope (instance of quest_item.tscn)
├── Borders (StaticBody2D)
│   ├── NorthWall, SouthWall, EastWall, WestWall (CollisionShape2D)
│   └── [Additional wall segments as needed]
├── Player (instance of player.tscn)
│   └── Camera2D
│       - limit_left: 0, limit_top: 0
│       - limit_right: 2400, limit_bottom: 1800
├── UI (CanvasLayer)
│   ├── Minimap (instance of minimap.tscn)
│   ├── DialogueBox (instance of dialogue_box.tscn)
│   └── PickupNotification (instance of pickup_notification.tscn)
└── Transitions (Node2D)
    └── [Multiple SceneTransition instances]
```

### Input Action Mappings

Configure in Project Settings → Input Map:
```
interact: E key, Space key
ui_accept: E key, Space key (for item pickup)
ui_left: A key, Left Arrow
ui_right: D key, Right Arrow
ui_up: W key, Up Arrow
ui_down: S key, Down Arrow
```

### Common Patterns

**NPC Placement Guidelines:**
- Stationary NPCs: Place on or near roads, inside yurts, at gates
- Wandering NPCs: start_position becomes wander center
- Children: scale = Vector2(0.6, 0.6), wander_speed = 55-60
- Guards: typically wander_radius 100-120, speed 28-30
- Civilians: wander_radius 70-95, speed varies 22-40
- Quest givers: Always stationary, positioned at market stalls

**Collision Shape Sizes:**
- Player/NPC body: RectangleShape2D 30x30
- Interaction zones: RectangleShape2D 80x80 or CircleShape2D radius 50
- Quest items: CircleShape2D radius 30
- Yurts: Custom polygon matching visual shape
- Rocks: Custom polygon matching visual shape
- Border walls: RectangleShape2D 50x1800 or 2400x50

**Dialogue Writing Guidelines:**
- 4-5 lines per NPC
- Quest givers: Hint at quest, describe item, mention reward
- Gossips: Provide clues about quest items or other NPCs
- Wandering NPCs: Personality-driven, some reference quests indirectly
- Children: Short, energetic lines with *actions*

## Project Structure

```
silk-road-town-2/
├── mongolian_steppe_entry.tscn    # Entry area scene
├── mongolian_steppe_plaza.tscn    # Market plaza scene
├── mongolian_steppe_khan.tscn     # Khan's compound scene
├── scene_transition.gd/tscn       # Reusable transition system
├── minimap.gd                     # Main minimap system
├── player.gd/tscn                 # Player character
├── npc.gd/tscn                    # Stationary NPC system
├── wandering_npc.gd/tscn          # Wandering NPC system with AI
├── quest_item.gd/tscn             # Collectible quest items
├── quest_manager.gd               # Quest & inventory tracking (autoload)
├── dialogue_box.gd/tscn           # Dialogue UI
├── pickup_notification.gd/tscn    # Item pickup notification UI
├── global_state.gd                # Persistent state management
└── project.godot                  # Godot project config
```

## Development Notes

- Built with Godot 4.3
- Uses GDScript for all logic
- No external assets required
- Fully procedural graphics (ColorRect, Polygon2D)
- Scene transitions use Area2D collision detection
- GlobalState autoload persists data across scenes

## Connection to Silk Road Journey Series

This is **Part 2** of the Silk Road journey series:
- **Part 1**: Western frontier town (silk-road-journey-game)
- **Part 2**: Mongolian steppe (this project)
- **Future Parts**: Continue eastward along the historical Silk Road

The multi-scene architecture allows for expansion into a full journey game where players travel from the Mediterranean to China, experiencing different cultures and regions along the way.

## Credits

Built on the foundation of silk-road-journey-game with expanded multi-scene capabilities.
