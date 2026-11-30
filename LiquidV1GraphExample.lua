local LiquidGlass = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/IsnowDev7/Nnd/main/LiquidV1.lua"
))()

local Window = LiquidGlass:CreateWindow({
    Title = "Graph Example",
    Theme = "Darkest",
    Navigation = "TabBar",
    Resizable = false,
    TabBar = {
        Position = "Bottom",
        Screen = true,
        Labels = false,
    },
})

local MainTab = Window:AddTab({
    Title = "Main",
    Icon = "home",
})

local Sec = MainTab:AddSection("Statistics")

local graph = Sec:AddGraph({
    Title = "Cash",
    Source = function()
        return game:GetService("Players").LocalPlayer.leaderstats.Cash.Value
    end,
})

-- The graph also accepts manual numeric samples when needed.
-- graph:Push(100)

local OtherTab = Window:AddTab({
    Title = "Other",
    Icon = "activity",
})

local OtherSec = OtherTab:AddSection("Live Values")
OtherSec:AddGraph({
    Title = "Players",
    Source = function()
        return #game:GetService("Players"):GetPlayers()
    end,
})

Window:AddSettingsTab()
