local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TeleportService = game:GetService("TeleportService")
local StarterGui = game:GetService("StarterGui")
local player = Players.LocalPlayer
local PlayerGui = player:WaitForChild("PlayerGui")
local camera = workspace.CurrentCamera

if PlayerGui:FindFirstChild("MainCheatMenu") then
	PlayerGui.MainCheatMenu:Destroy()
end

local Themes = {
	Dark = {
		Bg = Color3.fromRGB(30, 30, 30),
		Title = Color3.fromRGB(40, 40, 40),
		Button = Color3.fromRGB(50, 50, 50),
		Active = Color3.fromRGB(70, 70, 70),
		Text = Color3.fromRGB(255, 255, 255),
		Border = Color3.fromRGB(80, 80, 80)
	},
	Light = {
		Bg = Color3.fromRGB(240, 240, 240),
		Title = Color3.fromRGB(220, 220, 220),
		Button = Color3.fromRGB(200, 200, 200),
		Active = Color3.fromRGB(180, 180, 180),
		Text = Color3.fromRGB(20, 20, 20),
		Border = Color3.fromRGB(150, 150, 150)
	},
	Blue = {
		Bg = Color3.fromRGB(20, 25, 40),
		Title = Color3.fromRGB(30, 40, 60),
		Button = Color3.fromRGB(40, 50, 80),
		Active = Color3.fromRGB(60, 80, 120),
		Text = Color3.fromRGB(220, 230, 255),
		Border = Color3.fromRGB(80, 100, 150)
	},
	Red = {
		Bg = Color3.fromRGB(40, 15, 15),
		Title = Color3.fromRGB(60, 20, 20),
		Button = Color3.fromRGB(80, 30, 30),
		Active = Color3.fromRGB(120, 40, 40),
		Text = Color3.fromRGB(255, 220, 220),
		Border = Color3.fromRGB(150, 60, 60)
	}
}

local CurrentTheme = Themes.Dark
local CurrentFont = Enum.Font.SourceSans
local LineColor = Color3.fromRGB(255, 255, 255)

local Config = {
	Fly = false,
	Noclip = false,
	InfJump = false,
	HipHeight = 0,
	ESP = false,
	Crosshair = false,
	FOV = false,
	FOVSize = 100,
	Aimbot = false,
	AimbotSmooth = 0.3,
	Hitbox = false,
	HitboxSize = 5,
	MenuKey = Enum.KeyCode.RightControl
}

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MainCheatMenu"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 300, 0, 520)
MainFrame.Position = UDim2.new(1, -320, 0.5, -260)
MainFrame.BackgroundColor3 = CurrentTheme.Bg
MainFrame.BorderSizePixel = 1
MainFrame.BorderColor3 = CurrentTheme.Border
MainFrame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -30, 0, 30)
Title.BackgroundColor3 = CurrentTheme.Title
Title.BorderSizePixel = 0
Title.Text = "STREET MENU"
Title.TextColor3 = CurrentTheme.Text
Title.Font = CurrentFont
Title.TextSize = 16
Title.Parent = MainFrame

local MinimizeBtn = Instance.new("TextButton")
MinimizeBtn.Size = UDim2.new(0, 30, 0, 30)
MinimizeBtn.Position = UDim2.new(1, -30, 0, 0)
MinimizeBtn.BackgroundColor3 = CurrentTheme.Button
MinimizeBtn.Text = "-"
MinimizeBtn.TextColor3 = CurrentTheme.Text
MinimizeBtn.Font = CurrentFont
MinimizeBtn.TextSize = 18
MinimizeBtn.Parent = MainFrame

local function makeTab(name, x)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(0, 55, 0, 24)
	b.Position = UDim2.new(0, x, 0, 35)
	b.BackgroundColor3 = CurrentTheme.Button
	b.Text = name
	b.TextColor3 = CurrentTheme.Text
	b.Font = CurrentFont
	b.TextSize = 12
	b.Parent = MainFrame
	return b
end

local TabMain = makeTab("Main", 5)
local TabScripts = makeTab("Scripts", 65)
local TabPain = makeTab("Pain", 125)
local TabVisual = makeTab("Visual", 185)
local TabSettings = makeTab("Set", 245)

TabMain.BackgroundColor3 = CurrentTheme.Active

