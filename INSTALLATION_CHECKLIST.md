# ✅ Installation Checklist

Use this checklist to ensure everything is set up correctly!

---

## 📋 Pre-Installation

- [ ] Roblox Studio installed
- [ ] New Baseplate or Empty place created
- [ ] Place saved with a name

---

## 📁 Folder Structure Setup

### Workspace
- [ ] Folder "Stages" created in Workspace

### ReplicatedStorage
- [ ] Folder "Modules" created in ReplicatedStorage

### Other Folders (Should Already Exist)
- [ ] ServerScriptService exists
- [ ] StarterPlayer exists
- [ ] StarterPlayer/StarterPlayerScripts exists

---

## 📜 Script Installation

### ServerScriptService (4 scripts)
- [ ] **Script** named "GameManager" created
  - [ ] Code copied from `src/ServerScriptService/GameManager.lua`
- [ ] **ModuleScript** named "CheckpointManager" created
  - [ ] Code copied from `src/ServerScriptService/CheckpointManager.lua`
- [ ] **ModuleScript** named "TimerManager" created
  - [ ] Code copied from `src/ServerScriptService/TimerManager.lua`
- [ ] **ModuleScript** named "LeaderboardManager" created
  - [ ] Code copied from `src/ServerScriptService/LeaderboardManager.lua`

### ReplicatedStorage (3 scripts)
- [ ] **ModuleScript** named "RemoteEvents" created in ReplicatedStorage
  - [ ] Code copied from `src/ReplicatedStorage/RemoteEvents.lua`
- [ ] **ModuleScript** named "Constants" created in ReplicatedStorage/Modules
  - [ ] Code copied from `src/ReplicatedStorage/Modules/Constants.lua`
- [ ] **ModuleScript** named "PlayerData" created in ReplicatedStorage/Modules
  - [ ] Code copied from `src/ReplicatedStorage/Modules/PlayerData.lua`

### StarterPlayer/StarterPlayerScripts (2 scripts)
- [ ] **LocalScript** named "ClientUI" created
  - [ ] Code copied from `src/StarterPlayer/StarterPlayerScripts/ClientUI.lua`
- [ ] **LocalScript** named "ClientController" created
  - [ ] Code copied from `src/StarterPlayer/StarterPlayerScripts/ClientController.lua`

### Workspace (1 script - temporary)
- [ ] **Script** named "SpawnLocation" created in Workspace
  - [ ] Code copied from `src/Workspace/SpawnLocation.lua`
  - [ ] Script run once (click Play)
  - [ ] Script deleted after spawn location created

---

## 🏗️ Stage Building

### Stage 1: Classic Course
- [ ] **Model** named "Stage1" created in Workspace/Stages
- [ ] **Script** added to Stage1 model
  - [ ] Code copied from `src/Workspace/Stages/Stage1_Classic.lua`
- [ ] Obstacles built inside Stage1 model:
  - [ ] At least 3 platform Parts created
  - [ ] Part named "Checkpoint" created at end
  - [ ] Optional: Part named "KillBrick" created
- [ ] Stage positioned around Z = 0 to 100

### Stage 2: Ice Valley
- [ ] **Model** named "Stage2" created in Workspace/Stages
- [ ] **Script** added to Stage2 model
  - [ ] Code copied from `src/Workspace/Stages/Stage2_Ice.lua`
- [ ] Obstacles built inside Stage2 model:
  - [ ] At least 3 platform Parts created
  - [ ] Part named "Checkpoint" created at end
  - [ ] Optional: Part named "SlidingPlatform" created
  - [ ] Optional: Part named "KillBrick" created
- [ ] Stage positioned around Z = 120 to 220

### Stage 3: Lava Cavern
- [ ] **Model** named "Stage3" created in Workspace/Stages
- [ ] **Script** added to Stage3 model
  - [ ] Code copied from `src/Workspace/Stages/Stage3_Lava.lua`
- [ ] Obstacles built inside Stage3 model:
  - [ ] At least 3 platform Parts created
  - [ ] Part named "Checkpoint" created at end
  - [ ] Optional: Part named "LavaPart" created
  - [ ] Optional: Part named "RisingPlatform" created
  - [ ] Optional: Part named "SpinningObstacle" created
- [ ] Stage positioned around Z = 240 to 340

### Stage 4: Space Station
- [ ] **Model** named "Stage4" created in Workspace/Stages
- [ ] **Script** added to Stage4 model
  - [ ] Code copied from `src/Workspace/Stages/Stage4_Space.lua`
- [ ] Obstacles built inside Stage4 model:
  - [ ] At least 3 platform Parts created
  - [ ] Part named "Checkpoint" created at end (FINISH LINE!)
  - [ ] Optional: Part named "FloatingPlatform" created
  - [ ] Optional: Part named "OrbitingObstacle" created
  - [ ] Optional: Part named "GravityZone" created
