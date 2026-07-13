-- SWILL FPS ONE TAP – МОБИЛЬНОЕ МЕНЮ (ТАП ПАЛЬЦЕМ)
-- Все выключено по умолчанию

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Camera = game:GetService("Workspace").CurrentCamera
local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

-- ===== НАСТРОЙКИ ПО УМОЛЧАНИЮ =====
local Settings = {
    AimEnabled = false,
    ESPEnabled = false,
    AimRadius = 150,
    TeamCheck = true,
    ShowCircle = true
}

-- ===== ГЛАВНОЕ МЕНЮ =====
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.Name = "SWILL_GUI"
ScreenGui.ResetOnSpawn = false

-- КНОПКА-ШЕСТЕРЁНКА (ПО НЕЙ ТАПАЕШЬ)
local ToggleButton = Instance.new("ImageButton")
ToggleButton.Size = UDim2.new(0, 70, 0, 70)
ToggleButton.Position = UDim2.new(0, 20, 0, 120)
ToggleButton.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
ToggleButton.BackgroundTransparency = 0.3
ToggleButton.Image = "rbxassetid://6031090938"
ToggleButton.Parent = ScreenGui
ToggleButton.ZIndex = 999
ToggleButton.AutoButtonColor = true

-- САМО МЕНЮ (изначально скрыто)
local MenuFrame = Instance.new("Frame")
MenuFrame.Size = UDim2.new(0, 300, 0, 380)
MenuFrame.Position = UDim2.new(0.5, -150, 0.5, -190)
MenuFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
MenuFrame.BackgroundTransparency = 0.1
MenuFrame.BorderSizePixel = 3
MenuFrame.BorderColor3 = Color3.fromRGB(0, 180, 255)
MenuFrame.Parent = ScreenGui
MenuFrame.Visible = false
MenuFrame.Active = true
MenuFrame.Draggable = true

-- Заголовок
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundTransparency = 1
Title.Text = "SWILL • FPS ONE TAP"
Title.TextColor3 = Color3.fromRGB(0, 220, 255)
Title.TextScaled = true
Title.Font = Enum.Font.Bold
Title.Parent = MenuFrame

-- AIM (чекбокс)
local AimButton = Instance.new("TextButton")
AimButton.Size = UDim2.new(0.9, 0, 0, 45)
AimButton.Position = UDim2.new(0.05, 0, 0.15, 0)
AimButton.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
AimButton.Text = "[ OFF ] AIM (круг)"
AimButton.TextColor3 = Color3.fromRGB(255, 100, 100)
AimButton.TextScaled = true
AimButton.Font = Enum.Font.SourceSansBold
AimButton.Parent = MenuFrame

-- ESP (чекбокс)
local ESPButton = Instance.new("TextButton")
ESPButton.Size = UDim2.new(0.9, 0, 0, 45)
ESPButton.Position = UDim2.new(0.05, 0, 0.38, 0)
ESPButton.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
ESPButton.Text = "[ OFF ] ESP"
ESPButton.TextColor3 = Color3.fromRGB(255, 100, 100)
ESPButton.TextScaled = true
ESPButton.Font = Enum.Font.SourceSansBold
ESPButton.Parent = MenuFrame

-- Радиус (ползунок через текст)
local RadiusLabel = Instance.new("TextLabel")
RadiusLabel.Size = UDim2.new(0.5, 0, 0, 35)
RadiusLabel.Position = UDim2.new(0.05, 0, 0.60, 0)
RadiusLabel.BackgroundTransparency = 1
RadiusLabel.Text = "Радиус: 150"
RadiusLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
RadiusLabel.TextScaled = true
RadiusLabel.Font = Enum.Font.SourceSans
RadiusLabel.Parent = MenuFrame

local RadiusSlider = Instance.new("TextBox")
RadiusSlider.Size = UDim2.new(0.35, 0, 0, 35)
RadiusSlider.Position = UDim2.new(0.6, 0, 0.60, 0)
RadiusSlider.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
RadiusSlider.Text = "150"
RadiusSlider.TextColor3 = Color3.fromRGB(255,255,255)
RadiusSlider.TextScaled = true
RadiusSlider.Font = Enum.Font.SourceSans
RadiusSlider.Parent = MenuFrame

-- Закрыть меню
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0.4, 0, 0, 40)
CloseBtn.Position = UDim2.new(0.3, 0, 0.82, 0)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseBtn.Text = "ЗАКРЫТЬ"
CloseBtn.TextColor3 = Color3.fromRGB(255,255,255)
CloseBtn.TextScaled = true
CloseBtn.Font = Enum.Font.SourceSansBold
CloseBtn.Parent = MenuFrame

-- ===== ОТКРЫТИЕ ПО ТАПУ (ПАЛЕЦ) =====
local menuOpen = false

ToggleButton.MouseButton1Click:Connect(function()
    menuOpen = not menuOpen
    MenuFrame.Visible = menuOpen
end)

-- ДОПОЛНИТЕЛЬНО: касание через InputBegan (на всякий случай)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.UserInputType == Enum.UserInputType.Touch then
        local touchPos = input.Position
        local btnPos = ToggleButton.AbsolutePosition
        local btnSize = ToggleButton.AbsoluteSize
        if touchPos.X >= btnPos.X and touchPos.X <= btnPos.X + btnSize.X and
           touchPos.Y >= btnPos.Y and touchPos.Y <= btnPos.Y + btnSize.Y then
            menuOpen = not menuOpen
            MenuFrame.Visible = menuOpen
        end
    end
end)