local function makePage()
	local p = Instance.new("Frame")
	p.Size = UDim2.new(1, -10, 1, -70)
	p.Position = UDim2.new(0, 5, 0, 65)
	p.BackgroundTransparency = 1
	p.Visible = false
	p.Parent = MainFrame
	return p
end

local MainPage = makePage()
MainPage.Visible = true
local ScriptsPage = makePage()
local PainPage = makePage()
local VisualPage = makePage()
local SettingsPage = makePage()

local function switchTab(page, btn)
	MainPage.Visible = false
	ScriptsPage.Visible = false
	PainPage.Visible = false
	VisualPage.Visible = false
	SettingsPage.Visible = false
	TabMain.BackgroundColor3 = CurrentTheme.Button
	TabScripts.BackgroundColor3 = CurrentTheme.Button
	TabPain.BackgroundColor3 = CurrentTheme.Button
	TabVisual.BackgroundColor3 = CurrentTheme.Button
	TabSettings.BackgroundColor3 = CurrentTheme.Button
	page.Visible = true
	btn.BackgroundColor3 = CurrentTheme.Active
end

TabMain.MouseButton1Click:Connect(function() switchTab(MainPage, TabMain) end)
TabScripts.MouseButton1Click:Connect(function() switchTab(ScriptsPage, TabScripts) end)
TabPain.MouseButton1Click:Connect(function() switchTab(PainPage, TabPain) end)
TabVisual.MouseButton1Click:Connect(function() switchTab(VisualPage, TabVisual) end)
TabSettings.MouseButton1Click:Connect(function() switchTab(SettingsPage, TabSettings) end)

local function makeLabel(parent, text, y)
	local l = Instance.new("TextLabel")
	l.Size = UDim2.new(1, 0, 0, 18)
	l.Position = UDim2.new(0, 0, 0, y)
	l.BackgroundTransparency = 1
	l.Text = text
	l.TextColor3 = CurrentTheme.Text
	l.Font = CurrentFont
	l.TextSize = 13
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.Parent = parent
	return l
end

local function makeBtn(parent, text, y, func)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, 0, 0, 28)
	b.Position = UDim2.new(0, 0, 0, y)
	b.BackgroundColor3 = CurrentTheme.Button
	b.Text = text
	b.TextColor3 = CurrentTheme.Text
	b.Font = CurrentFont
	b.TextSize = 13
	b.Parent = parent
	b.MouseButton1Click:Connect(func)
	return b
end

local function makeBox(parent, text, y)
	local b = Instance.new("TextBox")
	b.Size = UDim2.new(1, 0, 0, 26)
	b.Position = UDim2.new(0, 0, 0, y)
	b.BackgroundColor3 = CurrentTheme.Button
	b.Text = text
	b.TextColor3 = CurrentTheme.Text
	b.Font = CurrentFont
	b.TextSize = 13
	b.Parent = parent
	return b
end

local function makeToggle(parent, text, y, default, callback)
	local b = Instance.new("TextButton")
	b.Size = UDim2.new(1, 0, 0, 28)
	b.Position = UDim2.new(0, 0, 0, y)
	b.BackgroundColor3 = default and CurrentTheme.Active or CurrentTheme.Button
	b.Text = text .. ": " .. (default and "ON" or "OFF")
	b.TextColor3 = CurrentTheme.Text
	b.Font = CurrentFont
	b.TextSize = 13
	b.Parent = parent
	local state = default
	b.MouseButton1Click:Connect(function()
		state = not state
		b.Text = text .. ": " .. (state and "ON" or "OFF")
		b.BackgroundColor3 = state and CurrentTheme.Active or CurrentTheme.Button
		callback(state)
	end)
	return b
end

-- MAIN PAGE
makeLabel(MainPage, "Name: " .. player.DisplayName, 5)
makeLabel(MainPage, "UserId: " .. tostring(player.UserId), 25)

makeBtn(MainPage, "Rejoin", 55, function()
	TeleportService:Teleport(game.PlaceId, player)
end)

makeBtn(MainPage, "Server Hop", 90, function()
	local success, result = pcall(function()
		return game:GetService("HttpService"):JSONDecode(game:HttpGet("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"))
	end)
	if success and result and result.data then
		for _, server in pairs(result.data) do
			if server.playing < server.maxPlayers and server.id ~= game.JobId then
				TeleportService:TeleportToPlaceInstance(game.PlaceId, server.id, player)
				break
			end
		end
	end
end)

