-- ClientUI.lua
-- Manages all client-side UI elements
-- Place this in StarterPlayer > StarterPlayerScripts

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local RemoteEvents = require(ReplicatedStorage.RemoteEvents)
local Constants = require(ReplicatedStorage.Modules.Constants)

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local ClientUI = {}

-- UI Elements
local screenGui
local timerLabel
local stageLabel
local leaderboardFrame
local completionFrame

function ClientUI:Initialize()
	self:CreateUI()
	self:SetupEventListeners()
	print("ClientUI: Initialized")
end

function ClientUI:CreateUI()
	-- Main ScreenGui
	screenGui = Instance.new("ScreenGui")
	screenGui.Name = "ObbyUI"
	screenGui.ResetOnSpawn = false
	screenGui.Parent = playerGui
	
	-- Timer Display
	timerLabel = Instance.new("TextLabel")
	timerLabel.Name = "TimerLabel"
	timerLabel.Size = UDim2.new(0, 200, 0, 50)
	timerLabel.Position = UDim2.new(0.5, -100, 0, 10)
	timerLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	timerLabel.BackgroundTransparency = 0.5
	timerLabel.BorderSizePixel = 0
	timerLabel.Text = "Time: 0.00"
	timerLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	timerLabel.TextSize = 24
	timerLabel.Font = Enum.Font.GothamBold
	timerLabel.Parent = screenGui
	
	-- Stage Display
	stageLabel = Instance.new("TextLabel")
	stageLabel.Name = "StageLabel"
	stageLabel.Size = UDim2.new(0, 200, 0, 40)
	stageLabel.Position = UDim2.new(0.5, -100, 0, 70)
	stageLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	stageLabel.BackgroundTransparency = 0.5
	stageLabel.BorderSizePixel = 0
	stageLabel.Text = "Stage: 1/" .. Constants.TOTAL_STAGES
	stageLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	stageLabel.TextSize = 20
	stageLabel.Font = Enum.Font.Gotham
	stageLabel.Parent = screenGui
	
	-- Leaderboard Frame
	leaderboardFrame = Instance.new("Frame")
	leaderboardFrame.Name = "LeaderboardFrame"
	leaderboardFrame.Size = UDim2.new(0, 250, 0, 350)
	leaderboardFrame.Position = UDim2.new(1, -260, 0, 10)
	leaderboardFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	leaderboardFrame.BackgroundTransparency = 0.3
	leaderboardFrame.BorderSizePixel = 0
	leaderboardFrame.Parent = screenGui
	
	-- Leaderboard Title
	local leaderboardTitle = Instance.new("TextLabel")
	leaderboardTitle.Name = "Title"
	leaderboardTitle.Size = UDim2.new(1, 0, 0, 40)
	leaderboardTitle.BackgroundColor3 = Color3.fromRGB(255, 170, 0)
	leaderboardTitle.BorderSizePixel = 0
	leaderboardTitle.Text = "🏆 LEADERBOARD"
	leaderboardTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
	leaderboardTitle.TextSize = 20
	leaderboardTitle.Font = Enum.Font.GothamBold
	leaderboardTitle.Parent = leaderboardFrame
	
	-- Leaderboard ScrollingFrame
	local leaderboardScroll = Instance.new("ScrollingFrame")
	leaderboardScroll.Name = "ScrollingFrame"
	leaderboardScroll.Size = UDim2.new(1, -10, 1, -50)
	leaderboardScroll.Position = UDim2.new(0, 5, 0, 45)
	leaderboardScroll.BackgroundTransparency = 1
	leaderboardScroll.BorderSizePixel = 0
	leaderboardScroll.ScrollBarThickness = 6
	leaderboardScroll.Parent = leaderboardFrame
	
	-- UIListLayout for leaderboard entries
	local listLayout = Instance.new("UIListLayout")
	listLayout.SortOrder = Enum.SortOrder.LayoutOrder
	listLayout.Padding = UDim.new(0, 5)
	listLayout.Parent = leaderboardScroll
	
	-- Completion Frame (hidden by default)
	completionFrame = Instance.new("Frame")
	completionFrame.Name = "CompletionFrame"
	completionFrame.Size = UDim2.new(0, 400, 0, 200)
	completionFrame.Position = UDim2.new(0.5, -200, 0.5, -100)
	completionFrame.BackgroundColor3 = Color3.fromRGB(0, 170, 0)
	completionFrame.BorderSizePixel = 0
	completionFrame.Visible = false
	completionFrame.Parent = screenGui
	
	-- Completion Title
	local completionTitle = Instance.new("TextLabel")
	completionTitle.Name = "Title"
	completionTitle.Size = UDim2.new(1, 0, 0, 60)
	completionTitle.BackgroundTransparency = 1
	completionTitle.Text = "🎉 COURSE COMPLETED! 🎉"
	completionTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
	completionTitle.TextSize = 24
	completionTitle.Font = Enum.Font.GothamBold
	completionTitle.Parent = completionFrame
	
	-- Completion Time
	local completionTime = Instance.new("TextLabel")
	completionTime.Name = "TimeLabel"
	completionTime.Size = UDim2.new(1, 0, 0, 40)
	completionTime.Position = UDim2.new(0, 0, 0, 70)
	completionTime.BackgroundTransparency = 1
	completionTime.Text = "Time: 0.00s"
	completionTime.TextColor3 = Color3.fromRGB(255, 255, 255)
	completionTime.TextSize = 20
	completionTime.Font = Enum.Font.Gotham
	completionTime.Parent = completionFrame
	
	-- Reset Button
	local resetButton = Instance.new("TextButton")
	resetButton.Name = "ResetButton"
	resetButton.Size = UDim2.new(0, 150, 0, 40)
	resetButton.Position = UDim2.new(0.5, -75, 1, -50)
	resetButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	resetButton.Text = "Play Again"
	resetButton.TextColor3 = Color3.fromRGB(0, 0, 0)
	resetButton.TextSize = 18
	resetButton.Font = Enum.Font.GothamBold
	resetButton.Parent = completionFrame
	
	resetButton.MouseButton1Click:Connect(function()
		player.Character:BreakJoints()
		completionFrame.Visible = false
	end)
