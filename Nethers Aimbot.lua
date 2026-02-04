-- =====================================================
-- NETHERS HUB | XENO COMPATIBLE + KEY SYSTEM
-- Made by Nethers
-- =====================================================

-- ================= ANTI MODIFY =================
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local __INTEGRITY = "NETHERS HUB | XENO COMPATIBLE + KEY SYSTEM | Made by Nethers"

local function __FAIL()
    LocalPlayer:Kick("Script modified ❌")
end

if not string.find(__INTEGRITY, "NETHERS HUB")
or not string.find(__INTEGRITY, "XENO COMPATIBLE")
or not string.find(__INTEGRITY, "Nethers") then
    __FAIL()
    return
end

-- ================= SERVICES =================
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")

-- ================= KEY SYSTEM =================
local ValidKeys = {
    ["xiEdyQk9wS"] = true,
    ["EqKM25dMSvHuiFnp"] = true,
    ["f+-8akSG1aDB2nQj"] = true,
    ["CSS-,YMo`w3dsOB"] = true,
    [">.mr[rfG^>dK8e:qJbN=].heZL}GK]"] = true,
    ["Cj8uO9u4c4RODs9NGvwmE4kQJwJlQaja"] = true,
    ["1E52C"] = true,
    ["F9714169A7C5E"] = true,
    ["367C38279B46A8C2211AC3772C1F7"] = true,
    ["Nethers 2026"] = "LIFETIME"
}

local KeyAccepted = false

-- ================= KEY GUI =================
local KeyGui = Instance.new("ScreenGui", game.CoreGui)
KeyGui.Name = "NethersKey"

local Frame = Instance.new("Frame", KeyGui)
Frame.Size = UDim2.fromOffset(300,150)
Frame.Position = UDim2.fromScale(0.5,0.5)
Frame.AnchorPoint = Vector2.new(0.5,0.5)
Frame.BackgroundColor3 = Color3.fromRGB(25,25,25)

local Title = Instance.new("TextLabel", Frame)
Title.Size = UDim2.new(1,0,0,40)
Title.BackgroundTransparency = 1
Title.Text = "ENTER KEY"
Title.TextColor3 = Color3.new(1,1,1)
Title.Font = Enum.Font.GothamBold
Title.TextScaled = true

local Box = Instance.new("TextBox", Frame)
Box.Size = UDim2.fromOffset(260,40)
Box.Position = UDim2.fromOffset(20,60)
Box.PlaceholderText = "Paste your key"
Box.Text = ""
Box.TextColor3 = Color3.new(1,1,1)
Box.BackgroundColor3 = Color3.fromRGB(40,40,40)
Box.Font = Enum.Font.Gotham
Box.TextScaled = true

local Btn = Instance.new("TextButton", Frame)
Btn.Size = UDim2.fromOffset(260,30)
Btn.Position = UDim2.fromOffset(20,110)
Btn.Text = "VERIFY"
Btn.Font = Enum.Font.GothamBold
Btn.TextScaled = true
Btn.BackgroundColor3 = Color3.fromRGB(60,60,60)
Btn.TextColor3 = Color3.new(1,1,1)

Btn.MouseButton1Click:Connect(function()
    local key = Box.Text
    if ValidKeys[key] then
        KeyAccepted = true
        KeyGui:Destroy()
    else
        LocalPlayer:Kick("invalid key | discord.gg/PDKfajKW")
    end
end)

repeat task.wait() until KeyAccepted

-- ================= CAMERA / DRAWING =================
repeat task.wait() until workspace.CurrentCamera
local Camera = workspace.CurrentCamera
repeat task.wait() until LocalPlayer.Character
repeat task.wait() until LocalPlayer.Character:FindFirstChild("HumanoidRootPart")

local tries = 0
while not Drawing and tries < 30 do
    task.wait(0.2)
    tries += 1
end
if not Drawing then return end

-- ================= UI =================
local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

