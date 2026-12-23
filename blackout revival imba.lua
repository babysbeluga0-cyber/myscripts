-- [[ СЕРВИСЫ ]]
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")

-- [[ БИНДЫ ]]
local Binds = {
    Menu    = Enum.KeyCode.Insert,
    Bright  = Enum.KeyCode.L,
    ESP     = Enum.KeyCode.U,
    NPCESP  = Enum.KeyCode.J,
    Freecam = Enum.KeyCode.P,
    Noclip  = Enum.KeyCode.V,
}

-- ВАЖНО: объявлены ДО createFeatureRow, чтобы замыкание их видело
local bindingAction  = nil
local activeBindButton = nil

local Settings = {
    ESPEnabled     = true,
    BrightEnabled  = false,
    NPCESPEnabled  = false,
    FreecamEnabled = false,
    NoclipEnabled  = false,
    FreecamSpeed   = 50,
    FreecamSensitivity = 0.01,
    FreecamTargetFOV   = 70,
}

-- Заглушка для совместимости с isNoclipActive()
local tempNoclipActive = false

local OrigLighting = {
    Ambient        = Lighting.Ambient,
    OutdoorAmbient = Lighting.OutdoorAmbient,
    Brightness     = Lighting.Brightness,
    ClockTime      = Lighting.ClockTime,
    FogEnd         = Lighting.FogEnd,
}

-- ======================================================
-- [[ GUI ]]
-- ======================================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AuraMenuLite"
ScreenGui.ResetOnSpawn = false
if syn and syn.protect_gui then syn.protect_gui(ScreenGui) end
ScreenGui.Parent = CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 420, 0, 340)
MainFrame.Position = UDim2.new(0.5, -210, 0.5, -170)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 12)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -50, 0, 42)
Title.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
Title.Text = "  AURA MENU LITE  |  [Insert] скрыть"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.Parent = MainFrame
Instance.new("UICorner", Title).CornerRadius = UDim.new(0, 12)

local CollapseBtn = Instance.new("TextButton")
CollapseBtn.Size = UDim2.new(0, 40, 0, 40)
CollapseBtn.Position = UDim2.new(1, -43, 0, 1)
CollapseBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 65)
CollapseBtn.Text = "▼"
CollapseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CollapseBtn.Font = Enum.Font.GothamBold
CollapseBtn.TextSize = 16
CollapseBtn.Parent = MainFrame
Instance.new("UICorner", CollapseBtn).CornerRadius = UDim.new(0, 8)

local collapsed = false
local fullSize = UDim2.new(0, 420, 0, 340)
local collapsedSize = UDim2.new(0, 420, 0, 44)
local ContentArea

CollapseBtn.MouseButton1Click:Connect(function()
    collapsed = not collapsed
    CollapseBtn.Text = collapsed and "▲" or "▼"
    if ContentArea then ContentArea.Visible = not collapsed end
    TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = collapsed and collapsedSize or fullSize}):Play()
end)

local dragDragging, dragStart, dragStartPos = false, nil, nil
Title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragDragging = true; dragStart = input.Position; dragStartPos = MainFrame.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragDragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local d = input.Position - dragStart
        MainFrame.Position = UDim2.new(dragStartPos.X.Scale, dragStartPos.X.Offset + d.X, dragStartPos.Y.Scale, dragStartPos.Y.Offset + d.Y)
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then dragDragging = false end
end)

local rainbowHue = 0
task.spawn(function()
    while true do
        rainbowHue = (rainbowHue + 0.003) % 1
        Title.TextColor3 = Color3.fromHSV(rainbowHue, 0.8, 1)
        CollapseBtn.BackgroundColor3 = Color3.fromHSV(rainbowHue, 0.6, 0.6)
        task.wait(0.02)
    end
end)

ContentArea = Instance.new("Frame")
ContentArea.Size = UDim2.new(1, -16, 1, -92)
ContentArea.Position = UDim2.new(0, 8, 0, 50)
ContentArea.BackgroundTransparency = 1
ContentArea.Parent = MainFrame

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 6)
layout.Parent = ContentArea

-- ======================================================
-- [[ УВЕДОМЛЕНИЯ ]]
-- ======================================================
local NotifyGui = Instance.new("ScreenGui")
NotifyGui.Name = "AuraNotifications"
NotifyGui.ResetOnSpawn = false
NotifyGui.DisplayOrder = 999
if syn and syn.protect_gui then syn.protect_gui(NotifyGui) end
NotifyGui.Parent = CoreGui

