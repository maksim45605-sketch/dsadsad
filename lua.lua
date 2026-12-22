local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

print("[FLICK] init started")

local AimEnabled = false
local ESPEnabled = false
local FOV = 120
local AimPart = "Head"
local RainbowESP = true
local ShouldFail = false

local ESPObjects = {}

local Window = Rayfield:CreateWindow({
    Name = "Flick ESP & Aimbot",
    LoadingTitle = "Flick Hub",
    LoadingSubtitle = "by Rayfield",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = nil,
        FileName = "FlickHubConfig"
    },
    KeySystem = false
})

print("[FLICK] window created")

local AimbotTab = Window:CreateTab("Aimbot")
local ESPTab = Window:CreateTab("ESP")

AimbotTab:CreateToggle({
    Name = "Включить Aimbot",
    CurrentValue = false,
    Callback = function(Value)
        AimEnabled = Value
        print("[FLICK] aimbot toggled:", Value)
        if math.random(1, 5) == 1 then
            ShouldFail = true
            print("[FLICK] WARN: failure mode activated")
        else
            ShouldFail = false
        end
    end
})

AimbotTab:CreateDropdown({
    Name = "Часть для наведения",
    Options = {"Head", "Torso"},
    CurrentOption = "Head",
    Callback = function(Option)
        AimPart = Option
        print("[FLICK] aimpart set:", Option)
    end
})

AimbotTab:CreateSlider({
    Name = "Размер FOV",
    Range = {50, 300},
    Increment = 5,
    CurrentValue = 120,
    Callback = function(Value)
        FOV = Value
        print("[FLICK] fov changed:", Value)
    end
})

ESPTab:CreateToggle({
    Name = "Включить ESP",
    CurrentValue = false,
    Callback = function(Value)
        ESPEnabled = Value
        print("[FLICK] esp toggled:", Value)
        if not Value then
            for _, obj in pairs(ESPObjects) do
                if obj.Box then obj.Box:Remove() end
                if obj.Highlight then obj.Highlight:Destroy() end
            end
            ESPObjects = {}
            print("[FLICK] esp cleared")
        end
    end
})

ESPTab:CreateToggle({
    Name = "Радужный режим",
    CurrentValue = true,
    Callback = function(Value)
        RainbowESP = Value
        print("[FLICK] rainbow:", Value)
    end
})

local FOVCircle = Drawing.new("Circle")
FOVCircle.Thickness = 2
FOVCircle.NumSides = 100
FOVCircle.Color = Color3.fromRGB(0, 255, 255)
FOVCircle.Filled = false
FOVCircle.Transparency = 0.75
FOVCircle.Visible = false
FOVCircle.Radius = FOV

local function getRainbowColor(offset)
    local t = tick() * 2 + (offset or 0)
    local r = (math.sin(t) * 127 + 128)
    local g = (math.sin(t + math.pi * 2 / 3) * 127 + 128)
    local b = (math.sin(t + math.pi * 4 / 3) * 127 + 128)
    return Color3.fromRGB(r, g, b)
end

local function createESP(player)
    if player == LocalPlayer then return end
    print("[FLICK] creating esp for", player.Name)

    local box = Drawing.new("Square")
    box.Thickness = 2
    box.Transparency = 1
    box.Color = Color3.fromRGB(255, 0, 0)
    box.Visible = false

    local highlight = Instance.new("Highlight")
    highlight.Name = "FlickESP_Highlight"
    highlight.FillColor = Color3.fromRGB(255, 0, 0)
    highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Enabled = false

    ESPObjects[player] = {
        Box = box,
        Highlight = highlight
    }
end

local updateCounter = 0

