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
    Triggerbot = Enum.KeyCode.T,
    SilentAim  = Enum.KeyCode.Y,
    KillAura   = Enum.KeyCode.F,
    AntiKnock  = Enum.KeyCode.G,
    AutoReload = Enum.KeyCode.M,
    InfStamina = Enum.KeyCode.Q,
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
    HitboxSize         = 0,
    HitboxEnabled      = false,
    InfStaminaEnabled  = false,
    EmergencyJumpEnabled = false,
    TriggerbotEnabled  = false,
    TriggerbotDelay    = 0.05,
    SilentAimEnabled   = false,
    KillAuraEnabled    = false,
    KillAuraRange      = 15,
    AntiKnockbackEnabled = false,
    AutoReloadEnabled  = false,
    TeamCheckEnabled   = true,
}

local bindingAction  = nil
local activeBindButton = nil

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
MainFrame.Size = UDim2.new(0, 620, 0, 600)
MainFrame.Position = UDim2.new(0.5, -310, 0.5, -300)
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 24)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 14)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -56, 0, 46)
Title.BackgroundColor3 = Color3.fromRGB(28, 28, 38)
Title.Text = "  PREMIUM HUB V13.6"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Font = Enum.Font.GothamBold
Title.TextSize = 15
Title.Parent = MainFrame
Instance.new("UICorner", Title).CornerRadius = UDim.new(0, 14)

local CollapseBtn = Instance.new("TextButton")
CollapseBtn.Size = UDim2.new(0, 42, 0, 42)
CollapseBtn.Position = UDim2.new(1, -46, 0, 2)
CollapseBtn.BackgroundColor3 = Color3.fromRGB(52, 52, 68)
CollapseBtn.Text = "▼"
CollapseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CollapseBtn.Font = Enum.Font.GothamBold
CollapseBtn.TextSize = 16
CollapseBtn.Parent = MainFrame
Instance.new("UICorner", CollapseBtn).CornerRadius = UDim.new(0, 8)

local collapsed = false
local fullSize = UDim2.new(0, 620, 0, 600)
local collapsedSize = UDim2.new(0, 620, 0, 48)

local SideBar, ContentArea

CollapseBtn.MouseButton1Click:Connect(function()
    collapsed = not collapsed
    CollapseBtn.Text = collapsed and "▲" or "▼"
    if SideBar then SideBar.Visible = not collapsed end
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

-- ======================================================
-- [[ БОКОВЫЕ ВКЛАДКИ + КОНТЕНТ ]]
-- ======================================================
local TAB_NAMES = {"⚔ Бой", "🏃 Движение", "👁 ESP", "🎯 Телепорт", "⚙ Прочее"}
local tabColors = {
    Color3.fromRGB(220, 70, 70),
    Color3.fromRGB(60, 200, 60),
    Color3.fromRGB(60, 150, 240),
    Color3.fromRGB(190, 110, 230),
    Color3.fromRGB(220, 180, 50),
}

SideBar = Instance.new("Frame")
SideBar.Size = UDim2.new(0, 150, 1, -60)
SideBar.Position = UDim2.new(0, 10, 0, 52)
SideBar.BackgroundColor3 = Color3.fromRGB(24, 24, 32)
SideBar.BorderSizePixel = 0
SideBar.Parent = MainFrame
Instance.new("UICorner", SideBar).CornerRadius = UDim.new(0, 10)

local SideLayout = Instance.new("UIListLayout")
SideLayout.Padding = UDim.new(0, 6)
SideLayout.Parent = SideBar

ContentArea = Instance.new("Frame")
ContentArea.Size = UDim2.new(1, -170, 1, -60)
ContentArea.Position = UDim2.new(0, 160, 0, 52)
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
    btn.Size = UDim2.new(1, -12, 0, 44)
    btn.Position = UDim2.new(0, 6, 0, (i-1)*50)
    btn.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
    btn.Text = name
    btn.TextColor3 = Color3.fromRGB(160, 160, 160)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 12
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.Parent = SideBar
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)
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
NotifyContainer.Size = UDim2.new(0, 320, 0, 420)
NotifyContainer.Position = UDim2.new(0, 20, 1, -440)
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
    Frame.Size = UDim2.new(1, 0, 0, 44)
    Frame.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
    Frame.BackgroundTransparency = 1
    Frame.BorderSizePixel = 0
    Frame.ZIndex = 10
    Frame.Parent = NotifyContainer
    Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 9)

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
    lbl.Size = UDim2.new(1, -10, 0, 26)
    lbl.BackgroundColor3 = Color3.fromRGB(28, 28, 36)
    lbl.Text = "  " .. text
    lbl.TextColor3 = tabColors[tabIdx]
    lbl.Font = Enum.Font.GothamBold
    lbl.TextSize = 13
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = tabFrames[tabIdx]
    Instance.new("UICorner", lbl).CornerRadius = UDim.new(0, 6)