makeBtn(MainPage, "FPS Boost", 125, function()
	settings().Rendering.QualityLevel = 1
	for _, v in pairs(workspace:GetDescendants()) do
		if v:IsA("BasePart") then
			v.Material = Enum.Material.Plastic
			v.Reflectance = 0
		elseif v:IsA("Decal") or v:IsA("Texture") then
			v.Transparency = 1
		end
	end
	StarterGui:SetCore("SendNotification", {Title = "FPS Boost", Text = "Applied", Duration = 2})
end)

makeBtn(MainPage, "Copy My Position", 160, function()
	local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if root then
		local p = root.Position
		setclipboard(string.format("%.1f, %.1f, %.1f", p.X, p.Y, p.Z))
		StarterGui:SetCore("SendNotification", {Title = "Copied", Text = "Position copied", Duration = 2})
	end
end)

-- SCRIPTS PAGE
makeBtn(ScriptsPage, "Renz Menu (eustazz)", 5, function()
	local s, c = pcall(function()
		return game:HttpGet("https://raw.githubusercontent.com/AZIXWCKD/Ice/refs/heads/main/PVP%20MENUNIRENZ.txt", true)
	end)
	if s then
		c = c:gsub("\nend%)\n\n%-%- Soundboard", "\n\n-- Soundboard")
		local f = loadstring(c)
		if f then f() end
	end
end)

makeBtn(ScriptsPage, "Azi menu (Sky'$)", 40, function()
	local s, c = pcall(function()
		return game:HttpGet("https://raw.githubusercontent.com/AZIXWCKD/Myscript/refs/heads/main/xdxdnr82b.lua", true)
	end)
	if s then
		c = c:gsub("\nend%)\n\n%-%- Soundboard", "\n\n-- Soundboard")
		local f = loadstring(c)
		if f then f() end
	end
end)

makeBtn(ScriptsPage, "mnx aimbot (not working now)", 75, function()
	warn("mnx aimbot is currently not working")
end)

-- PAIN PAGE (Movement)
makeLabel(PainPage, "WalkSpeed", 5)
local SpeedBox = makeBox(PainPage, "16", 25)
SpeedBox.FocusLost:Connect(function()
	local v = tonumber(SpeedBox.Text)
	if v and player.Character and player.Character:FindFirstChild("Humanoid") then
		player.Character.Humanoid.WalkSpeed = v
	end
end)

makeLabel(PainPage, "JumpPower", 60)
local JumpBox = makeBox(PainPage, "50", 80)
JumpBox.FocusLost:Connect(function()
	local v = tonumber(JumpBox.Text)
	if v and player.Character and player.Character:FindFirstChild("Humanoid") then
		player.Character.Humanoid.UseJumpPower = true
		player.Character.Humanoid.JumpPower = v
	end
end)

makeLabel(PainPage, "HipHeight", 115)
local HipBox = makeBox(PainPage, "0", 135)
HipBox.FocusLost:Connect(function()
	local v = tonumber(HipBox.Text)
	if v and player.Character and player.Character:FindFirstChild("Humanoid") then
		player.Character.Humanoid.HipHeight = v
	end
end)

makeToggle(PainPage, "Fly", 175, false, function(state)
	Config.Fly = state
end)

makeToggle(PainPage, "Noclip", 210, false, function(state)
	Config.Noclip = state
end)

makeToggle(PainPage, "Infinite Jump", 245, false, function(state)
	Config.InfJump = state
end)

makeToggle(PainPage, "Track All", 280, false, function(state)
	Config.Track = state
	if not state then
		for _, v in pairs(TrackLabels) do if v then v:Destroy() end end
		TrackLabels = {}
		for _, v in pairs(TrackLines) do pcall(function() v:Remove() end) end
		TrackLines = {}
	end
end)

local TrackLabels = {}
local TrackLines = {}

-- VISUAL PAGE
makeToggle(VisualPage, "ESP", 5, false, function(state)
	Config.ESP = state
end)

makeToggle(VisualPage, "Crosshair", 40, false, function(state)
	Config.Crosshair = state
	if CrosshairFrame then
		CrosshairFrame.Visible = state
	end
end)

makeToggle(VisualPage, "FOV Circle", 75, false, function(state)
	Config.FOV = state
end)