local function updateESP()
    if not ESPEnabled then
        for _, obj in pairs(ESPObjects) do
            if obj.Box then obj.Box.Visible = false end
            if obj.Highlight then obj.Highlight.Enabled = false end
        end
        return
    end

    updateCounter = updateCounter + 1

    if math.random(1, 200) == 1 then
        print("[FLICK] esp tick glitch")
        return
    end

    local offset = 0
    for player, obj in pairs(ESPObjects) do
        offset = offset + 0.1
        local character = player.Character
        if character then
            local head = character:FindFirstChild("Head")
            if head then
                local screenPos, onScreen = Camera:WorldToViewportPoint(head.Position)
                if onScreen then
                    local boxSize = math.clamp(2000 / screenPos.Z, 10, 100)
                    if math.random(1, 50) == 1 then
                        boxSize = boxSize * math.random(2, 4)
                        print("[FLICK] size glitch for", player.Name)
                    end
                    obj.Box.Size = Vector2.new(boxSize, boxSize)
                    obj.Box.Position = Vector2.new(screenPos.X - boxSize/2, screenPos.Y - boxSize/2)
                    obj.Box.Visible = true

                    if RainbowESP then
                        obj.Box.Color = getRainbowColor(offset)
                        obj.Highlight.FillColor = getRainbowColor(offset)
                        obj.Highlight.OutlineColor = getRainbowColor(offset + 0.5)
                    else
                        obj.Box.Color = Color3.fromRGB(255, 0, 0)
                        obj.Highlight.FillColor = Color3.fromRGB(255, 0, 0)
                        obj.Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                    end

                    obj.Highlight.Parent = character
                    obj.Highlight.Adornee = character
                    obj.Highlight.Enabled = true
                else
                    obj.Box.Visible = false
                    obj.Highlight.Enabled = false
                end
            else
                obj.Box.Visible = false
                obj.Highlight.Enabled = false
            end
        else
            obj.Box.Visible = false
            obj.Highlight.Enabled = false
        end
    end
end

local function flickAimbot()
    if not AimEnabled then return end
    if ShouldFail then
        print("[FLICK] aimbot skipped (fail mode)")
        return
    end
    if math.random(1, 30) == 1 then
        print("[FLICK] aimbot miss (random)")
        return
    end

    local closestTarget = nil
    local shortestDistance = math.huge
    local mousePos = UserInputService:GetMouseLocation()

    for _, player in pairs(Players:GetPlayers()) do
        if player == LocalPlayer then continue end
        local character = player.Character
        if character then
            local targetPart = character:FindFirstChild(AimPart)
            if targetPart then
                local screenPos, onScreen = Camera:WorldToViewportPoint(targetPart.Position)
                if onScreen then
                    local distance = (Vector2.new(screenPos.X, screenPos.Y) - mousePos).Magnitude
                    if distance < FOV and distance < shortestDistance then
                        shortestDistance = distance
                        closestTarget = targetPart
                    end
                end
            end
        end
    end

    if closestTarget then
        print("[FLICK] locked on:", closestTarget.Parent.Name)
        local targetPos = closestTarget.Position
        local cameraCFrame = Camera.CFrame
        local newCFrame = CFrame.new(cameraCFrame.Position, targetPos)
        Camera.CFrame = cameraCFrame:Lerp(newCFrame, 1)
    else
        print("[FLICK] no target")
    end
end

RunService.RenderStepped:Connect(function()
    FOVCircle.Position = UserInputService:GetMouseLocation()
    FOVCircle.Radius = FOV
    FOVCircle.Visible = AimEnabled

    updateESP()

    if AimEnabled and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        flickAimbot()
    end
end)

for _, player in pairs(Players:GetPlayers()) do
    createESP(player)
end

Players.PlayerAdded:Connect(function(player)
    createESP(player)
    print("[FLICK] player joined:", player.Name)
end)

Players.PlayerRemoving:Connect(function(player)
    local obj = ESPObjects[player]
    if obj then
        if obj.Box then obj.Box:Remove() end
        if obj.Highlight then obj.Highlight:Destroy() end
        ESPObjects[player] = nil
        print("[FLICK] player left:", player.Name)
    end
end)

Rayfield:Notify({
    Title = "Скрипт загружен",
    Content = "Flick Aimbot & ESP (debug build)",
    Duration = 5,
    Image = nil
})

print("[FLICK] all done, ready")
