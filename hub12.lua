-- [[ СЕРВИСЫ ]]
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")

-- [[ НАСТРОЙКИ БИНДОВ ]]
local Binds = {
    Menu      = Enum.KeyCode.Insert,
    Aimbot    = Enum.KeyCode.K,
    Fly       = Enum.KeyCode.H,
    Invisible = Enum.KeyCode.KeypadPlus,
    Noclip    = Enum.KeyCode.V,
    Speed     = Enum.KeyCode.Z,
    JumpBoost = Enum.KeyCode.X,
    InfJump   = Enum.KeyCode.B,
    ESP       = Enum.KeyCode.U,
    Bright    = Enum.KeyCode.L,
    NPCAimbot = Enum.KeyCode.N,
    NPCESP    = Enum.KeyCode.J,
    Freecam   = Enum.KeyCode.P,
    AntiRecoil= Enum.KeyCode.R,
}

local Settings = {
    AimbotTarget       = "Head",
    FlySpeed           = 50,
    InvisibleSpeed     = 50,
    SpeedValue         = 50,
    JumpPowerValue     = 100,
    FreecamSpeed       = 50,
    FreecamSensitivity = 0.01,
    FreecamTargetFOV   = 70,
    AimbotEnabled      = false,
    FlyEnabled         = false,
    InvisibleEnabled   = false,
    NoclipEnabled      = false,
    SpeedEnabled       = false,
    JumpBoostEnabled   = false,
    InfJumpEnabled     = false,
    ESPEnabled         = true,
    BrightEnabled      = false,
    NPCAimbotEnabled   = false,
    NPCAimRadius       = 150,
    NPCRadiusEnabled   = true,
    NPCESPEnabled      = false,
    FreecamEnabled     = false,
    AntiRecoilEnabled  = false,
    AntiRecoilStrength = 3,
    -- Хитбокс: размер сферы вокруг таргета в studs (0 = выкл)
    HitboxSize         = 0,
    HitboxEnabled      = false,
    -- Infinite Stamina
    InfStaminaEnabled  = false,
    -- Emergency Jump (выброс вверх при ≤20 HP)
    EmergencyJumpEnabled = false,
}

local bindingAction  = nil
local activeBindButton = nil

-- Сохраняем оригинальное освещение ОДИН РАЗ при загрузке
local OrigLighting = {
    Ambient       = Lighting.Ambient,
    OutdoorAmbient= Lighting.OutdoorAmbient,
    Brightness    = Lighting.Brightness,
    ClockTime     = Lighting.ClockTime,
    FogEnd        = Lighting.FogEnd,
}

-- ======================================================
-- [[ GUI ]]
-- ======================================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "UltimateExploitHub"
ScreenGui.ResetOnSpawn = false
if syn and syn.protect_gui then syn.protect_gui(ScreenGui) end
ScreenGui.Parent = CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 480, 0, 560)
MainFrame.Position = UDim2.new(0.5, -240, 0.5, -280)
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 12)

-- Заголовок
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -50, 0, 42)
Title.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
Title.Text = "  PREMIUM HUB V13.0  |  [Insert] скрыть"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Font = Enum.Font.GothamBold
Title.TextSize = 14
Title.Parent = MainFrame
Instance.new("UICorner", Title).CornerRadius = UDim.new(0, 12)

-- Кнопка свернуть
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
local fullSize = UDim2.new(0, 480, 0, 560)
local collapsedSize = UDim2.new(0, 480, 0, 44)

-- Переменные для вкладок — объявляем заранее, чтобы CollapseBtn мог их использовать
local TabBar, ContentArea

CollapseBtn.MouseButton1Click:Connect(function()
    collapsed = not collapsed
    CollapseBtn.Text = collapsed and "▲" or "▼"
    if TabBar then TabBar.Visible = not collapsed end
    if ContentArea then ContentArea.Visible = not collapsed end
    TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = collapsed and collapsedSize or fullSize}):Play()
end)

-- Перетаскивание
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

-- Радуга
local rainbowHue = 0
task.spawn(function()
    while true do
        rainbowHue = (rainbowHue + 0.003) % 1
        Title.TextColor3 = Color3.fromHSV(rainbowHue, 0.8, 1)
        CollapseBtn.BackgroundColor3 = Color3.fromHSV(rainbowHue, 0.6, 0.6)
        task.wait(0.02)
    end
end)

-- ======================================================
-- [[ ВКЛАДКИ ]]
-- ======================================================
local TAB_NAMES = {"⚔ Бой", "🏃 Движение", "👁 ESP", "🎯 Телепорт", "⚙ Прочее"}
local tabColors = {
    Color3.fromRGB(200, 60, 60),
    Color3.fromRGB(60, 180, 60),
    Color3.fromRGB(60, 130, 220),
    Color3.fromRGB(180, 100, 220),
    Color3.fromRGB(200, 160, 40),
}

-- Панель вкладок
TabBar = Instance.new("Frame")
TabBar.Size = UDim2.new(1, -16, 0, 36)
TabBar.Position = UDim2.new(0, 8, 0, 46)
TabBar.BackgroundTransparency = 1
TabBar.Parent = MainFrame

local TabBarLayout = Instance.new("UIListLayout")
TabBarLayout.FillDirection = Enum.FillDirection.Horizontal
TabBarLayout.Padding = UDim.new(0, 4)
TabBarLayout.Parent = TabBar

-- Контент вкладок
ContentArea = Instance.new("Frame")
ContentArea.Size = UDim2.new(1, -16, 1, -92)
ContentArea.Position = UDim2.new(0, 8, 0, 86)
ContentArea.BackgroundTransparency = 1
ContentArea.Parent = MainFrame

local tabFrames = {}
local tabBtns   = {}
local activeTab = 1

