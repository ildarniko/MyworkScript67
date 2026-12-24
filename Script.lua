-- MyWork | MM2 (by t.me/xhipsnews) - v7.2 RU / Fixed Scroll To End / Anti-Fling / Animations
if _G.__MyWorkLoaded then return end
_G.__MyWorkLoaded = true

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local StarterGui = game:GetService("StarterGui")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TextChatService = game:GetService("TextChatService")
local SoundService = game:GetService("SoundService")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

local VERSION_TEXT = "v7.2"
local TG_LINK = "t.me/xhipsnews"
local ADMIN_KEY = "ADMIN_KEY"
local STORE_FILE = "MyWork_MM2_Store.json"
local CFG_FILE = "MyWork_MM2_Config.json"

local function getGuiParent()
	if typeof(gethui) == "function" then
		local ok, res = pcall(gethui)
		if ok and res then return res end
	end
	local ok, cg = pcall(function() return CoreGui end)
	if ok and cg then return cg end
	return LocalPlayer:WaitForChild("PlayerGui")
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MyWork_MM2_UI"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = getGuiParent()

local Themes = {
	Crimson = {
		WinBg = Color3.fromRGB(26, 13, 16), SideBg = Color3.fromRGB(19, 9, 12),
		CardBg = Color3.fromRGB(46, 21, 26), CardAct = Color3.fromRGB(76, 34, 42),
		PillBg = Color3.fromRGB(90, 42, 50), Border = Color3.fromRGB(142, 74, 84),
		Text = Color3.fromRGB(246, 236, 238), Muted = Color3.fromRGB(176, 142, 148),
		Accent = Color3.fromRGB(255, 78, 108), KnobOn = Color3.fromRGB(248, 248, 250), KnobOff = Color3.fromRGB(108, 80, 86),
	},
	Obsidian = {
		WinBg = Color3.fromRGB(14, 14, 16), SideBg = Color3.fromRGB(9, 9, 11),
		CardBg = Color3.fromRGB(26, 26, 30), CardAct = Color3.fromRGB(44, 44, 52),
		PillBg = Color3.fromRGB(56, 56, 66), Border = Color3.fromRGB(92, 92, 106),
		Text = Color3.fromRGB(244, 244, 246), Muted = Color3.fromRGB(148, 148, 158),
		Accent = Color3.fromRGB(220, 220, 230), KnobOn = Color3.fromRGB(245, 245, 245), KnobOff = Color3.fromRGB(74, 74, 84),
	},
	Snow = {
		WinBg = Color3.fromRGB(242, 246, 252), SideBg = Color3.fromRGB(226, 232, 242),
		CardBg = Color3.fromRGB(255, 255, 255), CardAct = Color3.fromRGB(205, 218, 238),
		PillBg = Color3.fromRGB(192, 208, 232), Border = Color3.fromRGB(148, 168, 198),
		Text = Color3.fromRGB(18, 24, 34), Muted = Color3.fromRGB(84, 98, 120),
		Accent = Color3.fromRGB(37, 99, 235), KnobOn = Color3.fromRGB(24, 32, 46), KnobOff = Color3.fromRGB(168, 180, 198),
	},
	Cobalt = {
		WinBg = Color3.fromRGB(13, 20, 34), SideBg = Color3.fromRGB(9, 14, 25),
		CardBg = Color3.fromRGB(22, 35, 58), CardAct = Color3.fromRGB(34, 56, 94),
		PillBg = Color3.fromRGB(44, 72, 120), Border = Color3.fromRGB(78, 124, 198),
		Text = Color3.fromRGB(232, 242, 255), Muted = Color3.fromRGB(138, 166, 208),
		Accent = Color3.fromRGB(59, 130, 246), KnobOn = Color3.fromRGB(235, 244, 255), KnobOff = Color3.fromRGB(64, 92, 134),
	},
	Violet = {
		WinBg = Color3.fromRGB(22, 14, 34), SideBg = Color3.fromRGB(15, 9, 24),
		CardBg = Color3.fromRGB(38, 24, 58), CardAct = Color3.fromRGB(62, 38, 94),
		PillBg = Color3.fromRGB(78, 48, 118), Border = Color3.fromRGB(132, 86, 190),
		Text = Color3.fromRGB(244, 236, 255), Muted = Color3.fromRGB(172, 146, 204),
		Accent = Color3.fromRGB(168, 85, 247), KnobOn = Color3.fromRGB(246, 240, 255), KnobOff = Color3.fromRGB(94, 72, 122),
	},
	Emerald = {
		WinBg = Color3.fromRGB(12, 26, 22), SideBg = Color3.fromRGB(8, 18, 15),
		CardBg = Color3.fromRGB(20, 44, 37), CardAct = Color3.fromRGB(30, 72, 59),
		PillBg = Color3.fromRGB(38, 90, 74), Border = Color3.fromRGB(66, 156, 128),
		Text = Color3.fromRGB(232, 250, 244), Muted = Color3.fromRGB(134, 186, 168),
		Accent = Color3.fromRGB(16, 185, 129), KnobOn = Color3.fromRGB(236, 255, 248), KnobOff = Color3.fromRGB(58, 98, 85),
	},
	Amber = {
		WinBg = Color3.fromRGB(26, 20, 11), SideBg = Color3.fromRGB(18, 13, 7),
		CardBg = Color3.fromRGB(46, 35, 18), CardAct = Color3.fromRGB(76, 58, 28),
		PillBg = Color3.fromRGB(96, 72, 34), Border = Color3.fromRGB(176, 132, 58),
		Text = Color3.fromRGB(254, 246, 228), Muted = Color3.fromRGB(196, 174, 130),
		Accent = Color3.fromRGB(245, 158, 11), KnobOn = Color3.fromRGB(255, 248, 232), KnobOff = Color3.fromRGB(108, 88, 56),
	},
	Rose = {
		WinBg = Color3.fromRGB(28, 14, 22), SideBg = Color3.fromRGB(20, 9, 15),
		CardBg = Color3.fromRGB(50, 24, 38), CardAct = Color3.fromRGB(82, 38, 62),
		PillBg = Color3.fromRGB(104, 48, 78), Border = Color3.fromRGB(198, 92, 146),
		Text = Color3.fromRGB(255, 238, 246), Muted = Color3.fromRGB(198, 150, 174),
		Accent = Color3.fromRGB(244, 63, 94), KnobOn = Color3.fromRGB(255, 244, 250), KnobOff = Color3.fromRGB(118, 78, 98),
	},
}

local C = {
	WinBg = Themes.Crimson.WinBg, SideBg = Themes.Crimson.SideBg, CardBg = Themes.Crimson.CardBg,
	CardAct = Themes.Crimson.CardAct, PillBg = Themes.Crimson.PillBg, Border = Themes.Crimson.Border,
	Text = Themes.Crimson.Text, Muted = Themes.Crimson.Muted, Accent = Themes.Crimson.Accent,
	Green = Color3.fromRGB(34, 197, 94), Red = Color3.fromRGB(239, 68, 68), Blue = Color3.fromRGB(59, 130, 246),
	KnobOn = Themes.Crimson.KnobOn, KnobOff = Themes.Crimson.KnobOff,
}

local function corner(inst, r)
	local u = Instance.new("UICorner"); u.CornerRadius = UDim.new(0, r); u.Parent = inst; return u
end
local function stroke(inst, col, th, tr)
	local s = Instance.new("UIStroke"); s.Color = col or C.Border; s.Thickness = th or 1; s.Transparency = tr or 0.45
	s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border; s.Parent = inst; return s
end
local function notify(title, text)
	pcall(function() StarterGui:SetCore("SendNotification", { Title = title, Text = text, Duration = 2.2 }) end)
end

-- Хранилище ключей
local Store = _G.__MyWorkStore or { issuedKeys = {} }
_G.__MyWorkStore = Store
if typeof(isfile) == "function" and typeof(readfile) == "function" then
	pcall(function()
		if isfile(STORE_FILE) then
			local dec = HttpService:JSONDecode(readfile(STORE_FILE))
			if type(dec) == "table" then Store.issuedKeys = type(dec.issuedKeys) == "table" and dec.issuedKeys or {} end
		end
	end)
end
local function saveStore()
	if typeof(writefile) == "function" then pcall(function() writefile(STORE_FILE, HttpService:JSONEncode(Store)) end) end
end
local function authKey(raw)
	local k = string.gsub(tostring(raw or ""), "^%s*(.-)%s*$", "%1")
	local now = os.time()
	if k == ADMIN_KEY then return true, "ADMIN", "АДМИН" end
	local custom = Store.issuedKeys[k]
	if custom then
		if custom.expiresAt and custom.expiresAt <= now then return false, nil, "Ключ истёк" end
		return true, "USER", custom.label or "КЛЮЧ"
	end
	return false, nil, "Неверный ключ"
end

-- Размытие
local Blur = Lighting:FindFirstChild("MyWork_Blur")
if not Blur then
	pcall(function()
		local b = Instance.new("BlurEffect"); b.Name = "MyWork_Blur"; b.Size = 0; b.Parent = Lighting; Blur = b
	end)
end
local function setBlur(on)
	if Blur then pcall(function() TweenService:Create(Blur, TweenInfo.new(0.24, Enum.EasingStyle.Quad), { Size = on and 6 or 0 }):Play() end) end
end

local Cfg = {
	walkSpeed = 16, jumpPower = 50, hipHeight = 0, noclip = false, infJump = false, fly = false, flySpeed = 45,
	sprintBoost = false, slowFall = false, freezePos = false, autoJump = false, antiSit = true, autoEquipWeapon = false,
	grabMode = "Обычный", grabKey = Enum.KeyCode.R, grabKeyEnabled = false, autoGrab = false, gunEsp = true, gunAlert = true,
	autoTpGunOnSpawn = false, safeReturnDelay = 0.14, tpOffset = 4, grabNotify = true, savedCFrame = nil,
	aimbot = false, aimMode = "Плавный", aimSmooth = 0.35, aimFov = 180, aimRole = "Все", aimPart = "Head",
	aimWallCheck = false, aimTriggerTap = false, aimShowFov = false, aimFovColor = "Акцент", aimPredict = false, aimSkipDead = true,
	spinBot = false, spinSpeed = 20, antiFling = true, safePlatform = false, spectatorMode = false, antiVoid = true,
	orbitMurder = false, lowGravity = false, antiCamShake = true,
	whMaster = true, whHighlights = true, whTracers = false, whNames = true, whRolesTag = true, whDistance = true, whHealth = true,
	whMurderOnly = false, whSheriffOnly = false, whOutline = true, whFillAlpha = 0.65, whPulse = false,
	camFov = 70, fullBright = false, crosshair = false, noFog = false, nightMode = false, disablePostFx = false, colorBoost = false,
	snow = false, rain = false, killFx = true, deathFx = true, weatherCount = 48, snowWind = 28, rainAngle = 0.18, hitFlash = true,
	autoCoinFarm = false, coinDelay = 0.55, coinSafeY = 2.6, coinMaxDist = 110, coinAvoidMurder = true, coinSafeRadius = 22,
	coinSkipFar = false, coinReturnSpawn = false, coinNearestFirst = true, coinAutoPause = true,
	chatSpam = false, chatMinDelay = 7.5, chatMaxDelay = 13.0, chatAntiBanTag = true, chatQuietInCombat = false, chatLastIdx = 0,
	antiAfk = true, fpsBoost = false, muteSounds = false, autoRejoinOnKick = false,
	uiScale = 1.0, winAlpha = 0.14, cornerRadius = 18, wmStyle = "Тег", theme = "Crimson",
	activeTab = "Телепорт", role = "GUEST", badgeText = "ЗАКРЫТО",
	adminSpeedCap = 120, adminGodWalk = false,
}

