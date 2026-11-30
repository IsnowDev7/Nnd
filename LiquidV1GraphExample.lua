local LiquidGlass = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/IsnowDev7/Nnd/787fa5a/LiquidV1.lua"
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
        local RunService = game:GetService("RunService")
        local frameCount = 0
        local elapsed = 0
        local currentFPS = 60

        RunService.RenderStepped:Connect(function(deltaTime)
            frameCount += 1
            elapsed += deltaTime

            if elapsed >= 0.25 then
                currentFPS = math.clamp(math.floor(frameCount / elapsed + 0.5), 1, 240)
                frameCount = 0
                elapsed = 0
            end
        end)

        local Window = LiquidGlass:CreateWindow({
            Title = "FPS Performance",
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

        local StatsSection = Stats:AddSection("FPS")

        StatsSection:AddGraph({
            Title = "FPS",
            Source = function()
                return currentFPS
            end,
            Interval = 0.5,
        })

        Window:AddSettingsTab()
    end,
})
