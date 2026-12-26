-- ZEC v2 Example Script
-- Reproduces the preview UI, plus a Settings tab showing the full v2 API.
-- Replace YOUR_USERNAME with your GitHub username before publishing.

local ZEC = loadstring(game:HttpGet("https://raw.githubusercontent.com/YOUR_USERNAME/ZEC/main/ZEC.lua"))()

local Window = ZEC:CreateWindow({
	Name = "ZEC",
	Logo = "ZEC",
	Subtitle = "DEEP ICE FISHING",
	Theme = "Dark",
	Size = Vector2.new(620, 440),
	ToggleKeybind = Enum.KeyCode.RightControl,
	ConfigFile = "ZEC_DeepIceFishing.json",
	AutoSave = true,
	-- IconLib = true, -- optional: loads lucide icons automatically
	-- KeySystem = true, -- optional: enables the key UI
	-- KeySettings = { Title = "ZEC", Key = { "ZEC-2026" }, FileName = "ZEC_Key" },
})

local Tab = Window:AddTab({ Name = "Farming", Icon = "farming" })

local LeftTraining = Tab:AddLeftGroupbox("Auto Training")
local LeftFish = Tab:AddLeftGroupbox("Auto Fish")
local RightProtection = Tab:AddRightGroupbox("Protection")
local RightAutobuy = Tab:AddRightGroupbox("Autobuy")

LeftTraining:AddToggle("AutoTraining", {
	Text = "Auto Training",
	Default = false,
	Callback = function(state)
		print("Auto Training:", state)
	end,
})

LeftTraining:AddToggle("Auto2xBoost", {
	Text = "Auto 2x Boost",
	Default = true,
	Callback = function(state)
		print("Auto 2x Boost:", state)
	end,
})

LeftTraining:AddSlider("BoostReaction", {
	Text = "Boost reaction (s)",
	Default = 0.1,
	Min = 0,
	Max = 2,
	Rounding = 1,
	Callback = function(value)
		print("Boost reaction:", value)
	end,
})

LeftTraining:AddSlider("MinGap", {
	Text = "Min gap...",
	Default = 1.5,
	Min = 0,
	Max = 5,
	Rounding = 1,
})

LeftTraining:AddSlider("ReenterDelay", {
	Text = "Re-enter delay (s)",
	Default = 1,
	Min = 0,
	Max = 10,
	Rounding = 0,
})

LeftTraining:AddButton({
	Text = "Status",
	Callback = function()
		Window:Notify({
			Title = "Status",
			Content = string.format("Training: %s · Boost: %s · Reaction: %ss",
				tostring(Window.Flags.AutoTraining),
				tostring(Window.Flags.Auto2xBoost),
				tostring(Window.Flags.BoostReaction)),
			Duration = 4,
			Icon = "info",
		})
	end,
})

LeftFish:AddToggle("AutoFish", {
	Text = "Auto Fish",
	Default = true,
	Callback = function(state)
		print("Auto Fish:", state)
	end,
})

LeftFish:AddDropdown("FishRarity", {
	Text = "Fish rarity / price",
	Values = { "Any", "Common", "Uncommon", "Rare", "Epic", "Legendary", "Best price" },
	Default = "Any",
	Search = true,
	Callback = function(value)
		print("Fish rarity / price:", value)
	end,
})

LeftFish:AddSlider("CastDelay", {
	Text = "Cast delay (s)",
	Default = 0.5,
	Min = 0,
	Max = 5,
	Rounding = 1,
})

RightProtection:AddToggle("UIStealth", {
	Text = "UI Stealth",
	Default = true,
	Tooltip = "Hides the hub from common screen detectors.",
})

RightProtection:AddToggle("HumanPacing", {
	Text = "Human pacing",
	Default = true,
	Tooltip = "Adds small delays between actions.",
})

RightProtection:AddButton({
	Text = "Unload",
	Callback = function()
		Window:Unload()
	end,
})

RightAutobuy:AddToggle("AutoBuy", {
	Text = "AutoBuy",
	Default = true,
})

RightAutobuy:AddToggle("BaseSlots", {
	Text = "Base slots",
	Default = true,
})

RightAutobuy:AddToggle("TrainingLevel", {
	Text = "Training level",
	Default = true,
})

RightAutobuy:AddSlider("KeepReserve", {
	Text = "Keep reserve (M $)",
	Default = 0,
	Min = 0,
	Max = 100,
	Rounding = 0,
})

RightAutobuy:AddButton({
	Text = "Status",
	Callback = function()
		Window:Notify({
			Title = "Status",
			Content = string.format("AutoBuy: %s · Reserve: %sM$",
				tostring(Window.Flags.AutoBuy),
				tostring(Window.Flags.KeepReserve)),
			Duration = 4,
		})
	end,
})

local Demo = Window:AddTab({ Name = "Demo", Icon = "settings" })
local DemoLeft = Demo:AddLeftGroupbox("Controls")
local DemoRight = Demo:AddRightGroupbox("Extras")

DemoLeft:AddParagraph({
	Title = "Full v2 element set",
	Content = "Searchable and multi-select dropdowns, keybinds, color pickers, tooltips, dialogs and labels.",
})

DemoLeft:AddDropdown("Targets", {
	Text = "Multi targets",
	Values = { "Fish", "Crates", "Bait", "Shards" },
	Default = { "Fish", "Bait" },
	Multi = true,
	Sorting = true,
})

DemoLeft:AddKeybind("PauseKey", {
	Text = "Pause key",
	Default = Enum.KeyCode.F6,
	Hold = false,
	Callback = function(key, pressed)
		print("Pause key pressed:", tostring(key), pressed)
	end,
})

DemoLeft:AddColorPicker("AccentPreview", {
	Text = "Marker colour",
	Default = Color3.fromRGB(217, 119, 87),
})

DemoLeft:AddInput("CustomNote", {
	Text = "Custom note",
	Default = "",
	Placeholder = "Type something and press Enter",
})

DemoRight:AddLabel("Rich text works: <font color='#D97757'>ZEC</font> v2.0.0", { RichText = true })
DemoRight:AddDivider()
DemoRight:AddButton({
	Text = "Confirm dialog",
	Callback = function()
		Window:Confirm("Example", "Do you want to continue?", function()
			Window:Notify({ Title = "ZEC", Content = "Confirmed!", Duration = 3 })
		end)
	end,
})
DemoRight:AddButton({
	Text = "Send notification",
	Callback = function()
		Window:Notify({ Title = "ZEC", Content = "Hello from ZEC v2.", Duration = 4, Icon = "zap" })
	end,
})

Window:AddSettingsTab()
Window:SelectTab(Tab)

Window:Notify({
	Title = "ZEC",
	Content = "Loaded v2. Right Control toggles the menu.",
	Duration = 4,
})
