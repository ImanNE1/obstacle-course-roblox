# 🏗️ Building Instructions for Roblox Studio

This guide will help you build the actual obstacle course in Roblox Studio using the provided scripts.

---

## 📐 General Building Guidelines

### Platform Dimensions
- **Regular Platform**: 10x1x10 studs
- **Small Platform**: 6x1x6 studs
- **Narrow Bridge**: 4x1x20 studs
- **Checkpoint**: 10x10x1 studs (vertical)

### Jump Distances
- **Easy**: 8-12 studs
- **Medium**: 12-16 studs
- **Hard**: 16-20 studs
- **Space (Low Gravity)**: 20-30 studs

### Height Differences
- **Small Step**: 3-5 studs
- **Medium Jump**: 5-8 studs
- **High Jump**: 8-12 studs

---

## 🎯 Stage 1: Classic Course

### Theme
Traditional obstacle course with standard mechanics.

### Starting Position
- **Start**: (0, 5, 0)
- **End**: (0, 5, 100)

### Recommended Obstacles (10-15 total)

#### 1. Starting Platform
```
Size: 15x1x15
Position: (0, 5, 0)
Material: Plastic
Color: Gray
```

#### 2. Simple Jumps (x3)
```
Size: 8x1x8
Spacing: 10 studs apart
Material: Plastic
```

#### 3. Narrow Bridge
```
Size: 4x1x20
Position: (0, 5, 40)
Material: Plastic
```

#### 4. Moving Platform
```
Size: 8x1x8
Position: (0, 5, 60)
Add TweenService to move side-to-side
```

#### 5. Spinning Obstacle
```
Size: 2x8x2 (vertical pole)
Position: (0, 9, 75)
Rotate continuously using TweenService
Name: "KillBrick" (instant death on touch)
```

#### 6. Final Jump Series (x3)
```
Size: 8x1x8
Spacing: 12 studs apart
Leading to checkpoint
```

#### 7. Checkpoint
```
Size: 10x10x1
Position: (0, 5, 100)
Name: "Checkpoint"
Orientation: Vertical wall
```

### Building Steps
1. Create Model named "Stage1" in Workspace/Stages
2. Add Stage1_Classic.lua script to the model
3. Build platforms using Parts
4. Add checkpoint at the end
5. Test the stage

---

## ❄️ Stage 2: Ice Valley

### Theme
Slippery ice surfaces with sliding platforms.

### Starting Position
- **Start**: (0, 5, 120)
- **End**: (0, 5, 220)

### Recommended Obstacles (10-15 total)

#### 1. Ice Platform Entry
```
Size: 12x1x12
Position: (0, 5, 120)
Will be made slippery by script
```

#### 2. Slippery Slope
```
Size: 10x1x30
Position: (0, 3, 140)
Rotation: 10 degrees downward
```

#### 3. Sliding Platform (x2)
```
Size: 8x1x8
Position: (0, 5, 160)
Name: "SlidingPlatform"
Script will make it slide side-to-side
```

#### 4. Ice Maze
```
Create narrow pathways (4x1x10)
Multiple paths with dead ends
Position: (0, 5, 180)
```

#### 5. Frozen Pillars (x4)
```
Size: 6x1x6
Spacing: 10 studs apart
Position: (0, 5, 200)
Jump between pillars
```

#### 6. Kill Bricks (Frozen Water)
```
Size: 20x1x20
Position: (0, 0, 190)
Name: "KillBrick"
Color: Cyan
Transparency: 0.3
```

#### 7. Checkpoint
```
Size: 10x10x1
Position: (0, 5, 220)
Name: "Checkpoint"
```

### Building Steps
1. Create Model named "Stage2" in Workspace/Stages
2. Add Stage2_Ice.lua script to the model
3. Build ice platforms (script will make them slippery)
4. Name moving platforms "SlidingPlatform"
5. Add frozen water kill bricks below
6. Add checkpoint at the end

### Tips
- Make platforms slightly wider due to slippery physics
- Add walls to prevent sliding off edges
- Use light blue/cyan colors

---

## 🔥 Stage 3: Lava Cavern

