--[[
	WARNING: Heads up! This script has not been verified by ScriptBlox. Use at your own risk!
]]
-- ========================================================
--     ANGEL BLOX FPS LAUNCH - EDICIÓN ANDROID (v2.0) [BROKEN BUILD]
-- ========================================================

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local RunService = game:GetService("RunService")

print("[ANGEL] init started")

-- Variables de Configuración
local AimbotEnabled = false
local ESPEnabled = false
local FOVRadius = 220

-- Флаги поломок
local AimbotFail = false
local ESPFail = false
local TickCounter = 0
local AimbotMissCount = 0

-- 1. CREACIÓN DE LA INTERFAZ
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AngelBloxAndroidV2"
ScreenGui.Parent = game:GetService("CoreGui") or LocalPlayer:WaitForChild("PlayerGui")
ScreenGui.ResetOnSpawn = false

print("[ANGEL] gui created")

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 290, 0, 260)
MainFrame.Position = UDim2.new(0.5, -145, 0.3, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(12, 18, 32)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 18)
MainCorner.Parent = MainFrame

local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Color3.fromRGB(0, 140, 255)
UIStroke.Thickness = 2.5
UIStroke.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Position = UDim2.new(0, 0, 0, 12)
Title.BackgroundTransparency = 1
Title.Text = "Angel Blox fps launch"
Title.TextColor3 = Color3.fromRGB(0, 170, 255)
Title.TextSize = 19
Title.Font = Enum.Font.SourceSansBold
Title.Parent = MainFrame

local Subtitle = Instance.new("TextLabel")
Subtitle.Size = UDim2.new(1, 0, 0, 20)
Subtitle.Position = UDim2.new(0, 0, 0, 38)
Subtitle.BackgroundTransparency = 1
Subtitle.Text = "Creado por Angel Blox"
Subtitle.TextColor3 = Color3.fromRGB(255, 255, 255)
Subtitle.TextTransparency = 0.5
Subtitle.TextSize = 13
Subtitle.Font = Enum.Font.SourceSansItalic
Subtitle.Parent = MainFrame

local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 50, 0, 50)
ToggleBtn.Position = UDim2.new(0.05, 0, 0.2, 0)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
ToggleBtn.Text = "AB"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.TextSize = 18
ToggleBtn.Font = Enum.Font.SourceSansBold
ToggleBtn.Active = true
ToggleBtn.Draggable = true
ToggleBtn.Parent = ScreenGui

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(1, 0)
ToggleCorner.Parent = ToggleBtn

ToggleBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
    print("[ANGEL] menu toggled:", MainFrame.Visible)
end)

local FOVCircle = Drawing.new("Circle")
FOVCircle.Visible = false
FOVCircle.Radius = FOVRadius
FOVCircle.Color = Color3.fromRGB(0, 170, 255)
FOVCircle.Thickness = 2
FOVCircle.Filled = false
FOVCircle.Transparency = 1

RunService.RenderStepped:Connect(function()
    FOVCircle.Position = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
    -- случайный глитч радиуса
    if math.random(1, 400) == 1 then
        FOVCircle.Radius = FOVRadius * math.random(2, 5)
        print("[ANGEL] fov glitch")
    else
        FOVCircle.Radius = FOVRadius
    end
end)

local function CreateButton(text, yPos, callback)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(0.86, 0, 0, 58)
    Button.Position = UDim2.new(0.07, 0, 0, yPos)
    Button.BackgroundColor3 = Color3.fromRGB(22, 32, 50)
    Button.Text = text
    Button.TextColor3 = Color3.fromRGB(180, 210, 255)
    Button.TextSize = 15
    Button.Font = Enum.Font.SourceSansSemibold
    Button.TextWrapped = true
    Button.Parent = MainFrame

    local BtnCorner = Instance.new("UICorner")
    BtnCorner.CornerRadius = UDim.new(0, 12)
    BtnCorner.Parent = Button

    local BtnStroke = Instance.new("UIStroke")
    BtnStroke.Color = Color3.fromRGB(35, 55, 85)
    BtnStroke.Thickness = 1
    BtnStroke.Parent = Button

    local state = false
    Button.MouseButton1Click:Connect(function()
        state = not state
        -- иногда кнопка визуально не переключается
        if math.random(1, 15) == 1 then
            print("[ANGEL] button visual glitch:", text)
            Button.BackgroundColor3 = Color3.fromRGB(180, 30, 30)
            return
        end
        if state then
            Button.BackgroundColor3 = Color3.fromRGB(0, 120, 240)
            Button.TextColor3 = Color3.fromRGB(255, 255, 255)
            BtnStroke.Color = Color3.fromRGB(0, 200, 255)
        else
            Button.BackgroundColor3 = Color3.fromRGB(22, 32, 50)
            Button.TextColor3 = Color3.fromRGB(180, 210, 255)
            BtnStroke.Color = Color3.fromRGB(35, 55, 85)
        end
        callback(state)
    end)
