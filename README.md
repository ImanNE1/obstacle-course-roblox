# 🎮 Roblox Obstacle Course Game

A complete, feature-rich obstacle course (obby) game for Roblox with timers, checkpoints, leaderboards, and multiple themed stages!

## ✨ Features

### 🎯 Core Systems
- ⏱️ **Real-time Timer** - Tracks player completion time with millisecond precision
- 🏁 **Checkpoint System** - Save progress at each stage, respawn at last checkpoint
- 🏆 **Leaderboard** - Persistent top 10 player rankings with DataStore integration
- 📊 **Stage Progression** - 4 progressive stages with increasing difficulty
- 💀 **Death/Respawn** - Smooth respawn mechanics with configurable delay

### 🎨 Themed Stages

#### 1. Classic Course 🏃
- Traditional obstacle course design
- Jumping platforms and gaps
- Moving obstacles
- Perfect for beginners

#### 2. Ice Valley ❄️
- **Slippery surfaces** with reduced friction
- Sliding platforms that move side-to-side
- Challenging ice physics
- Blue/cyan aesthetic

#### 3. Lava Cavern 🔥
- **Instant death lava pools** with glow effects
- Rising and falling platforms
- Spinning fire obstacles
- Orange/red neon theme

#### 4. Space Station 🚀
- **Low gravity** (75% reduced)
- Floating platforms
- Orbiting obstacles
- Dark blue/purple sci-fi theme

### 🎮 Player Experience
- Clean, modern UI with timer and stage display
- Real-time leaderboard updates
- Checkpoint notifications
- Completion celebration screen
- Character trail effects
- Smooth respawn system

---

## 📁 Project Structure

```
src/
├── ServerScriptService/          # Server-side game logic
│   ├── GameManager.lua           # Main game controller
│   ├── CheckpointManager.lua     # Checkpoint & respawn system
│   ├── TimerManager.lua          # Timer tracking
│   └── LeaderboardManager.lua    # Leaderboard & scoring
│
├── ReplicatedStorage/            # Shared modules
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
    │   ├── Stage2_Ice.lua        # Ice theme
    │   ├── Stage3_Lava.lua       # Lava theme
    │   └── Stage4_Space.lua      # Space theme
    └── SpawnLocation.lua         # Player spawn
```

---

## 🚀 Quick Start

### Prerequisites
- Roblox Studio installed
- Basic knowledge of Roblox Studio interface

### Installation

1. **Open Roblox Studio** and create a new Baseplate

2. **Setup Folder Structure**:
   - Create "Stages" folder in Workspace
   - Create "Modules" folder in ReplicatedStorage

3. **Import Scripts**:
   - Copy all scripts from `src/` to their respective locations in Roblox Studio
   - See [SETUP_GUIDE.md](SETUP_GUIDE.md) for detailed instructions

4. **Build Obstacles**:
   - Create Stage1, Stage2, Stage3, Stage4 models in Workspace/Stages
   - Add obstacles and checkpoints to each stage
   - Follow building instructions in each stage script

5. **Enable API Services**:
   - Go to Game Settings → Security
   - Enable "Studio Access to API Services"

6. **Test Your Game**:
   - Click Play to test in Studio
   - Publish to Roblox for full DataStore functionality

📖 **For detailed setup instructions, see [SETUP_GUIDE.md](SETUP_GUIDE.md)**

---

## 🎮 How to Play

1. **Spawn** - Start at the spawn location
2. **Run** - Navigate through obstacles to reach checkpoints
3. **Checkpoint** - Touch glowing checkpoints to save progress
4. **Complete** - Reach the final checkpoint to finish
5. **Compete** - Beat your time and climb the leaderboard!

---

## ⚙️ Configuration

Edit `src/ReplicatedStorage/Modules/Constants.lua` to customize:

```lua
-- Number of stages
Constants.TOTAL_STAGES = 4

-- Stage names
Constants.STAGE_NAMES = {
    [1] = "Classic Course",
    [2] = "Ice Valley",
    [3] = "Lava Cavern",
    [4] = "Space Station"
}

-- Theme properties
Constants.THEMES = {
    ICE = { Friction = 0.1, Color = Color3.fromRGB(173, 216, 230) },
    LAVA = { Damage = 100, Color = Color3.fromRGB(255, 69, 0) },
    SPACE = { Gravity = 50, Color = Color3.fromRGB(25, 25, 112) },
    -- Customize colors and properties
}

-- Leaderboard settings
Constants.LEADERBOARD_MAX_ENTRIES = 10

-- Respawn delay
Constants.RESPAWN_DELAY = 2
```

---

## 🏗️ Building Guide

### Checkpoint Setup
1. Create a Part named "Checkpoint" at the end of each stage
2. Size: 10x10x1 studs (vertical wall)
3. Position: End of stage path
4. The script will automatically configure it

### Kill Bricks
1. Create Parts named "KillBrick" for instant death zones
2. Place under platforms or as obstacles
3. Automatically configured by stage scripts

### Moving Platforms
- **Ice Stage**: Name parts "SlidingPlatform"
- **Lava Stage**: Name parts "RisingPlatform"
- **Space Stage**: Name parts "FloatingPlatform"

