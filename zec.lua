local ENV = (type(getgenv) == "function" and getgenv()) or _G
if type(ENV.ZX9Cleanup) == "function" then pcall(ENV.ZX9Cleanup) end
ENV.ZX9Cleanup = nil

local SOLUI_URL  = "https://raw.githubusercontent.com/dfgththvdhdghvdth/Library-SOL/main/SolUI.lua"
local QUESTS_URL = "https://raw.githubusercontent.com/CFR-Executor/resources/refs/heads/main/bfquestdumpfull"
local CODES_URL  = "https://pastebin.com/raw/cLp2LXrs"
local REEXEC_SRC = [[ loadstring(game:HttpGet('https://pastebin.com/raw/TAxQY7uz'))() ]]

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local Lighting = game:GetService("Lighting")
local Workspace = workspace
local Player = Players.LocalPlayer

local function httpGet(url)
	local ok, res = pcall(function() return game:HttpGet(url) end)
	if ok and type(res) == "string" and #res > 0 then return res end
	return nil, tostring(res)
end

local function loadRemote(url, label)
	local src, err = httpGet(url)
	if not src then return nil, label .. ": download failed (" .. tostring(err) .. ")" end
	local loader = loadstring or load
	local fn, cerr = loader(src)
	if not fn then return nil, label .. ": compile error (" .. tostring(cerr) .. ")" end
	local ok, result = pcall(fn)
	if not ok then return nil, label .. ": runtime error (" .. tostring(result) .. ")" end
	return result
end

local Library, libErr = loadRemote(SOLUI_URL, "SolUI")
if type(Library) ~= "table" then
	warn("[ZX9] " .. tostring(libErr or "SolUI did not return a library"))
	return
end
if _G.ZX9Loaded then
	warn("[SOLhub] An older SOLhub instance without cleanup may still be running; rejoin for a clean state.")
end
_G.ZX9Loaded = true

local function notify(msg, kind, dur)
	pcall(function()
		Library:Notify({ Title = "SOLhub", Content = tostring(msg), Duration = dur or 4, Type = kind or "info" })
	end)
end

local function findPath(root, ...)
	local cur = root
	for _, name in ipairs({ ... }) do
		if not cur then return nil end
		cur = cur:FindFirstChild(name)
	end
	return cur
end

local function getCommF() return findPath(ReplicatedStorage, "Remotes", "CommF_") end

local function invokeCommF(...)
	local remote = getCommF()
	if not remote then return false, "CommF_ remote not found" end
	local args = table.pack(...)
	return pcall(function() return remote:InvokeServer(table.unpack(args, 1, args.n)) end)
end

----------------------------------------------------------------- state
local S = {
	running = true,
	autoAttack = false, autofarm = false, chestFarm = false, bountyFarm = false,
	autoStats = false, infJump = false, walkOnWater = false, antiAFK = false,
	highlight = false, autoBuso = false, fastMode = false, noDeathFx = false,
	reexecOnTeleport = false,
}
local Settings = { Distance = 50, AttackDelay = 0 }
local HIT_TAG = "4676ac1a" -- original value, not verified against the current game
local selectedWeaponType = "Melee"
local selectedStat = "Melee"
local addAmount = 1
local DEFAULT_SPEED = 16
local SetWalkSpeed = DEFAULT_SPEED

local connections = {}
local function connect(signal, fn)
	local c = signal:Connect(fn)
	table.insert(connections, c)
	return c
end

local warned = {}
local function warnOnce(key, msg, kind)
	if warned[key] then return end
	warned[key] = true
	warn("[SOLhub] " .. msg)
	notify(msg, kind or "warning", 5)
end

----------------------------------------------------------------- character
local Character, Humanoid, HumanoidRootPart
local charGen = 0
local highlightInst
local noclipSaved = {}
local anchoredSaved = {}

local function getChar()
	if Character and Character.Parent and Humanoid and Humanoid.Parent == Character
		and HumanoidRootPart and HumanoidRootPart.Parent == Character then
		return Character, Humanoid, HumanoidRootPart
	end
	return nil
end

local function applyHighlight()
	if highlightInst then pcall(function() highlightInst:Destroy() end) highlightInst = nil end
	if S.highlight and S.running and Character then
		local h = Instance.new("Highlight")
		h.FillColor = Color3.fromRGB(60, 179, 113)
		h.DepthMode = Enum.HighlightDepthMode.Occluded
		h.Parent = Character
		highlightInst = h
	end
end

local function tryBuso()
	if not (S.autoBuso and S.running and Character) then return end
	if Character:FindFirstChild("HasBuso") then return end
	task.spawn(function()
		local ok, err = invokeCommF("Buso")
		if not ok then warnOnce("buso", "Buso failed: " .. tostring(err)) end
	end)
end

