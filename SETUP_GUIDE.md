# Roblox Obstacle Course - Setup Guide

## 🎮 Overview
This is a complete Roblox obstacle course (obby) game with:
- ⏱️ **Timer System** - Tracks player completion time
- 🏁 **Checkpoint System** - Save progress at each stage
- 🏆 **Leaderboard** - Display top player times
- 🎨 **4 Themed Maps** - Classic, Ice, Lava, and Space
- 📊 **Multiple Levels** - Progressive difficulty across 4 stages

---

## 📁 Project Structure

```
src/
├── ServerScriptService/          # Server-side game logic
│   ├── GameManager.lua           # Main game controller (START HERE)
│   ├── CheckpointManager.lua     # Checkpoint & respawn system
│   ├── TimerManager.lua          # Timer tracking system
│   └── LeaderboardManager.lua    # Leaderboard & scoring
│
├── ReplicatedStorage/            # Shared modules & events
│   ├── Modules/
│   │   ├── Constants.lua         # Game configuration
│   │   └── PlayerData.lua        # Player data management
│   └── RemoteEvents.lua          # Client-server communication
│
├── StarterPlayer/
│   └── StarterPlayerScripts/     # Client-side scripts
│       ├── ClientUI.lua          # UI management
│       └── ClientController.lua  # Client controller
│
└── Workspace/
    ├── Stages/                   # Stage scripts
    │   ├── Stage1_Classic.lua    # Classic theme
    │   ├── Stage2_Ice.lua        # Ice theme (slippery)
    │   ├── Stage3_Lava.lua       # Lava theme (damage)
    │   └── Stage4_Space.lua      # Space theme (low gravity)
    └── SpawnLocation.lua         # Player spawn point
```

---

## 🚀 Installation Instructions

### Step 1: Open Roblox Studio
1. Open **Roblox Studio**
2. Create a new **Baseplate** or **Empty** place
3. Save your place with a name (e.g., "Obstacle Course Game")

### Step 2: Setup Folder Structure
Create the following folder structure in Roblox Studio:

1. **ServerScriptService** (already exists)
2. **ReplicatedStorage** (already exists)
   - Create a Folder named "Modules" inside ReplicatedStorage
3. **StarterPlayer** (already exists)
   - Inside StarterPlayer, find "StarterPlayerScripts"
4. **Workspace** (already exists)
   - Create a Folder named "Stages" inside Workspace

### Step 3: Import Scripts

#### A. ServerScriptService Scripts
1. In **ServerScriptService**, create a **Script** named "GameManager"
   - Copy contents from `src/ServerScriptService/GameManager.lua`
2. Create a **ModuleScript** named "CheckpointManager"
   - Copy contents from `src/ServerScriptService/CheckpointManager.lua`
3. Create a **ModuleScript** named "TimerManager"
   - Copy contents from `src/ServerScriptService/TimerManager.lua`
4. Create a **ModuleScript** named "LeaderboardManager"
   - Copy contents from `src/ServerScriptService/LeaderboardManager.lua`

#### B. ReplicatedStorage Scripts
1. In **ReplicatedStorage**, create a **ModuleScript** named "RemoteEvents"
   - Copy contents from `src/ReplicatedStorage/RemoteEvents.lua`
2. In **ReplicatedStorage/Modules**, create a **ModuleScript** named "Constants"
   - Copy contents from `src/ReplicatedStorage/Modules/Constants.lua`
3. In **ReplicatedStorage/Modules**, create a **ModuleScript** named "PlayerData"
   - Copy contents from `src/ReplicatedStorage/Modules/PlayerData.lua`

#### C. StarterPlayer Scripts
1. In **StarterPlayer/StarterPlayerScripts**, create a **LocalScript** named "ClientUI"
   - Copy contents from `src/StarterPlayer/StarterPlayerScripts/ClientUI.lua`
2. Create a **LocalScript** named "ClientController"
   - Copy contents from `src/StarterPlayer/StarterPlayerScripts/ClientController.lua`

#### D. Workspace Scripts
1. In **Workspace**, create a **Script** named "SpawnLocation"
   - Copy contents from `src/Workspace/SpawnLocation.lua`
   - Run this script once to create the spawn location, then delete the script

### Step 4: Build the Obstacle Course