local function switchTab(idx)
    activeTab = idx
    for i, f in ipairs(tabFrames) do
        f.Visible = (i == idx)
        tabBtns[i].BackgroundColor3 = (i == idx) and tabColors[i] or Color3.fromRGB(35, 35, 45)
        tabBtns[i].TextColor3 = (i == idx) and Color3.fromRGB(255,255,255) or Color3.fromRGB(160,160,160)
    end
end

for i, name in ipairs(TAB_NAMES) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 84, 1, 0)
    btn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(160, 160, 160)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.Parent = TabBar
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
    tabBtns[i] = btn

    local sf = Instance.new("ScrollingFrame")
    sf.Size = UDim2.new(1, 0, 1, 0)
    sf.BackgroundTransparency = 1
    sf.BorderSizePixel = 0
    sf.CanvasSize = UDim2.new(0, 0, 0, 0)
    sf.ScrollBarThickness = 4
    sf.Visible = false
    sf.Parent = ContentArea

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 6)
    layout.Parent = sf

    layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        sf.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 16)
    end)

    tabFrames[i] = sf
    btn.MouseButton1Click:Connect(function() switchTab(i) end)
end

for _, f in ipairs(tabFrames) do f.Visible = false end
switchTab(1)

-- ======================================================
-- [[ УВЕДОМЛЕНИЯ ]]
-- ======================================================
local NotifyGui = Instance.new("ScreenGui")
NotifyGui.Name = "HubNotifications"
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

-- FIX: showNotification теперь принимает любой текст напрямую
-- Используется так: showNotification("Fly", true) → "✅ Fly: ВКЛ" зелёным
--                   showNotification("Fly", false) → "❌ Fly: ВЫКЛ" красным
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
-- [[ ХЕЛПЕРЫ UI ]]
-- ======================================================
local function createSectionHeader(text, tabIdx)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -10, 0, 24)
    lbl.BackgroundColor3 = Color3.fromRGB(28, 28, 36)
    lbl.Text = "  " .. text
    lbl.TextColor3 = tabColors[tabIdx]
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = tabFrames[tabIdx]
    Instance.new("UICorner", lbl).CornerRadius = UDim.new(0, 5)
end

local function createFeatureRow(name, bindName, toggleCallback, defaultState, tabIdx)
    local Row = Instance.new("Frame")
    Row.Size = UDim2.new(1, -10, 0, 44)
    Row.BackgroundColor3 = Color3.fromRGB(32, 32, 40)
    Row.BorderSizePixel = 0
    Row.Parent = tabFrames[tabIdx]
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
    -- bindName может быть nil (для хитбокса — нет бинда)
    if bindName then
        BindBtn.Text = "Бинд: " .. (Binds[bindName] and Binds[bindName].Name or "?")
    else
        BindBtn.Text = "Нет бинда"
        BindBtn.TextColor3 = Color3.fromRGB(100, 100, 100)
    end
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
        if not bindName then return end -- нет бинда — игнорируем клик
        bindingAction = bindName; activeBindButton = BindBtn
        BindBtn.Text = "...клавишу..."
    end)

    updateVisuals(true)
    return function(ext)
        if ext ~= state then
            state = ext; updateVisuals(true)
        end
    end
end

local function createSlider(name, min, max, default, callback, tabIdx)
    local SliderFrame = Instance.new("Frame")
    SliderFrame.Size = UDim2.new(1, -10, 0, 50)
    SliderFrame.BackgroundColor3 = Color3.fromRGB(28, 28, 36)
    SliderFrame.Parent = tabFrames[tabIdx]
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

local function createButton(text, callback, tabIdx)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -10, 0, 38)
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(230, 230, 230)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 13
    btn.Parent = tabFrames[tabIdx]
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)
    btn.MouseButton1Click:Connect(callback)
    return btn
end

-- ======================================================
-- [[ ЛОГИКА ФУНКЦИЙ ]]
-- ======================================================

-- FULLBRIGHT
-- FIX: OrigLighting сохраняется один раз при загрузке (вверху скрипта),
-- здесь при включении НЕ перезаписываем OrigLighting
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

-- FREECAM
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
        -- FIX: Fly мог оставить root.Anchored — проверяем только если Fly не активен
        if root and not Settings.FlyEnabled then root.Anchored = false end
        Camera.CameraType = Enum.CameraType.Custom
        Camera.FieldOfView = 70
    end
end

-- ФЛАЙ
local flyBv, flyBg
local tempNoclipActive = false
local lastFlyVelocity = Vector3.zero
local function toggleFly(enable)
    Settings.FlyEnabled = enable
    local character = LocalPlayer.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    local hum  = character and character:FindFirstChildOfClass("Humanoid")
    if not root then return end
    if enable then
        if hum then hum.PlatformStand = true end
        if root:FindFirstChild("_bv") then root:FindFirstChild("_bv"):Destroy() end
        if root:FindFirstChild("_bg") then root:FindFirstChild("_bg"):Destroy() end
        flyBv = Instance.new("BodyVelocity")
        flyBv.Name = "_bv"; flyBv.MaxForce = Vector3.new(1e5,1e5,1e5); flyBv.Velocity = Vector3.zero; flyBv.Parent = root
        flyBg = Instance.new("BodyGyro")
        flyBg.Name = "_bg"; flyBg.MaxTorque = Vector3.new(1e5,1e5,1e5); flyBg.P = 1e4; flyBg.Parent = root
    else
        if flyBv then flyBv:Destroy(); flyBv = nil end
        if flyBg then flyBg:Destroy(); flyBg = nil end
        if hum then hum.PlatformStand = false; hum:ChangeState(Enum.HumanoidStateType.GettingUp) end
        tempNoclipActive = true
        -- FIX: используем AssemblyLinearVelocity (новый API) с fallback на .Velocity
        local ok = pcall(function() root.AssemblyLinearVelocity = Vector3.new(lastFlyVelocity.X, -30, lastFlyVelocity.Z) end)
        if not ok then root.Velocity = Vector3.new(lastFlyVelocity.X, -30, lastFlyVelocity.Z) end
        task.delay(0.3, function() tempNoclipActive = false end)
    end
