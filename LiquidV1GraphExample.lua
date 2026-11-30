local LiquidGlass = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/IsnowDev7/Nnd/725ff0977a978ce6c4fcf4be0cb04106c8e3e59f/LiquidV1.lua"
))()

LiquidGlass:CreateKeySystem({
    Title = "Premium Authentication",
    Subtitle = "Made By IsnowDev7",
    Description = "Enter your key to continue.",
    Icon = "key",
    Image = "https://i.imgur.com/kd65fBV.jpeg",
    Remember = true,

    Service = "Isnow Hub Key System V2-copy",
    Identifier = "1013791",
    Provider = "Isnow Key Workink",

    AutoReconnect = true,

    OnVerified = function(result, key)
        local Window = LiquidGlass:CreateWindow({
            Title = "Cash Statistics",
            Theme = "Darkest",
            Navigation = "TabBar",
            Resizable = false,
            Scale = 0.85,

            TabBar = {
                Position = "Bottom",
                Screen = true,
                Labels = false,
            },
        })

        local Stats = Window:AddTab({
            Title = "Stats",
            Icon = "activity",
        })

        local CashSection = Stats:AddSection("Cash")

        CashSection:AddGraph({
            Title = "Cash",
            Source = function()
                local player = game:GetService("Players").LocalPlayer
                local leaderstats = player and player:FindFirstChild("leaderstats")
                local cash = leaderstats and leaderstats:FindFirstChild("Cash")

                return cash and cash.Value or 0
            end,
            Interval = 0.5,
        })

        Window:AddSettingsTab()
    end,
})
