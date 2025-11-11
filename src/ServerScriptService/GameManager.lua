-- GameManager.lua
-- Main game controller that initializes all systems

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local CheckpointManager = require(script.Parent.CheckpointManager)
local TimerManager = require(script.Parent.TimerManager)
local LeaderboardManager = require(script.Parent.LeaderboardManager)

local GameManager = {}

function GameManager:Initialize()
	print("=================================")
	print("Obstacle Course Game - Starting...")
	print("=================================")
	
	-- Initialize all game systems
	TimerManager:Initialize()
	LeaderboardManager:Initialize()
	CheckpointManager:Initialize()
	
	print("=================================")
	print("Game Systems Initialized!")
	print("=================================")
end

-- Start the game
GameManager:Initialize()

return GameManager
