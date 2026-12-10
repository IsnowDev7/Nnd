local WindUI = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/IsnowDev7/Nnd/3b81cbc84d196665acbae263881512c5bd816264/WindUI.lua"
))()

local Window = WindUI:CreateWindow({
    Title = "My Hub",
    Icon = "book-open",
    Author = "by you",
    Folder = "MyHub",
    Size = UDim2.fromOffset(580, 460),
    IconOnly = true, -- sidebar shows only icons and is 50px wide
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

local Main = Window:Tab({ Title = "Main", Icon = "key" })
Window.Topbar:Button({
    Name = "Sidebar",
    Icon = "panel-left-close",
    LayoutOrder = 1,
    Callback = function()
        Window:ToggleSidebar()
    end,
})

local Settings = Window:AddSettingsTab()

Window.Topbar:Button({
    Name = "Theme",
    Icon = "palette",
    LayoutOrder = 2,
    Callback = function()
        Window:SelectTab(2)
    end,
})

local Features = Main:Section({
    Title = "Features",
    Box = true,
    BoxBorder = true,
})

Features:Paragraph({
    Title = "Sidebar",
    Desc = "Tap the arrow on the sidebar edge to slide it away. Tap again to bring it back.",
})

Features:Slider({
    Title = "Speed",
    Desc = "Walk speed",
    Step = 1,
    Value = { Min = 16, Max = 100, Default = 50 },
    Callback = function(value)
        print("Speed:", value)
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
        { Title = "Dog", Desc = "Loyal friend", Icon = "dog" },
        { Title = "Cat", Desc = "Quiet one", Icon = "cat" },
    },
    Value = { Title = "Dog", Desc = "Loyal friend", Icon = "dog" },
    Callback = function(value)
        print("Pet:", type(value) == "table" and value.Title or value)
    end,
})

Settings:Section({ Title = "General" }):Button({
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

Window:SelectTab(1)
