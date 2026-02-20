# Mongolian Steppe - Technical Architecture

This document describes the technical implementation of the multi-scene Mongolian steppe game.

## Scene Architecture

### Overview

The game uses a **multi-scene architecture** where different areas exist as separate scenes connected via scene transitions. This provides better performance, organization, and expandability compared to a single large scene.

### Scene Connection Diagram

```
┌──────────────────────────────────────┐
│  mongolian_steppe_khan.tscn          │
│  (1600x1200)                         │
│                                      │
│  • Guard Captain Temujin             │
│  • Guard Khulan                      │
│  • Khan's Large Yurt (blocked)       │
│  • Horses, banners                   │
└─────────────┬────────────────────────┘
              │ (south transition)
              ↓
┌──────────────────────────────────────┐
│  mongolian_steppe_plaza.tscn         │
│  (2000x1400)                         │
│                                      │
│  • Merchant Khenbish (silk)          │
│  • Merchant Tuya (spices)            │
│  • Merchant Erdene (livestock)       │
│  • Toll Keeper Batu (west)           │
│  • Toll Keeper Gerel (east)          │
│  • 3 market stalls                   │
│                                      │
│  West Gate ←─┼─→ East Gate          │
│  (future)     │   (future)           │
└─────────────┬────────────────────────┘
              │ (south transition)
              ↓
┌──────────────────────────────────────┐
│  mongolian_steppe_entry.tscn         │
│  (1600x1200)                         │
│                                      │
│  • Food Vendor Narangerel            │
│  • Supplies Trader Bataar            │
│  • 2 market stalls                   │
│  • Entry point (player starts here)  │
└──────────────────────────────────────┘
```

### World Sizes

| Scene | Dimensions | Aspect Ratio | Purpose |
|-------|-----------|--------------|---------|
| Entry Area | 1600x1200 | 4:3 | Introduction, small market |
| Market Plaza | 2000x1400 | ~3:2 | Main hub, larger for market |
| Khan's Compound | 1600x1200 | 4:3 | End goal, focused area |

**Design Rationale:**
- Smaller than single 3200x2400 scene = better performance
- Plaza is larger (2000x1400) to accommodate more merchants and toll roads
- All scenes fit viewport (1280x720) with room for camera movement

## Scene Transition System

### Implementation

**scene_transition.gd** - Reusable script attached to Area2D nodes:

```gdscript
extends Area2D

@export_file("*.tscn") var target_scene: String
@export var spawn_position: Vector2 = Vector2(-1, -1)

func _ready():
    body_entered.connect(_on_body_entered)

func _on_body_entered(body):
    if body.is_in_group("player"):
        GlobalState.spawn_position = spawn_position
        get_tree().change_scene_to_file(target_scene)
```

**Key Features:**
- **Area2D Detection**: Triggers when player enters collision zone
- **Export Variables**: Configure target scene and spawn position in editor
- **GlobalState Integration**: Sets spawn position before scene change
- **Group Check**: Only responds to player (not NPCs or other objects)

### Transition Placement

**Entry Scene:**
- North transition at (800, 50) → Plaza scene, spawn at (1000, 1300)

**Plaza Scene:**
- South transition at (1000, 1300) → Entry scene, spawn at (800, 200)
- North transition at (1000, 50) → Khan scene, spawn at (800, 1100)

**Khan Scene:**
- South transition at (800, 1150) → Plaza scene, spawn at (1000, 200)

**Design Notes:**
- Transitions placed just before scene edges
- Spawn positions place player safely inside target scene
- CollisionShape2D typically 200x100 for comfortable trigger zone
- Visual indicator (semi-transparent ColorRect) shows transition area

## Global State System

### Extended GlobalState

**global_state.gd** - Autoloaded singleton for persistent data:

```gdscript
extends Node

# Scene transition tracking
var spawn_position: Vector2 = Vector2(-1.0, -1.0)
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
```

**Current Usage:**
- `spawn_position`: Set by scene transitions to position player in target scene
- `previous_scene` / `return_position`: Reserved for interior/exterior transitions

**Future Usage:**
- `toll_west_paid` / `toll_east_paid`: Track toll payments when economy is added
- `has_khan_letter` / `khan_quest_stage`: Track quest progress
- `gold`: Currency for trading and tolls
- `inventory`: Items acquired from merchants or quests

### Player Spawn Logic

**In player.gd `_ready()` function:**