-- ===== ЛОГИКА КНОПОК МЕНЮ =====
AimButton.MouseButton1Click:Connect(function()
    Settings.AimEnabled = not Settings.AimEnabled
    AimButton.Text = Settings.AimEnabled and "[ ON ] AIM" or "[ OFF ] AIM"
    AimButton.TextColor3 = Settings.AimEnabled and Color3.fromRGB(100, 255, 100) or Color3.fromRGB(255, 100, 100)
end)

ESPButton.MouseButton1Click:Connect(function()
    Settings.ESPEnabled = not Settings.ESPEnabled
    ESPButton.Text = Settings.ESPEnabled and "[ ON ] ESP" or "[ OFF ] ESP"
    ESPButton.TextColor3 = Settings.ESPEnabled and Color3.fromRGB(100, 255, 100) or Color3.fromRGB(255, 100, 100)
    if not Settings.ESPEnabled then clearESP() end
end)

RadiusSlider.FocusLost:Connect(function()
    local val = tonumber(RadiusSlider.Text)
    if val and val > 0 then
        Settings.AimRadius = math.clamp(val, 30, 500)
        RadiusLabel.Text = "Радиус: " .. tostring(Settings.AimRadius)
        RadiusSlider.Text = tostring(Settings.AimRadius)
        updateCircle()
    else
        RadiusSlider.Text = tostring(Settings.AimRadius)
    end
end)

CloseBtn.MouseButton1Click:Connect(function()
    MenuFrame.Visible = false
    menuOpen = false
end)

-- ===== КРУГ AIM =====
local Circle = Instance.new("Frame")
Circle.Size = UDim2.new(0, Settings.AimRadius*2, 0, Settings.AimRadius*2)
Circle.Position = UDim2.new(0.5, -Settings.AimRadius, 0.5, -Settings.AimRadius)
Circle.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
Circle.BackgroundTransparency = 0.85
Circle.BorderSizePixel = 3
Circle.BorderColor3 = Color3.fromRGB(255, 0, 0)
Circle.Parent = ScreenGui
Circle.Visible = false

local function updateCircle()
    Circle.Size = UDim2.new(0, Settings.AimRadius*2, 0, Settings.AimRadius*2)
    Circle.Position = UDim2.new(0.5, -Settings.AimRadius, 0.5, -Settings.AimRadius)
end

-- ===== AIM ЛОГИКА =====
local function getClosestInCircle()
    local center = Vector2.new(Mouse.X, Mouse.Y)
    local bestDist = math.huge
    local bestTarget = nil
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("Head") then
            if Settings.TeamCheck and plr.Team == LocalPlayer.Team then continue end
            local headPos, onScreen = Camera:WorldToScreenPoint(plr.Character.Head.Position)
            if onScreen then
                local vec = Vector2.new(headPos.X, headPos.Y)
                local dist = (center - vec).Magnitude
                if dist < Settings.AimRadius and dist < bestDist then
                    bestDist = dist
                    bestTarget = plr.Character.Head
                end
            end
        end
    end
    return bestTarget
end

-- ===== ESP =====
local ESPObjects = {}

local function createESP(plr)
    if not plr.Character or not plr.Character:FindFirstChild("Head") then return end
    local box = Instance.new("BoxHandleAdornment")
    box.Size = Vector3.new(3, 5, 1)
    box.Adornee = plr.Character
    box.Color3 = Color3.fromRGB(0, 255, 0)
    box.Transparency = 0.5
    box.AlwaysOnTop = true
    box.ZIndex = 999
    box.Parent = plr.Character
    table.insert(ESPObjects, box)
    
    local nameTag = Instance.new("BillboardGui")
    nameTag.Size = UDim2.new(0, 120, 0, 35)
    nameTag.Adornee = plr.Character.Head
    nameTag.AlwaysOnTop = true
    nameTag.Parent = plr.Character
    local label = Instance.new("TextLabel", nameTag)
    label.Size = UDim2.new(1,0,1,0)
    label.BackgroundTransparency = 1
    label.Text = plr.Name
    label.TextColor3 = Color3.fromRGB(255,255,100)
    label.TextScaled = true
    label.Font = Enum.Font.Bold
    table.insert(ESPObjects, nameTag)
end

local function clearESP()
    for _, obj in pairs(ESPObjects) do
        pcall(function() obj:Destroy() end)
    end
    ESPObjects = {}
end

local function refreshESP()
    clearESP()
    if not Settings.ESPEnabled then return end
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then
            createESP(plr)
        end
    end
end

Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function()
        if Settings.ESPEnabled then
            createESP(plr)
        end
    end)
end)

-- ===== ОСНОВНОЙ ЦИКЛ =====
RunService.RenderStepped:Connect(function()
    -- Круг
    if Settings.AimEnabled then
        Circle.Visible = true
        Circle.Position = UDim2.new(0, Mouse.X - Settings.AimRadius, 0, Mouse.Y - Settings.AimRadius)
        updateCircle()
    else
        Circle.Visible = false
    end
    
    -- AIM
    if Settings.AimEnabled then
        local targetHead = getClosestInCircle()
        if targetHead then
            local targetPos = targetHead.Position
            local camPos = Camera.CFrame.Position
            local lookVec = (targetPos - camPos).Unit
            Camera.CFrame = CFrame.lookAt(camPos, camPos + lookVec)
        end
    end
    
    -- ESP
    if Settings.ESPEnabled then
        if tick() % 30 < 0.1 then
            refreshESP()
        end
    end
end)

print("SWILL MENU ЗАГРУЖЕН. ТАПНИ ПО ШЕСТЕРЁНКЕ ПАЛЬЦЕМ, ЧТОБЫ ОТКРЫТЬ.")
