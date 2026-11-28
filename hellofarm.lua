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

local settings = { speed = 25, autoReset = false, farmActive = false, targetPart = nil }

-- === БАЗОВОЕ ОКНО ===
local G = Instance.new("ScreenGui")
G.Name = "HelloHub"
G.ResetOnSpawn = false
G.Parent = P:WaitForChild("PlayerGui")

local Main = Instance.new("Frame", G)
Main.Size = UDim2.new(0, 400, 0, 260)
Main.Position = UDim2.new(0.5, -200, 0.5, -130)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
Main.BorderSizePixel = 0
Main.ClipsDescendants = true
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 10)

local MainStroke = Instance.new("UIStroke", Main)
MainStroke.Color = Color3.fromRGB(40, 40, 50)
MainStroke.Thickness = 1

-- === ВЕРХНЯЯ ПАНЕЛЬ (ТОЛЬКО ДЛЯ ПЕРЕТАСКИВАНИЯ) ===
local TopBar = Instance.new("Frame", Main)
TopBar.Size = UDim2.new(1, 0, 0, 35)
TopBar.BackgroundTransparency = 1
TopBar.Active = true
TopBar.ZIndex = 10

-- Логика перетаскивания (повешена ТОЛЬКО на TopBar)
local dragging, dragInput, dragStart, startPos
TopBar.InputBegan:Connect(function(input)
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
dragging = true
dragStart = input.Position
startPos = Main.Position
input.Changed:Connect(function()
if input.UserInputState == Enum.UserInputState.End then dragging = false end
end)
end
end)
TopBar.InputChanged:Connect(function(input)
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

-- === КНОПКА СВОРАЧИВАНИЯ (В ПРАВОМ ВЕРХНЕМ УГЛУ) ===
local MinimizeBtn = Instance.new("TextButton", TopBar)
MinimizeBtn.Size = UDim2.new(0, 25, 0, 25)
MinimizeBtn.Position = UDim2.new(1, -35, 0, 5)
MinimizeBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
MinimizeBtn.Text = "-"
MinimizeBtn.TextColor3 = Color3.fromRGB(200, 200, 210)
MinimizeBtn.Font = Enum.Font.GothamBold
MinimizeBtn.TextSize = 18
MinimizeBtn.BorderSizePixel = 0
Instance.new("UICorner", MinimizeBtn).CornerRadius = UDim.new(0, 6)

-- === ЭКРАН "H" (ВИДЕН ТОЛЬКО ПРИ СВОРАЧИВАНИИ) ===
local HubLogo = Instance.new("TextButton", Main)
HubLogo.Size = UDim2.new(0, 45, 0, 45)
HubLogo.Position = UDim2.new(0, 0, 0, 0)
HubLogo.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
HubLogo.Text = "H"
HubLogo.TextColor3 = Color3.fromRGB(0, 255, 140) -- Зеленый неон
HubLogo.Font = Enum.Font.GothamBlack
HubLogo.TextSize = 24
HubLogo.BorderSizePixel = 0
HubLogo.Visible = false
HubLogo.ZIndex = 20
Instance.new("UICorner", HubLogo).CornerRadius = UDim.new(0, 10)

-- === SIDEBAR (ЛЕВАЯ ПАНЕЛЬ) ===
local Side = Instance.new("Frame", Main)
Side.Size = UDim2.new(0, 120, 1, -35)
Side.Position = UDim2.new(0, 0, 0, 35)
Side.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
Side.BorderSizePixel = 0
Instance.new("UICorner", Side).CornerRadius = UDim.new(0, 10)

G:
local Title = Instance.new("TextLabel", Side)
Title.Size = UDim2.new(1, -20, 0, 40)
Title.Position = UDim2.new(0, 10, 0, 10)
Title.BackgroundTransparency = 1
Title.Text = "hello hub"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Left

local SubTitle = Instance.new("TextLabel", Side)
SubTitle.Size = UDim2.new(1, -20, 0, 15)
SubTitle.Position = UDim2.new(0, 10, 0, 32)
SubTitle.BackgroundTransparency = 1
SubTitle.Text = "v1.0 | MM2"
SubTitle.TextColor3 = Color3.fromRGB(100, 100, 110)
SubTitle.Font = Enum.Font.Gotham
SubTitle.TextSize = 10
SubTitle.TextXAlignment = Enum.TextXAlignment.Left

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

-- === ПРАВАЯ ПАНЕЛЬ ===
local Content = Instance.new("Frame", Main)
Content.Size = UDim2.new(1, -120, 1, -35)
Content.Position = UDim2.new(0, 120, 0, 35)
Content.BackgroundTransparency = 1

local Header = Instance.new("TextLabel", Content)
Header.Size = UDim2.new(1, -30, 0, 40)
Header.Position = UDim2.new(0, 15, 0, 5)
Header.BackgroundTransparency = 1
Header.Text = "Main"
Header.TextColor3 = Color3.fromRGB(255, 255, 255)
Header.Font = Enum.Font.GothamBold
Header.TextSize = 14
Header.TextXAlignment = Enum.TextXAlignment.Left

local Div = Instance.new("Frame", Content)
Div.Size = UDim2.new(1, -30, 0, 1)
Div.Position = UDim2.new(0, 15, 0, 35)
Div.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
Div.BorderSizePixel = 0

-- === ФУНКЦИЯ СОЗДАНИЯ ТУМБЛЕРОВ ===
local function makeToggle(name, y, defaultState, colorOn, callback)
local Frame = Instance.new("Frame", Content)
Frame.Size = UDim2.new(1, -30, 0, 35)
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
Btn.Size = UDim2.new(0, 36, 0, 18)
Btn.Position = UDim2.new(1, -36, 0.5, -9)
Btn.BackgroundColor3 = defaultState and colorOn or Color3.fromRGB(60, 60, 70)
Btn.Text = ""
Btn.BorderSizePixel = 0
Instance.new("UICorner", Btn).CornerRadius = UDim.new(1, 0)

local Knob = Instance.new("Frame", Btn)
Knob.Size = UDim2.new(0, 14, 0, 14)
Knob.Position = defaultState and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)
Knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
Knob.BorderSizePixel = 0
Instance.new("UICorner", Knob).CornerRadius = UDim.new(1, 0)