local function bindCharacter(c)
	charGen = charGen + 1
	local gen = charGen
	Character, Humanoid, HumanoidRootPart = c, nil, nil
	noclipSaved, anchoredSaved = {}, {}
	task.spawn(function()
		local hum = c:WaitForChild("Humanoid", 15)
		local root = c:WaitForChild("HumanoidRootPart", 15)
		if gen ~= charGen or not S.running then return end
		if not (hum and root) then warnOnce("char", "Character parts not found (timeout).") return end
		Humanoid, HumanoidRootPart = hum, root
		applyHighlight()
		tryBuso()
	end)
end
if Player.Character then bindCharacter(Player.Character) end
connect(Player.CharacterAdded, bindCharacter)

----------------------------------------------------------------- movement helpers
local activeTween, activeGoal
local function cancelTween()
	if activeTween then pcall(function() activeTween:Cancel() end) end
	activeTween, activeGoal = nil, nil
end

local function moveTo(position)
	local _, _, root = getChar()
	if not root then return end
	if activeTween and activeGoal and activeTween.PlaybackState == Enum.PlaybackState.Playing
		and (activeGoal - position).Magnitude < 5 then
		return
	end
	cancelTween()
	local dur = math.max((root.Position - position).Magnitude / 350, 0.05)
	activeTween = TweenService:Create(root, TweenInfo.new(dur, Enum.EasingStyle.Linear), { CFrame = CFrame.new(position) })
	activeGoal = position
	activeTween:Play()
end

local function setRootCFrame(cf)
	local _, _, root = getChar()
	if not root or not cf then return false end
	cancelTween()
	root.CFrame = cf
	return true
end

local FLOAT_BV, FLOAT_BG = "FloatBV", "StabilizerBG"
local function attachFloat(root)
	if not root:FindFirstChild(FLOAT_BV) then
		local bv = Instance.new("BodyVelocity")
		bv.Name = FLOAT_BV
		bv.MaxForce = Vector3.new(1e9, 1e9, 1e9)
		bv.Velocity = Vector3.zero
		bv.Parent = root
	end
	if not root:FindFirstChild(FLOAT_BG) then
		local bg = Instance.new("BodyGyro")
		bg.Name = FLOAT_BG
		bg.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
		bg.CFrame = root.CFrame
		bg.Parent = root
	end
end
local function removeFloat()
	local root = HumanoidRootPart
	if not root then return end
	for _, n in ipairs({ FLOAT_BV, FLOAT_BG }) do
		local o = root:FindFirstChild(n)
		if o then o:Destroy() end
	end
end

local function applyNoclip(char)
	for _, p in ipairs(char:GetChildren()) do
		if p:IsA("BasePart") then
			if noclipSaved[p] == nil then noclipSaved[p] = p.CanCollide end
			p.CanCollide = false
		end
	end
end
local function restoreNoclip()
	for p, v in pairs(noclipSaved) do
		if p.Parent then pcall(function() p.CanCollide = v end) end
	end
	noclipSaved = {}
end

local function releaseAnchored()
	for p, v in pairs(anchoredSaved) do
		if p.Parent then pcall(function() p.Anchored = v end) end
	end
	anchoredSaved = {}
end
local function anchorTarget(part)
	if anchoredSaved[part] == nil then
		releaseAnchored()
		anchoredSaved[part] = part.Anchored
	end
	part.Anchored = true
end

----------------------------------------------------------------- islands / quests
local function isOnIsland(islandName)
	local _, _, root = getChar()
	local island = findPath(Workspace, "Map", islandName)
	if not (root and island) then return false end
	for _, part in ipairs(island:GetDescendants()) do
		if part:IsA("BasePart") then
			local rel = part.CFrame:PointToObjectSpace(root.Position)
			local half = part.Size / 2
			if math.abs(rel.X) <= half.X and math.abs(rel.Z) <= half.Z and rel.Y >= -50 and rel.Y <= half.Y + 50 then
				return true
			end
		end
	end
	return false
end

local function loadEnemy(enemyName)
	local spawns = findPath(Workspace, "_WorldOrigin", "EnemySpawns")
	if not spawns then return nil end
	for _, sp in ipairs(spawns:GetChildren()) do
		local clean = sp.Name:gsub("%[Lv%.%s*%d+%]%s*", ""):gsub("%s+$", "")
		if clean == enemyName and sp:IsA("BasePart") then
			moveTo(sp.Position + Vector3.new(0, 20, 0))
			return sp
		end
	end
	return nil
end

local function cfOf(...)
	local o = findPath(Workspace, ...)
	return o and o:IsA("BasePart") and o.CFrame or nil
end

