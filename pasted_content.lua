local WindUI = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/IsnowDev7/Nnd/5ac1ccb96c1b2137318d5db94d9554db92c60144/WindUI.lua"
))()

local Window = WindUI:CreateWindow({
    Title = "My Hub",
    Icon = "book-open",
    Author = "by you",
    Folder = "MyHub",
    Size = UDim2.fromOffset(580, 460),
    Topbar = {
        Height = 44,
        ButtonsType = "Mac",
    },
    IconOnly = true,
    NewElements = true,
})

Window:EditOpenButton({
    Title = "WindUI",
    Icon = "book-open",
    CornerRadius = UDim.new(1, 0),
    StrokeThickness = 1,
    OnlyMobile = false,
    Enabled = true,
    Draggable = true,
})

Window:OnClose(function()
    print("Window closed")
end)

local Main = Window:Tab({
    Title = "Main",
    Icon = "key",
})

local Settings = Window:Tab({
    Title = "Settings",
    Icon = "settings",
})

local Features = Main:Section({
    Title = "Features",
    Box = true,
    BoxBorder = true,
})

Features:Paragraph({
    Title = "Glass section",
    Desc = "The box around this whole section is glass, with a light border.",
})

Features:Slider({
    Title = "Speed",
    Desc = "Walk speed",
    Step = 1,
    Value = {
        Min = 16,
        Max = 100,
        Default = 50,
    },
    Callback = function(value)
        print("Speed:", value)
    end,
})

Features:Slider({
    Title = "Volume",
    Step = 1,
    Value = {
        Min = 0,
        Max = 10,
        Default = 5,
    },
    Callback = function(value)
        print("Volume:", value)
    end,
})

Features:Toggle({
    Title = "Auto Farm",
    Desc = "Turns the farm on or off",
    Value = false,
    Callback = function(state)
        print("Auto farm:", state)
    end,
})

Features:Dropdown({
    Title = "Pet",
    Desc = "Pick your pet",
    Values = {
        {
            Title = "Dog",
            Desc = "Loyal friend",
            Icon = "dog",
        },
        {
            Title = "Cat",
            Desc = "Quiet one",
            Icon = "cat",
        },
    },
    Value = {
        Title = "Dog",
        Desc = "Loyal friend",
        Icon = "dog",
    },
    Callback = function(value)
        print("Pet:", type(value) == "table" and value.Title or value)
    end,
})

local Actions = Main:Section({
    Title = "Actions",
    Box = true,
    BoxBorder = true,
})

Actions:Button({
    Title = "Say hello",
    Desc = "Shows a notification",
    Icon = "bell",
    Callback = function()
        WindUI:Notify({
            Title = "Hello",
            Content = "It works!",
            Icon = "check",
            Duration = 3,
        })
    end,
})

Settings:Section({
    Title = "General",
}):Paragraph({
    Title = "About",
    Desc = "Settings section, no box.",
})

Window:SelectTab(1)