local Settings = {
    Aimbot = false,
    AimPart = "Head",
    AimSmooth = 0.18,
    TeamCheck = true,
    WallCheck = true,
    FOV = true,
    FOVRadius = 150,
    FOVColor = Color3.fromRGB(255,0,0),
    SkeletonESP = false,
    Tracers = false,
    SkeletonColor = Color3.fromRGB(0,255,170),
    TracerColor = Color3.fromRGB(255,255,255),
    Thickness = 1.5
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

-- ================= UI CONTROLS =================
Combat:CreateToggle({Name="Aimbot (RMB)", Callback=function(v) Settings.Aimbot=v end})
Combat:CreateDropdown({Name="Aim Part", Options={"Head","UpperTorso","HumanoidRootPart"}, CurrentOption={"Head"}, Callback=function(v) Settings.AimPart=v[1] end})
Combat:CreateSlider({Name="Aim Smooth", Range={0.05,0.4}, Increment=0.01, CurrentValue=0.18, Callback=function(v) Settings.AimSmooth=v end})
Combat:CreateToggle({Name="Team Check", CurrentValue=true, Callback=function(v) Settings.TeamCheck=v end})
Combat:CreateToggle({Name="Wall Check", CurrentValue=true, Callback=function(v) Settings.WallCheck=v end})

Visuals:CreateToggle({Name="FOV Circle", CurrentValue=true, Callback=function(v) Settings.FOV=v end})
Visuals:CreateSlider({Name="FOV Radius", Range={50,400}, Increment=5, CurrentValue=150, Callback=function(v) Settings.FOVRadius=v end})
Visuals:CreateColorPicker({Name="FOV Color", Color=Settings.FOVColor, Callback=function(c) Settings.FOVColor=c end})
Visuals:CreateToggle({Name="Skeleton ESP", Callback=function(v) Settings.SkeletonESP=v end})
Visuals:CreateToggle({Name="Tracers", Callback=function(v) Settings.Tracers=v end})
Visuals:CreateColorPicker({Name="Skeleton Color", Color=Settings.SkeletonColor, Callback=function(c) Settings.SkeletonColor=c end})
Visuals:CreateColorPicker({Name="Tracer Color", Color=Settings.TracerColor, Callback=function(c) Settings.TracerColor=c end})

-- ================= DRAWING OBJECTS =================
local FOVCircle = Drawing.new("Circle")
FOVCircle.NumSides = 100
FOVCircle.Filled = false
FOVCircle.Transparency = 1

local Bones = {
    {"Head","UpperTorso"},{"UpperTorso","LowerTorso"},
    {"UpperTorso","LeftUpperArm"},{"LeftUpperArm","LeftLowerArm"},{"LeftLowerArm","LeftHand"},
    {"UpperTorso","RightUpperArm"},{"RightUpperArm","RightLowerArm"},{"RightLowerArm","RightHand"},
    {"LowerTorso","LeftUpperLeg"},{"LeftUpperLeg","LeftLowerLeg"},{"LeftLowerLeg","LeftFoot"},
    {"LowerTorso","RightUpperLeg"},{"RightUpperLeg","RightLowerLeg"},{"RightLowerLeg","RightFoot"}
}

local ESP = {}
local function NewLine()
    local l = Drawing.new("Line")
    l.Transparency = 1
    l.Visible = false
    return l
end

local function ClearESP(char)
    if ESP[char] then
        for _,o in pairs(ESP[char]) do
            if o.Remove then o:Remove() end
        end
        ESP[char] = nil
    end
end

-- ================= AIMBOT INPUT =================
local RMB = false
UIS.InputBegan:Connect(function(i,gp)
    if not gp and i.UserInputType == Enum.UserInputType.MouseButton2 then RMB = true end
end)
UIS.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton2 then RMB = false end
end)

-- ================= WALL CHECK =================
local RayParams = RaycastParams.new()
RayParams.FilterType = Enum.RaycastFilterType.Blacklist
RayParams.IgnoreWater = true

