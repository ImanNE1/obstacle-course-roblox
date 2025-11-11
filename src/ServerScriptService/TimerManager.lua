-- TimerManager.lua
-- Manages player timers and sends updates to clients

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

local PlayerData = require(ReplicatedStorage.Modules.PlayerData)
local Constants = require(ReplicatedStorage.Modules.Constants)
local RemoteEvents = require(ReplicatedStorage.RemoteEvents)

local TimerManager = {}

function TimerManager:Initialize()
	print("TimerManager: Initializing...")
	
	-- Setup player connections
	Players.PlayerAdded:Connect(function(player)
		self:OnPlayerAdded(player)
	end)
	
	Players.PlayerRemoving:Connect(function(player)
		self:OnPlayerRemoving(player)
	end)
	
	-- Start timer update loop
	RunService.Heartbeat:Connect(function()
		self:UpdateTimers()
	end)
	
	print("TimerManager: Initialized")
end

function TimerManager:OnPlayerAdded(player)
	local data = PlayerData.new(player)
	
	player.CharacterAdded:Connect(function(character)
		-- Start timer when character spawns
		wait(0.5)
		if data:GetStage() == 1 then
			data:StartTimer()
			print("TimerManager: Started timer for " .. player.Name)
		end
	end)
end

function TimerManager:OnPlayerRemoving(player)
	PlayerData.remove(player)
end

function TimerManager:UpdateTimers()
	for _, player in pairs(Players:GetPlayers()) do
		local data = PlayerData.get(player)
		if data and data.IsRacing then
			local currentTime = data:GetCurrentTime()
			RemoteEvents.TimerUpdate:FireClient(player, currentTime)
		end
	end
end

function TimerManager:GetPlayerTime(player)
	local data = PlayerData.get(player)
	if data then
		return data:GetCurrentTime()
	end
	return 0
end

function TimerManager:ResetPlayerTimer(player)
	local data = PlayerData.get(player)
	if data then
		data:Reset()
		data:StartTimer()
	end
end

return TimerManager