local function teleportToIsland(island)
	local ok = true
	if island == "Fishmen" or island == "Fishman" then
		if isOnIsland("Fishmen") or isOnIsland("Fishman") then
			ok = setRootCFrame(cfOf("Map", "TeleportSpawn", "ExitPoint"))
		else
			ok = setRootCFrame(cfOf("Map", "TeleportSpawn", "EntrancePoint"))
		end
	elseif island == "SkyArea1" then
		ok = setRootCFrame(cfOf("Map", "SkyArea2", "PathwayHouse", "EntrancePoint"))
	elseif island == "SkyArea2" then
		ok = setRootCFrame(cfOf("Map", "SkyArea1", "PathwayTemple", "ExitPoint"))
	else
		local model = findPath(Workspace, "Map", island)
		if model then moveTo(model:GetPivot().Position + Vector3.new(0, 50, 0)) else ok = false end
	end
	if not ok then warnOnce("isl_" .. island, "Teleport point for " .. island .. " not found.") end
	print("Going to Island: " .. island)
end

local islandNames = {
	BanditQuest1 = "Windmill", MarineQuest = "MarineStart", JungleQuest = "Jungle",
	BuggyQuest1 = "Pirate", BuggyQuest2 = "Pirate", DesertQuest = "Desert", SnowQuest = "Ice",
	MarineQuest2 = "MarineBase", SkyQuest = "Sky", SkyQuest2 = "Sky", PrisonerQuest = "Prison",
	ImpelQuest = "Prison", ColosseumQuest = "Colosseum", MagmaQuest = "Magma", FishmanQuest = "Fishmen",
	SkyExp1Quest = "SkyArea1", SkyExp2Quest = "SkyArea2", FountainQuest = "Fountain",
}

local Quests, questsStatus, questsErr = nil, "idle", nil
local function validQuests(t)
	if type(t) ~= "table" then return false end
	for _, list in pairs(t) do
		if type(list) == "table" then
			for _, q in ipairs(list) do
				if type(q) == "table" and type(q.LevelReq) == "number" and type(q.Args) == "table" then return true end
			end
		end
	end
	return false
end
local function loadQuests()
	if questsStatus == "loading" or questsStatus == "ok" then return end
	questsStatus = "loading"
	local result, err = loadRemote(QUESTS_URL, "Quest data")
	if validQuests(result) then
		Quests, questsStatus = result, "ok"
	else
		questsStatus, questsErr = "error", err or "Quest data has an unexpected format"
	end
end
task.spawn(loadQuests)

local function getQuestFrame()
	return findPath(Player, "PlayerGui", "Main", "Quest")
end

local function selectQuest(level)
	local best, bestKey
	for key, list in pairs(Quests) do
		if type(list) == "table" then
			for _, q in ipairs(list) do
				if type(q) == "table" and type(q.LevelReq) == "number" and type(q.Args) == "table" and level >= q.LevelReq then
					if not best or q.LevelReq > best.LevelReq then best, bestKey = q, key end
				end
			end
		end
	end
	return best, bestKey
end

local function enemyExists(name)
	local enemies = Workspace:FindFirstChild("Enemies")
	if enemies and enemies:FindFirstChild(name) then return true end
	local spawns = findPath(Workspace, "_WorldOrigin", "EnemySpawns")
	if spawns then
		for _, sp in ipairs(spawns:GetChildren()) do
			if sp.Name:gsub("%[Lv%.%s*%d+%]%s*", ""):gsub("%s+$", "") == name then return true end
		end
	end
	return false
end

local lastQuestRequest = 0
local function getQuest()
	if questsStatus ~= "ok" then return nil end
	local levelObj = findPath(Player, "Data", "Level")
	if not levelObj then warnOnce("lvl", "Player level not found (Data.Level).") return nil end
	local quest, key = selectQuest(levelObj.Value)
	if not quest then warnOnce("noquest", "No quest found for your level.") return nil end
	local frame = getQuestFrame()
	local hasQuest = frame ~= nil and frame.Visible
	if not hasQuest and os.clock() - lastQuestRequest >= 3 then
		lastQuestRequest = os.clock()
		local ok, err = invokeCommF(table.unpack(quest.Args))
		if not ok then warnOnce("questreq", "Quest request failed: " .. tostring(err)) end
	end
	local enemyName
	if hasQuest then
		local title = findPath(frame, "Container", "QuestTitle", "Title")
		local parsed = title and title.Text:match("Defeat%s+%d+%s+(.+)%s+%(%d+/%d+%)")
		if parsed then
			if enemyExists(parsed) then enemyName = parsed
			elseif parsed:sub(-1) == "s" and enemyExists(parsed:sub(1, -2)) then enemyName = parsed:sub(1, -2)
			else enemyName = parsed end
		end
	end
	if not enemyName and type(quest.Task) == "table" then
		for name in pairs(quest.Task) do enemyName = name break end
	end
	local island = islandNames[key] or key
	if findPath(Workspace, "Map", island) and not isOnIsland(island) then
		teleportToIsland(island)
	end
	return { quest = quest, enemy = enemyName, island = island, levelReq = quest.LevelReq, args = quest.Args, hasQuest = hasQuest }
