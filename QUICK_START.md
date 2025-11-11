# ⚡ Quick Start Guide

Get your Roblox obstacle course running in 10 minutes!

---

## 🎯 What You're Building

A complete obstacle course game with:
- ⏱️ Timer system
- 🏁 4 checkpoints
- 🏆 Leaderboard
- 🎨 4 themed stages (Classic, Ice, Lava, Space)

---

## 📋 5-Step Setup

### Step 1: Create Place (1 min)
1. Open **Roblox Studio**
2. Create new **Baseplate**
3. Save as "Obstacle Course Game"

### Step 2: Setup Folders (1 min)
In **Workspace**:
- Create Folder named "Stages"

In **ReplicatedStorage**:
- Create Folder named "Modules"

### Step 3: Import Scripts (5 min)

Copy these scripts to Roblox Studio:

#### ServerScriptService
- ✅ **Script**: GameManager.lua
- ✅ **ModuleScript**: CheckpointManager.lua
- ✅ **ModuleScript**: TimerManager.lua
- ✅ **ModuleScript**: LeaderboardManager.lua

#### ReplicatedStorage
- ✅ **ModuleScript**: RemoteEvents.lua
- ✅ **ModuleScript** (in Modules): Constants.lua
- ✅ **ModuleScript** (in Modules): PlayerData.lua

#### StarterPlayer/StarterPlayerScripts
- ✅ **LocalScript**: ClientUI.lua
- ✅ **LocalScript**: ClientController.lua

#### Workspace
- ✅ **Script**: SpawnLocation.lua (run once, then delete)

### Step 4: Build Stages (2 min for testing)

For each stage (Stage1, Stage2, Stage3, Stage4):

1. Create **Model** in Workspace/Stages named "Stage1" (or 2, 3, 4)
2. Add **Script** to the model (copy from src/Workspace/Stages/)
3. Build inside the model:
   - Add 3-4 **Parts** for platforms
   - Add 1 **Part** named "Checkpoint" at the end
   - Add 1 **Part** named "KillBrick" below (optional)

**Quick Test Layout:**
```
Stage1: Platforms at Z = 0 to 100
Stage2: Platforms at Z = 120 to 220
Stage3: Platforms at Z = 240 to 340
Stage4: Platforms at Z = 360 to 460
```

### Step 5: Test! (1 min)
1. Click **Play** in Studio
2. You should spawn at (0, 5, 0)
3. Timer starts automatically
4. Jump to checkpoints
5. Complete all 4 stages!

---

## 🎮 Controls

- **WASD** - Move
- **Space** - Jump
- **Camera** - Mouse

---

## ✅ Verification Checklist

After setup, verify:
- [ ] Timer displays at top of screen
- [ ] Stage counter shows "Stage: 1/4"
- [ ] Leaderboard appears on right side
- [ ] Touching checkpoint turns it green
- [ ] Dying respawns at last checkpoint
- [ ] Completing stage 4 shows completion screen
- [ ] No errors in Output window

---

## 🐛 Quick Fixes

### Timer not showing?
- Check ClientUI.lua is in StarterPlayerScripts
- Check RemoteEvents.lua is in ReplicatedStorage

### Checkpoints not working?
- Verify parts are named exactly "Checkpoint"
- Check CheckpointManager.lua is in ServerScriptService
- Ensure Stages folder exists in Workspace

### Scripts not running?
- Check Output window (View → Output)
- Verify GameManager.lua is in ServerScriptService
- Make sure all ModuleScripts are named correctly

---

## 📁 File Locations Cheat Sheet

```
ServerScriptService/
├── GameManager.lua (Script)
├── CheckpointManager.lua (ModuleScript)
├── TimerManager.lua (ModuleScript)
└── LeaderboardManager.lua (ModuleScript)

ReplicatedStorage/
├── RemoteEvents.lua (ModuleScript)
└── Modules/
    ├── Constants.lua (ModuleScript)
    └── PlayerData.lua (ModuleScript)

StarterPlayer/StarterPlayerScripts/
├── ClientUI.lua (LocalScript)
└── ClientController.lua (LocalScript)

Workspace/
└── Stages/
    ├── Stage1 (Model with Script)
    ├── Stage2 (Model with Script)
    ├── Stage3 (Model with Script)
    └── Stage4 (Model with Script)
```

---

## 🎨 Minimal Stage Example

### Stage1 Model Contents:
```
Stage1 (Model)
├── Stage1_Classic.lua (Script)
├── Platform1 (Part) - Size: 10x1x10, Position: (0, 5, 0)
├── Platform2 (Part) - Size: 10x1x10, Position: (0, 5, 20)
├── Platform3 (Part) - Size: 10x1x10, Position: (0, 5, 40)
├── Platform4 (Part) - Size: 10x1x10, Position: (0, 5, 60)
├── Platform5 (Part) - Size: 10x1x10, Position: (0, 5, 80)
└── Checkpoint (Part) - Size: 10x10x1, Position: (0, 5, 100)
```

**Repeat for Stage2, Stage3, Stage4** with different Z positions!

---

## 🚀 Next Steps

Once basic setup works:

1. **Add More Obstacles**
   - Moving platforms
   - Spinning obstacles
   - Narrow bridges
   - Jump gaps

2. **Enhance Visuals**
   - Change colors per theme
   - Add lighting effects
   - Add particle effects
   - Change skybox

3. **Customize Settings**
   - Edit Constants.lua
   - Change stage names
   - Adjust difficulty
   - Modify colors

4. **Publish Game**
   - File → Publish to Roblox
   - Enable API Services for leaderboard
   - Share with friends!

---

## 📖 Full Documentation

- **README.md** - Complete feature overview
- **SETUP_GUIDE.md** - Detailed setup instructions
- **BUILDING_INSTRUCTIONS.md** - How to build obstacles

---

## 💡 Pro Tips

1. **Start Simple**: Get the basic 4 stages working first
2. **Test Often**: Play after each stage you build
3. **Use Output**: Check for errors (View → Output)
4. **Copy Stages**: Duplicate Stage1 to create Stage2, 3, 4 quickly
5. **Adjust Positions**: Move stages along Z-axis for linear progression

---

## 🎯 Success Criteria

Your game is working when:
- ✅ Timer counts up from 0.00
- ✅ Checkpoints turn green when touched
- ✅ Death respawns at last checkpoint
- ✅ Completion screen shows after stage 4
- ✅ Leaderboard updates with your time

---

## 🆘 Need Help?

1. Check **Output window** for errors
2. Read **SETUP_GUIDE.md** for details
3. Verify all scripts are in correct locations
4. Make sure folder structure matches guide
5. Test in Studio before publishing

---

**You're ready! Start building! 🎮🚀**

Time to create: ~10 minutes
Time to master: Unlimited! 😄