local NotifyContainer = Instance.new("Frame")
NotifyContainer.Size = UDim2.new(0, 300, 0, 400)
NotifyContainer.Position = UDim2.new(0, 20, 1, -420)
NotifyContainer.BackgroundTransparency = 1
NotifyContainer.Parent = NotifyGui
local NotifyLayout = Instance.new("UIListLayout")
NotifyLayout.VerticalAlignment = Enum.VerticalAlignment.Bottom
NotifyLayout.Padding = UDim.new(0, 6)
NotifyLayout.Parent = NotifyContainer

local function showNotification(featureName, isEnabled)
    local color = isEnabled and Color3.fromRGB(70, 210, 70) or Color3.fromRGB(220, 70, 70)
    local icon  = isEnabled and "✅" or "❌"
    local statusText = isEnabled and "ВКЛ" or "ВЫКЛ"

    local Frame = Instance.new("Frame")
    Frame.Size = UDim2.new(1, 0, 0, 42)
    Frame.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.ZIndex = 10
    Frame.Parent = NotifyContainer
    Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 8)

    local Accent = Instance.new("Frame")
    Accent.Size = UDim2.new(0, 4, 1, -8)
    Accent.Position = UDim2.new(0, 4, 0, 4)
    Accent.BackgroundColor3 = color
    Accent.BorderSizePixel = 0
    Accent.BackgroundTransparency = 1
    Accent.ZIndex = 11
    Accent.Parent = Frame
    Instance.new("UICorner", Accent).CornerRadius = UDim.new(0, 2)

    local Text = Instance.new("TextLabel")
    Text.Size = UDim2.new(1, -18, 1, 0)
    Text.Position = UDim2.new(0, 14, 0, 0)
    Text.BackgroundTransparency = 1
    Text.TextSize = 13
    Text.Font = Enum.Font.GothamSemibold
    Text.TextXAlignment = Enum.TextXAlignment.Left
    Text.TextTransparency = 1
    Text.Text = icon .. " " .. featureName .. ": " .. statusText
    Text.TextColor3 = color
    Text.ZIndex = 11
    Text.Parent = Frame

    TweenService:Create(Frame,  TweenInfo.new(0.25), {BackgroundTransparency = 0.1}):Play()
    TweenService:Create(Accent, TweenInfo.new(0.25), {BackgroundTransparency = 0}):Play()
    TweenService:Create(Text,   TweenInfo.new(0.25), {TextTransparency = 0}):Play()

    task.delay(2.5, function()
        if not Frame or not Frame.Parent then return end
        local t1 = TweenService:Create(Frame,  TweenInfo.new(0.4), {BackgroundTransparency = 1})
        local t2 = TweenService:Create(Text,   TweenInfo.new(0.4), {TextTransparency = 1})
        local t3 = TweenService:Create(Accent, TweenInfo.new(0.4), {BackgroundTransparency = 1})
        t1:Play(); t2:Play(); t3:Play()
        t1.Completed:Connect(function() if Frame and Frame.Parent then Frame:Destroy() end end)
    end)
end

-- ======================================================
-- [[ ХЕЛПЕР UI ]]
-- ======================================================
local function createFeatureRow(name, bindName, toggleCallback, defaultState)
    local Row = Instance.new("Frame")
    Row.Size = UDim2.new(1, -10, 0, 44)
    Row.BackgroundColor3 = Color3.fromRGB(32, 32, 40)
    Row.BorderSizePixel = 0
    Row.Parent = ContentArea
    Instance.new("UICorner", Row).CornerRadius = UDim.new(0, 7)

    local ToggleBtn = Instance.new("TextButton")
    ToggleBtn.Size = UDim2.new(0.6, 0, 1, 0)
    ToggleBtn.BackgroundTransparency = 1
    ToggleBtn.Font = Enum.Font.GothamSemibold
    ToggleBtn.TextSize = 13
    ToggleBtn.TextXAlignment = Enum.TextXAlignment.Left
    ToggleBtn.Parent = Row

    local BindBtn = Instance.new("TextButton")
    BindBtn.Size = UDim2.new(0.36, 0, 0.65, 0)
    BindBtn.Position = UDim2.new(0.62, 0, 0.175, 0)
    BindBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 62)
    BindBtn.Text = "Бинд: " .. (Binds[bindName] and Binds[bindName].Name or "?")
    BindBtn.TextColor3 = Color3.fromRGB(220, 220, 220)
    BindBtn.Font = Enum.Font.Gotham
    BindBtn.TextSize = 11
    BindBtn.Parent = Row
    Instance.new("UICorner", BindBtn).CornerRadius = UDim.new(0, 5)

    local state = defaultState or false
    local function updateVisuals(silent)
        if state then
            ToggleBtn.Text = "  " .. name .. ": [ВКЛ]"
            ToggleBtn.TextColor3 = Color3.fromRGB(70, 210, 70)
        else
            ToggleBtn.Text = "  " .. name .. ": [ВЫКЛ]"
            ToggleBtn.TextColor3 = Color3.fromRGB(210, 70, 70)
        end
        if not silent then showNotification(name, state) end
    end

    ToggleBtn.MouseButton1Click:Connect(function()
        state = not state; updateVisuals(false); toggleCallback(state)
    end)
    BindBtn.MouseButton1Click:Connect(function()
        bindingAction = bindName
        activeBindButton = BindBtn
        BindBtn.Text = "...клавишу..."
    end)

    updateVisuals(true)
    return function(ext)
        if ext ~= state then state = ext; updateVisuals(true) end
    end
