G:
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local LP = Players.LocalPlayer
local oldGravity = Workspace.Gravity

-- === НАСТРОЙКИ ===
local config = {
speed = 45,
autoFarm = false,
autoReset = false,
target = nil,
maxCoins = 40
}

-- Чтение данных профиля для проверки монет
local profileModule = ReplicatedStorage:FindFirstChild("Modules") and ReplicatedStorage.Modules:FindFirstChild("ProfileData")
local ProfileData = nil
pcall(function() if profileModule then ProfileData = require(profileModule) end end)

-- === СОЗДАНИЕ ПРЕМИУМ GUI ===
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "HelloHubPerfect"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = LP:WaitForChild("PlayerGui")

local Shadow = Instance.new("ImageLabel", ScreenGui)
Shadow.Size = UDim2.new(0, 380, 0, 290)
Shadow.Position = UDim2.new(0.5, -190, 0.5, -145)
Shadow.BackgroundTransparency = 1
Shadow.Image = "rbxassetid://5554236805" 
Shadow.ImageColor3 = Color3.fromRGB(0, 0, 0)
Shadow.ImageTransparency = 0.4
Shadow.ScaleType = Enum.ScaleType.Slice
Shadow.SliceCenter = Rect.new(23, 23, 277, 277)
Shadow.ZIndex = 1

local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 360, 0, 270)
Main.Position = UDim2.new(0.5, -180, 0.5, -135)
Main.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Main.Active = false 
Main.ZIndex = 2
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 12)

local MainGradient = Instance.new("UIGradient", Main)
MainGradient.Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromRGB(22, 22, 28)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 12, 15))
})
MainGradient.Rotation = 90

local MainStroke = Instance.new("UIStroke", Main)
MainStroke.Color = Color3.fromRGB(45, 45, 55)
MainStroke.Thickness = 1.5

local TopBar = Instance.new("Frame", Main)
TopBar.Size = UDim2.new(1, 0, 0, 40)
TopBar.BackgroundTransparency = 1
TopBar.Active = true
TopBar.ZIndex = 10

local Title = Instance.new("TextLabel", TopBar)
Title.Size = UDim2.new(1, -60, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "hello hub"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBlack
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Left

local MinBtn = Instance.new("TextButton", TopBar)
MinBtn.Size = UDim2.new(0, 24, 0, 24)
MinBtn.Position = UDim2.new(1, -35, 0.5, -12)
MinBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
MinBtn.Text = "-"
MinBtn.TextColor3 = Color3.fromRGB(200, 200, 210)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 18
MinBtn.BorderSizePixel = 0
MinBtn.ZIndex = 11
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 6)

local HubLogo = Instance.new("TextButton", Main)
HubLogo.Size = UDim2.new(0, 45, 0, 45)
HubLogo.Position = UDim2.new(0.5, -22.5, 0.5, -22.5)
HubLogo.BackgroundColor3 = Color3.fromRGB(16, 16, 20)
HubLogo.Text = "H"
HubLogo.TextColor3 = Color3.fromRGB(0, 255, 140)
HubLogo.Font = Enum.Font.GothamBlack
HubLogo.TextSize = 24
HubLogo.BorderSizePixel = 0
HubLogo.Visible = false
HubLogo.ZIndex = 20
Instance.new("UICorner", HubLogo).CornerRadius = UDim.new(0, 10)
local HubLogoStroke = Instance.new("UIStroke", HubLogo)
HubLogoStroke.Color = Color3.fromRGB(0, 255, 140)
HubLogoStroke.Thickness = 1.5
HubLogoStroke.Transparency = 0.3

local Sidebar = Instance.new("Frame", Main)
Sidebar.Size = UDim2.new(0, 110, 1, -40)
Sidebar.Position = UDim2.new(0, 0, 0, 40)
Sidebar.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
Sidebar.BorderSizePixel = 0

G:
local SidebarDivider = Instance.new("Frame", Sidebar)
SidebarDivider.Size = UDim2.new(0, 1, 1, 0)
SidebarDivider.Position = UDim2.new(1, 0, 0, 0)
SidebarDivider.BackgroundColor3 = Color3.fromRGB(40, 40, 48)
SidebarDivider.BorderSizePixel = 0

local TabMain = Instance.new("TextButton", Sidebar)
TabMain.Size = UDim2.new(1, -20, 0, 34)
TabMain.Position = UDim2.new(0, 10, 0, 15)
TabMain.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
TabMain.Text = "Main"
TabMain.TextColor3 = Color3.fromRGB(0, 255, 140)
TabMain.Font = Enum.Font.GothamBold
TabMain.TextSize = 12
TabMain.BorderSizePixel = 0
Instance.new("UICorner", TabMain).CornerRadius = UDim.new(0, 6)