makeLabel(VisualPage, "FOV Size", 110)
local FOVBox = makeBox(VisualPage, "100", 130)
FOVBox.FocusLost:Connect(function()
	local v = tonumber(FOVBox.Text)
	if v then Config.FOVSize = v end
end)

makeToggle(VisualPage, "Aimbot (RMB)", 170, false, function(state)
	Config.Aimbot = state
end)

makeToggle(VisualPage, "Hitbox Expander", 205, false, function(state)
	Config.Hitbox = state
end)

makeLabel(VisualPage, "Hitbox Size", 240)
local HitboxBox = makeBox(VisualPage, "5", 260)
HitboxBox.FocusLost:Connect(function()
	local v = tonumber(HitboxBox.Text)
	if v then Config.HitboxSize = v end
end)

-- SETTINGS PAGE
makeLabel(SettingsPage, "Font Style", 5)
local FontNormal = makeBtn(SettingsPage, "Normal Text", 25, function()
	CurrentFont = Enum.Font.SourceSans
	ApplyFont()
end)
local FontMinecraft = makeBtn(SettingsPage, "Minecraft Text", 55, function()
	CurrentFont = Enum.Font.Code
	ApplyFont()
end)

makeLabel(SettingsPage, "Theme", 95)
makeBtn(SettingsPage, "Dark", 115, function() ApplyTheme(Themes.Dark) end)
makeBtn(SettingsPage, "Light", 145, function() ApplyTheme(Themes.Light) end)
makeBtn(SettingsPage, "Blue", 175, function() ApplyTheme(Themes.Blue) end)
makeBtn(SettingsPage, "Red", 205, function() ApplyTheme(Themes.Red) end)

makeLabel(SettingsPage, "Track Line Color", 245)
makeBtn(SettingsPage, "White", 265, function()
	LineColor = Color3.fromRGB(255, 255, 255)
end)
makeBtn(SettingsPage, "Black", 295, function()
	LineColor = Color3.fromRGB(0, 0, 0)
end)

-- Apply functions
function ApplyFont()
	Title.Font = CurrentFont
	MinimizeBtn.Font = CurrentFont
	for _, v in pairs(MainFrame:GetDescendants()) do
		if v:IsA("TextLabel") or v:IsA("TextButton") or v:IsA("TextBox") then
			v.Font = CurrentFont
		end
	end
end

function ApplyTheme(theme)
	CurrentTheme = theme
	MainFrame.BackgroundColor3 = theme.Bg
	MainFrame.BorderColor3 = theme.Border
	Title.BackgroundColor3 = theme.Title
	Title.TextColor3 = theme.Text
	MinimizeBtn.BackgroundColor3 = theme.Button
	MinimizeBtn.TextColor3 = theme.Text
	for _, v in pairs(MainFrame:GetDescendants()) do
		if v:IsA("TextLabel") or v:IsA("TextButton") or v:IsA("TextBox") then
			v.TextColor3 = theme.Text
			if v:IsA("TextButton") or v:IsA("TextBox") then
				if v.BackgroundColor3 ~= theme.Active then
					v.BackgroundColor3 = theme.Button
				end
			end
		end
	end
end

-- Crosshair
local CrosshairFrame = Instance.new("Frame")
CrosshairFrame.Size = UDim2.new(0, 12, 0, 12)
CrosshairFrame.Position = UDim2.new(0.5, -6, 0.5, -6)
CrosshairFrame.BackgroundTransparency = 1
CrosshairFrame.Visible = false
CrosshairFrame.Parent = ScreenGui

local crossH = Instance.new("Frame")
crossH.Size = UDim2.new(1, 0, 0, 2)
crossH.Position = UDim2.new(0, 0, 0.5, -1)
crossH.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
crossH.BorderSizePixel = 0
crossH.Parent = CrosshairFrame

local crossV = Instance.new("Frame")
crossV.Size = UDim2.new(0, 2, 1, 0)
crossV.Position = UDim2.new(0.5, -1, 0, 0)
crossV.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
crossV.BorderSizePixel = 0
crossV.Parent = CrosshairFrame

-- FOV Circle
local FOVCircle = nil
pcall(function()
	FOVCircle = Drawing.new("Circle")
	FOVCircle.Thickness = 1.5
	FOVCircle.NumSides = 64
	FOVCircle.Radius = Config.FOVSize
	FOVCircle.Filled = false
	FOVCircle.Color = Color3.fromRGB(255, 255, 255)
	FOVCircle.Visible = false
	FOVCircle.Transparency = 0.8
end)

