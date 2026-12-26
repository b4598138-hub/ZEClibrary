-- ZEC Library v2.0.2
-- Full-featured Roblox Luau dashboard UI (Rayfield Gen2 / WindUI style).
-- Load: local ZEC = loadstring(game:HttpGet("https://raw.githubusercontent.com/YOUR_USER/ZEC/main/ZEC.lua"))()
local ZEC = {}
ZEC.Version = "2.0.2"
print("[ZEC] Library v" .. ZEC.Version .. " loaded")
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local Http = game:GetService("HttpService")
local RunS = game:GetService("RunService")
ZEC.Themes = {
	Dark = {
		Background = Color3.fromRGB(9, 9, 9), Card = Color3.fromRGB(16, 16, 16),
		CardBorder = Color3.fromRGB(32, 32, 32), Divider = Color3.fromRGB(28, 28, 28),
		Button = Color3.fromRGB(26, 26, 26), ButtonHover = Color3.fromRGB(38, 38, 38),
		TabActive = Color3.fromRGB(30, 30, 30),
		Track = Color3.fromRGB(38, 38, 38), ToggleOff = Color3.fromRGB(46, 46, 46),
		Text = Color3.fromRGB(234, 234, 234), Muted = Color3.fromRGB(118, 118, 118),
		Accent = Color3.fromRGB(245, 245, 245), OnText = Color3.fromRGB(15, 15, 15),
	},
	Midnight = {
		Background = Color3.fromRGB(10, 12, 18), Card = Color3.fromRGB(17, 20, 29),
		CardBorder = Color3.fromRGB(34, 40, 56), Divider = Color3.fromRGB(34, 40, 56),
		Button = Color3.fromRGB(30, 36, 50), ButtonHover = Color3.fromRGB(42, 50, 68),
		Track = Color3.fromRGB(48, 56, 74), ToggleOff = Color3.fromRGB(58, 66, 84),
		Text = Color3.fromRGB(236, 240, 250), Muted = Color3.fromRGB(125, 136, 160),
		Accent = Color3.fromRGB(91, 140, 255), OnText = Color3.fromRGB(10, 12, 18),
	},
	Crimson = {
		Background = Color3.fromRGB(14, 10, 11), Card = Color3.fromRGB(23, 17, 19),
		CardBorder = Color3.fromRGB(48, 34, 38), Divider = Color3.fromRGB(48, 34, 38),
		Button = Color3.fromRGB(40, 29, 33), ButtonHover = Color3.fromRGB(56, 39, 44),
		Track = Color3.fromRGB(60, 44, 48), ToggleOff = Color3.fromRGB(70, 52, 56),
		Text = Color3.fromRGB(245, 236, 238), Muted = Color3.fromRGB(150, 122, 130),
		Accent = Color3.fromRGB(255, 77, 77), OnText = Color3.fromRGB(18, 10, 12),
	},
	Emerald = {
		Background = Color3.fromRGB(9, 14, 12), Card = Color3.fromRGB(16, 23, 20),
		CardBorder = Color3.fromRGB(32, 48, 40), Divider = Color3.fromRGB(32, 48, 40),
		Button = Color3.fromRGB(28, 42, 35), ButtonHover = Color3.fromRGB(38, 56, 47),
		Track = Color3.fromRGB(45, 66, 55), ToggleOff = Color3.fromRGB(56, 78, 66),
		Text = Color3.fromRGB(234, 245, 238), Muted = Color3.fromRGB(118, 148, 130),
		Accent = Color3.fromRGB(61, 220, 151), OnText = Color3.fromRGB(8, 18, 13),
	},
	Amber = {
		Background = Color3.fromRGB(15, 12, 9), Card = Color3.fromRGB(24, 19, 14),
		CardBorder = Color3.fromRGB(50, 39, 27), Divider = Color3.fromRGB(50, 39, 27),
		Button = Color3.fromRGB(42, 33, 24), ButtonHover = Color3.fromRGB(58, 45, 32),
		Track = Color3.fromRGB(64, 50, 35), ToggleOff = Color3.fromRGB(76, 60, 42),
		Text = Color3.fromRGB(247, 240, 230), Muted = Color3.fromRGB(154, 132, 106),
		Accent = Color3.fromRGB(255, 176, 32), OnText = Color3.fromRGB(20, 13, 6),
	},
	Ocean = {
		Background = Color3.fromRGB(8, 13, 16), Card = Color3.fromRGB(14, 22, 27),
		CardBorder = Color3.fromRGB(30, 47, 56), Divider = Color3.fromRGB(30, 47, 56),
		Button = Color3.fromRGB(25, 39, 47), ButtonHover = Color3.fromRGB(36, 54, 64),
		Track = Color3.fromRGB(42, 63, 74), ToggleOff = Color3.fromRGB(54, 76, 88),
		Text = Color3.fromRGB(230, 244, 250), Muted = Color3.fromRGB(110, 145, 160),
		Accent = Color3.fromRGB(56, 200, 230), OnText = Color3.fromRGB(6, 16, 20),
	},
	Violet = {
		Background = Color3.fromRGB(12, 9, 17), Card = Color3.fromRGB(20, 15, 29),
		CardBorder = Color3.fromRGB(44, 33, 60), Divider = Color3.fromRGB(44, 33, 60),
		Button = Color3.fromRGB(35, 26, 50), ButtonHover = Color3.fromRGB(48, 36, 68),
		Track = Color3.fromRGB(56, 42, 78), ToggleOff = Color3.fromRGB(68, 52, 92),
		Text = Color3.fromRGB(242, 234, 252), Muted = Color3.fromRGB(144, 126, 168),
		Accent = Color3.fromRGB(168, 110, 255), OnText = Color3.fromRGB(14, 8, 22),
	},
	Light = {
		Background = Color3.fromRGB(244, 245, 247), Card = Color3.fromRGB(255, 255, 255),
		CardBorder = Color3.fromRGB(218, 221, 226), Divider = Color3.fromRGB(218, 221, 226),
		Button = Color3.fromRGB(232, 234, 238), ButtonHover = Color3.fromRGB(220, 223, 229),
		Track = Color3.fromRGB(210, 213, 218), ToggleOff = Color3.fromRGB(198, 202, 208),
		Text = Color3.fromRGB(28, 30, 34), Muted = Color3.fromRGB(110, 116, 126),
		Accent = Color3.fromRGB(28, 30, 34), OnText = Color3.fromRGB(255, 255, 255),
	},
}
ZEC.Icons = {
	farming = "▤", home = "⌂", settings = "⚙", combat = "⚔", player = "◉",
	world = "◎", visuals = "◈", rewards = "✦", shop = "▣", keys = "⚿",
	info = "ⓘ", warn = "⚠", search = "⌕", check = "✓", close = "✕",
	chevron = "▾", chevronLeft = "▸", plus = "+", minus = "−", lock = "⚿",
	zap = "⚡", shield = "⛨", target = "◎", eye = "◉", gift = "✦",
}
for name, glyph in pairs({
	sword = "⚔", crosshair = "◎", shield = "⛨", zap = "⚡", flame = "🔥",
	sparkles = "✦", star = "★", crown = "♛", gem = "◆", egg = "◉",
	paw = "◈", users = "☰", user = "◉", crown2 = "♕", gift = "✦",
	bell = "♢", clock = "◷", calendar = "▦", map = "▤", compass = "◎",
	home = "⌂", building = "▣", settings = "⚙", wrench = "⚒", hammer = "⚒",
	sliders = "≡", filter = "▽", search = "⌕", plus = "+", minus = "−",
	check = "✓", close = "✕", x = "✕", arrowRight = "▸", arrowLeft = "◂",
	arrowUp = "▴", arrowDown = "▾", chevron = "▾", chevronLeft = "▸",
	info = "ⓘ", alert = "⚠", warn = "⚠", error = "✖", lock = "⚿", unlock = "⚿",
	key = "⚿", eye = "◉", eyeOff = "◌", target = "◎", radar = "◎",
	activity = "∿", pulse = "∿", trending = "↗", power = "⏻", trash = "▤",
	save = "▣", folder = "▣", file = "▤", copy = "❐", clipboard = "▤",
	download = "↓", upload = "↑", share = "↗", link = "∞", mail = "✉",
	message = "💬", discord = "💬", globe = "◎", cloud = "☁", sun = "☀",
	moon = "☾", rain = "☂", cloudRain = "☂", snow = "❄", thermometer = "🌡",
	heart = "♥", skull = "☠", ghost = "👻", rocket = "🚀", plane = "✈",
	car = "▣", bike = "◉", boat = "⛵", anchor = "⚓", package = "▣",
	box = "▣", bag = "▣", cart = "▣", coin = "◉", dollar = "$", wallet = "▣",
	creditCard = "▤", percent = "%", chart = "▤", list = "☰", menu = "☰",
	book = "▤", bookOpen = "▤", scroll = "▤", tag = "⌖", bookmark = "⚑",
	flag = "⚑", pin = "⚑", bell2 = "♢", volume = "♪", music = "♪",
	image = "▣", camera = "◎", video = "▶", play = "▶", pause = "⏸",
	stop = "⏹", skip = "⏭", refresh = "↻", rotate = "↻", shuffle = "⤨",
	more = "⋯", dots = "⋯", grip = "⠿", maximize = "⛶", minimize = "▬",
	hide = "◌", show = "◉", debug = "⚙", code = "⟨⟩", terminal = ">_",
	bug = "🐞", flask = "⚗", atom = "◎", magnet = "∪", nuclear = "☢",
	firstAid = "✚", pill = "◊", syringe = "💉", bandage = "✚", drop = "◈",
	leaf = "❧", tree = "♣", sprout = "❧", flower = "✿", feather = "🪶",
	bird = "🕊", fish = "🐟", worm = "〜", bait = "⌁", hook = "⚓",
	farming = "▤", training = "⚡", boost = "⚡", autobuy = "▣", shop = "▣",
	rewards = "✦", quest = "⚑", daily = "☀", event = "✦", chest = "▣",
	crate = "▣", loot = "▣", pet = "◈", egg2 = "◉", nest = "◉",
	wing = "🪶", fly = "🕊", run = "➤", walk = "➤", jump = "↥",
	teleport = "⇄", portal = "◎", door = "▣", gate = "▣", key2 = "⚿",
	color = "◐", palette = "◐", brush = "🖌", paint = "◐",
}) do ZEC.Icons[name] = glyph end
ZEC.Windows = {}
ZEC.Events = {}
ZEC.Locales = {
	en = {
		Search = "Search...", SaveConfig = "Save config", LoadConfig = "Load config",
		DeleteConfig = "Delete config", CopyConfig = "Copy config", ImportConfig = "Import config",
		ResetDefaults = "Reset defaults", Unload = "Unload hub", Confirm = "Confirm",
		Cancel = "Cancel", PressKey = "Press a key...", BindKey = "Bind key",
		CopyFlag = "Copy flag", ResetElement = "Reset", Settings = "Settings",
		Appearance = "Appearance", Config = "Config", Window = "Window",
		Notifications = "Notifications", Debug = "Debug", KeySystem = "Key System",
	},
	fr = {
		Search = "Rechercher...", SaveConfig = "Sauvegarder", LoadConfig = "Charger",
		DeleteConfig = "Supprimer", CopyConfig = "Copier la config", ImportConfig = "Importer",
		ResetDefaults = "Valeurs par defaut", Unload = "Descharger", Confirm = "Confirmer",
		Cancel = "Annuler", PressKey = "Appuyez sur une touche...", BindKey = "Lier une touche",
		CopyFlag = "Copier le flag", ResetElement = "Reinitialiser", Settings = "Parametres",
		Appearance = "Apparence", Config = "Configuration", Window = "Fenetre",
		Notifications = "Notifications", Debug = "Debug", KeySystem = "Systeme de cle",
	},
}
ZEC.Locale = "en"
local function tr(key)
	local dict = ZEC.Locales[ZEC.Locale] or ZEC.Locales.en
	return dict[key] or ZEC.Locales.en[key] or key
end
ZEC.Utils = {}
function ZEC.Utils.FormatNumber(n)
	n = tonumber(n) or 0
	local abs = math.abs(n)
	for _, unit in ipairs({{1e15, "Qa"}, {1e12, "T"}, {1e9, "B"}, {1e6, "M"}, {1e3, "K"}}) do
		if abs >= unit[1] then return string.format("%.2f%s", n / unit[1], unit[2]) end
	end
	return tostring(math.floor(n + 0.5))
end
function ZEC.Utils.ToHex(c)
	if typeof(c) == "Color3" then return "#" .. c:ToHex():upper() end
	return "#FFFFFF"
end
function ZEC.Utils.FromHex(s)
	local ok, c = pcall(Color3.fromHex, tostring(s):gsub("#", ""))
	return ok and c or Color3.new(1, 1, 1)
end
function ZEC.Utils.Encode(flags)
	local out = {}
	for k, v in pairs(flags) do
		if typeof(v) == "EnumItem" then out[k] = "Enum:" .. tostring(v.EnumType.Name) .. "." .. v.Name
		elseif typeof(v) == "Color3" then out[k] = "Color3:" .. v:ToHex()
		else out[k] = v end
	end
	return Http:JSONEncode(out)
end
function ZEC.Utils.Decode(str)
	local t = Http:JSONDecode(str)
	if type(t) ~= "table" then return nil end
	for k, v in pairs(t) do
		if type(v) == "string" and v:find("^Enum:") then
			local en, it = v:sub(6):match("^(%w+)%.(%w+)$")
			if Enum[en] and Enum[en][it] then t[k] = Enum[en][it] end
		elseif type(v) == "string" and v:find("^Color3:") then
			t[k] = ZEC.Utils.FromHex(v:sub(8))
		end
	end
	return t
