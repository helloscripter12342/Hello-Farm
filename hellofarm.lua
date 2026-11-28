G:
local function notify(title, text)
pcall(function()
game:GetService("StarterGui"):SetCore("SendNotification", {Title = title, Text = text, Duration = 5})
end)
end

local ok, err = pcall(function()
local P = game:GetService("Players").LocalPlayer
local R = game:GetService("RunService")
local W = game:GetService("Workspace")
local T = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

-- === НАСТРОЙКИ ===
local settings = {
speed = 20,
autoReset = false,
flyThroughWalls = true,
}

local G = Instance.new("ScreenGui")
G.Name = "AutoFarmPro"
G.ResetOnSpawn = false
G.Parent = P:WaitForChild("PlayerGui")

-- === ГЛАВНОЕ ОКНО ===
local F = Instance.new("Frame", G)
F.Size = UDim2.new(0, 260, 0, 280)
F.Position = UDim2.new(0, 24, 0, 24)
F.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
F.BorderSizePixel = 0
F.Active = true
F.Draggable = true
F.ClipsDescendants = true
Instance.new("UICorner", F).CornerRadius = UDim.new(0, 12)

local S = Instance.new("UIStroke", F)
S.Color = Color3.fromRGB(0, 255, 140)
S.Thickness = 1.5
S.Transparency = 0.4

-- Заголовок
local TopBar = Instance.new("Frame", F)
TopBar.Size = UDim2.new(1, 0, 0, 40)
TopBar.BackgroundColor3 = Color3.fromRGB(25, 25, 32)
TopBar.BorderSizePixel = 0
TopBar.Parent = F
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 12)

local Title = Instance.new("TextLabel", TopBar)
Title.Size = UDim2.new(1, -20, 1, 0)
Title.Position = UDim2.new(0, 15, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "AUTOFARM PRO"
Title.TextColor3 = Color3.fromRGB(0, 255, 140)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Left

-- Контейнер для прокрутки
local Scroll = Instance.new("ScrollingFrame", F)
Scroll.Size = UDim2.new(1, 0, 1, -40)
Scroll.Position = UDim2.new(0, 0, 0, 40)
Scroll.BackgroundTransparency = 1
Scroll.BorderSizePixel = 0
Scroll.ScrollBarThickness = 3
Scroll.CanvasSize = UDim2.new(0, 0, 0, 380)

local UIList = Instance.new("UIListLayout", Scroll)
UIList.SortOrder = Enum.SortOrder.LayoutOrder
UIList.Padding = UDim.new(0, 10)

-- Функция создания элементов
local function makeToggle(name, layoutOrder)
local Btn = Instance.new("TextButton")
Btn.Size = UDim2.new(1, -20, 0, 36)
Btn.Position = UDim2.new(0, 10, 0, 0)
Btn.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
Btn.Text = " " .. name
Btn.TextColor3 = Color3.fromRGB(200, 200, 210)
Btn.Font = Enum.Font.Gotham
Btn.TextSize = 13
Btn.TextXAlignment = Enum.TextXAlignment.Left
Btn.BorderSizePixel = 0
Btn.LayoutOrder = layoutOrder
Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 8)
Btn.Parent = Scroll

local Indicator = Instance.new("Frame", Btn)
Indicator.Size = UDim2.new(0, 10, 0, 10)
Indicator.Position = UDim2.new(1, -20, 0.5, -5)
Indicator.BackgroundColor3 = Color3.fromRGB(80, 80, 90)
Indicator.BorderSizePixel = 0
Instance.new("UICorner", Indicator).CornerRadius = UDim.new(1, 0)

return Btn, Indicator
end

-- 1. Кнопка ON/OFF (Главная)
local B, ST = makeToggle("Fly Collect [OFF]", 1)
local on = false

-- 2. Слайдер скорости
local SpeedFrame = Instance.new("Frame")
SpeedFrame.Size = UDim2.new(1, -20, 0, 50)
SpeedFrame.Position = UDim2.new(0, 10, 0, 0)
SpeedFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
SpeedFrame.BorderSizePixel = 0
SpeedFrame.LayoutOrder = 2
Instance.new("UICorner", SpeedFrame).CornerRadius = UDim.new(0, 8)
SpeedFrame.Parent = Scroll