-- Ватермарк по центру сверху
local Watermark = Instance.new("TextButton")
Watermark.Name = "MyWorkWatermark"; Watermark.AnchorPoint = Vector2.new(0.5, 0); Watermark.Position = UDim2.new(0.5, 0, 0, -40)
Watermark.Size = UDim2.fromOffset(264, 26); Watermark.BackgroundColor3 = C.WinBg; Watermark.BackgroundTransparency = 0.16
Watermark.BorderSizePixel = 0; Watermark.AutoButtonColor = false; Watermark.Text = ""; Watermark.ZIndex = 60; Watermark.Parent = ScreenGui
corner(Watermark, 8); local WmStroke = stroke(Watermark, C.Accent, 1, 0.22)

local WmLeftBar = Instance.new("Frame"); WmLeftBar.Size = UDim2.new(0, 3, 0.65, 0); WmLeftBar.Position = UDim2.new(0, 4, 0.175, 0); WmLeftBar.BackgroundColor3 = C.Accent; WmLeftBar.BorderSizePixel = 0; WmLeftBar.Parent = Watermark; corner(WmLeftBar, 2)
local WmRightBar = Instance.new("Frame"); WmRightBar.Size = UDim2.new(0, 3, 0.65, 0); WmRightBar.Position = UDim2.new(1, -7, 0.175, 0); WmRightBar.BackgroundColor3 = C.Accent; WmRightBar.BorderSizePixel = 0; WmRightBar.Parent = Watermark; corner(WmRightBar, 2)
local WmLabel = Instance.new("TextLabel"); WmLabel.Size = UDim2.fromScale(1, 1); WmLabel.BackgroundTransparency = 1; WmLabel.Font = Enum.Font.Code; WmLabel.TextSize = 11; WmLabel.TextColor3 = C.Text; WmLabel.Text = "[ MW ]  MM2  |  60 FPS"; WmLabel.Parent = Watermark

-- Эффекты убийства/смерти
local FxLayer = Instance.new("Frame"); FxLayer.Name = "MyWork_FX"; FxLayer.Size = UDim2.fromScale(1, 1); FxLayer.BackgroundTransparency = 1; FxLayer.ZIndex = 55; FxLayer.Parent = ScreenGui
local Flash = Instance.new("Frame"); Flash.Size = UDim2.fromScale(1, 1); Flash.BackgroundTransparency = 1; Flash.Parent = FxLayer
local Banner = Instance.new("TextLabel")
Banner.AnchorPoint = Vector2.new(0.5, 0.5); Banner.Position = UDim2.new(0.5, 0, 0.36, 0); Banner.Size = UDim2.fromOffset(260, 42)
Banner.BackgroundColor3 = C.SideBg; Banner.BackgroundTransparency = 1; Banner.TextTransparency = 1; Banner.Font = Enum.Font.GothamBold; Banner.TextSize = 20; Banner.TextColor3 = C.Text; Banner.Parent = FxLayer
corner(Banner, 10)

local function playPulse(color, text)
	Flash.BackgroundColor3 = color; Flash.BackgroundTransparency = Cfg.hitFlash and 0.72 or 1
	Banner.Text = text; Banner.TextTransparency = 0; Banner.BackgroundTransparency = 0.25
	TweenService:Create(Flash, TweenInfo.new(0.45, Enum.EasingStyle.Quad), { BackgroundTransparency = 1 }):Play()
	TweenService:Create(Banner, TweenInfo.new(0.75, Enum.EasingStyle.Quint), { Position = UDim2.new(0.5, 0, 0.30, 0), TextTransparency = 1, BackgroundTransparency = 1 }):Play()
	task.delay(0.76, function() Banner.Position = UDim2.new(0.5, 0, 0.36, 0) end)
end
local function triggerVisualKill(label) if Cfg.killFx then playPulse(C.Green, label or "УБИЙСТВО") end end
local function triggerVisualDeath(label) if Cfg.deathFx then playPulse(C.Red, label or "СМЕРТЬ") end end
_G.MyWorkTriggerKill = triggerVisualKill; _G.MyWorkTriggerDeath = triggerVisualDeath

-- Главное окно
local Window = Instance.new("Frame")
Window.Name = "MyWorkWindow"; Window.AnchorPoint = Vector2.new(0.5, 0.5); Window.Position = UDim2.new(0.5, 0, 0.55, 0)
Window.Size = UDim2.fromOffset(705, 434); Window.BackgroundColor3 = C.WinBg; Window.BackgroundTransparency = Cfg.winAlpha
Window.Visible = false; Window.Active = true; Window.ClipsDescendants = true; Window.ZIndex = 20; Window.Parent = ScreenGui
local WinCorner = corner(Window, Cfg.cornerRadius); local WinStroke = stroke(Window, C.Border, 1.25, 0.3)

local Scale = Instance.new("UIScale"); Scale.Parent = Window
local function computedScale()
	local vp = Camera.ViewportSize
	local fit = math.min((vp.X - 16) / 705, (vp.Y - 56) / 434, 1)
	return math.clamp(fit * Cfg.uiScale, 0.45, 1.35)
end
Scale.Scale = computedScale()

local Tabs, TabBtns = {}, {}; local AdminTabBtn = nil
local Content -- объявляем заранее для syncCanvas

local function syncCanvas()
	if not Content then return end
	local total = 0
	local visibleCount = 0
	local list = Tabs[Cfg.activeTab] or {}
	for _, w in ipairs(list) do
		if w.Visible then
			visibleCount += 1
			local h = w.Size.Y.Offset
			if h <= 0 then h = w.AbsoluteSize.Y end
			total += h
		end
	end
	if visibleCount > 1 then
		total += (visibleCount - 1) * 7
	end
	Content.CanvasSize = UDim2.fromOffset(0, total + 76)
end

local unlocked = false; local unlockTime = 0; local animToken = 0
local function openWindow()
	if not unlocked then return end
	animToken += 1; local tok = animToken
	Window.Visible = true; Window.Position = UDim2.new(0.5, 0, 0.63, 0); Scale.Scale = math.max(0.25, computedScale() * 0.85)
	TweenService:Create(Window, TweenInfo.new(0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Position = UDim2.new(0.5, 0, 0.55, 0) }):Play()
	TweenService:Create(Scale, TweenInfo.new(0.28, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = computedScale() }):Play()
	setBlur(true)
	task.delay(0.08, syncCanvas)
	task.delay(0.32, function() if tok == animToken and Window.Visible then Scale.Scale = computedScale(); syncCanvas() end end)
end
local function exitWindow()
	animToken += 1; local tok = animToken
	local t1 = TweenService:Create(Window, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Position = UDim2.new(0.5, 0, 0.62, 0) })
	local t2 = TweenService:Create(Scale, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Scale = math.max(0.25, computedScale() * 0.9) })
	t1:Play(); t2:Play()
	t1.Completed:Once(function() if tok == animToken then Window.Visible = false; Window.Position = UDim2.new(0.5, 0, 0.55, 0); setBlur(false) end end)
end

Camera:GetPropertyChangedSignal("ViewportSize"):Connect(function()
	if Window.Visible then Scale.Scale = computedScale(); syncCanvas() end
end)

-- Шапка + плавное перетаскивание
local Header = Instance.new("Frame"); Header.Size = UDim2.new(1, 0, 0, 50); Header.BackgroundColor3 = C.SideBg; Header.BackgroundTransparency = 0.25; Header.Parent = Window; local HeadCorner = corner(Header, Cfg.cornerRadius)
local Title = Instance.new("TextLabel"); Title.Position = UDim2.fromOffset(18, 6); Title.Size = UDim2.fromOffset(145, 20); Title.BackgroundTransparency = 1; Title.TextXAlignment = Enum.TextXAlignment.Left; Title.Font = Enum.Font.GothamBold; Title.TextSize = 15.5; Title.TextColor3 = C.Text; Title.Text = "MyWork MM2"; Title.Parent = Header
local Author = Instance.new("TextLabel"); Author.Position = UDim2.fromOffset(18, 26); Author.Size = UDim2.fromOffset(165, 16); Author.BackgroundTransparency = 1; Author.TextXAlignment = Enum.TextXAlignment.Left; Author.Font = Enum.Font.Gotham; Author.TextSize = 11; Author.TextColor3 = C.Accent; Author.Text = TG_LINK; Author.Parent = Header
local VerBadge = Instance.new("TextLabel"); VerBadge.Position = UDim2.fromOffset(172, 13); VerBadge.Size = UDim2.fromOffset(52, 24); VerBadge.BackgroundColor3 = C.Green; VerBadge.Font = Enum.Font.GothamBold; VerBadge.TextSize = 11.5; VerBadge.TextColor3 = Color3.fromRGB(10, 26, 14); VerBadge.Text = VERSION_TEXT; VerBadge.Parent = Header; corner(VerBadge, 12)
local CloseX = Instance.new("TextButton"); CloseX.Size = UDim2.fromOffset(32, 30); CloseX.Position = UDim2.new(1, -44, 0, 10); CloseX.BackgroundColor3 = C.CardBg; CloseX.BackgroundTransparency = 0.35; CloseX.Font = Enum.Font.GothamBold; CloseX.TextSize = 14; CloseX.TextColor3 = C.Text; CloseX.Text = "x"; CloseX.Parent = Header; corner(CloseX, 9); stroke(CloseX, C.Border, 1, 0.5); CloseX.MouseButton1Click:Connect(exitWindow)

do
	local dragging, dragStart, startPos = false, nil, nil
	Header.InputBegan:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
			dragging = true; dragStart = inp.Position; startPos = Window.Position
		end
	end)
	UserInputService.InputChanged:Connect(function(inp)
		if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
			local delta = inp.Position - dragStart
			Window.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
		end
	end)
	UserInputService.InputEnded:Connect(function(inp)
		if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then dragging = false end
	end)
end

