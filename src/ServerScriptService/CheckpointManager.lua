-- CheckpointManager.lua
-- Manages checkpoint system and player respawning

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local PlayerData = require(ReplicatedStorage.Modules.PlayerData)
local Constants = require(ReplicatedStorage.Modules.Constants)
local RemoteEvents = require(ReplicatedStorage.RemoteEvents)

local CheckpointManager = {}

-- Store checkpoint positions for each stage
local checkpoints = {}

function CheckpointManager:Initialize()
	print("CheckpointManager: Initializing...")
	
	-- Find all checkpoints in workspace
	local stagesFolder = workspace:FindFirstChild("Stages")
	if not stagesFolder then
		warn("CheckpointManager: Stages folder not found in Workspace!")
		return
	end
	
	-- Scan for checkpoints in each stage
	for _, stage in pairs(stagesFolder:GetChildren()) do
		local checkpointPart = stage:FindFirstChild("Checkpoint")
		if checkpointPart and checkpointPart:IsA("BasePart") then
			local stageNumber = tonumber(stage.Name:match("%d+"))
			if stageNumber then
				checkpoints[stageNumber] = checkpointPart
				self:SetupCheckpoint(checkpointPart, stageNumber)
				print("CheckpointManager: Registered checkpoint for stage " .. stageNumber)
			end
		end
	end
	
	-- Setup player respawn handling
	Players.PlayerAdded:Connect(function(player)
		player.CharacterAdded:Connect(function(character)
			self:OnCharacterAdded(player, character)
		end)
	end)
	
	print("CheckpointManager: Initialized with " .. #checkpoints .. " checkpoints")
end

function CheckpointManager:SetupCheckpoint(checkpointPart, stageNumber)
	-- Visual setup
	checkpointPart.BrickColor = BrickColor.new("Bright red")
	checkpointPart.Material = Enum.Material.Neon
	checkpointPart.Transparency = Constants.CHECKPOINT_TRANSPARENCY
	checkpointPart.CanCollide = false
	checkpointPart.Anchored = true
	
	-- Touch detection
	checkpointPart.Touched:Connect(function(hit)
		local character = hit.Parent
		local player = Players:GetPlayerFromCharacter(character)
		
		if player then
			self:OnCheckpointReached(player, stageNumber, checkpointPart)
		end
	end)
end

function CheckpointManager:OnCheckpointReached(player, stageNumber, checkpointPart)
	local data = PlayerData.get(player)
	if not data then return end
	
	-- Only activate if this is the next stage
	if stageNumber == data:GetStage() then
		data:SetStage(stageNumber + 1)
		
		-- Visual feedback
		checkpointPart.BrickColor = BrickColor.new("Bright green")
		
		-- Notify client
		RemoteEvents.CheckpointReached:FireClient(player, stageNumber)
		RemoteEvents.StageUpdate:FireClient(player, stageNumber + 1, Constants.TOTAL_STAGES)
		
		print("CheckpointManager: Player " .. player.Name .. " reached stage " .. stageNumber)
		
		-- Check if this is the final checkpoint
		if stageNumber >= Constants.TOTAL_STAGES then
			self:OnCourseCompleted(player)
		end
	end
end

function CheckpointManager:OnCourseCompleted(player)
	local data = PlayerData.get(player)
	if not data then return end
	
	local completionTime = data:StopTimer()
	
	-- Notify client
	RemoteEvents.CourseCompleted:FireClient(player, completionTime)
	
	print("CheckpointManager: Player " .. player.Name .. " completed course in " .. string.format("%.2f", completionTime) .. " seconds")
	
	-- Update leaderboard
	local LeaderboardManager = require(script.Parent.LeaderboardManager)
	LeaderboardManager:UpdateLeaderboard(player, completionTime)
end

function CheckpointManager:OnCharacterAdded(player, character)
	wait(0.1) -- Small delay to ensure character is fully loaded
	
	local data = PlayerData.get(player)
	if not data then
		data = PlayerData.new(player)
	end
	
	-- Respawn at current checkpoint
	local currentStage = data:GetStage()
	self:RespawnAtCheckpoint(player, character, currentStage)
	
	-- Setup death detection
	local humanoid = character:WaitForChild("Humanoid")
	humanoid.Died:Connect(function()
		wait(Constants.RESPAWN_DELAY)
		player:LoadCharacter()
	end)
end

function CheckpointManager:RespawnAtCheckpoint(player, character, stage)
	local checkpointPart = checkpoints[stage] or checkpoints[1]
	
	if checkpointPart then
		local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
		if humanoidRootPart then
			humanoidRootPart.CFrame = checkpointPart.CFrame + Vector3.new(0, 5, 0)
		end
	end
end

function CheckpointManager:ResetPlayer(player)
	local data = PlayerData.get(player)
	if data then
		data:Reset()
	end
	
	player:LoadCharacter()
end

return CheckpointManager