end

local function createFeatureRow(name, bindName, toggleCallback, defaultState, tabIdx)
    local Row = Instance.new("Frame")
    Row.Size = UDim2.new(1, -10, 0, 48)
    Row.BackgroundColor3 = Color3.fromRGB(32, 32, 42)
    Row.BorderSizePixel = 0
    Row.Parent = tabFrames[tabIdx]
    Instance.new("UICorner", Row).CornerRadius = UDim.new(0, 8)

    local ToggleBtn = Instance.new("TextButton")
    ToggleBtn.Size = UDim2.new(0.6, 0, 1, 0)
    ToggleBtn.BackgroundTransparency = 1
    ToggleBtn.Font = Enum.Font.GothamSemibold
    ToggleBtn.TextSize = 14
    ToggleBtn.TextXAlignment = Enum.TextXAlignment.Left
    ToggleBtn.Parent = Row

    local BindBtn = Instance.new("TextButton")
    BindBtn.Size = UDim2.new(0.36, 0, 0.65, 0)
    BindBtn.Position = UDim2.new(0.62, 0, 0.175, 0)
    BindBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 64)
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
    Instance.new("UICorner", BindBtn).CornerRadius = UDim.new(0, 6)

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
        if not bindName then return end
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
    SliderFrame.Size = UDim2.new(1, -10, 0, 54)
    SliderFrame.BackgroundColor3 = Color3.fromRGB(28, 28, 36)
    SliderFrame.Parent = tabFrames[tabIdx]
    Instance.new("UICorner", SliderFrame).CornerRadius = UDim.new(0, 8)

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, 0, 0, 22)
    Label.Position = UDim2.new(0, 12, 0, 2)
    Label.BackgroundTransparency = 1
    Label.Text = name .. ": " .. default
    Label.TextColor3 = Color3.fromRGB(220, 220, 220)
    Label.Font = Enum.Font.Gotham
    Label.TextSize = 13
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = SliderFrame

    local Track = Instance.new("Frame")
    Track.Size = UDim2.new(1, -32, 0, 7)
    Track.Position = UDim2.new(0, 16, 0, 36)
    Track.BackgroundColor3 = Color3.fromRGB(50, 50, 64)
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
-- [[ ЛОГИКА ФУНКЦИЙ ]]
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
-- [[ NOCLIP (ИСПРАВЛЕНО) ]]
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

-- ======================================================
-- [[ FREECAM ]]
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
-- [[ FLY ]]
-- ======================================================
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
        local ok = pcall(function() root.AssemblyLinearVelocity = Vector3.new(lastFlyVelocity.X, -30, lastFlyVelocity.Z) end)
        if not ok then root.Velocity = Vector3.new(lastFlyVelocity.X, -30, lastFlyVelocity.Z) end
        task.delay(0.3, function()
            tempNoclipActive = false
            applyNoclipState(isNoclipActive())
        end)
    end
    applyNoclipState(isNoclipActive())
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

    applyNoclipState(isNoclipActive())
end)

-- ======================================================
-- [[ INVISIBLE ]]
-- ======================================================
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
    applyNoclipState(isNoclipActive())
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
    applyNoclipState(isNoclipActive())
end
local function updateInvisibleState(forceState)
    Settings.InvisibleEnabled = forceState
    if Settings.InvisibleEnabled then startInvisibleLogic() else stopInvisibleLogic() end
end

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
    origCanCollide = {}
    noclipWasActive = false
    local h = ch:WaitForChild("Humanoid", 5)
    if h then h.PlatformStand = false end
end)

-- ======================================================
-- [[ INFINITE STAMINA ]]
-- ======================================================
local infJumpConn = nil