### Themed Obstacles
- **Lava**: Name parts "SpinningObstacle" for fire hazards
- **Space**: Name parts "OrbitingObstacle" for spinning hazards

---

## 🎨 Customization Ideas

### Easy Modifications
- Change stage colors in Constants.lua
- Adjust friction values for ice
- Modify gravity strength for space
- Change leaderboard size
- Adjust respawn delay

### Advanced Features to Add
- Power-ups (speed boost, double jump)
- Collectible coins or stars
- More themed stages (underwater, desert, jungle)
- Difficulty modes
- Multiplayer racing
- Achievement system
- Custom character skins
- Sound effects and music
- Particle effects

---

## 🐛 Troubleshooting

### Common Issues

**Timer not starting?**
- Check GameManager is in ServerScriptService
- Verify RemoteEvents.lua is in ReplicatedStorage

**Checkpoints not working?**
- Ensure parts are named exactly "Checkpoint"
- Verify Stages folder exists in Workspace

**Leaderboard not saving?**
- Enable API Services in Game Settings
- Publish your game (DataStore requires published game)

**Player falls through floor?**
- Set CanCollide = true on all platforms
- Set Anchored = true on all platforms

📖 **For more troubleshooting, see [SETUP_GUIDE.md](SETUP_GUIDE.md)**

---

## 📊 Technical Details

### Architecture
- **Server-side**: Game logic, checkpoints, timers, leaderboard
- **Client-side**: UI rendering, visual effects
- **Shared**: Constants, player data, remote events

### Communication
- RemoteEvents for client-server communication
- ModuleScripts for shared code
- DataStore for persistent leaderboard

### Performance
- Efficient timer updates (10 FPS)
- Optimized checkpoint detection
- Minimal network traffic
- Scalable architecture

---

## 📝 Script Overview

| Script | Location | Purpose |
|--------|----------|---------|
| GameManager.lua | ServerScriptService | Initializes all game systems |
| CheckpointManager.lua | ServerScriptService | Handles checkpoints and respawning |
| TimerManager.lua | ServerScriptService | Tracks player times |
| LeaderboardManager.lua | ServerScriptService | Manages leaderboard data |
| Constants.lua | ReplicatedStorage/Modules | Game configuration |
| PlayerData.lua | ReplicatedStorage/Modules | Player data management |
| RemoteEvents.lua | ReplicatedStorage | Client-server communication |
| ClientUI.lua | StarterPlayerScripts | UI rendering and updates |
| ClientController.lua | StarterPlayerScripts | Client-side logic |
| Stage1-4.lua | Workspace/Stages | Stage-specific logic |

---

## 🎯 Game Flow

1. **Player Joins** → Spawn at start location
2. **Timer Starts** → Automatic on spawn
3. **Navigate Obstacles** → Jump, run, avoid hazards
4. **Reach Checkpoint** → Progress saved
5. **Die** → Respawn at last checkpoint
6. **Complete Course** → Timer stops, leaderboard updates
7. **Play Again** → Reset and try for better time

---

## 🏆 Leaderboard System

- **Top 10 Players** displayed
- **Persistent Storage** using DataStore
- **Real-time Updates** when players complete
- **Best Time Tracking** per player
- **Automatic Sorting** by completion time

---

## 🎨 Theme Details

### Classic Course
- **Material**: Plastic
- **Color**: Gray
- **Features**: Standard obstacles, no special mechanics

### Ice Valley
- **Material**: Ice
- **Color**: Light blue/cyan
- **Features**: Low friction (0.1), sliding platforms

### Lava Cavern
- **Material**: Neon
- **Color**: Orange/red
- **Features**: Instant death, glowing effects, rising platforms

### Space Station
- **Material**: ForceField
- **Color**: Dark blue/purple
- **Features**: 75% reduced gravity, floating platforms, orbiting obstacles

---

## 📦 Dependencies

- **Roblox Studio** (latest version)
- **Lua** (built into Roblox)
- No external libraries required!

---

## 🤝 Contributing

Feel free to:
- Add new themed stages
- Improve existing mechanics
- Create new obstacle types
- Enhance UI/UX
- Optimize performance

---

## 📄 License

This project is free to use and modify for your Roblox games.

---

## 🎓 Learning Resources

- [Roblox Developer Hub](https://create.roblox.com/docs)
- [Lua Programming Guide](https://www.lua.org/manual/5.1/)
- [Roblox Scripting Tutorials](https://create.roblox.com/docs/tutorials)

---

## 🌟 Credits

Created as a complete obstacle course game template for Roblox developers.

---

## 📞 Support

For issues or questions:
1. Check [SETUP_GUIDE.md](SETUP_GUIDE.md)
2. Review troubleshooting section
3. Check Roblox Output window for errors
4. Verify all scripts are in correct locations

---

**Ready to build your obstacle course? Let's go! 🚀**

### Quick Links
- 📖 [Detailed Setup Guide](SETUP_GUIDE.md)
- 🎮 [How to Play](#-how-to-play)
- ⚙️ [Configuration](#️-configuration)
- 🏗️ [Building Guide](#️-building-guide)
- 🐛 [Troubleshooting](#-troubleshooting)

---

**Made with ❤️ for the Roblox community**
