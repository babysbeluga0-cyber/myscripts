-- [[ СЕРВИСЫ ]]
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")
local VirtualInputManager = game:GetService("VirtualInputManager")

-- [[ НАСТРОЙКИ БИНДОВ ]]
local Binds = {
    Menu       = Enum.KeyCode.Insert,
    Aimbot     = Enum.KeyCode.K,
    Fly        = Enum.KeyCode.H,
    Invisible  = Enum.KeyCode.KeypadPlus,
    Noclip     = Enum.KeyCode.V,
    Speed      = Enum.KeyCode.Z,
    JumpBoost  = Enum.KeyCode.X,
    InfJump    = Enum.KeyCode.B,
    ESP        = Enum.KeyCode.U,
    Bright     = Enum.KeyCode.L,
    NPCAimbot  = Enum.KeyCode.N,
    NPCESP     = Enum.KeyCode.J,
    Freecam    = Enum.KeyCode.P,
    AntiRecoil = Enum.KeyCode.R,
    Triggerbot = Enum.KeyCode.T,
    KillAura   = Enum.KeyCode.F,
    AutoReload = Enum.KeyCode.M,
    InfStamina = Enum.KeyCode.Q,
    Hitbox     = Enum.KeyCode.KeypadOne,
    TeamCheck  = Enum.KeyCode.KeypadTwo,
    EmergJump  = Enum.KeyCode.KeypadThree,
}

local Settings = {
    AimbotTarget         = "Head",
    FlySpeed             = 50,
    InvisibleSpeed       = 50,
    SpeedValue           = 50,
    JumpPowerValue       = 100,
    FreecamSpeed         = 50,
    FreecamSensitivity   = 0.01,
    FreecamTargetFOV     = 70,
    AimbotEnabled        = false,
    FlyEnabled           = false,
    InvisibleEnabled     = false,
    NoclipEnabled        = false,
    SpeedEnabled         = false,
    JumpBoostEnabled     = false,
    InfJumpEnabled       = false,
    ESPEnabled           = true,
    BrightEnabled        = false,
    NPCAimbotEnabled     = false,
    NPCAimRadius         = 150,
    NPCRadiusEnabled     = true,
    NPCESPEnabled        = false,
    FreecamEnabled       = false,
    AntiRecoilEnabled    = false,
    HitboxSize           = 6,
    HitboxEnabled        = false,
    InfStaminaEnabled    = false,
    EmergencyJumpEnabled = false,
    EmergencyLiftSpeed   = 60,
    TriggerbotEnabled    = false,
    TriggerbotDelay      = 0.05,
    KillAuraEnabled      = false,
    KillAuraRange        = 15,
    AutoReloadEnabled    = false,
    TeamCheckEnabled     = true,
}

local bindingAction    = nil
local activeBindButton = nil
local visualUpdaters   = {}
local sliderUpdaters   = {}
local bindButtons      = {}

local OrigLighting = {
    Ambient        = Lighting.Ambient,
    OutdoorAmbient = Lighting.OutdoorAmbient,
    Brightness     = Lighting.Brightness,
    ClockTime      = Lighting.ClockTime,
    FogEnd         = Lighting.FogEnd,
}

-- ======================================================
-- [[ GUI — ЦВЕТА И ШРИФТЫ ]]
-- ======================================================
local THEME = {
    bg        = Color3.fromRGB(16, 16, 22),
    panel     = Color3.fromRGB(24, 24, 32),
    card      = Color3.fromRGB(32, 32, 42),
    accent    = Color3.fromRGB(120, 90, 255),
    accent2   = Color3.fromRGB(0, 170, 255),
    text      = Color3.fromRGB(235, 235, 245),
    textDim   = Color3.fromRGB(150, 150, 170),
    on        = Color3.fromRGB(70, 220, 120),
    off       = Color3.fromRGB(230, 80, 80),
    border    = Color3.fromRGB(45, 45, 60),
}

local TAB_COLORS = {
    Color3.fromRGB(230, 80, 80),
    Color3.fromRGB(70, 160, 255),
    Color3.fromRGB(70, 220, 120),
    Color3.fromRGB(190, 120, 240),
    Color3.fromRGB(230, 190, 70),
}

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "UltimateExploitHub"
ScreenGui.ResetOnSpawn = false
if syn and syn.protect_gui then syn.protect_gui(ScreenGui) end
ScreenGui.Parent = CoreGui

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 660, 0, 620)
MainFrame.Position = UDim2.new(0.5, -330, 0.5, -310)
MainFrame.BackgroundColor3 = THEME.bg
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 16)

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = THEME.border
MainStroke.Thickness = 1
MainStroke.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -56, 0, 46)
Title.BackgroundColor3 = THEME.panel
Title.Text = "  PREMIUM HUB V15.1"
Title.TextColor3 = THEME.text
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Font = Enum.Font.GothamBold
Title.TextSize = 15
Title.Parent = MainFrame
Instance.new("UICorner", Title).CornerRadius = UDim.new(0, 16)

local CollapseBtn = Instance.new("TextButton")
CollapseBtn.Size = UDim2.new(0, 42, 0, 42)
CollapseBtn.Position = UDim2.new(1, -46, 0, 2)
CollapseBtn.BackgroundColor3 = THEME.accent
CollapseBtn.Text = "▼"
CollapseBtn.TextColor3 = THEME.text
CollapseBtn.Font = Enum.Font.GothamBold
CollapseBtn.TextSize = 16
CollapseBtn.Parent = MainFrame
Instance.new("UICorner", CollapseBtn).CornerRadius = UDim.new(0, 8)

local collapsed = false
local fullSize = UDim2.new(0, 660, 0, 620)
local collapsedSize = UDim2.new(0, 660, 0, 48)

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
    while ScreenGui and ScreenGui.Parent do
        rainbowHue = (rainbowHue + 0.003) % 1
        Title.TextColor3 = Color3.fromHSV(rainbowHue, 0.7, 1)
        CollapseBtn.BackgroundColor3 = Color3.fromHSV(rainbowHue, 0.6, 0.7)
        task.wait(0.02)
    end
end)

-- ======================================================
-- [[ БОКОВЫЕ ВКЛАДКИ ]]
-- ======================================================
local TAB_NAMES = {"⚔ Бой", "🏃 Движение", "👁 ESP", "🎯 Телепорт", "⚙ Прочее"}