### Theme
Dangerous lava pools with rising platforms and fire obstacles.

### Starting Position
- **Start**: (0, 5, 240)
- **End**: (0, 5, 340)

### Recommended Obstacles (10-15 total)

#### 1. Stone Entry Platform
```
Size: 12x1x12
Position: (0, 5, 240)
Material: Slate
Color: Dark gray
```

#### 2. Lava Pool
```
Size: 30x1x30
Position: (0, 0, 260)
Name: "LavaPart"
Color: Bright orange
Material: Neon
CanCollide: false
```

#### 3. Safe Platforms Over Lava (x5)
```
Size: 8x1x8
Position: Above lava pool
Spacing: 12 studs apart
Material: Slate
```

#### 4. Rising Platform (x3)
```
Size: 8x1x8
Position: (0, 2, 280)
Name: "RisingPlatform"
Script will make it rise and fall
```

#### 5. Spinning Fire Obstacle (x2)
```
Size: 2x10x2 (vertical pole)
Position: (0, 10, 300)
Name: "SpinningObstacle"
Color: Orange/red
Material: Neon
```

#### 6. Narrow Stone Bridge
```
Size: 4x1x25
Position: (0, 5, 320)
Material: Slate
Lava on both sides
```

#### 7. Checkpoint
```
Size: 10x10x1
Position: (0, 5, 340)
Name: "Checkpoint"
```

### Building Steps
1. Create Model named "Stage3" in Workspace/Stages
2. Add Stage3_Lava.lua script to the model
3. Build stone platforms (gray/dark)
4. Add lava pools named "LavaPart"
5. Add rising platforms named "RisingPlatform"
6. Add spinning obstacles named "SpinningObstacle"
7. Add checkpoint at the end

### Tips
- Use dark gray/stone for safe platforms
- Use bright orange/red neon for lava
- Place lava at Y = 0 below platforms
- Add PointLights to lava for glow effect

---

## 🚀 Stage 4: Space Station

### Theme
Low gravity space environment with floating platforms.

### Starting Position
- **Start**: (0, 5, 360)
- **End**: (0, 5, 460)

### Recommended Obstacles (10-15 total)

#### 1. Space Station Entry
```
Size: 12x1x12
Position: (0, 5, 360)
Material: ForceField
Color: Dark blue
```

#### 2. Gravity Zone (Optional)
```
Size: 100x50x100
Position: (0, 25, 410)
Name: "GravityZone"
Transparency: 1
CanCollide: false
Script will apply low gravity
```

#### 3. Floating Platforms (x6)
```
Size: 8x1x8
Position: Various heights
Name: "FloatingPlatform"
Script will make them float gently
Material: ForceField
```

#### 4. Long Jump Gaps
```
Spacing: 25 studs apart
Easier with low gravity
Position: (0, 5, 390)
```

#### 5. Orbiting Obstacle (x2)
```
Size: 4x4x4 (sphere or cube)
Position: (0, 10, 420)
Name: "OrbitingObstacle"
Color: White
Material: Neon
Script will make it orbit
```

#### 6. Void Kill Bricks
```
Size: 50x1x50
Position: (0, -10, 410)
Name: "KillBrick"
Color: Black
Material: Neon
Transparency: 0.5
```

#### 7. Floating Platform Path (x5)
```
Size: 6x1x6
Position: Various heights (5-15 studs)
Name: "FloatingPlatform"
```

#### 8. Final Checkpoint
```
Size: 10x10x1
Position: (0, 5, 460)
Name: "Checkpoint"
This is the FINISH LINE!
```

### Building Steps
1. Create Model named "Stage4" in Workspace/Stages
2. Add Stage4_Space.lua script to the model
3. Build dark blue/purple platforms
4. Name floating platforms "FloatingPlatform"
5. Name orbiting obstacles "OrbitingObstacle"
6. Add void kill bricks below
7. Add final checkpoint (finish line!)

### Tips
- Low gravity makes jumps easier but harder to control
- Use ForceField or Neon materials for sci-fi look
- Add white/cyan neon accents
- Make platforms smaller (players can jump farther)
- Add stars/space skybox for atmosphere

---

## 🎨 Visual Enhancements