local function startInfStamina()
    Settings.InfStaminaEnabled = true
    showNotification("Бесконечный бег включен", true)

    local charHandler = LocalPlayer:FindFirstChild("PlayerScripts")
        and LocalPlayer.PlayerScripts:FindFirstChild("CharacterHandler")
    if charHandler then
        charHandler.Disabled = true
        local realism = charHandler:FindFirstChild("Realism")
        if realism then realism.Disabled = true end
    end

    if infJumpConn then infJumpConn:Disconnect() end
    infJumpConn = RunService.Heartbeat:Connect(function()
        if not Settings.InfStaminaEnabled then return end
        local char = LocalPlayer.Character
        if char then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum and hum:GetState() == Enum.HumanoidStateType.RunningNoPhysics then
                hum:ChangeState(Enum.HumanoidStateType.Running)
            end
        end
    end)
end

local function stopInfStamina()
    Settings.InfStaminaEnabled = false
    showNotification("Бесконечный бег выключен", false)

    if infJumpConn then infJumpConn:Disconnect(); infJumpConn = nil end

    local charHandler = LocalPlayer:FindFirstChild("PlayerScripts")
        and LocalPlayer.PlayerScripts:FindFirstChild("CharacterHandler")
    if charHandler then
        charHandler.Disabled = false
        local realism = charHandler:FindFirstChild("Realism")
        if realism then realism.Disabled = false end
    end
end

LocalPlayer.CharacterAdded:Connect(function()
    task.wait(2)
    if Settings.InfStaminaEnabled then startInfStamina() end
end)

-- ======================================================
-- [[ АИМБОТ / ESP / ТЕЛЕПОРТ ]]
-- ======================================================
local function getClosestPlayer()
    local closest, shortest = nil, math.huge
    local mouse = UserInputService:GetMouseLocation()
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            if Settings.TeamCheckEnabled then
                local myTeam = LocalPlayer.Team
                if myTeam and player.Team == myTeam then continue end
            end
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
        if hit.Transparency < 0.9 then return false end
        table.insert(ignore, hit)
    end
    return false
end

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

local hitboxTargets = {}
local function applyHitbox(part)
    if not part or not part:IsA("BasePart") then return end
    if hitboxTargets[part] then return end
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

RunService.Heartbeat:Connect(function()
    if not Settings.HitboxEnabled or Settings.HitboxSize <= 0 then
        if next(hitboxTargets) then clearAllHitboxes() end
        return
    end
    for part, _ in pairs(hitboxTargets) do
        if not part or not part.Parent then
            hitboxTargets[part] = nil
        end
    end
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer and player.Character then
            local part = player.Character:FindFirstChild(Settings.AimbotTarget)
                      or player.Character:FindFirstChild("Head")
            if part then applyHitbox(part) end
        end
    end
end)

local function snapToTarget(partPos)
    local newCF = CFrame.new(Camera.CFrame.Position, partPos)
    Camera.CFrame = newCF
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

local function doAntiRecoil()
    local strength = Settings.AntiRecoilStrength
    local ok = pcall(function()
        mousemoverel(0, strength)
    end)
    if not ok then
        local vp = Camera.ViewportSize
        local angleY = (strength / vp.Y) * math.rad(Camera.FieldOfView)
        local cf = Camera.CFrame
        Camera.CFrame = cf * CFrame.Angles(angleY, 0, 0)
    end
end

task.spawn(function()
    while true do
        if Settings.AntiRecoilEnabled and Settings.AntiRecoilStrength > 0
            and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
            doAntiRecoil()
        end
        task.wait(0.016)
    end
end)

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
-- [[ 1-6: TRIGGERBOT / SILENTAIM / KILLAURA / ANTIKNOCK / TEAMCHECK / AUTORELOAD ]]
-- ======================================================
-- 1. Triggerbot + AutoFire
local function isNPCInCrosshair()
    local hit = workspace:Raycast(Camera.CFrame.Position, Camera.CFrame.LookVector * 500)
    if hit and hit.Instance and hit.Instance.Parent then
        local model = hit.Instance:FindFirstAncestorOfClass("Model")
        return model and model:FindFirstChildOfClass("Humanoid")
            and not Players:GetPlayerFromCharacter(model)
            and model ~= LocalPlayer.Character
    end
    return false
end

RunService.RenderStepped:Connect(function()
    if not Settings.TriggerbotEnabled then return end
    if isNPCInCrosshair() then
        task.wait(Settings.TriggerbotDelay + math.random() * 0.03)
        pcall(function() mouse1click() end)
    end
end)