SideBar = Instance.new("Frame")
SideBar.Size = UDim2.new(0, 160, 1, -64)
SideBar.Position = UDim2.new(0, 12, 0, 56)
SideBar.BackgroundColor3 = THEME.panel
SideBar.BorderSizePixel = 0
SideBar.Parent = MainFrame
Instance.new("UICorner", SideBar).CornerRadius = UDim.new(0, 12)

local SidePad = Instance.new("UIPadding")
SidePad.PaddingTop = UDim.new(0, 8)
SidePad.PaddingBottom = UDim.new(0, 8)
SidePad.PaddingLeft = UDim.new(0, 8)
SidePad.PaddingRight = UDim.new(0, 8)
SidePad.Parent = SideBar

local SideLayout = Instance.new("UIListLayout")
SideLayout.Padding = UDim.new(0, 8)
SideLayout.Parent = SideBar

ContentArea = Instance.new("Frame")
ContentArea.Size = UDim2.new(1, -184, 1, -64)
ContentArea.Position = UDim2.new(0, 178, 0, 56)
ContentArea.BackgroundTransparency = 1
ContentArea.Parent = MainFrame

local tabFrames = {}
local tabBtns   = {}

local function switchTab(idx)
    for i, f in ipairs(tabFrames) do
        f.Visible = (i == idx)
        local btn = rawget(tabBtns, i)
        local col = rawget(TAB_COLORS, i)
        if btn and col then
            if i == idx then
                btn.BackgroundColor3 = col
                btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            else
                btn.BackgroundColor3 = THEME.card
                btn.TextColor3 = col
            end
        end
    end
end

for i, name in ipairs(TAB_NAMES) do
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 46)
    btn.BackgroundColor3 = THEME.card
    btn.Text = name
    btn.TextColor3 = rawget(TAB_COLORS, i)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 13
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.AutoButtonColor = false
    btn.Parent = SideBar
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 9)

    local btnPad = Instance.new("UIPadding")
    btnPad.PaddingLeft = UDim.new(0, 12)
    btnPad.Parent = btn

    rawset(tabBtns, i, btn)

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

    rawset(tabFrames, i, sf)
    btn.MouseButton1Click:Connect(function() switchTab(i) end)
end