end
function ZEC:On(event, fn)
	ZEC.Events[event] = ZEC.Events[event] or {}
	ZEC.Events[event][#ZEC.Events[event] + 1] = fn
	return fn
end
function ZEC:Emit(event, ...)
	for _, fn in ipairs(ZEC.Events[event] or {}) do pcall(fn, ...) end
end
local DEFAULT_ICON_URL = "https://raw.githubusercontent.com/Footagesus/Icons/refs/heads/main/lucide/dist/Icons.lua"
local function hui()
	local ok, root = pcall(function() return gethui and gethui() end)
	if ok and root then return root end
	return game:GetService("CoreGui")
end
local function make(cls, props, parent)
	local o = Instance.new(cls)
	for k, v in pairs(props or {}) do
		pcall(function() o[k] = v end)
	end
	if parent then o.Parent = parent end
	return o
end
local function tw(o, t, props, style, dir)
	local anim = TS:Create(o, TweenInfo.new(t or 0.15, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props)
	anim:Play()
	return anim
end
local function parseArgs(a, b)
	if type(a) == "table" then
		return tostring(a.Flag or a.Name or a.Text or "ZEC_" .. math.random(1e7)), a
	end
	if type(b) == "table" then
		return tostring(a), b
	end
	return tostring(a), {}
end
local function roundTo(v, step)
	if not step or step <= 0 then return v end
	return math.floor(v / step + 0.5) * step
end
local function fmtNum(v, rounding, suffix)
	local s = rounding and rounding > 0 and string.format("%." .. math.min(rounding, 6) .. "f", v) or tostring(math.floor(v + 0.5))
	return suffix and (s .. tostring(suffix)) or s
end
local function cloneTheme(base, accent)
	local t = {}
	for k, v in pairs(base) do t[k] = v end
	if accent then t.Accent = accent end
	return t
end
local function resolveIcon(win, icon)
	if not icon then return nil, nil end
	if typeof(icon) == "string" and icon:find("^rbxasset") then return "image", icon end
	local name = tostring(icon):gsub("^lucide:", "")
	if win.IconTable and win.IconTable[name] then return "image", tostring(win.IconTable[name]) end
	local glyph = ZEC.Icons[name]
	if glyph then return "text", glyph end
	return "text", tostring(icon):sub(1, 2)
end
local Window = {}
Window.__index = Window
local Tab = {}
Tab.__index = Tab
local Section = {}
Section.__index = Section
local Element = {}
Element.__index = Element
function Element:Set(value, silent)
	if self.Type == "Slider" then
		value = math.clamp(tonumber(value) or self.Min, self.Min, self.Max)
		value = roundTo(value, self.Step)
	elseif self.Type == "Toggle" then
		value = value == true
	elseif self.Type == "Dropdown" then
		if self.Multi then
			if type(value) ~= "table" then value = { value } end
			local clean = {}
			for _, v in ipairs(value) do
				if table.find(self.Values, tostring(v)) and not table.find(clean, tostring(v)) then clean[#clean + 1] = tostring(v) end
			end
			value = clean
		else
			value = tostring(value)
		end
	elseif self.Type == "Input" then
		value = tostring(value)
	elseif self.Type == "ColorPicker" then
		if typeof(value) ~= "Color3" then
			local ok, c = pcall(Color3.fromHex, tostring(value):gsub("#", ""))
			if ok then value = c else return self end
		end
	end
	local old = self.Value
	self.Value = value
	self.Window.Flags[self.Flag] = value
	if self.Paint then pcall(self.Paint, value) end
	if not silent then
		if self.Callback then pcall(self.Callback, value) end
		self.Window:ScheduleSave()
		if self.Window.EventHandlers then self.Window:Emit("FlagChanged", self.Flag, value, old) end
		if ZEC.Events then ZEC:Emit("FlagChanged", self.Flag, value, old, self.Window) end
	end
	return self
end
function Element:Get()
	return self.Value
end
function Element:OnChanged(fn)
	self.Callback = fn
	return self
end
function Element:AddToolTip(text)
	return self.Window:AddToolTip(self.Root, text)
end
function Element:SetTooltip(text)
	return self:AddToolTip(text)
end
function Element:Disable(state)
	self.Disabled = state ~= false
	if self.Paint then pcall(self.Paint, self.Value) end
	if self.Hit then self.Hit.Active = not self.Disabled end
	return self
end
function Element:Enable()
	return self:Disable(false)
end
function Element:SetDefault(value)
	self.Default = value
	return self
end
function Element:Reset()
	return self:Set(self.Default ~= nil and self.Default or (self.Type == "Toggle" and false or (self.Type == "Slider" and self.Min or (self.Type == "Dropdown" and (self.Multi and {} or self.Values[1]) or ""))))
end
function Element:BindKey(cb)
	return self.Window:OpenKeybindPicker(self, cb)
end
function Element:SetVisible(visible)
	if self.Root then self.Root.Visible = visible == true end
	return self
end
function Element:SetText(text)
	if self.Label then self.Label.Text = tostring(text)
	elseif self.Root and self.Root:IsA("TextLabel") then self.Root.Text = tostring(text) end
	return self
end
function Element:Destroy()
	for _, c in ipairs(self.Conns or {}) do pcall(function() c:Disconnect() end) end
	if self.Menu then pcall(function() self.Menu:Destroy() end) end
	if self.Root then pcall(function() self.Root:Destroy() end) end
	self.Window.Elements[self.Flag] = nil
	self.Window.Flags[self.Flag] = nil
end
function Window:Conn(sig, fn)
	local c = sig:Connect(function(...) pcall(fn, ...) end)
	self.Connections[#self.Connections + 1] = c
	return c
end
function Window:Bind(o, prop, role)
	self.Themed[#self.Themed + 1] = { o, prop, role }
	local val = self.Palette[role]
	if val == nil and role == "TabActive" then val = self.Palette.ButtonHover end
	if val == nil and role == "ButtonText" then val = self.Palette.Text end
	if val ~= nil then pcall(function() o[prop] = val end) end
	return o
end
function Window:On(event, fn)
	self.EventHandlers[event] = self.EventHandlers[event] or {}
	self.EventHandlers[event][#self.EventHandlers[event] + 1] = fn
	return fn
end
function Window:Emit(event, ...)
	for _, fn in ipairs(self.EventHandlers[event] or {}) do pcall(fn, ...) end
end
function Window:ScheduleSave()
	if self.ConfigSaveEnabled == false or self.AutoSave == false then return end
	self.SavePending = true
end
function Window:ClearNotifications()
	for _, c in ipairs(self.Toasts:GetChildren()) do pcall(function() c:Destroy() end) end
	self.ToastCount = 0
end
function Window:SetScale(scale)
	self.Scale = math.clamp(tonumber(scale) or 1, 0.5, 1.5)
	if self.UIScale then self.UIScale.Scale = self.Scale end
end
function Window:SetResizable(state)
	self.Resizable = state == true
	if self.ResizeGrip then self.ResizeGrip.Visible = self.Resizable end
end
function Window:SetDraggable(state)
	self.Draggable = state ~= false
end
function Window:SetCornerRadius(r)
	if self.RootCorner then self.RootCorner.CornerRadius = UDim.new(0, tonumber(r) or 10) end
end
function Window:SetTransparency(t)
	self.Root.BackgroundTransparency = math.clamp(tonumber(t) or 0, 0, 0.95)
end
function Window:SetMaxVisibleNotifications(n)
	self.MaxNotifications = math.max(1, math.floor(tonumber(n) or 5))
	while #self.Toasts:GetChildren() > self.MaxNotifications do
		local oldest = self.Toasts:GetChildren()[1]
		pcall(function() oldest:Destroy() end)
	end
end
function Window:CreateTheme(name, base, accent)
	local source = ZEC.Themes[base or self.ThemeName or "Dark"] or ZEC.Themes.Dark
	local t = {}
	for k, v in pairs(source) do t[k] = v end
	if accent then t.Accent = accent end
	ZEC.Themes[name] = t
	ZEC:Emit("ThemeCreated", name, t)
	return t
end
function Window:Hide()
	self.Root.Visible = false
end
function Window:Show()
	self.Root.Visible = true
end
function Window:OpenKeybindPicker(element, cb)
	local listening = true
	self:Notify({ Title = "ZEC", Content = tr("PressKey"), Duration = 3 })
	local conn
	conn = self:Conn(UIS.InputBegan, function(input, gp)
		if not listening or gp or UIS:GetFocusedTextBox() then return end
		if input.UserInputType == Enum.UserInputType.MouseButton2 then return end
		listening = false
		pcall(function() conn:Disconnect() end)
		local key = input.KeyCode ~= Enum.KeyCode.Unknown and input.KeyCode or input.UserInputType
		if element and element.Type == "Keybind" then element:Set(key) end
		if cb then pcall(cb, key) end
	end)
	return conn
end
function Window:SaveConfig()
	local data = {}
	for flag, val in pairs(self.Flags) do
		if typeof(val) == "EnumItem" then
			data[flag] = "Enum:" .. tostring(val.EnumType.Name) .. "." .. val.Name
		elseif typeof(val) == "Color3" then
			data[flag] = "Color3:" .. val:ToHex()
		else
			data[flag] = val
		end
	end
	return pcall(function()
		writefile(self.ConfigFile, Http:JSONEncode(data))
	end)
end
function Window:LoadConfig()
	local ok = pcall(function()
		if not isfile(self.ConfigFile) then return end
		local t = Http:JSONDecode(readfile(self.ConfigFile))
		if type(t) ~= "table" then return end
		for flag, val in pairs(t) do
			local el = self.Elements[flag]
			if el and type(val) == "string" then
				if val:find("^Enum:") then
					local enumName, itemName = val:sub(6):match("^(%w+)%.(%w+)$")
					local enumType = enumName and Enum[enumName]
					if enumType and enumType[itemName] then val = enumType[itemName] end
				elseif val:find("^Color3:") then
					local c = Color3.fromHex(val:sub(8))
					if c then val = c end
				end
			end
			if el then pcall(function() el:Set(val, true) end) end
		end
		if typeof(self.Flags.ZEC_Accent) == "Color3" then self:SetAccent(self.Flags.ZEC_Accent) end
		if self.Flags.ZEC_Theme and ZEC.Themes[self.Flags.ZEC_Theme] then self:SetTheme(self.Flags.ZEC_Theme) end
		if self.Flags.ZEC_Transparency then self.Root.BackgroundTransparency = self.Flags.ZEC_Transparency end
		if self.OnConfigLoaded then pcall(self.OnConfigLoaded, self.Flags) end
	end)
	return ok
end
function Window:DeleteConfig()
	return pcall(function()
		if isfile(self.ConfigFile) then delfile(self.ConfigFile) end
	end)
end
function Window:SetTheme(name)
	local theme = ZEC.Themes[name]
	if not theme then return end
	self.ThemeName = name
	self.Palette = self.CustomAccent and cloneTheme(theme, self.CustomAccent) or theme
	for _, item in ipairs(self.Themed) do
		local o = item[1]
		local val = self.Palette[item[3]]
		if val == nil and item[3] == "TabActive" then val = self.Palette.ButtonHover end
		if val == nil and item[3] == "ButtonText" then val = self.Palette.Text end
		if o and o.Parent and val ~= nil then pcall(function() o[item[2]] = val end) end
	end
end
function Window:SetAccent(color)
	self.CustomAccent = typeof(color) == "Color3" and color or nil
	self:SetTheme(self.ThemeName or "Dark")
end
function Window:SetTitle(text)
	if self.TitleLabel then self.TitleLabel.Text = tostring(text) end
end
function Window:SetSubtitle(text)
	if self.SubtitleLabel then self.SubtitleLabel.Text = string.upper(tostring(text)) end
end
function Window:SetToggleKeybind(key)
	self.ToggleKey = key or Enum.KeyCode.RightControl
end
function Window:Toggle(force)
	local v = force == nil and not self.Root.Visible or force
	self.Root.Visible = v
	return v
end
function Window:Minimize()
	self.Minimized = not self.Minimized
	tw(self.Root, 0.2, { Size = self.Minimized and UDim2.fromOffset(self.Size.X, 66) or UDim2.fromOffset(self.Size.X, self.Size.Y) })
	if self.Body then self.Body.Visible = not self.Minimized end
end
function Window:CloseOverlay()
	if self.OverlayMenu then
		pcall(function() self.OverlayMenu:Destroy() end)
		self.OverlayMenu = nil
	end
	if self.Tooltip then
		pcall(function() self.Tooltip:Destroy() end)
		self.Tooltip = nil
	end
	if self.ClickOut then self.ClickOut.Visible = false end
end
function Window:AddToolTip(adornee, text)
	if not adornee then return nil end
	local conns = {}
	local function show()
		if self.Unloaded or not adornee.Parent then return end
		self:CloseOverlay()
		local tip = make("TextLabel", {
			Size = UDim2.fromOffset(0, 0),
			AutomaticSize = Enum.AutomaticSize.XY,
			BackgroundColor3 = self.Palette.Card,
			BorderSizePixel = 0,
			Text = tostring(text),
			Font = Enum.Font.Gotham,
			TextSize = 12,
			TextWrapped = true,
			TextXAlignment = Enum.TextXAlignment.Left,
			TextColor3 = self.Palette.Text,
			ZIndex = 200,
		}, self.Overlay)
		make("UICorner", { CornerRadius = UDim.new(0, 6) }, tip)
		local st = make("UIStroke", { Thickness = 1 }, tip)
		self:Bind(tip, "BackgroundColor3", "Card")
		self:Bind(tip, "TextColor3", "Text")
		self:Bind(st, "Color", "CardBorder")
		make("UIPadding", { PaddingTop = UDim.new(0, 7), PaddingBottom = UDim.new(0, 7), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }, tip)
		tip.Size = UDim2.new(0, 0, 0, 0)
		local w = math.min(math.max(tip.TextBounds.X + 20, 100), 260)
		tip.Size = UDim2.fromOffset(w, 0)
		tip.Position = UDim2.fromOffset(math.clamp(adornee.AbsolutePosition.X, 8, self.Overlay.AbsoluteSize.X - w - 8), math.min(adornee.AbsolutePosition.Y + adornee.AbsoluteSize.Y + 6, self.Overlay.AbsoluteSize.Y - 60))
		self.Tooltip = tip
	end
	local function hide()
		if self.Tooltip then pcall(function() self.Tooltip:Destroy() end) self.Tooltip = nil end
	end
	conns[#conns + 1] = self:Conn(adornee.MouseEnter, show)
	conns[#conns + 1] = self:Conn(adornee.MouseLeave, hide)
	conns[#conns + 1] = self:Conn(adornee.AncestryChanged, hide)
	return conns
end
function Window:Notify(opts)
	opts = opts or {}
	self:SetMaxVisibleNotifications(self.MaxNotifications or 5)
	local dur = tonumber(opts.Duration) or 4
	local holder = make("Frame", {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1,
		LayoutOrder = -(self.ToastCount or 0) - 1,
	}, self.Toasts)
	self.ToastCount = (self.ToastCount or 0) + 1
	local card = make("Frame", {
		Size = UDim2.new(1, 0, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = self.Palette.Card,
		BorderSizePixel = 0,
	}, holder)
	make("UICorner", { CornerRadius = UDim.new(0, 8) }, card)
	local stroke = make("UIStroke", { Thickness = 1 }, card)
	self:Bind(card, "BackgroundColor3", "Card")
	self:Bind(stroke, "Color", "CardBorder")
	make("UIPadding", { PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 12), PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 12) }, card)
	local bar = make("Frame", { Size = UDim2.fromOffset(3, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = self.Palette.Accent, BorderSizePixel = 0, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, -16, 0.5, 0) }, card)
	self:Bind(bar, "BackgroundColor3", "Accent")
	make("UICorner", { CornerRadius = UDim.new(1, 0) }, bar)
	local kind, glyph = resolveIcon(self, opts.Icon)
	if kind == "text" then
		local ic = make("TextLabel", { Size = UDim2.fromOffset(16, 16), Position = UDim2.new(1, -16, 0, 0), BackgroundTransparency = 1, Text = glyph, Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = self.Palette.Accent }, card)
		self:Bind(ic, "TextColor3", "Accent")
	end
	local title = make("TextLabel", {
		Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1, Text = tostring(opts.Title or "ZEC"),
		Font = Enum.Font.GothamBold, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = self.Palette.Text,
	}, card)
	self:Bind(title, "TextColor3", "Text")
	local body = make("TextLabel", {
		Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1, Text = tostring(opts.Content or ""),
		Font = Enum.Font.Gotham, TextSize = 12, TextWrapped = true, RichText = true,
		TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = self.Palette.Muted,
	}, card)
	self:Bind(body, "TextColor3", "Muted")
	local progress = make("Frame", { Size = UDim2.new(1, 0, 0, 2), Position = UDim2.new(0, 0, 1, -2), BackgroundColor3 = self.Palette.Accent, BorderSizePixel = 0 }, card)
	self:Bind(progress, "BackgroundColor3", "Accent")
	local closing = false
	local function dismiss()
		if closing then return end
		closing = true
		tw(card, 0.18, { BackgroundTransparency = 1 })
		task.wait(0.2)
		pcall(function() holder:Destroy() end)
	end
	local hit = make("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "" }, card)
	self:Conn(hit.MouseButton1Click, dismiss)
	card.BackgroundTransparency = 1
	tw(card, 0.2, { BackgroundTransparency = 0 })
	tw(progress, dur, { Size = UDim2.new(0, 0, 0, 2) }, Enum.EasingStyle.Linear)
	task.delay(dur, dismiss)
end
function Window:Dialog(opts)
	opts = opts or {}
	self:CloseOverlay()
	if self.ClickOut then self.ClickOut.Visible = true end
	local dim = make("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.6, BorderSizePixel = 0, ZIndex = 150 }, self.Overlay)
	local card = make("Frame", {
		Size = UDim2.fromOffset(320, 0), AutomaticSize = Enum.AutomaticSize.Y,
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
		BackgroundColor3 = self.Palette.Card, BorderSizePixel = 0, ZIndex = 151,
	}, dim)
	make("UICorner", { CornerRadius = UDim.new(0, 10) }, card)
	local st = make("UIStroke", { Thickness = 1 }, card)
	self:Bind(card, "BackgroundColor3", "Card")
	self:Bind(st, "Color", "CardBorder")
	make("UIPadding", { PaddingTop = UDim.new(0, 16), PaddingBottom = UDim.new(0, 16), PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 16) }, card)
	make("UIListLayout", { Padding = UDim.new(0, 12), SortOrder = Enum.SortOrder.LayoutOrder }, card)
	local title = make("TextLabel", { Size = UDim2.new(1, 0, 0, 20), BackgroundTransparency = 1, Text = tostring(opts.Title or "ZEC"), Font = Enum.Font.GothamBold, TextSize = 15, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = self.Palette.Text, LayoutOrder = 1 }, card)
	self:Bind(title, "TextColor3", "Text")
	local body = make("TextLabel", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Text = tostring(opts.Content or ""), Font = Enum.Font.Gotham, TextSize = 13, TextWrapped = true, RichText = true, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = self.Palette.Muted, LayoutOrder = 2 }, card)
	self:Bind(body, "TextColor3", "Muted")
	local row = make("Frame", { Size = UDim2.new(1, 0, 0, 32), BackgroundTransparency = 1, LayoutOrder = 3 }, card)
	local layout = make("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Right, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, row)
	local buttons = opts.Buttons or { { Title = "OK" } }
	for i, b in ipairs(buttons) do
		local btn = make("TextButton", {
			Size = UDim2.new(0, math.floor((288 - (#buttons - 1) * 8) / #buttons), 0, 32),
			BackgroundColor3 = self.Palette.Button, BorderSizePixel = 0,
			Text = tostring(b.Title or "OK"), Font = Enum.Font.GothamMedium, TextSize = 13,
			TextColor3 = self.Palette.Text, AutoButtonColor = false, LayoutOrder = i,
		}, row)
		make("UICorner", { CornerRadius = UDim.new(0, 6) }, btn)
		self:Bind(btn, "BackgroundColor3", "Button")
		self:Bind(btn, "TextColor3", "Text")
		self:Conn(btn.MouseButton1Click, function()
			pcall(function() dim:Destroy() end)
			if b.Callback then pcall(b.Callback) end
		end)
	end
	return dim
end
function Window:Confirm(title, content, onYes)
	return self:Dialog({
		Title = title,
		Content = content,
		Buttons = {
			{ Title = "Cancel" },
			{ Title = "Confirm", Callback = onYes },
		},
	})
end
function Window:SetKey(key)
	return pcall(function()
		writefile(tostring(self.KeySettings and self.KeySettings.FileName or "ZEC_Key") .. ".txt", tostring(key))
	end)
end
function Window:GetFlag(flag)
	return self.Flags[flag]
end
function Window:SetFlag(flag, value)
	local el = self.Elements[flag]
	if el then return el:Set(value) end
	self.Flags[flag] = value
	return self
end
function Window:SelectTab(tab)
	for _, t in ipairs(self.Tabs) do
		local active = t == tab
		t.Page.Visible = active
		t.Button.BackgroundTransparency = active and 0 or 1
		t.Button.BackgroundColor3 = active and (self.Palette.TabActive or self.Palette.ButtonHover) or self.Palette.Button
		if t.Stroke then t.Stroke.Transparency = active and 0 or 1 end
		if t.Label then t.Label.TextColor3 = active and self.Palette.Text or self.Palette.Muted end
		if t.IconLabel then
			if t.IconKind == "image" then t.IconLabel.ImageColor3 = active and self.Palette.Text or self.Palette.Muted
			else t.IconLabel.TextColor3 = active and self.Palette.Text or self.Palette.Muted end
		end
		if t.Bar then t.Bar.Visible = false t.Bar.BackgroundColor3 = self.Palette.Accent end
	end
	self.ActiveTab = tab
end
local function makeCard(win, parent, title, order)
	local card = make("Frame", {
		Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = win.Palette.Card, BorderSizePixel = 0, LayoutOrder = order or 1,
	}, parent)
	make("UICorner", { CornerRadius = UDim.new(0, 8) }, card)
	local st = make("UIStroke", { Thickness = 1 }, card)
	win:Bind(card, "BackgroundColor3", "Card")
	win:Bind(st, "Color", "CardBorder")
	make("UIPadding", { PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }, card)
	make("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, card)
	if title then
		local t = make("TextLabel", {
			Size = UDim2.new(1, 0, 0, 14), BackgroundTransparency = 1,
			Text = string.upper(title), Font = Enum.Font.GothamBold, TextSize = 10,
			TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = win.Palette.Muted, LayoutOrder = 0,
		}, card)
		win:Bind(t, "TextColor3", "Muted")
	end
	return card
end
function Window:AddTab(opts)
	opts = opts or {}
	local tab = setmetatable({
		Window = self, Name = tostring(opts.Name or opts.Text or "Tab"),
		Icon = opts.Icon, Left = {}, Right = {}, Sections = {},
	}, Tab)
	local btn = make("Frame", {
		Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = self.Palette.TabActive or self.Palette.ButtonHover,
		BackgroundTransparency = 1, BorderSizePixel = 0,
	}, self.TabList)
	self:Bind(btn, "BackgroundColor3", "TabActive")
	make("UICorner", { CornerRadius = UDim.new(0, 8) }, btn)
	local tabStroke = make("UIStroke", { Thickness = 1, Transparency = 1, Color = self.Palette.CardBorder }, btn)
	self:Bind(tabStroke, "Color", "CardBorder")
	local bar = make("Frame", { Size = UDim2.fromOffset(3, 18), BackgroundColor3 = self.Palette.Accent, BorderSizePixel = 0, AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.new(0, 0, 0.5, 0), Visible = false }, btn)
	self:Bind(bar, "BackgroundColor3", "Accent")
	local kind, glyph = resolveIcon(self, opts.Icon)
	local iconLabel
	if glyph then
		iconLabel = make(kind == "image" and "ImageLabel" or "TextLabel", {
			Size = UDim2.fromOffset(16, 16), Position = UDim2.fromOffset(10, 0),
			BackgroundTransparency = 1,
			Image = kind == "image" and glyph or nil,
			Text = kind == "text" and glyph or "",
			Font = Enum.Font.GothamBold, TextSize = 13,
			ImageColor3 = self.Palette.Muted, TextColor3 = self.Palette.Muted,
		}, btn)
		self:Bind(iconLabel, kind == "image" and "ImageColor3" or "TextColor3", "Muted")
	end
	local label = make("TextLabel", {
		Size = UDim2.new(1, -32, 1, 0), Position = UDim2.fromOffset(iconLabel and 32 or 12, 0),
		BackgroundTransparency = 1, Text = tab.Name, Font = Enum.Font.GothamMedium,
		TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left,
		TextTruncate = Enum.TextTruncate.AtEnd, TextColor3 = self.Palette.Muted,
	}, btn)
	self:Bind(label, "TextColor3", "Text")
	local hit = make("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "" }, btn)
	self:Conn(hit.MouseButton1Click, function() self:SelectTab(tab) end)
	self:Conn(hit.MouseEnter, function() if self.ActiveTab ~= tab then tw(btn, 0.12, { BackgroundTransparency = 0.55 }) end end)
	self:Conn(hit.MouseLeave, function() if self.ActiveTab ~= tab then tw(btn, 0.12, { BackgroundTransparency = 1 }) end end)
	if opts.Tooltip then self:AddToolTip(btn, opts.Tooltip) end
	local page = make("ScrollingFrame", {
		Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0,
		ScrollBarThickness = 3, CanvasSize = UDim2.new(),
		AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y,
		Visible = false,
	}, self.Pages)
	self:Bind(page, "ScrollBarImageColor3", "CardBorder")
	make("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10) }, page)
	local cols = make("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1 }, page)
	make("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }, cols)
	local leftCol = make("Frame", { Size = UDim2.new(0.5, -5, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 1 }, cols)
	make("UIListLayout", { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }, leftCol)
	local rightCol = make("Frame", { Size = UDim2.new(0.5, -5, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 2 }, cols)
	make("UIListLayout", { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }, rightCol)
	tab.Button, tab.Label, tab.IconLabel, tab.IconKind, tab.Bar, tab.Page, tab.Stroke = btn, label, iconLabel, kind, bar, page, tabStroke
	tab.LeftCol, tab.RightCol = leftCol, rightCol
	self.Tabs[#self.Tabs + 1] = tab
	if #self.Tabs == 1 then self:SelectTab(tab) end
	return tab
end
Window.CreateTab = Window.AddTab
Window.AddSection = Window.AddTab
function Tab:Select()
	return self.Window:SelectTab(self)
end
function Tab:AddLeftGroupbox(title)
	local g = setmetatable({ Window = self.Window, Tab = self, Column = self.LeftCol, Title = title, Order = 0 }, Section)
	g.Root = makeCard(self.Window, self.LeftCol, title, #self.Left + 1)
	self.Left[#self.Left + 1] = g
	return g
end
function Tab:AddRightGroupbox(title)
	local g = setmetatable({ Window = self.Window, Tab = self, Column = self.RightCol, Title = title, Order = 0 }, Section)
	g.Root = makeCard(self.Window, self.RightCol, title, #self.Right + 1)
	self.Right[#self.Right + 1] = g
	return g
end
Tab.AddGroupbox = Tab.AddLeftGroupbox
Tab.CreateSection = Tab.AddLeftGroupbox
Tab.CreateSectionLeft = Tab.AddLeftGroupbox
Tab.CreateSectionRight = Tab.AddRightGroupbox
function Tab:AddDivider()
	return self:AddLeftGroupbox():AddDivider()
end
function Section:NextOrder()
	self.Order = self.Order + 1
	return self.Order
end
function Section:AddElement(flag, opts, withLabel, height)
	local el = setmetatable({
		Window = self.Window, Type = opts.Type, Flag = flag,
		Name = opts.Text or opts.Name or flag, Callback = opts.Callback,
		Default = opts.Default, Conns = {}, Disabled = opts.Disabled == true,
	}, Element)
	el.Root = make("Frame", {
		Size = UDim2.new(1, 0, 0, height or 26), BackgroundTransparency = 1,
		BorderSizePixel = 0, LayoutOrder = self:NextOrder(),
	}, self.Root)
	if withLabel then
		local l = make("TextLabel", {
			Size = UDim2.new(1, -52, 1, 0), BackgroundTransparency = 1,
			Text = tostring(el.Name), Font = Enum.Font.GothamMedium, TextSize = 13,
			TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
			TextColor3 = self.Window.Palette.Text,
		}, el.Root)
		self.Window:Bind(l, "TextColor3", "Text")
		el.Label = l
	end
	self.Window.Elements[flag] = el
	if opts.Tooltip or opts.Description then self.Window:AddToolTip(el.Root, opts.Tooltip or opts.Description) end
	if self.Window.ContextMenuEnabled then self.Window:BindContextMenu(el) end
	return el
end
local function dimElement(el, alpha)
	if el.Label then el.Label.TextTransparency = alpha end
	if el.Root and el.Root:IsA("TextLabel") then el.Root.TextTransparency = alpha end
end
function Section:AddToggle(a, b)
	local flag, opts = parseArgs(a, b)
	opts.Type = "Toggle"
	local el = self:AddElement(flag, opts, true, 24)
	if opts.Suffix then el.Label.Text = el.Name .. " " .. tostring(opts.Suffix) end
	local sw = make("Frame", {
		Size = UDim2.fromOffset(40, 22), AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0), BackgroundColor3 = self.Window.Palette.ToggleOff, BorderSizePixel = 0,
	}, el.Root)
	make("UICorner", { CornerRadius = UDim.new(1, 0) }, sw)
	self.Window:Bind(sw, "BackgroundColor3", "ToggleOff")
	local knob = make("Frame", {
		Size = UDim2.fromOffset(16, 16), AnchorPoint = Vector2.new(0, 0.5),
		Position = UDim2.new(0, 3, 0.5, 0), BackgroundColor3 = self.Window.Palette.Accent, BorderSizePixel = 0,
	}, sw)
	make("UICorner", { CornerRadius = UDim.new(1, 0) }, knob)
	local hit = make("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", Active = not el.Disabled }, el.Root)
	el.Hit = hit
	el.Paint = function(v)
		sw.BackgroundColor3 = v and self.Window.Palette.Accent or self.Window.Palette.ToggleOff
		knob.BackgroundColor3 = v and self.Window.Palette.OnText or self.Window.Palette.Accent
		tw(knob, 0.12, { Position = v and UDim2.new(1, -19, 0.5, 0) or UDim2.new(0, 3, 0.5, 0) })
		dimElement(el, el.Disabled and 0.5 or 0)
	end
	el.Conns[#el.Conns + 1] = self.Window:Conn(hit.MouseButton1Click, function()
		if el.Disabled then return end
		if opts.Risky and not el.Value then
			self.Window:Confirm("Warning", "Enable " .. el.Name .. "? This may be risky.", function() el:Set(true) end)
			return
		end
		el:Set(not el.Value)
	end)
	el:Set(opts.Default == true, true)
	return el
end
function Section:AddSlider(a, b)
	local flag, opts = parseArgs(a, b)
	opts.Type = "Slider"
	local el = self:AddElement(flag, opts, false, 38)
	local min = tonumber(opts.Min) or 0
	local max = tonumber(opts.Max) or 100
	local rounding = tonumber(opts.Rounding) or 0
	local step = tonumber(opts.Step) or (rounding > 0 and 10 ^ (-rounding) or 1)
	el.Min, el.Max, el.Step = min, max, step
	local l = make("TextLabel", {
		Size = UDim2.new(1, -62, 0, 18), BackgroundTransparency = 1,
		Text = tostring(opts.Text or opts.Name or flag), Font = Enum.Font.GothamMedium, TextSize = 13,
		TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
		TextColor3 = self.Window.Palette.Text,
	}, el.Root)
	self.Window:Bind(l, "TextColor3", "Text")
	el.Label = l
	local val = make("TextLabel", {
		Size = UDim2.fromOffset(54, 18), Position = UDim2.new(1, -60, 0, 0),
		BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, TextSize = 12,
		TextXAlignment = Enum.TextXAlignment.Right, TextColor3 = self.Window.Palette.Text,
	}, el.Root)
	self.Window:Bind(val, "TextColor3", "Text")
	local track = make("Frame", {
		Size = UDim2.new(1, 0, 0, 4), Position = UDim2.new(0, 0, 0, 24),
		BackgroundColor3 = self.Window.Palette.Track, BorderSizePixel = 0,
	}, el.Root)
	make("UICorner", { CornerRadius = UDim.new(1, 0) }, track)
	self.Window:Bind(track, "BackgroundColor3", "Track")
	local fill = make("Frame", { Size = UDim2.fromScale(0, 1), BackgroundColor3 = self.Window.Palette.Accent, BorderSizePixel = 0 }, track)
	make("UICorner", { CornerRadius = UDim.new(1, 0) }, fill)
	self.Window:Bind(fill, "BackgroundColor3", "Accent")
	local knob = make("Frame", {
		Size = UDim2.fromOffset(12, 12), AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.new(0, 0, 0.5, 0), BackgroundColor3 = self.Window.Palette.Accent, BorderSizePixel = 0,
	}, fill)
	make("UICorner", { CornerRadius = UDim.new(1, 0) }, knob)
	self.Window:Bind(knob, "BackgroundColor3", "Accent")
	local hit = make("TextButton", {
		Size = UDim2.new(1, 0, 0, 20), Position = UDim2.new(0, 0, 0, 16),
		BackgroundTransparency = 1, Text = "", Active = true,
	}, el.Root)
	el.Hit = hit
	el.Paint = function(v)
		local a = max > min and math.clamp((v - min) / (max - min), 0, 1) or 0
		fill.Size = UDim2.fromScale(a, 1)
		val.Text = fmtNum(v, rounding, opts.Suffix)
		dimElement(el, el.Disabled and 0.5 or 0)
	end
	local dragging = false
	local function apply(x)
		if el.Disabled then return end
		local w = track.AbsoluteSize.X
		if w <= 0 then return end
		local a = math.clamp((x - track.AbsolutePosition.X) / w, 0, 1)
		el:Set(roundTo(min + (max - min) * a, step))
	end
	el.Conns[#el.Conns + 1] = self.Window:Conn(hit.InputBegan, function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = true apply(input.Position.X) end
	end)
	el.Conns[#el.Conns + 1] = self.Window:Conn(UIS.InputChanged, function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then apply(input.Position.X) end
	end)
	el.Conns[#el.Conns + 1] = self.Window:Conn(hit.InputChanged, function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then apply(input.Position.X) end
	end)
	el.Conns[#el.Conns + 1] = self.Window:Conn(UIS.InputEnded, function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
	end)
	el.SetMin = function(n) min = tonumber(n) or min el.Min = min el:Set(el.Value) end
	el.SetMax = function(n) max = tonumber(n) or max el.Max = max el:Set(el.Value) end
	el:Set(tonumber(opts.Default) or min, true)
	return el
end
function Section:AddButton(opts)
	opts = opts or {}
	local el = setmetatable({ Window = self.Window, Type = "Button", Flag = opts.Flag or opts.Name or "ZEC_Btn_" .. self:NextOrder(), Callback = opts.Callback, Conns = {}, Disabled = opts.Disabled == true }, Element)
	el.Root = make("TextButton", {
		Size = UDim2.new(1, 0, 0, opts.Height or 30), BackgroundColor3 = self.Window.Palette.Button,
		BorderSizePixel = 0, AutoButtonColor = false, LayoutOrder = self:NextOrder(),
	}, self.Root)
	make("UICorner", { CornerRadius = UDim.new(0, 8) }, el.Root)
	local st = make("UIStroke", { Thickness = 1 }, el.Root)
	self.Window:Bind(el.Root, "BackgroundColor3", "Button")
	self.Window:Bind(st, "Color", "CardBorder")
	local kind, glyph = resolveIcon(self.Window, opts.Icon)
	local label = make("TextLabel", {
		Size = kind and UDim2.new(1, -32, 1, 0) or UDim2.fromScale(1, 1),
		Position = kind and UDim2.fromOffset(24, 0) or UDim2.new(),
		BackgroundTransparency = 1, Text = tostring(opts.Text or opts.Name or "Button"),
		Font = Enum.Font.GothamMedium, TextSize = 13, TextColor3 = self.Window.Palette.Text,
	}, el.Root)
	self.Window:Bind(label, "TextColor3", "ButtonText")
	el.Label = label
	if kind then
		local ic = make(kind == "image" and "ImageLabel" or "TextLabel", {
			Size = UDim2.fromOffset(14, 14), AnchorPoint = Vector2.new(0, 0.5),
			Position = UDim2.new(0, 10, 0.5, 0), BackgroundTransparency = 1,
			Image = kind == "image" and glyph or nil, Text = kind == "text" and glyph or "",
			Font = Enum.Font.GothamBold, TextSize = 13,
			ImageColor3 = self.Window.Palette.Text, TextColor3 = self.Window.Palette.Text,
		}, el.Root)
		self.Window:Bind(ic, kind == "image" and "ImageColor3" or "TextColor3", "Text")
	end
	el.Hit = el.Root
	el.Paint = function() dimElement(el, el.Disabled and 0.5 or 0) end
	el.SetText = function(t) label.Text = tostring(t) end
	el.Conns[#el.Conns + 1] = self.Window:Conn(el.Root.MouseButton1Click, function()
		if el.Disabled then return end
		if opts.Risky then
			self.Window:Confirm("Warning", "Run " .. tostring(opts.Text or opts.Name) .. "?", function() if el.Callback then pcall(el.Callback) end end)
			return
		end
		if el.Callback then pcall(el.Callback) end
	end)
	el.Conns[#el.Conns + 1] = self.Window:Conn(el.Root.MouseEnter, function()
		if not el.Disabled then tw(el.Root, 0.12, { BackgroundColor3 = self.Window.Palette.ButtonHover }) end
	end)
	el.Conns[#el.Conns + 1] = self.Window:Conn(el.Root.MouseLeave, function()
		tw(el.Root, 0.12, { BackgroundColor3 = self.Window.Palette.Button })
	end)
	if opts.Tooltip then self.Window:AddToolTip(el.Root, opts.Tooltip) end
	el.Paint()
	return el
end
function Section:AddInput(a, b)
	local flag, opts = parseArgs(a, b)
	opts.Type = "Input"
	local el = self:AddElement(flag, opts, true, 28)
	local box = make("TextBox", {
		Size = UDim2.fromOffset(130, 26), AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0), BackgroundColor3 = self.Window.Palette.Button,
		BorderSizePixel = 0, PlaceholderText = tostring(opts.Placeholder or "Enter value"),
		Text = tostring(opts.Default or ""), Font = Enum.Font.GothamMedium, TextSize = 12,
		TextTruncate = Enum.TextTruncate.AtEnd, ClearTextOnFocus = opts.ClearTextOnFocus ~= false,
		TextColor3 = self.Window.Palette.Text, PlaceholderColor3 = self.Window.Palette.Muted,
		Active = not el.Disabled,
	}, el.Root)
	make("UICorner", { CornerRadius = UDim.new(0, 6) }, box)
	local st = make("UIStroke", { Thickness = 1 }, box)
	self.Window:Bind(box, "BackgroundColor3", "Button")
	self.Window:Bind(box, "TextColor3", "Text")
	self.Window:Bind(box, "PlaceholderColor3", "Muted")
	self.Window:Bind(st, "Color", "CardBorder")
	el.Hit = box
	el.Paint = function(v)
		if box.Text ~= tostring(v) then box.Text = tostring(v) end
		dimElement(el, el.Disabled and 0.5 or 0)
	end
	el.Conns[#el.Conns + 1] = self.Window:Conn(box.FocusLost, function(enter)
		if el.Disabled then return end
		local v = box.Text
		if opts.Numeric then v = tonumber(v) or el.Value end
		el:Set(v)
		if el.Callback then pcall(el.Callback, el.Value, enter) end
	end)
	el:Set(tostring(opts.Default or ""), true)
	return el
end
Section.AddTextbox = Section.AddInput
function Section:AddDropdown(a, b)
	local flag, opts = parseArgs(a, b)
	opts.Type = "Dropdown"
	local el = self:AddElement(flag, opts, true, 28)
	local values = opts.Values or {}
	if opts.Sorting == true then table.sort(values, function(x, y) return tostring(x) < tostring(y) end) end
	el.Values = values
	el.Multi = opts.Multi == true
	local current
	if el.Multi then
		current = type(opts.Default) == "table" and opts.Default or {}
	else
		current = tostring(opts.Default or values[1] or (opts.AllowNull and "None" or "None"))
	end
	local btn = make("TextButton", {
		Size = UDim2.fromOffset(130, 26), AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0), BackgroundColor3 = self.Window.Palette.Button,
		BorderSizePixel = 0, AutoButtonColor = false, Font = Enum.Font.GothamMedium,
		TextSize = 12, TextTruncate = Enum.TextTruncate.AtEnd,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = self.Window.Palette.Text, Active = not el.Disabled,
	}, el.Root)
	make("UICorner", { CornerRadius = UDim.new(0, 6) }, btn)
	make("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }, btn)
	local st = make("UIStroke", { Thickness = 1 }, btn)
	self.Window:Bind(btn, "BackgroundColor3", "Button")
	self.Window:Bind(btn, "TextColor3", "Text")
	self.Window:Bind(st, "Color", "CardBorder")
	el.Hit = btn
	local function labelFor()
		if el.Multi then
			return #current == 0 and "None" or (#current == 1 and tostring(current[1]) or (#current .. " selected")) .. "  v"
		end
		return tostring(current) .. "  v"
	end
	local menu, searchBox, optionButtons
	local function rebuild()
		if not menu then return end
		for _, c in ipairs(menu:GetChildren()) do
			if c:IsA("TextButton") then c:Destroy() end
		end
		optionButtons = {}
		local query = searchBox and searchBox.Text:lower() or ""
		local n = 0
		for i, v in ipairs(values) do
			local s = tostring(v)
			if query == "" or s:lower():find(query, 1, true) then
				local selected = el.Multi and table.find(current, s) or current == s
				local o = make("TextButton", {
					Size = UDim2.new(1, 0, 0, 26), BackgroundColor3 = self.Window.Palette.Button,
					BackgroundTransparency = selected and 0 or 1, BorderSizePixel = 0,
					Text = (el.Multi and (selected and "✓ " or "   ") or "") .. s,
					Font = Enum.Font.GothamMedium, TextSize = 12,
					TextXAlignment = Enum.TextXAlignment.Left,
					TextColor3 = self.Window.Palette.Text, LayoutOrder = i,
				}, menu)
				make("UICorner", { CornerRadius = UDim.new(0, 6) }, o)
				self.Window:Bind(o, "TextColor3", "Text")
				optionButtons[#optionButtons + 1] = { button = o, value = s }
				n = n + 1
				self.Window:Conn(o.MouseButton1Click, function()
					if el.Multi then
						local at = table.find(current, s)
						if at then table.remove(current, at) else current[#current + 1] = s end
						el:Set(current)
						rebuild()
					else
						el:Set(s)
						self.Window:CloseOverlay()
					end
				end)
			end
		end
		menu.Size = UDim2.new(1, 0, 0, math.min(n * 30 + (searchBox and 40 or 0) + 8, 210))
	end
	local function open()
		if el.Disabled then return end
		self.Window:CloseOverlay()
		if self.Window.ClickOut then self.Window.ClickOut.Visible = true end
		local overlay = make("Frame", {
			Size = UDim2.fromOffset(140, 0), AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundColor3 = self.Window.Palette.Card, BorderSizePixel = 0, ZIndex = 120,
		}, self.Window.Overlay)
		make("UICorner", { CornerRadius = UDim.new(0, 8) }, overlay)
		local st2 = make("UIStroke", { Thickness = 1 }, overlay)
		self.Window:Bind(overlay, "BackgroundColor3", "Card")
		self.Window:Bind(st2, "Color", "CardBorder")
		make("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, overlay)
		make("UIPadding", { PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4) }, overlay)
		if opts.Search then
			searchBox = make("TextBox", {
				Size = UDim2.new(1, 0, 0, 26), BackgroundColor3 = self.Window.Palette.Button,
				BorderSizePixel = 0, PlaceholderText = "Search...", Text = "",
				Font = Enum.Font.GothamMedium, TextSize = 12, ClearTextOnFocus = false,
				TextColor3 = self.Window.Palette.Text, PlaceholderColor3 = self.Window.Palette.Muted,
				LayoutOrder = 0,
			}, overlay)
			make("UICorner", { CornerRadius = UDim.new(0, 6) }, searchBox)
			self.Window:Bind(searchBox, "BackgroundColor3", "Button")
			self.Window:Bind(searchBox, "TextColor3", "Text")
			self.Window:Conn(searchBox.Changed, function(p) if p == "Text" then rebuild() end end)
		else
			searchBox = nil
		end
		menu = make("ScrollingFrame", {
			Size = UDim2.new(1, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.new(), BackgroundTransparency = 1, BorderSizePixel = 0,
			ScrollBarThickness = 2, LayoutOrder = 1,
		}, overlay)
		make("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, menu)
		local ap = btn.AbsolutePosition
		local as = btn.AbsoluteSize
		overlay.Position = UDim2.fromOffset(ap.X + as.X - 140, math.min(ap.Y + as.Y + 4, self.Window.Overlay.AbsoluteSize.Y - 220))
		self.Window.OverlayMenu = overlay
		rebuild()
	end
	el.Paint = function(v)
		current = v
		btn.Text = labelFor()
		if optionButtons then
			for _, item in ipairs(optionButtons) do
				local sel = el.Multi and table.find(current, item.value) or current == item.value
				item.button.BackgroundTransparency = sel and 0 or 1
				if el.Multi then item.button.Text = (sel and "✓ " or "   ") .. item.value end
			end
		end
		dimElement(el, el.Disabled and 0.5 or 0)
	end
	el.Refresh = function(newValues, keepSelection)
		values = newValues or {}
		if not el.Multi and (not keepSelection or not table.find(values, current)) then current = tostring(values[1] or "None") end
		if el.Multi and not keepSelection then current = {} end
		el.Values = values
		el:Set(current, true)
		if menu then rebuild() end
	end
	el.Add = function(val) values[#values + 1] = tostring(val) el.Refresh(values, true) end
	el.Remove = function(val)
		local t = {}
		for _, v in ipairs(values) do if v ~= tostring(val) then t[#t + 1] = v end end
		el.Refresh(t, true)
	end
	el.Conns[#el.Conns + 1] = self.Window:Conn(btn.MouseButton1Click, function()
		if self.Window.OverlayMenu then self.Window:CloseOverlay() else open() end
	end)
	el:Set(current, true)
	return el
end
function Section:AddKeybind(a, b)
	local flag, opts = parseArgs(a, b)
	opts.Type = "Keybind"
	local el = self:AddElement(flag, opts, true, 28)
	local listening = false
	local function keyName(v)
		if typeof(v) == "EnumItem" then return tostring(v.Name) end
		return tostring(v):gsub("Enum%.", "")
	end
	local btn = make("TextButton", {
		Size = UDim2.fromOffset(100, 26), AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0), BackgroundColor3 = self.Window.Palette.Button,
		BorderSizePixel = 0, AutoButtonColor = false, Font = Enum.Font.GothamMedium,
		TextSize = 12, TextColor3 = self.Window.Palette.Text, Active = not el.Disabled,
	}, el.Root)
	make("UICorner", { CornerRadius = UDim.new(0, 6) }, btn)
	local st = make("UIStroke", { Thickness = 1 }, btn)
	self.Window:Bind(btn, "BackgroundColor3", "Button")
	self.Window:Bind(btn, "TextColor3", "Text")
	self.Window:Bind(st, "Color", "CardBorder")
	el.Hit = btn
	el.Paint = function(v) btn.Text = listening and "Press a key..." or keyName(v) dimElement(el, el.Disabled and 0.5 or 0) end
	el.Conns[#el.Conns + 1] = self.Window:Conn(btn.MouseButton1Click, function()
		if el.Disabled then return end
		listening = not listening
		el.Paint(el.Value)
	end)
	el.Conns[#el.Conns + 1] = self.Window:Conn(UIS.InputBegan, function(input, gp)
		if not listening then
			if not el.Disabled and opts.Hold and not gp and not UIS:GetFocusedTextBox() and input.KeyCode == el.Value then
				if el.Callback then pcall(el.Callback, el.Value, true) end
			end
			return
		end
		if gp or UIS:GetFocusedTextBox() then return end
		if input.UserInputType == Enum.UserInputType.MouseButton2 then return end
		local chosen = input.KeyCode ~= Enum.KeyCode.Unknown and input.KeyCode or input.UserInputType
		listening = false
		el:Set(chosen)
		if el.Callback then pcall(el.Callback, chosen, true) end
	end)
	el.Conns[#el.Conns + 1] = self.Window:Conn(UIS.InputEnded, function(input)
		if opts.Hold and not el.Disabled and input.KeyCode == el.Value then
			if el.Callback then pcall(el.Callback, el.Value, false) end
		end
	end)
	el:Set(opts.Default or Enum.KeyCode.RightControl, true)
	return el
end
function Section:AddColorPicker(a, b)
	local flag, opts = parseArgs(a, b)
	opts.Type = "ColorPicker"
	local el = self:AddElement(flag, opts, true, 28)
	local swatch = make("TextButton", {
		Size = UDim2.fromOffset(48, 24), AnchorPoint = Vector2.new(1, 0.5),
		Position = UDim2.new(1, 0, 0.5, 0), BackgroundColor3 = opts.Default or Color3.new(1, 1, 1),
		BorderSizePixel = 0, Text = "", Active = not el.Disabled,
	}, el.Root)
	make("UICorner", { CornerRadius = UDim.new(0, 6) }, swatch)
	local st = make("UIStroke", { Thickness = 1 }, swatch)
	self.Window:Bind(st, "Color", "CardBorder")
	el.Hit = swatch
	local hsv = { h = 0, s = 1, v = 1 }
	local function readHSV(c) hsv.h, hsv.s, hsv.v = c:ToHSV() end
	readHSV(opts.Default or Color3.new(1, 1, 1))
	local function push()
		local c = Color3.fromHSV(hsv.h / 360, hsv.s, hsv.v)
		swatch.BackgroundColor3 = c
		el:Set(c)
	end
	local function open()
		if el.Disabled then return end
		self.Window:CloseOverlay()
		if self.Window.ClickOut then self.Window.ClickOut.Visible = true end
		local pop = make("Frame", {
			Size = UDim2.fromOffset(180, 0), AutomaticSize = Enum.AutomaticSize.Y,
			BackgroundColor3 = self.Window.Palette.Card, BorderSizePixel = 0, ZIndex = 120,
		}, self.Window.Overlay)
		make("UICorner", { CornerRadius = UDim.new(0, 8) }, pop)
		local pst = make("UIStroke", { Thickness = 1 }, pop)
		self.Window:Bind(pop, "BackgroundColor3", "Card")
		self.Window:Bind(pst, "Color", "CardBorder")
		make("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, pop)
		make("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }, pop)
		local painters = {}
		local function addHS(key, name, max, order)
			local row = make("Frame", { Size = UDim2.new(1, 0, 0, 26), BackgroundTransparency = 1, LayoutOrder = order }, pop)
			local l = make("TextLabel", { Size = UDim2.new(0, 66, 1, 0), BackgroundTransparency = 1, Text = name, Font = Enum.Font.GothamMedium, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left, TextColor3 = self.Window.Palette.Muted }, row)
			self.Window:Bind(l, "TextColor3", "Muted")
			local tr = make("Frame", { Size = UDim2.new(1, -72, 0, 4), Position = UDim2.new(0, 68, 0.5, 0), BackgroundColor3 = self.Window.Palette.Track, BorderSizePixel = 0 }, row)
			make("UICorner", { CornerRadius = UDim.new(1, 0) }, tr)
			self.Window:Bind(tr, "BackgroundColor3", "Track")
			local fl = make("Frame", { Size = UDim2.fromScale(0, 1), BackgroundColor3 = self.Window.Palette.Accent, BorderSizePixel = 0 }, tr)
			make("UICorner", { CornerRadius = UDim.new(1, 0) }, fl)
			self.Window:Bind(fl, "BackgroundColor3", "Accent")
			local hit = make("TextButton", { Size = UDim2.new(1, -68, 0, 18), Position = UDim2.new(0, 68, 0.5, 0), BackgroundTransparency = 1, Text = "", ZIndex = 2 }, row)
			local function paint() fl.Size = UDim2.fromScale(math.clamp(hsv[key] / max, 0, 1), 1) end
			local dragging = false
			local function apply(x)
				local w = tr.AbsoluteSize.X
				if w <= 0 then return end
				hsv[key] = math.clamp((x - tr.AbsolutePosition.X) / w, 0, 1) * max
				paint()
				push()
			end
			self.Window:Conn(hit.InputBegan, function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = true apply(i.Position.X) end end)
			self.Window:Conn(UIS.InputChanged, function(i) if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then apply(i.Position.X) end end)
			self.Window:Conn(UIS.InputEnded, function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then dragging = false end end)
			painters[#painters + 1] = paint
			paint()
		end
		addHS("h", "Hue", 360, 1)
		addHS("s", "Sat", 1, 2)
		addHS("v", "Bright", 1, 3)
		local hex = make("TextBox", {
			Size = UDim2.new(1, 0, 0, 24), BackgroundColor3 = self.Window.Palette.Button,
			BorderSizePixel = 0, Text = "#" .. el.Value:ToHex():upper(),
			Font = Enum.Font.GothamMedium, TextSize = 11, ClearTextOnFocus = false,
			TextColor3 = self.Window.Palette.Text, LayoutOrder = 4,
		}, pop)
		make("UICorner", { CornerRadius = UDim.new(0, 6) }, hex)
		self.Window:Bind(hex, "BackgroundColor3", "Button")
		self.Window:Bind(hex, "TextColor3", "Text")
		self.Window:Conn(hex.FocusLost, function()
			local ok, c = pcall(Color3.fromHex, hex.Text:gsub("#", ""))
			if ok then readHSV(c) for _, f in ipairs(painters) do f() end push() end
		end)
		local presets = {"FFFFFF", "F5F5F5", "D97757", "FF4D4D", "FFB020", "3DDC97", "5B8CFF", "A86EFF"}
		local swatchRow = make("Frame", { Size = UDim2.new(1, 0, 0, 20), BackgroundTransparency = 1, LayoutOrder = 5 }, pop)
		local sl2 = make("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 5), HorizontalAlignment = Enum.HorizontalAlignment.Center }, swatchRow)
		for i, hx in ipairs(presets) do
			local p = make("TextButton", { Size = UDim2.fromOffset(16, 16), BackgroundColor3 = Color3.fromHex(hx), BorderSizePixel = 0, Text = "", LayoutOrder = i }, swatchRow)
			make("UICorner", { CornerRadius = UDim.new(1, 0) }, p)
			self.Window:Conn(p.MouseButton1Click, function()
				local c = Color3.fromHex(hx)
				readHSV(c)
				for _, f in ipairs(painters) do f() end
				hex.Text = "#" .. hx
				push()
			end)
		end
		local ap = swatch.AbsolutePosition
		pop.Position = UDim2.fromOffset(math.clamp(ap.X - 140, 8, self.Window.Overlay.AbsoluteSize.X - 190), math.min(ap.Y + 30, self.Window.Overlay.AbsoluteSize.Y - 190))
		self.Window.OverlayMenu = pop
	end
	el.Paint = function(v)
		swatch.BackgroundColor3 = v
		dimElement(el, el.Disabled and 0.5 or 0)
	end
	el.Conns[#el.Conns + 1] = self.Window:Conn(swatch.MouseButton1Click, open)
	el:Set(opts.Default or Color3.new(1, 1, 1), true)
	return el
end
function Section:AddLabel(text, opts)
	opts = opts or {}
	local el = setmetatable({ Window = self.Window, Type = "Label", Flag = opts.Flag or "ZEC_Lbl_" .. self:NextOrder(), Conns = {} }, Element)
	local l = make("TextLabel", {
		Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1, Text = tostring(text), Font = Enum.Font.Gotham,
		TextSize = opts.TextSize or 12, TextWrapped = true, RichText = opts.RichText ~= false,
		TextXAlignment = opts.Center and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left,
		TextColor3 = self.Window.Palette.Muted, LayoutOrder = self:NextOrder(),
	}, self.Root)
	self.Window:Bind(l, "TextColor3", opts.ColorRole or "Muted")
	el.Root, el.Label = l, l
	el.Paint = function(v) l.Text = tostring(v) end
	return el
end
function Section:AddParagraph(opts)
	opts = type(opts) == "table" and opts or { Title = tostring(opts), Content = "" }
	local el = setmetatable({ Window = self.Window, Type = "Paragraph", Flag = opts.Flag or "ZEC_Para_" .. self:NextOrder(), Conns = {} }, Element)
	local root = make("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = self:NextOrder() }, self.Root)
	make("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, root)
	local t = make("TextLabel", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Text = tostring(opts.Title or ""), Font = Enum.Font.GothamBold, TextSize = 13, TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true, TextColor3 = self.Window.Palette.Text, LayoutOrder = 1 }, root)
	self.Window:Bind(t, "TextColor3", "Text")
	local c = make("TextLabel", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Text = tostring(opts.Content or ""), Font = Enum.Font.Gotham, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true, RichText = true, TextColor3 = self.Window.Palette.Muted, LayoutOrder = 2 }, root)
	self.Window:Bind(c, "TextColor3", "Muted")
	el.Root = root
	el.SetTitle = function(s) t.Text = tostring(s) end
	el.SetContent = function(s) c.Text = tostring(s) end
	return el
end
function Section:AddDivider()
	local el = setmetatable({ Window = self.Window, Type = "Divider", Flag = "ZEC_Div_" .. self:NextOrder(), Conns = {} }, Element)
	local f = make("Frame", { Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = self.Window.Palette.Divider, BorderSizePixel = 0, LayoutOrder = self:NextOrder() }, self.Root)
	self.Window:Bind(f, "BackgroundColor3", "Divider")
	make("UIGradient", { Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.5, 0), NumberSequenceKeypoint.new(1, 1) }) }, f)
	el.Root = f
	return el
end
function Section:AddSection(title)
	local sub = setmetatable({ Window = self.Window, Order = 0, Root = make("Frame", {
		Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundTransparency = 1, LayoutOrder = self:NextOrder(),
	}, self.Root) }, Section)
	make("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, sub.Root)
	local header = make("TextButton", {
		Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, Text = (title or "Section") .. "  v",
		Font = Enum.Font.GothamBold, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = self.Window.Palette.Muted, LayoutOrder = 0,
	}, sub.Root)
	self.Window:Bind(header, "TextColor3", "Muted")
	local body = make("Frame", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, LayoutOrder = 1 }, sub.Root)
	make("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, body)
	local open = true
	self.Window:Conn(header.MouseButton1Click, function()
		open = not open
		body.Visible = open
		header.Text = (title or "Section") .. (open and "  v" or "  >")
	end)
	sub.Root = body
	return sub
end
Section.CreateToggle = Section.AddToggle
Section.CreateSlider = Section.AddSlider
Section.CreateButton = Section.AddButton
Section.CreateInput = Section.AddInput
Section.CreateDropdown = Section.AddDropdown
Section.CreateKeybind = Section.AddKeybind
Section.CreateColorpicker = Section.AddColorPicker
Section.CreateColorPicker = Section.AddColorPicker
Section.CreateLabel = Section.AddLabel
Section.CreateParagraph = Section.AddParagraph
Section.CreateDivider = Section.AddDivider
Section.CreateSection = Section.AddSection
Section.AddToolTip = function(self, text) return self.Window:AddToolTip(self.Root, text) end
function Window:SetBackground(image)
	if self.BackgroundImage then
		pcall(function() self.BackgroundImage:Destroy() end)
		self.BackgroundImage = nil
	end
	if not image then return end
	local bg = make("ImageLabel", {
		Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
		Image = tostring(image), ImageTransparency = 0.75,
	}, self.Overlay)
	bg.ZIndex = 0
	bg.ImageColor3 = self.Palette.Background
	self.BackgroundImage = bg
	self:Conn(RunS.RenderStepped, function()
		if bg.Parent then bg.Visible = self.Root.Visible end
	end)
end
function Window:SetBlur(enable)
	if self.BlurEffect then
		pcall(function() self.BlurEffect:Destroy() end)
		self.BlurEffect = nil
	end
	if not enable then return end
	local blur = Instance.new("BlurEffect")
	blur.Size = 12
	blur.Parent = game:GetService("Lighting")
	self.BlurEffect = blur
	self.Instances[#self.Instances + 1] = blur
end
function Window:AddSettingsTab(opts)
	opts = opts or {}
	local tab = self:AddTab({ Name = opts.Name or "Settings", Icon = opts.Icon or "settings" })
	local left = tab:AddLeftGroupbox("Appearance")
	local right = tab:AddRightGroupbox("Config")
	local themeNames = {}
	for name in pairs(ZEC.Themes) do themeNames[#themeNames + 1] = name end
	table.sort(themeNames)
	left:AddDropdown("ZEC_Theme", {
		Text = "Theme", Values = themeNames, Default = self.ThemeName or "Dark",
		Callback = function(v) self:SetTheme(v) end,
	})
	left:AddColorPicker("ZEC_Accent", {
		Text = "Accent colour", Default = self.Palette.Accent,
		Callback = function(c) self:SetAccent(c) end,
	})
	left:AddSlider("ZEC_Transparency", {
		Text = "Window transparency", Default = self.Root.BackgroundTransparency,
		Min = 0, Max = 0.6, Rounding = 2,
		Callback = function(v) self.Root.BackgroundTransparency = v end,
	})
	left:AddKeybind("ZEC_ToggleKey", {
		Text = "Toggle menu", Default = self.ToggleKey,
		Callback = function(k) self:SetToggleKeybind(k) end,
	})
	left:AddToggle("ZEC_MobileButton", {
		Text = "Mobile button", Default = opts.MobileButton ~= false,
		Callback = function(v)
			for _, i in ipairs(self.Overlay:GetChildren()) do
				if i:IsA("TextButton") and i.Name == "ZEC_Mobile" then i.Visible = v and UIS.TouchEnabled and not UIS.KeyboardEnabled end
			end
		end,
	})
	right:AddToggle("ZEC_AutoSave", {
		Text = "Auto save config", Default = self.AutoSave ~= false,
		Callback = function(v) self.AutoSave = v end,
	})
	right:AddButton({
		Text = "Save config", Callback = function()
			self:SaveConfig()
			self:Notify({ Title = "Config", Content = "Saved to " .. self.ConfigFile, Duration = 3 })
		end,
	})
	right:AddButton({
		Text = "Load config", Callback = function()
			self:LoadConfig()
			self:Notify({ Title = "Config", Content = "Loaded.", Duration = 3 })
		end,
	})
	right:AddButton({
		Text = "Delete config", Risky = true, Callback = function()
			self:DeleteConfig()
			self:Notify({ Title = "Config", Content = "Deleted.", Duration = 3 })
		end,
	})
	right:AddButton({
		Text = "Copy config", Callback = function()
			local ok, data = pcall(function() return Http:JSONEncode(self.Flags) end)
			if ok then pcall(function() (setclipboard or toclipboard)(data) end) self:Notify({ Title = "Config", Content = "Copied to clipboard.", Duration = 3 }) end
		end,
	})
	right:AddDivider()
	right:AddButton({
		Text = "Unload hub", Risky = true, Callback = function() self:Unload() end,
	})
	return tab
end
function Window:ShowElementMenu(el)
	if not el or not self.ContextMenuEnabled then return end
	self:CloseOverlay()
	local menu = make("Frame", {
		Size = UDim2.fromOffset(140, 0), AutomaticSize = Enum.AutomaticSize.Y,
		BackgroundColor3 = self.Palette.Card, BorderSizePixel = 0, ZIndex = 130,
	}, self.Overlay)
	make("UICorner", { CornerRadius = UDim.new(0, 8) }, menu)
	local st = make("UIStroke", { Thickness = 1 }, menu)
	self:Bind(menu, "BackgroundColor3", "Card")
	self:Bind(st, "Color", "CardBorder")
	make("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }, menu)
	make("UIPadding", { PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 5), PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5) }, menu)
	local ap = el.Root.AbsolutePosition
	menu.Position = UDim2.fromOffset(math.clamp(ap.X, 8, self.Overlay.AbsoluteSize.X - 150), math.min(ap.Y + 26, self.Overlay.AbsoluteSize.Y - 120))
	if self.ClickOut then self.ClickOut.Visible = true end
	self.OverlayMenu = menu
	local items = {}
	if el.Type == "Keybind" then items[#items + 1] = { label = tr("BindKey"), fn = function() self:OpenKeybindPicker(el) end } end
	items[#items + 1] = { label = tr("CopyFlag"), fn = function() pcall(function() (setclipboard or toclipboard)(tostring(el.Flag)) end) self:Notify({ Title = "ZEC", Content = "Copied flag: " .. el.Flag, Duration = 2 }) end }
	items[#items + 1] = { label = tr("ResetElement"), fn = function() el:Reset() end }
	for i, item in ipairs(items) do
		local b = make("TextButton", {
			Size = UDim2.new(1, 0, 0, 26), BackgroundColor3 = self.Palette.Button,
			BackgroundTransparency = 1, BorderSizePixel = 0, Text = item.label,
			Font = Enum.Font.GothamMedium, TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left,
			TextColor3 = self.Palette.Text, LayoutOrder = i,
		}, menu)
		make("UICorner", { CornerRadius = UDim.new(0, 6) }, b)
		make("UIPadding", { PaddingLeft = UDim.new(0, 8) }, b)
		self:Bind(b, "BackgroundColor3", "Button")
		self:Bind(b, "TextColor3", "Text")
		self:Conn(b.MouseButton1Click, function()
			self:CloseOverlay()
			pcall(item.fn)
		end)
		self:Conn(b.MouseEnter, function() tw(b, 0.1, { BackgroundTransparency = 0 }) end)
		self:Conn(b.MouseLeave, function() tw(b, 0.1, { BackgroundTransparency = 1 }) end)
	end
end
function Window:BindContextMenu(el)
	if not el.Root or not el.Root.InputBegan then return end
	self:Conn(el.Root.InputBegan, function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton2 then self:ShowElementMenu(el) end
	end)
end
function Window:AddSearchBar()
	local searchKey = Enum.KeyCode.K
	local function openSearch()
		self:CloseOverlay()
		local dim = make("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.6, BorderSizePixel = 0, ZIndex = 180 }, self.Overlay)
		local boxFrame = make("Frame", {
			Size = UDim2.fromOffset(360, 0), AutomaticSize = Enum.AutomaticSize.Y,
			AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(0.5, 0.12),
			BackgroundColor3 = self.Palette.Card, BorderSizePixel = 0, ZIndex = 181,
		}, dim)
		make("UICorner", { CornerRadius = UDim.new(0, 10) }, boxFrame)
		local st = make("UIStroke", { Thickness = 1 }, boxFrame)
		self:Bind(boxFrame, "BackgroundColor3", "Card")
		self:Bind(st, "Color", "CardBorder")
		make("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }, boxFrame)
		make("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, boxFrame)
		local box = make("TextBox", {
			Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = self.Palette.Button, BorderSizePixel = 0,
			PlaceholderText = tr("Search"), Text = "", Font = Enum.Font.GothamMedium, TextSize = 13,
			ClearTextOnFocus = false, TextColor3 = self.Palette.Text, PlaceholderColor3 = self.Palette.Muted,
			LayoutOrder = 0,
		}, boxFrame)
		make("UICorner", { CornerRadius = UDim.new(0, 6) }, box)
		self:Bind(box, "BackgroundColor3", "Button")
		self:Bind(box, "TextColor3", "Text")
		self:Bind(box, "PlaceholderColor3", "Muted")
		local results = make("ScrollingFrame", {
			Size = UDim2.new(1, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y,
			CanvasSize = UDim2.new(), BackgroundTransparency = 1, BorderSizePixel = 0,
			ScrollBarThickness = 2, LayoutOrder = 1,
		}, boxFrame)
		make("UIListLayout", { Padding = UDim.new(0, 3), SortOrder = Enum.SortOrder.LayoutOrder }, results)
		local function rebuild()
			for _, c in ipairs(results:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
			local q = box.Text:lower()
			local n = 0
			for flag, el in pairs(self.Elements) do
				local name = tostring(el.Name or flag)
				if q == "" or name:lower():find(q, 1, true) or tostring(flag):lower():find(q, 1, true) then
					n = n + 1
					local b = make("TextButton", {
						Size = UDim2.new(1, 0, 0, 28), BackgroundColor3 = self.Palette.Button,
						BackgroundTransparency = 1, BorderSizePixel = 0,
						Text = name .. "  (" .. flag .. ")", Font = Enum.Font.GothamMedium,
						TextSize = 12, TextXAlignment = Enum.TextXAlignment.Left,
						TextColor3 = self.Palette.Text, LayoutOrder = n,
					}, results)
					make("UICorner", { CornerRadius = UDim.new(0, 6) }, b)
					make("UIPadding", { PaddingLeft = UDim.new(0, 8) }, b)
					self:Bind(b, "TextColor3", "Text")
					self:Conn(b.MouseButton1Click, function()
						pcall(function() dim:Destroy() end)
						for _, tab in ipairs(self.Tabs) do
							if tab.Page and tab.Page:FindFirstChild(el.Root.Name, true) then self:SelectTab(tab) break end
						end
						el:SetVisible(true)
					end)
				end
			end
			results.Size = UDim2.new(1, 0, 0, math.min(n * 31, 260))
		end
		self:Conn(box.Changed, function(p) if p == "Text" then rebuild() end end)
		self:Conn(box.FocusLost, function(enter) if enter then pcall(function() dim:Destroy() end) end end)
		self:Conn(dim.InputBegan, function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 and not boxFrame:IsAncestorOf(input.Hit) then pcall(function() dim:Destroy() end) end end)
		rebuild()
		task.defer(function() box:CaptureFocus() end)
	end
	self:Conn(UIS.InputBegan, function(input, gp)
		if gp or not self.Root.Visible then return end
		local ctrl = UIS:IsKeyDown(Enum.KeyCode.LeftControl) or UIS:IsKeyDown(Enum.KeyCode.RightControl)
		if (ctrl and input.KeyCode == searchKey) or input.KeyCode == Enum.KeyCode.Slash then openSearch() end
	end)
end
function Window:AddTitlebarButtons()
	local holder = make("Frame", { Size = UDim2.fromOffset(64, 16), Position = UDim2.new(1, -70, 0, 12), BackgroundTransparency = 1 }, self.Root)
	local specs = {
		{ text = "–", fn = function() self:Minimize() end },
		{ text = "⛶", fn = function()
			local vp = workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(800, 600)
			local big = self.Root.Size.X.Offset < vp.X - 60
			self.Root.Size = big and UDim2.fromOffset(vp.X - 60, vp.Y - 60) or UDim2.fromOffset(self.Size.X, self.Size.Y)
		end },
		{ text = "✕", fn = function() self:Hide() end },
	}
	for i, s in ipairs(specs) do
		local b = make("TextButton", {
			Size = UDim2.fromOffset(18, 16), Position = UDim2.fromOffset((i - 1) * 22, 0),
			BackgroundColor3 = self.Palette.Button, BackgroundTransparency = 0.5,
			BorderSizePixel = 0, Text = s.text, Font = Enum.Font.GothamBold, TextSize = 11,
			TextColor3 = self.Palette.Muted, AutoButtonColor = false,
		}, holder)
		make("UICorner", { CornerRadius = UDim.new(0, 4) }, b)
		self:Bind(b, "BackgroundColor3", "Button")
		self:Bind(b, "TextColor3", "Muted")
		self:Conn(b.MouseButton1Click, s.fn)
	end
end
function Window:AddWatermark()
	local wm = make("TextLabel", {
		Size = UDim2.fromOffset(220, 22), AnchorPoint = Vector2.new(1, 1),
		Position = UDim2.new(1, -10, 1, -10), BackgroundColor3 = self.Palette.Card,
		BackgroundTransparency = 0.1, BorderSizePixel = 0,
		Text = "", Font = Enum.Font.GothamMedium, TextSize = 10,
		TextXAlignment = Enum.TextXAlignment.Right, TextColor3 = self.Palette.Muted,
		ZIndex = 5,
	}, self.Root)
	make("UICorner", { CornerRadius = UDim.new(0, 6) }, wm)
	self:Bind(wm, "BackgroundColor3", "Card")
	self:Bind(wm, "TextColor3", "Muted")
	local frames, t0 = 0, os.clock()
	self:Conn(RunS.RenderStepped, function()
		frames = frames + 1
		if os.clock() - t0 < 0.5 then return end
		local fps = math.floor(frames / (os.clock() - t0))
		frames, t0 = 0, os.clock()
		if wm.Parent then wm.Text = string.format("ZEC v%s · %s · %d FPS", ZEC.Version, tostring(game.Name), fps) end
	end)
end
function Window:AddConfigManager(opts)
	opts = opts or {}
	local tab = self:AddTab({ Name = opts.Name or "Configs", Icon = opts.Icon or "save" })
	local left = tab:AddLeftGroupbox("Slots")
	local right = tab:AddRightGroupbox("Share")
	local slots = {}
	local function scan()
		local out = {}
		pcall(function()
			for _, f in ipairs(listfiles()) do
				if tostring(f):find("ZEC_Slot_", 1, true) then out[#out + 1] = tostring(f) end
			end
		end)
		return out
	end
	local slotDrop = left:AddDropdown("ZEC_Slot", { Text = "Config slot", Values = { "No slots" }, Default = "No slots", Callback = function() end })
	local function refresh()
		local files = scan()
		local names = {}
		for _, f in ipairs(files) do names[#names + 1] = f:match("ZEC_Slot_(.-)%.json$") or f end
		slotDrop:Refresh(#names > 0 and names or { "No slots" }, true)
	end
	refresh()
	left:AddInput("ZEC_NewSlot", { Text = "New slot name", Default = "", Placeholder = "e.g. Farm profile", Callback = function(v, enter)
		if not enter or v == "" then return end
		pcall(function() writefile("ZEC_Slot_" .. v .. ".json", ZEC.Utils.Encode(self.Flags)) end)
		refresh()
		self:Notify({ Title = "Config", Content = "Saved slot: " .. v, Duration = 3 })
	end })
	left:AddButton({ Text = "Load selected slot", Callback = function()
		local name = slotDrop:Get()
		if name == "No slots" then return end
		local ok, data = pcall(function() return ZEC.Utils.Decode(readfile("ZEC_Slot_" .. name .. ".json")) end)
		if ok and type(data) == "table" then
			for flag, val in pairs(data) do local el = self.Elements[flag] if el then pcall(function() el:Set(val, true) end) end end
			self:Notify({ Title = "Config", Content = "Loaded slot: " .. name, Duration = 3 })
		end
	end })
	left:AddButton({ Text = "Delete selected slot", Risky = true, Callback = function()
		local name = slotDrop:Get()
		if name == "No slots" then return end
		pcall(function() delfile("ZEC_Slot_" .. name .. ".json") end)
		refresh()
	end })
	right:AddButton({ Text = "Export to clipboard", Callback = function()
		local ok, str = pcall(function() return ZEC.Utils.Encode(self.Flags) end)
		if ok then pcall(function() (setclipboard or toclipboard)(str) end) self:Notify({ Title = "Config", Content = "Exported.", Duration = 3 }) end
	end })
	right:AddInput("ZEC_Import", { Text = "Import JSON", Default = "", Placeholder = "Paste config JSON + Enter", Callback = function(v, enter)
		if not enter or v == "" then return end
		local ok, data = pcall(ZEC.Utils.Decode, v)
		if ok and type(data) == "table" then
			for flag, val in pairs(data) do local el = self.Elements[flag] if el then pcall(function() el:Set(val, true) end) end end
			self:Notify({ Title = "Config", Content = "Imported.", Duration = 3 })
		else
			self:Notify({ Title = "Config", Content = "Invalid JSON.", Duration = 3 })
		end
	end })
	right:AddButton({ Text = "Reset to defaults", Risky = true, Callback = function()
		for _, el in pairs(self.Elements) do pcall(function() el:Reset() end) end
		self:Notify({ Title = "Config", Content = "Reset to defaults.", Duration = 3 })
	end })
	return tab
end
function Window:Unload()
	self.Unloaded = true
	for _, c in ipairs(self.Connections) do pcall(function() c:Disconnect() end) end
	for _, i in ipairs(self.Instances) do pcall(function() i:Destroy() end) end
	pcall(function() self.Gui:Destroy() end)
	pcall(function() self.OverlayGui:Destroy() end)
	if ZEC.CurrentWindow == self then ZEC.CurrentWindow = nil end
	table.clear(self.Flags)
	table.clear(self.Elements)
	table.clear(self.Tabs)
end
Window.Destroy = Window.Unload
Window.ForceNotification = Window.Notify
Window.AddKeybind = function(self, opts) return self.Root end
local function buildKeySystem(win)
	local ks = win.KeySettings or {}
	local overlay = win.Overlay
	local dim = make("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 0.72, BorderSizePixel = 0, ZIndex = 300 }, overlay)
	local card = make("Frame", {
		Size = UDim2.fromOffset(340, 0), AutomaticSize = Enum.AutomaticSize.Y,
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
		BackgroundColor3 = win.Palette.Card, BorderSizePixel = 0, ZIndex = 301,
	}, dim)
	make("UICorner", { CornerRadius = UDim.new(0, 12) }, card)
	local st = make("UIStroke", { Thickness = 1 }, card)
	win:Bind(card, "BackgroundColor3", "Card")
	win:Bind(st, "Color", "CardBorder")
	make("UIPadding", { PaddingTop = UDim.new(0, 20), PaddingBottom = UDim.new(0, 20), PaddingLeft = UDim.new(0, 20), PaddingRight = UDim.new(0, 20) }, card)
	make("UIListLayout", { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }, card)
	local title = make("TextLabel", { Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1, Text = tostring(ks.Title or "ZEC"), Font = Enum.Font.GothamBlack, TextSize = 22, TextColor3 = win.Palette.Text, LayoutOrder = 0 }, card)
	win:Bind(title, "TextColor3", "Text")
	local sub = make("TextLabel", { Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, Text = string.upper(tostring(ks.Subtitle or "Key System")), Font = Enum.Font.GothamBold, TextSize = 10, TextColor3 = win.Palette.Muted, LayoutOrder = 1 }, card)
	win:Bind(sub, "TextColor3", "Muted")
	local note = make("TextLabel", { Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, Text = tostring(ks.Note or "Enter your key to continue."), Font = Enum.Font.Gotham, TextSize = 12, TextWrapped = true, RichText = true, TextColor3 = win.Palette.Muted, LayoutOrder = 2 }, card)
	win:Bind(note, "TextColor3", "Muted")
	local links = ks.Link or (ks.Link == nil and {} or {})
	if type(links) ~= "table" then links = { links } end
	for i, link in ipairs(links) do
		local b = make("TextButton", {
			Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = win.Palette.Button, BorderSizePixel = 0,
			Text = "Copy key link " .. i, Font = Enum.Font.GothamMedium, TextSize = 12,
			TextColor3 = win.Palette.Text, AutoButtonColor = false, LayoutOrder = 2 + i,
		}, card)
		make("UICorner", { CornerRadius = UDim.new(0, 6) }, b)
		win:Bind(b, "BackgroundColor3", "Button")
		win:Bind(b, "TextColor3", "Text")
		win:Conn(b.MouseButton1Click, function()
			pcall(function() (setclipboard or toclipboard)(tostring(link)) end)
			b.Text = "Copied!"
			task.delay(1.5, function() if b.Parent then b.Text = "Copy key link " .. i end end)
		end)
	end
	if ks.Discord then
		local db = make("TextButton", {
			Size = UDim2.new(1, 0, 0, 30), BackgroundColor3 = win.Palette.Button, BorderSizePixel = 0,
			Text = "Join Discord", Font = Enum.Font.GothamMedium, TextSize = 12,
			TextColor3 = win.Palette.Text, AutoButtonColor = false, LayoutOrder = 3 + #links,
		}, card)
		make("UICorner", { CornerRadius = UDim.new(0, 6) }, db)
		win:Bind(db, "BackgroundColor3", "Button")
		win:Bind(db, "TextColor3", "Text")
		win:Conn(db.MouseButton1Click, function()
			pcall(function() (setclipboard or toclipboard)(tostring(ks.Discord)) end)
			db.Text = "Invite copied!"
		end)
	end
	local rowOrder = 3 + #links + (ks.Discord and 1 or 0)
	local box = make("TextBox", {
		Size = UDim2.new(1, 0, 0, 32), BackgroundColor3 = win.Palette.Button, BorderSizePixel = 0,
		PlaceholderText = "Enter key", Text = "", Font = Enum.Font.GothamMedium, TextSize = 13,
		TextColor3 = win.Palette.Text, PlaceholderColor3 = win.Palette.Muted,
		ClearTextOnFocus = false, LayoutOrder = rowOrder,
	}, card)
	make("UICorner", { CornerRadius = UDim.new(0, 6) }, box)
	win:Bind(box, "BackgroundColor3", "Button")
	win:Bind(box, "TextColor3", "Text")
	win:Bind(box, "PlaceholderColor3", "Muted")
	local submit = make("TextButton", {
		Size = UDim2.new(1, 0, 0, 34), BackgroundColor3 = win.Palette.Button, BorderSizePixel = 0,
		Text = "Verify key", Font = Enum.Font.GothamBold, TextSize = 13,
		TextColor3 = win.Palette.Text, AutoButtonColor = false, LayoutOrder = rowOrder + 1,
	}, card)
	make("UICorner", { CornerRadius = UDim.new(0, 6) }, submit)
	win:Bind(submit, "BackgroundColor3", "Button")
	win:Bind(submit, "TextColor3", "Text")
	local status = make("TextLabel", { Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, Text = "", Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = win.Palette.Muted, LayoutOrder = rowOrder + 2 }, card)
	win:Bind(status, "TextColor3", "Muted")
	local function accept(key)
		win.KeyVerified = true
		ZEC.KeyVerified = true
		if ks.SaveKey ~= false then win:SetKey(key) end
		if ks.OnKeyVerified then pcall(ks.OnKeyVerified, win) end
		win:Notify({ Title = tostring(ks.Title or "ZEC"), Content = "Key accepted.", Duration = 3 })
		pcall(function() dim:Destroy() end)
		win.Root.Visible = true
	end
	local function verify()
		local key = box.Text
		local valid = ks.Key or {}
		if type(valid) ~= "table" then valid = { valid } end
		for _, k in ipairs(valid) do
			if key == tostring(k) then accept(key) return end
		end
		if ks.GrabKeyFromSite then
			local ok, body = pcall(game.HttpGet, game, tostring(links[1] or ""))
			if ok and tostring(body):find(key, 1, true) and #key > 3 then accept(key) return end
		end
		status.Text = "Invalid key. Try again."
		tw(box, 0.15, { Position = UDim2.new(0, -4, 0, 0) })
		task.delay(0.12, function() if box.Parent then tw(box, 0.15, { Position = UDim2.new() }) end end)
	end
	win:Conn(submit.MouseButton1Click, verify)
	win:Conn(box.FocusLost, function(enter) if enter then verify() end end)
	if ks.SaveKey ~= false then
		local ok, saved = pcall(function() return readfile(tostring(ks.FileName or "ZEC_Key") .. ".txt") end)
		if ok and saved then
			for _, k in ipairs(ks.Key or {}) do
				if saved == tostring(k) then task.defer(accept, saved) break end
			end
		end
	end
	return dim
end
function ZEC:CreateWindow(opts)
	opts = opts or {}
	if self.CurrentWindow and not self.CurrentWindow.Unloaded then pcall(function() self.CurrentWindow:Unload() end) end
	local themeName = opts.Theme and ZEC.Themes[opts.Theme] and opts.Theme or "Dark"
	local win = setmetatable({
		Flags = {}, Elements = {}, Tabs = {}, Connections = {}, Instances = {}, Themed = {},
		EventHandlers = {}, MaxNotifications = 5, Scale = 1,
		ThemeName = themeName, Palette = ZEC.Themes[themeName],
		ConfigFile = tostring(opts.ConfigFile or opts.ConfigFileName or "ZEC_Config.json"),
		ConfigSaveEnabled = opts.ConfigSaveEnabled ~= false,
		AutoSave = opts.AutoSave ~= false,
		Size = opts.Size or Vector2.new(620, 440),
		ToggleKey = opts.ToggleKeybind or Enum.KeyCode.RightControl,
		KeySettings = opts.KeySystem and opts.KeySettings,
		KeyVerified = opts.KeySystem ~= true,
		ToastCount = 0,
	}, Window)
	self.CurrentWindow = win
	self.Flags = win.Flags
	if opts.IconLib then
		local url = opts.IconLib == true and DEFAULT_ICON_URL or tostring(opts.IconLib)
		local ok, lib = pcall(function() return loadstring(game:HttpGet(url))() end)
		if ok and type(lib) == "table" then win.IconTable = lib end
	end
	local gui = make("ScreenGui", { Name = "ZEC_Hub", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 50, ZIndexBehavior = Enum.ZIndexBehavior.Sibling }, hui())
	win.Gui = gui
	win.Instances[#win.Instances + 1] = gui
	local overlayGui = make("ScreenGui", { Name = "ZEC_Overlay", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 60, ZIndexBehavior = Enum.ZIndexBehavior.Sibling }, hui())
	win.OverlayGui = overlayGui
	win.Instances[#win.Instances + 1] = overlayGui
	win.Overlay = overlayGui
	local root = make("Frame", {
		Size = UDim2.fromOffset(win.Size.X, win.Size.Y), AnchorPoint = Vector2.new(0.5, 0.5),
		Position = UDim2.fromScale(0.5, 0.5), BackgroundColor3 = win.Palette.Background,
		BorderSizePixel = 0, Active = true,
	}, gui)
	win.Root = root
	local rootStroke = make("UIStroke", { Thickness = 1 }, root)
	win:Bind(root, "BackgroundColor3", "Background")
	win:Bind(rootStroke, "Color", "CardBorder")
	win.RootCorner = make("UICorner", { CornerRadius = UDim.new(0, opts.CornerRadius or 10) }, root)
	win.UIScale = make("UIScale", { Scale = 1 }, root)
	if opts.Transparency then root.BackgroundTransparency = opts.Transparency end
	if opts.Background then win:SetBackground(opts.Background) end
	if opts.Blur then win:SetBlur(true) end
	local sidebar = make("Frame", { Size = UDim2.new(0, 155, 1, 0), BackgroundTransparency = 1 }, root)
	local divider = make("Frame", { Size = UDim2.fromOffset(1, 0), Position = UDim2.new(0, 155, 0, 0), BackgroundColor3 = win.Palette.Divider, BorderSizePixel = 0 }, root)
	win:Bind(divider, "BackgroundColor3", "Divider")
	local logo = make("TextLabel", {
		Size = UDim2.new(1, -24, 0, 52), Position = UDim2.fromOffset(12, 6),
		BackgroundTransparency = 1, Text = tostring(opts.Logo or opts.Name or "ZEC"),
		Font = Enum.Font.GothamBlack, TextSize = 28, TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = win.Palette.Text,
	}, sidebar)
	win:Bind(logo, "TextColor3", "Text")
	win.TitleLabel = logo
	local subtitle = make("TextLabel", {
		Size = UDim2.new(1, -24, 0, 20), Position = UDim2.fromOffset(14, 54),
		BackgroundTransparency = 1, Text = string.upper(tostring(opts.Subtitle or opts.LoadingSubtitle or "")),
		Font = Enum.Font.GothamBold, TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left,
		TextColor3 = win.Palette.Muted,
	}, sidebar)
	win:Bind(subtitle, "TextColor3", "Muted")
	win.SubtitleLabel = subtitle
	local tabList = make("ScrollingFrame", {
		Size = UDim2.new(1, -20, 1, -90), Position = UDim2.fromOffset(10, 82),
		BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 2,
		CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.Y,
	}, sidebar)
	make("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, tabList)
	win.TabList = tabList
	local pages = make("Frame", { Size = UDim2.new(1, -165, 1, 0), Position = UDim2.fromOffset(165, 0), BackgroundTransparency = 1 }, root)
	win.Pages = pages
	win.Body = pages
	local toasts = make("Frame", { AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -18, 0, 18), Size = UDim2.fromOffset(280, 400), BackgroundTransparency = 1 }, overlayGui)
	make("UIListLayout", { Padding = UDim.new(0, 8), HorizontalAlignment = Enum.HorizontalAlignment.Right, SortOrder = Enum.SortOrder.LayoutOrder }, toasts)
	win.Toasts = toasts
	local clickOut = make("TextButton", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", ZIndex = 100, Visible = false }, overlayGui)
	win.ClickOut = clickOut
	win:Conn(clickOut.MouseButton1Click, function() win:CloseOverlay() end)
	if opts.MobileButton ~= false then
		local mob = make("TextButton", {
			Name = "ZEC_Mobile", Size = UDim2.fromOffset(44, 44), Position = UDim2.new(1, -60, 0.35, 0),
			BackgroundColor3 = win.Palette.Card, BorderSizePixel = 0,
			Text = tostring(opts.Logo or "ZEC"), Font = Enum.Font.GothamBold, TextSize = 12,
			TextColor3 = win.Palette.Accent, AutoButtonColor = false, ZIndex = 10,
		}, overlayGui)
		make("UICorner", { CornerRadius = UDim.new(1, 0) }, mob)
		local mst = make("UIStroke", { Thickness = 1 }, mob)
		win:Bind(mob, "BackgroundColor3", "Card")
		win:Bind(mob, "TextColor3", "Accent")
		win:Bind(mst, "Color", "CardBorder")
		win:Conn(mob.MouseButton1Click, function() win:Toggle() end)
		win:Conn(RunS.RenderStepped, function() mob.Visible = UIS.TouchEnabled and not UIS.KeyboardEnabled end)
	end
	local dragging, dragStart, dragFrom
	if opts.Draggable ~= false then
		win:Conn(sidebar.InputBegan, function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
				dragging, dragStart, dragFrom = true, input.Position, root.Position
			end
		end)
		win:Conn(UIS.InputChanged, function(input)
			if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
				local d = input.Position - dragStart
				root.Position = UDim2.new(dragFrom.X.Scale, dragFrom.X.Offset + d.X, dragFrom.Y.Scale, dragFrom.Y.Offset + d.Y)
			end
		end)
		win:Conn(UIS.InputEnded, function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = false end
		end)
	end
	win:Conn(UIS.InputBegan, function(input, gp)
		if gp or UIS:GetFocusedTextBox() then return end
		if input.KeyCode == win.ToggleKey then win:Toggle()
		elseif input.KeyCode == Enum.KeyCode.Escape then win:CloseOverlay() end
	end)
	if opts.IntroEnabled ~= false then
		root.Size = UDim2.fromOffset(win.Size.X * 0.94, win.Size.Y * 0.94)
		root.BackgroundTransparency = 1
		tw(root, 0.25, { Size = UDim2.fromOffset(win.Size.X, win.Size.Y), BackgroundTransparency = opts.Transparency or 0 }, Enum.EasingStyle.Back)
	end
	if win.ConfigSaveEnabled then win:LoadConfig() end
	win:Conn(RunS.RenderStepped, function()
		if win.SavePending then
			win.SavePending = false
			win:SaveConfig()
		end
	end)
	ZEC.Windows[#ZEC.Windows + 1] = win
	if opts.ContextMenu ~= false then win.ContextMenuEnabled = true end
	if opts.WindowButtons then win:AddTitlebarButtons() end
	if opts.SearchBar ~= false then win:AddSearchBar() end
	if opts.Watermark then win:AddWatermark() end
	if opts.Scale then win:SetScale(opts.Scale) end
	if opts.Resizable then win:SetResizable(true) end
	if win.KeySettings then
		root.Visible = false
		buildKeySystem(win)
	end
	if opts.Callback then pcall(opts.Callback, win) end
	return win
end
ZEC.CreateWindow = ZEC.CreateWindow
ZEC.Window = ZEC.CreateWindow
ZEC.New = ZEC.CreateWindow
function ZEC:Notify(opts)
	if self.CurrentWindow then return self.CurrentWindow:Notify(opts) end
end
function ZEC:SetTheme(name)
	if ZEC.Themes[name] and self.CurrentWindow then self.CurrentWindow:SetTheme(name) end
end
function ZEC:UnloadAll()
	for i = #ZEC.Windows, 1, -1 do
		local w = ZEC.Windows[i]
		if w and not w.Unloaded then pcall(function() w:Unload() end) end
	end
	table.clear(ZEC.Windows)
	self.CurrentWindow = nil
end
function ZEC:NotifyAll(opts)
	for _, w in ipairs(ZEC.Windows) do
		if w and not w.Unloaded then pcall(function() w:Notify(opts) end) end
	end
end
function ZEC:SetLocale(code)
	if ZEC.Locales[code] then ZEC.Locale = code end
end
return ZEC