local function Visible(part,char)
    if not Settings.WallCheck then return true end
    RayParams.FilterDescendantsInstances = {LocalPlayer.Character, char}
    local r = workspace:Raycast(Camera.CFrame.Position, part.Position - Camera.CFrame.Position, RayParams)
    return not r or r.Instance:IsDescendantOf(char)
end

-- ================= TARGET =================
local function GetTarget()
    local best,dist=nil,math.huge
    local mouse=UIS:GetMouseLocation()
    for _,p in ipairs(Players:GetPlayers()) do
        if p==LocalPlayer then continue end
        if Settings.TeamCheck and p.Team==LocalPlayer.Team then continue end
        local c=p.Character
        local h=c and c:FindFirstChildOfClass("Humanoid")
        local part=c and c:FindFirstChild(Settings.AimPart)
        if not h or h.Health<=0 or not part then continue end
        local pos,on=Camera:WorldToViewportPoint(part.Position)
        if not on then continue end
        local d=(Vector2.new(pos.X,pos.Y)-mouse).Magnitude
        if d<Settings.FOVRadius and d<dist and Visible(part,c) then
            dist=d best=part
        end
    end
    return best
end

-- ================= MAIN LOOP =================
RunService.RenderStepped:Connect(function()
    local mouse=UIS:GetMouseLocation()
    FOVCircle.Visible=Settings.FOV
    FOVCircle.Color=Settings.FOVColor
    FOVCircle.Radius=Settings.FOVRadius
    FOVCircle.Position=Vector2.new(mouse.X,mouse.Y)

    for _,p in pairs(Players:GetPlayers()) do
        if p==LocalPlayer then continue end
        if Settings.TeamCheck and p.Team==LocalPlayer.Team then
            if p.Character then ClearESP(p.Character) end
            continue
        end
        local c=p.Character
        local h=c and c:FindFirstChildOfClass("Humanoid")
        local hrp=c and c:FindFirstChild("HumanoidRootPart")
        if not h or h.Health<=0 or not hrp then
            if c then ClearESP(c) end
            continue
        end
        ESP[c]=ESP[c] or {}

        if Settings.Tracers then
            local t=ESP[c].Tracer or NewLine()
            ESP[c].Tracer=t
            local pos,vis=Camera:WorldToViewportPoint(hrp.Position)
            t.Visible=vis
            if vis then
                t.From=Vector2.new(Camera.ViewportSize.X/2,Camera.ViewportSize.Y)
                t.To=Vector2.new(pos.X,pos.Y)
                t.Color=Settings.TracerColor
                t.Thickness=Settings.Thickness
            end
        elseif ESP[c].Tracer then
            ESP[c].Tracer.Visible=false
        end

        for i,b in ipairs(Bones) do
            local l=ESP[c][i] or NewLine()
            ESP[c][i]=l
            if Settings.SkeletonESP then
                local p1=c:FindFirstChild(b[1],true)
                local p2=c:FindFirstChild(b[2],true)
                if p1 and p2 then
                    local v1,o1=Camera:WorldToViewportPoint(p1.Position)
                    local v2,o2=Camera:WorldToViewportPoint(p2.Position)
                    l.Visible=o1 and o2
                    if l.Visible then
                        l.From=Vector2.new(v1.X,v1.Y)
                        l.To=Vector2.new(v2.X,v2.Y)
                        l.Color=Settings.SkeletonColor
                        l.Thickness=Settings.Thickness
                    end
                else
                    l.Visible=false
                end
            else
                l.Visible=false
            end
        end
    end

    if Settings.Aimbot and RMB then
        local t=GetTarget()
        if t and mousemoverel then
            local pos=Camera:WorldToViewportPoint(t.Position)
            mousemoverel((pos.X-mouse.X)*Settings.AimSmooth,(pos.Y-mouse.Y)*Settings.AimSmooth)
        end
    end
end)