local tab1 = rawget(tabFrames, 1)
local tab2 = rawget(tabFrames, 2)
local tab3 = rawget(tabFrames, 3)
local tab4 = rawget(tabFrames, 4)
local tab5 = rawget(tabFrames, 5)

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
local color = isEnabled and THEME.on or THEME.off
local icon  = isEnabled and "✅" or "❌"
local statusText = isEnabled and "ВКЛ" or "ВЫКЛ"
local Frame = Instance.new("Frame")
Frame.Size = UDim2.new(1, 0, 0, 44)
Frame.BackgroundColor3 = THEME.panel
Frame.BackgroundTransparency = 0.05
Frame.BorderSizePixel = 0
Frame.ZIndex = 10
Frame.Parent = NotifyContainer
Instance.new("UICorner", Frame).CornerRadius = UDim.new(0, 10)
local Accent = Instance.new("Frame")
Accent.Size = UDim2.new(0, 4, 1, -8)
Accent.Position = UDim2.new(0, 4, 0, 4)
Accent.BackgroundColor3 = color
Accent.BorderSizePixel = 0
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
Text.TextTransparency = 0
Text.Text = icon .. " " .. featureName .. ": " .. statusText
Text.TextColor3 = color
Text.ZIndex = 11
Text.Parent = Frame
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
lbl.Size = UDim2.new(1, -10, 0, 28)
lbl.BackgroundColor3 = THEME.panel
lbl.Text = "  " .. text
lbl.TextColor3 = rawget(TAB_COLORS, tabIdx)
lbl.Font = Enum.Font.GothamBlack
lbl.TextSize = 13
lbl.TextXAlignment = Enum.TextXAlignment.Left
lbl.Parent = rawget(tabFrames, tabIdx)
Instance.new("UICorner", lbl).CornerRadius = UDim.new(0, 7)
end
local function createFeatureRow(name, bindName, toggleCallback, defaultState, tabIdx, settingKey)
local Row = Instance.new("Frame")
Row.Size = UDim2.new(1, -10, 0, 48)
Row.BackgroundColor3 = THEME.card
Row.BorderSizePixel = 0
Row.Parent = rawget(tabFrames, tabIdx)
Instance.new("UICorner", Row).CornerRadius = UDim.new(0, 9)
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
BindBtn.BackgroundColor3 = THEME.panel
if bindName then
local key = rawget(Binds, bindName)
local keyName = (key and key ~= Enum.KeyCode.Unknown) and key.Name or "Нет"
BindBtn.Text = "Бинд: " .. keyName
BindBtn.TextColor3 = THEME.text
rawset(bindButtons, bindName, BindBtn)
else
BindBtn.Text = "Нет бинда"
BindBtn.TextColor3 = THEME.textDim
end
BindBtn.Font = Enum.Font.Gotham
BindBtn.TextSize = 11
BindBtn.Parent = Row
Instance.new("UICorner", BindBtn).CornerRadius = UDim.new(0, 6)
local state = defaultState or false
local function updateVisuals(silent)
if state then
ToggleBtn.Text = "  " .. name .. ": [ВКЛ]"
ToggleBtn.TextColor3 = THEME.on
else
ToggleBtn.Text = "  " .. name .. ": [ВЫКЛ]"
ToggleBtn.TextColor3 = THEME.off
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
local updater = function(ext)
if ext ~= state then
state = ext; updateVisuals(true)
end
end
if settingKey then rawset(visualUpdaters, settingKey, updater) end
return updater
end
local function createSlider(name, min, max, default, callback, tabIdx, isFloat, settingKey)
local SliderFrame = Instance.new("Frame")
SliderFrame.Size = UDim2.new(1, -10, 0, 54)
SliderFrame.BackgroundColor3 = THEME.panel
SliderFrame.Parent = rawget(tabFrames, tabIdx)
Instance.new("UICorner", SliderFrame).CornerRadius = UDim.new(0, 9)
local Label = Instance.new("TextLabel")
Label.Size = UDim2.new(1, 0, 0, 22)
Label.Position = UDim2.new(0, 12, 0, 2)
Label.BackgroundTransparency = 1
Label.Text = name .. ": " .. default
Label.TextColor3 = THEME.text
Label.Font = Enum.Font.Gotham
Label.TextSize = 13
Label.TextXAlignment = Enum.TextXAlignment.Left
Label.Parent = SliderFrame
local Track = Instance.new("Frame")
Track.Size = UDim2.new(1, -32, 0, 7)
Track.Position = UDim2.new(0, 16, 0, 36)
Track.BackgroundColor3 = THEME.card
Track.Parent = SliderFrame
local Fill = Instance.new("Frame")
Fill.Size = UDim2.new(math.clamp((default - min) / (max - min), 0, 1), 0, 1, 0)
Fill.BackgroundColor3 = THEME.accent2
Fill.BorderSizePixel = 0
Fill.Parent = Track
Instance.new("UICorner", Fill).CornerRadius = UDim.new(0, 4)
local MainBtn = Instance.new("TextButton")
MainBtn.Size = UDim2.new(1, 0, 1, 0)
MainBtn.BackgroundTransparency = 1
MainBtn.Text = ""
MainBtn.Parent = Track
local function applyValue(val)
local pos = math.clamp((val - min) / (max - min), 0, 1)
Fill.Size = UDim2.new(pos, 0, 1, 0)
Label.Text = name .. ": " .. val
callback(val)
end
if settingKey then
rawset(sliderUpdaters, settingKey, applyValue)
end
local function updateSlider(input)
local pos = math.clamp((input.Position.X - Track.AbsolutePosition.X) / Track.AbsoluteSize.X, 0, 1)
local raw = min + pos * (max - min)
local val = isFloat and (math.floor(raw * 100) / 100) or math.floor(raw)
applyValue(val)
end
local dragging = false
MainBtn.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging = true; updateSlider(i) end end)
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
-- [[ NOCLIP ]]
-- ======================================================
local origCanCollide = {}
local noclipWasActive = false
local tempNoclipActive = false
local function applyNoclipState(active)
local character = LocalPlayer.Character
if not character then return end
if active then
for _, part in ipairs(character:GetDescendants()) do
if part:IsA("BasePart") then
if rawget(origCanCollide, part) == nil then
rawset(origCanCollide, part, part.CanCollide)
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
-- [[ EMERGENCY JUMP (ПОДЛЁТ + ПАРЕНИЕ ДЛЯ KILL AURA) ]]
-- ======================================================
local emergencyTriggered = false
local emergencyBV = nil
RunService.Heartbeat:Connect(function()
if not Settings.EmergencyJumpEnabled then return end
local char = LocalPlayer.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
local root = char and char:FindFirstChild("HumanoidRootPart")
if not hum or not root then return end
if hum.Health > 0 and hum.Health <= 20 then
if not emergencyTriggered then
emergencyTriggered = true
showNotification("Emergency Jump: Парение!", true)
if emergencyBV and emergencyBV.Parent then emergencyBV:Destroy() end
emergencyBV = Instance.new("BodyVelocity")
emergencyBV.Name = "_EmergencyBV"
emergencyBV.MaxForce = Vector3.new(0, 1e6, 0)
emergencyBV.Velocity = Vector3.new(0, Settings.EmergencyLiftSpeed, 0)
emergencyBV.Parent = root
task.delay(0.35, function()
if emergencyBV and emergencyBV.Parent then
emergencyBV.Velocity = Vector3.new(0, 0, 0)
end
end)
task.delay(4, function()
if emergencyBV and emergencyBV.Parent then
emergencyBV:Destroy()
end
emergencyBV = nil
end)
end
elseif hum.Health > 25 then
emergencyTriggered = false
if emergencyBV and emergencyBV.Parent then emergencyBV:Destroy(); emergencyBV = nil end
end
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
if (part:IsA("BasePart") or part:IsA("Decal")) and rawget(backupTransparency, part) ~= nil then
part.Transparency = rawget(backupTransparency, part)
end
end
local hum = character:FindFirstChildOfClass("Humanoid")
if hum and not Settings.SpeedEnabled then hum.WalkSpeed = 16 end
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
rawset(backupTransparency, part, part.Transparency); part.Transparency = 0.5
elseif part:IsA("Decal") then
rawset(backupTransparency, part, part.Transparency); part.Transparency = 0.5
end
end
invConn = RunService.RenderStepped:Connect(function()
if not Settings.InvisibleEnabled then stopInvisibleLogic() return end
if hum and hum.Parent and not Settings.SpeedEnabled then
hum.WalkSpeed = Settings.InvisibleSpeed
end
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
if visualUpdaters.FlyEnabled then visualUpdaters.FlyEnabled(false) end
if visualUpdaters.FreecamEnabled then visualUpdaters.FreecamEnabled(false) end
flyBv = nil; flyBg = nil; tempNoclipActive = false
emergencyTriggered = false
if emergencyBV then emergencyBV:Destroy(); emergencyBV = nil end
origCanCollide = {}
noclipWasActive = false
local h = ch:WaitForChild("Humanoid", 5)
if h then h.PlatformStand = false end
end)
-- ======================================================
-- [[ INFINITE STAMINA (ПОД BLACKOUT: REVIVAL + УНИВЕРСАЛЬНЫЙ) ]]
-- ======================================================
local staminaConn = nil
local function getPlayerStorage()
local storageName = Players:GetAttribute("PLAYER_STORAGE")
if storageName then
return LocalPlayer:FindFirstChild(storageName)
end
return nil
end
local function startInfStamina()
Settings.InfStaminaEnabled = true
if staminaConn then staminaConn:Disconnect() end
staminaConn = RunService.Heartbeat:Connect(function()
if not Settings.InfStaminaEnabled then return end
local storage = getPlayerStorage()
if storage and storage:GetAttribute("Stamina") ~= nil then
storage:SetAttribute("Stamina", 100)
end
local char = LocalPlayer.Character
if char then
if char:GetAttribute("Stamina") ~= nil then char:SetAttribute("Stamina", 100) end
local hum = char:FindFirstChildOfClass("Humanoid")
if hum then
if hum:GetAttribute("Stamina") ~= nil then hum:SetAttribute("Stamina", 100) end
if hum:GetState() == Enum.HumanoidStateType.RunningNoPhysics then
hum:ChangeState(Enum.HumanoidStateType.Running)
end
end
end
if LocalPlayer:GetAttribute("Stamina") ~= nil then LocalPlayer:SetAttribute("Stamina", 100) end
end)
end
local function stopInfStamina()
Settings.InfStaminaEnabled = false
if staminaConn then staminaConn:Disconnect(); staminaConn = nil end
end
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
rawset(npcHumanoids, obj, true)
end
end
workspace.DescendantAdded:Connect(trackHumanoid)
workspace.DescendantRemoving:Connect(function(obj)
if obj:IsA("Humanoid") then rawset(npcHumanoids, obj, nil) end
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
if rawget(hitboxTargets, part) then return end
rawset(hitboxTargets, part, part.Size)
part.Size = Vector3.new(Settings.HitboxSize, Settings.HitboxSize, Settings.HitboxSize)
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
rawset(hitboxTargets, part, nil)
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
local obj = rawget(npcESPObjects, hum)
if not obj then return end
if obj.highlight and obj.highlight.Parent then obj.highlight:Destroy() end
if obj.billboard and obj.billboard.Parent then obj.billboard:Destroy() end
rawset(npcESPObjects, hum, nil)
end
local function updateNPCESP()
for hum, obj in pairs(npcESPObjects) do
local model = hum.Parent
if not Settings.NPCESPEnabled or not rawget(npcHumanoids, hum) or not model or hum.Health <= 0
or Players:GetPlayerFromCharacter(model) or not obj.highlight.Parent then
removeNPCESP(hum)
end
end
if not Settings.NPCESPEnabled then return end
for hum in pairs(npcHumanoids) do
local model = hum.Parent
if not rawget(npcESPObjects, hum) and model and model:IsA("Model") and hum.Health > 0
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
rawset(npcESPObjects, hum, {highlight = highlight, billboard = billboard})
end
end
end
end
local function toggleNPCESP(enable) Settings.NPCESPEnabled = enable; updateNPCESP() end
task.spawn(function()
while ScreenGui and ScreenGui.Parent do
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
-- ======================================================
-- [[ ANTI-RECOIL (PURE NO RECOIL ЧЕРЕЗ BINDTORENDERSTEP + SCREENSHAKE) ]]
-- ======================================================
local lastLookCF = Camera.CFrame
local function startAntiRecoil()
Settings.AntiRecoilEnabled = true
lastLookCF = Camera.CFrame
local char = LocalPlayer.Character
if char and char:FindFirstChild("ScreenShake") then
char.ScreenShake.Disabled = true
end
pcall(function() RunService:UnbindFromRenderStep("PureNoRecoil") end)
RunService:BindToRenderStep("PureNoRecoil", Enum.RenderPriority.Camera.Value + 100, function()
if not Settings.AntiRecoilEnabled then
lastLookCF = Camera.CFrame
return
end
local c = LocalPlayer.Character
if c and c:FindFirstChild("ScreenShake") and not c.ScreenShake.Disabled then
c.ScreenShake.Disabled = true
end
local isFiring = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
if isFiring then
local delta = UserInputService:GetMouseDelta()
local xBefore = lastLookCF:ToEulerAnglesYXZ()
local xCur, yCur = Camera.CFrame:ToEulerAnglesYXZ()
local mousePitch = math.rad(-delta.Y * 0.35)
local allowedPitch = xBefore + math.max(0, mousePitch)
if xCur > allowedPitch + 0.001 then
local pos = Camera.CFrame.Position
Camera.CFrame = CFrame.new(pos) * CFrame.fromEulerAnglesYXZ(allowedPitch, yCur, 0)
end
end
lastLookCF = Camera.CFrame
end)
end
local function stopAntiRecoil()
Settings.AntiRecoilEnabled = false
pcall(function() RunService:UnbindFromRenderStep("PureNoRecoil") end)
local char = LocalPlayer.Character
if char and char:FindFirstChild("ScreenShake") then
char.ScreenShake.Disabled = false
end
end
-- ======================================================
-- [[ TRIGGERBOT / БЫСТРАЯ KILLAURA / AUTORELOAD ]]
-- ======================================================
local function isTargetInCrosshair()
local mousePos = UserInputService:GetMouseLocation()
local ray = Camera:ViewportPointToRay(mousePos.X, mousePos.Y)
local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Exclude
params.FilterDescendantsInstances = {LocalPlayer.Character}
local hit = workspace:Raycast(ray.Origin, ray.Direction * 500, params)
if hit and hit.Instance then
local model = hit.Instance:FindFirstAncestorOfClass("Model")
if model and model ~= LocalPlayer.Character then
local hum = model:FindFirstChildOfClass("Humanoid")
if hum and hum.Health > 0 then
local targetPlayer = Players:GetPlayerFromCharacter(model)
if targetPlayer and Settings.TeamCheckEnabled and LocalPlayer.Team and targetPlayer.Team == LocalPlayer.Team then
return false
end
return true
end
end
end
return false
end
local triggerCooldown = false
RunService.RenderStepped:Connect(function()
if not Settings.TriggerbotEnabled or triggerCooldown then return end
if isTargetInCrosshair() then
triggerCooldown = true
task.delay(Settings.TriggerbotDelay + math.random() * 0.03, function()
pcall(function()
if mouse1press and mouse1release then
mouse1press()
task.wait(0.03)
mouse1release()
elseif mouse1click then
mouse1click()
end
end)
local char = LocalPlayer.Character
local tool = char and char:FindFirstChildOfClass("Tool")
if tool then
pcall(function() tool:Activate() end)
end
triggerCooldown = false
end)
end
end)
local function sendReloadInput()
pcall(function()
VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.R, false, game)
task.wait(0.08)
VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.R, false, game)
end)
if firesignal then
pcall(function()
firesignal(UserInputService.InputBegan, {
KeyCode = Enum.KeyCode.R,
UserInputType = Enum.UserInputType.Keyboard
}, false)
end)
end
end
local lastAttackTime = 0
RunService.Heartbeat:Connect(function()
local myChar = LocalPlayer.Character
if not myChar then return end
-- БЫСТРАЯ KILL AURA (БЕЗ ЗАДЕРЖЕК)
if Settings.KillAuraEnabled and myChar:FindFirstChild("HumanoidRootPart") then
local myRoot = myChar.HumanoidRootPart
local closestRoot = nil
local shortestDist = Settings.KillAuraRange
for hum in pairs(npcHumanoids) do
local model = hum.Parent
if model and hum.Health > 0 and model ~= myChar then
local root = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Head")
if root then
local dist = (root.Position - myRoot.Position).Magnitude
if dist <= shortestDist then
shortestDist = dist
closestRoot = root
end
end
end
end
for _, player in ipairs(Players:GetPlayers()) do
if player ~= LocalPlayer and player.Character then
if not (Settings.TeamCheckEnabled and LocalPlayer.Team and player.Team == LocalPlayer.Team) then
local hum = player.Character:FindFirstChildOfClass("Humanoid")
local root = player.Character:FindFirstChild("HumanoidRootPart") or player.Character:FindFirstChild("Head")
if hum and hum.Health > 0 and root then
local dist = (root.Position - myRoot.Position).Magnitude
if dist <= shortestDist then
shortestDist = dist
closestRoot = root
end
end
end
end
end
if closestRoot then
local lookPos = Vector3.new(closestRoot.Position.X, myRoot.Position.Y, closestRoot.Position.Z)
myRoot.CFrame = CFrame.new(myRoot.Position, lookPos)
local now = tick()
if now - lastAttackTime >= 0.04 then
lastAttackTime = now
local tool = myChar:FindFirstChildOfClass("Tool")
if tool then
pcall(function() tool:Activate() end)
local handle = tool:FindFirstChild("Handle")
if handle and firetouchinterest then
pcall(function()
firetouchinterest(handle, closestRoot, 0)
firetouchinterest(handle, closestRoot, 1)
end)
end
end
pcall(function()
if mouse1press and mouse1release then
mouse1press()
mouse1release()
elseif mouse1click then
mouse1click()
end
end)
if firesignal then
pcall(function()
firesignal(UserInputService.InputBegan, {
UserInputType = Enum.UserInputType.MouseButton1,
KeyCode = Enum.KeyCode.Unknown
}, false)
end)
end
end
end
end
-- AUTORELOAD (С ПАУЗОЙ 0.18 СЕК ПОСЛЕ ВЫСТРЕЛА + ПОВТОРОМ)
if Settings.AutoReloadEnabled then
local gunStatus = nil
local weapon = nil
for _, child in ipairs(myChar:GetChildren()) do
local gs = child:FindFirstChild("GunStatus")
if gs then
weapon = child
gunStatus = gs
break
end
end
if weapon and gunStatus and not myChar:GetAttribute("Reloading") and not weapon:GetAttribute("_reloading") then
local mag = gunStatus:GetAttribute("Magazine")
local ammo = gunStatus:GetAttribute("Ammo")
if type(mag) == "number" and mag <= 0 and (ammo == nil or ammo > 0) then
weapon:SetAttribute("_reloading", true)
task.spawn(function()
task.wait(0.18)
if not myChar:GetAttribute("Reloading") then
sendReloadInput()
end
task.wait(0.35)
if myChar and myChar.Parent and not myChar:GetAttribute("Reloading") and gunStatus and gunStatus:GetAttribute("Magazine") == 0 then
sendReloadInput()
end
end)
task.delay(1.8, function()
if weapon and weapon.Parent then
weapon:SetAttribute("_reloading", nil)
end
end)
end
end
end
end)
-- ======================================================
-- [[ ИНИЦИАЛИЗАЦИЯ UI ПО ВКЛАДКАМ ]]
-- ======================================================
createSectionHeader("🎯 Аимбот", 1)
local updateAimbotVisual    = createFeatureRow("Aimbot (Игроки)", "Aimbot", function(v) Settings.AimbotEnabled = v end, false, 1, "AimbotEnabled")
local updateNPCAimbotVisual = createFeatureRow("Aimbot (НПС)", "NPCAimbot", function(v) Settings.NPCAimbotEnabled = v end, false, 1, "NPCAimbotEnabled")
local TargetRow = Instance.new("Frame")
TargetRow.Size = UDim2.new(1, -10, 0, 38)
TargetRow.BackgroundColor3 = THEME.card
TargetRow.Parent = tab1
Instance.new("UICorner", TargetRow).CornerRadius = UDim.new(0, 8)
local TargetBtn = Instance.new("TextButton")
TargetBtn.Size = UDim2.new(1, 0, 1, 0)
TargetBtn.BackgroundTransparency = 1
TargetBtn.Text = "  Цель Аимбота: ГОЛОВА"
TargetBtn.TextColor3 = THEME.text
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
createSlider("Радиус аимбота НПС", 1, 500, Settings.NPCAimRadius, function(v) Settings.NPCAimRadius = v end, 1, false, "NPCAimRadius")
local RadiusRow = Instance.new("Frame")
RadiusRow.Size = UDim2.new(1, -10, 0, 38)
RadiusRow.BackgroundColor3 = THEME.card
RadiusRow.Parent = tab1
Instance.new("UICorner", RadiusRow).CornerRadius = UDim.new(0, 8)
local RadiusBtn = Instance.new("TextButton")
RadiusBtn.Size = UDim2.new(1, 0, 1, 0)
RadiusBtn.BackgroundTransparency = 1
RadiusBtn.Text = "  Радиус аимбота НПС: ВКЛ"
RadiusBtn.TextColor3 = THEME.on
RadiusBtn.Font = Enum.Font.GothamSemibold
RadiusBtn.TextSize = 13
RadiusBtn.TextXAlignment = Enum.TextXAlignment.Left
RadiusBtn.Parent = RadiusRow
RadiusBtn.MouseButton1Click:Connect(function()
Settings.NPCRadiusEnabled = not Settings.NPCRadiusEnabled
if Settings.NPCRadiusEnabled then
RadiusBtn.Text = "  Радиус аимбота НПС: ВКЛ"; RadiusBtn.TextColor3 = THEME.on
else
RadiusBtn.Text = "  Радиус аимбота НПС: ВЫКЛ (весь экран)"; RadiusBtn.TextColor3 = THEME.off
end
showNotification("Радиус аимбота НПС", Settings.NPCRadiusEnabled)
end)
createSectionHeader("🔫 Анти-Отдача (Pure No Recoil)", 1)
local updateAntiRecoilVisual = createFeatureRow("Анти-Отдача", "AntiRecoil", function(v)
Settings.AntiRecoilEnabled = v
if v then startAntiRecoil() else stopAntiRecoil() end
end, false, 1, "AntiRecoilEnabled")
createSectionHeader("📦 Хитбокс", 1)
local updateHitboxVisual = createFeatureRow("Хитбокс (расширение)", "Hitbox", function(v)
Settings.HitboxEnabled = v
if not v then clearAllHitboxes() end
end, false, 1, "HitboxEnabled")
createSlider("Размер хитбокса", 1, 20, Settings.HitboxSize, function(v)
Settings.HitboxSize = v
clearAllHitboxes()
end, 1, false, "HitboxSize")
createSectionHeader("⚡ Triggerbot / Kill Aura", 1)
local updateTriggerVisual   = createFeatureRow("Triggerbot + AutoFire", "Triggerbot", function(v) Settings.TriggerbotEnabled = v end, false, 1, "TriggerbotEnabled")
createSlider("Задержка Triggerbot", 0.01, 0.5, Settings.TriggerbotDelay, function(v) Settings.TriggerbotDelay = v end, 1, true, "TriggerbotDelay")
local updateKillAuraVisual  = createFeatureRow("Kill Aura (Быстрая)", "KillAura", function(v) Settings.KillAuraEnabled = v end, false, 1, "KillAuraEnabled")
createSlider("Радиус Kill Aura", 5, 100, Settings.KillAuraRange, function(v) Settings.KillAuraRange = v end, 1, false, "KillAuraRange")
local updateTeamCheckVisual = createFeatureRow("Team Check (не бить своих)", "TeamCheck", function(v) Settings.TeamCheckEnabled = v end, true, 1, "TeamCheckEnabled")
-- ===== ВКЛАДКА 2: 🏃 ДВИЖЕНИЕ =====
createSectionHeader("✈ Полёт", 2)
local updateFlyVisual = createFeatureRow("Fly + Noclip Pro", "Fly", toggleFly, false, 2, "FlyEnabled")
createSlider("Скорость Флая", 1, 5000, Settings.FlySpeed, function(v) Settings.FlySpeed = v end, 2, false, "FlySpeed")
createSectionHeader("👟 Скорость", 2)
local updateSpeedVisual = createFeatureRow("SpeedHack (Бег)", "Speed", onSpeedToggle, false, 2, "SpeedEnabled")
createSlider("Настройка SpeedHack", 16, 5000, Settings.SpeedValue, function(v) Settings.SpeedValue = v end, 2, false, "SpeedValue")
createSectionHeader("🦘 Прыжок", 2)
local updateJumpVisual    = createFeatureRow("Jump Boost (Прыжок)", "JumpBoost", onJumpToggle, false, 2, "JumpBoostEnabled")
local updateInfJumpVisual = createFeatureRow("Infinite Jump", "InfJump", function(v) Settings.InfJumpEnabled = v end, false, 2, "InfJumpEnabled")
createSlider("Настройка JumpPower", 50, 5000, Settings.JumpPowerValue, function(v) Settings.JumpPowerValue = v end, 2, false, "JumpPowerValue")
createSectionHeader("👻 Прочее движение", 2)
local updateNoclipVisual    = createFeatureRow("Noclip", "Noclip", function(v)
Settings.NoclipEnabled = v
applyNoclipState(isNoclipActive())
end, false, 2, "NoclipEnabled")
local updateInvisibleVisual = createFeatureRow("Physical Invisible (Инвиз)", "Invisible", updateInvisibleState, false, 2, "InvisibleEnabled")
createSlider("Скорость в Инвизе", 1, 5000, Settings.InvisibleSpeed, function(v) Settings.InvisibleSpeed = v end, 2, false, "InvisibleSpeed")
createSectionHeader("⚡ Выживание", 2)
local updateInfStaminaVisual = createFeatureRow("Infinite Stamina", "InfStamina", function(v)
Settings.InfStaminaEnabled = v
if v then startInfStamina() else stopInfStamina() end
end, false, 2, "InfStaminaEnabled")
local updateEmergencyJumpVisual = createFeatureRow("Emergency Jump (≤20 HP → парение)", "EmergJump", function(v)
Settings.EmergencyJumpEnabled = v
if not v then
emergencyTriggered = false
if emergencyBV and emergencyBV.Parent then emergencyBV:Destroy() end
emergencyBV = nil
end
end, false, 2, "EmergencyJumpEnabled")
createSlider("Скорость подъёма Emergency", 10, 200, Settings.EmergencyLiftSpeed, function(v) Settings.EmergencyLiftSpeed = v end, 2, false, "EmergencyLiftSpeed")
local updateAutoReloadVisual = createFeatureRow("AutoReload", "AutoReload", function(v) Settings.AutoReloadEnabled = v end, false, 2, "AutoReloadEnabled")
-- ===== ВКЛАДКА 3: 👁 ESP =====
createSectionHeader("👤 Игроки", 3)
local updateESPVisual = createFeatureRow("Premium ESP (Игроки)", "ESP", function(v) Settings.ESPEnabled = v; updateESPState() end, true, 3, "ESPEnabled")
createSectionHeader("🤖 НПС", 3)
local updateNPCESPVisual = createFeatureRow("ESP (НПС)", "NPCESP", toggleNPCESP, false, 3, "NPCESPEnabled")
createSectionHeader("🌟 Окружение", 3)
local updateBrightVisual  = createFeatureRow("FullBright (Яркость)", "Bright", toggleFullBright, false, 3, "BrightEnabled")
local updateFreecamVisual = createFeatureRow("Freecam (Свободная камера)", "Freecam", toggleFreecam, false, 3, "FreecamEnabled")
createSlider("Скорость Freecam", 1, 5000, Settings.FreecamSpeed, function(v) Settings.FreecamSpeed = v end, 3, false, "FreecamSpeed")
-- ===== ВКЛАДКА 4: 🎯 ТЕЛЕПОРТ =====
createSectionHeader("🚀 Телепорт к игроку", 4)
local tpFrame = Instance.new("Frame")
tpFrame.Size = UDim2.new(1, -10, 0, 42)
tpFrame.BackgroundColor3 = THEME.card
tpFrame.Parent = tab4
Instance.new("UICorner", tpFrame).CornerRadius = UDim.new(0, 8)
local tpLabel = Instance.new("TextLabel")
tpLabel.Size = UDim2.new(0.6, 0, 1, 0)
tpLabel.BackgroundTransparency = 1
tpLabel.Text = "  Цель: не выбрана"
tpLabel.TextColor3 = THEME.textDim
tpLabel.Font = Enum.Font.GothamSemibold
tpLabel.TextSize = 13
tpLabel.TextXAlignment = Enum.TextXAlignment.Left
tpLabel.Parent = tpFrame
local tpBtn = Instance.new("TextButton")
tpBtn.Size = UDim2.new(0.36, 0, 0.75, 0)
tpBtn.Position = UDim2.new(0.62, 0, 0.125, 0)
tpBtn.BackgroundColor3 = THEME.on
tpBtn.Text = "⚡ ТП"
tpBtn.TextColor3 = THEME.text
tpBtn.Font = Enum.Font.GothamBold
tpBtn.TextSize = 13
tpBtn.Parent = tpFrame
Instance.new("UICorner", tpBtn).CornerRadius = UDim.new(0, 6)
local openListBtn = Instance.new("TextButton")
openListBtn.Size = UDim2.new(1, -10, 0, 34)
openListBtn.BackgroundColor3 = THEME.panel
openListBtn.Text = "▼  Выбрать игрока из списка"
openListBtn.TextColor3 = THEME.accent2
openListBtn.Font = Enum.Font.GothamBold
openListBtn.TextSize = 13
openListBtn.Parent = tab4
Instance.new("UICorner", openListBtn).CornerRadius = UDim.new(0, 7)
local playerListFrame = Instance.new("Frame")
playerListFrame.Size = UDim2.new(1, -10, 0, 0)
playerListFrame.BackgroundColor3 = THEME.panel
playerListFrame.ClipsDescendants = true
playerListFrame.Parent = tab4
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
btn.BackgroundColor3 = THEME.card
btn.Text = "  " .. p.Name .. hpStr
btn.TextColor3 = THEME.text
btn.Font = Enum.Font.GothamSemibold
btn.TextSize = 13
btn.TextXAlignment = Enum.TextXAlignment.Left
btn.Parent = playerListFrame
Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
btn.MouseButton1Click:Connect(function()
selectedTarget = p
tpLabel.Text = "  Цель: " .. p.Name
tpLabel.TextColor3 = THEME.on
for _, c in ipairs(playerListFrame:GetChildren()) do
if c:IsA("TextButton") then c.BackgroundColor3 = THEME.card end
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
tpLabel.TextColor3 = THEME.textDim
end
if listOpen then refreshPlayerList() end
end)
-- ======================================================
-- [[ SAVE / LOAD + АВТОЗАГРУЗКА И АВТОСЕЙВ ]]
-- ======================================================
local SAVE_FILE = "premium_hub_v15_settings.json"
local SAVE_FIELDS = {
"AimbotTarget",
"FlySpeed", "InvisibleSpeed", "SpeedValue", "JumpPowerValue",
"FreecamSpeed", "FreecamSensitivity", "FreecamTargetFOV",
"NPCAimRadius", "NPCRadiusEnabled",
"HitboxSize",
"ESPEnabled", "BrightEnabled", "NPCESPEnabled",
"AntiRecoilEnabled",
"InfStaminaEnabled", "EmergencyJumpEnabled", "EmergencyLiftSpeed",
"TriggerbotEnabled", "TriggerbotDelay",
"KillAuraEnabled", "KillAuraRange",
"AutoReloadEnabled",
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
local function saveSettings(silent)
if not writefile then
if not silent then showNotification("Save: writefile недоступен", false) end
return
end
local lines = {"{"}
for _, key in ipairs(SAVE_FIELDS) do
local v = rawget(Settings, key)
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
if not silent then
if ok then
showNotification("Настройки сохранены", true)
else
showNotification("Ошибка сохранения: " .. tostring(err), false)
end
end
end
local function loadSettings(silent)
if not isfile or not readfile then
if not silent then showNotification("Load: readfile недоступен", false) end
return
end
if not isfile(SAVE_FILE) then
if not silent then showNotification("Файл настроек не найден", false) end
return
end
local ok, data = pcall(function()
return readfile(SAVE_FILE)
end)
if not ok or not data then
if not silent then showNotification("Ошибка чтения файла", false) end
return
end
local function parseJSON(str)
str = str:gsub("%s+", "")
local result = {}
for key, val in str:gmatch('"([^"]+)":([^,}]+)') do
if val == "true" then
rawset(result, key, true)
elseif val == "false" then
rawset(result, key, false)
elseif tonumber(val) then
rawset(result, key, tonumber(val))
elseif val:sub(1,1) == '"' and val:sub(-1) == '"' then
rawset(result, key, val:sub(2, -2))
end
end
return result
end
local parsed = parseJSON(data)
for _, key in ipairs(SAVE_FIELDS) do
local pVal = rawget(parsed, key)
if pVal ~= nil then
rawset(Settings, key, pVal)
local upd = rawget(visualUpdaters, key)
if upd then upd(pVal) end
local sUpd = rawget(sliderUpdaters, key)
if sUpd then sUpd(pVal) end
end
end
TargetBtn.Text = (Settings.AimbotTarget == "Head") and "  Цель Аимбота: ГОЛОВА" or "  Цель Аимбота: ТЕЛО"
if Settings.NPCRadiusEnabled then
RadiusBtn.Text = "  Радиус аимбота НПС: ВКЛ"; RadiusBtn.TextColor3 = THEME.on
else
RadiusBtn.Text = "  Радиус аимбота НПС: ВЫКЛ (весь экран)"; RadiusBtn.TextColor3 = THEME.off
end
updateESPState()
toggleNPCESP(Settings.NPCESPEnabled)
toggleFullBright(Settings.BrightEnabled)
if Settings.InfStaminaEnabled then startInfStamina() else stopInfStamina() end
if Settings.AntiRecoilEnabled then startAntiRecoil() else stopAntiRecoil() end
local bindsBlock = data:match('"Binds"%s*:%s*{(.-)}')
if bindsBlock then
for name, keyName in bindsBlock:gmatch('"([^"]+)"%s*:%s*"([^"]+)"') do
local okKey, keyCode = pcall(function() return Enum.KeyCode[keyName] end)
if okKey and keyCode then
rawset(Binds, name, keyCode)
local bBtn = rawget(bindButtons, name)
if bBtn then
local display = (keyCode == Enum.KeyCode.Unknown) and "Нет" or keyCode.Name
bBtn.Text = "Бинд: " .. display
end
end
end
end
if not silent then showNotification("Настройки загружены", true) end
end
-- ===== ВКЛАДКА 5: ⚙ ПРОЧЕЕ =====
createSectionHeader("💾 Настройки", 5)
local saveRow = Instance.new("Frame")
saveRow.Size = UDim2.new(1, -10, 0, 40)
saveRow.BackgroundColor3 = THEME.card
saveRow.Parent = tab5
Instance.new("UICorner", saveRow).CornerRadius = UDim.new(0, 8)
local saveBtn = Instance.new("TextButton")
saveBtn.Size = UDim2.new(0.48, 0, 0.7, 0)
saveBtn.Position = UDim2.new(0.01, 0, 0.15, 0)
saveBtn.BackgroundColor3 = THEME.on
saveBtn.Text = "💾 Сохранить"
saveBtn.TextColor3 = THEME.text
saveBtn.Font = Enum.Font.GothamBold
saveBtn.TextSize = 13
saveBtn.Parent = saveRow
Instance.new("UICorner", saveBtn).CornerRadius = UDim.new(0, 6)
local loadBtn = Instance.new("TextButton")
loadBtn.Size = UDim2.new(0.48, 0, 0.7, 0)
loadBtn.Position = UDim2.new(0.51, 0, 0.15, 0)
loadBtn.BackgroundColor3 = THEME.accent2
loadBtn.Text = "📂 Загрузить"
loadBtn.TextColor3 = THEME.text
loadBtn.Font = Enum.Font.GothamBold
loadBtn.TextSize = 13
loadBtn.Parent = saveRow
Instance.new("UICorner", loadBtn).CornerRadius = UDim.new(0, 6)
saveBtn.MouseButton1Click:Connect(function() saveSettings(false) end)
loadBtn.MouseButton1Click:Connect(function() loadSettings(false) end)
createSectionHeader("ℹ Информация", 5)
local infoLabel = Instance.new("TextLabel")
infoLabel.Size = UDim2.new(1, -10, 0, 80)
infoLabel.BackgroundColor3 = THEME.panel
infoLabel.Text = "  PREMIUM HUB V15.1 (Auto-Load & Auto-Save)\n  Pure No Recoil | Blackout Stamina & AutoReload | Fast KillAura\n  Все бинды (Backspace/Delete = очистить) | Insert = скрыть меню"
infoLabel.TextColor3 = THEME.textDim
infoLabel.Font = Enum.Font.Gotham
infoLabel.TextSize = 12
infoLabel.TextXAlignment = Enum.TextXAlignment.Left
infoLabel.TextWrapped = true
infoLabel.Parent = tab5
Instance.new("UICorner", infoLabel).CornerRadius = UDim.new(0, 7)
-- ======================================================
-- [[ ОБРАБОТЧИК КЛАВИАТУРЫ ]]
-- ======================================================
UserInputService.InputBegan:Connect(function(input, processed)
if bindingAction then
if input.KeyCode == Enum.KeyCode.Backspace or input.KeyCode == Enum.KeyCode.Delete then
rawset(Binds, bindingAction, Enum.KeyCode.Unknown)
if activeBindButton then activeBindButton.Text = "Бинд: Нет" end
elseif input.KeyCode ~= Enum.KeyCode.Unknown then
rawset(Binds, bindingAction, input.KeyCode)
if activeBindButton then activeBindButton.Text = "Бинд: " .. input.KeyCode.Name end
end
bindingAction = nil; activeBindButton = nil
saveSettings(true)
return
end
if input.KeyCode == Binds.Invisible and Binds.Invisible ~= Enum.KeyCode.Unknown then
local newState = not Settings.InvisibleEnabled
updateInvisibleState(newState); updateInvisibleVisual(newState)
showNotification("Инвиз", newState)
return
end
if input.KeyCode == Binds.Menu and Binds.Menu ~= Enum.KeyCode.Unknown then
MainFrame.Visible = not MainFrame.Visible
if not MainFrame.Visible and listOpen then
listOpen = false
playerListFrame.Size = UDim2.new(1, -10, 0, 0)
openListBtn.Text = "▼  Выбрать игрока из списка"
end
return
end
if processed or input.KeyCode == Enum.KeyCode.Unknown then return end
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
if Settings.AntiRecoilEnabled then startAntiRecoil() else stopAntiRecoil() end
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
elseif input.KeyCode == Binds.AutoReload then
Settings.AutoReloadEnabled = not Settings.AutoReloadEnabled
updateAutoReloadVisual(Settings.AutoReloadEnabled)
showNotification("AutoReload", Settings.AutoReloadEnabled)
elseif input.KeyCode == Binds.InfStamina then
local newVal = not Settings.InfStaminaEnabled
if newVal then startInfStamina() else stopInfStamina() end
updateInfStaminaVisual(newVal)
showNotification("Infinite Stamina", newVal)
elseif input.KeyCode == Binds.Hitbox then
Settings.HitboxEnabled = not Settings.HitboxEnabled
if not Settings.HitboxEnabled then clearAllHitboxes() end
updateHitboxVisual(Settings.HitboxEnabled)
showNotification("Хитбокс", Settings.HitboxEnabled)
elseif input.KeyCode == Binds.TeamCheck then
Settings.TeamCheckEnabled = not Settings.TeamCheckEnabled
updateTeamCheckVisual(Settings.TeamCheckEnabled)
showNotification("Team Check", Settings.TeamCheckEnabled)
elseif input.KeyCode == Binds.EmergJump then
Settings.EmergencyJumpEnabled = not Settings.EmergencyJumpEnabled
if not Settings.EmergencyJumpEnabled then
emergencyTriggered = false
if emergencyBV and emergencyBV.Parent then emergencyBV:Destroy() end
emergencyBV = nil
end
updateEmergencyJumpVisual(Settings.EmergencyJumpEnabled)
showNotification("Emergency Jump", Settings.EmergencyJumpEnabled)
end
end)
-- ======================================================
-- [[ ЗАПУСК АВТОЗАГРУЗКИ И АВТОСЕЙВА ]]
-- ======================================================
task.spawn(function()
task.wait(0.3)
loadSettings(true)
while ScreenGui and ScreenGui.Parent do
task.wait(10)
saveSettings(true)
end
end)
