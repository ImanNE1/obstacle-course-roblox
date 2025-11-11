-- ClientController.lua
-- Main client-side controller
-- Place this in StarterPlayer > StarterPlayerScripts

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local RemoteEvents = require(ReplicatedStorage.RemoteEvents)
local Constants = require(ReplicatedStorage.Modules.Constants)

local player = Players.LocalPlayer
local ClientController = {}

function ClientController:Initialize()
	print("ClientController: Initializing for " .. player.Name)
	
	-- Setup character handling
	player.CharacterAdded:Connect(function(character)
		self:OnCharacterAdded(character)
	end)
	
	-- If character already exists
	if player.Character then
		self:OnCharacterAdded(player.Character)
	end
	
	print("ClientController: Initialized")
end

function ClientController:OnCharacterAdded(character)
	local humanoid = character:WaitForChild("Humanoid")
	
	-- Reset camera on spawn
	workspace.CurrentCamera.CameraSubject = humanoid
	
	-- Optional: Add custom character effects here
	self:SetupCharacterEffects(character)
end

function ClientController:SetupCharacterEffects(character)
	-- Add trail effect to character
	local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
	
	local trail = Instance.new("Trail")
	trail.Attachment0 = self:CreateAttachment(humanoidRootPart, Vector3.new(-0.5, 0, 0))
	trail.Attachment1 = self:CreateAttachment(humanoidRootPart, Vector3.new(0.5, 0, 0))
	trail.Color = ColorSequence.new(Color3.fromRGB(0, 170, 255))
	trail.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 0.5),
		NumberSequenceKeypoint.new(1, 1)
	})
	trail.Lifetime = 0.5
	trail.MinLength = 0
	trail.Parent = humanoidRootPart
end

function ClientController:CreateAttachment(parent, position)
	local attachment = Instance.new("Attachment")
	attachment.Position = position
	attachment.Parent = parent
	return attachment
end

-- Initialize controller
ClientController:Initialize()

return ClientController