end

local function createSlider(name, min, max, default, callback)
    local SliderFrame = Instance.new("Frame")
    SliderFrame.Size = UDim2.new(1, -10, 0, 50)
    SliderFrame.BackgroundColor3 = Color3.fromRGB(28, 28, 36)
    SliderFrame.Parent = ContentArea
    Instance.new("UICorner", SliderFrame).CornerRadius = UDim.new(0, 7)

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, 0, 0, 20)
    Label.Position = UDim2.new(0, 10, 0, 2)
    Label.BackgroundTransparency = 1
    Label.Text = name .. ": " .. default
    Label.TextColor3 = Color3.fromRGB(220, 220, 220)
    Label.Font = Enum.Font.Gotham
    Label.TextSize = 12
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = SliderFrame

    local Track = Instance.new("Frame")
    Track.Size = UDim2.new(1, -30, 0, 6)
    Track.Position = UDim2.new(0, 15, 0, 34)
    Track.BackgroundColor3 = Color3.fromRGB(50, 50, 62)
    Track.Parent = SliderFrame

    local Fill = Instance.new("Frame")
    Fill.Size = UDim2.new((default - min) / (max - min), 0, 1, 0)
    Fill.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
    Fill.BorderSizePixel = 0
    Fill.Parent = Track

    local MainBtn = Instance.new("TextButton")
    MainBtn.Size = UDim2.new(1, 0, 1, 0)
    MainBtn.BackgroundTransparency = 1
    MainBtn.Text = ""
    MainBtn.Parent = Track

    local function updateSlider(input)
        local pos = math.clamp((input.Position.X - Track.AbsolutePosition.X) / Track.AbsoluteSize.X, 0, 1)
        Fill.Size = UDim2.new(pos, 0, 1, 0)
        local val = math.floor(min + pos * (max - min))
        Label.Text = name .. ": " .. val
        callback(val)
    end

    local dragging = false
    MainBtn.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = true end end)
    UserInputService.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end end)
    UserInputService.InputChanged:Connect(function(i) if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then updateSlider(i) end end)
end

-- ======================================================
-- [[ ФУНКЦИЯ 1: СВЕТ ]]
-- ======================================================
local function toggleFullBright(enable)
    Settings.BrightEnabled = enable
    if enable then
        Lighting.Ambient        = Color3.fromRGB(255, 255, 255)
        Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
        Lighting.Brightness     = 3
        Lighting.ClockTime      = 14
        Lighting.FogEnd         = 9e9
    else
        Lighting.Ambient        = OrigLighting.Ambient
        Lighting.OutdoorAmbient = OrigLighting.OutdoorAmbient
        Lighting.Brightness     = OrigLighting.Brightness
        Lighting.ClockTime      = OrigLighting.ClockTime
        Lighting.FogEnd         = OrigLighting.FogEnd
    end
end
Lighting.Changed:Connect(function()
    if Settings.BrightEnabled then
        Lighting.Ambient = Color3.fromRGB(255,255,255)
        Lighting.OutdoorAmbient = Color3.fromRGB(255,255,255)
        Lighting.Brightness = 3; Lighting.ClockTime = 14; Lighting.FogEnd = 9e9
    end
end)

-- ======================================================
-- [[ NOCLIP (ИСПРАВЛЕНО, из V13.1) ]]
-- ======================================================
local origCanCollide = {}
local noclipWasActive = false