#### Stage 1: Classic Course
1. In **Workspace/Stages**, create a **Model** named "Stage1"
2. Add a **Script** to Stage1 model
   - Copy contents from `src/Workspace/Stages/Stage1_Classic.lua`
3. Build obstacles inside Stage1 model:
   - Create **Parts** for platforms (any name)
   - Create a **Part** named "Checkpoint" at the end
   - Create **Parts** named "KillBrick" for death zones
   - Position starting platform near spawn (0, 5, 0)
   - Position checkpoint around (0, 5, 100)

**Example Obstacles:**
- Jumping platforms with gaps
- Moving platforms (use TweenService)
- Narrow pathways
- Spinning obstacles

#### Stage 2: Ice Valley
1. In **Workspace/Stages**, create a **Model** named "Stage2"
2. Add a **Script** to Stage2 model
   - Copy contents from `src/Workspace/Stages/Stage2_Ice.lua`
3. Build obstacles:
   - Regular platforms (will be made slippery automatically)
   - Parts named "SlidingPlatform" for moving ice platforms
   - Parts named "KillBrick" for frozen water
   - Part named "Checkpoint" at the end
   - Start around (0, 5, 120), end around (0, 5, 220)

**Ice Theme Features:**
- Slippery surfaces (low friction)
- Sliding platforms
- Ice color and material applied automatically

#### Stage 3: Lava Cavern
1. In **Workspace/Stages**, create a **Model** named "Stage3"
2. Add a **Script** to Stage3 model
   - Copy contents from `src/Workspace/Stages/Stage3_Lava.lua`
3. Build obstacles:
   - Gray/stone platforms (safe)
   - Parts named "LavaPart" for lava pools (instant death)
   - Parts named "RisingPlatform" for platforms that rise from lava
   - Parts named "SpinningObstacle" for spinning fire hazards
   - Part named "Checkpoint" at the end
   - Start around (0, 5, 240), end around (0, 5, 340)

**Lava Theme Features:**
- Lava pools with glow effects
- Rising/falling platforms
- Spinning fire obstacles
- Instant death on lava touch

#### Stage 4: Space Station
1. In **Workspace/Stages**, create a **Model** named "Stage4"
2. Add a **Script** to Stage4 model
   - Copy contents from `src/Workspace/Stages/Stage4_Space.lua`
3. Build obstacles:
   - Dark blue/purple platforms
   - Parts named "FloatingPlatform" for gently floating platforms
   - Parts named "OrbitingObstacle" for spinning hazards
   - Parts named "KillBrick" for void/space hazards
   - Part named "Checkpoint" at the end (this is the finish line!)
   - Start around (0, 5, 360), end around (0, 5, 460)

**Space Theme Features:**
- Low gravity (75% reduced)
- Floating platforms
- Orbiting obstacles
- Space-themed colors and materials

### Step 5: Configure Game Settings

#### Enable API Services (for Leaderboard DataStore)
1. Go to **Home** → **Game Settings**
2. Click **Security**
3. Enable **Enable Studio Access to API Services**
4. Click **Save**

*Note: DataStore will only work in published games. In Studio, an in-memory leaderboard is used.*

#### Publish Your Game
1. Go to **File** → **Publish to Roblox**
2. Give your game a name and description
3. Click **Publish**

---

## 🎮 How to Play

1. **Start**: Players spawn at the spawn location
2. **Timer**: Timer starts automatically when you spawn
3. **Checkpoints**: Touch the glowing checkpoint at the end of each stage
4. **Death**: If you die, you respawn at your last checkpoint
5. **Complete**: Reach the final checkpoint (Stage 4) to complete the course
6. **Leaderboard**: Your time is recorded and displayed on the leaderboard

---

## 🎨 Customization

### Modify Stage Count
Edit `src/ReplicatedStorage/Modules/Constants.lua`:
```lua
Constants.TOTAL_STAGES = 4  -- Change this number
```

### Change Theme Colors
Edit the THEMES table in `Constants.lua`:
```lua
Constants.THEMES = {
    ICE = {
        Friction = 0.1,
        Color = Color3.fromRGB(173, 216, 230),
        Material = Enum.Material.Ice
    },
    -- Modify colors and properties here
}
```