-- 2. Silent Aim (через метатаблицу, если доступно)
if getrawmetatable and newcclosure then
    local mt = getrawmetatable(game)
    local oldNamecall = mt.__namecall
    setreadonly(mt, false)
    mt.__namecall = newcclosure(function(self, ...)
        local method = getnamecallmethod()
        if Settings.SilentAimEnabled and (method == "Fire" or method == "Raycast") then
            local target = getClosestNPCPart()
            if target then
                local args = {...}
                if args[2] then
                    args[2] = (target.Position - Camera.CFrame.Position).Unit * 500
                    return oldNamecall(self, unpack(args))
                end
            end
        end
        return oldNamecall(self, ...)
    end)
    setreadonly(mt, true)
end

-- 3. Kill Aura
RunService.Heartbeat:Connect(function()
    if not Settings.KillAuraEnabled then return end
    local myChar = LocalPlayer.Character
    if not myChar or not myChar:FindFirstChild("HumanoidRootPart") then return end
    for hum in pairs(npcHumanoids) do
        local model = hum.Parent
        if model and hum.Health > 0 and model ~= myChar then
            local root = model:FindFirstChild("HumanoidRootPart")
            if root and (root.Position - myChar.HumanoidRootPart.Position).Magnitude <= Settings.KillAuraRange then
                pcall(function() mouse1click() end)
                break
            end
        end
    end
end)

-- 4. Anti-Knockback
if getrawmetatable and newcclosure then
    local mt = getrawmetatable(game)
    local oldNewIndex = mt.__newindex
    setreadonly(mt, false)
    mt.__newindex = newcclosure(function(t, k, v)
        if Settings.AntiKnockbackEnabled and k == "Velocity" and t:IsA("BasePart") then
            if t.Parent == LocalPlayer.Character then return end
        end
        return oldNewIndex(t, k, v)
    end)
    setreadonly(mt, true)
end

-- 5. Team Check (используется в getClosestPlayer — уже добавлено)

-- 6. AutoReload
RunService.Heartbeat:Connect(function()
    if not Settings.AutoReloadEnabled then return end
    local char = LocalPlayer.Character
    if not char then return end
    local tool = char:FindFirstChildOfClass("Tool")
    if tool then
        local ammo = tool:FindFirstChild("Ammo")
        if ammo and ammo.Value == 0 then
            pcall(function() tool:Activate() end)
        end
    end
end)

-- ======================================================
-- [[ SAVE / LOAD ]]
-- ======================================================
local SAVE_FILE = "premium_hub_v13_settings.json"

local SAVE_FIELDS = {
    "AimbotTarget",
    "FlySpeed", "InvisibleSpeed", "SpeedValue", "JumpPowerValue",
    "FreecamSpeed", "FreecamSensitivity", "FreecamTargetFOV",
    "NPCAimRadius", "NPCRadiusEnabled",
    "AntiRecoilStrength",
    "HitboxSize",
    "ESPEnabled", "BrightEnabled", "NPCESPEnabled",
    "AntiRecoilEnabled",
    "InfStaminaEnabled", "EmergencyJumpEnabled",
    "TriggerbotEnabled", "TriggerbotDelay",
    "SilentAimEnabled", "KillAuraEnabled", "KillAuraRange",
    "AntiKnockbackEnabled", "AutoReloadEnabled",
    "TeamCheckEnabled",
}

local function serializeValue(v)
    local t = type(v)
    if t == "number" or t == "boolean" then
        return tostring(v)
    elseif t == "string" then
        return string.format("%q", v)
    else
        return "nil"
    end
end

local function saveSettings()
    if not writefile then
        showNotification("Save: writefile недоступен", false)
        return
    end
    local lines = {"{"}
    for _, key in ipairs(SAVE_FIELDS) do
        local v = Settings[key]
        if v ~= nil then
            table.insert(lines, string.format('  "%s": %s,', key, serializeValue(v)))
        end
    end
    table.insert(lines, '  "Binds": {')
    for name, key in pairs(Binds) do
        table.insert(lines, string.format('    "%s": "%s",', name, key.Name))
    end
    table.insert(lines, '  }')
    table.insert(lines, "}")
    local ok, err = pcall(function()
        writefile(SAVE_FILE, table.concat(lines, "\n"))
    end)
    if ok then
        showNotification("Настройки сохранены", true)
    else
        showNotification("Ошибка сохранения: " .. tostring(err), false)
    end