- [ ] Stage positioned around Z = 360 to 460

---

## ⚙️ Game Settings

### API Services (For Leaderboard)
- [ ] Game Settings opened (Home → Game Settings)
- [ ] Security tab selected
- [ ] "Enable Studio Access to API Services" enabled
- [ ] Settings saved

### Publishing (Optional but Recommended)
- [ ] Game published (File → Publish to Roblox)
- [ ] Game name set
- [ ] Game description added
- [ ] Game published successfully

---

## 🧪 Testing

### Basic Functionality
- [ ] Click Play in Studio
- [ ] Player spawns at spawn location (0, 5, 0)
- [ ] Timer appears at top of screen
- [ ] Timer starts counting (0.00, 0.01, 0.02...)
- [ ] Stage counter shows "Stage: 1/4"
- [ ] Leaderboard appears on right side

### Checkpoint Testing
- [ ] Navigate to first checkpoint
- [ ] Touch checkpoint
- [ ] Checkpoint turns green
- [ ] Stage counter updates to "Stage: 2/4"
- [ ] Notification appears "✓ Checkpoint 1 Reached!"

### Death/Respawn Testing
- [ ] Jump off platform or touch kill brick
- [ ] Character dies
- [ ] Wait 2 seconds
- [ ] Character respawns at last checkpoint
- [ ] Timer continues running

### Completion Testing
- [ ] Complete all 4 stages
- [ ] Touch final checkpoint (Stage 4)
- [ ] Timer stops
- [ ] Completion screen appears
- [ ] Time displayed on completion screen
- [ ] "Play Again" button appears

### Leaderboard Testing
- [ ] Complete course
- [ ] Check leaderboard on right side
- [ ] Your name appears in leaderboard
- [ ] Your time is displayed
- [ ] Leaderboard is sorted by time

---

## 🐛 Troubleshooting

### If Timer Doesn't Show
- [ ] Check Output window for errors (View → Output)
- [ ] Verify ClientUI.lua is in StarterPlayerScripts
- [ ] Verify RemoteEvents.lua is in ReplicatedStorage
- [ ] Verify GameManager.lua is in ServerScriptService

### If Checkpoints Don't Work
- [ ] Verify checkpoint parts are named exactly "Checkpoint"
- [ ] Verify CheckpointManager.lua is in ServerScriptService
- [ ] Verify Stages folder exists in Workspace
- [ ] Check Output window for errors

### If Scripts Don't Run
- [ ] Check Output window for errors
- [ ] Verify all scripts are in correct locations
- [ ] Verify ModuleScripts are named correctly
- [ ] Verify folder structure matches guide
- [ ] Try restarting Studio

### If Player Falls Through Floor
- [ ] Select all platform parts
- [ ] Set CanCollide = true
- [ ] Set Anchored = true
- [ ] Verify parts are not transparent

### If Leaderboard Doesn't Update
- [ ] Enable API Services in Game Settings
- [ ] Publish your game (DataStore requires published game)
- [ ] Check Output for DataStore errors
- [ ] In Studio, in-memory leaderboard is used (normal behavior)

---

## ✅ Final Verification

### Visual Check
- [ ] Timer visible at top center
- [ ] Stage counter visible below timer
- [ ] Leaderboard visible on right side
- [ ] Spawn location exists at start
- [ ] All 4 stages visible in Workspace/Stages

### Functional Check
- [ ] Timer counts up
- [ ] Checkpoints turn green
- [ ] Death respawns at checkpoint
- [ ] Completion screen shows
- [ ] Leaderboard updates
- [ ] No errors in Output

### Performance Check
- [ ] Game runs smoothly
- [ ] No lag or stuttering
- [ ] UI updates in real-time
- [ ] Respawn is quick
- [ ] No memory leaks

---

## 🎉 Success!

If all items are checked, your obstacle course is ready!

### Next Steps:
1. **Test Thoroughly** - Play through multiple times
2. **Add More Obstacles** - Enhance each stage
3. **Customize** - Change colors, themes, settings
4. **Polish** - Add effects, sounds, lighting
5. **Publish** - Share with friends!

---

## 📊 Quick Stats

Total items to check: **80+**

Estimated time:
- Basic setup: 10 minutes
- Full setup: 30 minutes
- With obstacles: 1+ hours

---

## 💡 Pro Tips

1. **Check items as you go** - Don't skip ahead
2. **Test after each section** - Catch errors early
3. **Use Output window** - It shows all errors
4. **Save frequently** - Don't lose progress
5. **Start simple** - Add complexity later

---

## 📖 Need Help?

Refer to these guides:
- **QUICK_START.md** - Fast setup guide
- **SETUP_GUIDE.md** - Detailed instructions
- **BUILDING_INSTRUCTIONS.md** - How to build obstacles
- **README.md** - Complete overview

---

**Happy Building! 🎮🚀**

Print this checklist and check off items as you complete them!