local Content = Instance.new("Frame", Main)
Content.Size = UDim2.new(1, -110, 1, -40)
Content.Position = UDim2.new(0, 110, 0, 40)
Content.BackgroundTransparency = 1

local ContentPadding = Instance.new("UIPadding", Content)
ContentPadding.PaddingTop = UDim.new(0, 20)
ContentPadding.PaddingLeft = UDim.new(0, 15)
ContentPadding.PaddingRight = UDim.new(0, 15)

local ContentList = Instance.new("UIListLayout", Content)
ContentList.Padding = UDim.new(0, 20)
ContentList.SortOrder = Enum.SortOrder.LayoutOrder

local function createToggle(name, layoutOrder, defaultVal, callback)
local Frame = Instance.new("Frame", Content)
Frame.Size = UDim2.new(1, 0, 0, 24)
Frame.BackgroundTransparency = 1
Frame.LayoutOrder = layoutOrder

local Text = Instance.new("TextLabel", Frame)
Text.Size = UDim2.new(1, -50, 1, 0)
Text.BackgroundTransparency = 1
Text.Text = name
Text.TextColor3 = Color3.fromRGB(220, 220, 230)
Text.Font = Enum.Font.GothamBold
Text.TextSize = 13
Text.TextXAlignment = Enum.TextXAlignment.Left

local Btn = Instance.new("TextButton", Frame)
Btn.Size = UDim2.new(0, 44, 0, 24)
Btn.Position = UDim2.new(1, -44, 0.5, -12)
Btn.BackgroundColor3 = defaultVal and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(35, 35, 42)
Btn.Text = ""
Btn.BorderSizePixel = 0
Btn.AutoButtonColor = false
Instance.new("UICorner", Btn).CornerRadius = UDim.new(1, 0)

local Knob = Instance.new("Frame", Btn)
Knob.Size = UDim2.new(0, 20, 0, 20)
Knob.Position = defaultVal and UDim2.new(1, -22, 0.5, -10) or UDim2.new(0, 2, 0.5, -10)
Knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Knob.BorderSizePixel = 0
Instance.new("UICorner", Knob).CornerRadius = UDim.new(1, 0)

local state = defaultVal
Btn.MouseButton1Click:Connect(function()
state = not state
TweenService:Create(Btn, TweenInfo.new(0.2), {BackgroundColor3 = state and Color3.fromRGB(0, 200, 100) or Color3.fromRGB(35, 35, 42)}):Play()
TweenService:Create(Knob, TweenInfo.new(0.2), {Position = state and UDim2.new(1, -22, 0.5, -10) or UDim2.new(0, 2, 0.5, -10)}):Play()
if callback then callback(state) end
end)
end

createToggle("Auto Farm", 1, false, function(s) 
config.autoFarm = s 
if not s then
Workspace.Gravity = oldGravity
if LP.Character then
local hum = LP.Character:FindFirstChildOfClass("Humanoid")
if hum then hum.PlatformStand = false end
for _, v in ipairs(LP.Character:GetDescendants()) do
if v:IsA("BasePart") then v.CanCollide = true end
end
end
end
end)

local SliderFrame = Instance.new("Frame", Content)
SliderFrame.Size = UDim2.new(1, 0, 0, 40)
SliderFrame.BackgroundTransparency = 1
SliderFrame.LayoutOrder = 2

local SliderText = Instance.new("TextLabel", SliderFrame)
SliderText.Size = UDim2.new(1, -40, 0, 20)
SliderText.BackgroundTransparency = 1
SliderText.Text = "Fly Speed"
SliderText.TextColor3 = Color3.fromRGB(220, 220, 230)
SliderText.Font = Enum.Font.GothamBold
SliderText.TextSize = 13
SliderText.TextXAlignment = Enum.TextXAlignment.Left

G:
local SliderValue = Instance.new("TextLabel", SliderFrame)
SliderValue.Size = UDim2.new(0, 35, 0, 18)
SliderValue.Position = UDim2.new(1, -35, 0, 0)
SliderValue.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
SliderValue.Text = tostring(config.speed)
SliderValue.TextColor3 = Color3.fromRGB(0, 255, 140)
SliderValue.Font = Enum.Font.GothamBold
SliderValue.TextSize = 12
SliderValue.BorderSizePixel = 0
Instance.new("UICorner", SliderValue).CornerRadius = UDim.new(0, 4)

local SliderBg = Instance.new("Frame", SliderFrame)
SliderBg.Size = UDim2.new(1, 0, 0, 6)
SliderBg.Position = UDim2.new(0, 0, 0, 30)
SliderBg.BackgroundColor3 = Color3.fromRGB(35, 35, 42)
SliderBg.BorderSizePixel = 0
Instance.new("UICorner", SliderBg).CornerRadius = UDim.new(1, 0)