end

local function IsVisible(targetHead)
    -- иногда проверка видимости вообще не работает
    if math.random(1, 20) == 1 then
        print("[ANGEL] visibility check skipped")
        return true
    end

    local origin = Camera.CFrame.Position
    local destination = targetHead.Position
    local direction = destination - origin

    local raycastParams = RaycastParams.new()
    raycastParams.FilterType = Enum.RaycastFilterType.Exclude

    local ignoreList = {}
    if LocalPlayer.Character then table.insert(ignoreList, LocalPlayer.Character) end
    if targetHead.Parent then table.insert(ignoreList, targetHead.Parent) end

    raycastParams.FilterDescendantsInstances = ignoreList
    raycastParams.IgnoreWater = true

    local result = workspace:Raycast(origin, direction, raycastParams)
    return result == nil
end

local function GetClosestPlayer()
    -- иногда поиск цели отваливается
    if math.random(1, 25) == 1 then
        print("[ANGEL] target scan skipped")
        return nil
    end

    local closest = nil
    local maxDist = FOVRadius
    local screenCenter = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)

    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character and player.Character:FindFirstChild("Head") and player.Character:FindFirstChild("Humanoid") and player.Character.Humanoid.Health > 0 then
            local head = player.Character.Head
            local pos, onScreen = Camera:WorldToViewportPoint(head.Position)

            if onScreen then
                local dist = (Vector2.new(pos.X, pos.Y) - screenCenter).Magnitude

                if dist < maxDist then
                    if IsVisible(head) then
                        maxDist = dist
                        closest = player
                    end
                end
            end
        end
    end
    return closest
end

CreateButton("Aimbot\n(Círculo grande para disparar)", 75, function(active)
    AimbotEnabled = active
    FOVCircle.Visible = active
    print("[ANGEL] aimbot toggled:", active)

    -- с шансом 30% аимбот сломается до переключения
    if math.random(1, 10) <= 3 then
        AimbotFail = true
        AimbotMissCount = 0
        print("[ANGEL] WARN: aimbot failure mode activated")
    else
        AimbotFail = false
    end
end)

CreateButton("View players\n(Ver jugadores detrás de paredes)", 150, function(active)
    ESPEnabled = active
    print("[ANGEL] esp toggled:", active)

    -- с шансом 25% ESP вообще не заработает в этот раз
    if math.random(1, 4) == 1 then
        ESPFail = true
        print("[ANGEL] WARN: esp failure mode activated")
    else
        ESPFail = false
    end

    if not active then
        for _, player in pairs(Players:GetPlayers()) do
            if player.Character and player.Character:FindFirstChild("AngelESP") then
                player.Character.AngelESP:Destroy()
            end
        end
        print("[ANGEL] esp cleared")
    end
end)

RunService.RenderStepped:Connect(function()
    TickCounter = TickCounter + 1

    -- Aimbot
    if AimbotEnabled then
        if AimbotFail then
            print("[ANGEL] aimbot dead (fail mode)")
        elseif math.random(1, 30) == 1 then
            AimbotMissCount = AimbotMissCount + 1
            print("[ANGEL] aimbot miss #" .. AimbotMissCount)
        else
            local target = GetClosestPlayer()
            if target and target.Character and target.Character:FindFirstChild("Head") then
                local targetPos = target.Character.Head.Position
                if (targetPos - Camera.CFrame.Position).Magnitude > 1 then
                    Camera.CFrame = CFrame.new(Camera.CFrame.Position, targetPos)
                    -- раз в ~50 захватов печатаем лог
                    if math.random(1, 50) == 1 then
                        print("[ANGEL] locked on:", target.Name)
                    end
                end
            else
                if math.random(1, 100) == 1 then
                    print("[ANGEL] no target")
                end
            end
        end
    end

    -- ESP
    if ESPEnabled and not ESPFail then
        -- каждый ~200-й кадр ESP пропускает обновление
        if math.random(1, 200) == 1 then
            print("[ANGEL] esp tick glitch")
        else
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= LocalPlayer and player.Character then
                    if not player.Character:FindFirstChild("AngelESP") then
                        local highlight = Instance.new("Highlight")
                        highlight.Name = "AngelESP"
                        highlight.Parent = player.Character
                        highlight.FillColor = Color3.fromRGB(0, 140, 255)
                        highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                        highlight.FillTransparency = 0.35

                        -- раз в ~30 подсветок цвет становится красным (глитч)
                        if math.random(1, 30) == 1 then
                            highlight.FillColor = Color3.fromRGB(255, 0, 0)
                            highlight.FillTransparency = 0
                            print("[ANGEL] esp color glitch for", player.Name)
                        end
                    end
                end
            end
        end
    elseif ESPEnabled and ESPFail then
        if TickCounter % 200 == 0 then
            print("[ANGEL] esp dead (fail mode)")
        end
    end
end)

print("[ANGEL] all done, ready")