-- Боковое меню
local Sidebar = Instance.new("Frame"); Sidebar.Position = UDim2.fromOffset(0, 50); Sidebar.Size = UDim2.new(0, 182, 1, -50); Sidebar.BackgroundColor3 = C.SideBg; Sidebar.BackgroundTransparency = 0.25; Sidebar.Parent = Window
local SideScroll = Instance.new("ScrollingFrame"); SideScroll.Position = UDim2.fromOffset(8, 8); SideScroll.Size = UDim2.new(1, -16, 1, -78); SideScroll.BackgroundTransparency = 1; SideScroll.ScrollBarThickness = 2; SideScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y; SideScroll.CanvasSize = UDim2.fromOffset(0, 0); SideScroll.Parent = Sidebar
Instance.new("UIListLayout", SideScroll).Padding = UDim.new(0, 4)

local Profile = Instance.new("Frame"); Profile.Position = UDim2.new(0, 8, 1, -64); Profile.Size = UDim2.new(1, -16, 0, 54); Profile.BackgroundColor3 = C.CardBg; Profile.BackgroundTransparency = 0.35; Profile.Parent = Sidebar; corner(Profile, 12)
local ProfStroke = stroke(Profile, C.Border, 1, 0.55)
local Avatar = Instance.new("ImageLabel"); Avatar.Size = UDim2.fromOffset(38, 38); Avatar.Position = UDim2.fromOffset(8, 8); Avatar.BackgroundColor3 = C.PillBg; Avatar.Image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(LocalPlayer.UserId) .. "&w=150&h=150"; Avatar.Parent = Profile; corner(Avatar, 19)
local PName = Instance.new("TextLabel"); PName.Position = UDim2.fromOffset(54, 8); PName.Size = UDim2.new(1, -60, 0, 18); PName.BackgroundTransparency = 1; PName.TextXAlignment = Enum.TextXAlignment.Left; PName.Font = Enum.Font.GothamBold; PName.TextSize = 12; PName.TextColor3 = C.Text; PName.Text = LocalPlayer.Name; PName.Parent = Profile
local PSub = Instance.new("TextLabel"); PSub.Position = UDim2.fromOffset(54, 26); PSub.Size = UDim2.new(1, -60, 0, 16); PSub.BackgroundTransparency = 1; PSub.TextXAlignment = Enum.TextXAlignment.Left; PSub.Font = Enum.Font.Gotham; PSub.TextSize = 10; PSub.TextColor3 = C.Muted; PSub.Text = "ЗАКРЫТО"; PSub.Parent = Profile

-- Контент с честным расчётом скролла до самого конца
Content = Instance.new("ScrollingFrame")
Content.Position = UDim2.fromOffset(194, 60)
Content.Size = UDim2.new(1, -206, 1, -72)
Content.BackgroundTransparency = 1
Content.Active = true
Content.ClipsDescendants = true
Content.ScrollBarThickness = 5
Content.ScrollBarImageColor3 = C.Accent
Content.ScrollBarImageTransparency = 0.25
Content.ScrollingDirection = Enum.ScrollingDirection.Y
Content.ElasticBehavior = Enum.ElasticBehavior.WhenScrollable
Content.CanvasSize = UDim2.fromOffset(0, 600)
Content.Parent = Window

local ContentLayout = Instance.new("UIListLayout", Content)
ContentLayout.Padding = UDim.new(0, 7)
ContentLayout.SortOrder = Enum.SortOrder.LayoutOrder

local ContentPad = Instance.new("UIPadding", Content)
ContentPad.PaddingBottom = UDim.new(0, 48)
ContentPad.PaddingRight = UDim.new(0, 6)

local themedFrames, themedLabels, themedPills, themedStrokes, themedToggles = {}, {}, {}, {}, {}

local function switchTab(name)
	if name == "Админка" and Cfg.role ~= "ADMIN" then return end
	Cfg.activeTab = name
	for tName, list in pairs(Tabs) do
		for _, w in ipairs(list) do
			w.Visible = (tName == name)
		end
	end
	for tName, btn in pairs(TabBtns) do
		local act = (tName == name)
		TweenService:Create(btn, TweenInfo.new(0.18, Enum.EasingStyle.Quad), { BackgroundTransparency = act and 0.25 or 1, TextColor3 = act and C.Text or C.Muted }):Play()
		btn.BackgroundColor3 = act and C.CardAct or C.SideBg
	end
	Content.CanvasPosition = Vector2.zero
	syncCanvas()
	task.defer(syncCanvas)
end

local tabNames = { "Персонаж", "Телепорт", "Бой", "Троллинг", "Валлхак", "Визуал", "Автофарм", "Другое", "Настройки", "Админка" }
for _, name in ipairs(tabNames) do
	Tabs[name] = {}
	local b = Instance.new("TextButton"); b.Size = UDim2.new(1, 0, 0, 34); b.BackgroundTransparency = 1; b.TextXAlignment = Enum.TextXAlignment.Left; b.Font = Enum.Font.GothamMedium; b.TextSize = 13; b.TextColor3 = C.Muted; b.Text = "   " .. name; b.Parent = SideScroll
	corner(b, 10); TabBtns[name] = b
	if name == "Админка" then AdminTabBtn = b; b.Visible = false end
	b.MouseButton1Click:Connect(function() switchTab(name) end)
end

local orderCounter = 0
local function addW(tab, w)
	orderCounter += 1
	w.LayoutOrder = orderCounter
	w.Parent = Content
	table.insert(Tabs[tab], w)
end
local function sec(t) local l = Instance.new("TextLabel"); l.Size = UDim2.new(1, -6, 0, 22); l.BackgroundTransparency = 1; l.TextXAlignment = Enum.TextXAlignment.Left; l.Font = Enum.Font.GothamBold; l.TextSize = 14; l.TextColor3 = C.Text; l.Text = t; table.insert(themedLabels, l); return l end
local function card(h)
	local f = Instance.new("Frame"); f.Size = UDim2.new(1, -12, 0, h or 44); f.BackgroundColor3 = C.CardBg; f.BackgroundTransparency = 0.25; corner(f, 11)
	local s = stroke(f, C.Border, 1, 0.62); table.insert(themedFrames, f); table.insert(themedStrokes, s); return f
end

local function tog(title, getV, setV)
	local f = card(44)
	local l = Instance.new("TextLabel"); l.Position = UDim2.fromOffset(14, 0); l.Size = UDim2.new(1, -86, 1, 0); l.BackgroundTransparency = 1; l.TextXAlignment = Enum.TextXAlignment.Left; l.Font = Enum.Font.GothamMedium; l.TextSize = 13; l.TextColor3 = C.Text; l.Text = title; l.Parent = f; table.insert(themedLabels, l)
	local tr = Instance.new("TextButton"); tr.AnchorPoint = Vector2.new(1, 0.5); tr.Position = UDim2.new(1, -14, 0.5, 0); tr.Size = UDim2.fromOffset(48, 24); tr.BackgroundColor3 = getV() and C.KnobOn or C.KnobOff; tr.AutoButtonColor = false; tr.Text = ""; tr.Parent = f; corner(tr, 12)
	local kn = Instance.new("Frame"); kn.Size = UDim2.fromOffset(18, 18); kn.Position = getV() and UDim2.fromOffset(27, 3) or UDim2.fromOffset(3, 3); kn.BackgroundColor3 = getV() and C.WinBg or C.Text; kn.Parent = tr; corner(kn, 9)
	table.insert(themedToggles, { tr = tr, kn = kn, getV = getV })
	tr.MouseButton1Click:Connect(function()
		local nv = not getV(); setV(nv)
		TweenService:Create(tr, TweenInfo.new(0.18, Enum.EasingStyle.Quad), { BackgroundColor3 = nv and C.KnobOn or C.KnobOff }):Play()
		TweenService:Create(kn, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = nv and UDim2.fromOffset(27, 3) or UDim2.fromOffset(3, 3), BackgroundColor3 = nv and C.WinBg or C.Text }):Play()
	end)
	return f
end

local function act(title, cb, rightTag)
	local f = card(44); local b = Instance.new("TextButton"); b.Size = UDim2.fromScale(1, 1); b.BackgroundTransparency = 1; b.Text = ""; b.Parent = f
	local l = Instance.new("TextLabel"); l.Position = UDim2.fromOffset(14, 0); l.Size = UDim2.new(1, -86, 1, 0); l.BackgroundTransparency = 1; l.TextXAlignment = Enum.TextXAlignment.Left; l.Font = Enum.Font.GothamMedium; l.TextSize = 13; l.TextColor3 = C.Text; l.Text = title; l.Parent = b; table.insert(themedLabels, l)
	local r = Instance.new("TextLabel"); r.AnchorPoint = Vector2.new(1, 0.5); r.Position = UDim2.new(1, -14, 0.5, 0); r.Size = UDim2.fromOffset(64, 26); r.BackgroundColor3 = C.PillBg; r.Font = Enum.Font.Code; r.TextSize = 11; r.TextColor3 = C.Text; r.Text = rightTag or "ПУСК"; r.Parent = b; corner(r, 8); table.insert(themedPills, r)
	b.MouseEnter:Connect(function() TweenService:Create(f, TweenInfo.new(0.14), { BackgroundTransparency = 0.12 }):Play() end)
	b.MouseLeave:Connect(function() TweenService:Create(f, TweenInfo.new(0.14), { BackgroundTransparency = 0.25 }):Play() end)
	b.MouseButton1Click:Connect(function()
		TweenService:Create(r, TweenInfo.new(0.08), { Size = UDim2.fromOffset(58, 23) }):Play()
		task.delay(0.09, function() TweenService:Create(r, TweenInfo.new(0.14, Enum.EasingStyle.Back), { Size = UDim2.fromOffset(64, 26) }):Play() end)
		cb()
	end)
	return f
end