G:
local SpeedText = Instance.new("TextLabel", SpeedFrame)
SpeedText.Size = UDim2.new(1, -20, 0, 20)
SpeedText.Position = UDim2.new(0, 10, 0, 5)
SpeedText.BackgroundTransparency = 1
SpeedText.Text = "Speed: " .. settings.speed
SpeedText.TextColor3 = Color3.fromRGB(200, 200, 210)
SpeedText.Font = Enum.Font.Gotham
SpeedText.TextSize = 13
SpeedText.TextXAlignment = Enum.TextXAlignment.Left

local SliderBg = Instance.new("Frame", SpeedFrame)
SliderBg.Size = UDim2.new(1, -20, 0, 6)
SliderBg.Position = UDim2.new(0, 10, 0, 30)
SliderBg.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
SliderBg.BorderSizePixel = 0
Instance.new("UICorner", SliderBg).CornerRadius = UDim.new(1, 0)

local SliderFill = Instance.new("Frame", SliderBg)
SliderFill.Size = UDim2.new(0.2, 0, 1, 0) -- 20 от 100
SliderFill.BackgroundColor3 = Color3.fromRGB(0, 255, 140)
SliderFill.BorderSizePixel = 0
Instance.new("UICorner", SliderFill).CornerRadius = UDim.new(1, 0)

local SliderBtn = Instance.new("TextButton", SliderBg)
SliderBtn.Size = UDim2.new(0, 20, 0, 20)
SliderBtn.Position = UDim2.new(0.2, -10, 0.5, -10)
SliderBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
SliderBtn.BorderSizePixel = 0
SliderBtn.Text = ""
Instance.new("UICorner", SliderBtn).CornerRadius = UDim.new(1, 0)

-- 3. Тумблер обхода стен
local WallBtn, WallInd = makeToggle("Fly Through Walls", 3)
WallInd.BackgroundColor3 = Color3.fromRGB(0, 255, 140)

-- 4. Тумблер ресета
local ResetBtn, ResetInd = makeToggle("Auto Reset (Full Bag)", 4)

-- === ЛОГИКА GUI ===
local dragging = false
SliderBtn.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging = true
end
end)
UIS.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging = false
end
end)
UIS.InputChanged:Connect(function(input)
if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
local mouseX = input.Position.X
local relX = math.clamp(mouseX - SliderBg.AbsolutePosition.X, 0, SliderBg.AbsoluteSize.X)
local percent = relX / SliderBg.AbsoluteSize.X
settings.speed = math.floor(percent * 80) + 10 -- от 10 до 90
SpeedText.Text = "Speed: " .. settings.speed
SliderFill.Size = UDim2.new(percent, 0, 1, 0)
SliderBtn.Position = UDim2.new(percent, -10, 0.5, -10)
end
end)

WallBtn.MouseButton1Click:Connect(function()
settings.flyThroughWalls = not settings.flyThroughWalls
WallInd.BackgroundColor3 = settings.flyThroughWalls and Color3.fromRGB(0, 255, 140) or Color3.fromRGB(80, 80, 90)
end)

ResetBtn.MouseButton1Click:Connect(function()
settings.autoReset = not settings.autoReset
ResetInd.BackgroundColor3 = settings.autoReset and Color3.fromRGB(0, 255, 140) or Color3.fromRGB(80, 80, 90)
end)

-- === ФИЗИКА И ПОЛЕТ ===
local bv, nobv

local function stop()
if bv then bv:Destroy(); bv = nil end
if nobv then nobv:Destroy(); nobv = nil end
if P.Character then
for _, v in ipairs(P.Character:GetDescendants()) do
if v:IsA("BasePart") then v.CanCollide = true end
end
end
end

local function fly()
local c = P.Character
if not c then return end
local h = c:FindFirstChild("HumanoidRootPart")
if not h then return end
stop()

-- Сквозь стены
if settings.flyThroughWalls then
for _, v in ipairs(c:GetDescendants()) do
if v:IsA("BasePart") then v.CanCollide = false end
end
end

G:
nobv = Instance.new("BodyVelocity", h)
nobv.Velocity = Vector3.zero
nobv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
bv = Instance.new("BodyVelocity", h)
bv.MaxForce = Vector3.new(1e5, 1e5, 1e5)
bv.Velocity = Vector3.zero
end

B.MouseButton1Click:Connect(function()
on = not on
B.Text = " Fly Collect [" .. (on and "ON" or "OFF") .. "]"
ST.BackgroundColor3 = on and Color3.fromRGB(0, 255, 140) or Color3.fromRGB(80, 80, 90)
if on then fly() else stop() end
end)

