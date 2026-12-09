-- WindUI exact-component compatibility example
-- Every component used below exists in the published WindUI element registry.

local LIB_URL = "https://raw.githubusercontent.com/IsnowDev7/Nnd/1a72a1e78496d9435ba142cb20ceb076bd7b21f3/WindUI.lua"
local WindUI = loadstring(game:HttpGet(LIB_URL))()

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local IMAGE_ID = "rbxassetid://112634880544308"
local Notify = function(title, content, icon)
    WindUI:Notify({
        Title = title,
        Content = content,
        Icon = icon,
        Duration = 3,
    })
end

local Window = WindUI:CreateWindow({
    Title = "WindUI Exact Components",
    Icon = "layers",
    Author = "by IsnowDev7",
    Folder = "WindUIExactDemo",
    Size = UDim2.fromOffset(580, 460),
    NewElements = true,
    BlurBackground = true,
    BlurBackgroundSize = 18,
    Topbar = {
        Height = 44,
        ButtonsType = "Mac",
    },
})

Window:EditOpenButton({
    Title = "WindUI",
    Icon = "layers",
    CornerRadius = UDim.new(1, 0),
    StrokeThickness = 1,
    OnlyMobile = false,
    Enabled = true,
    Draggable = true,
})

Window:OnOpen(function()
    print("Window opened")
end)

Window:OnClose(function()
    print("Window closed")
end)

Window:Tag({
    Title = "Exact API",
    Icon = "check",
    Color = Color3.fromHex("#43a047"),
    Radius = 999,
})

Window:CreateTopbarButton("Notify", "bell", function()
    Notify("WindUI", "The exact component demo is running.", "check")
end, 990, false, Color3.fromHex("#ff3030"), 18)

local shortcut = Window:BindShortcut(Enum.KeyCode.K, function()
    Notify("Shortcut", "Ctrl + K pressed.", "keyboard")
end, {
    Ctrl = true,
    EnabledWhenClosed = true,
    Description = "Demo shortcut",
})

local Main = Window:Tab({
    Title = "Main",
    Icon = "house",
})

local Controls = Main:Section({
    Title = "Controls",
    Icon = "sliders-horizontal",
    Opened = true,
    Box = true,
    BoxBorder = true,
})

Controls:Paragraph({
    Title = "loc:WELCOME",
    Desc = "Paragraph supports buttons, images, thumbnails, and tags.",
    Image = "info",
    ImageSize = 30,
    Color = "Blue",
    Buttons = {
        { Title = "Docs", Icon = "book-open", Variant = "Primary", Callback = function() Notify("Paragraph", "Docs clicked.", "book-open") end },
        { Title = "Close", Icon = "x", Variant = "White", Callback = function() Notify("Paragraph", "Close clicked.", "x") end },
        { Title = "More", Icon = "ellipsis", Variant = "Secondary", Callback = function() Notify("Paragraph", "More clicked.", "ellipsis") end },
    },
})

Controls:Paragraph({
    Title = "Paragraph with tags",
    Desc = "Text-only paragraph with tags.",
    Tags = {
        { Title = "Info", Icon = "info", Color = Color3.fromHex("#039be5") },
        { Title = "Border", Border = true },
    },
})

Controls:Paragraph({
    Title = "Paragraph with thumbnail",
    Desc = "Thumbnail displayed above the content.",
    Thumbnail = IMAGE_ID,
    ThumbnailSize = 100,
    Locked = false,
})

Controls:Button({
    Title = "Test button",
    Desc = "Runs a notification callback.",
    Icon = "bell",
    Callback = function()
        Notify("Button", "Button callback executed.", "check")
    end,
})

local enabled = Controls:Toggle({
    Title = "Enable feature",
    Desc = "A standard WindUI toggle.",
    Icon = "power",
    Value = false,
    Flag = "enabled",
    Callback = function(value)
        print("Enabled:", value)
    end,
})

local speed = Controls:Slider({
    Title = "Speed",
    Desc = "Slider with the tooltip extension.",
    Flag = "speed",
    Step = 1,
    IsTooltip = true,
    Value = {
        Min = 16,
        Max = 100,
        Default = 50,
    },
    Callback = function(value)
        print("Speed:", value)
    end,
})

