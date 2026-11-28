G:
-- autofarm.lua — MM2 Autofarm (Delta / Android)
-- Speed 20, GUI карточка, fly collect

local P = game:GetService("Players").LocalPlayer
local R = game:GetService("RunService")
local W = game:GetService("Workspace")
local T = game:GetService("TweenService")

local G = Instance.new("ScreenGui", game:GetService("CoreGui"))
G.Name = "AutoFarm"
G.ResetOnSpawn = false

local F = Instance.new("Frame", G)
F.Size = UDim2.new(0, 220, 0, 130)
F.Position = UDim2.new(0, 24, 0, 24)
F.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
F.BorderSizePixel = 0
F.Active = true
F.Draggable = true
F.ClipsDescendants = true
Instance.new("UICorner", F).CornerRadius = UDim.new(0, 10)

local S = Instance.new("UIStroke", F)
S.Color = Color3.fromRGB(0, 255, 140)
S.Thickness = 1
S.Transparency = 0.6

local A = Instance.new("Frame", F)
A.Size = UDim2.new(0, 4, 1, 0)
A.BackgroundColor3 = Color3.fromRGB(0, 255, 140)
A.BorderSizePixel = 0

local H = Instance.new("TextLabel", F)
H.Size = UDim2.new(1, -16, 0, 34)
H.Position = UDim2.new(0, 12, 0, 0)
H.BackgroundTransparency = 1
H.Text = "AUTOFARM"
H.TextColor3 = Color3.fromRGB(0, 255, 140)
H.Font = Enum.Font.GothamBold
H.TextSize = 15
H.TextXAlignment = Enum.TextXAlignment.Left

local D = Instance.new("Frame", F)
D.Size = UDim2.new(1, -24, 0, 1)
D.Position = UDim2.new(0, 12, 0, 34)
D.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
D.BorderSizePixel = 0

local ST = Instance.new("Frame", F)
ST.Size = UDim2.new(0, 8, 0, 8)
ST.Position = UDim2.new(1, -22, 0, 13)
ST.BackgroundColor3 = Color3.fromRGB(120, 120, 130)
ST.BorderSizePixel = 0
Instance.new("UICorner", ST).CornerRadius = UDim.new(1, 0)

local L = Instance.new("TextLabel", F)
L.Size = UDim2.new(0, 100, 0, 20)
L.Position = UDim2.new(0, 12, 0, 48)
L.BackgroundTransparency = 1
L.Text = "Fly Collect"
L.TextColor3 = Color3.fromRGB(200, 200, 210)
L.Font = Enum.Font.Gotham
L.TextSize = 13
L.TextXAlignment = Enum.TextXAlignment.Left

local B = Instance.new("TextButton", F)
B.Size = UDim2.new(0, 72, 0, 30)
B.Position = UDim2.new(1, -84, 0, 44)
B.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
B.Text = "OFF"
B.TextColor3 = Color3.fromRGB(150, 150, 160)
B.Font = Enum.Font.GothamBold
B.TextSize = 12
B.BorderSizePixel = 0
B.AutoButtonColor = false
Instance.new("UICorner", B).CornerRadius = UDim.new(0, 8)

local Bs = Instance.new("UIStroke", B)
Bs.Color = Color3.fromRGB(70, 70, 80)
Bs.Thickness = 1

local SP = Instance.new("TextLabel", F)
SP.Size = UDim2.new(0, 100, 0, 16)
SP.Position = UDim2.new(0, 12, 0, 86)
SP.BackgroundTransparency = 1
SP.Text = "Speed: 20"
SP.TextColor3 = Color3.fromRGB(110, 110, 120)
SP.Font = Enum.Font.Gotham
SP.TextSize = 11
SP.TextXAlignment = Enum.TextXAlignment.Left

local INF = Instance.new("TextLabel", F)
INF.Size = UDim2.new(1, -24, 0, 16)
INF.Position = UDim2.new(0, 12, 0, 106)
INF.BackgroundTransparency = 1
INF.Text = "idle"
INF.TextColor3 = Color3.fromRGB(90, 90, 100)
INF.Font = Enum.Font.Gotham
INF.TextSize = 11
INF.TextXAlignment = Enum.TextXAlignment.Left

local on = false
local bv, nobv

local function stop()
if bv then bv:Destroy(); bv = nil end
if nobv then nobv:Destroy(); nobv = nil end
end

local function fly()
local c = P.Character
if not c then return end
local h = c:FindFirstChild("HumanoidRootPart")
if not h then return end
stop()
nobv = Instance.new("BodyVelocity", h)
nobv.Velocity = Vector3.zero
nobv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
bv = Instance.new("BodyVelocity", h)
bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
bv.Velocity = Vector3.zero
end

local function setOn(v)
on = v
B.Text = on and "ON" or "OFF"
ST.BackgroundColor3 = on and Color3.fromRGB(0, 255, 140) or Color3.fromRGB(120, 120, 130)
T:Create(B, {
BackgroundColor3 = on and Color3.fromRGB(0, 140, 80) or Color3.fromRGB(45, 45, 55),

G:
TextColor3 = on and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(150, 150, 160)
}, TweenInfo.new(0.2)):Play()
T:Create(Bs, {
Color = on and Color3.fromRGB(0, 255, 140) or Color3.fromRGB(70, 70, 80)
}, TweenInfo.new(0.2)):Play()
if on then fly() else stop(); INF.Text = "idle" end
end

B.MouseButton1Click:Connect(function() setOn(not on) end)

R.Heartbeat:Connect(function()
if not on then return end
local c = P.Character
if not c then return end
local h = c:FindFirstChild("HumanoidRootPart")
if not h then return end
if not bv or bv.Parent ~= h then fly() end
local best, bd = nil, math.huge
for _, o in ipairs(W:GetDescendants()) do
if o:IsA("BasePart") and o.Parent then
local n = o.Name:lower()
if n:find("coin") or n:find("drop") or n:find("cash") or n:find("money") then
local d = (o.Position - h.Position).Magnitude
if d < bd then bd = d; best = o end
end
end
end
if best then
bv.Velocity = (best.Position - h.Position).Unit * 20
INF.Text = "→ " .. best.Name .. " (" .. math.floor(bd) .. "m)"
else
bv.Velocity = Vector3.zero
INF.Text = "no target"
end
end)

P.CharacterAdded:Connect(function()
task.wait(1)
if on then fly() end
end)