```gdscript
func _ready():
    if GlobalState.spawn_position != Vector2(-1, -1):
        global_position = GlobalState.spawn_position
        GlobalState.spawn_position = Vector2(-1, -1)  # Reset
```

This allows scene transitions to override the player's scene-defined position.

## Minimap System

### Per-Scene Minimaps

Each scene has a custom minimap script with scene-specific world dimensions:

| Minimap Script | World Size | Map Size | Features |
|----------------|------------|----------|----------|
| minimap_entry.gd | 1600x1200 | 160x120 | Vertical road, small market |
| minimap_plaza.gd | 2000x1400 | 160x112 | Cross roads, toll gates |
| minimap_khan.gd | 1600x1200 | 160x120 | Compound highlighted |

### Key Constants

```gdscript
const WORLD_W := 1600.0  # Actual world width
const WORLD_H := 1200.0  # Actual world height
const MAP_W := 160.0     # Minimap width
const MAP_H := 120.0     # Minimap height
```

### Coordinate Transformation

```gdscript
func _world_to_map(world_pos: Vector2) -> Vector2:
    var x := (world_pos.x / WORLD_W) * MAP_W
    var y := (world_pos.y / WORLD_H) * MAP_H
    return Vector2(x, y)
```

Scales world coordinates to minimap proportionally.

### Drawing Strategy

**Grassland Theme:**
```gdscript
# Base terrain
draw_rect(Rect2(0, 0, MAP_W, MAP_H), Color(0.45, 0.55, 0.35), true)

# Roads
draw_rect(Rect2(road_x, 0, road_width, MAP_H), Color(0.38, 0.3, 0.18), true)

# Points of interest
draw_circle(Vector2(plaza_x, plaza_y), radius, Color(0.45, 0.35, 0.25))

# NPCs (orange)
draw_circle(npc_pos, 2, Color(0.8, 0.5, 0.2))

# Player (green)
draw_circle(player_pos, 3, Color(0.2, 0.8, 0.3))
```

Each minimap redraws every frame (`_process()` calls `queue_redraw()`) for real-time updates.

## Reusable Systems

### Player System
**player.gd / player.tscn**
- WASD movement
- CharacterBody2D with collision
- Group: "player" (for transitions and NPC detection)
- Camera2D child with scene-specific limits

**Unchanged from silk-road-journey-game**

### NPC System
**npc.gd / npc.tscn**
- CharacterBody2D with collision
- Exported variables: `npc_name`, `dialogue_lines`, `npc_color`
- Group: "npcs" (for minimap rendering)
- Proximity-based interaction (E/Space key)

**Unchanged from silk-road-journey-game**

### Dialogue System
**dialogue_box.gd / dialogue_box.tscn**
- CanvasLayer UI overlay
- Displays NPC name and dialogue
- Cycles through dialogue lines
- Hides when not in use

**Unchanged from silk-road-journey-game**

## Scene Structure

### Standard Scene Hierarchy

```
SceneName (Node2D)
├── Ground (Node2D)
│   ├── BaseGrassland (ColorRect)
│   ├── DarkGrassPatches (ColorRect x3-4)
│   └── DirtRoads (ColorRect)
├── Structures (Node2D)
│   ├── Yurts (StaticBody2D with Polygon2D + CollisionPolygon2D)
│   ├── MarketStalls (StaticBody2D with ColorRect + CollisionShape2D)
│   └── TollGates (StaticBody2D - decorative only)
├── Decorations (Node2D)
│   ├── Rocks (StaticBody2D with Polygon2D + CollisionPolygon2D)
│   ├── GrassTufts (Polygon2D - no collision)
│   ├── Banners (ColorRect - Khan scene only)
│   └── Horses (StaticBody2D - Khan scene only)
├── NPCs (Node2D)
│   ├── [NPC instances]
│   └── GuardBlocker (StaticBody2D - Khan scene only)
├── Borders (StaticBody2D)
│   ├── WestWall (CollisionShape2D)
│   ├── EastWall (CollisionShape2D)
│   ├── NorthWall (CollisionShape2D)
│   └── SouthWall (CollisionShape2D)
├── Player (CharacterBody2D instance)
│   └── Camera2D
├── UI (CanvasLayer)
│   ├── Minimap (Control with script)
│   └── DialogueBox (instance)
└── Transitions (Node2D)
    ├── NorthTransition (Area2D instance)
    └── SouthTransition (Area2D instance)
```