local SliderFill = Instance.new("Frame", SliderBg)
SliderFill.Size = UDim2.new(0.5, 0, 1, 0) 
SliderFill.BackgroundColor3 = Color3.fromRGB(0, 255, 140)
SliderFill.BorderSizePixel = 0
Instance.new("UICorner", SliderFill).CornerRadius = UDim.new(1, 0)

local SliderKnob = Instance.new("Frame", SliderBg)
SliderKnob.Size = UDim2.new(0, 16, 0, 16)
SliderKnob.Position = UDim2.new(0.5, -8, 0.5, -8)
SliderKnob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
SliderKnob.BorderSizePixel = 0
Instance.new("UICorner", SliderKnob).CornerRadius = UDim.new(1, 0)

local SliderHitbox = Instance.new("Frame", SliderFrame)
SliderHitbox.Size = UDim2.new(1, 0, 0, 24)
SliderHitbox.Position = UDim2.new(0, 0, 0, 21)
SliderHitbox.BackgroundTransparency = 1
SliderHitbox.Active = true

local draggingSlider = false
local function updateSlider(input)
local relX = math.clamp(input.Position.X - SliderBg.AbsolutePosition.X, 0, SliderBg.AbsoluteSize.X)
local percent = relX / SliderBg.AbsoluteSize.X
local val = math.floor(percent * 85) + 15
config.speed = val
SliderValue.Text = tostring(val)
SliderFill.Size = UDim2.new(percent, 0, 1, 0)
SliderKnob.Position = UDim2.new(percent, -8, 0.5, -8)
end

SliderHitbox.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
draggingSlider = true
updateSlider(input)
end
end)
UserInputService.InputChanged:Connect(function(input)
if draggingSlider and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
updateSlider(input)
end
end)
UserInputService.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
draggingSlider = false
end
end)

createToggle("Auto Reset (40)", 3, false, function(s) config.autoReset = s end)

local StatusFrame = Instance.new("Frame", Content)
StatusFrame.Size = UDim2.new(1, 0, 0, 20)
StatusFrame.BackgroundTransparency = 1
StatusFrame.LayoutOrder = 4

local StatusDot = Instance.new("Frame", StatusFrame)
StatusDot.Size = UDim2.new(0, 8, 0, 8)
StatusDot.Position = UDim2.new(0, 0, 0.5, -4)
StatusDot.BackgroundColor3 = Color3.fromRGB(100, 100, 110)
StatusDot.BorderSizePixel = 0
Instance.new("UICorner", StatusDot).CornerRadius = UDim.new(1, 0)

local StatusText = Instance.new("TextLabel", StatusFrame)
StatusText.Size = UDim2.new(1, -15, 1, 0)
StatusText.Position = UDim2.new(0, 15, 0, 0)
StatusText.BackgroundTransparency = 1
StatusText.Text = "Idle"
StatusText.TextColor3 = Color3.fromRGB(150, 150, 160)
StatusText.Font = Enum.Font.Gotham
StatusText.TextSize = 11
StatusText.TextXAlignment = Enum.TextXAlignment.Left

local dragging, dragInput, dragStart, startPos
TopBar.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging = true; dragStart = input.Position; startPos = Main.Position

G:
input.Changed:Connect(function() if input.UserInputState == Enum.UserInputState.End then dragging = false end end)
end
end)
TopBar.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then dragInput = input end
end)
UserInputService.InputChanged:Connect(function(input)
if input == dragInput and dragging then
local delta = input.Position - dragStart
local newPos = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
Main.Position = newPos
Shadow.Position = UDim2.new(newPos.X.Scale, newPos.X.Offset, newPos.Y.Scale, newPos.Y.Offset)
end
end)

local isMinimized = false
MinBtn.MouseButton1Click:Connect(function()
isMinimized = true
Sidebar.Visible = false; Content.Visible = false; TopBar.Visible = false; HubLogo.Visible = true
TweenService:Create(Main, TweenInfo.new(0.3, Enum.EasingStyle.Back), {Size = UDim2.new(0, 45, 0, 45)}):Play()
TweenService:Create(Shadow, TweenInfo.new(0.3, Enum.EasingStyle.Back), {Size = UDim2.new(0, 45, 0, 45)}):Play()
end)

