-- LeaderboardManager.lua
-- Manages leaderboard data and rankings

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")

local Constants = require(ReplicatedStorage.Modules.Constants)
local RemoteEvents = require(ReplicatedStorage.RemoteEvents)

local LeaderboardManager = {}

-- In-memory leaderboard (for testing without DataStore access)
local leaderboardData = {}

-- DataStore (may not work in Studio without API access enabled)
local leaderboardStore
local useDataStore = false

function LeaderboardManager:Initialize()
	print("LeaderboardManager: Initializing...")
	
	-- Try to access DataStore
	local success, err = pcall(function()
		leaderboardStore = DataStoreService:GetOrderedDataStore(Constants.DATASTORE_NAME)
		useDataStore = true
	end)
	
	if not success then
		warn("LeaderboardManager: DataStore not available, using in-memory leaderboard")
		warn("Error: " .. tostring(err))
	end
	
	-- Setup leaderstats for all players
	Players.PlayerAdded:Connect(function(player)
		self:SetupLeaderstats(player)
	end)
	
	-- Load initial leaderboard
	self:LoadLeaderboard()
	
	print("LeaderboardManager: Initialized")
end

function LeaderboardManager:SetupLeaderstats(player)
	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"
	leaderstats.Parent = player
	
	local stage = Instance.new("IntValue")
	stage.Name = "Stage"
	stage.Value = 1
	stage.Parent = leaderstats
	
	local bestTime = Instance.new("NumberValue")
	bestTime.Name = "Best Time"
	bestTime.Value = 0
	bestTime.Parent = leaderstats
end

function LeaderboardManager:UpdateLeaderstats(player, stage, time)
	local leaderstats = player:FindFirstChild("leaderstats")
	if leaderstats then
		local stageValue = leaderstats:FindFirstChild("Stage")
		if stageValue then
			stageValue.Value = stage
		end
		
		if time then
			local bestTimeValue = leaderstats:FindFirstChild("Best Time")
			if bestTimeValue then
				if bestTimeValue.Value == 0 or time < bestTimeValue.Value then
					bestTimeValue.Value = math.floor(time * 100) / 100
				end
			end
		end
	end
end

function LeaderboardManager:UpdateLeaderboard(player, completionTime)
	local playerName = player.Name
	local userId = player.UserId
	
	-- Update in-memory leaderboard
	table.insert(leaderboardData, {
		Name = playerName,
		UserId = userId,
		Time = completionTime
	})
	
	-- Sort by time (ascending)
	table.sort(leaderboardData, function(a, b)
		return a.Time < b.Time
	end)
	
	-- Keep only top entries
	if #leaderboardData > Constants.LEADERBOARD_MAX_ENTRIES then
		table.remove(leaderboardData, #leaderboardData)
	end
	
	-- Update DataStore if available
	if useDataStore then
		pcall(function()
			-- Store negative time so OrderedDataStore sorts correctly (ascending)
			leaderboardStore:SetAsync(userId, -completionTime)
		end)
	end
	
	-- Update leaderstats
	self:UpdateLeaderstats(player, Constants.TOTAL_STAGES + 1, completionTime)
	
	-- Broadcast updated leaderboard to all players
	self:BroadcastLeaderboard()
	
	print("LeaderboardManager: Updated leaderboard for " .. playerName .. " with time " .. completionTime)
end

function LeaderboardManager:LoadLeaderboard()
	if not useDataStore then
		return
	end
	
	pcall(function()
		local success, pages = pcall(function()
			return leaderboardStore:GetSortedAsync(true, Constants.LEADERBOARD_MAX_ENTRIES)
		end)
		
		if success and pages then
			local topScores = pages:GetCurrentPage()
			leaderboardData = {}
			
			for rank, data in ipairs(topScores) do
				local userId = data.key
				local time = -data.value -- Convert back to positive
				
				-- Get player name
				local success, playerName = pcall(function()
					return Players:GetNameFromUserIdAsync(userId)
				end)
				
				if success then
					table.insert(leaderboardData, {
						Name = playerName,
						UserId = userId,
						Time = time
					})
				end
			end
		end
	end)
end

function LeaderboardManager:BroadcastLeaderboard()
	for _, player in pairs(Players:GetPlayers()) do
		RemoteEvents.LeaderboardUpdate:FireClient(player, leaderboardData)
	end
end

function LeaderboardManager:GetLeaderboard()
	return leaderboardData
end

return LeaderboardManager
