-- Stage4_Space.lua
-- Space themed obstacle course stage with low gravity
-- Place this script in a Model named "Stage4" in Workspace/Stages

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local Constants = require(ReplicatedStorage.Modules.Constants)

local stage = script.Parent

-- Stage configuration
local STAGE_NUMBER = 4
local THEME = Constants.THEMES.SPACE

-- Apply space theme to all parts
local function ApplyTheme()
	for _, part in pairs(stage:GetDescendants()) do
		if part:IsA("BasePart") and part.Name ~= "Checkpoint" and part.Name ~= "KillBrick" then
			part.Color = THEME.Color
			part.Material = THEME.Material
		end
	end
end

-- Setup gravity zone
local function SetupGravityZone()
	-- Create a region for low gravity
	local gravityPart = stage:FindFirstChild("GravityZone")
	
	if not gravityPart then
		-- Create gravity zone if it doesn't exist
		gravityPart = Instance.new("Part")
		gravityPart.Name = "GravityZone"
		gravityPart.Size = Vector3.new(100, 50, 100)
		gravityPart.Position = stage:GetPrimaryPartCFrame().Position or Vector3.new(0, 5, 360)
		gravityPart.Transparency = 1
		gravityPart.CanCollide = false
		gravityPart.Anchored = true
		gravityPart.Parent = stage
	end
	
	-- Apply low gravity to players in zone
	gravityPart.Touched:Connect(function(hit)
		local character = hit.Parent
		local player = Players:GetPlayerFromCharacter(character)
		
		if player then
			local humanoid = character:FindFirstChild("Humanoid")
			if humanoid then
				-- Create or update BodyForce for low gravity
				local bodyForce = character:FindFirstChild("SpaceGravity")
				if not bodyForce then
					bodyForce = Instance.new("BodyForce")
					bodyForce.Name = "SpaceGravity"
					bodyForce.Parent = character:FindFirstChild("HumanoidRootPart")
				end
				
				-- Calculate force to reduce gravity
				local mass = 0
				for _, part in pairs(character:GetDescendants()) do
					if part:IsA("BasePart") then
						mass = mass + part:GetMass()
					end
				end
				
				-- Reduce gravity by 75%
				bodyForce.Force = Vector3.new(0, mass * (workspace.Gravity * 0.75), 0)
			end
		end
	end)
end

-- Setup kill bricks (void)
local function SetupKillBricks()
	for _, part in pairs(stage:GetDescendants()) do
		if part:IsA("BasePart") and part.Name == "KillBrick" then
			part.BrickColor = BrickColor.new("Really black")
			part.Material = Enum.Material.Neon
			part.CanCollide = false
			part.Transparency = 0.5
			
			part.Touched:Connect(function(hit)
				local humanoid = hit.Parent:FindFirstChild("Humanoid")
				if humanoid then
					humanoid.Health = 0
				end
			end)
		end
	end
end

-- Create floating platforms
local function SetupFloatingPlatforms()
	for _, part in pairs(stage:GetDescendants()) do
		if part:IsA("BasePart") and part.Name == "FloatingPlatform" then
			local originalPosition = part.Position
			
			-- Gentle floating motion
			local tweenInfo = TweenInfo.new(
				5,  -- Duration
				Enum.EasingStyle.Sine,
				Enum.EasingDirection.InOut,
				-1,  -- Repeat infinitely
				true  -- Reverse
			)
			
			local goal = {Position = originalPosition + Vector3.new(0, 3, 0)}
			local tween = TweenService:Create(part, tweenInfo, goal)
			tween:Play()
		end
	end
end

-- Create orbiting obstacles
local function SetupOrbitingObstacles()
	for _, part in pairs(stage:GetDescendants()) do
		if part:IsA("BasePart") and part.Name == "OrbitingObstacle" then
			part.Color = Color3.fromRGB(255, 255, 255)
			part.Material = Enum.Material.Neon
			
			-- Add glow
			local pointLight = Instance.new("PointLight")
			pointLight.Color = Color3.fromRGB(255, 255, 255)
			pointLight.Brightness = 2
			pointLight.Range = 20
			pointLight.Parent = part
			
			-- Orbit around a center point
			local centerPoint = part.Position
			local radius = 10
			local speed = 2
			
			spawn(function()
				local angle = 0
				while wait(0.03) do
					angle = angle + (speed * 0.03)
					local x = centerPoint.X + (radius * math.cos(angle))
					local z = centerPoint.Z + (radius * math.sin(angle))
					part.Position = Vector3.new(x, centerPoint.Y, z)
				end
			end)
			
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
SetupGravityZone()
SetupKillBricks()
SetupFloatingPlatforms()
SetupOrbitingObstacles()

print("Stage 4 (Space) initialized")

--[[
BUILDING INSTRUCTIONS FOR ROBLOX STUDIO:

1. Create a Model in Workspace/Stages named "Stage4"
2. Add this script to the Stage4 model
3. Build obstacles using Parts:
   - Regular platforms (dark blue/purple with ForceField material)
   - Add Parts named "FloatingPlatform" for gently floating platforms
   - Add Parts named "OrbitingObstacle" for spinning hazards
   - Add Parts named "KillBrick" for void/space hazards
   - Add a Part named "Checkpoint" at the end
   - Optionally add a Part named "GravityZone" to define the low-gravity area

Example obstacles for Space theme:
- Floating platforms with gaps
- Orbiting obstacles to avoid
- Long jumps (easier with low gravity)
- Rotating space stations
- Asteroid fields
- Zero-gravity sections

Recommended layout:
- Start around (0, 5, 360)
- 10-15 obstacles with space theme
- Checkpoint at the end around (0, 5, 460)
- Use dark blue/purple colors
- Add white/cyan neon accents

Tips:
- Low gravity makes jumps easier but harder to control
- Use ForceField or Neon materials for sci-fi look
- Add PointLights for glowing effects
- Make platforms smaller since players can jump farther
- Add stars/space skybox for atmosphere
]]
