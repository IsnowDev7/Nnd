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

local CashSection = MainTab:AddSection("Statistics")

local graph = CashSection:AddGraph({
    Title = "Cash",
    Source = function()
        local player = game:GetService("Players").LocalPlayer
        local leaderstats = player and player:FindFirstChild("leaderstats")
        local cash = leaderstats and leaderstats:FindFirstChild("Cash")
        return cash and cash.Value or 0
    end,
})

-- The graph also accepts manual numeric samples when needed.
-- graph:Push(100)

local OtherTab = Window:AddTab({
    Title = "Other",
    Icon = "activity",
})

local OtherSection = OtherTab:AddSection("Live Values")
OtherSection:AddGraph({
    Title = "Players",
    Source = function()
        return #game:GetService("Players"):GetPlayers()
    end,
})

Window:AddSettingsTab()