end

----------------------------------------------------------------- auto attack (single loop, shared ownership)
local attackLoopRunning = false
local function attackWanted()
	return S.running and (S.autoAttack or S.autofarm or S.bountyFarm)
end

local function getNet()
	local net = findPath(ReplicatedStorage, "Modules", "Net")
	return net and net:FindFirstChild("RE/RegisterAttack"), net and net:FindFirstChild("RE/RegisterHit")
end

local function equipWeapon(char, hum)
	local held = char:FindFirstChildOfClass("Tool")
	if held and held.ToolTip == selectedWeaponType then return end
	local backpack = Player:FindFirstChildOfClass("Backpack")
	if backpack then
		for _, tool in ipairs(backpack:GetChildren()) do
			if tool:IsA("Tool") and tool.ToolTip == selectedWeaponType then
				hum:EquipTool(tool)
				return
			end
		end
	end
	if held then hum:UnequipTools() end
end

local function attackStep()
	local char, hum, root = getChar()
	if not root or hum.Health <= 0 then return end
	local inRange = {}
	local function consider(model)
		local head = model:FindFirstChild("Head")
		local h = model:FindFirstChildOfClass("Humanoid")
		if head and h and h.Health > 0 then
			local d = (root.Position - head.Position).Magnitude
			if d <= Settings.Distance then table.insert(inRange, { model, head, d }) end
		end
	end
	local enemies = Workspace:FindFirstChild("Enemies")
	if enemies then for _, e in ipairs(enemies:GetChildren()) do consider(e) end end
	if S.bountyFarm then
		for _, p in ipairs(Players:GetPlayers()) do
			if p ~= Player and p.Character then consider(p.Character) end
		end
	end
	equipWeapon(char, hum)
	if #inRange == 0 then return end
	table.sort(inRange, function(a, b) return a[3] < b[3] end)
	local RegisterAttack, RegisterHit = getNet()
	if not (RegisterAttack and RegisterHit) then
		warnOnce("net", "Attack remotes not found; the game may have changed.", "error")
		return
	end
	local others = {}
	if inRange[2] then others = { { inRange[2][1], inRange[2][2] } } end
	RegisterAttack:FireServer(0)
	RegisterHit:FireServer(inRange[1][2], others, nil, HIT_TAG) -- explicit 4th arg (sparse unpack lost it)
end

local function ensureAttackLoop()
	if attackLoopRunning or not attackWanted() then return end
	attackLoopRunning = true
	task.spawn(function()
		while attackWanted() do
			local ok, err = pcall(attackStep)
			if not ok then warnOnce("atk", "Auto attack error: " .. tostring(err)) end
			task.wait(math.max(Settings.AttackDelay, 0))
		end
		attackLoopRunning = false
	end)
end

----------------------------------------------------------------- auto farm loop
local farm = { info = nil, target = nil, orbit = false, lastRefresh = 0, running = false }
local orbitRadius, orbitHeight, snapTime, orbitDistance = 10, 8, 1.5, 15
local snapIndex, lastSwitch = 1, os.clock()
local snapOffsets = {
	Vector3.new(orbitRadius, orbitHeight, 0), Vector3.new(0, orbitHeight, orbitRadius),
	Vector3.new(-orbitRadius, orbitHeight, 0), Vector3.new(0, orbitHeight, -orbitRadius),
}

local function stopFarmMotion()
	farm.target, farm.orbit = nil, false
	cancelTween()
	releaseAnchored()
end

local function farmStep()
	local _, hum, root = getChar()
	if not root or hum.Health <= 0 then stopFarmMotion() return end
	local frame = getQuestFrame()
	local hasQuest = frame ~= nil and frame.Visible
	if not farm.info or not farm.info.enemy or not hasQuest or not farm.info.hasQuest then
		if os.clock() - farm.lastRefresh >= 2 then
			farm.lastRefresh = os.clock()
			farm.info = getQuest()
		end
		if not hasQuest then stopFarmMotion() return end
	end
	local enemyName = farm.info and farm.info.enemy
	if not enemyName then return end
	local target
	local enemies = Workspace:FindFirstChild("Enemies")
	if enemies then
		for _, e in ipairs(enemies:GetChildren()) do
			local h = e:FindFirstChildOfClass("Humanoid")
			if e.Name == enemyName and h and h.Health > 0 and e:FindFirstChild("HumanoidRootPart") then target = e break end
		end
	end
	if target ~= farm.target then releaseAnchored() farm.orbit = false end
	farm.target = target
	if not target then loadEnemy(enemyName) return end
	local tpos = target.HumanoidRootPart.Position
	if (root.Position - tpos).Magnitude > orbitDistance then
		farm.orbit = false
		moveTo(tpos + Vector3.new(0, 10, 0))
	else
		cancelTween()
		farm.orbit = true
	end