-- Проверка на ресет и поиск цели
R.Heartbeat:Connect(function()
-- Ресет если полный мешок (можно поменять цифру 10 на нужную)
if settings.autoReset and P:GetAttribute("CoinsCollected") and P:GetAttribute("CoinsCollected") >= 10 then
if P.Character and P.Character:FindFirstChild("Humanoid") then
P.Character.Humanoid.Health = 0
end
end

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
bv.Velocity = (best.Position - h.Position).Unit * settings.speed
else
bv.Velocity = Vector3.zero
end
end)

P.CharacterAdded:Connect(function()
task.wait(1)
if on then fly() end
end)
end)

G:
local function notify(title, text)
pcall(function()
game:GetService("StarterGui"):SetCore("SendNotification", {Title = title, Text = text, Duration = 5})
end)
end

local ok, err = pcall(function()
local P = game:GetService("Players").LocalPlayer
local R = game:GetService("RunService")
local W = game:GetService("Workspace")
local UIS = game:GetService("UserInputService")
local T = game:GetService("TweenService")

-- === НАСТРОЙКИ ===
local settings = {
speed = 25,
autoReset = false,
farmActive = false,
targetPart = nil,
}

-- === UI БАЗА ===
local G = Instance.new("ScreenGui")
G.Name = "VertexFarm"
G.ResetOnSpawn = false
G.Parent = P:WaitForChild("PlayerGui")

local Main = Instance.new("Frame", G)
Main.Size = UDim2.new(0, 400, 0, 240) -- Уменьшено под мобильные экраны
Main.Position = UDim2.new(0.5, -200, 0.5, -120)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
Main.BorderSizePixel = 0
Main.Active = true
Main.ClipsDescendants = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 10)

local MainStroke = Instance.new("UIStroke", Main)
MainStroke.Color = Color3.fromRGB(40, 40, 50)
MainStroke.Thickness = 1

-- Перетаскивание окна
local dragging, dragInput, dragStart, startPos
Main.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging = true
dragStart = input.Position
startPos = Main.Position
input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then dragging = false end
end)
end
end)
Main.InputChanged:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
dragInput = input
end
end)
UIS.InputChanged:Connect(function(input)
if input == dragInput and dragging then
local delta = input.Position - dragStart
Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end
end)

-- === SIDEBAR (ЛЕВАЯ ПАНЕЛЬ) ===
local Side = Instance.new("Frame", Main)
Side.Size = UDim2.new(0, 120, 1, 0)
Side.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
Side.BorderSizePixel = 0
Side.Parent = Main
Instance.new("UICorner", Side).CornerRadius = UDim.new(0, 10)

local Title = Instance.new("TextLabel", Side)
Title.Size = UDim2.new(1, -20, 0, 40)
Title.Position = UDim2.new(0, 10, 0, 10)
Title.BackgroundTransparency = 1
Title.Text = "vertex"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18
Title.TextXAlignment = Enum.TextXAlignment.Left

local SubTitle = Instance.new("TextLabel", Side)
SubTitle.Size = UDim2.new(1, -20, 0, 15)
SubTitle.Position = UDim2.new(0, 10, 0, 32)
SubTitle.BackgroundTransparency = 1
SubTitle.Text = "v0.1.0 | MM2"
SubTitle.TextColor3 = Color3.fromRGB(100, 100, 110)
SubTitle.Font = Enum.Font.Gotham
SubTitle.TextSize = 10
SubTitle.TextXAlignment = Enum.TextXAlignment.Left

-- Вкладка Main (только для визуала, как в референсе)
local TabMain = Instance.new("TextButton", Side)
TabMain.Size = UDim2.new(1, -20, 0, 30)
TabMain.Position = UDim2.new(0, 10, 0, 60)
TabMain.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
TabMain.Text = " Main"
TabMain.TextColor3 = Color3.fromRGB(255, 255, 255)
TabMain.Font = Enum.Font.Gotham
TabMain.TextSize = 12
TabMain.TextXAlignment = Enum.TextXAlignment.Left
TabMain.BorderSizePixel = 0
Instance.new("UICorner", TabMain).CornerRadius = UDim.new(0, 6)

G:
local Credits = Instance.new("TextLabel", Side)
Credits.Size = UDim2.new(1, -20, 0, 20)
Credits.Position = UDim2.new(0, 10, 1, -30)
Credits.BackgroundTransparency = 1
Credits.Text = "dj edition"
Credits.TextColor3 = Color3.fromRGB(100, 100, 110)
Credits.Font = Enum.Font.Gotham
Credits.TextSize = 10
Credits.TextXAlignment = Enum.TextXAlignment.Left