local function applyNoclipState(active)
    local character = LocalPlayer.Character
    if not character then return end

    if active then
        for _, part in ipairs(character:GetDescendants()) do
            if part:IsA("BasePart") then
                if origCanCollide[part] == nil then
                    origCanCollide[part] = part.CanCollide
                end
                part.CanCollide = false
            end
        end
    else
        if noclipWasActive then
            for part, orig in pairs(origCanCollide) do
                if part and part.Parent then
                    part.CanCollide = orig
                end
            end
            origCanCollide = {}
        end
    end
    noclipWasActive = active
end

local function isNoclipActive()
    return Settings.NoclipEnabled
        or Settings.FlyEnabled
        or Settings.InvisibleEnabled
        or tempNoclipActive
end

-- Применяем состояние noclip каждый кадр (запись один раз — без "мигания")
RunService.Heartbeat:Connect(function()
    applyNoclipState(isNoclipActive())
end)

-- Сброс при респавне
LocalPlayer.CharacterAdded:Connect(function()
    origCanCollide = {}
    noclipWasActive = false
end)

-- ======================================================
-- [[ ФУНКЦИЯ 2: ESP ИГРОКОВ ]]
-- ======================================================
local function createESP(player)
    if player == LocalPlayer then return end
    local function applyESP(character)
        if not character then return end
        local head = character:WaitForChild("Head", 5)
        if not head then return end

        local highlight = character:FindFirstChild("ESPHighlight") or Instance.new("Highlight")
        highlight.Name = "ESPHighlight"
        highlight.FillColor = Color3.fromRGB(0, 170, 255)
        highlight.FillTransparency = 0.5
        highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
        highlight.OutlineTransparency = 0.1
        highlight.Adornee = character
        highlight.Enabled = Settings.ESPEnabled
        highlight.Parent = character

        local billboard = head:FindFirstChild("ESPNameTag") or Instance.new("BillboardGui")
        billboard.Name = "ESPNameTag"
        billboard.Size = UDim2.new(0, 220, 0, 50)
        billboard.AlwaysOnTop = true
        billboard.ExtentsOffset = Vector3.new(0, 2.5, 0)
        billboard.Adornee = head

        local label = billboard:FindFirstChild("TextLabel") or Instance.new("TextLabel")
        label.Name = "TextLabel"
        label.Size = UDim2.new(1, 0, 1, 0)
        label.BackgroundTransparency = 1
        local function getHP()
            local h = player.Character and player.Character:FindFirstChildOfClass("Humanoid")
            return h and math.floor(h.Health) or "?"
        end
        label.Text = "👤 " .. player.Name .. " | ❤ " .. getHP()
        label.TextColor3 = Color3.fromRGB(255, 255, 255)
        label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        label.TextStrokeTransparency = 0
        label.Font = Enum.Font.GothamBold
        label.TextSize = 14
        label.Parent = billboard
        billboard.Enabled = Settings.ESPEnabled
        billboard.Parent = head

        task.spawn(function()
            while label and label.Parent do
                label.Text = "👤 " .. player.Name .. " | ❤ " .. getHP()
                task.wait(0.5)
            end
        end)
    end
    player.CharacterAdded:Connect(applyESP)
    if player.Character then applyESP(player.Character) end
end
for _, p in ipairs(Players:GetPlayers()) do createESP(p) end
Players.PlayerAdded:Connect(createESP)

local function updateESPState()
    for _, p in ipairs(Players:GetPlayers()) do
        if p.Character then
            local highlight = p.Character:FindFirstChild("ESPHighlight")
            local head = p.Character:FindFirstChild("Head")
            local nametag = head and head:FindFirstChild("ESPNameTag")
            if highlight then highlight.Enabled = Settings.ESPEnabled end
            if nametag   then nametag.Enabled   = Settings.ESPEnabled end
        end
    end
end

-- ======================================================
-- [[ ФУНКЦИЯ 3: ESP БОТОВ ]]
-- ======================================================
local npcHumanoids = {}
local function trackHumanoid(obj)
    if obj:IsA("Humanoid") and not Players:GetPlayerFromCharacter(obj.Parent) then
        npcHumanoids[obj] = true
    end
end
workspace.DescendantAdded:Connect(trackHumanoid)
workspace.DescendantRemoving:Connect(function(obj)
    if obj:IsA("Humanoid") then npcHumanoids[obj] = nil end
end)
for _, obj in ipairs(workspace:GetDescendants()) do trackHumanoid(obj) end