end

RunService.Heartbeat:Connect(function()
    if Settings.FlyEnabled and not Settings.FreecamEnabled then
        local character = LocalPlayer.Character
        local root = character and character:FindFirstChild("HumanoidRootPart")
        if root and flyBv and flyBv.Parent and flyBg and flyBg.Parent then
            local moveDir = Vector3.zero
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then moveDir = moveDir + Camera.CFrame.LookVector  end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then moveDir = moveDir - Camera.CFrame.LookVector  end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then moveDir = moveDir - Camera.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then moveDir = moveDir + Camera.CFrame.RightVector end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space)     then moveDir = moveDir + Vector3.yAxis end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then moveDir = moveDir - Vector3.yAxis end
            lastFlyVelocity = (moveDir.Magnitude > 0 and moveDir.Unit or Vector3.zero) * Settings.FlySpeed
            flyBv.Velocity = lastFlyVelocity
            flyBg.CFrame = Camera.CFrame
        end
    end
    if Settings.NoclipEnabled or Settings.FlyEnabled or Settings.InvisibleEnabled or tempNoclipActive then
        local character = LocalPlayer.Character
        if character then
            for _, part in ipairs(character:GetDescendants()) do
                if part:IsA("BasePart") then part.CanCollide = false end
            end
        end
    end
end)

-- ИНВИЗ
local invConn = nil
local backupTransparency = {}
local function stopInvisibleLogic()
    if invConn then invConn:Disconnect(); invConn = nil end
    local character = LocalPlayer.Character
    if character then
        for _, part in ipairs(character:GetDescendants()) do
            if (part:IsA("BasePart") or part:IsA("Decal")) and backupTransparency[part] then
                part.Transparency = backupTransparency[part]
            end
        end
    end
    backupTransparency = {}
end
local function startInvisibleLogic()
    local character = LocalPlayer.Character
    local root = character and character:FindFirstChild("HumanoidRootPart")
    local hum  = character and character:FindFirstChildOfClass("Humanoid")
    if not root or not hum then return end
    for _, part in ipairs(character:GetDescendants()) do
        if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
            backupTransparency[part] = part.Transparency; part.Transparency = 0.5
        elseif part:IsA("Decal") then
            backupTransparency[part] = part.Transparency; part.Transparency = 0.5
        end
    end
    invConn = RunService.RenderStepped:Connect(function()
        if not Settings.InvisibleEnabled then stopInvisibleLogic() return end
    end)
end
local function updateInvisibleState(forceState)
    Settings.InvisibleEnabled = forceState
    if Settings.InvisibleEnabled then startInvisibleLogic() else stopInvisibleLogic() end
end

-- SPEED / JUMP
local function onSpeedToggle(v)
    Settings.SpeedEnabled = v
    if not v then
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 16 end
    end
end
local function onJumpToggle(v)
    Settings.JumpBoostEnabled = v
    if not v then
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum.UseJumpPower = false; hum.JumpPower = 50 end
    end
end

