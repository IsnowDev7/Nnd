local HttpService = game:GetService("HttpService")

local WindUI = loadstring(game:HttpGet("https://raw.githubusercontent.com/IsnowDev7/Nnd/main/WindUI.lua"))()

---------------------------------------------------------------
-- 1) Key system. The hub opens only after a valid key.
---------------------------------------------------------------
WindUI:KeySystem({
	Mode = "Custom",                      -- or "Junkie" with Service / Identifier / ScriptId
	Keys = { "FREE-1234", "VIP-5678" },   -- or use Validate = function(key) ... end
	Title = "My Hub",
	Subtitle = "key system",
	Description = "Enter your key to unlock the hub. Get a key from our Discord.",
	Icon = "book-open",
	Image = "rbxassetid://PUT_IMAGE_ID",  -- optional, big panel on the left
	GetKeyLink = "https://discord.gg/yourserver",
	Remember = true,
	OnVerified = function(result, key)
		startHub()
	end,
})

---------------------------------------------------------------
-- 2) Hub
---------------------------------------------------------------
function startHub()
	local Window = WindUI:CreateWindow({
		Title = "My Hub",
		Icon = "book-open",
		Author = "by you",
		Folder = "MyHub",
		Size = UDim2.fromOffset(580, 460),
	})

	-- Open button: thin light stroke, solid black pill
	-- Add Color = ColorSequence.new(...) for a gradient stroke instead.
	Window:EditOpenButton({
		Title = "WindUI",
		Icon = "book-open",
		CornerRadius = UDim.new(1, 0),
		StrokeThickness = 1,
		OnlyMobile = false,
		Enabled = true,
		Draggable = true,
	})

	-- Close button: the Close Window dialog appears first.
	-- Set IgnoreAlerts = true in CreateWindow to skip it.
	Window:OnClose(function()
		print("Window closed")
	end)

	local Main = Window:Tab({ Title = "Main", Icon = "home" })
	local Features = Main:Section({ Title = "Features" })
	local Actions = Main:Section({ Title = "Actions" })

	---------------------------------------------------------------
	-- Dropdown: name, description, icon, remembered choice
	---------------------------------------------------------------
	local SAVE = "MyHub/pet.json"
	local petOptions = {
		{ Title = "Dog", Desc = "Loyal friend", Icon = "dog" },
		{ Title = "Cat", Desc = "Quiet one", Icon = "cat" },
		{ Title = "Fox", Desc = "Fast and clever", Icon = "rbxassetid://PUT_ICON_ID" },
		{ Title = "Game icon", Desc = "Fetched from this game", Icon = "rbxthumb://type=GameIcon&id=" .. tostring(game.GameId) .. "&w=150&h=150" },
	}

	local function findPet(title)
		for _, option in ipairs(petOptions) do
			if option.Title == title then
				return option
			end
		end
	end

	local savedTitle
	pcall(function()
		if isfile and isfile(SAVE) then
			savedTitle = HttpService:JSONDecode(readfile(SAVE)).value
		end
	end)

	Features:Dropdown({
		Title = "Pet",
		Desc = "Pick your pet",
		Values = petOptions,
		Value = findPet(savedTitle) or petOptions[1],
		Callback = function(value)
			local title = type(value) == "table" and value.Title or value
			if writefile then
				pcall(writefile, SAVE, HttpService:JSONEncode({ value = title }))
			end
			WindUI:Notify({ Title = "Pet", Content = "Selected " .. tostring(title), Icon = "check", Duration = 2 })
		end,
	})

	---------------------------------------------------------------
	-- Input with an icon
	---------------------------------------------------------------
	Features:Input({
		Title = "Username",
		Desc = "Who should we greet?",
		Placeholder = "Type a name...",
		InputIcon = "user",
		Callback = function(text)
			print("Name:", text)
		end,
	})

	---------------------------------------------------------------
	-- Slider with the value shown
	---------------------------------------------------------------
	Features:Slider({
		Title = "Speed",
		Desc = "Walk speed",
		Step = 1,
		Value = { Min = 16, Max = 100, Default = 50 },
		Callback = function(value)
			print("Speed:", value)
		end,
	})

	---------------------------------------------------------------
	-- Toggle
	---------------------------------------------------------------
	Features:Toggle({
		Title = "Auto Farm",
		Desc = "Turns the farm on or off",
		Value = false,
		Callback = function(state)
			print("Auto farm:", state)
		end,
	})

	---------------------------------------------------------------
	-- Buttons
	---------------------------------------------------------------
	Actions:Button({
		Title = "Say hello",
		Desc = "Shows a notification",
		Icon = "bell",
		Callback = function()
			WindUI:Notify({ Title = "Hello", Content = "It works!", Icon = "check", Duration = 3 })
		end,
	})

	Actions:Button({
		Title = "Copy Job ID",
		Desc = "Copies this server's Job ID",
		Icon = "copy",
		Callback = function()
			if setclipboard then
				setclipboard(game.JobId)
				WindUI:Notify({ Title = "Copied", Content = "Job ID copied.", Icon = "check", Duration = 2 })
			end
		end,
	})

	---------------------------------------------------------------
	-- Notification: colored icon and line, auto-closes after Duration,
	-- two buttons side by side (Secondary and Primary)
	---------------------------------------------------------------
	Actions:Button({
		Title = "Show notification",
		Desc = "Colored, with buttons",
		Icon = "bell-ring",
		Callback = function()
			WindUI:Notify({
				Title = "Notification",
				Content = "Lorem ipsum dolor sit amet, consectetur adipiscing elit.",
				Icon = "book-open",
				Color = Color3.fromRGB(88, 101, 242),
				Duration = 5,
				Buttons = {
					{ Title = "Undo", Variant = "Secondary" },
					{ Title = "OK", Variant = "Primary", Callback = function() print("ok pressed") end },
				},
			})
		end,
	})

	Window:SelectTab(1)
end