local npcESPObjects = {}
local function removeNPCESP(hum)
    local obj = npcESPObjects[hum]
    if not obj then return end
    if obj.highlight and obj.highlight.Parent then obj.highlight:Destroy() end
    if obj.billboard and obj.billboard.Parent then obj.billboard:Destroy() end
    npcESPObjects[hum] = nil
end
local function updateNPCESP()
    for hum, obj in pairs(npcESPObjects) do
        local model = hum.Parent
        if not Settings.NPCESPEnabled or not npcHumanoids[hum] or not model or hum.Health <= 0
            or Players:GetPlayerFromCharacter(model) or not obj.highlight.Parent then
            removeNPCESP(hum)
        end
    end
    if not Settings.NPCESPEnabled then return end
    for hum in pairs(npcHumanoids) do
        local model = hum.Parent
        if not npcESPObjects[hum] and model and model:IsA("Model") and hum.Health > 0
            and model ~= LocalPlayer.Character and not Players:GetPlayerFromCharacter(model) then
            local part = model:FindFirstChild("Head") or model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart
            if part and part:IsA("BasePart") then
                local highlight = Instance.new("Highlight")
                highlight.Name = "NPCESPHighlight"
                highlight.FillColor = Color3.fromRGB(255, 140, 0)
                highlight.FillTransparency = 0.5
                highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                highlight.OutlineTransparency = 0.1
                highlight.Adornee = model; highlight.Parent = model
                local billboard = Instance.new("BillboardGui")
                billboard.Name = "NPCESPNameTag"
                billboard.Size = UDim2.new(0, 200, 0, 50)
                billboard.AlwaysOnTop = true
                billboard.ExtentsOffset = Vector3.new(0, 2.5, 0)
                billboard.Adornee = part
                local label = Instance.new("TextLabel")
                label.Size = UDim2.new(1, 0, 1, 0)
                label.BackgroundTransparency = 1
                label.Text = "[НПС] " .. model.Name
                label.TextColor3 = Color3.fromRGB(255, 170, 60)
                label.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
                label.TextStrokeTransparency = 0
                label.Font = Enum.Font.GothamBold
                label.TextSize = 14
                label.Parent = billboard; billboard.Parent = part
                npcESPObjects[hum] = {highlight = highlight, billboard = billboard}
            end
        end
    end
end
local function toggleNPCESP(enable) Settings.NPCESPEnabled = enable; updateNPCESP() end
task.spawn(function()
    while true do
        if Settings.NPCESPEnabled then updateNPCESP() end
        task.wait(0.5)
    end
end)

-- ======================================================
-- [[ ФУНКЦИЯ 4: FREECAM — перенесена 1:1 ]]
-- ======================================================
local fcCameraCF = CFrame.new()
local fcPanDelta, fcTargetPanDelta = Vector2.zero, Vector2.zero
local fcVelocity = Vector3.zero
local fcConnection, fcPointerConn = nil, nil