end

local function loadSettings()
    if not isfile or not readfile then
        showNotification("Load: readfile недоступен", false)
        return
    end
    if not isfile(SAVE_FILE) then
        showNotification("Файл настроек не найден", false)
        return
    end
    local ok, data = pcall(function()
        return readfile(SAVE_FILE)
    end)
    if not ok or not data then
        showNotification("Ошибка чтения файла", false)
        return
    end

    local function parseJSON(str)
        str = str:gsub("%s+", "")
        local result = {}
        for key, val in str:gmatch('"([^"]+)":([^,}]+)') do
            if val == "true" then
                result[key] = true
            elseif val == "false" then
                result[key] = false
            elseif tonumber(val) then
                result[key] = tonumber(val)
            elseif val:sub(1,1) == '"' and val:sub(-1) == '"' then
                result[key] = val:sub(2, -2)
            end
        end
        return result
    end

    local parsed = parseJSON(data)
    for _, key in ipairs(SAVE_FIELDS) do
        if parsed[key] ~= nil then
            Settings[key] = parsed[key]
        end
    end
    local bindsBlock = data:match('"Binds"%s*:%s*{(.-)}')
    if bindsBlock then
        for name, keyName in bindsBlock:gmatch('"([^"]+)"%s*:%s*"([^"]+)"') do
            local keyCode = Enum.KeyCode[keyName]
            if keyCode then Binds[name] = keyCode end
        end
    end

    showNotification("Настройки загружены", true)
    if updateAimbotVisual then updateAimbotVisual(Settings.AimbotEnabled) end
end

-- ======================================================
-- [[ ИНИЦИАЛИЗАЦИЯ UI ПО ВКЛАДКАМ ]]
-- ======================================================
createSectionHeader("🎯 Аимбот", 1)
local updateAimbotVisual    = createFeatureRow("Aimbot (Игроки)", "Aimbot", function(v) Settings.AimbotEnabled = v end, false, 1)
local updateNPCAimbotVisual = createFeatureRow("Aimbot (НПС)", "NPCAimbot", function(v) Settings.NPCAimbotEnabled = v end, false, 1)

local TargetRow = Instance.new("Frame")
TargetRow.Size = UDim2.new(1, -10, 0, 38)
TargetRow.BackgroundColor3 = Color3.fromRGB(32, 32, 42)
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
RadiusRow.BackgroundColor3 = Color3.fromRGB(32, 32, 42)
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
    clearAllHitboxes()
end, 1)

createSectionHeader("⚡ Triggerbot / Kill Aura", 1)
local updateTriggerVisual = createFeatureRow("Triggerbot + AutoFire", "Triggerbot", function(v) Settings.TriggerbotEnabled = v end, false, 1)
createSlider("Задержка Triggerbot", 0.01, 0.5, Settings.TriggerbotDelay, function(v) Settings.TriggerbotDelay = v end, 1)
local updateKillAuraVisual = createFeatureRow("Kill Aura", "KillAura", function(v) Settings.KillAuraEnabled = v end, false, 1)
createSlider("Радиус Kill Aura", 5, 100, Settings.KillAuraRange, function(v) Settings.KillAuraRange = v end, 1)
local updateSilentAimVisual = createFeatureRow("Silent Aim (Beta)", "SilentAim", function(v) Settings.SilentAimEnabled = v end, false, 1)
local updateTeamCheckVisual = createFeatureRow("Team Check (не бить своих)", nil, function(v) Settings.TeamCheckEnabled = v end, true, 1)
local updateAntiKnockVisual = createFeatureRow("Anti-Knockback", "AntiKnock", function(v) Settings.AntiKnockbackEnabled = v end, false, 1)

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
local updateNoclipVisual    = createFeatureRow("Noclip", "Noclip", function(v)
    Settings.NoclipEnabled = v
    applyNoclipState(isNoclipActive())
end, false, 2)
local updateInvisibleVisual = createFeatureRow("Physical Invisible (Инвиз)", "Invisible", updateInvisibleState, false, 2)
createSlider("Скорость в Инвизе", 1, 5000, 50, function(v) Settings.InvisibleSpeed = v end, 2)