end

function ClientUI:SetupEventListeners()
	-- Timer updates
	RemoteEvents.TimerUpdate.OnClientEvent:Connect(function(time)
		self:UpdateTimer(time)
	end)
	
	-- Stage updates
	RemoteEvents.StageUpdate.OnClientEvent:Connect(function(stage, totalStages)
		self:UpdateStage(stage, totalStages)
	end)
	
	-- Leaderboard updates
	RemoteEvents.LeaderboardUpdate.OnClientEvent:Connect(function(leaderboardData)
		self:UpdateLeaderboard(leaderboardData)
	end)
	
	-- Course completion
	RemoteEvents.CourseCompleted.OnClientEvent:Connect(function(completionTime)
		self:ShowCompletion(completionTime)
	end)
	
	-- Checkpoint reached
	RemoteEvents.CheckpointReached.OnClientEvent:Connect(function(stage)
		self:ShowCheckpointNotification(stage)
	end)
end

function ClientUI:UpdateTimer(time)
	timerLabel.Text = string.format("Time: %.2f", time)
end

function ClientUI:UpdateStage(stage, totalStages)
	stageLabel.Text = string.format("Stage: %d/%d", stage, totalStages or Constants.TOTAL_STAGES)
	
	-- Update stage name if available
	local stageName = Constants.STAGE_NAMES[stage - 1]
	if stageName then
		stageLabel.Text = stageLabel.Text .. "\n" .. stageName
	end
end

function ClientUI:UpdateLeaderboard(leaderboardData)
	local scrollFrame = leaderboardFrame:FindFirstChild("ScrollingFrame")
	if not scrollFrame then return end
	
	-- Clear existing entries
	for _, child in pairs(scrollFrame:GetChildren()) do
		if child:IsA("Frame") then
			child:Destroy()
		end
	end
	
	-- Add new entries
	for rank, data in ipairs(leaderboardData) do
		local entryFrame = Instance.new("Frame")
		entryFrame.Name = "Entry" .. rank
		entryFrame.Size = UDim2.new(1, -10, 0, 30)
		entryFrame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
		entryFrame.BorderSizePixel = 0
		entryFrame.LayoutOrder = rank
		entryFrame.Parent = scrollFrame
		
		-- Rank
		local rankLabel = Instance.new("TextLabel")
		rankLabel.Size = UDim2.new(0, 30, 1, 0)
		rankLabel.BackgroundTransparency = 1
		rankLabel.Text = rank .. "."
		rankLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		rankLabel.TextSize = 16
		rankLabel.Font = Enum.Font.GothamBold
		rankLabel.Parent = entryFrame
		
		-- Player Name
		local nameLabel = Instance.new("TextLabel")
		nameLabel.Size = UDim2.new(0.6, -35, 1, 0)
		nameLabel.Position = UDim2.new(0, 35, 0, 0)
		nameLabel.BackgroundTransparency = 1
		nameLabel.Text = data.Name
		nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		nameLabel.TextSize = 14
		nameLabel.Font = Enum.Font.Gotham
		nameLabel.TextXAlignment = Enum.TextXAlignment.Left
		nameLabel.Parent = entryFrame
		
		-- Time
		local timeLabel = Instance.new("TextLabel")
		timeLabel.Size = UDim2.new(0.4, 0, 1, 0)
		timeLabel.Position = UDim2.new(0.6, 0, 0, 0)
		timeLabel.BackgroundTransparency = 1
		timeLabel.Text = string.format("%.2fs", data.Time)
		timeLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
		timeLabel.TextSize = 14
		timeLabel.Font = Enum.Font.GothamBold
		timeLabel.TextXAlignment = Enum.TextXAlignment.Right
		timeLabel.Parent = entryFrame
	end
	
	-- Update canvas size
	scrollFrame.CanvasSize = UDim2.new(0, 0, 0, #leaderboardData * 35)
end

function ClientUI:ShowCompletion(completionTime)
	completionFrame.Visible = true
	local timeLabel = completionFrame:FindFirstChild("TimeLabel")
	if timeLabel then
		timeLabel.Text = string.format("Your Time: %.2fs", completionTime)
	end
end

function ClientUI:ShowCheckpointNotification(stage)
	-- Create temporary notification
	local notification = Instance.new("TextLabel")
	notification.Size = UDim2.new(0, 300, 0, 50)
	notification.Position = UDim2.new(0.5, -150, 0.3, 0)
	notification.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
	notification.BackgroundTransparency = 0.3
	notification.BorderSizePixel = 0
	notification.Text = "✓ Checkpoint " .. stage .. " Reached!"
	notification.TextColor3 = Color3.fromRGB(255, 255, 255)
	notification.TextSize = 20
	notification.Font = Enum.Font.GothamBold
	notification.Parent = screenGui
	
	-- Fade out and remove
	wait(2)
	for i = 1, 10 do
		notification.BackgroundTransparency = notification.BackgroundTransparency + 0.07
		notification.TextTransparency = notification.TextTransparency + 0.1
		wait(0.05)
	end
	notification:Destroy()
end

-- Initialize UI
ClientUI:Initialize()

return ClientUI