**Organization Benefits:**
- Clear separation of concerns
- Easy to find and edit specific elements
- Consistent across all scenes
- Supports future expansion (add more NPCs, structures, etc.)

## Color Palette

### Terrain
```gdscript
Base Grassland:   Color(0.45, 0.55, 0.35)  # Green-tan
Dark Grass:       Color(0.35, 0.50, 0.30)  # Darker green
Dirt Road:        Color(0.38, 0.30, 0.18)  # Brown
```

### Buildings
```gdscript
Yurt Felt:        Color(0.95, 0.92, 0.85)  # Off-white/cream
Yurt Door:        Color(0.40, 0.30, 0.20)  # Brown wood
Market Stalls:    Color(0.45, 0.35, 0.25)  # Brown wood
Toll Gates:       Color(0.60, 0.60, 0.50)  # Gray-tan
```

### NPCs
```gdscript
Guards:           Color(0.50, 0.50, 0.80)  # Blue
Merchants:        Color(0.80, 0.50, 0.20)  # Orange/gold
Toll Keepers:     Color(0.60, 0.60, 0.50)  # Gray-tan
```

### Decorations
```gdscript
Rocks:            Color(0.50, 0.50, 0.50)  # Gray
Grass Tufts:      Color(0.30, 0.45, 0.25)  # Dark green
Red Banners:      Color(0.80, 0.20, 0.20)  # Red
Horses:           Color(0.35, 0.25, 0.15)  # Brown
```

### UI
```gdscript
Transition Zone:  Color(0.50, 0.50, 1.00, 0.3)  # Semi-transparent blue
```

## Performance Optimizations

### Multi-Scene Benefits
1. **Smaller World Size**: 1600-2000px per scene vs 3200px single scene
2. **Fewer Nodes**: Only active scene loaded in memory
3. **Better Culling**: Camera limits prevent rendering off-screen areas
4. **Easier Profiling**: Can optimize individual scenes independently

### Rendering Optimization
- Use ColorRect for simple shapes (faster than sprites)
- Polygon2D for yurts and rocks (procedural, no textures)
- StaticBody2D for non-moving collision objects
- Minimaps redraw only visible area (160x120 max)

### Future Optimizations
- Implement scene preloading for smoother transitions
- Add fade transitions between scenes
- Consider culling distant decorations in larger scenes
- Use VisibleOnScreenNotifier2D for conditional NPC updates

## Future Expansion Hooks

### Toll Payment System

**Add to toll keeper NPCs:**
```gdscript
@export var toll_price: int = 10

func interact():
    if GlobalState.gold >= toll_price:
        GlobalState.gold -= toll_price
        GlobalState.toll_west_paid = true
        # Remove gate collision barrier
        get_node("../WestTollGate/BlockerCollision").queue_free()
    else:
        # Show "not enough gold" dialogue
```

**Add collision barriers at toll gates** (currently decorative only):
- Add CollisionShape2D to toll gate structures
- Remove collision when payment flag is set
- Add visual feedback (gate opens, color changes)

### Quest System

**Example: "Gain Audience with Khan" Quest**

**Stage 0: Initial State**
- Guards block compound entrance
- Dialogue hints at needing credentials

**Stage 1: Learn About Silk Gift**
- Merchant Khenbish suggests silk as gift
- `khan_quest_stage = 1`

**Stage 2: Acquire Silk**
- Add silk to inventory via trading system
- `has_khan_letter = true` (or similar flag)
- `khan_quest_stage = 2`

**Stage 3: Present to Guards**
- Guards check `has_khan_letter` flag
- Remove `GuardBlocker` collision
- Grant access to Khan's yurt
- `khan_quest_stage = 3`

**Stage 4: Enter Khan's Interior**
- Add interior scene (mongolian_khan_interior.tscn)
- Use `previous_scene` and `return_position` for exit
- Meet Khan, complete quest

### Inventory System

**Extend GlobalState:**
```gdscript
var inventory: Dictionary = {
    "silk": 0,
    "spices": 0,
    "gold": 50,
    "letter_of_introduction": false
}

func add_item(item_name: String, quantity: int = 1):
    if inventory.has(item_name):
        inventory[item_name] += quantity
    else:
        inventory[item_name] = quantity

func remove_item(item_name: String, quantity: int = 1) -> bool:
    if inventory.has(item_name) and inventory[item_name] >= quantity:
        inventory[item_name] -= quantity
        return true
    return false

func has_item(item_name: String, quantity: int = 1) -> bool:
    return inventory.has(item_name) and inventory[item_name] >= quantity
```