HubLogo.MouseButton1Click:Connect(function()
if not isMinimized then return end
HubLogo.Visible = false
TweenService:Create(Main, TweenInfo.new(0.3, Enum.EasingStyle.Back), {Size = UDim2.new(0, 360, 0, 270)}):Play()
TweenService:Create(Shadow, TweenInfo.new(0.3, Enum.EasingStyle.Back), {Size = UDim2.new(0, 360, 0, 270)}):Play()
task.wait(0.3)
Sidebar.Visible = true; Content.Visible = true; TopBar.Visible = true; isMinimized = false
end)

-- === ЗАЩИЩЕННАЯ ЛОГИКА ИЗ CANDYFARM ===
local function getCurrentCoins()
if ProfileData and ProfileData.Materials and ProfileData.Materials.Owned then
local val = 0
for k, v in pairs(ProfileData.Materials.Owned) do
if type(k) == "string" and k:match("^Candies%d%d%d%d$") then
val = val + (tonumber(v) or 0)
end
end
return val
end
return 0
end

local function getCoinVisual(coin)
if not coin or not coin.Parent then return nil end
if coin:GetAttribute("Collected") or coin:GetAttribute("RoundEnd") then return nil end
local vis = coin:FindFirstChild("CoinVisual")
if vis and vis:IsA("BasePart") and vis.Transparency < 0.99 then
return vis
end
if coin:IsA("BasePart") and coin.Name:lower():find("coin") then
return coin
end
return nil
end

local tweenCache = nil
local lastPickupTime = 0
local pauseUntil = 0

task.spawn(function()
while ScreenGui.Parent do
if config.autoFarm then
local char = LP.Character
if char and char:FindFirstChildOfClass("Humanoid") and char:FindFirstChildOfClass("Humanoid").Health > 0 then
local hrp = char:FindFirstChild("HumanoidRootPart")
if hrp then
local bestCoin = nil
local bestDist = math.huge

local allCoins = CollectionService:GetTagged("ServerCoinPart")
for _, v in ipairs(CollectionService:GetTagged("CoinVisual")) do
table.insert(allCoins, v.Parent)
end

for _, coin in ipairs(allCoins) do
local vis = getCoinVisual(coin)
if vis then
local d = (vis.Position - hrp.Position).Magnitude
if d < bestDist then
bestDist = d
bestCoin = vis
end
end
end
config.target = bestCoin
end
end
else
config.target = nil
end
task.wait(0.1)
end
end)

RunService.Heartbeat:Connect(function(dt)
if not config.autoFarm then return end

G:
local char = LP.Character
if not char then return end
local hrp = char:FindFirstChild("HumanoidRootPart")
local hum = char:FindFirstChildOfClass("Humanoid")
if not hrp or not hum or hum.Health <= 0 then return end

if config.autoReset and getCurrentCoins() >= config.maxCoins then
StatusText.Text = "Bag full! Resetting..."
hum.Health = 0
return
end

Workspace.Gravity = 0
hum.PlatformStand = true
for _, v in ipairs(char:GetDescendants()) do
if v:IsA("BasePart") then v.CanCollide = false end
end

-- Anti-Fling
hrp.AssemblyLinearVelocity = Vector3.zero
hrp.AssemblyAngularVelocity = Vector3.zero

-- Логика паузы после сбора (Античит-защита)
if os.clock() < pauseUntil then
StatusText.Text = "Anti-Cheat: Pausing..."
StatusDot.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
return
end

if config.target and config.target.Parent then
local targetPos = config.target.Position
local dist = (targetPos - hrp.Position).Magnitude

StatusText.Text = string.format("Farming... (%d/%d)", getCurrentCoins(), config.maxCoins)
StatusDot.BackgroundColor3 = Color3.fromRGB(0, 255, 140)

if dist > 2.5 then
-- Плавное движение через TweenService (без физики)
if tweenCache then tweenCache:Cancel() end
local duration = math.max(0.1, dist / config.speed)
tweenCache = TweenService:Create(hrp, TweenInfo.new(duration, Enum.EasingStyle.Linear), {
CFrame = CFrame.new(targetPos) * hrp.CFrame.Rotation
})
tweenCache:Play()
else
-- Собрали монету (стабилизация)
hrp.CFrame = CFrame.new(targetPos) * hrp.CFrame.Rotation
hrp.AssemblyLinearVelocity = Vector3.zero
config.target = nil
-- Ставим паузу на 0.5 секунды, чтобы сервер не спалил цепочку
pauseUntil = os.clock() + 0.5
end
else
StatusText.Text = string.format("Waiting for coins... (%d/%d)", getCurrentCoins(), config.maxCoins)
StatusDot.BackgroundColor3 = Color3.fromRGB(255, 200, 0)
end
end)

LP.CharacterAdded:Connect(function()
Workspace.Gravity = oldGravity
config.target = nil
if tweenCache then tweenCache:Cancel(); tweenCache = nil end
end)
