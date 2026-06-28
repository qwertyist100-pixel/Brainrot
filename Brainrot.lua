-- Steal Brainrot | NoClip Menu
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

local Settings = {
    NoClip = false,
}

-- NoClip логика (не работает на пол)
local noclipConn
local function enableNoClip()
    noclipConn = RunService.Stepped:Connect(function()
        local char = LocalPlayer.Character
        if char then
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                    -- Пол не трогаем через CanCollide
                    part.CanCollide = false
                end
            end
            -- Только горизонтальное движение, пол работает
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if hrp then
                hrp.CanCollide = true -- HRP держит пол
            end
        end
    end)
end

local function disableNoClip()
    if noclipConn then
        noclipConn:Disconnect()
        noclipConn = nil
    end
    local char = LocalPlayer.Character
    if char then
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = true
            end
        end
    end
end

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "BrainrotMenu"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = LocalPlayer.PlayerGui

-- Кнопка показать/скрыть
local ShowBtn = Instance.new("TextButton")
ShowBtn.Size = UDim2.new(0, 90, 0, 32)
ShowBtn.Position = UDim2.new(0, 8, 0, 8)
ShowBtn.BackgroundColor3 = Color3.fromRGB(120, 0, 200)
ShowBtn.BackgroundTransparency = 0.2
ShowBtn.Text = "☰ MENU"
ShowBtn.TextColor3 = Color3.new(1,1,1)
ShowBtn.TextScaled = true
ShowBtn.Font = Enum.Font.GothamBold
ShowBtn.ZIndex = 20
ShowBtn.Parent = ScreenGui
Instance.new("UICorner", ShowBtn).CornerRadius = UDim.new(0, 8)

-- Главный фрейм
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0.30, 0, 0.65, 0)
Main.Position = UDim2.new(0.01, 0, 0.1, 0)
Main.BackgroundColor3 = Color3.fromRGB(15, 5, 30)
Main.BackgroundTransparency = 0.25
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 14)

-- Градиентный фон
local grad = Instance.new("UIGradient")
grad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(60, 0, 120)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(15, 5, 40)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 20, 80)),
})
grad.Rotation = 135
grad.Parent = Main

-- Обводка
local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(160, 0, 255)
stroke.Thickness = 2
stroke.Transparency = 0.3
stroke.Parent = Main

-- Заголовок
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0.13, 0)
Header.BackgroundColor3 = Color3.fromRGB(80, 0, 160)
Header.BackgroundTransparency = 0.3
Header.BorderSizePixel = 0
Header.Parent = Main
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 14)

local TitleLbl = Instance.new("TextLabel")
TitleLbl.Size = UDim2.new(1, 0, 1, 0)
TitleLbl.BackgroundTransparency = 1
TitleLbl.Text = "🧠 BRAINROT MENU"
TitleLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLbl.TextScaled = true
TitleLbl.Font = Enum.Font.GothamBold
TitleLbl.Parent = Header

-- Подзаголовок
local Sub = Instance.new("TextLabel")
Sub.Size = UDim2.new(1, 0, 0.06, 0)
Sub.Position = UDim2.new(0, 0, 0.14, 0)
Sub.BackgroundTransparency = 1
Sub.Text = "steal • noclip • hack"
Sub.TextColor3 = Color3.fromRGB(180, 100, 255)
Sub.TextScaled = true
Sub.Font = Enum.Font.Gotham
Sub.Parent = Main

-- Разделитель
local Div = Instance.new("Frame")
Div.Size = UDim2.new(0.85, 0, 0, 2)
Div.Position = UDim2.new(0.075, 0, 0.21, 0)
Div.BackgroundColor3 = Color3.fromRGB(140, 0, 255)
Div.BackgroundTransparency = 0.4
Div.BorderSizePixel = 0
Div.Parent = Main

