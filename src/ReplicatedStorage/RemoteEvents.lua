-- RemoteEvents.lua
-- Creates and manages remote events for client-server communication

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local RemoteEvents = {}

-- Create folder for remote events
local remoteFolder = Instance.new("Folder")
remoteFolder.Name = "RemoteEvents"
remoteFolder.Parent = ReplicatedStorage

-- Timer Update Event
local timerUpdateEvent = Instance.new("RemoteEvent")
timerUpdateEvent.Name = "TimerUpdate"
timerUpdateEvent.Parent = remoteFolder

-- Stage Update Event
local stageUpdateEvent = Instance.new("RemoteEvent")
stageUpdateEvent.Name = "StageUpdate"
stageUpdateEvent.Parent = remoteFolder

-- Leaderboard Update Event
local leaderboardUpdateEvent = Instance.new("RemoteEvent")
leaderboardUpdateEvent.Name = "LeaderboardUpdate"
leaderboardUpdateEvent.Parent = remoteFolder

-- Completion Event
local completionEvent = Instance.new("RemoteEvent")
completionEvent.Name = "CourseCompleted"
completionEvent.Parent = remoteFolder

-- Checkpoint Reached Event
local checkpointEvent = Instance.new("RemoteEvent")
checkpointEvent.Name = "CheckpointReached"
checkpointEvent.Parent = remoteFolder

RemoteEvents.TimerUpdate = timerUpdateEvent
RemoteEvents.StageUpdate = stageUpdateEvent
RemoteEvents.LeaderboardUpdate = leaderboardUpdateEvent
RemoteEvents.CourseCompleted = completionEvent
RemoteEvents.CheckpointReached = checkpointEvent

return RemoteEvents
