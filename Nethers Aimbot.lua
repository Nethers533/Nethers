​​​​‍‌‌‍​​​​‍‌‌‍​​​​‍‌‌‍​​​​
​​​​‍‌‌‍​​​​‍‌‌‍​​​​‍‌‌‍​​​​​​​​‍‌‌‍​​​​‍‌‌‍​​​​‍‌‌‍​​​​
​​​​‍‌‌‍​​​​‍‌‌‍​​​​‍‌‌‍​ -- ================= NETHERS HUB | Rayfield UI =================
-- Made by Nethers

-- ================= SAFE WAIT (XENO FIX) =================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer

repeat task.wait() until workspace.CurrentCamera
local Camera = workspace.CurrentCamera

repeat task.wait() until LocalPlayer.Character
repeat task.wait() until LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

-- Wait Drawing (Xeno)
local tries = 0
while not Drawing and tries < 20 do
	task.wait(0.2)
	tries += 1
end
if not Drawing then
	warn("Drawing API non disponible (Xeno)")
	return
end

-- ================= LOAD RAYFIELD =================
local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

-- ================= SETTINGS =================
local Settings = {
	Aimbot = false,
	AimPart = "Head",
	AimSmooth = 0.18,
	Wallbang = true,
	TeamCheck = true,

	ESP = false,
	Skeleton = false,
	Tracers = false,
	Names = false,
	Health = false,
	FOV = false,

	SkeletonColor = Color3.fromRGB(0,255,170),
	TracerColor = Color3.fromRGB(255,255,255),
	FOVColor = Color3.fromRGB(255,0,0),
	FOVRadius = 150,
	Thickness = 1.5,

	Fly = false,
	FlySpeed = 45
}

-- ================= WINDOW =================
local Window = Rayfield:CreateWindow({
	Name = "Nethers Hub",
	LoadingTitle = "Nethers Hub",
	LoadingSubtitle = "Made by Nethers",
	ConfigurationSaving = {Enabled = false}
})

local Combat = Window:CreateTab("Combat", 4483362458)
local Visuals = Window:CreateTab("Visuals", 4483362458)
local Movement = Window:CreateTab("Movement", 4483362458)

-- ================= COMBAT =================
Combat:CreateToggle({Name="Aimbot", Callback=function(v) Settings.Aimbot=v end})
Combat:CreateToggle({Name="Wallbang", CurrentValue=true, Callback=function(v) Settings.Wallbang=v end})
Combat:CreateToggle({Name="Team Check", CurrentValue=true, Callback=function(v) Settings.TeamCheck=v end})
Combat:CreateSlider({
	Name="Aim Smooth",
	Range={0.05,0.5},
	Increment=0.01,
	CurrentValue=0.18,
	Callback=function(v) Settings.AimSmooth=v end
})

-- ================= VISUALS =================
Visuals:CreateToggle({Name="ESP", Callback=function(v) Settings.ESP=v end})
Visuals:CreateToggle({Name="Skeleton ESP", Callback=function(v) Settings.Skeleton=v end})
Visuals:CreateToggle({Name="Tracers", Callback=function(v) Settings.Tracers=v end})
Visuals:CreateToggle({Name="FOV Circle", Callback=function(v) Settings.FOV=v end})
Visuals:CreateToggle({Name="Names", Callback=function(v) Settings.Names=v end})
Visuals:CreateToggle({Name="Health", Callback=function(v) Settings.Health=v end})

Visuals:CreateSlider({
	Name="FOV Radius",
	Range={50,400},
	Increment=5,
	CurrentValue=150,
	Callback=function(v) Settings.FOVRadius=v end
})

Visuals:CreateSlider({
	Name="Line Thickness",
	Range={1,4},
	Increment=0.5,
	CurrentValue=1.5,
	Callback=function(v) Settings.Thickness=v end
})

Visuals:CreateColorPicker({
	Name="Skeleton Color",
	Color=Settings.SkeletonColor,
	Callback=function(c) Settings.SkeletonColor=c end
})

Visuals:CreateColorPicker({
	Name="Tracer Color",
	Color=Settings.TracerColor,
	Callback=function(c) Settings.TracerColor=c end
})

Visuals:CreateColorPicker({
	Name="FOV Color",
	Color=Settings.FOVColor,
	Callback=function(c) Settings.FOVColor=c end
})

-- ================= MOVEMENT =================
Movement:CreateToggle({Name="Fly", Callback=function(v) Settings.Fly=v end})
Movement:CreateSlider({
	Name="Fly Speed",
	Range={20,120},
	Increment=5,
	CurrentValue=45,
	Callback=function(v) Settings.FlySpeed=v end
})

-- ================= ESP CORE (SYNC FIX) =================
local Bones = {
	{"Head","UpperTorso"},{"UpperTorso","LowerTorso"},
	{"UpperTorso","LeftUpperArm"},{"LeftUpperArm","LeftLowerArm"},{"LeftLowerArm","LeftHand"},
	{"UpperTorso","RightUpperArm"},{"RightUpperArm","RightLowerArm"},{"RightLowerArm","RightHand"},
	{"LowerTorso","LeftUpperLeg"},{"LeftUpperLeg","LeftLowerLeg"},{"LeftLowerLeg","LeftFoot"},
	{"LowerTorso","RightUpperLeg"},{"RightUpperLeg","RightLowerLeg"},{"RightLowerLeg","RightFoot"}
}