-- ESP objects
local ESPObjects = {}

local function clearESP()
	for _, v in pairs(ESPObjects) do
		pcall(function() v:Remove() end)
	end
	ESPObjects = {}
end

-- Fly body
local flyBV, flyBG

-- Main loop
RunService.RenderStepped:Connect(function()
	local char = player.Character
	local hum = char and char:FindFirstChild("Humanoid")
	local root = char and char:FindFirstChild("HumanoidRootPart")

	-- Fly
	if Config.Fly and root and hum then
		hum.PlatformStand = true
		if not flyBV then
			flyBV = Instance.new("BodyVelocity")
			flyBV.MaxForce = Vector3.new(1e5, 1e5, 1e5)
			flyBV.Velocity = Vector3.zero
			flyBV.Parent = root
			flyBG = Instance.new("BodyGyro")
			flyBG.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
			flyBG.P = 1e4
			flyBG.Parent = root
		end
		local dir = Vector3.zero
		if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir = dir + camera.CFrame.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir = dir - camera.CFrame.LookVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir = dir - camera.CFrame.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir = dir + camera.CFrame.RightVector end
		if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3.new(0, 1, 0) end
		if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then dir = dir - Vector3.new(0, 1, 0) end
		flyBV.Velocity = dir.Unit * 50
		flyBG.CFrame = camera.CFrame
	else
		if flyBV then flyBV:Destroy() flyBV = nil end
		if flyBG then flyBG:Destroy() flyBG = nil end
		if hum then hum.PlatformStand = false end
	end

	-- Noclip
	if Config.Noclip and char then
		for _, part in pairs(char:GetDescendants()) do
			if part:IsA("BasePart") then
				part.CanCollide = false
			end
		end
	end

	-- FOV
	if FOVCircle then
		FOVCircle.Position = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y / 2)
		FOVCircle.Radius = Config.FOVSize
		FOVCircle.Visible = Config.FOV
	end

	-- Track All
	if Config.Track and root then
		for _, v in pairs(TrackLabels) do if v then v:Destroy() end end
		TrackLabels = {}
		for _, v in pairs(TrackLines) do pcall(function() v:Remove() end) end
		TrackLines = {}

		local y = 320
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
				local targetRoot = plr.Character.HumanoidRootPart
				local pos = targetRoot.Position

				local l = Instance.new("TextLabel")
				l.Size = UDim2.new(1, 0, 0, 14)
				l.Position = UDim2.new(0, 0, 0, y)
				l.BackgroundTransparency = 1
				l.Text = plr.DisplayName .. " | " .. math.floor(pos.X) .. "," .. math.floor(pos.Y) .. "," .. math.floor(pos.Z)
				l.TextColor3 = CurrentTheme.Text
				l.Font = CurrentFont
				l.TextSize = 11
				l.TextXAlignment = Enum.TextXAlignment.Left
				l.Parent = PainPage
				table.insert(TrackLabels, l)
				y = y + 14

				pcall(function()
					local lin = Drawing.new("Line")
					lin.Thickness = 1.5
					lin.Color = LineColor
					lin.Transparency = 1
					lin.Visible = true
					local fromPos = camera:WorldToViewportPoint(root.Position)
					local toPos = camera:WorldToViewportPoint(targetRoot.Position)
					lin.From = Vector2.new(fromPos.X, fromPos.Y)
					lin.To = Vector2.new(toPos.X, toPos.Y)
					table.insert(TrackLines, lin)
				end)
			end
		end
	end

	-- ESP
	if Config.ESP then
		clearESP()
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") and plr.Character:FindFirstChild("Humanoid") then
				local rootPart = plr.Character.HumanoidRootPart
				local head = plr.Character:FindFirstChild("Head")
				local hum = plr.Character.Humanoid
				if head then
					pcall(function()
						local pos, onScreen = camera:WorldToViewportPoint(head.Position)
						if onScreen then
							local text = Drawing.new("Text")
							text.Text = plr.DisplayName .. " [" .. math.floor(hum.Health) .. "]"
							text.Size = 14
							text.Color = Color3.fromRGB(255, 255, 255)
							text.Center = true
							text.Outline = true
							text.Position = Vector2.new(pos.X, pos.Y - 30)
							text.Visible = true
							table.insert(ESPObjects, text)
						end
					end)
				end
			end
		end
	else
		clearESP()
	end

	-- Aimbot (hold RMB)
	if Config.Aimbot and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) and root then
		local closest, closestDist = nil, Config.FOVSize
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= player and plr.Character and plr.Character:FindFirstChild("Head") and plr.Character:FindFirstChild("Humanoid") and plr.Character.Humanoid.Health > 0 then
				local head = plr.Character.Head
				local screenPos, onScreen = camera:WorldToViewportPoint(head.Position)
				if onScreen then
					local dist = (Vector2.new(screenPos.X, screenPos.Y) - Vector2.new(camera.ViewportSize.X/2, camera.ViewportSize.Y/2)).Magnitude
					if dist < closestDist then
						closestDist = dist
						closest = head
					end
				end
			end
		end
		if closest then
			local targetCF = CFrame.new(camera.CFrame.Position, closest.Position)
			camera.CFrame = camera.CFrame:Lerp(targetCF, Config.AimbotSmooth)
		end
	end

	-- Hitbox
	if Config.Hitbox then
		for _, plr in ipairs(Players:GetPlayers()) do
			if plr ~= player and plr.Character then
				for _, part in pairs(plr.Character:GetChildren()) do
					if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
						part.Size = Vector3.new(Config.HitboxSize, Config.HitboxSize, Config.HitboxSize)
						part.Transparency = 0.7
						part.CanCollide = false
					end
				end
			end
		end
	end
