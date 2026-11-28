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