UserInputService.JumpRequest:Connect(function()
    if Settings.InfJumpEnabled then
        local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

RunService.RenderStepped:Connect(function()
    local character = LocalPlayer.Character
    local hum = character and character:FindFirstChildOfClass("Humanoid")
    if hum then
        if Settings.SpeedEnabled    then hum.WalkSpeed = Settings.SpeedValue end
        if Settings.JumpBoostEnabled then hum.JumpPower = Settings.JumpPowerValue; hum.UseJumpPower = true end
    end
end)

LocalPlayer.CharacterAdded:Connect(function(ch)
    Settings.FlyEnabled = false; Settings.FreecamEnabled = false
    flyBv = nil; flyBg = nil; tempNoclipActive = false
    local h = ch:WaitForChild("Humanoid", 5)
    if h then h.PlatformStand = false end
end)

-- INFINITE STAMINA (адаптировано для Blackout: Revival и подобных игр)
-- Ищем NumberValue "Stamina" в персонаже или игроке, либо Attribute "Stamina",
-- и каждый кадр возвращаем значение к 100.
local MAX_STAMINA = 100
local staminaValue = nil
local staminaAttribute = false
local infStaminaConn = nil

local function findStamina(char)
    staminaValue = nil
    staminaAttribute = false
    if not char then return end

    -- Способ 1: ищем NumberValue с именем Stamina в персонаже или игроке
    local sv = char:FindFirstChild("Stamina") or LocalPlayer:FindFirstChild("Stamina")
    if sv and sv:IsA("NumberValue") then
        staminaValue = sv
        return
    end

    -- Способ 2: некоторые версии хранят в Attribute
    if char:GetAttribute("Stamina") ~= nil then
        staminaAttribute = true
        return
    end
end

local function setInfiniteStamina()
    if staminaAttribute then
        if LocalPlayer.Character then
            LocalPlayer.Character:SetAttribute("Stamina", MAX_STAMINA)
        end
    elseif staminaValue then
        staminaValue.Value = MAX_STAMINA
    end
end

local function startInfStamina()
    if infStaminaConn then infStaminaConn:Disconnect(); infStaminaConn = nil end
    findStamina(LocalPlayer.Character)
    if not staminaValue and not staminaAttribute then
        showNotification("Выносливость не найдена (игра обновилась?)", false)
        return
    end
    infStaminaConn = RunService.Heartbeat:Connect(function()
        if not Settings.InfStaminaEnabled then return end
        setInfiniteStamina()
    end)
end

local function stopInfStamina()
    if infStaminaConn then infStaminaConn:Disconnect(); infStaminaConn = nil end
end

-- При возрождении персонажа перезапускаем поиск
LocalPlayer.CharacterAdded:Connect(function()
    task.wait(1) -- ждём инициализации данных персонажа
    if Settings.InfStaminaEnabled then startInfStamina() end
end)

-- EMERGENCY JUMP
-- При ≤20 HP плавно поднимает вверх и удерживает в воздухе пока включено
local emergencyTriggered = false
local emergencyBV = nil
local EmergencyLiftSpeed = 60 -- скорость подъёма (studs/s), можно менять

RunService.Heartbeat:Connect(function()
    if not Settings.EmergencyJumpEnabled then
        emergencyTriggered = false
        if emergencyBV and emergencyBV.Parent then emergencyBV:Destroy() end
        emergencyBV = nil
        return
    end
    local character = LocalPlayer.Character
    local hum = character and character:FindFirstChildOfClass("Humanoid")
    local root = character and character:FindFirstChild("HumanoidRootPart")
    if not hum or not root then
        emergencyTriggered = false
        if emergencyBV and emergencyBV.Parent then emergencyBV:Destroy() end
        emergencyBV = nil
        return
    end

    if hum.Health > 20 then
        -- HP нормальный — сбрасываем, убираем удержание
        emergencyTriggered = false
        if emergencyBV and emergencyBV.Parent then emergencyBV:Destroy() end
        emergencyBV = nil
        return
    end

    -- HP ≤ 20 — поднимаем и держим
    if not emergencyTriggered then
        emergencyTriggered = true
        showNotification("Emergency Jump!", true)
    end

    -- Создаём BodyVelocity один раз
    if not emergencyBV or not emergencyBV.Parent then
        if emergencyBV then emergencyBV:Destroy() end
        emergencyBV = Instance.new("BodyVelocity")
        emergencyBV.MaxForce = Vector3.new(0, 1e6, 0)
        emergencyBV.Parent = root
    end

    -- Поднимаемся на 40 студ вверх от точки триггера, потом зависаем
    if not emergencyBV._startY then
        emergencyBV._startY = root.Position.Y
    end
    local targetHeight = emergencyBV._startY + 40
    if root.Position.Y < targetHeight then
        -- Плавный подъём
        emergencyBV.Velocity = Vector3.new(0, EmergencyLiftSpeed, 0)
    else
        -- Зависание: скорость 0, MaxForce держит против гравитации
        emergencyBV.Velocity = Vector3.new(0, 0, 0)
    end
end)

-- АИМБОТ
-- Ищет ближайшую цель к курсору мыши на экране.
-- Snap мгновенный — Camera.CFrame ставится прямо на цель.
-- При движении мыши к другой цели — переключается на неё.
local function getClosestPlayer()
    local closest, shortest = nil, math.huge
    local mouse = UserInputService:GetMouseLocation()
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local part = player.Character:FindFirstChild(Settings.AimbotTarget)
                      or player.Character:FindFirstChild("Head")
            if part then
                local pos, onScreen = Camera:WorldToViewportPoint(part.Position)
                if onScreen and pos.Z > 0 then
                    local d = (Vector2.new(pos.X, pos.Y) - mouse).Magnitude
                    if d < shortest then closest = player; shortest = d end
                end
            end
        end
    end
    return closest
end

-- NPC
-- NPC кэш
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

-- Проверка видимости: пробиваемся сквозь прозрачные объекты, останавливаемся на стенах
local function isPartVisible(part, model)
    local origin = Camera.CFrame.Position
    local ignore = {LocalPlayer.Character}
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    for _ = 1, 10 do
        params.FilterDescendantsInstances = ignore
        local result = workspace:Raycast(origin, part.Position - origin, params)
        if not result or result.Instance:IsDescendantOf(model) then return true end
        local hit = result.Instance
        -- прозрачные объекты (стекло, частицы) пропускаем
        if hit.Transparency < 0.9 then return false end
        table.insert(ignore, hit)
    end
    return false
end

-- Выбираем лучшую видимую часть NPC
local function getVisibleNPCPart(model)
    local names = {Settings.AimbotTarget, "Head", "HumanoidRootPart"}
    for _, name in ipairs(names) do
        local part = model:FindFirstChild(name)
        if part and part:IsA("BasePart") and isPartVisible(part, model) then return part end
    end
    local primary = model.PrimaryPart
    if primary and isPartVisible(primary, model) then return primary end
    return nil
end

-- Аимбот NPC: ближайший к курсору видимый NPC (не за стеной)
local function getClosestNPCPart()
    local closestPart, shortest = nil, math.huge
    local mouse = UserInputService:GetMouseLocation()
    for hum in pairs(npcHumanoids) do
        local model = hum.Parent
        if model and model:IsA("Model") and hum.Health > 0
            and model ~= LocalPlayer.Character
            and not Players:GetPlayerFromCharacter(model) then
            local part = getVisibleNPCPart(model)
            if part then
                local pos, onScreen = Camera:WorldToViewportPoint(part.Position)
                if onScreen and pos.Z > 0 then
                    local d = (Vector2.new(pos.X, pos.Y) - mouse).Magnitude
                    if d < shortest
                        and (not Settings.NPCRadiusEnabled or d <= Settings.NPCAimRadius) then
                        closestPart = part; shortest = d
                    end
                end
            end
        end
    end
    return closestPart
end

-- ======================================================
-- [[ ХИТБОКС ]]
-- Увеличивает реальный размер BasePart цели — работает только
-- на клиенте (сервер не видит), но аимбот и выстрелы на клиенте
-- попадают в увеличенную зону
-- ======================================================
local hitboxTargets = {} -- {part = BasePart, origSize = Vector3}

local function applyHitbox(part)
    if not part or not part:IsA("BasePart") then return end
    if hitboxTargets[part] then return end -- уже увеличен
    hitboxTargets[part] = part.Size
    part.Size = Vector3.new(Settings.HitboxSize, Settings.HitboxSize, Settings.HitboxSize)
end

local function removeHitbox(part)
    if not part or not hitboxTargets[part] then return end
    if part.Parent then part.Size = hitboxTargets[part] end
    hitboxTargets[part] = nil
end

local function clearAllHitboxes()
    for part, origSize in pairs(hitboxTargets) do
        if part and part.Parent then part.Size = origSize end
    end
    hitboxTargets = {}
end

-- Обновляем хитбоксы каждый кадр
RunService.Heartbeat:Connect(function()
    if not Settings.HitboxEnabled or Settings.HitboxSize <= 0 then
        if next(hitboxTargets) then clearAllHitboxes() end
        return
    end
    -- Убираем хитбоксы у тех кто уже не нужен (умерли/ушли)
    for part, _ in pairs(hitboxTargets) do
        if not part or not part.Parent then
            hitboxTargets[part] = nil
        end
    end
    -- Ставим хитбоксы всем игрокам
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local part = player.Character:FindFirstChild(Settings.AimbotTarget)
                      or player.Character:FindFirstChild("Head")
            if part then applyHitbox(part) end
        end
    end
end)

-- ======================================================
-- [[ АИМБОТ — МГНОВЕННЫЙ SNAP ]]
-- Находит ближайшего к курсору, снапает камеру на него,
-- и переносит курсор в центр экрана цели чтобы не было дёрганья.
-- ======================================================
local function snapToTarget(partPos)
    -- Строим новый CFrame камеры смотрящий на цель
    local newCF = CFrame.new(Camera.CFrame.Position, partPos)
    Camera.CFrame = newCF
    -- Двигаем курсор туда же — иначе в следующем кадре
    -- аимбот опять выберет "ближайшего к старому курсору"
    local screenPos, onScreen = Camera:WorldToViewportPoint(partPos)
    if onScreen then
        pcall(function()
            mousemoveto(screenPos.X, screenPos.Y)
        end)
    end
end

RunService.RenderStepped:Connect(function()
    if Settings.FreecamEnabled then return end
    if Settings.AimbotEnabled then
        local target = getClosestPlayer()
        if target and target.Character then
            local part = target.Character:FindFirstChild(Settings.AimbotTarget)
                      or target.Character:FindFirstChild("Head")
            if part then
                snapToTarget(part.Position)
                return
            end
        end
    end
    if Settings.NPCAimbotEnabled then
        local part = getClosestNPCPart()
        if part then
            snapToTarget(part.Position)
        end
    end
end)

-- NPC ESP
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

-- PLAYER ESP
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

-- АНТИ-ОТДАЧА
-- Метод 1: mousemoverel (Synapse X, KRNL и большинство эксплойтов)
-- Метод 2: через Camera CFrame сдвиг (работает везде как fallback)
-- Запускается только когда зажата ЛКМ
local function doAntiRecoil()
    local strength = Settings.AntiRecoilStrength
    -- Пробуем mousemoverel
    local ok = pcall(function()
        mousemoverel(0, strength)
    end)
    if not ok then
        -- Fallback: двигаем камеру вниз на strength пикселей вручную
        -- Конвертируем пиксели в угол: примерно strength/Camera.ViewportSize.Y * Camera.FieldOfView
        local vp = Camera.ViewportSize
        local angleY = (strength / vp.Y) * math.rad(Camera.FieldOfView)
        local cf = Camera.CFrame
        -- Поворачиваем камеру вниз (положительный X угол = вниз)
        Camera.CFrame = cf * CFrame.Angles(angleY, 0, 0)
    end
end

task.spawn(function()
    while true do
        if Settings.AntiRecoilEnabled and Settings.AntiRecoilStrength > 0
            and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
            doAntiRecoil()
        end
        task.wait(0.016) -- каждые ~16мс ≈ 60 раз в сек
    end
end)

-- ======================================================
-- [[ РАДИУС АИМБОТА НПС (круг) ]]
-- ======================================================
local CircleGui = Instance.new("ScreenGui")
CircleGui.Name = "NPCAimRadiusGui"
CircleGui.ResetOnSpawn = false
CircleGui.IgnoreGuiInset = true
if syn and syn.protect_gui then syn.protect_gui(CircleGui) end
CircleGui.Parent = CoreGui
local Circle = Instance.new("Frame")
Circle.AnchorPoint = Vector2.new(0.5, 0.5)
Circle.BackgroundTransparency = 1
Circle.Visible = false
Circle.Parent = CircleGui
Instance.new("UICorner", Circle).CornerRadius = UDim.new(1, 0)
local CircleStroke = Instance.new("UIStroke")
CircleStroke.Color = Color3.fromRGB(255, 140, 0)
CircleStroke.Thickness = 1.5
CircleStroke.Parent = Circle
RunService.RenderStepped:Connect(function()
    Circle.Visible = Settings.NPCAimbotEnabled and Settings.NPCRadiusEnabled and not Settings.FreecamEnabled
    if not Circle.Visible then return end
    local mousePos = UserInputService:GetMouseLocation()
    Circle.Position = UDim2.fromOffset(mousePos.X, mousePos.Y)
    Circle.Size = UDim2.fromOffset(Settings.NPCAimRadius * 2, Settings.NPCAimRadius * 2)
end)

-- ======================================================
-- [[ ИНИЦИАЛИЗАЦИЯ UI ПО ВКЛАДКАМ ]]
-- ======================================================

-- ===== ВКЛАДКА 1: ⚔ БОЙ =====
createSectionHeader("🎯 Аимбот", 1)
local updateAimbotVisual    = createFeatureRow("Aimbot (Игроки)", "Aimbot", function(v) Settings.AimbotEnabled = v end, false, 1)
local updateNPCAimbotVisual = createFeatureRow("Aimbot (НПС)", "NPCAimbot", function(v) Settings.NPCAimbotEnabled = v end, false, 1)

local TargetRow = Instance.new("Frame")
TargetRow.Size = UDim2.new(1, -10, 0, 38)
TargetRow.BackgroundColor3 = Color3.fromRGB(32, 32, 40)
TargetRow.Parent = tabFrames[1]
Instance.new("UICorner", TargetRow).CornerRadius = UDim.new(0, 7)
local TargetBtn = Instance.new("TextButton")
TargetBtn.Size = UDim2.new(1, 0, 1, 0)
TargetBtn.BackgroundTransparency = 1
TargetBtn.Text = "  Цель Аимбота: ГОЛОВА"
TargetBtn.TextColor3 = Color3.fromRGB(220, 220, 220)
TargetBtn.Font = Enum.Font.GothamSemibold
TargetBtn.TextSize = 13
TargetBtn.TextXAlignment = Enum.TextXAlignment.Left
TargetBtn.Parent = TargetRow
TargetBtn.MouseButton1Click:Connect(function()
    if Settings.AimbotTarget == "Head" then
        Settings.AimbotTarget = "HumanoidRootPart"; TargetBtn.Text = "  Цель Аимбота: ТЕЛО"
    else
        Settings.AimbotTarget = "Head"; TargetBtn.Text = "  Цель Аимбота: ГОЛОВА"
    end
end)

createSlider("Радиус аимбота НПС", 1, 500, Settings.NPCAimRadius, function(v) Settings.NPCAimRadius = v end, 1)

local RadiusRow = Instance.new("Frame")
RadiusRow.Size = UDim2.new(1, -10, 0, 38)
RadiusRow.BackgroundColor3 = Color3.fromRGB(32, 32, 40)
RadiusRow.Parent = tabFrames[1]
Instance.new("UICorner", RadiusRow).CornerRadius = UDim.new(0, 7)
local RadiusBtn = Instance.new("TextButton")
RadiusBtn.Size = UDim2.new(1, 0, 1, 0)
RadiusBtn.BackgroundTransparency = 1
RadiusBtn.Text = "  Радиус аимбота НПС: ВКЛ"
RadiusBtn.TextColor3 = Color3.fromRGB(70, 200, 70)
RadiusBtn.Font = Enum.Font.GothamSemibold
RadiusBtn.TextSize = 13
RadiusBtn.TextXAlignment = Enum.TextXAlignment.Left
RadiusBtn.Parent = RadiusRow
RadiusBtn.MouseButton1Click:Connect(function()
    Settings.NPCRadiusEnabled = not Settings.NPCRadiusEnabled
    if Settings.NPCRadiusEnabled then
        RadiusBtn.Text = "  Радиус аимбота НПС: ВКЛ"; RadiusBtn.TextColor3 = Color3.fromRGB(70,200,70)
    else
        RadiusBtn.Text = "  Радиус аимбота НПС: ВЫКЛ (весь экран)"; RadiusBtn.TextColor3 = Color3.fromRGB(200,70,70)
    end
    showNotification("Радиус аимбота НПС", Settings.NPCRadiusEnabled)
end)

createSectionHeader("🔫 Анти-Отдача", 1)
local updateAntiRecoilVisual = createFeatureRow("Анти-Отдача", "AntiRecoil", function(v) Settings.AntiRecoilEnabled = v end, false, 1)
createSlider("Сила анти-отдачи", 0, 50, Settings.AntiRecoilStrength, function(v) Settings.AntiRecoilStrength = v end, 1)

createSectionHeader("📦 Хитбокс", 1)
local updateHitboxVisual = createFeatureRow("Хитбокс (расширение)", nil, function(v)
    Settings.HitboxEnabled = v
    if not v then clearAllHitboxes() end
end, false, 1)
createSlider("Размер хитбокса", 1, 20, 6, function(v)
    Settings.HitboxSize = v
    -- При изменении размера — сбрасываем старые и пересоздадим в следующем кадре
    clearAllHitboxes()
end, 1)

-- ===== ВКЛАДКА 2: 🏃 ДВИЖЕНИЕ =====
createSectionHeader("✈ Полёт", 2)
local updateFlyVisual = createFeatureRow("Fly + Noclip Pro", "Fly", toggleFly, false, 2)
createSlider("Скорость Флая", 1, 5000, 50, function(v) Settings.FlySpeed = v end, 2)

createSectionHeader("👟 Скорость", 2)
local updateSpeedVisual = createFeatureRow("SpeedHack (Бег)", "Speed", onSpeedToggle, false, 2)
createSlider("Настройка SpeedHack", 16, 5000, 50, function(v) Settings.SpeedValue = v end, 2)

createSectionHeader("🦘 Прыжок", 2)
local updateJumpVisual    = createFeatureRow("Jump Boost (Прыжок)", "JumpBoost", onJumpToggle, false, 2)
local updateInfJumpVisual = createFeatureRow("Infinite Jump", "InfJump", function(v) Settings.InfJumpEnabled = v end, false, 2)
createSlider("Настройка JumpPower", 50, 5000, 100, function(v) Settings.JumpPowerValue = v end, 2)

createSectionHeader("👻 Прочее движение", 2)
local updateNoclipVisual    = createFeatureRow("Noclip", "Noclip", function(v) Settings.NoclipEnabled = v end, false, 2)
local updateInvisibleVisual = createFeatureRow("Physical Invisible (Инвиз)", "Invisible", updateInvisibleState, false, 2)
createSlider("Скорость в Инвизе", 1, 5000, 50, function(v) Settings.InvisibleSpeed = v end, 2)

createSectionHeader("⚡ Выживание", 2)
local updateInfStaminaVisual = createFeatureRow("Infinite Stamina", nil, function(v)
    Settings.InfStaminaEnabled = v
    if v then startInfStamina() else stopInfStamina() end
end, false, 2)
local updateEmergencyJumpVisual = createFeatureRow("Emergency Jump (≤20 HP → вверх)", nil, function(v)
    Settings.EmergencyJumpEnabled = v
    if not v then
        emergencyTriggered = false
        if emergencyBV and emergencyBV.Parent then emergencyBV:Destroy() end
        emergencyBV = nil
    end
end, false, 2)
createSlider("Скорость подъёма Emergency", 10, 200, 60, function(v) EmergencyLiftSpeed = v end, 2)

-- ===== ВКЛАДКА 3: 👁 ESP =====
createSectionHeader("👤 Игроки", 3)
local updateESPVisual = createFeatureRow("Premium ESP (Игроки)", "ESP", function(v) Settings.ESPEnabled = v; updateESPState() end, true, 3)

createSectionHeader("🤖 НПС", 3)
local updateNPCESPVisual = createFeatureRow("ESP (НПС)", "NPCESP", toggleNPCESP, false, 3)

createSectionHeader("🌟 Окружение", 3)
local updateBrightVisual    = createFeatureRow("FullBright (Яркость)", "Bright", toggleFullBright, false, 3)
local updateFreecamVisual   = createFeatureRow("Freecam (Свободная камера)", "Freecam", toggleFreecam, false, 3)
createSlider("Скорость Freecam", 1, 5000, 50, function(v) Settings.FreecamSpeed = v end, 3)

-- ===== ВКЛАДКА 4: 🎯 ТЕЛЕПОРТ =====
createSectionHeader("🚀 Телепорт к игроку", 4)

local tpFrame = Instance.new("Frame")
tpFrame.Size = UDim2.new(1, -10, 0, 42)
tpFrame.BackgroundColor3 = Color3.fromRGB(32, 32, 40)
tpFrame.Parent = tabFrames[4]
Instance.new("UICorner", tpFrame).CornerRadius = UDim.new(0, 7)

local tpLabel = Instance.new("TextLabel")
tpLabel.Size = UDim2.new(0.6, 0, 1, 0)
tpLabel.BackgroundTransparency = 1
tpLabel.Text = "  Цель: не выбрана"
tpLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
tpLabel.Font = Enum.Font.GothamSemibold
tpLabel.TextSize = 13
tpLabel.TextXAlignment = Enum.TextXAlignment.Left
tpLabel.Parent = tpFrame

local tpBtn = Instance.new("TextButton")
tpBtn.Size = UDim2.new(0.36, 0, 0.75, 0)
tpBtn.Position = UDim2.new(0.62, 0, 0.125, 0)
tpBtn.BackgroundColor3 = Color3.fromRGB(50, 110, 50)
tpBtn.Text = "⚡ ТП"
tpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
tpBtn.Font = Enum.Font.GothamBold
tpBtn.TextSize = 13
tpBtn.Parent = tpFrame
Instance.new("UICorner", tpBtn).CornerRadius = UDim.new(0, 6)

local openListBtn = Instance.new("TextButton")
openListBtn.Size = UDim2.new(1, -10, 0, 34)
openListBtn.BackgroundColor3 = Color3.fromRGB(38, 38, 55)
openListBtn.Text = "▼  Выбрать игрока из списка"
openListBtn.TextColor3 = Color3.fromRGB(160, 160, 255)
openListBtn.Font = Enum.Font.GothamBold
openListBtn.TextSize = 13
openListBtn.Parent = tabFrames[4]
Instance.new("UICorner", openListBtn).CornerRadius = UDim.new(0, 7)

local playerListFrame = Instance.new("Frame")
playerListFrame.Size = UDim2.new(1, -10, 0, 0)
playerListFrame.BackgroundColor3 = Color3.fromRGB(28, 28, 36)
playerListFrame.ClipsDescendants = true
playerListFrame.Parent = tabFrames[4]
Instance.new("UICorner", playerListFrame).CornerRadius = UDim.new(0, 7)
local playerListLayout = Instance.new("UIListLayout")
playerListLayout.Padding = UDim.new(0, 3)
playerListLayout.Parent = playerListFrame

local selectedTarget = nil
local listOpen = false

local function refreshPlayerList()
    for _, c in ipairs(playerListFrame:GetChildren()) do
        if c:IsA("TextButton") then c:Destroy() end
    end
    local count = 0
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            count = count + 1
            local hum = p.Character and p.Character:FindFirstChildOfClass("Humanoid")
            local hpStr = hum and (" ❤" .. math.floor(hum.Health)) or " ❤?"
            local btn = Instance.new("TextButton")
            btn.Size = UDim2.new(1, 0, 0, 34)
            btn.BackgroundColor3 = Color3.fromRGB(40, 40, 52)
            btn.Text = "  " .. p.Name .. hpStr
            btn.TextColor3 = Color3.fromRGB(220, 220, 220)
            btn.Font = Enum.Font.GothamSemibold
            btn.TextSize = 13
            btn.TextXAlignment = Enum.TextXAlignment.Left
            btn.Parent = playerListFrame
            Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
            btn.MouseButton1Click:Connect(function()
                selectedTarget = p
                tpLabel.Text = "  Цель: " .. p.Name
                tpLabel.TextColor3 = Color3.fromRGB(100, 220, 100)
                for _, c in ipairs(playerListFrame:GetChildren()) do
                    if c:IsA("TextButton") then c.BackgroundColor3 = Color3.fromRGB(40, 40, 52) end
                end
                btn.BackgroundColor3 = Color3.fromRGB(40, 90, 40)
            end)
        end
    end
    playerListFrame.Size = UDim2.new(1, -10, 0, math.min(count, 7) * 37 + 4)
end

openListBtn.MouseButton1Click:Connect(function()
    listOpen = not listOpen
    if listOpen then
        refreshPlayerList(); openListBtn.Text = "▲  Скрыть список"
    else
        playerListFrame.Size = UDim2.new(1, -10, 0, 0); openListBtn.Text = "▼  Выбрать игрока из списка"
    end
end)

-- FIX: при сворачивании меню список закрывается
CollapseBtn.MouseButton1Click:Connect(function()
    if collapsed and listOpen then
        listOpen = false
        playerListFrame.Size = UDim2.new(1, -10, 0, 0)
        openListBtn.Text = "▼  Выбрать игрока из списка"
    end
end)

tpBtn.MouseButton1Click:Connect(function()
    if not selectedTarget then showNotification("Выбери игрока сначала", false); return end
    local char = selectedTarget.Character
    if not char or not char:FindFirstChild("HumanoidRootPart") then
        showNotification("Игрок недоступен", false); return
    end
    local myChar = LocalPlayer.Character
    if myChar and myChar:FindFirstChild("HumanoidRootPart") then
        myChar.HumanoidRootPart.CFrame = char.HumanoidRootPart.CFrame + Vector3.new(0, 3, 3)
        showNotification("ТП к " .. selectedTarget.Name, true)
    end
end)

Players.PlayerAdded:Connect(function() if listOpen then refreshPlayerList() end end)
Players.PlayerRemoving:Connect(function(p)
    if selectedTarget == p then
        selectedTarget = nil
        tpLabel.Text = "  Цель: не выбрана"
        tpLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
    end
    if listOpen then refreshPlayerList() end
end)

-- ===== ВКЛАДКА 5: ⚙ ПРОЧЕЕ =====
createSectionHeader("ℹ Информация", 5)
local infoLabel = Instance.new("TextLabel")
infoLabel.Size = UDim2.new(1, -10, 0, 60)
infoLabel.BackgroundColor3 = Color3.fromRGB(28, 28, 36)
infoLabel.Text = "  PREMIUM HUB V13.0\n  Все функции активны | Insert = скрыть меню"
infoLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
infoLabel.Font = Enum.Font.Gotham
infoLabel.TextSize = 12
infoLabel.TextXAlignment = Enum.TextXAlignment.Left
infoLabel.TextWrapped = true
infoLabel.Parent = tabFrames[5]
Instance.new("UICorner", infoLabel).CornerRadius = UDim.new(0, 7)

-- ======================================================
-- [[ ОБРАБОТЧИК КЛАВИАТУРЫ ]]
-- ======================================================
UserInputService.InputBegan:Connect(function(input, processed)
    if input.KeyCode == Binds.Invisible then
        local newState = not Settings.InvisibleEnabled
        updateInvisibleState(newState); updateInvisibleVisual(newState)
        showNotification("Инвиз", newState)
        return
    end
    if bindingAction then
        Binds[bindingAction] = input.KeyCode
        if activeBindButton then activeBindButton.Text = "Бинд: " .. input.KeyCode.Name end
        bindingAction = nil; activeBindButton = nil; return
    end
    if input.KeyCode == Binds.Menu then
        MainFrame.Visible = not MainFrame.Visible
        -- FIX: при скрытии меню закрываем список если он открыт
        if not MainFrame.Visible and listOpen then
            listOpen = false
            playerListFrame.Size = UDim2.new(1, -10, 0, 0)
            openListBtn.Text = "▼  Выбрать игрока из списка"
        end
        return
    end
    if processed then return end
    if input.KeyCode == Binds.Aimbot then
        Settings.AimbotEnabled = not Settings.AimbotEnabled
        updateAimbotVisual(Settings.AimbotEnabled)
        showNotification("Aimbot (Игроки)", Settings.AimbotEnabled)
    elseif input.KeyCode == Binds.NPCAimbot then
        Settings.NPCAimbotEnabled = not Settings.NPCAimbotEnabled
        updateNPCAimbotVisual(Settings.NPCAimbotEnabled)
        showNotification("Aimbot (НПС)", Settings.NPCAimbotEnabled)
    elseif input.KeyCode == Binds.NPCESP then
        local newVal = not Settings.NPCESPEnabled
        toggleNPCESP(newVal); updateNPCESPVisual(newVal)
        showNotification("ESP (НПС)", newVal)
    elseif input.KeyCode == Binds.ESP then
        Settings.ESPEnabled = not Settings.ESPEnabled
        updateESPState(); updateESPVisual(Settings.ESPEnabled)
        showNotification("ESP (Игроки)", Settings.ESPEnabled)
    elseif input.KeyCode == Binds.Fly then
        local newVal = not Settings.FlyEnabled
        toggleFly(newVal); updateFlyVisual(newVal)
        showNotification("Fly", newVal)
    elseif input.KeyCode == Binds.Freecam then
        local newVal = not Settings.FreecamEnabled
        toggleFreecam(newVal); updateFreecamVisual(newVal)
        showNotification("Freecam", newVal)
    elseif input.KeyCode == Binds.Noclip then
        Settings.NoclipEnabled = not Settings.NoclipEnabled
        updateNoclipVisual(Settings.NoclipEnabled)
        showNotification("Noclip", Settings.NoclipEnabled)
    elseif input.KeyCode == Binds.Bright then
        local newVal = not Settings.BrightEnabled
        toggleFullBright(newVal); updateBrightVisual(newVal)
        showNotification("FullBright", newVal)
    elseif input.KeyCode == Binds.Speed then
        local newVal = not Settings.SpeedEnabled
        onSpeedToggle(newVal); updateSpeedVisual(newVal)
        showNotification("SpeedHack", newVal)
    elseif input.KeyCode == Binds.JumpBoost then
        local newVal = not Settings.JumpBoostEnabled
        onJumpToggle(newVal); updateJumpVisual(newVal)
        showNotification("Jump Boost", newVal)
    elseif input.KeyCode == Binds.InfJump then
        Settings.InfJumpEnabled = not Settings.InfJumpEnabled
        updateInfJumpVisual(Settings.InfJumpEnabled)
        showNotification("Infinite Jump", Settings.InfJumpEnabled)
    elseif input.KeyCode == Binds.AntiRecoil then
        Settings.AntiRecoilEnabled = not Settings.AntiRecoilEnabled
        updateAntiRecoilVisual(Settings.AntiRecoilEnabled)
        showNotification("Анти-Отдача", Settings.AntiRecoilEnabled)
    end
end)

print("✅ PREMIUM HUB V13.0 загружен")