**Create inventory UI:**
- CanvasLayer overlay (similar to DialogueBox)
- Grid of item icons with quantities
- Open with I key or button
- Display gold amount

### Trading System

**Extend npc.gd:**
```gdscript
@export var is_merchant: bool = false
@export var trade_items: Dictionary = {}  # {"silk": 20, "spices": 15}

func interact():
    if is_merchant:
        show_trade_menu()
    else:
        show_dialogue()

func show_trade_menu():
    # Display items and prices
    # Allow player to buy/sell
    # Update GlobalState.gold and inventory
```

### Additional Scenes

**West Toll Road Area:**
- Bandit encounters (combat system)
- Nomadic traders
- Hidden treasures

**East Toll Road Area:**
- Additional merchants
- Quest givers
- Side routes to other regions

**Khan's Interior:**
- Inside the large yurt
- Meet the Khan
- Throne room, advisors
- Quest completion dialogue

**Future Regions:**
- Continue east: Taklamakan Desert, Chinese cities
- Continue west: Persian markets, Mediterranean ports
- Create full Silk Road journey

## Testing & Verification

### Scene Transition Testing
1. Entry → Plaza: Walk north, verify spawn at plaza south
2. Plaza → Entry: Walk south, verify spawn at entry north
3. Plaza → Khan: Walk north, verify spawn at khan south
4. Khan → Plaza: Walk south, verify spawn at plaza north
5. Multiple round trips: Verify no position drift or errors

### Per-Scene Testing
1. Movement to all corners, verify camera limits
2. Talk to all NPCs, verify dialogue cycles
3. Collision on all structures and decorations
4. Minimap shows correct terrain and entities
5. Borders prevent escape from scene

### Integration Testing
1. Project opens in Godot 4.3 without errors
2. Main scene (entry) loads first
3. All groups properly assigned (player, npcs, buildings)
4. DialogueBox works in all scenes
5. GlobalState persists across scene changes
6. Minimap renders correctly in each scene

### Future Testing (when systems added)
1. Toll payment deducts gold and sets flags
2. Inventory adds/removes items correctly
3. Quest stages progress as expected
4. Additional scenes connect properly
5. Interior scenes use return_position correctly

## Advantages of This Architecture

### Performance
- Smaller world sizes per scene = better FPS
- Only active scene loaded in memory
- Easier to optimize individual areas
- Better for mobile/web exports

### Organization
- Each scene has clear purpose
- Easier to find and edit specific areas
- Less cluttered scene hierarchy
- New developers can understand structure quickly

### Expandability
- Simple to add new scenes (copy template, modify)
- Scene transitions already implemented and reusable
- Can create branching paths easily
- Supports multiple routes to same destination

### Narrative Flow
- Natural progression: entry → market → Khan
- Builds anticipation as player moves north
- Each scene can have distinct atmosphere
- Easy to add cutscenes at scene transitions

### Maintenance
- Smaller scenes = less git merge conflicts
- Can work on different scenes in parallel
- Easier to test individual areas
- Less risk of breaking entire game with one change

## Technical Constraints

### Godot 4.3 Requirements
- Uses GDScript (not C#)
- Requires CharacterBody2D (not legacy KinematicBody2D)
- Scene instancing with unique UIDs
- Autoload system for GlobalState

### Limitations
- No support for diagonal transitions (only N/S/E/W)
- Scene changes are instant (no fade yet)
- No scene preloading (loads on transition)
- No dynamic world streaming (discrete scenes only)

### Future Improvements
- Add fade transitions between scenes
- Implement scene preloading for smoother changes
- Support diagonal transitions (NE, NW, SE, SW)
- Add dynamic loading for very large worlds
- Implement scene pooling for frequently visited areas

## Conclusion

This multi-scene architecture provides a solid foundation for expanding the Mongolian steppe game and the broader Silk Road journey series. The separation of scenes, reusable transition system, and future expansion hooks enable adding new content without refactoring core systems.

The design prioritizes:
- **Performance**: Smaller scenes, optimized rendering
- **Maintainability**: Clear structure, consistent patterns
- **Expandability**: Easy to add scenes, systems, content
- **Player Experience**: Smooth transitions, intuitive navigation

With the toll, quest, inventory, and trading systems planned but not yet implemented, the project is ready for incremental feature additions without disrupting the working foundation.