local function cycle(title, opts, getV, setV)
	local f = card(44)
	local l = Instance.new("TextLabel"); l.Position = UDim2.fromOffset(14, 0); l.Size = UDim2.new(0.56, 0, 1, 0); l.BackgroundTransparency = 1; l.TextXAlignment = Enum.TextXAlignment.Left; l.Font = Enum.Font.GothamMedium; l.TextSize = 13; l.TextColor3 = C.Text; l.Text = title; l.Parent = f; table.insert(themedLabels, l)
	local b = Instance.new("TextButton"); b.AnchorPoint = Vector2.new(1, 0.5); b.Position = UDim2.new(1, -12, 0.5, 0); b.Size = UDim2.fromOffset(152, 28); b.BackgroundColor3 = C.PillBg; b.Font = Enum.Font.GothamMedium; b.TextSize = 12; b.TextColor3 = C.Text; b.Text = tostring(getV()) .. " v"; b.Parent = f; corner(b, 8); table.insert(themedPills, b)
	b.MouseButton1Click:Connect(function()
		local cur = getV(); local idx = 1
		for i, v in ipairs(opts) do if v == cur then idx = i break end end
		local nv = opts[(idx % #opts) + 1]; setV(nv); b.Text = tostring(nv) .. " v"
	end)
	return f
end

local function stepRow(title, stepV, minV, maxV, getV, setV)
	local f = card(44)
	local l = Instance.new("TextLabel"); l.Position = UDim2.fromOffset(14, 0); l.Size = UDim2.new(0.62, 0, 1, 0); l.BackgroundTransparency = 1; l.TextXAlignment = Enum.TextXAlignment.Left; l.Font = Enum.Font.GothamMedium; l.TextSize = 13; l.TextColor3 = C.Text; l.Text = title; l.Parent = f; table.insert(themedLabels, l)
	local b = Instance.new("TextButton"); b.AnchorPoint = Vector2.new(1, 0.5); b.Position = UDim2.new(1, -12, 0.5, 0); b.Size = UDim2.fromOffset(92, 28); b.BackgroundColor3 = C.PillBg; b.Font = Enum.Font.Code; b.TextSize = 12; b.TextColor3 = C.Text; b.Text = tostring(getV()); b.Parent = f; corner(b, 8); table.insert(themedPills, b)
	b.MouseButton1Click:Connect(function()
		local nv = getV() + stepV; if nv > maxV then nv = minV end
		nv = math.floor(nv * 100 + 0.5) / 100; setV(nv); b.Text = tostring(nv)
	end)
	return f
end

local function applyTheme(themeName)
	local t = Themes[themeName]; if not t then return end
	Cfg.theme = themeName
	for k, v in pairs(t) do C[k] = v end
	Window.BackgroundColor3 = C.WinBg; Window.BackgroundTransparency = Cfg.winAlpha; WinCorner.CornerRadius = UDim.new(0, Cfg.cornerRadius)
	Header.BackgroundColor3 = C.SideBg; HeadCorner.CornerRadius = UDim.new(0, Cfg.cornerRadius); Sidebar.BackgroundColor3 = C.SideBg; Profile.BackgroundColor3 = C.CardBg
	Watermark.BackgroundColor3 = C.WinBg; WmLeftBar.BackgroundColor3 = C.Accent; WmRightBar.BackgroundColor3 = C.Accent; WmLabel.TextColor3 = C.Text; WmStroke.Color = C.Accent
	Content.ScrollBarImageColor3 = C.Accent
	WinStroke.Color = C.Border; ProfStroke.Color = C.Border; Title.TextColor3 = C.Text; Author.TextColor3 = C.Accent; CloseX.BackgroundColor3 = C.CardBg; CloseX.TextColor3 = C.Text
	PName.TextColor3 = C.Text; PSub.TextColor3 = C.Muted
	for _, f in ipairs(themedFrames) do f.BackgroundColor3 = C.CardBg end
	for _, s in ipairs(themedStrokes) do s.Color = C.Border end
	for _, l in ipairs(themedLabels) do l.TextColor3 = C.Text end
	for _, p in ipairs(themedPills) do p.BackgroundColor3 = C.PillBg; p.TextColor3 = C.Text end
	for _, item in ipairs(themedToggles) do
		local on = item.getV()
		item.tr.BackgroundColor3 = on and C.KnobOn or C.KnobOff; item.kn.BackgroundColor3 = on and C.WinBg or C.Text
	end
	switchTab(Cfg.activeTab)
end

-- Помощники MM2
local function hasTool(p, name)
	if not p then return false end
	local c = p.Character; if c and c:FindFirstChild(name) then return true end
	local bp = p:FindFirstChildOfClass("Backpack"); return bp and bp:FindFirstChild(name) ~= nil
end
local function getRole(p)
	if hasTool(p, "Knife") then return "Murderer" end
	if hasTool(p, "Gun") then return "Sheriff" end
	return "Innocent"
end
local function isNearMurderer(pos, radius)
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LocalPlayer and getRole(p) == "Murderer" and p.Character then
			local mHrp = p.Character:FindFirstChild("HumanoidRootPart")
			if mHrp and (mHrp.Position - pos).Magnitude <= radius then return true end
		end
	end
	return false
end
local function grabGun()
	local char = LocalPlayer.Character; local hum = char and char:FindFirstChildOfClass("Humanoid"); local hrp = char and char:FindFirstChild("HumanoidRootPart")
	local drop = Workspace:FindFirstChild("GunDrop", true)
	if not hrp or not hum or hum.Health <= 0 or not drop or not drop:IsA("BasePart") or isNearMurderer(drop.Position, 16) then return end
	local old = hrp.CFrame; hrp.CFrame = drop.CFrame + Vector3.new(0, 2.2, 0); task.wait(Cfg.safeReturnDelay)
	if Cfg.grabMode == "Возврат" and hrp.Parent then hrp.CFrame = old end
	if Cfg.grabNotify then notify("MyWork", "Револьвер подобран") end
end
local function tpLobby()
	local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart"); local sp = Workspace:FindFirstChild("SpawnLocation", true)
	if hrp and sp and sp:IsA("BasePart") then hrp.CFrame = sp.CFrame + Vector3.new(0, 4.5, 0) end
end
local function tpRole(roleName)
	local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart"); if not hrp then return end
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LocalPlayer and getRole(p) == roleName and p.Character then
			local tHrp = p.Character:FindFirstChild("HumanoidRootPart")
			if tHrp then hrp.CFrame = tHrp.CFrame * CFrame.new(0, 0, -Cfg.tpOffset); return end
		end
	end
end
local function tpNearestPlayer()
	local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart"); if not hrp then return end
	local best, bd = nil, math.huge
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LocalPlayer and p.Character then
			local tHrp = p.Character:FindFirstChild("HumanoidRootPart")
			if tHrp then local d = (tHrp.Position - hrp.Position).Magnitude; if d < bd then bd = d; best = tHrp end end
		end
	end
	if best then hrp.CFrame = best.CFrame * CFrame.new(0, 0, -Cfg.tpOffset) end
end

-- Вкладки
addW("Персонаж", sec("Движение и фон"))
addW("Персонаж", stepRow("Скорость ходьбы", 6, 16, 120, function() return Cfg.walkSpeed end, function(v) Cfg.walkSpeed = math.min(v, Cfg.adminSpeedCap) end))
addW("Персонаж", stepRow("Сила прыжка", 15, 50, 180, function() return Cfg.jumpPower end, function(v) Cfg.jumpPower = v end))
addW("Персонаж", stepRow("Высота бёдер", 1, 0, 8, function() return Cfg.hipHeight end, function(v) Cfg.hipHeight = v end))
addW("Персонаж", tog("Полёт по камере", function() return Cfg.fly end, function(v) Cfg.fly = v end))
addW("Персонаж", stepRow("Скорость полёта", 15, 25, 120, function() return Cfg.flySpeed end, function(v) Cfg.flySpeed = v end))
addW("Персонаж", tog("Сквозь стены", function() return Cfg.noclip end, function(v) Cfg.noclip = v end))
addW("Персонаж", tog("Бесконечный прыжок", function() return Cfg.infJump end, function(v) Cfg.infJump = v end))
addW("Персонаж", tog("Автопрыжок", function() return Cfg.autoJump end, function(v) Cfg.autoJump = v end))
addW("Персонаж", tog("Рывок (+6)", function() return Cfg.sprintBoost end, function(v) Cfg.sprintBoost = v end))
addW("Персонаж", tog("Плавный спуск", function() return Cfg.slowFall end, function(v) Cfg.slowFall = v end))
addW("Персонаж", tog("Стоп-позиция", function() return Cfg.freezePos end, function(v) Cfg.freezePos = v end))
addW("Персонаж", tog("Анти-посадка (фон)", function() return Cfg.antiSit end, function(v) Cfg.antiSit = v end))
addW("Персонаж", tog("Авто-оружие (фон)", function() return Cfg.autoEquipWeapon end, function(v) Cfg.autoEquipWeapon = v end))
addW("Персонаж", act("Перезапустить перс.", function() local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid"); if h then h.Health = 0 end end, "СБРОС"))

addW("Телепорт", sec("Подбор и телепорты"))
addW("Телепорт", cycle("Режим подбора", { "Обычный", "Возврат" }, function() return Cfg.grabMode end, function(v) Cfg.grabMode = v end))
addW("Телепорт", act("Подобрать револьвер", grabGun, "ТП"))
addW("Телепорт", tog("Клавиша подбора (R)", function() return Cfg.grabKeyEnabled end, function(v) Cfg.grabKeyEnabled = v end))
addW("Телепорт", tog("Автоподбор", function() return Cfg.autoGrab end, function(v) Cfg.autoGrab = v end))
addW("Телепорт", tog("Авто-ТП при дропе (фон)", function() return Cfg.autoTpGunOnSpawn end, function(v) Cfg.autoTpGunOnSpawn = v end))
addW("Телепорт", tog("ESP револьвера", function() return Cfg.gunEsp end, function(v) Cfg.gunEsp = v end))
addW("Телепорт", tog("Уведомление о дропе", function() return Cfg.gunAlert end, function(v) Cfg.gunAlert = v end))
addW("Телепорт", act("Сохранить точку", function() local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart"); if hrp then Cfg.savedCFrame = hrp.CFrame; notify("MyWork", "Точка сохранена") end end, "СОХР"))
addW("Телепорт", act("Загрузить точку", function() local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart"); if hrp and Cfg.savedCFrame then hrp.CFrame = Cfg.savedCFrame end end, "ЗАГР"))
addW("Телепорт", act("ТП на спавн", tpLobby, "ТП"))
addW("Телепорт", act("ТП к убийце", function() tpRole("Murderer") end, "ТП"))
addW("Телепорт", act("ТП к шерифу", function() tpRole("Sheriff") end, "ТП"))
addW("Телепорт", act("ТП к ближайшему", tpNearestPlayer, "ТП"))

addW("Бой", sec("Аимбот и бой"))
addW("Бой", tog("Включить аимбот", function() return Cfg.aimbot end, function(v) Cfg.aimbot = v end))
addW("Бой", cycle("Режим наводки", { "Плавный", "Резкий", "Легит" }, function() return Cfg.aimMode end, function(v) Cfg.aimMode = v end))
addW("Бой", cycle("Цель по роли", { "Все", "Murderer", "Sheriff", "Innocent" }, function() return Cfg.aimRole end, function(v) Cfg.aimRole = v end))
addW("Бой", cycle("Часть тела", { "Head", "HumanoidRootPart" }, function() return Cfg.aimPart end, function(v) Cfg.aimPart = v end))
addW("Бой", stepRow("Плавность", 0.15, 0.1, 1.0, function() return Cfg.aimSmooth end, function(v) Cfg.aimSmooth = v end))
addW("Бой", stepRow("Радиус FOV", 35, 70, 320, function() return Cfg.aimFov end, function(v) Cfg.aimFov = v end))
addW("Бой", tog("Рисовать FOV", function() return Cfg.aimShowFov end, function(v) Cfg.aimShowFov = v end))
addW("Бой", cycle("Цвет FOV", { "Акцент", "Зелёный", "Синий" }, function() return Cfg.aimFovColor end, function(v) Cfg.aimFovColor = v end))
addW("Бой", tog("Проверка стен", function() return Cfg.aimWallCheck end, function(v) Cfg.aimWallCheck = v end))
addW("Бой", tog("Предсказание", function() return Cfg.aimPredict end, function(v) Cfg.aimPredict = v end))
addW("Бой", tog("Пропуск мёртвых (фон)", function() return Cfg.aimSkipDead end, function(v) Cfg.aimSkipDead = v end))
addW("Бой", tog("Авто-выстрел", function() return Cfg.aimTriggerTap end, function(v) Cfg.aimTriggerTap = v end))

addW("Троллинг", sec("Физика и защита"))
addW("Троллинг", tog("Спинбот", function() return Cfg.spinBot end, function(v) Cfg.spinBot = v end))
addW("Троллинг", stepRow("Скорость спина", 6, 6, 48, function() return Cfg.spinSpeed end, function(v) Cfg.spinSpeed = v end))
addW("Троллинг", tog("Орбита убийцы", function() return Cfg.orbitMurder end, function(v) Cfg.orbitMurder = v end))
addW("Троллинг", tog("Низкая гравитация", function() return Cfg.lowGravity end, function(v) Cfg.lowGravity = v; Workspace.Gravity = v and 70 or 196.2 end))
addW("Троллинг", tog("Анти-флинг (фон)", function() return Cfg.antiFling end, function(v) Cfg.antiFling = v end))
addW("Троллинг", tog("Анти-тряска камеры", function() return Cfg.antiCamShake end, function(v) Cfg.antiCamShake = v end))
addW("Троллинг", tog("Пол под ногами", function() return Cfg.safePlatform end, function(v) Cfg.safePlatform = v end))
addW("Троллинг", tog("Анти-войд (фон)", function() return Cfg.antiVoid end, function(v) Cfg.antiVoid = v end))
addW("Троллинг", tog("Наблюдение за убийцей", function() return Cfg.spectatorMode end, function(v) Cfg.spectatorMode = v end))

addW("Валлхак", sec("ESP ролей"))
addW("Валлхак", tog("Общий ESP", function() return Cfg.whMaster end, function(v) Cfg.whMaster = v end))
addW("Валлхак", tog("Подсветка", function() return Cfg.whHighlights end, function(v) Cfg.whHighlights = v end))
addW("Валлхак", tog("Контур", function() return Cfg.whOutline end, function(v) Cfg.whOutline = v end))
addW("Валлхак", tog("Пульсация (фон)", function() return Cfg.whPulse end, function(v) Cfg.whPulse = v end))
addW("Валлхак", stepRow("Прозрачность", 0.15, 0.1, 0.95, function() return Cfg.whFillAlpha end, function(v) Cfg.whFillAlpha = v end))
addW("Валлхак", tog("Линии (Tracers)", function() return Cfg.whTracers end, function(v) Cfg.whTracers = v end))
addW("Валлхак", tog("Только убийца", function() return Cfg.whMurderOnly end, function(v) Cfg.whMurderOnly = v; if v then Cfg.whSheriffOnly = false end end))
addW("Валлхак", tog("Только шериф", function() return Cfg.whSheriffOnly end, function(v) Cfg.whSheriffOnly = v; if v then Cfg.whMurderOnly = false end end))

addW("Визуал", sec("Погода и мир"))
addW("Визуал", tog("Снег", function() return Cfg.snow end, function(v) Cfg.snow = v; if v then Cfg.rain = false end end))
addW("Визуал", tog("Дождь", function() return Cfg.rain end, function(v) Cfg.rain = v; if v then Cfg.snow = false end end))
addW("Визуал", tog("Эффект убийства", function() return Cfg.killFx end, function(v) Cfg.killFx = v end))
addW("Визуал", tog("Эффект смерти", function() return Cfg.deathFx end, function(v) Cfg.deathFx = v end))
addW("Визуал", tog("Ники", function() return Cfg.whNames end, function(v) Cfg.whNames = v end))
addW("Визуал", tog("Метка роли", function() return Cfg.whRolesTag end, function(v) Cfg.whRolesTag = v end))
addW("Визуал", tog("Здоровье", function() return Cfg.whHealth end, function(v) Cfg.whHealth = v end))
addW("Визуал", tog("Дистанция", function() return Cfg.whDistance end, function(v) Cfg.whDistance = v end))
addW("Визуал", tog("Прицел", function() return Cfg.crosshair end, function(v) Cfg.crosshair = v end))
addW("Визуал", stepRow("FOV камеры", 10, 60, 110, function() return Cfg.camFov end, function(v) Cfg.camFov = v end))
addW("Визуал", tog("Полный свет", function() return Cfg.fullBright end, function(v) Cfg.fullBright = v end))
addW("Визуал", tog("Ночь", function() return Cfg.nightMode end, function(v) Cfg.nightMode = v; Lighting.ClockTime = v and 0 or 14 end))
addW("Визуал", tog("Убрать туман", function() return Cfg.noFog end, function(v) Cfg.noFog = v end))
addW("Визуал", tog("Откл. пост-эффекты", function() return Cfg.disablePostFx end, function(v) Cfg.disablePostFx = v; for _, o in ipairs(Lighting:GetChildren()) do if o:IsA("PostEffect") and o.Name ~= "MyWork_Blur" then o.Enabled = not v end end end))
addW("Визуал", tog("Яркость цвета (фон)", function() return Cfg.colorBoost end, function(v) Cfg.colorBoost = v; Lighting.ExposureCompensation = v and 0.35 or 0 end))

addW("Автофарм", sec("Безопасный фарм монет"))
addW("Автофарм", tog("Автофарм монет", function() return Cfg.autoCoinFarm end, function(v) Cfg.autoCoinFarm = v end))
addW("Автофарм", tog("Сначала ближние (фон)", function() return Cfg.coinNearestFirst end, function(v) Cfg.coinNearestFirst = v end))
addW("Автофарм", tog("Пауза при угрозе (фон)", function() return Cfg.coinAutoPause end, function(v) Cfg.coinAutoPause = v end))
addW("Автофарм", tog("Обходить убийцу", function() return Cfg.coinAvoidMurder end, function(v) Cfg.coinAvoidMurder = v end))
addW("Автофарм", stepRow("Радиус защиты", 6, 12, 48, function() return Cfg.coinSafeRadius end, function(v) Cfg.coinSafeRadius = v end))
addW("Автофарм", stepRow("Высота Y", 0.6, 1.4, 5.0, function() return Cfg.coinSafeY end, function(v) Cfg.coinSafeY = v end))
addW("Автофарм", stepRow("Задержка (с)", 0.15, 0.35, 1.55, function() return Cfg.coinDelay end, function(v) Cfg.coinDelay = v end))
addW("Автофарм", tog("Пропуск далёких", function() return Cfg.coinSkipFar end, function(v) Cfg.coinSkipFar = v end))
addW("Автофарм", tog("На спавн при стопе", function() return Cfg.coinReturnSpawn end, function(v) Cfg.coinReturnSpawn = v end))

local SpamLines = {
	"MyWork -  Лучший скрипт",
	"MyWork - ищи в телеге",
	"MyWork -  кто же я без тебя.",
	"Ключи к MyWork MM2 раздают в t.me/xhipsnews",
	"MyWork v7.2 — автофарм без самовыпила и чистый ESP",
	"Устал от крашей? Загляни в t.me/xhipsnews",
	"MyWork MM2: темы, масштаб, фоновый авто-подбор",
	"Свежие ключи и обновы — t.me/xhipsnews",
	"MyWork — тихий раунд, быстрый граб, ноль лишнего",
	"Не нашёл ключ? Он уже ждёт в t.me/xhipsnews",
	"MyWork MM2 — проверено на сервере",
	"Подписывайся на t.me/xhipsnews за ключами",
}
local SpamSuffixes = { "", ".", "!", "~", " /", " *" }
local function sendChatLine(msg)
	local ok = false
	if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
		local ch = TextChatService:FindFirstChild("TextChannels")
		local general = ch and (ch:FindFirstChild("RBXGeneral") or ch:FindFirstChild("General"))
		if general and typeof(general.SendAsync) == "function" then ok = pcall(function() general:SendAsync(msg) end) end
	end
	if not ok then
		local rem = ReplicatedStorage:FindFirstChild("DefaultChatSystemChatEvents"); local say = rem and rem:FindFirstChild("SayMessageRequest")
		if say then ok = pcall(function() say:FireServer(msg, "All") end) end
	end
	if not ok then pcall(function() Players:Chat(msg) end) end
end

local function copyRoleSummary()
	local m, s = {}, {}
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LocalPlayer then
			local r = getRole(p)
			if r == "Murderer" then table.insert(m, p.Name) elseif r == "Sheriff" then table.insert(s, p.Name) end
		end
	end
	local summary = string.format("Убийца: %s | Шериф: %s", #m > 0 and table.concat(m, ", ") or "нет", #s > 0 and table.concat(s, ", ") or "нет")
	if typeof(setclipboard) == "function" then pcall(setclipboard, summary) end
	notify("MyWork Роли", summary)
end

addW("Другое", sec("Сканер и чат-спам"))
addW("Другое", act("Сканировать роли", copyRoleSummary, "СКАН"))
addW("Другое", tog("Спам в чат (12 фраз)", function() return Cfg.chatSpam end, function(v) Cfg.chatSpam = v end))
addW("Другое", tog("Анти-бан суффиксы", function() return Cfg.chatAntiBanTag end, function(v) Cfg.chatAntiBanTag = v end))
addW("Другое", tog("Тишина в бою", function() return Cfg.chatQuietInCombat end, function(v) Cfg.chatQuietInCombat = v end))
addW("Другое", sec("Сессия и фон"))
addW("Другое", tog("Анти-АФК (фон)", function() return Cfg.antiAfk end, function(v) Cfg.antiAfk = v end))
addW("Другое", tog("Буст ФПС", function() return Cfg.fpsBoost end, function(v) Cfg.fpsBoost = v; pcall(function() settings().Rendering.QualityLevel = v and Enum.QualityLevel.Level01 or Enum.QualityLevel.Automatic end) end))
addW("Другое", tog("Без звука", function() return Cfg.muteSounds end, function(v) Cfg.muteSounds = v; SoundService.Volume = v and 0 or 1 end))
addW("Другое", tog("Авто-реконект (фон)", function() return Cfg.autoRejoinOnKick end, function(v) Cfg.autoRejoinOnKick = v end))
addW("Другое", act("Копировать JobId", function() if typeof(setclipboard) == "function" then pcall(setclipboard, tostring(game.JobId)) end; notify("MyWork", "JobId скопирован") end, "КОПИР"))
addW("Другое", act("Выход (локально)", function() LocalPlayer:Kick("MyWork: локальный выход") end, "ВЫХОД"))
addW("Другое", act("Перезайти на сервер", function() pcall(function() TeleportService:Teleport(game.PlaceId, LocalPlayer) end) end, "ТП"))

-- Настройки
local ThemeCard = card(52)
local ThemeLbl = Instance.new("TextLabel"); ThemeLbl.Position = UDim2.fromOffset(14, 6); ThemeLbl.Size = UDim2.new(1, -28, 1, -12); ThemeLbl.BackgroundTransparency = 1; ThemeLbl.TextXAlignment = Enum.TextXAlignment.Left; ThemeLbl.Font = Enum.Font.Code; ThemeLbl.TextSize = 12; ThemeLbl.TextColor3 = C.Text; ThemeLbl.Parent = ThemeCard; table.insert(themedLabels, ThemeLbl)

local function refreshThemeLbl()
	ThemeLbl.Text = string.format("Тема: %s | Масштаб: %.2fx | Альфа: %.2f | %s", Cfg.theme, Cfg.uiScale, Cfg.winAlpha, TG_LINK)
end
refreshThemeLbl()

local function applyUiScale(delta)
	if delta == 0 then Cfg.uiScale = 1.0 else Cfg.uiScale = math.clamp(Cfg.uiScale + delta, 0.65, 1.35) end
	Scale.Scale = computedScale(); refreshThemeLbl(); syncCanvas()
end

local function saveConfigFile()
	if typeof(writefile) == "function" then
		local data = {
			theme = Cfg.theme, uiScale = Cfg.uiScale, winAlpha = Cfg.winAlpha, cornerRadius = Cfg.cornerRadius,
			wmStyle = Cfg.wmStyle, walkSpeed = Cfg.walkSpeed, jumpPower = Cfg.jumpPower, camFov = Cfg.camFov,
			coinDelay = Cfg.coinDelay, coinSafeY = Cfg.coinSafeY, coinSafeRadius = Cfg.coinSafeRadius,
		}
		pcall(function() writefile(CFG_FILE, HttpService:JSONEncode(data)) end)
		notify("MyWork", "Конфиг сохранён")
	end
end

local function loadConfigFile()
	if typeof(isfile) == "function" and typeof(readfile) == "function" and isfile(CFG_FILE) then
		pcall(function()
			local d = HttpService:JSONDecode(readfile(CFG_FILE))
			if type(d) == "table" then
				Cfg.uiScale = tonumber(d.uiScale) or Cfg.uiScale
				Cfg.winAlpha = tonumber(d.winAlpha) or Cfg.winAlpha
				Cfg.cornerRadius = tonumber(d.cornerRadius) or Cfg.cornerRadius
				Cfg.wmStyle = d.wmStyle or Cfg.wmStyle
				Cfg.walkSpeed = tonumber(d.walkSpeed) or Cfg.walkSpeed
				Cfg.jumpPower = tonumber(d.jumpPower) or Cfg.jumpPower
				Cfg.camFov = tonumber(d.camFov) or Cfg.camFov
				Cfg.coinDelay = tonumber(d.coinDelay) or Cfg.coinDelay
				Cfg.coinSafeY = tonumber(d.coinSafeY) or Cfg.coinSafeY
				Cfg.coinSafeRadius = tonumber(d.coinSafeRadius) or Cfg.coinSafeRadius
				applyTheme(d.theme or Cfg.theme)
				Scale.Scale = computedScale()
				refreshThemeLbl()
				notify("MyWork", "Конфиг загружен")
			end
		end)
	end
end

addW("Настройки", sec("Оформление"))
addW("Настройки", cycle("Тема", { "Crimson", "Obsidian", "Snow", "Cobalt", "Violet", "Emerald", "Amber", "Rose" }, function() return Cfg.theme end, function(v) applyTheme(v); refreshThemeLbl() end))
addW("Настройки", cycle("Ватермарк", { "Тег", "Минимум", "Полный" }, function() return Cfg.wmStyle end, function(v) Cfg.wmStyle = v end))
addW("Настройки", stepRow("Прозрачность окна", 0.08, 0.06, 0.46, function() return Cfg.winAlpha end, function(v) Cfg.winAlpha = v; Window.BackgroundTransparency = v; refreshThemeLbl() end))
addW("Настройки", stepRow("Скругление углов", 4, 6, 22, function() return Cfg.cornerRadius end, function(v) Cfg.cornerRadius = v; WinCorner.CornerRadius = UDim.new(0, v); HeadCorner.CornerRadius = UDim.new(0, v) end))
addW("Настройки", sec("Размер меню"))
addW("Настройки", act("Уменьшить (-10%)", function() applyUiScale(-0.10) end, "-10%"))
addW("Настройки", act("Увеличить (+10%)", function() applyUiScale(0.10) end, "+10%"))
addW("Настройки", act("Сбросить размер", function() applyUiScale(0) end, "1.0x"))
addW("Настройки", ThemeCard)
addW("Настройки", sec("Конфиг и канал"))
addW("Настройки", act("Сохранить конфиг", saveConfigFile, "СОХР"))
addW("Настройки", act("Загрузить конфиг", loadConfigFile, "ЗАГР"))
addW("Настройки", act("Копировать " .. TG_LINK, function() if typeof(setclipboard) == "function" then pcall(setclipboard, "https://" .. TG_LINK) end; notify("MyWork", TG_LINK) end, "КОПИР"))

-- Админка
local LastKeyCard = card(52)
local LastKeyLbl = Instance.new("TextLabel"); LastKeyLbl.Position = UDim2.fromOffset(14, 6); LastKeyLbl.Size = UDim2.new(1, -28, 1, -12); LastKeyLbl.BackgroundTransparency = 1; LastKeyLbl.TextXAlignment = Enum.TextXAlignment.Left; LastKeyLbl.Font = Enum.Font.Code; LastKeyLbl.TextSize = 12; LastKeyLbl.TextColor3 = C.Green; LastKeyLbl.Text = "Ключи: пусто"; LastKeyLbl.Parent = LastKeyCard
local function issueKey(hours, tag)
	local code = "MW-" .. string.upper(string.sub(HttpService:GenerateGUID(false), 1, 8))
	Store.issuedKeys[code] = { expiresAt = (hours and hours > 0) and (os.time() + hours * 3600) or nil, label = tag }
	saveStore(); LastKeyLbl.Text = string.format("[%s] %s", tag, code)
	if typeof(setclipboard) == "function" then pcall(setclipboard, code) end
end
addW("Админка", sec("Выдача ключей"))
addW("Админка", act("Ключ на 24ч", function() issueKey(24, "24Ч") end, "СОЗД"))
addW("Админка", act("Ключ на 7д", function() issueKey(168, "7Д") end, "СОЗД"))
addW("Админка", act("Ключ навсегда", function() issueKey(nil, "ВЕЧН") end, "СОЗД"))
addW("Админка", LastKeyCard)
addW("Админка", tog("Снять лимит скорости", function() return Cfg.adminGodWalk end, function(v) Cfg.adminGodWalk = v end))
addW("Админка", stepRow("Лимит скорости", 40, 40, 240, function() return Cfg.adminSpeedCap end, function(v) Cfg.adminSpeedCap = v end))
addW("Админка", act("Очистить ключи", function() Store.issuedKeys = {}; saveStore(); LastKeyLbl.Text = "Очищено" end, "ОЧИСТ"))

switchTab(Cfg.activeTab)

-- Окно ключа
local Gate = Instance.new("Frame"); Gate.AnchorPoint = Vector2.new(0.5, 0.5); Gate.Position = UDim2.new(0.5, 0, 0.52, 0); Gate.Size = UDim2.fromOffset(374, 208); Gate.BackgroundColor3 = C.WinBg; Gate.BackgroundTransparency = 0.1; Gate.ZIndex = 50; Gate.Parent = ScreenGui; corner(Gate, 16); stroke(Gate, C.Border, 1.2, 0.25)
local GScale = Instance.new("UIScale"); GScale.Scale = 0.85; GScale.Parent = Gate
local GTitle = Instance.new("TextLabel"); GTitle.Position = UDim2.fromOffset(18, 12); GTitle.Size = UDim2.new(1, -36, 0, 22); GTitle.BackgroundTransparency = 1; GTitle.TextXAlignment = Enum.TextXAlignment.Left; GTitle.Font = Enum.Font.GothamBold; GTitle.TextSize = 15; GTitle.TextColor3 = C.Text; GTitle.Text = "Вход в MyWork"; GTitle.Parent = Gate
local GTgHint = Instance.new("TextLabel"); GTgHint.Position = UDim2.fromOffset(18, 34); GTgHint.Size = UDim2.new(1, -36, 0, 18); GTgHint.BackgroundTransparency = 1; GTgHint.TextXAlignment = Enum.TextXAlignment.Left; GTgHint.Font = Enum.Font.Code; GTgHint.TextSize = 11; GTgHint.TextColor3 = C.Accent; GTgHint.Text = "Ключи: " .. TG_LINK; GTgHint.Parent = Gate
local GInput = Instance.new("TextBox"); GInput.Position = UDim2.fromOffset(18, 58); GInput.Size = UDim2.new(1, -36, 0, 38); GInput.BackgroundColor3 = C.CardBg; GInput.Font = Enum.Font.Code; GInput.TextSize = 13; GInput.TextColor3 = C.Text; GInput.PlaceholderText = "Введи ключ из " .. TG_LINK; GInput.PlaceholderColor3 = C.Muted; GInput.ClearTextOnFocus = false; GInput.Parent = Gate; corner(GInput, 10); stroke(GInput, C.Border, 1, 0.45)
local GStatus = Instance.new("TextLabel"); GStatus.Position = UDim2.fromOffset(18, 102); GStatus.Size = UDim2.new(1, -36, 0, 20); GStatus.BackgroundTransparency = 1; GStatus.TextXAlignment = Enum.TextXAlignment.Left; GStatus.Font = Enum.Font.Gotham; GStatus.TextSize = 11.5; GStatus.TextColor3 = C.Muted; GStatus.Text = "Получить ключ: " .. TG_LINK; GStatus.Parent = Gate
local GBtn = Instance.new("TextButton"); GBtn.Position = UDim2.fromOffset(18, 134); GBtn.Size = UDim2.new(0.62, -22, 0, 42); GBtn.BackgroundColor3 = C.Green; GBtn.Font = Enum.Font.GothamBold; GBtn.TextSize = 13.5; GBtn.TextColor3 = Color3.fromRGB(10, 26, 14); GBtn.Text = "Войти"; GBtn.Parent = Gate; corner(GBtn, 10)
local GTgBtn = Instance.new("TextButton"); GTgBtn.Position = UDim2.new(0.62, 4, 0, 134); GTgBtn.Size = UDim2.new(0.38, -22, 0, 42); GTgBtn.BackgroundColor3 = C.PillBg; GTgBtn.Font = Enum.Font.Code; GTgBtn.TextSize = 12; GTgBtn.TextColor3 = C.Text; GTgBtn.Text = "ТГ канал"; GTgBtn.Parent = Gate; corner(GTgBtn, 10)

GTgBtn.MouseButton1Click:Connect(function()
	if typeof(setclipboard) == "function" then pcall(setclipboard, "https://" .. TG_LINK) end
	GStatus.TextColor3 = C.Accent; GStatus.Text = "Скопировано: " .. TG_LINK
end)

local authBusy = false
local function submitAuth()
	if authBusy or unlocked then return end
	authBusy = true
	local ok, role, badge = authKey(GInput.Text)
	if ok then
		unlocked = true; unlockTime = os.clock(); Cfg.role = role; Cfg.badgeText = badge
		local char = LocalPlayer.Character
		local hrp = char and char:FindFirstChild("HumanoidRootPart")
		if hrp then
			hrp.Anchored = true
			hrp.AssemblyLinearVelocity = Vector3.zero
			hrp.AssemblyAngularVelocity = Vector3.zero
		end
		local out = TweenService:Create(GScale, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Scale = 0.75 })
		out:Play()
		out.Completed:Once(function()
			Gate.Visible = false
			PSub.Text = badge
			if AdminTabBtn then AdminTabBtn.Visible = (role == "ADMIN") end
			openWindow()
			task.delay(0.35, function()
				if hrp and hrp.Parent then hrp.Anchored = false end
				authBusy = false
			end)
		end)
	else
		authBusy = false
		GStatus.TextColor3 = C.Red; GStatus.Text = badge .. " (" .. TG_LINK .. ")"
	end
end
GBtn.MouseButton1Click:Connect(submitAuth)
GInput.FocusLost:Connect(function(enterPressed) if enterPressed then submitAuth() end end)

TweenService:Create(Watermark, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0.5, 0, 0, 8) }):Play()
TweenService:Create(GScale, TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()

Watermark.MouseButton1Click:Connect(function()
	if not unlocked then
		Gate.Visible = not Gate.Visible
		if Gate.Visible then GScale.Scale = 0.85; TweenService:Create(GScale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play() end
		return
	end
	if Window.Visible then exitWindow() else openWindow() end
end)

UserInputService.InputBegan:Connect(function(inp, gp)
	if gp or not unlocked then return end
	if Cfg.grabKeyEnabled and inp.KeyCode == Cfg.grabKey then grabGun() end
	if Cfg.infJump and inp.KeyCode == Enum.KeyCode.Space then
		local h = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid"); if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
	end
end)

LocalPlayer.Idled:Connect(function()
	if Cfg.antiAfk then local vu = game:GetService("VirtualUser"); pcall(function() vu:CaptureController(); vu:ClickButton2(Vector2.new()) end) end
end)

local antiFlingConn
local function startSpawnGuard(char)
	if antiFlingConn then antiFlingConn:Disconnect() end
	local t0 = os.clock()
	antiFlingConn = RunService.Heartbeat:Connect(function()
		if os.clock() - t0 > 0.6 then
			antiFlingConn:Disconnect()
			antiFlingConn = nil
			return
		end
		local hrp = char and char:FindFirstChild("HumanoidRootPart")
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if hrp then
			if hrp.AssemblyLinearVelocity.Magnitude > 60 then hrp.AssemblyLinearVelocity = Vector3.zero end
			if hrp.AssemblyAngularVelocity.Magnitude > 12 then hrp.AssemblyAngularVelocity = Vector3.zero end
		end
		if hum and hum:GetState() == Enum.HumanoidStateType.Seated and Cfg.antiSit then hum.Sit = false end
	end)
end
if LocalPlayer.Character then task.spawn(startSpawnGuard, LocalPlayer.Character) end
LocalPlayer.CharacterAdded:Connect(function(ch) task.spawn(startSpawnGuard, ch) end)

task.spawn(function()
	local prompt = CoreGui:FindFirstChild("RobloxPromptGui")
	if prompt then
		prompt.DescendantAdded:Connect(function(obj)
			if unlocked and Cfg.autoRejoinOnKick and obj.Name == "ErrorPrompt" then
				task.wait(1.5)
				pcall(function() TeleportService:Teleport(game.PlaceId, LocalPlayer) end)
			end
		end)
	end
end)

local safePart = Instance.new("Part"); safePart.Name = "MyWork_SafeFloor"; safePart.Anchored = true; safePart.Size = Vector3.new(18, 1, 18); safePart.Transparency = 0.72; safePart.Material = Enum.Material.Neon; safePart.Color = C.Accent; safePart.CanCollide = false; safePart.Position = Vector3.new(0, -500, 0); safePart.Parent = Workspace

local lastGunDrop = nil
task.spawn(function()
	while true do
		task.wait(1.2)
		if unlocked then
			local drop = Workspace:FindFirstChild("GunDrop", true)
			if drop and drop ~= lastGunDrop then
				lastGunDrop = drop
				if Cfg.gunAlert then notify("MyWork", "Упал револьвер!") end
				if Cfg.autoTpGunOnSpawn then grabGun() end
			elseif not drop then
				lastGunDrop = nil
			end
		end
	end
end)

task.spawn(function()
	while true do
		task.wait(Cfg.coinDelay)
		if unlocked and Cfg.autoCoinFarm then
			local char = LocalPlayer.Character; local hum = char and char:FindFirstChildOfClass("Humanoid"); local hrp = char and char:FindFirstChild("HumanoidRootPart")
			local coins = Workspace:FindFirstChild("CoinContainer", true)
			if hrp and hum and hum.Health > 0 and coins then
				if Cfg.coinAutoPause and isNearMurderer(hrp.Position, Cfg.coinSafeRadius) then continue end
				local list = coins:GetChildren()
				if Cfg.coinNearestFirst then
					table.sort(list, function(a, b)
						if not (a:IsA("BasePart") and b:IsA("BasePart")) then return false end
						return (a.Position - hrp.Position).Magnitude < (b.Position - hrp.Position).Magnitude
					end)
				end
				for _, c in ipairs(list) do
					if not Cfg.autoCoinFarm then break end
					if c:IsA("BasePart") then
						local d = (c.Position - hrp.Position).Magnitude
						local skip = Cfg.coinSkipFar and d > Cfg.coinMaxDist
						local unsafe = Cfg.coinAvoidMurder and isNearMurderer(c.Position, Cfg.coinSafeRadius)
						if not skip and not unsafe then
							hrp.CFrame = CFrame.new(c.Position + Vector3.new(0, Cfg.coinSafeY, 0)); hrp.AssemblyLinearVelocity = Vector3.zero; task.wait(Cfg.coinDelay)
						end
					end
				end
			end
		elseif unlocked and not Cfg.autoCoinFarm and Cfg.coinReturnSpawn then
			Cfg.coinReturnSpawn = false; tpLobby()
		end
	end
end)

task.spawn(function()
	while true do
		local waitSec = Cfg.chatMinDelay + math.random() * math.max(0.5, Cfg.chatMaxDelay - Cfg.chatMinDelay)
		task.wait(waitSec)
		if unlocked and Cfg.chatSpam and not (Cfg.chatQuietInCombat and Cfg.aimbot) then
			Cfg.chatLastIdx = (Cfg.chatLastIdx % #SpamLines) + 1
			local line = SpamLines[Cfg.chatLastIdx]
			if Cfg.chatAntiBanTag then line ..= SpamSuffixes[math.random(1, #SpamSuffixes)] end
			sendChatLine(line)
		end
	end
end)

local function isVisible(part)
	if not Cfg.aimWallCheck then return true end
	local origin = Camera.CFrame.Position; local params = RaycastParams.new(); params.FilterType = Enum.RaycastFilterType.Exclude; params.FilterDescendantsInstances = { LocalPlayer.Character, part.Parent }
	return Workspace:Raycast(origin, part.Position - origin, params) == nil
end
local function findCombatTarget()
	local center = Vector2.new(Camera.ViewportSize.X * 0.5, Camera.ViewportSize.Y * 0.5); local best, bestDist = nil, Cfg.aimFov
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LocalPlayer and p.Character and (Cfg.aimRole == "Все" or getRole(p) == Cfg.aimRole) then
			local hum = p.Character:FindFirstChildOfClass("Humanoid"); local part = p.Character:FindFirstChild(Cfg.aimPart) or p.Character:FindFirstChild("HumanoidRootPart")
			if (not Cfg.aimSkipDead or (hum and hum.Health > 0)) and part then
				local pos = part.Position + (Cfg.aimPredict and part:IsA("BasePart") and part.AssemblyLinearVelocity * 0.12 or Vector3.zero)
				local sp, on = Camera:WorldToViewportPoint(pos)
				if on and sp.Z > 0 then local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude; if d < bestDist and isVisible(part) then bestDist = d; best = part end end
			end
		end
	end
	return best
end

local hasDrawing = (typeof(Drawing) == "table" and typeof(Drawing.new) == "function")
local fovCircle = hasDrawing and Drawing.new("Circle") or nil
if fovCircle then fovCircle.NumSides = 56; fovCircle.Thickness = 1.2; fovCircle.Filled = false; fovCircle.Visible = false end
local chH = hasDrawing and Drawing.new("Line") or nil; local chV = hasDrawing and Drawing.new("Line") or nil
if chH and chV then chH.Thickness = 1.2; chV.Thickness = 1.2; chH.Color = C.Text; chV.Color = C.Text; chH.Visible = false; chV.Visible = false end

local weatherPool = {}
if hasDrawing then
	for i = 1, 96 do
		local dot = Drawing.new("Circle"); dot.Filled = true; dot.Radius = 2.1; dot.Visible = false
		local line = Drawing.new("Line"); line.Thickness = 1.2; line.Visible = false
		weatherPool[i] = { dot = dot, line = line, pos = Vector2.new(math.random(0, 1280), math.random(0, 720)), speed = math.random(120, 260) }
	end
end

local espPool = {}
local function cleanupPlayerEsp(p) local e = espPool[p]; if e then pcall(function() e.line:Remove(); e.txt:Remove() end); espPool[p] = nil end end
Players.PlayerRemoving:Connect(cleanupPlayerEsp)

local savedFogEnd = Lighting.FogEnd; local fpsAcc, fpsFrames, fpsNow = 0, 0, 60

RunService.RenderStepped:Connect(function(dt)
	fpsAcc += dt; fpsFrames += 1
	if fpsAcc >= 0.5 then fpsNow = math.clamp(math.floor(fpsFrames / fpsAcc + 0.5), 1, 240); fpsAcc, fpsFrames = 0, 0 end

	local pulse = 0.65 + 0.35 * math.sin(os.clock() * 4)
	WmLeftBar.Size = UDim2.new(0, 3, pulse, 0); WmLeftBar.Position = UDim2.new(0, 4, (1 - pulse) * 0.5, 0)
	WmRightBar.Size = UDim2.new(0, 3, pulse, 0); WmRightBar.Position = UDim2.new(1, -7, (1 - pulse) * 0.5, 0)

	if Cfg.wmStyle == "Минимум" then WmLabel.Text = string.format("MW  |  %d FPS", fpsNow)
	elseif Cfg.wmStyle == "Полный" then WmLabel.Text = string.format("[ MW ]  %s  |  %d FPS  |  %s", Cfg.badgeText, fpsNow, TG_LINK)
	else WmLabel.Text = string.format("[ MW ]  %s  |  %d FPS", Cfg.badgeText, fpsNow) end

	local vp = Camera.ViewportSize; local ctr = Vector2.new(vp.X * 0.5, vp.Y * 0.5)
	if fovCircle then
		local showFov = unlocked and Cfg.aimbot and Cfg.aimShowFov
		fovCircle.Visible = showFov
		if showFov then fovCircle.Position = ctr; fovCircle.Radius = Cfg.aimFov; fovCircle.Color = (Cfg.aimFovColor == "Зелёный") and C.Green or (Cfg.aimFovColor == "Синий") and C.Blue or C.Accent end
	end
	if chH and chV then
		local showCh = unlocked and Cfg.crosshair; chH.Visible = showCh; chV.Visible = showCh
		if showCh then chH.From = ctr - Vector2.new(7, 0); chH.To = ctr + Vector2.new(7, 0); chV.From = ctr - Vector2.new(0, 7); chV.To = ctr + Vector2.new(0, 7) end
	end

	if hasDrawing then
		local activeW = unlocked and (Cfg.snow or Cfg.rain)
		for i, w in ipairs(weatherPool) do
			if not activeW or i > Cfg.weatherCount then w.dot.Visible = false; w.line.Visible = false
			elseif Cfg.rain then w.pos += Vector2.new(-w.speed * Cfg.rainAngle * dt, w.speed * 2.4 * dt); if w.pos.Y > vp.Y or w.pos.X < 0 then w.pos = Vector2.new(math.random(0, vp.X + 120), -20) end; w.dot.Visible = false; w.line.From = w.pos; w.line.To = w.pos + Vector2.new(-4, 16); w.line.Color = Color3.fromRGB(140, 195, 255); w.line.Visible = true
			else w.pos += Vector2.new(math.sin(os.clock() * 2 + w.speed) * Cfg.snowWind * dt, w.speed * 0.45 * dt); if w.pos.Y > vp.Y then w.pos = Vector2.new(math.random(0, vp.X), -10) end; w.line.Visible = false; w.dot.Position = w.pos; w.dot.Color = Color3.fromRGB(240, 246, 255); w.dot.Visible = true end
		end
	end

	if not unlocked then return end
	Camera.FieldOfView = Cfg.camFov
	if Cfg.fullBright then Lighting.Brightness = 2; Lighting.ClockTime = 14 end
	Lighting.FogEnd = Cfg.noFog and 1e6 or savedFogEnd

	local drop = Workspace:FindFirstChild("GunDrop", true)
	if drop then
		local ghl = drop:FindFirstChild("MyWork_GunHL")
		if Cfg.gunEsp then
			if not ghl then ghl = Instance.new("Highlight"); ghl.Name = "MyWork_GunHL"; ghl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop; ghl.Parent = drop end
			ghl.FillColor = C.Green; ghl.OutlineColor = C.Green; ghl.FillTransparency = 0.35
		elseif ghl then ghl:Destroy() end
	end

	local char = LocalPlayer.Character; local hum = char and char:FindFirstChildOfClass("Humanoid"); local hrp = char and char:FindFirstChild("HumanoidRootPart")
	local afterAuthSafe = (os.clock() - unlockTime) > 0.6
	if hum and afterAuthSafe then
		local targetSpd = Cfg.adminGodWalk and math.max(Cfg.walkSpeed + (Cfg.sprintBoost and 6 or 0), Cfg.adminSpeedCap)
			or math.min(Cfg.walkSpeed + (Cfg.sprintBoost and 6 or 0), Cfg.adminSpeedCap)
		if hum.WalkSpeed ~= targetSpd and (targetSpd ~= 16 or Cfg.sprintBoost or Cfg.adminGodWalk) then
			hum.WalkSpeed = targetSpd
		end
		if Cfg.jumpPower ~= 50 and hum.JumpPower ~= Cfg.jumpPower then hum.JumpPower = Cfg.jumpPower end
		if Cfg.hipHeight ~= 0 and hum.HipHeight ~= Cfg.hipHeight then hum.HipHeight = Cfg.hipHeight end
		if Cfg.antiSit and hum.Sit then hum.Sit = false end
		if Cfg.autoJump and hum.FloorMaterial ~= Enum.Material.Air then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
		if Cfg.autoEquipWeapon and not char:FindFirstChildOfClass("Tool") then
			local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
			local tool = bp and (bp:FindFirstChild("Knife") or bp:FindFirstChild("Gun"))
			if tool then hum:EquipTool(tool) end
		end
	end
	if afterAuthSafe then
		if Cfg.freezePos and hrp then hrp.AssemblyLinearVelocity = Vector3.zero end
		if Cfg.fly and hrp then
			local dir = hum and hum.MoveDirection or Vector3.zero
			local y = (UserInputService:IsKeyDown(Enum.KeyCode.Space) and 1 or 0) - (UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) and 1 or 0)
			hrp.AssemblyLinearVelocity = (dir * Cfg.flySpeed) + Vector3.new(0, y * Cfg.flySpeed * 0.7, 0)
		end
		if Cfg.slowFall and hrp and hrp.AssemblyLinearVelocity.Y < -25 then hrp.AssemblyLinearVelocity = Vector3.new(hrp.AssemblyLinearVelocity.X, -25, hrp.AssemblyLinearVelocity.Z) end
		if Cfg.noclip and char then for _, pt in ipairs(char:GetDescendants()) do if pt:IsA("BasePart") then pt.CanCollide = false end end end
		if Cfg.spinBot and hrp then hrp.CFrame *= CFrame.Angles(0, math.rad(Cfg.spinSpeed), 0) end
		if Cfg.orbitMurder and hrp then
			for _, p in ipairs(Players:GetPlayers()) do
				if p ~= LocalPlayer and getRole(p) == "Murderer" and p.Character then
					local mHrp = p.Character:FindFirstChild("HumanoidRootPart")
					if mHrp then local ang = os.clock() * 3.2; hrp.CFrame = CFrame.new(mHrp.Position + Vector3.new(math.cos(ang) * 7, 1.5, math.sin(ang) * 7)); break end
				end
			end
		end
		if Cfg.antiFling and hrp then
			if hrp.AssemblyLinearVelocity.Magnitude > 140 then hrp.AssemblyLinearVelocity = Vector3.zero end
			if hrp.AssemblyAngularVelocity.Magnitude > 30 then hrp.AssemblyAngularVelocity = Vector3.zero end
		end
		if Cfg.antiVoid and hrp and hrp.Position.Y < -120 then tpLobby() end
		if Cfg.safePlatform and hrp then safePart.CanCollide = true; safePart.Position = hrp.Position - Vector3.new(0, 3.6, 0) else safePart.CanCollide = false; safePart.Position = Vector3.new(0, -500, 0) end
		if Cfg.autoGrab then grabGun() end
	end

	if Cfg.spectatorMode then
		for _, p in ipairs(Players:GetPlayers()) do
			if p ~= LocalPlayer and getRole(p) == "Murderer" and p.Character then
				local mHum = p.Character:FindFirstChildOfClass("Humanoid"); if mHum then Camera.CameraSubject = mHum; break end
			end
		end
	elseif hum then Camera.CameraSubject = hum end

	for p, _ in pairs(espPool) do if not p.Parent then cleanupPlayerEsp(p) end end
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= LocalPlayer and p.Character then
			local role = getRole(p); local passFilter = (not Cfg.whMurderOnly or role == "Murderer") and (not Cfg.whSheriffOnly or role == "Sheriff")
			local col = role == "Murderer" and C.Red or role == "Sheriff" and C.Blue or Color3.fromRGB(228, 232, 240)
			local pHum = p.Character:FindFirstChildOfClass("Humanoid"); local alive = pHum and pHum.Health > 0
			local hl = p.Character:FindFirstChild("MyWork_HL")
			if Cfg.whMaster and Cfg.whHighlights and passFilter and alive then
				if not hl then hl = Instance.new("Highlight"); hl.Name = "MyWork_HL"; hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop; hl.Parent = p.Character end
				hl.FillColor = col; hl.OutlineColor = col
				local alpha = Cfg.whFillAlpha
				if Cfg.whPulse then alpha = math.clamp(alpha + math.sin(os.clock() * 5) * 0.18, 0.1, 0.95) end
				hl.FillTransparency = alpha; hl.OutlineTransparency = Cfg.whOutline and 0.2 or 1
			elseif hl then hl:Destroy() end
			if hasDrawing then
				if not espPool[p] then espPool[p] = { line = Drawing.new("Line"), txt = Drawing.new("Text") }; espPool[p].line.Thickness = 1.1; espPool[p].txt.Center = true; espPool[p].txt.Outline = true; espPool[p].txt.Size = 12 end
				local e = espPool[p]; local pHrp = p.Character:FindFirstChild("HumanoidRootPart")
				local sp, on = nil, false
				if pHrp and alive then sp, on = Camera:WorldToViewportPoint(pHrp.Position) end
				if Cfg.whMaster and passFilter and alive and pHrp and on and sp.Z > 0 then
					e.line.Visible = Cfg.whTracers; e.line.Color = col; e.line.From = Vector2.new(vp.X * 0.5, vp.Y); e.line.To = Vector2.new(sp.X, sp.Y)
					local info = {}
					if Cfg.whNames then table.insert(info, p.Name) end
					if Cfg.whRolesTag then table.insert(info, string.sub(role, 1, 1)) end
					if Cfg.whHealth then table.insert(info, tostring(math.floor(pHum.Health)) .. "hp") end
					if Cfg.whDistance and hrp then table.insert(info, tostring(math.floor((pHrp.Position - hrp.Position).Magnitude)) .. "m") end
					e.txt.Visible = (#info > 0); e.txt.Color = col; e.txt.Text = table.concat(info, " | "); e.txt.Position = Vector2.new(sp.X, sp.Y - 22)
				else e.line.Visible = false; e.txt.Visible = false end
			end
		end
	end

	if Cfg.aimbot then
		local tgt = findCombatTarget()
		if tgt then
			local targetCf = CFrame.lookAt(Camera.CFrame.Position, tgt.Position)
			if Cfg.aimMode == "Резкий" then Camera.CFrame = targetCf
			elseif Cfg.aimMode == "Легит" then Camera.CFrame = Camera.CFrame:Lerp(targetCf, math.clamp(Cfg.aimSmooth * 0.55, 0.04, 0.45))
			else Camera.CFrame = Camera.CFrame:Lerp(targetCf, math.clamp(Cfg.aimSmooth, 0.05, 1)) end
			if Cfg.aimTriggerTap and char then local tool = char:FindFirstChildOfClass("Tool"); if tool then pcall(function() tool:Activate() end) end end
		end
	end
end)