createSectionHeader("⚡ Выживание", 2)
local updateInfStaminaVisual = createFeatureRow("Infinite Stamina", "InfStamina", function(v)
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
local updateAutoReloadVisual = createFeatureRow("AutoReload", "AutoReload", function(v) Settings.AutoReloadEnabled = v end, false, 2)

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
tpFrame.BackgroundColor3 = Color3.fromRGB(32, 32, 42)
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
createSectionHeader("💾 Настройки", 5)

local saveRow = Instance.new("Frame")
saveRow.Size = UDim2.new(1, -10, 0, 40)
saveRow.BackgroundColor3 = Color3.fromRGB(32, 32, 42)
saveRow.Parent = tabFrames[5]
Instance.new("UICorner", saveRow).CornerRadius = UDim.new(0, 7)

local saveBtn = Instance.new("TextButton")
saveBtn.Size = UDim2.new(0.48, 0, 0.7, 0)
saveBtn.Position = UDim2.new(0.01, 0, 0.15, 0)
saveBtn.BackgroundColor3 = Color3.fromRGB(50, 110, 50)
saveBtn.Text = "💾 Сохранить"
saveBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
saveBtn.Font = Enum.Font.GothamBold
saveBtn.TextSize = 13
saveBtn.Parent = saveRow
Instance.new("UICorner", saveBtn).CornerRadius = UDim.new(0, 6)

local loadBtn = Instance.new("TextButton")
loadBtn.Size = UDim2.new(0.48, 0, 0.7, 0)
loadBtn.Position = UDim2.new(0.51, 0, 0.15, 0)
loadBtn.BackgroundColor3 = Color3.fromRGB(50, 80, 130)
loadBtn.Text = "📂 Загрузить"
loadBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
loadBtn.Font = Enum.Font.GothamBold
loadBtn.TextSize = 13
loadBtn.Parent = saveRow
Instance.new("UICorner", loadBtn).CornerRadius = UDim.new(0, 6)

saveBtn.MouseButton1Click:Connect(saveSettings)
loadBtn.MouseButton1Click:Connect(loadSettings)

createSectionHeader("ℹ Информация", 5)
local infoLabel = Instance.new("TextLabel")
infoLabel.Size = UDim2.new(1, -10, 0, 80)
infoLabel.BackgroundColor3 = Color3.fromRGB(28, 28, 36)
infoLabel.Text = "  PREMIUM HUB V13.6\n  Triggerbot / Kill Aura / Silent Aim / Anti-Knock / AutoReload\n  Save/Load настроек | Insert = скрыть меню"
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
        applyNoclipState(isNoclipActive())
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
    elseif input.KeyCode == Binds.Triggerbot then
        Settings.TriggerbotEnabled = not Settings.TriggerbotEnabled
        updateTriggerVisual(Settings.TriggerbotEnabled)
        showNotification("Triggerbot", Settings.TriggerbotEnabled)
    elseif input.KeyCode == Binds.KillAura then
        Settings.KillAuraEnabled = not Settings.KillAuraEnabled
        updateKillAuraVisual(Settings.KillAuraEnabled)
        showNotification("Kill Aura", Settings.KillAuraEnabled)
    elseif input.KeyCode == Binds.SilentAim then
        Settings.SilentAimEnabled = not Settings.SilentAimEnabled
        updateSilentAimVisual(Settings.SilentAimEnabled)
        showNotification("Silent Aim", Settings.SilentAimEnabled)
    elseif input.KeyCode == Binds.AntiKnock then
        Settings.AntiKnockbackEnabled = not Settings.AntiKnockbackEnabled
        updateAntiKnockVisual(Settings.AntiKnockbackEnabled)
        showNotification("Anti-Knockback", Settings.AntiKnockbackEnabled)
    elseif input.KeyCode == Binds.AutoReload then
        Settings.AutoReloadEnabled = not Settings.AutoReloadEnabled
        updateAutoReloadVisual(Settings.AutoReloadEnabled)
        showNotification("AutoReload", Settings.AutoReloadEnabled)
    elseif input.KeyCode == Binds.InfStamina then
        local newVal = not Settings.InfStaminaEnabled
        if newVal then startInfStamina() else stopInfStamina() end
        updateInfStaminaVisual(newVal)
        showNotification("Infinite Stamina", newVal)
    end
end)
