-- Stage1_Classic.lua
-- Classic themed obstacle course stage
-- Place this script in a Model named "Stage1" in Workspace/Stages

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Constants = require(ReplicatedStorage.Modules.Constants)

local stage = script.Parent

-- Stage configuration
local STAGE_NUMBER = 1
local THEME = Constants.THEMES.CLASSIC

-- Apply theme to all parts in this stage
local function ApplyTheme()
	for _, part in pairs(stage:GetDescendants()) do
		if part:IsA("BasePart") and part.Name ~= "Checkpoint" and part.Name ~= "KillBrick" then
			part.Color = THEME.Color
			part.Material = THEME.Material
		end
	end
end

-- Setup kill bricks (instant death)
local function SetupKillBricks()
	for _, part in pairs(stage:GetDescendants()) do
		if part:IsA("BasePart") and part.Name == "KillBrick" then
			part.BrickColor = BrickColor.new("Really red")
			part.Material = Enum.Material.Neon
			part.CanCollide = false
			
			part.Touched:Connect(function(hit)
				local humanoid = hit.Parent:FindFirstChild("Humanoid")
				if humanoid then
					humanoid.Health = 0
				end
			end)
		end
	end
end

-- Initialize stage
ApplyTheme()
SetupKillBricks()

print("Stage 1 (Classic) initialized")

--[[
BUILDING INSTRUCTIONS FOR ROBLOX STUDIO:

1. Create a Model in Workspace/Stages named "Stage1"
2. Add this script to the Stage1 model
3. Build obstacles using Parts:
   - Regular platforms (any name except "Checkpoint" or "KillBrick")
   - Add a Part named "Checkpoint" at the end (this will be auto-configured)
   - Add Parts named "KillBrick" for instant death obstacles

Example obstacles for Classic theme:
- Jumping platforms (gaps between parts)
- Moving platforms (use TweenService)
- Spinning obstacles
- Narrow pathways
- Timed jumps

Recommended layout:
- Start platform at position (0, 5, 0)
- 10-15 obstacles
- Checkpoint at the end around (0, 5, 100)
]]