Controls:ProgressBar({
    Title = "Progress",
    Desc = "ProgressBar is the supported progress element.",
    Value = {
        Min = 0,
        Max = 100,
        Default = 65,
    },
    DisplayMode = "Percent",
})

Controls:Input({
    Title = "Player name",
    Desc = "Text input.",
    Placeholder = "Enter a name...",
    Value = LocalPlayer and LocalPlayer.Name or "Player",
    Callback = function(value)
        print("Input:", value)
    end,
})

Controls:Keybind({
    Title = "Feature key",
    Desc = "A configurable keybind.",
    Value = Enum.KeyCode.B,
    Callback = function(value)
        print("Keybind:", value)
    end,
})

local ChoiceTab = Window:Tab({
    Title = "Choices",
    Icon = "list-checks",
})

local Choices = ChoiceTab:Section({
    Title = "Selection",
    Icon = "list",
    Opened = true,
    Box = true,
    BoxBorder = true,
})

Choices:Dropdown({
    Title = "Fruit",
    Desc = "Dropdown with simple string values.",
    Values = { "Apple", "Banana", "Cherry" },
    Value = "Apple",
    Callback = function(value)
        print("Fruit:", type(value) == "table" and value.Title or value)
    end,
})

Choices:Dropdown({
    Title = "Pet",
    Desc = "Dropdown values may also be configured records.",
    Values = {
        { Title = "Dog", Desc = "Loyal friend", Icon = "dog" },
        { Title = "Cat", Desc = "Quiet one", Icon = "cat" },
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

Choices:Colorpicker({
    Title = "Accent color",
    Desc = "Colorpicker with transparency support.",
    Default = Color3.fromHex("#7c4dff"),
    Transparency = 0,
    Callback = function(color, alpha)
        print("Color:", color, alpha)
    end,
})

Choices:Code({
    Title = "Code",
    Code = "print('WindUI exact component demo')",
    CanCopied = true,
})

Choices:Image({
    Title = "Image",
    Image = "rbxassetid://112634880544308",
    Height = 120,
})

local LayoutTab = Window:Tab({
    Title = "Layout",
    Icon = "layout-grid",
})

local Layout = LayoutTab:Section({
    Title = "Layout elements",
    Icon = "columns-2",
    Opened = true,
    Box = true,
    BoxBorder = true,
})

Layout:Divider()
Layout:Space()

local group = Layout:Group({})
group:Button({
    Title = "Group button",
    Callback = function()
        Notify("Group", "Group button clicked.", "mouse-pointer-click")
    end,
})
group:Toggle({
    Title = "Group toggle",
    Value = false,
    Callback = function(value)
        print("Group toggle:", value)
    end,
})

local horizontal = Layout:HStack({ AutoSpace = true })
horizontal:Button({ Title = "Left", Callback = function() print("Left") end })
horizontal:Button({ Title = "Right", Callback = function() print("Right") end })

local vertical = Layout:VStack({})
vertical:Button({ Title = "Top", Callback = function() print("Top") end })
vertical:Toggle({ Title = "Middle", Value = false })
vertical:Slider({
    Title = "Bottom",
    Value = { Min = 0, Max = 10, Default = 5 },
    IsTooltip = true,
})

local viewportObject = Instance.new("Part")
viewportObject.Anchored = true
viewportObject.Size = Vector3.new(4, 4, 4)
viewportObject.Color = Color3.fromHex("#7c4dff")

Layout:Viewport({
    Title = "Viewport",
    Object = viewportObject,
    Interactive = false,
    Height = 180,
})

local System = Window:Tab({
    Title = "System",
    Icon = "settings",
})

local SystemSection = System:Section({
    Title = "Window",
    Icon = "settings-2",
    Opened = true,
    Box = true,
    BoxBorder = true,
})

SystemSection:Button({
    Title = "Open window",
    Icon = "panel-top-open",
    Callback = function()
        Window:Open()
    end,
})

SystemSection:Button({
    Title = "Disconnect shortcut",
    Icon = "keyboard-off",
    Callback = function()
        if shortcut then
            shortcut:Disconnect()
            shortcut = nil
            Notify("Shortcut", "Ctrl + K disconnected.", "keyboard-off")
        end
    end,
})

SystemSection:Button({
    Title = "Destroy window",
    Icon = "trash-2",
    Callback = function()
        Window:Destroy()
    end,
})

Window:AddSettingsTab()
Window:SelectTab(1)
