-- PlayerData.lua
-- Module for managing player data

local PlayerData = {}
PlayerData.__index = PlayerData

-- Player data storage
local playerDataStore = {}

function PlayerData.new(player)
	local self = setmetatable({}, PlayerData)
	self.Player = player
	self.CurrentStage = 1
	self.StartTime = 0
	self.BestTime = nil
	self.IsRacing = false
	
	playerDataStore[player.UserId] = self
	return self
end

function PlayerData.get(player)
	return playerDataStore[player.UserId]
end

function PlayerData:SetStage(stage)
	self.CurrentStage = stage
end

function PlayerData:GetStage()
	return self.CurrentStage
end

function PlayerData:StartTimer()
	self.StartTime = tick()
	self.IsRacing = true
end

function PlayerData:StopTimer()
	self.IsRacing = false
	local completionTime = tick() - self.StartTime
	
	if not self.BestTime or completionTime < self.BestTime then
		self.BestTime = completionTime
	end
	
	return completionTime
end

function PlayerData:GetCurrentTime()
	if self.IsRacing then
		return tick() - self.StartTime
	end
	return 0
end

function PlayerData:Reset()
	self.CurrentStage = 1
	self.StartTime = 0
	self.IsRacing = false
end

function PlayerData.remove(player)
	playerDataStore[player.UserId] = nil
end

return PlayerData