end

local function ensureFarmLoop()
	if farm.running then return end
	farm.running = true
	task.spawn(function()
		if questsStatus ~= "ok" then
			if questsStatus == "error" then questsStatus = "idle" end
			loadQuests()
		end
		while S.autofarm and S.running do
			if questsStatus ~= "ok" then
				warnOnce("quests", "Quest data unavailable: " .. tostring(questsErr), "error")
				break
			end
			local ok, err = pcall(farmStep)
			if not ok then warnOnce("farm", "Auto farm error: " .. tostring(err)) end
			task.wait(0.15)
		end
		farm.running = false
		stopFarmMotion()
	end)
end

----------------------------------------------------------------- water walk / jump / anti afk
local waterWalk
local function setWaterWalk(on)
	if on and not waterWalk then
		waterWalk = Instance.new("Part")
		waterWalk.Name = "WaterWalk"
		waterWalk.Transparency = 1
		waterWalk.Size = Vector3.new(1000, 1, 1000)
		waterWalk.Anchored = true
		waterWalk.CanCollide = true
		waterWalk.Parent = Workspace
	elseif not on and waterWalk then
		waterWalk:Destroy()
		waterWalk = nil
	end
end

local holding, jumpLoop = false, false
local jumpAnim = Instance.new("Animation")
jumpAnim.AnimationId = "rbxassetid://9884586404"
local jumpTrack, jumpTrackAnimator
local function startJumpLoop()
	if jumpLoop then return end
	jumpLoop = true
	task.spawn(function()
		while holding and S.infJump and S.running do
			local _, hum = getChar()
			if hum then
				local animator = hum:FindFirstChildOfClass("Animator")
				if animator and animator ~= jumpTrackAnimator then
					local ok, tr = pcall(function() return animator:LoadAnimation(jumpAnim) end)
					jumpTrack = ok and tr or nil
					jumpTrackAnimator = animator
				end
				if jumpTrack then pcall(function() jumpTrack:Play() end) end
				hum:ChangeState(Enum.HumanoidStateType.Jumping)
			end
			task.wait(0.55)
		end
		jumpLoop = false
	end)
end
connect(UserInputService.InputBegan, function(input, gp)
	if not gp and input.KeyCode == Enum.KeyCode.Space then
		holding = true
		if S.infJump then startJumpLoop() end
	end
end)
connect(UserInputService.InputEnded, function(input)
	if input.KeyCode == Enum.KeyCode.Space then holding = false end
end)

local afkConn
local function setAntiAFK(on)
	if afkConn then afkConn:Disconnect() afkConn = nil end
	if on then
		afkConn = Player.Idled:Connect(function()
			pcall(function()
				local vu = game:GetService("VirtualUser")
				vu:CaptureController()
				vu:ClickButton2(Vector2.new(0, 0))
			end)
		end)
	end
end

----------------------------------------------------------------- auto stats (throttled, no Heartbeat spam)
local statsLoop = false
local function ensureStatsLoop()
	if statsLoop then return end
	statsLoop = true
	task.spawn(function()
		while S.autoStats and S.running do
			local points = findPath(Player, "Data", "Points")
			if not points or (tonumber(points.Value) or 0) > 0 then
				local ok, err = invokeCommF("AddPoint", selectedStat, addAmount)
				if not ok then warnOnce("stats", "AddPoint failed: " .. tostring(err)) end
			end
			task.wait(0.5)
		end
		statsLoop = false
	end)
end

