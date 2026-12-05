local WindUI = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/IsnowDev7/Nnd/26bdfa7fe8825c9de462171f8c995ad7bbaec5ae/WindUI.lua"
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

Window:AddUserPanel({
    ShowProfile = true,
    ShowName = true,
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
    Flag = "Speed",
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
    Flag = "Volume",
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
    Flag = "AutoFarm",
    Value = false,
    Callback = function(state)
        print("Auto farm:", state)
    end,
})

Features:Dropdown({
    Title = "Pet",
    Desc = "Pick your pet",
    Flag = "SelectedPet",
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

Window:AddSettingsTab()

Window:SelectTab(1)