local state = defaultState
Btn.MouseButton1Click:Connect(function()
state = not state
T:Create(Btn, {BackgroundColor3 = state and colorOn or Color3.fromRGB(60, 60, 70)}, TweenInfo.new(0.2)):Play()
T:Create(Knob, {Position = state and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)}, TweenInfo.new(0.2)):Play()
if callback then callback(state) end
end)
end

makeToggle("Auto Farm (Fly)", 45, false, Color3.fromRGB(0, 200, 100), function(s) settings.farmActive = s end)

G:
-- === СЛАЙДЕР ===
local SpeedFrame = Instance.new("Frame", Content)
SpeedFrame.Size = UDim2.new(1, -30, 0, 45)
SpeedFrame.Position = UDim2.new(0, 15, 0, 90)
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
SpeedVal.Size = UDim2.new(0, 35, 0, 18)
SpeedVal.Position = UDim2.new(1, -35, 0, 0)
SpeedVal.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
SpeedVal.Text = tostring(settings.speed)
SpeedVal.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedVal.Font = Enum.Font.Gotham
SpeedVal.TextSize = 11
SpeedVal.BorderSizePixel = 0
Instance.new("UICorner", SpeedVal).CornerRadius = UDim.new(0, 4)

local SliderBg = Instance.new("Frame", SpeedFrame)
SliderBg.Size = UDim2.new(1, 0, 0, 4)
SliderBg.Position = UDim2.new(0, 0, 0, 30)
SliderBg.BackgroundColor3 = Color3.fromRGB(45, 45, 55)
SliderBg.BorderSizePixel = 0
SliderBg.Active = true 
Instance.new("UICorner", SliderBg).CornerRadius = UDim.new(1, 0)

local SliderFill = Instance.new("Frame", SliderBg)
SliderFill.Size = UDim2.new(0.25, 0, 1, 0) 
SliderFill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
SliderFill.BorderSizePixel = 0
Instance.new("UICorner", SliderFill).CornerRadius = UDim.new(1, 0)

local draggingSlider = false
local function updateSlider(input)
local relX = math.clamp(input.Position.X - SliderBg.AbsolutePosition.X, 0, SliderBg.AbsoluteSize.X)
local percent = relX / SliderBg.AbsoluteSize.X
settings.speed = math.floor(percent * 45) + 15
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
if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then 
draggingSlider = false 
end
end)

makeToggle("Auto Reset (Stuck)", 150, false, Color3.fromRGB(200, 50, 50), function(s) settings.autoReset = s end)

-- Статус бар внизу
local StatusTxt = Instance.new("TextLabel", Content)
StatusTxt.Size = UDim2.new(1, -30, 0, 15)
StatusTxt.Position = UDim2.new(0, 15, 1, -20)
StatusTxt.BackgroundTransparency = 1
StatusTxt.Text = "Status: Idle"
StatusTxt.TextColor3 = Color3.fromRGB(100, 100, 110)
StatusTxt.Font = Enum.Font.Gotham
StatusTxt.TextSize = 11
StatusTxt.TextXAlignment = Enum.TextXAlignment.Left

-- === АНИМАЦИЯ СВОРАЧИВАНИЯ ===
local isMinimized = false
MinimizeBtn.MouseButton1Click:Connect(function()
isMinimized = true
Side.Visible = false
Content.Visible = false
TopBar.Visible = false
HubLogo.Visible = true
T:Create(Main, {Size = UDim2.new(0, 45, 0, 45), BackgroundTransparency = 0}, TweenInfo.new(0.3, Enum.EasingStyle.Quad)):Play()
end)

HubLogo.MouseButton1Click:Connect(function()
