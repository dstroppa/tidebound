-- PlaceSetup.server.luau
-- Runs once on game start before Knit initializes.
-- Configures the world for the player's first experience.

local Lighting = game:GetService("Lighting")
local Terrain = workspace:WaitForChild("Terrain")

-- Enable Future Lighting Phase 3 (table stakes for new Roblox games)
Lighting.Technology = Enum.Technology.Future
Lighting.ClockTime = 14  -- Golden hour (2 PM)
Lighting.Brightness = 3
Lighting.Ambient = Color3.fromRGB(255, 236, 210)  -- Warm gold ambient
Lighting.OutdoorAmbient = Color3.fromRGB(135, 206, 235)  -- Sky blue

-- Shadow configuration
Lighting.ShadowSoftness = 0.4
Lighting.GlobalShadows = true

-- Post-processing defaults
if Lighting:FindFirstChild("Bloom") then
	Lighting.Bloom.Intensity = 0.3
	Lighting.Bloom.Threshold = 0.9
end
if Lighting:FindFirstChild("SunRays") then
	Lighting.SunRays.Intensity = 0.2
end

-- Coral Shallows default water (tutorial biome per GDD §7.2)
Terrain.WaterColor = Color3.fromHex("4ECDC4")
Terrain.WaterReflectance = 0.4
Terrain.WaterTransparency = 0.1
Terrain.WaterWaveSize = 0.3
Terrain.WaterWaveSpeed = 12

-- Atmospheric fog defaults
Lighting.FogColor = Color3.fromRGB(135, 206, 235)
Lighting.FogStart = 500
Lighting.FogEnd = 5000

print("[PlaceSetup] World configured: Future lighting, Coral Shallows defaults")
