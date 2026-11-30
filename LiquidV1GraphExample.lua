local LiquidGlass = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/IsnowDev7/Nnd/main/LiquidV1.lua"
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

    -- Auto Load and Auto Reconnect
    AutoLoad = "loadstring(game:HttpGet('https://raw.githubusercontent.com/IsnowDev7/IsnowDev/refs/heads/main/obfuscated_script-1783849471583.lua.txt'))()",
    AutoReconnect = true,

    Logo = true,
    ChangelogTitle = "Changelog",
    ChangelogFirst = false,

    Changelog = {
        "# v1.2",
        "Added Auto Cut",
        "Fixed product panel",
        "# v1.1",
        "Added key system",
    },

    OnVerified = function(result, key)
        local Window = LiquidGlass:CreateWindow({
            Title = "Barber Empire",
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

        local Main = Window:AddTab({
            Title = "Main",
            Icon = "home",
        })

        local Sec = Main:AddSection("Auto Cut")

        Sec:AddToggle({
            Title = "Auto Cut",
            Flag = "AutoCut",
            Default = false,

            Callback = function(value)
                print("Auto Cut:", value)
            end,
        })

        local Stats = Window:AddTab({
            Title = "Stats",
            Icon = "activity",
        })

        local GraphSec = Stats:AddSection("Live Statistics")

        local CashGraph = GraphSec:AddGraph({
            Title = "Cash",
            Source = function()
                return game:GetService("Players").LocalPlayer.leaderstats.Cash.Value
            end,
            Interval = 0.5,
        })

        GraphSec:AddGraph({
            Title = "Eggs",
            Source = function()
                return game:GetService("Players").LocalPlayer.leaderstats.Eggs.Value
            end,
            Interval = 0.75,
        })

        -- Any numeric source is supported. Manual samples can be pushed too:
        -- CashGraph:Push(9480000000000000000)

        Window:AddSettingsTab()
    end,
})
