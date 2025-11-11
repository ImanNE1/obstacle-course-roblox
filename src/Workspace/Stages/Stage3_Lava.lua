-- Stage3_Lava.lua
-- Lava themed obstacle course stage with damage zones
-- Place this script in a Model named "Stage3" in Workspace/Stages

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Constants = require(ReplicatedStorage.Modules.Constants)

local stage = script.Parent

-- Stage configuration
local STAGE_NUMBER = 3
local THEME = Constants.THEMES.LAVA

-- Apply lava theme to all parts
local function ApplyTheme()
	for _, part in pairs(stage:GetDescendants()) do
		if part:IsA("BasePart") and part.Name ~= "Checkpoint" and part.Name ~= "KillBrick" and part.Name ~= "LavaPart" then
			-- Regular platforms (safe)
			part.Color = Color3.fromRGB(70, 70, 70)
			part.Material = Enum.Material.Slate
		end
	end
end

-- Setup lava parts (instant death)
local function SetupLavaParts()
	for _, part in pairs(stage:GetDescendants()) do
		if part:IsA("BasePart") and (part.Name == "LavaPart" or part.Name == "KillBrick") then
			part.Color = THEME.Color
			part.Material = THEME.Material
			part.CanCollide = false
			
			-- Add glow effect
			local pointLight = Instance.new("PointLight")
			pointLight.Color = THEME.Color
			pointLight.Brightness = 2
			pointLight.Range = 20
			pointLight.Parent = part
			
			-- Damage on touch
			part.Touched:Connect(function(hit)
				local humanoid = hit.Parent:FindFirstChild("Humanoid")
				if humanoid then
					humanoid.Health = 0
				end
			end)
		end
	end
end

-- Create rising lava platforms
local function SetupRisingPlatforms()
	for _, part in pairs(stage:GetDescendants()) do
		if part:IsA("BasePart") and part.Name == "RisingPlatform" then
			local originalPosition = part.Position
			local riseHeight = 15
			
			local tweenInfo = TweenInfo.new(
				4,  -- Duration
				Enum.EasingStyle.Sine,
				Enum.EasingDirection.InOut,
				-1,  -- Repeat infinitely
				true  -- Reverse
			)
			
			local goal = {Position = originalPosition + Vector3.new(0, riseHeight, 0)}
			local tween = TweenService:Create(part, tweenInfo, goal)
			tween:Play()
		end
	end
end

-- Create spinning fire obstacles
local function SetupSpinningObstacles()
	for _, part in pairs(stage:GetDescendants()) do
		if part:IsA("BasePart") and part.Name == "SpinningObstacle" then
			part.Color = THEME.Color
			part.Material = THEME.Material
			
			-- Add glow
			local pointLight = Instance.new("PointLight")
			pointLight.Color = THEME.Color
			pointLight.Brightness = 2
			pointLight.Range = 15
			pointLight.Parent = part
			
			-- Spin continuously
			local tweenInfo = TweenInfo.new(
				2,  -- Duration
				Enum.EasingStyle.Linear,
				Enum.EasingDirection.InOut,
				-1  -- Repeat infinitely
			)
			
			local goal = {CFrame = part.CFrame * CFrame.Angles(0, math.rad(360), 0)}
			local tween = TweenService:Create(part, tweenInfo, goal)
			tween:Play()
			
			-- Damage on touch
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
SetupLavaParts()
SetupRisingPlatforms()
SetupSpinningObstacles()

print("Stage 3 (Lava) initialized")

--[[
BUILDING INSTRUCTIONS FOR ROBLOX STUDIO:

1. Create a Model in Workspace/Stages named "Stage3"
2. Add this script to the Stage3 model
3. Build obstacles using Parts:
   - Regular platforms (gray/dark stone - safe to walk on)
   - Add Parts named "LavaPart" for lava pools (instant death)
   - Add Parts named "RisingPlatform" for platforms that rise from lava
   - Add Parts named "SpinningObstacle" for spinning fire obstacles
   - Add a Part named "Checkpoint" at the end

Example obstacles for Lava theme:
- Platforms over lava pools
- Rising and falling platforms
- Spinning fire obstacles
- Narrow stone bridges
- Timed jumps over lava
- Falling platforms that drop into lava

Recommended layout:
- Start around (0, 5, 240)
- 10-15 obstacles with lava hazards
- Checkpoint at the end around (0, 5, 340)
- Place lava pools below platforms at Y = 0

Tips:
- Use dark gray/stone for safe platforms
- Use bright orange/red neon for lava
- Add PointLights to lava for glow effect
- Make lava CanCollide = false so players fall through
]]
