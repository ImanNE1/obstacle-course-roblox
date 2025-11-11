-- Stage2_Ice.lua
-- Ice themed obstacle course stage with slippery surfaces
-- Place this script in a Model named "Stage2" in Workspace/Stages

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Constants = require(ReplicatedStorage.Modules.Constants)

local stage = script.Parent

-- Stage configuration
local STAGE_NUMBER = 2
local THEME = Constants.THEMES.ICE

-- Apply ice theme to all parts
local function ApplyTheme()
	for _, part in pairs(stage:GetDescendants()) do
		if part:IsA("BasePart") and part.Name ~= "Checkpoint" and part.Name ~= "KillBrick" then
			part.Color = THEME.Color
			part.Material = THEME.Material
			
			-- Make surfaces slippery
			local customPhysicalProperties = PhysicalProperties.new(
				0.7,  -- Density
				THEME.Friction,  -- Friction (very low for ice)
				0.5,  -- Elasticity
				1,    -- FrictionWeight
				1     -- ElasticityWeight
			)
			part.CustomPhysicalProperties = customPhysicalProperties
		end
	end
end

-- Setup kill bricks
local function SetupKillBricks()
	for _, part in pairs(stage:GetDescendants()) do
		if part:IsA("BasePart") and part.Name == "KillBrick" then
			part.BrickColor = BrickColor.new("Cyan")
			part.Material = Enum.Material.Ice
			part.CanCollide = false
			part.Transparency = 0.3
			
			part.Touched:Connect(function(hit)
				local humanoid = hit.Parent:FindFirstChild("Humanoid")
				if humanoid then
					humanoid.Health = 0
				end
			end)
		end
	end
end

-- Create sliding platforms
local function SetupSlidingPlatforms()
	for _, part in pairs(stage:GetDescendants()) do
		if part:IsA("BasePart") and part.Name == "SlidingPlatform" then
			local originalPosition = part.Position
			local slideDistance = 20
			
			local tweenInfo = TweenInfo.new(
				3,  -- Duration
				Enum.EasingStyle.Sine,
				Enum.EasingDirection.InOut,
				-1,  -- Repeat infinitely
				true  -- Reverse
			)
			
			local goal = {Position = originalPosition + Vector3.new(slideDistance, 0, 0)}
			local tween = TweenService:Create(part, tweenInfo, goal)
			tween:Play()
		end
	end
end

-- Initialize stage
ApplyTheme()
SetupKillBricks()
SetupSlidingPlatforms()

print("Stage 2 (Ice) initialized")

--[[
BUILDING INSTRUCTIONS FOR ROBLOX STUDIO:

1. Create a Model in Workspace/Stages named "Stage2"
2. Add this script to the Stage2 model
3. Build obstacles using Parts:
   - Regular ice platforms (will be made slippery automatically)
   - Add Parts named "SlidingPlatform" for moving ice platforms
   - Add Parts named "KillBrick" for frozen water/death zones
   - Add a Part named "Checkpoint" at the end

Example obstacles for Ice theme:
- Slippery slopes
- Sliding platforms that move side to side
- Narrow ice bridges
- Frozen pillars to jump between
- Ice mazes with tight turns

Recommended layout:
- Start around (0, 5, 120)
- 10-15 obstacles with slippery physics
- Checkpoint at the end around (0, 5, 220)

Tips:
- Make platforms slightly wider due to slippery physics
- Add railings or walls to prevent sliding off
- Use blue/cyan colors for visual consistency
]]