-- === ПРАВАЯ ПАНЕЛЬ ===
local Content = Instance.new("Frame", Main)
Content.Size = UDim2.new(1, -120, 1, 0)
Content.Position = UDim2.new(0, 120, 0, 0)
Content.BackgroundTransparency = 1
Content.Parent = Main

local Header = Instance.new("TextLabel", Content)
Header.Size = UDim2.new(1, -30, 0, 40)
Header.Position = UDim2.new(0, 15, 0, 10)
Header.BackgroundTransparency = 1
Header.Text = "Main"
Header.TextColor3 = Color3.fromRGB(255, 255, 255)
Header.Font = Enum.Font.GothamBold
Header.TextSize = 14
Header.TextXAlignment = Enum.TextXAlignment.Left

local Div = Instance.new("Frame", Content)
Div.Size = UDim2.new(1, -30, 0, 1)
Div.Position = UDim2.new(0, 15, 0, 40)
Div.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
Div.BorderSizePixel = 0

-- === ЭЛЕМЕНТЫ UI ===
local function makeToggle(name, y, defaultState, colorOn, callback)
local Frame = Instance.new("Frame", Content)
Frame.Size = UDim2.new(1, -30, 0, 40)
Frame.Position = UDim2.new(0, 15, 0, y)
Frame.BackgroundTransparency = 1

local Txt = Instance.new("TextLabel", Frame)
Txt.Size = UDim2.new(0.7, 0, 1, 0)
Txt.BackgroundTransparency = 1
Txt.Text = name
Txt.TextColor3 = Color3.fromRGB(200, 200, 210)
Txt.Font = Enum.Font.Gotham
Txt.TextSize = 13
Txt.TextXAlignment = Enum.TextXAlignment.Left

local Btn = Instance.new("TextButton", Frame)
Btn.Size = UDim2.new(0, 40, 0, 20)
Btn.Position = UDim2.new(1, -40, 0.5, -10)
Btn.BackgroundColor3 = defaultState and colorOn or Color3.fromRGB(60, 60, 70)
Btn.Text = ""
Btn.BorderSizePixel = 0
Instance.new("UICorner", Btn).CornerRadius = UDim.new(1, 0)

local Knob = Instance.new("Frame", Btn)
Knob.Size = UDim2.new(0, 16, 0, 16)
Knob.Position = defaultState and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
Knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Knob.BorderSizePixel = 0
Instance.new("UICorner", Knob).CornerRadius = UDim.new(1, 0)

local state = defaultState
Btn.MouseButton1Click:Connect(function()
state = not state
T:Create(Btn, {BackgroundColor3 = state and colorOn or Color3.fromRGB(60, 60, 70)}, TweenInfo.new(0.2)):Play()
T:Create(Knob, {Position = state and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)}, TweenInfo.new(0.2)):Play()
if callback then callback(state) end
end)
return Frame
end

makeToggle("Auto Farm (Fly)", 60, false, Color3.fromRGB(0, 200, 100), function(s) 
settings.farmActive = s 
if not s then
settings.targetPart = nil
end
end)

-- Слайдер
local SpeedFrame = Instance.new("Frame", Content)
SpeedFrame.Size = UDim2.new(1, -30, 0, 50)
SpeedFrame.Position = UDim2.new(0, 15, 0, 110)
SpeedFrame.BackgroundTransparency = 1

local SpeedText = Instance.new("TextLabel", SpeedFrame)
SpeedText.Size = UDim2.new(0.7, 0, 0, 20)
SpeedText.BackgroundTransparency = 1
SpeedText.Text = "Fly Speed"
SpeedText.TextColor3 = Color3.fromRGB(200, 200, 210)
SpeedText.Font = Enum.Font.Gotham
SpeedText.TextSize = 13
SpeedText.TextXAlignment = Enum.TextXAlignment.Left

local SpeedVal = Instance.new("TextLabel", SpeedFrame)

G:
SpeedVal.Size = UDim2.new(0, 40, 0, 20)
SpeedVal.Position = UDim2.new(1, -40, 0, 0)
SpeedVal.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
SpeedVal.Text = tostring(settings.speed)
SpeedVal.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedVal.Font = Enum.Font.Gotham
SpeedVal.TextSize = 11
SpeedVal.BorderSizePixel = 0
Instance.new("UICorner", SpeedVal).CornerRadius = UDim.new(0, 4)

