-- SpawnLocation.lua
-- Creates the spawn location for players
-- Place this script in Workspace

local spawn = Instance.new("SpawnLocation")
spawn.Name = "SpawnLocation"
spawn.Size = Vector3.new(10, 1, 10)
spawn.Position = Vector3.new(0, 0.5, 0)
spawn.BrickColor = BrickColor.new("Bright green")
spawn.Material = Enum.Material.Neon
spawn.Anchored = true
spawn.CanCollide = true
spawn.Transparency = 0.3
spawn.Parent = workspace

-- Add a platform below spawn
local platform = Instance.new("Part")
platform.Name = "SpawnPlatform"
platform.Size = Vector3.new(20, 1, 20)
platform.Position = Vector3.new(0, -0.5, 0)
platform.BrickColor = BrickColor.new("Dark stone grey")
platform.Material = Enum.Material.Concrete
platform.Anchored = true
platform.CanCollide = true
platform.Parent = workspace

print("Spawn location created at (0, 0.5, 0)")

--[[
This script creates a spawn location at the origin.
You can move it in Roblox Studio to your desired starting position.
The spawn location is where players will start the obstacle course.
]]