### Lighting
```lua
-- Add to Lighting service
game.Lighting.Ambient = Color3.fromRGB(70, 70, 70)
game.Lighting.Brightness = 2
game.Lighting.OutdoorAmbient = Color3.fromRGB(70, 70, 70)
```

### Skybox
- Classic: Default sky
- Ice: Winter/snow skybox
- Lava: Red/orange dramatic sky
- Space: Space/stars skybox

### Particle Effects
Add to lava pools:
```lua
local fire = Instance.new("Fire")
fire.Parent = lavaPart
```

Add to space platforms:
```lua
local sparkles = Instance.new("Sparkles")
sparkles.Parent = spacePlatform
```

---

## 🔧 Part Properties Reference

### Safe Platform
```
Anchored: true
CanCollide: true
Material: Varies by theme
Transparency: 0
```

### Checkpoint
```
Anchored: true
CanCollide: false
Size: 10x10x1
Transparency: 0.5
Name: "Checkpoint"
```

### Kill Brick
```
Anchored: true
CanCollide: false
Transparency: 0-0.5
Name: "KillBrick"
```

### Moving Platform
```
Anchored: true
CanCollide: true
Name: "SlidingPlatform" / "RisingPlatform" / "FloatingPlatform"
```

---

## 📏 Layout Diagram

```
Spawn (0, 5, 0)
    ↓
Stage 1: Classic (0-100)
    ↓
Checkpoint 1 (0, 5, 100)
    ↓
Stage 2: Ice (120-220)
    ↓
Checkpoint 2 (0, 5, 220)
    ↓
Stage 3: Lava (240-340)
    ↓
Checkpoint 3 (0, 5, 340)
    ↓
Stage 4: Space (360-460)
    ↓
Checkpoint 4 / FINISH (0, 5, 460)
```

---

## ✅ Testing Checklist

### For Each Stage:
- [ ] Checkpoint is named correctly
- [ ] Checkpoint is at the end of the stage
- [ ] All platforms are anchored
- [ ] Kill bricks are named correctly
- [ ] Moving platforms are named correctly
- [ ] Stage script is added to the model
- [ ] Stage is playable from start to checkpoint
- [ ] No gaps that are impossible to cross
- [ ] Death respawns at correct checkpoint

### Overall:
- [ ] All 4 stages are connected
- [ ] Spawn location is at the start
- [ ] Timer starts on spawn
- [ ] Leaderboard displays correctly
- [ ] Completion screen shows on finish
- [ ] No errors in Output window

---

## 🎯 Difficulty Balancing

### Easy Obstacles (Stage 1)
- Wide platforms (10x10)
- Short jumps (8-10 studs)
- Slow moving obstacles
- Clear paths

### Medium Obstacles (Stage 2-3)
- Medium platforms (8x8)
- Medium jumps (12-15 studs)
- Faster moving obstacles
- Some precision required

### Hard Obstacles (Stage 4)
- Small platforms (6x6)
- Long jumps (20-25 studs with low gravity)
- Fast moving obstacles
- Precise timing required

---

## 💡 Pro Tips

1. **Test Frequently**: Play through each stage as you build
2. **Use Grid**: Enable grid snapping for aligned platforms
3. **Copy & Paste**: Duplicate similar obstacles
4. **Group Objects**: Use Models to organize obstacles
5. **Color Code**: Use different colors for different obstacle types
6. **Add Variety**: Mix different obstacle types in each stage
7. **Visual Feedback**: Use bright colors for dangerous areas
8. **Spacing**: Leave enough space between obstacles
9. **Checkpoints**: Make them easy to reach
10. **Polish**: Add lighting, effects, and details

---

## 🚀 Quick Build Mode

If you want to test the scripts quickly without building elaborate obstacles:

### Minimal Stage Setup
1. Create 3-4 simple platforms per stage
2. Add one checkpoint at the end
3. Add one kill brick below platforms
4. Test the game systems

### Then Expand
Once systems are working, add more obstacles:
- More platforms
- Moving obstacles
- Themed decorations
- Visual effects

---

**Happy Building! 🎮**

Remember: Start simple, test often, and add complexity gradually!