----------------------------------------------------------------- heartbeat (no yields here)
connect(RunService.Heartbeat, function(dt)
	local ok, err = pcall(function()
		local char, hum, root = getChar()
		if (S.autofarm or S.bountyFarm) and root then attachFloat(root) else removeFloat() end
		if S.autofarm and char then
			applyNoclip(char)
			local t = farm.target
			local troot = farm.orbit and t and t.Parent and t:FindFirstChild("HumanoidRootPart")
			local th = troot and t:FindFirstChildOfClass("Humanoid")
			if troot and th and th.Health > 0 then
				if os.clock() - lastSwitch >= snapTime then
					snapIndex = (snapIndex % #snapOffsets) + 1
					lastSwitch = os.clock()
				end
				root.CFrame = CFrame.new(root.Position:Lerp(troot.Position + snapOffsets[snapIndex], 0.2))
				anchorTarget(troot)
			elseif farm.orbit then
				farm.orbit = false
				releaseAnchored()
			end
		elseif next(noclipSaved) then
			restoreNoclip()
		end
		-- speed: only adds what the humanoid does not already provide (was double movement)
		if not S.autofarm and hum and root then
			local dir = hum.MoveDirection
			local floating = root:FindFirstChild(FLOAT_BV) ~= nil
			if dir.Magnitude > 0 and (floating or SetWalkSpeed > DEFAULT_SPEED) then
				local extra = floating and SetWalkSpeed or (SetWalkSpeed - hum.WalkSpeed)
				if extra > 0 then root.CFrame = root.CFrame + dir * (extra * dt) end
			end
		end
		if waterWalk and root then
			waterWalk.Position = Vector3.new(root.Position.X, -4.5, root.Position.Z)
		end
	end)
	if not ok then warnOnce("hb", "Heartbeat error: " .. tostring(err)) end
end)

----------------------------------------------------------------- fast mode (reversible) / death fx / gui toggles
local fastSaved
local function setFastMode(on)
	if on and not fastSaved then
		fastSaved = { objs = {}, lighting = {}, terrain = {} }
		local saved = fastSaved
		task.spawn(function()
			for i, obj in ipairs(Workspace:GetDescendants()) do
				if fastSaved ~= saved then return end
				pcall(function()
					if obj:IsA("BasePart") then
						saved.objs[obj] = { Material = obj.Material, Reflectance = obj.Reflectance, CastShadow = obj.CastShadow }
						obj.Material = Enum.Material.SmoothPlastic
						obj.Reflectance = 0
						obj.CastShadow = false
					elseif obj:IsA("Decal") or obj:IsA("Texture") then
						saved.objs[obj] = { Transparency = obj.Transparency }
						obj.Transparency = 1
					elseif obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Beam") then
						saved.objs[obj] = { Enabled = obj.Enabled }
						obj.Enabled = false
					elseif obj:IsA("SurfaceAppearance") then
						saved.objs[obj] = { Parent = obj.Parent }
						obj.Parent = nil
					end
				end)
				if i % 3000 == 0 then task.wait() end
			end
		end)
		for _, k in ipairs({ "GlobalShadows", "FogEnd", "Brightness", "EnvironmentSpecularScale", "EnvironmentDiffuseScale" }) do
			pcall(function() saved.lighting[k] = Lighting[k] end)
		end
		pcall(function()
			Lighting.GlobalShadows = false
			Lighting.FogEnd = 9e9
			Lighting.Brightness = 1
			Lighting.EnvironmentSpecularScale = 0
			Lighting.EnvironmentDiffuseScale = 0
		end)
		local terrain = Workspace:FindFirstChildOfClass("Terrain")
		if terrain then
			for _, k in ipairs({ "WaterWaveSize", "WaterWaveSpeed", "WaterTransparency", "WaterReflectance" }) do
				pcall(function() saved.terrain[k] = terrain[k] terrain[k] = (k == "WaterTransparency") and 1 or 0 end)
			end
		end
	elseif not on and fastSaved then
		local saved = fastSaved
		fastSaved = nil
		for obj, props in pairs(saved.objs) do
			for k, v in pairs(props) do pcall(function() obj[k] = v end) end
		end
		for k, v in pairs(saved.lighting) do pcall(function() Lighting[k] = v end) end
		local terrain = Workspace:FindFirstChildOfClass("Terrain")
		if terrain then for k, v in pairs(saved.terrain) do pcall(function() terrain[k] = v end) end end
	end
end

local deathFx, deathFxParent
local function setNoDeathFx(on)
	if on then
		local container = findPath(ReplicatedStorage, "Effect", "Container")
		local d = container and container:FindFirstChild("Death")
		if d then deathFx, deathFxParent = d, container d.Parent = nil
		elseif not deathFx then notify("Death effect not found.", "warning") end
	elseif deathFx then
		pcall(function() deathFx.Parent = deathFxParent end)
		deathFx, deathFxParent = nil, nil
	end
end

local guiSaved = {}
local function flipEnabled(obj, label)
	if not obj then notify(label .. " not found.", "warning") return end
	if guiSaved[obj] == nil then guiSaved[obj] = obj.Enabled end
	obj.Enabled = not obj.Enabled
end

local function getQueue()
	return (type(queue_on_teleport) == "function" and queue_on_teleport)
		or (type(queueonteleport) == "function" and queueonteleport)
		or (type(syn) == "table" and type(syn.queue_on_teleport) == "function" and syn.queue_on_teleport)
end
local function queueReexec()
	if not S.reexecOnTeleport then return end
	local q = getQueue()
	if q then pcall(q, REEXEC_SRC) else notify("queue_on_teleport not supported by this executor.", "warning") end
end

local function getServers(placeId)
	local servers, cursor, pages = {}, nil, 0
	repeat
		pages = pages + 1
		local url = ("https://games.roblox.com/v1/games/%s/servers/Public?limit=100%s"):format(
			placeId, cursor and ("&cursor=" .. HttpService:UrlEncode(cursor)) or "")
		local raw = httpGet(url) -- HttpService:GetAsync is not allowed on the client
		if not raw then break end
		local ok, data = pcall(function() return HttpService:JSONDecode(raw) end)
		if not ok or type(data) ~= "table" or type(data.data) ~= "table" then break end
		for _, s in ipairs(data.data) do
			if s.id ~= game.JobId and tonumber(s.playing) and tonumber(s.maxPlayers) and s.playing < s.maxPlayers then
				table.insert(servers, s.id)
			end
		end
		cursor = data.nextPageCursor
	until not cursor or pages >= 5
	return servers
end

----------------------------------------------------------------- cleanup
local cleaned = false
local Window
local function cleanup()
	if cleaned then return end
	cleaned = true
	for k, v in pairs(S) do if type(v) == "boolean" then S[k] = false end end
	holding = false
	stopFarmMotion()
	removeFloat()
	restoreNoclip()
	setWaterWalk(false)
	setAntiAFK(false)
	setFastMode(false)
	setNoDeathFx(false)
	if highlightInst then pcall(function() highlightInst:Destroy() end) highlightInst = nil end
	for obj, v in pairs(guiSaved) do pcall(function() obj.Enabled = v end) end
	guiSaved = {}
	if jumpTrack then pcall(function() jumpTrack:Stop() jumpTrack:Destroy() end) jumpTrack = nil end
	pcall(function() jumpAnim:Destroy() end)
	for _, c in ipairs(connections) do pcall(function() c:Disconnect() end) end
	connections = {}
	_G.ZX9Loaded = false
	if ENV.ZX9Cleanup == cleanup then ENV.ZX9Cleanup = nil end
	if not Library.Unloaded and not Library._unloading then pcall(function() Library:Unload() end) end
end
ENV.ZX9Cleanup = cleanup
Library:OnUnload(cleanup)

----------------------------------------------------------------- UI
Window = Library:CreateWindow({ Title = "Blox Fruits", Subtitle = "", ConfigFolder = "SOLhub" })
local MainTab = Window:CreateTab({ Name = "Main", Icon = "home" })

local AutoFarmSection = MainTab:CreateSection({ Name = "Auto Farm" })
AutoFarmSection:CreateDropdown({
	Name = "Weapon Type", Options = { "Melee", "Sword" }, Default = "Melee", Flag = "WeaponType",
	Callback = function(v) if v then selectedWeaponType = v end end,
})
AutoFarmSection:CreateToggle({
	Name = "Auto Attack", Default = false, Flag = "AutoAttack",
	Callback = function(v) S.autoAttack = v ensureAttackLoop() end,
})
AutoFarmSection:CreateToggle({
	Name = "Auto Farm Level", Default = false, Flag = "AutoFarmLevel",
	Callback = function(v)
		S.autofarm = v
		farm.info = nil
		if v then ensureFarmLoop() ensureAttackLoop() else stopFarmMotion() end
	end,
})
AutoFarmSection:CreateToggle({
	Name = "Auto Farm Chests", Default = false, Flag = "AutoFarmChests",
	Callback = function(v)
		S.chestFarm = v
		if not v then return end
		task.spawn(function()
			local taken = {}
			while S.chestFarm and S.running do
				local models = Workspace:FindFirstChild("ChestModels")
				local _, _, root = getChar()
				if not models or not root or S.autofarm then
					task.wait(1)
				else
					for chest in pairs(taken) do if not chest.Parent then taken[chest] = nil end end
					local moved = false
					for _, chest in ipairs(models:GetChildren()) do
						if not S.chestFarm or S.autofarm then break end
						if not taken[chest] and chest:IsA("Model") and chest.Parent then
							taken[chest] = true
							if setRootCFrame(chest:GetPivot()) then moved = true end
							task.wait(0.1)
						end
					end
					task.wait(moved and 0.1 or 0.5)
				end
			end
		end)
	end,
})

local BountySection = MainTab:CreateSection({ Name = "Bounty Farm" })
BountySection:CreateToggle({
	Name = "Bounty Farm", Default = false, Flag = "BountyFarm",
	Description = "Attacks players in range; does not chase targets",
	Callback = function(v) S.bountyFarm = v ensureAttackLoop() end,
})

local PlayerSection = MainTab:CreateSection({ Name = "Player" })
PlayerSection:CreateSlider({
	Name = "WalkSpeed", Min = 16, Max = 325, Default = DEFAULT_SPEED, Increment = 1, Flag = "WalkSpeed",
	Callback = function(v) SetWalkSpeed = tonumber(v) or DEFAULT_SPEED end,
})
PlayerSection:CreateToggle({
	Name = "Infinite Jump", Default = false, Flag = "InfiniteJump",
	Callback = function(v) S.infJump = v if v and holding then startJumpLoop() end end,
})
PlayerSection:CreateDropdown({
	Name = "Stat", Options = { "Melee", "Defense", "Sword", "Gun", "Demon Fruit" }, Default = "Melee", Flag = "Stat",
	Callback = function(v) if v then selectedStat = v end end,
})
PlayerSection:CreateSlider({
	Name = "Stat Amount", Min = 1, Max = 10, Default = 1, Increment = 1, Flag = "StatAmount",
	Callback = function(v) addAmount = tonumber(v) or 1 end,
})
PlayerSection:CreateToggle({
	Name = "Auto Stats", Default = false, Flag = "AutoStats",
	Callback = function(v) S.autoStats = v if v then ensureStatsLoop() end end,
})
PlayerSection:CreateToggle({
	Name = "Walk on Water", Default = false, Flag = "WalkOnWater",
	Callback = function(v) S.walkOnWater = v setWaterWalk(v) end,
})
PlayerSection:CreateToggle({
	Name = "Character Highlight", Default = false, Flag = "Highlight",
	Callback = function(v) S.highlight = v applyHighlight() end,
})
PlayerSection:CreateToggle({
	Name = "Auto Buso", Default = false, Flag = "AutoBuso",
	Callback = function(v) S.autoBuso = v tryBuso() end,
})

local MiscSection = MainTab:CreateSection({ Name = "Misc" })
MiscSection:CreateButton({
	Name = "Toggle Damage UI",
	Callback = function() flipEnabled(findPath(ReplicatedStorage, "Assets", "GUI", "DamageCounter"), "DamageCounter") end,
})
MiscSection:CreateButton({
	Name = "Toggle Notifications",
	Callback = function() flipEnabled(findPath(Player, "PlayerGui", "Notifications"), "Notifications GUI") end,
})
local redeeming = false
MiscSection:CreateButton({
	Name = "Redeem All Codes",
	Callback = function()
		if redeeming then return end
		redeeming = true
		task.spawn(function()
			local raw, err = httpGet(CODES_URL)
			local remote = findPath(ReplicatedStorage, "Remotes", "Redeem")
			if not raw then notify("Could not download codes: " .. tostring(err), "error")
			elseif not remote then notify("Redeem remote not found.", "error")
			else
				local n = 0
				for code in raw:gmatch("[^\r\n]+") do
					code = code:match("^%s*(.-)%s*$")
					if code ~= "" and S.running then
						local ok, res = pcall(function() return remote:InvokeServer(code) end)
						print("Redeeming:", code, ok, res or "")
						n = n + 1
						task.wait(0.3)
					end
				end
				notify("Tried " .. n .. " codes (see F9 console).", "success")
			end
			redeeming = false
		end)
	end,
})
MiscSection:CreateToggle({
	Name = "Re-execute on Teleport", Default = false, Flag = "ReexecTeleport",
	Description = "Queues the original pastebin loader (unverified)",
	Callback = function(v) S.reexecOnTeleport = v end,
})
MiscSection:CreateButton({
	Name = "Rejoin",
	Callback = function()
		queueReexec()
		local ok, err = pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, Player) end)
		if not ok then notify("Rejoin failed: " .. tostring(err), "error") end
	end,
})
local hopping = false
MiscSection:CreateButton({
	Name = "Server Hop",
	Callback = function()
		if hopping then return end
		hopping = true
		task.spawn(function()
			queueReexec()
			local servers = getServers(game.PlaceId)
			local ok, err = pcall(function()
				if #servers > 0 then
					TeleportService:TeleportToPlaceInstance(game.PlaceId, servers[math.random(#servers)], Player)
				else
					TeleportService:Teleport(game.PlaceId, Player)
				end
			end)
			if not ok then notify("Server hop failed: " .. tostring(err), "error") end
			hopping = false
		end)
	end,
})
MiscSection:CreateToggle({
	Name = "Anti AFK", Default = false, Flag = "AntiAFK",
	Callback = function(v) S.antiAFK = v setAntiAFK(v) end,
})
MiscSection:CreateToggle({
	Name = "Fast Mode", Default = false, Flag = "FastMode",
	Description = "Turning off restores saved properties",
	Callback = function(v) S.fastMode = v setFastMode(v) end,
})
MiscSection:CreateToggle({
	Name = "Remove Death Effect", Default = false, Flag = "NoDeathFx",
	Callback = function(v) S.noDeathFx = v setNoDeathFx(v) end,
})
MiscSection:CreateButton({
	Name = "Unload SOLhub", Confirm = true,
	Callback = function() cleanup() end,
})
