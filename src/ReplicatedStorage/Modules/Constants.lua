-- Constants.lua
-- Game-wide constants and configuration

local Constants = {}

-- Stage Configuration
Constants.TOTAL_STAGES = 4
Constants.STAGE_NAMES = {
	[1] = "Classic Course",
	[2] = "Ice Valley",
	[3] = "Lava Cavern",
	[4] = "Space Station"
}

-- Theme Properties
Constants.THEMES = {
	ICE = {
		Friction = 0.1,
		Color = Color3.fromRGB(173, 216, 230),
		Material = Enum.Material.Ice
	},
	LAVA = {
		Damage = 100,
		Color = Color3.fromRGB(255, 69, 0),
		Material = Enum.Material.Neon
	},
	SPACE = {
		Gravity = 50,
		Color = Color3.fromRGB(25, 25, 112),
		Material = Enum.Material.ForceField
	},
	CLASSIC = {
		Color = Color3.fromRGB(163, 162, 165),
		Material = Enum.Material.Plastic
	}
}

-- Checkpoint Settings
Constants.CHECKPOINT_COLOR_INACTIVE = Color3.fromRGB(255, 0, 0)
Constants.CHECKPOINT_COLOR_ACTIVE = Color3.fromRGB(0, 255, 0)
Constants.CHECKPOINT_TRANSPARENCY = 0.5

-- Leaderboard Settings
Constants.LEADERBOARD_MAX_ENTRIES = 10
Constants.DATASTORE_NAME = "ObbyLeaderboard_v1"

-- Timer Settings
Constants.TIMER_UPDATE_INTERVAL = 0.1

-- Respawn Settings
Constants.RESPAWN_DELAY = 2

return Constants