-- Список кнопок
local Content = Instance.new("Frame")
Content.Size = UDim2.new(0.9, 0, 0.72, 0)
Content.Position = UDim2.new(0.05, 0, 0.24, 0)
Content.BackgroundTransparency = 1
Content.Parent = Main

local List = Instance.new("UIListLayout")
List.Padding = UDim.new(0, 8)
List.Parent = Content

-- Функция кнопки-переключателя
local function MakeToggle(icon, label, key, onToggle)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 48)
    btn.BackgroundColor3 = Color3.fromRGB(40, 10, 80)
    btn.BackgroundTransparency = 0.35
    btn.BorderSizePixel = 0
    btn.Font = Enum.Font.GothamBold
    btn.TextScaled = true
    btn.Parent = Content

    local bc = Instance.new("UICorner")
    bc.CornerRadius = UDim.new(0, 10)
    bc.Parent = btn

    local bs = Instance.new("UIStroke")
    bs.Color = Color3.fromRGB(100, 0, 200)
    bs.Thickness = 1.5
    bs.Transparency = 0.5
    bs.Parent = btn

    -- Индикатор (кружок)
    local indicator = Instance.new("Frame")
    indicator.Size = UDim2.new(0, 14, 0, 14)
    indicator.Position = UDim2.new(0.85, 0, 0.5, -7)
    indicator.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
    indicator.BorderSizePixel = 0
    indicator.Parent = btn
    Instance.new("UICorner", indicator).CornerRadius = UDim.new(1, 0)

    local function refresh()
        local on = Settings[key]
        btn.Text = icon .. "  " .. label .. (on and "  ✓" or "")
        btn.TextColor3 = on and Color3.fromRGB(180, 255, 180) or Color3.fromRGB(200, 180, 255)
        btn.BackgroundColor3 = on and Color3.fromRGB(20, 60, 20) or Color3.fromRGB(40, 10, 80)
        indicator.BackgroundColor3 = on and Color3.fromRGB(80, 255, 80) or Color3.fromRGB(255, 60, 60)
        bs.Color = on and Color3.fromRGB(80, 255, 80) or Color3.fromRGB(100, 0, 200)
    end

    refresh()
    btn.MouseButton1Click:Connect(function()
        Settings[key] = not Settings[key]
        refresh()
        if onToggle then onToggle(Settings[key]) end
    end)
end

-- Создаём кнопки
MakeToggle("👻", "NoClip", "NoClip", function(on)
    if on then enableNoClip() else disableNoClip() end
end)

-- Статус
local StatusFrame = Instance.new("Frame")
StatusFrame.Size = UDim2.new(0.9, 0, 0.1, 0)
StatusFrame.Position = UDim2.new(0.05, 0, 0.88, 0)
StatusFrame.BackgroundColor3 = Color3.fromRGB(20, 5, 40)
StatusFrame.BackgroundTransparency = 0.4
StatusFrame.BorderSizePixel = 0
StatusFrame.Parent = Main
Instance.new("UICorner", StatusFrame).CornerRadius = UDim.new(0, 8)

local StatusLbl = Instance.new("TextLabel")
StatusLbl.Size = UDim2.new(1, 0, 1, 0)
StatusLbl.BackgroundTransparency = 1
StatusLbl.Text = "⬤ Готов к работе"
StatusLbl.TextColor3 = Color3.fromRGB(100, 255, 100)
StatusLbl.TextScaled = true
StatusLbl.Font = Enum.Font.Gotham
StatusLbl.Parent = StatusFrame

-- Показать/скрыть
local menuVisible = true
ShowBtn.MouseButton1Click:Connect(function()
    menuVisible = not menuVisible
    Main.Visible = menuVisible
    ShowBtn.Text = menuVisible and "✖ HIDE" or "☰ MENU"
end)

-- Сброс NoClip при респавне
LocalPlayer.CharacterAdded:Connect(function()
    if Settings.NoClip then
        task.wait(0.5)
        enableNoClip()
    end
end)
