# Testing Guide - Mongolian Steppe

## Quick Start

1. Open project in Godot 4.3
2. Press F5 to run
3. Should start in Entry Area scene

## Scene Transition Testing

### Entry → Plaza (North)
1. Move player north using WASD
2. Walk into blue transition zone at top of entry scene
3. Should load plaza scene
4. Player should appear at bottom (south) of plaza scene

### Plaza → Entry (South)
1. In plaza scene, move south
2. Walk into blue transition zone at bottom
3. Should load entry scene
4. Player should appear near top (north) of entry scene

### Plaza → Khan (North)
1. In plaza scene, move north
2. Walk into blue transition zone at top
3. Should load Khan's compound scene
4. Player should appear at bottom (south) of Khan scene

### Khan → Plaza (South)
1. In Khan scene, move south
2. Walk into blue transition zone at bottom
3. Should load plaza scene
4. Player should appear near top (north) of plaza scene

## NPC Testing

### Entry Area NPCs
- **Food Vendor Narangerel** (left stall)
  - Walk near NPC
  - Press E or Space
  - Should see dialogue box with name and first line
  - Press E/Space again to cycle through 4 dialogue lines

- **Supplies Trader Bataar** (right stall)
  - Same interaction pattern
  - 4 dialogue lines about supplies

### Plaza NPCs
- **Merchant Khenbish** (left merchant, near silk)
  - 4 dialogue lines
  - Mentions Khan and silk gift

- **Merchant Tuya** (center merchant, spices)
  - 4 dialogue lines
  - Market atmosphere

- **Merchant Erdene** (right merchant, livestock)
  - 4 dialogue lines
  - Horses and Mongolian culture

- **Toll Keeper Batu** (west gate)
  - 4 dialogue lines
  - Explains toll road concept

- **Toll Keeper Gerel** (east gate)
  - 4 dialogue lines
  - Eastern toll road info

### Khan Scene NPCs
- **Guard Captain Temujin** (left guard)
  - 4 dialogue lines
  - Blocks entry, hints at needing credentials

- **Guard Khulan** (right guard)
  - 4 dialogue lines
  - Mentions merchants might help

## Collision Testing

### Entry Scene
- Walk into yurts - should collide
- Walk into market stalls - should collide
- Walk into rocks - should collide
- Walk to scene edges - borders should prevent escape
- Walk through grass tufts - should pass through (decorative)

### Plaza Scene
- Walk into yurts - should collide
- Walk into market stalls - should collide
- Walk into toll gates - should collide (decorative only)
- Walk into rocks - should collide
- Walk to scene edges - borders should prevent escape

### Khan Scene
- Walk into Khan's large yurt - should collide
- Walk into smaller yurts - should collide
- Walk toward compound entrance - guard blocker should prevent access
- Walk into horses - should collide
- Walk into rocks - should collide
- Banners - should pass through (decorative)

## Camera Testing

### Entry Scene
- Move to all corners
- Camera should stop at edges (1600x1200 limits)
- Player should remain visible when near edges

### Plaza Scene
- Move to all corners
- Camera should stop at edges (2000x1400 limits)
- Player should remain visible when near edges

### Khan Scene
- Move to all corners
- Camera should stop at edges (1600x1200 limits)
- Player should remain visible when near edges

## Minimap Testing

### Entry Scene
- Check minimap (top right corner)
- Should show:
  - Green grassland base
  - Brown vertical road
  - Small market circle (center-bottom)
  - Orange dots (NPCs)
  - Green dot (player)
- Player dot should move in real-time

### Plaza Scene
- Minimap should show:
  - Green grassland base
  - Brown vertical road (center)
  - Brown horizontal roads (to toll gates)
  - Central plaza circle
  - Gray rectangles (toll gates at edges)
  - Orange dots (5 NPCs)
  - Green dot (player)

### Khan Scene
- Minimap should show:
  - Green grassland base
  - Brown road from bottom
  - Large circle (Khan's compound, center-top)
  - Red rectangle (banner)
  - Blue dots (guards)
  - Green dot (player)

## Visual Testing

### Grassland Theme
- All scenes should have green/tan grassland (not desert sand)
- Darker green patches scattered around
- Brown dirt roads should be visible

### Yurts
- Circular felt structures (octagonal polygon)
- Off-white/cream color
- Brown doors
- Distinct from rectangular buildings

### Market Stalls
- Rectangular brown structures
- Different shades for variety
- Plaza has 3 distinct colors

### Khan's Compound
- Large yurt (2x normal size)
- 2 smaller flanking yurts
- Red banners visible
- Horses near compound

### NPCs
- Guards: Blue color
- Merchants: Orange/gold color
- Toll keepers: Gray-tan color
- All should have circular shape

## Performance Testing

1. **FPS Check**: Should maintain 60 FPS on modern hardware
2. **Scene Load Time**: Transitions should be nearly instant
3. **Memory Usage**: Check Godot profiler, should be low
4. **No Errors**: Check Godot output console, should be clean

## Integration Testing

### Multiple Scene Transitions
1. Start in Entry
2. Go to Plaza (north)
3. Go to Khan (north)
4. Return to Plaza (south)
5. Return to Entry (south)
6. Go to Plaza again (north)
7. Verify player always spawns correctly
8. Verify no position drift or errors

### Dialogue Across Scenes
1. Talk to NPC in Entry
2. Transition to Plaza
3. Talk to NPC in Plaza
4. Verify dialogue box works correctly in both scenes

### Minimap Across Scenes
1. Check minimap in Entry
2. Transition to Plaza
3. Minimap should update to show Plaza layout
4. Transition to Khan
5. Minimap should update to show Khan layout

## Known Limitations (Working as Intended)

- **Toll Gates**: Don't actually block passage yet (future feature)
- **Khan's Compound**: Guard blocker prevents entry (future quest content)
- **West/East Gates**: No scenes connected yet (future expansion)
- **Transitions**: Instant, no fade effect yet (future improvement)

## Expected Console Output

Should see NO errors or warnings. If you see:
- "Scene not found" - check file paths in scene_transition instances
- "Group not found" - check player has "player" group, NPCs have "npcs" group
- "Invalid call" - check GlobalState is autoloaded

## Success Criteria

✅ All scene transitions work bidirectionally
✅ Player spawns at correct positions after transitions
✅ All 9 NPCs have working dialogue
✅ All collisions work correctly
✅ Minimaps show correct layout per scene
✅ Camera limits prevent seeing outside world
✅ No console errors or warnings
✅ Maintains 60 FPS throughout

## Bug Reporting

If you find issues:
1. Note the scene where it occurred
2. Note the exact steps to reproduce
3. Check Godot console for error messages
4. Check player position (visible in remote scene tree)
5. Check GlobalState values (use debugger)

## Future Testing (when features added)

- [ ] Toll payment deducts gold correctly
- [ ] Inventory adds/removes items
- [ ] Quest stages progress as expected
- [ ] West toll road scene connects
- [ ] East toll road scene connects
- [ ] Khan interior scene works
- [ ] Return positioning from interiors