local SliderBg = Instance.new("Frame", SpeedFrame)
SliderBg.Size = UDim2.new(1, 0, 0, 4)
SliderBg.Position = UDim2.new(0, 0, 0, 35)
SliderBg.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
SliderBg.BorderSizePixel = 0
SliderBg.Active = true -- ВАЖНО: без этого слайдер не кликается
Instance.new("UICorner", SliderBg).CornerRadius = UDim.new(1, 0)

local SliderFill = Instance.new("Frame", SliderBg)
SliderFill.Size = UDim2.new(0.25, 0, 1, 0) -- 25 из 100
SliderFill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
SliderFill.BorderSizePixel = 0
Instance.new("UICorner", SliderFill).CornerRadius = UDim.new(1, 0)

local draggingSlider = false
local function updateSlider(input)
local relX = math.clamp(input.Position.X - SliderBg.AbsolutePosition.X, 0, SliderBg.AbsoluteSize.X)
local percent = relX / SliderBg.AbsoluteSize.X
settings.speed = math.floor(percent * 45) + 15 -- от 15 до 60 (безопасно для античита)
SpeedVal.Text = tostring(settings.speed)
SliderFill.Size = UDim2.new(percent, 0, 1, 0)
end
SliderBg.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
draggingSlider = true
updateSlider(input)
end
end)
UIS.InputChanged:Connect(function(input)
if draggingSlider and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
updateSlider(input)
end
end)
UIS.InputEnded:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then draggingSlider = false end
end)

makeToggle("Auto Reset (Stuck)", 180, false, Color3.fromRGB(200, 50, 50), function(s) settings.autoReset = s end)

-- === ЛОГИКА ФАРМА ===
local oldGravity = W.Gravity
local stuckTimer = 0
local lastPos = Vector3.new(0,0,0)

-- Поиск цели (раз в 1 секунду, чтобы не лагало)
task.spawn(function()
while G.Parent do
if settings.farmActive then
local c = P.Character
if c then
local h = c:FindFirstChild("HumanoidRootPart")
if h then
local best, bd = nil, 1500
for _, o in ipairs(W:GetDescendants()) do
if o:IsA("BasePart") and o.Parent then
local n = o.Name:lower()
if n:find("coin") or n:find("cash") or n:find("money") or n:find("drop") or n == "knife" or n == "gun" then
local d = (o.Position - h.Position).Magnitude
if d < bd then bd = d; best = o end
end
end
end
settings.targetPart = best
end
end
else
settings.targetPart = nil
end
task.wait(1)
end
end)

-- Физика и движение
R.Heartbeat:Connect(function(dt)
if not settings.farmActive then
W.Gravity = oldGravity
if P.Character then
local hum = P.Character:FindFirstChildOfClass("Humanoid")

G:
if hum then hum.PlatformStand = false end
for _, v in ipairs(P.Character:GetDescendants()) do
if v:IsA("BasePart") then v.CanCollide = true end
end
end
return
end

local c = P.Character
if not c then return end
local h = c:FindFirstChild("HumanoidRootPart")
local hum = c:FindFirstChildOfClass("Humanoid")
if not h or not hum then return end

-- Включаем невесомость и убираем коллизии
W.Gravity = 0
hum.PlatformStand = true
for _, v in ipairs(c:GetDescendants()) do
if v:IsA("BasePart") then v.CanCollide = false end
end

-- Авто-ресет если застряли
if settings.autoReset then
if (h.Position - lastPos).Magnitude < 1 and settings.targetPart and settings.targetPart.Parent then
stuckTimer = stuckTimer + dt
if stuckTimer > 5 then
hum.Health = 0
stuckTimer = 0
end
else
stuckTimer = 0
end
lastPos = h.Position
end

-- Движение
if settings.targetPart and settings.targetPart.Parent then
local moveDir = (settings.targetPart.Position - h.Position)
local dist = moveDir.Magnitude

-- Если мы близко, не толкаем его, а аккуратно влетаем (Touched сработает)
if dist > 1 then
h.Velocity = moveDir.Unit * settings.speed
else
h.Velocity = Vector3.zero
end
else
h.Velocity = Vector3.zero
end
end)

-- Очистка при смерти
P.CharacterAdded:Connect(function()
W.Gravity = oldGravity
stuckTimer = 0
lastPos = Vector3.zero
settings.targetPart = nil
end)
end)

if not ok then
notify("Ошибка GUI", tostring(err))
end
