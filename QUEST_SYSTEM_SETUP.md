# Quest System Implementation Guide

## Setup Instructions

### 1. Add QuestManager as Autoload Singleton

1. In Godot, go to **Project → Project Settings → Autoload**
2. Click the folder icon and select `quest_manager.gd`
3. Set the Node Name to: `QuestManager`
4. Click **Add**
5. Click **Close**

This makes the QuestManager accessible from any scene via `/root/QuestManager`

## Quest System Overview

### The Story

**Player Goal:** Become an authorized Silk Road trader by earning the Khan's blessing

**Quest Flow:**
1. **Entry Scene** - Learn about the quest from NPCs
2. **Plaza Scene** - Complete merchant tasks to earn recommendations
3. **Khan Scene** - Present recommendations and choose your trading specialty

### Quest Structure

#### Quest 1: Prove Your Worth (Plaza)

**Three merchant tasks** (player must complete ANY 2 of 3):

1. **Merchant Khenbish (Silk)**: Bring back a Bandit Token
   - Item location: Entry scene, western side (150, 900)
   - NPC dialogue explains bandits wear red tokens

2. **Merchant Tuya (Spices)**: Recover stolen Spice Sack
   - Item location: Entry scene, western side (200, 1100)
   - Injured Traveler NPC hints at location

3. **Merchant Erdene (Horses)**: Find lost Horse Rope
   - Item location: Entry scene, eastern rocks (1850, 550)
   - Gossiping Local hints at location

#### Quest 2: Enter the Khan's Compound

- Once 2/3 merchant quests complete, player receives recommendation
- Guards allow passage to Khan's yurt
- Player meets Khan and chooses specialty: Silk, Spices, or Horses

## New NPCs Added

### Entry Scene
- **Weathered Guide** (400, 900): Explains the quest system
- **Injured Traveler** (350, 650): Hints about bandits and spices

### Plaza Scene
- **Local Herder** (650, 850): Hints about lost horse location
- **Traveling Monk** (1400, 820): Hints about bandit camp

### Khan Scene
- **Elder Advisor Sukhbat** (950, 320): Provides world-building lore

## Quest Items

All quest items are in the Entry scene:
- **Bandit Token** (150, 900) - glowing golden item
- **Spice Sack** (200, 1100) - glowing golden item
- **Horse Rope** (1850, 550) - glowing golden item

Press **E** (ui_accept) when near an item to pick it up.

## Updated NPC Dialogue

All three plaza merchants now explain their quests clearly:
- **Merchant Khenbish**: Wants proof of courage (bandit token)
- **Merchant Tuya**: Wants spices recovered
- **Merchant Erdene**: Wants lost horse found

Guards at Khan's compound explain you need merchant recommendations.

## How It Works

### Quest Tracking
- `QuestManager` singleton tracks all quest states
- Call `QuestManager.add_item("item_name")` when player picks up items
- Call `QuestManager.complete_quest("quest_name")` when turning in quests
- Auto-calculates when player has enough recommendations

### Quest Completion Flow
1. Player picks up quest item (e.g., bandit_token)
2. Player talks to merchant (you'll need to add turn-in logic to NPC script)
3. Quest marked complete in QuestManager
4. After 2/3 quests done, `has_recommendation` becomes true
5. Guards check `QuestManager.can_enter_khan()` before allowing passage

## Next Steps to Fully Implement

1. **Add autoload** (see Setup Instructions above)
2. **Update NPC script** to check quest states and allow turn-ins
3. **Update guard blocker** to remove collision when player has recommendation
4. **Add Khan NPC** who offers specialty choice
5. **Test the full quest chain**

## Future Expansion Ideas

- Add bandit camp scene with enemies
- Add merchant inventory/trading system
- Add consequences based on chosen specialty
- Add more quests in other locations
- Add quest log UI to track active quests