local ESPObjects = {}

local function newLine()
	local l = Drawing.new("Line")
	l.Visible = false
	l.Transparency = 1
	return l
end

local function newText()
	local t = Drawing.new("Text")
	t.Center = true
	t.Outline = true
	t.Visible = false
	return t
end

local FOVCircle = Drawing.new("Circle")
FOVCircle.NumSides = 100
FOVCircle.Filled = false
FOVCircle.Visible = false
FOVCircle.Transparency = 1

RunService.RenderStepped:Connect(function()
	if not Settings.ESP then
		FOVCircle.Visible = false
		for _,obj in pairs(ESPObjects) do
			for _,v in pairs(obj) do v.Visible = false end
		end
		return
	end

	local mouse = UIS:GetMouseLocation()
	FOVCircle.Visible = Settings.FOV
	FOVCircle.Color = Settings.FOVColor
	FOVCircle.Radius = Settings.FOVRadius
	FOVCircle.Position = Vector2.new(mouse.X, mouse.Y)

	for _,plr in ipairs(Players:GetPlayers()) do
		if plr == LocalPlayer then continue end
		if Settings.TeamCheck and plr.Team == LocalPlayer.Team then continue end

		local char = plr.Character
		if not char then continue end

		local hrp = char:FindFirstChild("HumanoidRootPart")
		local hum = char:FindFirstChildOfClass("Humanoid")
		if not hrp or not hum or hum.Health <= 0 then continue end

		ESPObjects[char] = ESPObjects[char] or {}

		-- Skeleton
		if Settings.Skeleton then
			for i,b in ipairs(Bones) do
				local p1 = char:FindFirstChild(b[1], true)
				local p2 = char:FindFirstChild(b[2], true)
				local line = ESPObjects[char]["b"..i] or newLine()
				ESPObjects[char]["b"..i] = line

				if p1 and p2 then
					local v1,on1 = Camera:WorldToViewportPoint(p1.Position)
					local v2,on2 = Camera:WorldToViewportPoint(p2.Position)
					line.Visible = on1 and on2
					if line.Visible then
						line.From = Vector2.new(v1.X, v1.Y)
						line.To = Vector2.new(v2.X, v2.Y)
						line.Color = Settings.SkeletonColor
						line.Thickness = Settings.Thickness
					end
				else
					line.Visible = false
				end
			end
		end
	end
end) -- ================= AIMBOT XENO =================

Settings.AimOnShoot = false
Settings.AimPart = Settings.AimPart or "Head"

-- Dropdown pour choisir le point à viser
Combat:CreateDropdown({
	Name = "Aim Part",
	Options = {"Head","UpperTorso","HumanoidRootPart"},
	CurrentOption = {Settings.AimPart},
	Callback = function(v)
		Settings.AimPart = v[1]
	end
})

-- Toggle pour activer aim uniquement au tir
Combat:CreateToggle({
	Name = "Aim On Shoot",
	Callback = function(v)
		Settings.AimOnShoot = v
	end
})

-- Mouse state Xeno-safe
local MouseDown = false
UIS.InputBegan:Connect(function(input,gp)
	if gp then return end
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		MouseDown = true
	end
end)

UIS.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		MouseDown = false
	end
end)

-- Trouver la cible la plus proche du FOV
local function GetClosestTarget()
	local closest, shortest = nil, math.huge
	local mousePos = UIS:GetMouseLocation()

	for _,plr in ipairs(Players:GetPlayers()) do
		if plr == LocalPlayer then continue end
		if Settings.TeamCheck and plr.Team == LocalPlayer.Team then continue end

		local char = plr.Character
		if not char then continue end

		local hum = char:FindFirstChildOfClass("Humanoid")
		local part = char:FindFirstChild(Settings.AimPart)
		if not hum or hum.Health <= 0 or not part then continue end

		local pos, onScreen = Camera:WorldToViewportPoint(part.Position)
		if not onScreen then continue end

		local dist = (Vector2.new(pos.X,pos.Y) - mousePos).Magnitude
		if dist < shortest and dist <= Settings.FOVRadius then
			shortest = dist
			closest = part
		end
	end

	return closest
end

-- Aimbot Xeno-safe avec mousemoverel
RunService.RenderStepped:Connect(function()
	if not Settings.Aimbot then return end
	if Settings.AimOnShoot and not MouseDown then return end

	local target = GetClosestTarget()
	if target then
		local mousePos = UIS:GetMouseLocation()
		local targetPos, onScreen = Camera:WorldToViewportPoint(target.Position)
		if not onScreen then return end

		local dx = (targetPos.X - mousePos.X) * Settings.AimSmooth
		local dy = (targetPos.Y - mousePos.Y) * Settings.AimSmooth

		if mousemoverel then
			mousemoverel(dx, dy)
		end
	end
end)