end)

-- Infinite Jump
UserInputService.JumpRequest:Connect(function()
	if Config.InfJump and player.Character and player.Character:FindFirstChild("Humanoid") then
		player.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
	end
end)

-- Keybind toggle menu
UserInputService.InputBegan:Connect(function(input, gp)
	if gp then return end
	if input.KeyCode == Config.MenuKey then
		MainFrame.Visible = not MainFrame.Visible
	end
end)

-- Minimize
local minimized = false
MinimizeBtn.MouseButton1Click:Connect(function()
	minimized = not minimized
	if minimized then
		MainFrame.Size = UDim2.new(0, 300, 0, 30)
		for _, v in pairs({TabMain, TabScripts, TabPain, TabVisual, TabSettings, MainPage, ScriptsPage, PainPage, VisualPage, SettingsPage}) do
			v.Visible = false
		end
		MinimizeBtn.Text = "+"
	else
		MainFrame.Size = UDim2.new(0, 300, 0, 520)
		TabMain.Visible = true
		TabScripts.Visible = true
		TabPain.Visible = true
		TabVisual.Visible = true
		TabSettings.Visible = true
		switchTab(MainPage, TabMain)
		MinimizeBtn.Text = "-"
	end
end)

-- Drag
local drag, dragStart, startPos = false, nil, nil
Title.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		drag = true
		dragStart = input.Position
		startPos = MainFrame.Position
	end
end)
Title.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		drag = false
	end
end)
UserInputService.InputChanged:Connect(function(input)
	if drag and input.UserInputType == Enum.UserInputType.MouseMovement then
		local delta = input.Position - dragStart
		MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
	end
end)

-- Resize
local ResizeHandle = Instance.new("TextButton")
ResizeHandle.Size = UDim2.new(0, 16, 0, 16)
ResizeHandle.Position = UDim2.new(1, -16, 1, -16)
ResizeHandle.BackgroundColor3 = Color3.fromRGB(100, 100, 100)
ResizeHandle.Text = ""
ResizeHandle.Parent = MainFrame

local resizing, startSize, startMouse = false, nil, nil
ResizeHandle.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		resizing = true
		startSize = MainFrame.Size
		startMouse = input.Position
	end
end)
UserInputService.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		resizing = false
	end
end)
UserInputService.InputChanged:Connect(function(input)
	if resizing and input.UserInputType == Enum.UserInputType.MouseMovement then
		local delta = input.Position - startMouse
		MainFrame.Size = UDim2.new(0, math.clamp(startSize.X.Offset + delta.X, 250, 500), 0, math.clamp(startSize.Y.Offset + delta.Y, 300, 700))
	end
end)

print("Street Menu loaded | RightCtrl to toggle")