### Adjust Timer Update Rate
```lua
Constants.TIMER_UPDATE_INTERVAL = 0.1  -- Update every 0.1 seconds
```

### Change Respawn Delay
```lua
Constants.RESPAWN_DELAY = 2  -- Seconds before respawn
```

---

## 🐛 Troubleshooting

### Timer Not Starting
- Make sure GameManager script is in ServerScriptService
- Check Output window for errors
- Ensure RemoteEvents.lua is in ReplicatedStorage

### Checkpoints Not Working
- Verify checkpoint parts are named exactly "Checkpoint"
- Make sure CheckpointManager is initialized
- Check that Stages folder exists in Workspace

### Leaderboard Not Updating
- Enable API Services in Game Settings
- Publish your game (DataStore doesn't work in Studio testing)
- Check Output for DataStore errors

### Player Falls Through Floor
- Make sure all platform parts have CanCollide = true
- Set Anchored = true on all platforms
- Check that parts are not in a collision group that ignores players

### Scripts Not Running
- Verify scripts are in the correct locations
- Check that ModuleScripts are named correctly
- Look for errors in Output window (View → Output)

---

## 📊 Features Breakdown

### ✅ Timer System
- Starts automatically on spawn
- Updates in real-time
- Stops when course is completed
- Displays on screen

### ✅ Checkpoint System
- 4 checkpoints (one per stage)
- Visual feedback (red → green)
- Saves player progress
- Respawns at last checkpoint on death

### ✅ Leaderboard
- Top 10 player times
- Persistent storage (DataStore)
- Real-time updates
- Displays player names and times

### ✅ Multiple Levels
- 4 progressive stages
- Increasing difficulty
- Stage counter display
- Themed obstacles per stage

### ✅ Themed Maps
1. **Classic** - Standard obstacle course
2. **Ice** - Slippery surfaces, sliding platforms
3. **Lava** - Damage zones, rising platforms
4. **Space** - Low gravity, floating platforms

---

## 🎯 Building Tips

### General Tips
- Test each stage individually before connecting them
- Use different colors for different obstacle types
- Add lighting effects for atmosphere
- Use sound effects for feedback (optional)

### Platform Sizes
- Regular platforms: 10x1x10 studs
- Jumping platforms: 8x1x8 studs
- Narrow pathways: 4x1x20 studs

### Spacing
- Easy jumps: 8-12 studs apart
- Medium jumps: 12-16 studs apart
- Hard jumps: 16-20 studs apart
- Space stage: 20-30 studs (low gravity)

### Checkpoint Placement
- Place checkpoints at the end of each stage
- Make them visible and easy to reach
- Size: 10x10x1 studs (vertical wall works best)

---

## 📝 Script Execution Order

1. **GameManager.lua** - Initializes all systems
2. **RemoteEvents.lua** - Creates communication channels
3. **TimerManager.lua** - Starts tracking time
4. **LeaderboardManager.lua** - Loads leaderboard data
5. **CheckpointManager.lua** - Sets up checkpoints
6. **Stage Scripts** - Apply themes and setup obstacles
7. **ClientUI.lua** - Creates player interface
8. **ClientController.lua** - Handles client-side logic

---

## 🚀 Next Steps

### Enhancements You Can Add
- [ ] Power-ups (speed boost, double jump)
- [ ] Collectible coins or stars
- [ ] More themed stages (underwater, desert, jungle)
- [ ] Difficulty modes (easy, normal, hard)
- [ ] Multiplayer racing mode
- [ ] Custom character trails
- [ ] Sound effects and music
- [ ] Particle effects
- [ ] Mobile controls optimization
- [ ] VIP benefits

### Advanced Features
- [ ] Daily challenges
- [ ] Achievement system
- [ ] Player statistics
- [ ] Replay system
- [ ] Ghost racing (race against your best time)
- [ ] Level editor
- [ ] Custom skins/trails shop

---

## 📞 Support

If you encounter issues:
1. Check the Output window for errors
2. Verify all scripts are in correct locations
3. Ensure folder structure matches the guide
4. Test in both Studio and published game
5. Check that API Services are enabled

---

## 📄 License

This project is free to use and modify for your Roblox games.
Feel free to customize and expand upon it!

---

**Happy Building! 🎮🏆**
