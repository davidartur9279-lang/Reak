-- You vs Homelander | Auto Vi (V) Visibility + Hub
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "ViHub"
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false

local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(0, 320, 0, 420)
Frame.Position = UDim2.new(0.5, -160, 0.5, -210)
Frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
Frame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 50)
Title.BackgroundColor3 = Color3.fromRGB(220, 20, 20)
Title.Text = "ViHub - Always See V"
Title.TextColor3 = Color3.new(1,1,1)
Title.TextScaled = true
Title.Parent = Frame

local UIList = Instance.new("UIListLayout")
UIList.Padding = UDim.new(0, 6)
UIList.Parent = Frame

-- ESP для V
local highlights = {}

local function createHighlight(obj, color)
    if obj:FindFirstChild("ViHighlight") then return end
    local hl = Instance.new("Highlight")
    hl.Name = "ViHighlight"
    hl.FillColor = color or Color3.fromRGB(0, 255, 255)
    hl.OutlineColor = Color3.fromRGB(255, 255, 0)
    hl.FillTransparency = 0.4
    hl.OutlineTransparency = 0
    hl.Parent = obj
    table.insert(highlights, hl)
end

local function scanForV()
    for _, obj in pairs(Workspace:GetDescendants()) do
        local name = obj.Name:lower()
        if (name:find("v") or name:find("compound") or name:find("temp") or name:find("power")) 
           and (obj:IsA("Part") or obj:IsA("Model") or obj:FindFirstChild("Humanoid") == nil) then
            createHighlight(obj, Color3.fromRGB(0, 255, 100))  -- Зелёный для V
        end
    end
end

-- Авто-обновление при новом раунде
local function autoViVisibility()
    spawn(function()
        while true do
            scanForV()
            task.wait(1.5)  -- Проверяем каждые 1.5 секунды
        end
    end)
end

-- Остальные функции (Fly, Lock, Godmode и т.д.)
local flying = false
-- ... (можно оставить предыдущие функции из прошлого скрипта)

local function toggleFly() 
    -- (твой предыдущий код Fly)
    print("Fly toggled")
end

-- Кнопки
local btns = {
    {text = "🔄 Auto Vi Visibility (ON)", func = autoViVisibility},
    {text = "Scan V Now", func = scanForV},
    {text = "Toggle Fly (F)", func = toggleFly},
    {text = "Lock-On (L)", func = function() print("Lock-On") end},
    {text = "Godmode", func = function() 
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")
        if hum then hum.MaxHealth = 9e9; hum.Health = 9e9 end
    end},
    {text = "Destroy GUI", func = function() ScreenGui:Destroy() end}
}

for _, b in ipairs(btns) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -20, 0, 50)
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    btn.Text = b.text
    btn.TextColor3 = Color3.new(1,1,1)
    btn.TextScaled = true
    btn.Parent = Frame
    btn.MouseButton1Click:Connect(b.func)
end

-- Горячие клавиши
UserInputService.InputBegan:Connect(function(inp)
    if inp.KeyCode == Enum.KeyCode.F then toggleFly() end
    if inp.KeyCode == Enum.KeyCode.V then scanForV() end
end)
