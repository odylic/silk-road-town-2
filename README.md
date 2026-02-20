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