local function toggleFreecam(enable)
    Settings.FreecamEnabled = enable
    local character = LocalPlayer.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if enable then
        if fcConnection  then fcConnection:Disconnect()  end
        if fcPointerConn then fcPointerConn:Disconnect() end
        if root then root.Anchored = true end
        fcCameraCF = Camera.CFrame
        Settings.FreecamTargetFOV = 70
        Camera.FieldOfView = 70
        fcVelocity = Vector3.zero
        fcPanDelta = Vector2.zero
        fcTargetPanDelta = Vector2.zero
        Camera.CameraType = Enum.CameraType.Scriptable
        fcPointerConn = UserInputService.InputChanged:Connect(function(input)
            if not Settings.FreecamEnabled then return end
            if input.UserInputType == Enum.UserInputType.MouseWheel then
                if input.Position.Z > 0 then
                    Settings.FreecamTargetFOV = math.clamp(Settings.FreecamTargetFOV - 6, 8, 120)
                else
                    Settings.FreecamTargetFOV = math.clamp(Settings.FreecamTargetFOV + 6, 8, 120)
                end
            end
        end)
        fcConnection = RunService.RenderStepped:Connect(function(dt)
            if not Settings.FreecamEnabled then return end
            Camera.FieldOfView = Camera.FieldOfView + (Settings.FreecamTargetFOV - Camera.FieldOfView) * 0.12
            if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
                UserInputService.MouseBehavior = Enum.MouseBehavior.LockCurrentPosition
                local delta = UserInputService:GetMouseDelta()
                fcTargetPanDelta = fcTargetPanDelta - Vector2.new(delta.X, delta.Y) * Settings.FreecamSensitivity
            else
                UserInputService.MouseBehavior = Enum.MouseBehavior.Default
            end
            fcPanDelta = fcPanDelta + (fcTargetPanDelta - fcPanDelta) * 0.25
            local rotation = CFrame.Angles(0, fcPanDelta.X, 0) * CFrame.Angles(fcPanDelta.Y, 0, 0)
            local inputDir = Vector3.zero
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then inputDir = inputDir + rotation.LookVector  end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then inputDir = inputDir - rotation.LookVector  end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then inputDir = inputDir - rotation.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then inputDir = inputDir + rotation.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space)     then inputDir = inputDir + Vector3.yAxis end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then inputDir = inputDir - Vector3.yAxis end
            if inputDir.Magnitude > 0 then inputDir = inputDir.Unit * Settings.FreecamSpeed end
            fcVelocity = fcVelocity + (inputDir - fcVelocity) * (8 * dt)
            fcCameraCF = CFrame.new(fcCameraCF.Position + fcVelocity * dt) * rotation
            Camera.CFrame = fcCameraCF
        end)
    else
        if fcConnection  then fcConnection:Disconnect()  fcConnection  = nil end
        if fcPointerConn then fcPointerConn:Disconnect() fcPointerConn = nil end
        UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        if root and not Settings.FlyEnabled then root.Anchored = false end
        Camera.CameraType = Enum.CameraType.Custom
        Camera.FieldOfView = 70
    end
end

-- ======================================================
-- [[ ИНИЦИАЛИЗАЦИЯ UI ]]
-- ======================================================
local updateBrightVisual    = createFeatureRow("FullBright (Яркость)", "Bright", toggleFullBright, false)
local updateESPVisual       = createFeatureRow("ESP (Игроки)", "ESP", function(v) Settings.ESPEnabled = v; updateESPState() end, true)
local updateNPCESPVisual    = createFeatureRow("ESP (НПС)", "NPCESP", toggleNPCESP, false)
local updateFreecamVisual   = createFeatureRow("Freecam (Свободная камера)", "Freecam", toggleFreecam, false)
local updateNoclipVisual    = createFeatureRow("Noclip", "Noclip", function(v)
    Settings.NoclipEnabled = v
    applyNoclipState(isNoclipActive())
end, false)
createSlider("Скорость Freecam", 1, 5000, 50, function(v) Settings.FreecamSpeed = v end)

-- ======================================================
-- [[ ОБРАБОТЧИК КЛАВИАТУРЫ ]]
-- ======================================================
UserInputService.InputBegan:Connect(function(input, processed)
    -- Сначала бинд
    if bindingAction then
        Binds[bindingAction] = input.KeyCode
        if activeBindButton then activeBindButton.Text = "Бинд: " .. input.KeyCode.Name end
        bindingAction = nil
        activeBindButton = nil
        return
    end
    if input.KeyCode == Binds.Menu then
        MainFrame.Visible = not MainFrame.Visible
        return
    end
    if processed then return end
    if input.KeyCode == Binds.Bright then
        local newVal = not Settings.BrightEnabled
        toggleFullBright(newVal); updateBrightVisual(newVal)
        showNotification("FullBright", newVal)
    elseif input.KeyCode == Binds.ESP then
        Settings.ESPEnabled = not Settings.ESPEnabled
        updateESPState(); updateESPVisual(Settings.ESPEnabled)
        showNotification("ESP (Игроки)", Settings.ESPEnabled)
    elseif input.KeyCode == Binds.NPCESP then
        local newVal = not Settings.NPCESPEnabled
        toggleNPCESP(newVal); updateNPCESPVisual(newVal)
        showNotification("ESP (НПС)", newVal)
    elseif input.KeyCode == Binds.Freecam then
        local newVal = not Settings.FreecamEnabled
        toggleFreecam(newVal); updateFreecamVisual(newVal)
        showNotification("Freecam", newVal)
    elseif input.KeyCode == Binds.Noclip then
        Settings.NoclipEnabled = not Settings.NoclipEnabled
        updateNoclipVisual(Settings.NoclipEnabled)
        showNotification("Noclip", Settings.NoclipEnabled)

        -- Мгновенно применяем состояние noclip (без ожидания Heartbeat)
        applyNoclipState(isNoclipActive())
    end
end)
