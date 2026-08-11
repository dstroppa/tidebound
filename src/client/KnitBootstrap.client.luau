local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Knit = require(ReplicatedStorage.Packages.Knit)
local Controllers = script.Parent.controllers
-- Controllers in the folder are registered automatically by Knit.AddControllers:
-- CatchController (fishing) and EnvironmentController (time/weather → HUD).
Knit.AddControllers(Controllers)
local HUDOverlay = require(script.Parent.ui.HUDOverlay)
local FishDexUI = require(script.Parent.ui.FishDexUI)
local AquariumUI = require(script.Parent.ui.AquariumUI)
local ShopUI = require(script.Parent.ui.ShopUI)
HUDOverlay.Init(); FishDexUI.Init(); AquariumUI.Init(); ShopUI.Init()

-- The HUD ScreenGui is built hidden (Enabled=false); make it visible so the
-- minimap, quick access and fishing toggle actually appear in-game.
HUDOverlay.Show()

-- After UI init, wire callbacks
HUDOverlay.SetOnOpenDex(function() FishDexUI.Open() end)
HUDOverlay.SetOnOpenAquarium(function() AquariumUI.Open() end)
HUDOverlay.SetOnOpenShop(function() ShopUI.Open() end)

-- Fishing toggle (bottom-center "GO FISHING" button) is the MVP's only entry
-- point into the catch loop. It toggles the rod equipped / stowed states.
HUDOverlay.SetOnToggleFishing(function()
    local CatchController = Knit.GetController("CatchController")
    if not CatchController then return end
    if CatchController:IsFishing() then
        CatchController:StopFishing()
        HUDOverlay.SetMode("exploration")
    else
        HUDOverlay.SetMode("fishing")
        HUDOverlay.SetRod("Bamboo Rod")
        HUDOverlay.SetBait("Basic Bait", -1)
        CatchController:StartFishing()
    end
end)

-- Opening the Fish-Dex restores the HUD if a cast/fight had faded it out.
FishDexUI.SetOnOpen(function() HUDOverlay.SetFishingActive(false) end)

-- Wire FishDexUI to receive catch data
-- (CatchController will call this)
_G.OnCatchResult = function(speciesId, weightKg, shiny)
    FishDexUI.RecordCatch(speciesId, weightKg, shiny)
end

-- Wire HUD fishing state
-- (CatchController will call this)
_G.SetFishingActive = function(active)
    HUDOverlay.SetFishingActive(active)
end

Knit.Start():catch(warn)
