-- SigmaHub v1.0 by Claude
-- LocalScript - wklej do LocalScript w StarterPlayerScripts
-- INSERT = pokaż/ukryj GUI

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Camera = workspace.CurrentCamera
local LocalPlayer = Players.LocalPlayer

-- =====================
--   KEY SYSTEM (jnkie SDK)
-- =====================
-- Załaduj oficjalne SDK jnkie
local Junkie = loadstring(game:HttpGet("https://jnkie.com/sdk/library.lua"))()
Junkie.service    = "Roblox"  -- Services -> nazwa z dashboardu jnkie
Junkie.identifier = tostring(Players.LocalPlayer.UserId)
Junkie.provider   = "Mixed"

local keyGui = Instance.new("ScreenGui")
keyGui.Name = "SigmaKeySystem"
keyGui.ResetOnSpawn = false
keyGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
keyGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- Blur tła
local blur = Instance.new("BlurEffect")
blur.Size = 24
blur.Parent = game:GetService("Lighting")

-- Ciemne tło
local overlay = Instance.new("Frame")
overlay.Size = UDim2.new(1,0,1,0)
overlay.BackgroundColor3 = Color3.fromRGB(0,0,0)
overlay.BackgroundTransparency = 0.45
overlay.BorderSizePixel = 0
overlay.ZIndex = 5
overlay.Parent = keyGui

-- Główna ramka
local keyFrame = Instance.new("Frame")
keyFrame.Size = UDim2.new(0,340,0,280)
keyFrame.Position = UDim2.new(0.5,-170,0.5,-140)
keyFrame.BackgroundColor3 = Color3.fromRGB(10,10,18)
keyFrame.BorderSizePixel = 0
keyFrame.ZIndex = 6
keyFrame.Parent = keyGui
Instance.new("UICorner",keyFrame).CornerRadius = UDim.new(0,14)
local kborder = Instance.new("UIStroke",keyFrame)
kborder.Color = Color3.fromRGB(200,40,40); kborder.Thickness = 2

-- Tytuł
local kTitle = Instance.new("TextLabel")
kTitle.Size = UDim2.new(1,0,0,50)
kTitle.Position = UDim2.new(0,0,0,0)
kTitle.BackgroundTransparency = 1
kTitle.Text = "🔑  SigmaHub  Key System"
kTitle.TextColor3 = Color3.fromRGB(220,50,50)
kTitle.TextSize = 17; kTitle.Font = Enum.Font.GothamBold
kTitle.ZIndex = 7; kTitle.Parent = keyFrame

-- Linia pod tytułem
local kLine = Instance.new("Frame")
kLine.Size = UDim2.new(1,-30,0,1)
kLine.Position = UDim2.new(0,15,0,50)
kLine.BackgroundColor3 = Color3.fromRGB(200,40,40)
kLine.BorderSizePixel = 0; kLine.ZIndex = 7
kLine.Parent = keyFrame

-- Opis
local kDesc = Instance.new("TextLabel")
kDesc.Size = UDim2.new(1,-30,0,30)
kDesc.Position = UDim2.new(0,15,0,58)
kDesc.BackgroundTransparency = 1
kDesc.Text = "Wpisz klucz aby uzyskać dostęp do SigmaHub"
kDesc.TextColor3 = Color3.fromRGB(160,160,200)
kDesc.TextSize = 12; kDesc.Font = Enum.Font.Gotham
kDesc.TextWrapped = true; kDesc.ZIndex = 7
kDesc.Parent = keyFrame

-- Box na klucz
local keyBox = Instance.new("Frame")
keyBox.Size = UDim2.new(1,-30,0,42)
keyBox.Position = UDim2.new(0,15,0,100)
keyBox.BackgroundColor3 = Color3.fromRGB(18,18,32)
keyBox.BorderSizePixel = 0; keyBox.ZIndex = 7
keyBox.Parent = keyFrame
Instance.new("UICorner",keyBox).CornerRadius = UDim.new(0,8)
local kboxStroke = Instance.new("UIStroke",keyBox)
kboxStroke.Color = Color3.fromRGB(60,60,100); kboxStroke.Thickness = 1.5

local keyInput = Instance.new("TextBox")
keyInput.Size = UDim2.new(1,-16,1,0)
keyInput.Position = UDim2.new(0,8,0,0)
keyInput.BackgroundTransparency = 1
keyInput.PlaceholderText = "Wpisz klucz tutaj..."
keyInput.PlaceholderColor3 = Color3.fromRGB(80,80,120)
keyInput.Text = ""
keyInput.TextColor3 = Color3.fromRGB(220,225,255)
keyInput.TextSize = 14; keyInput.Font = Enum.Font.Gotham
keyInput.ClearTextOnFocus = false
keyInput.ZIndex = 8; keyInput.Parent = keyBox

-- Status label
local statusLbl = Instance.new("TextLabel")
statusLbl.Size = UDim2.new(1,-30,0,20)
statusLbl.Position = UDim2.new(0,15,0,148)
statusLbl.BackgroundTransparency = 1
statusLbl.Text = ""
statusLbl.TextColor3 = Color3.fromRGB(255,80,80)
statusLbl.TextSize = 12; statusLbl.Font = Enum.Font.Gotham
statusLbl.ZIndex = 7; statusLbl.Parent = keyFrame

-- Przycisk Verify
local verifyBtn = Instance.new("TextButton")
verifyBtn.Size = UDim2.new(0,130,0,38)
verifyBtn.Position = UDim2.new(0,15,0,175)
verifyBtn.BackgroundColor3 = Color3.fromRGB(180,35,35)
verifyBtn.Text = "✔  Verify Key"
verifyBtn.TextColor3 = Color3.new(1,1,1)
verifyBtn.TextSize = 14; verifyBtn.Font = Enum.Font.GothamBold
verifyBtn.BorderSizePixel = 0; verifyBtn.ZIndex = 7
verifyBtn.Parent = keyFrame
Instance.new("UICorner",verifyBtn).CornerRadius = UDim.new(0,8)

-- Przycisk Get Key
local getKeyBtn = Instance.new("TextButton")
getKeyBtn.Size = UDim2.new(0,130,0,38)
getKeyBtn.Position = UDim2.new(1,-145,0,175)
getKeyBtn.BackgroundColor3 = Color3.fromRGB(30,30,55)
getKeyBtn.Text = "🔗  Get Key"
getKeyBtn.TextColor3 = Color3.fromRGB(160,170,255)
getKeyBtn.TextSize = 14; getKeyBtn.Font = Enum.Font.GothamBold
getKeyBtn.BorderSizePixel = 0; getKeyBtn.ZIndex = 7
getKeyBtn.Parent = keyFrame
Instance.new("UIStroke",getKeyBtn).Color = Color3.fromRGB(80,80,160)
Instance.new("UICorner",getKeyBtn).CornerRadius = UDim.new(0,8)

-- Przycisk Discord (Join Discord)
local discordBtn = Instance.new("TextButton")
discordBtn.Size = UDim2.new(1,-30,0,38)
discordBtn.Position = UDim2.new(0,15,0,223)
discordBtn.BackgroundColor3 = Color3.fromRGB(88,101,242)
discordBtn.Text = "💬  Join Discord"
discordBtn.TextColor3 = Color3.new(1,1,1)
discordBtn.TextSize = 14; discordBtn.Font = Enum.Font.GothamBold
discordBtn.BorderSizePixel = 0; discordBtn.ZIndex = 7
discordBtn.Parent = keyFrame
Instance.new("UICorner",discordBtn).CornerRadius = UDim.new(0,8)

-- Logika przycisków
local function unlockHub()
    -- Animacja zamknięcia key GUI
    TweenService:Create(keyFrame, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
        Size = UDim2.new(0,0,0,0),
        Position = UDim2.new(0.5,0,0.5,0)
    }):Play()
    task.wait(0.35)
    blur:Destroy()
    keyGui:Destroy()
end

local function shakeFrame()
    local origPos = keyFrame.Position
    for i = 1, 5 do
        TweenService:Create(keyFrame, TweenInfo.new(0.04), {
            Position = origPos + UDim2.new(0, i%2==0 and 8 or -8, 0, 0)
        }):Play()
        task.wait(0.05)
    end
    keyFrame.Position = origPos
end

verifyBtn.MouseButton1Click:Connect(function()
    local entered = keyInput.Text
    if entered == "" then
        statusLbl.Text = "✖ Wpisz klucz!"
        statusLbl.TextColor3 = Color3.fromRGB(255,60,60)
        shakeFrame()
        return
    end

    -- Weryfikacja przez oficjalne jnkie SDK
    statusLbl.Text = "⏳ Weryfikowanie..."
    statusLbl.TextColor3 = Color3.fromRGB(200,200,100)
    verifyBtn.Text = "..."
    verifyBtn.Active = false

    local success, result = pcall(function()
        return Junkie.check_key(entered)
    end)

    verifyBtn.Text = "✔  Verify Key"
    verifyBtn.Active = true

    if success and result and result.valid then
        statusLbl.Text = "✔ Klucz poprawny! Ładowanie..."
        statusLbl.TextColor3 = Color3.fromRGB(80,255,80)
        kboxStroke.Color = Color3.fromRGB(80,220,80)
        task.wait(0.9)
        unlockHub()
    else
        local errMsg = (success and result and result.message) or "Błąd połączenia"
        if errMsg:lower():find("expir") then
            statusLbl.Text = "✖ Klucz wygasł!"
        elseif errMsg:lower():find("hwid") then
            statusLbl.Text = "✖ Błąd HWID (inny komputer)!"
        elseif errMsg:lower():find("used") then
            statusLbl.Text = "✖ Klucz już użyty!"
        else
            statusLbl.Text = "✖ Nieprawidłowy klucz!"
        end
        statusLbl.TextColor3 = Color3.fromRGB(255,60,60)
        kboxStroke.Color = Color3.fromRGB(220,50,50)
        shakeFrame()
        task.wait(2.5)
        statusLbl.Text = ""
        kboxStroke.Color = Color3.fromRGB(60,60,100)
    end
end)

getKeyBtn.MouseButton1Click:Connect(function()
    -- Pobierz link z jnkie SDK
    statusLbl.Text = "⏳ Pobieranie linku..."
    statusLbl.TextColor3 = Color3.fromRGB(160,170,255)
    local ok, link = pcall(function()
        return Junkie.get_key_link()
    end)
    if ok and link then
        pcall(function() setclipboard(link) end)
        statusLbl.Text = "📋 Link skopiowany do schowka!"
        statusLbl.TextColor3 = Color3.fromRGB(120,200,255)
    else
        statusLbl.Text = "✖ Nie można pobrać linku, spróbuj za chwilę"
        statusLbl.TextColor3 = Color3.fromRGB(255,100,60)
    end
    task.wait(3.5)
    if statusLbl then statusLbl.Text = "" end
end)

discordBtn.MouseButton1Click:Connect(function()
    pcall(function() setclipboard("https://discord.gg/bzA9UscZFz") end)
    statusLbl.Text = "🔗 Link skopiowany! discord.gg/bzA9UscZFz"
    statusLbl.TextColor3 = Color3.fromRGB(88,101,242)
    task.wait(3)
    if statusLbl then statusLbl.Text = "" end
end)

-- Zablokuj dostęp dopóki nie wpiszą klucza
-- (cały dalszy kod skryptu uruchamia się po unlockHub)
-- Czekaj aż keyGui zostanie zniszczone
repeat task.wait(0.1) until not keyGui.Parent

-- =====================
--   KONIEC KEY SYSTEM
-- =====================


-- =====================
--   USTAWIENIA
-- =====================
local settings = {
    speed = false,       speedValue = 50,
    jump = false,        jumpValue = 100,
    infiniteJump = false,
    fly = false,         flySpeed = 60,
    noclip = false,
    darkSky = false,
    fullbright = false,
    fov = false,         fovValue = 90,
    esp = false,
    espHP = false,
    espNames = false,
}

local originalWalkSpeed  = 16
local originalJumpPower  = 50
local originalAmbient    = Lighting.Ambient
local originalBrightness = Lighting.Brightness
local originalOutdoor    = Lighting.OutdoorAmbient
local originalClockTime  = Lighting.ClockTime

local espObjects  = {}
local espHPObjs   = {}
local espNameObjs = {}
local flyConn, noclipConn, ijConn

-- =====================
--   GUI SETUP
-- =====================
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SigmaHub"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- ── HUD (FPS + XYZ) ──
local hudFrame = Instance.new("Frame")
hudFrame.Size = UDim2.new(0, 185, 0, 52)
hudFrame.Position = UDim2.new(1, -195, 0, 10)
hudFrame.BackgroundColor3 = Color3.fromRGB(8, 8, 18)
hudFrame.BackgroundTransparency = 0.25
hudFrame.BorderSizePixel = 0
hudFrame.Parent = screenGui
Instance.new("UICorner", hudFrame).CornerRadius = UDim.new(0, 8)
local hs = Instance.new("UIStroke", hudFrame)
hs.Color = Color3.fromRGB(80, 120, 255); hs.Thickness = 1

local fpsLabel = Instance.new("TextLabel")
fpsLabel.Size = UDim2.new(1, -10, 0, 24)
fpsLabel.Position = UDim2.new(0, 8, 0, 2)
fpsLabel.BackgroundTransparency = 1
fpsLabel.Text = "FPS: --"
fpsLabel.TextColor3 = Color3.fromRGB(80, 255, 80)
fpsLabel.TextSize = 14; fpsLabel.Font = Enum.Font.GothamBold
fpsLabel.TextXAlignment = Enum.TextXAlignment.Left
fpsLabel.Parent = hudFrame

local xyzLabel = Instance.new("TextLabel")
xyzLabel.Size = UDim2.new(1, -10, 0, 18)
xyzLabel.Position = UDim2.new(0, 8, 0, 28)
xyzLabel.BackgroundTransparency = 1
xyzLabel.Text = "XYZ: 0, 0, 0"
xyzLabel.TextColor3 = Color3.fromRGB(170, 180, 255)
xyzLabel.TextSize = 11; xyzLabel.Font = Enum.Font.Gotham
xyzLabel.TextXAlignment = Enum.TextXAlignment.Left
xyzLabel.Parent = hudFrame

-- FPS + XYZ update
local fpsTable = {}
RunService.RenderStepped:Connect(function(dt)
    table.insert(fpsTable, dt)
    if #fpsTable > 40 then table.remove(fpsTable, 1) end
    local avg = 0
    for _, v in ipairs(fpsTable) do avg = avg + v end
    avg = avg / #fpsTable
    local fps = math.floor(1 / avg)
    fpsLabel.Text = "FPS: " .. fps
    fpsLabel.TextColor3 = fps >= 55 and Color3.fromRGB(80,255,80)
        or fps >= 30 and Color3.fromRGB(255,200,0)
        or Color3.fromRGB(255,60,60)

    local char = LocalPlayer.Character
    if char then
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if hrp then
            local p = hrp.Position
            xyzLabel.Text = string.format("XYZ: %d, %d, %d", p.X, p.Y, p.Z)
        end
    end
end)

-- ── GŁÓWNE OKNO ──
local PANEL_H = 820

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 292, 0, PANEL_H)
mainFrame.Position = UDim2.new(0, 16, 0.5, -PANEL_H/2)
mainFrame.BackgroundColor3 = Color3.fromRGB(9, 9, 17)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Parent = screenGui
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 12)
local mb = Instance.new("UIStroke", mainFrame)
mb.Color = Color3.fromRGB(80, 120, 255); mb.Thickness = 1.5

-- Title bar
local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 46)
titleBar.BackgroundColor3 = Color3.fromRGB(16, 16, 32)
titleBar.BorderSizePixel = 0
titleBar.Parent = mainFrame
Instance.new("UICorner", titleBar).CornerRadius = UDim.new(0, 12)
local tf = Instance.new("Frame")
tf.Size = UDim2.new(1,0,0.5,0); tf.Position = UDim2.new(0,0,0.5,0)
tf.BackgroundColor3 = Color3.fromRGB(16,16,32); tf.BorderSizePixel = 0
tf.Parent = titleBar

local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1,-90,1,0)
titleLabel.Position = UDim2.new(0,14,0,0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "🎮  SigmaHub  v2.0"
titleLabel.TextColor3 = Color3.fromRGB(140,170,255)
titleLabel.TextSize = 15; titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.Parent = titleBar

local function makeBtn(x, col, txt)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0,28,0,28)
    b.Position = UDim2.new(1,x,0.5,-14)
    b.BackgroundColor3 = col
    b.Text = txt; b.TextColor3 = Color3.new(1,1,1)
    b.TextSize = 12; b.Font = Enum.Font.GothamBold
    b.BorderSizePixel = 0; b.Parent = titleBar
    Instance.new("UICorner",b).CornerRadius = UDim.new(0,6)
    return b
end

local closeBtn = makeBtn(-36, Color3.fromRGB(200,55,55), "✕")
closeBtn.MouseButton1Click:Connect(function() screenGui:Destroy() end)

local minimized = false
local minBtn = makeBtn(-70, Color3.fromRGB(45,45,85), "—")

-- Scrolling content
local scrollFrame = Instance.new("ScrollingFrame")
scrollFrame.Size = UDim2.new(1,0,1,-50)
scrollFrame.Position = UDim2.new(0,0,0,50)
scrollFrame.BackgroundTransparency = 1
scrollFrame.BorderSizePixel = 0
scrollFrame.ScrollBarThickness = 3
scrollFrame.ScrollBarImageColor3 = Color3.fromRGB(80,120,255)
scrollFrame.CanvasSize = UDim2.new(0,0,0,800)
scrollFrame.Parent = mainFrame

minBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    scrollFrame.Visible = not minimized
    mainFrame.Size = minimized and UDim2.new(0,292,0,50) or UDim2.new(0,292,0,PANEL_H)
end)

-- ── HELPERS ──
local function makeSection(y, txt)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1,-30,0,18)
    lbl.Position = UDim2.new(0,15,0,y)
    lbl.BackgroundTransparency = 1
    lbl.Text = txt
    lbl.TextColor3 = Color3.fromRGB(80,120,255)
    lbl.TextSize = 11; lbl.Font = Enum.Font.GothamBold
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = scrollFrame
end

local function createToggle(yPos, labelText, key, onEnable, onDisable)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(1,-28,0,42)
    row.Position = UDim2.new(0,14,0,yPos)
    row.BackgroundColor3 = Color3.fromRGB(18,18,32)
    row.BorderSizePixel = 0; row.Parent = scrollFrame
    Instance.new("UICorner",row).CornerRadius = UDim.new(0,8)

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1,-68,1,0)
    lbl.Position = UDim2.new(0,12,0,0)
    lbl.BackgroundTransparency = 1
    lbl.Text = labelText
    lbl.TextColor3 = Color3.fromRGB(210,220,255)
    lbl.TextSize = 13; lbl.Font = Enum.Font.Gotham
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = row

    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(0,46,0,24)
    bg.Position = UDim2.new(1,-54,0.5,-12)
    bg.BackgroundColor3 = Color3.fromRGB(40,40,70)
    bg.BorderSizePixel = 0; bg.Parent = row
    Instance.new("UICorner",bg).CornerRadius = UDim.new(1,0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0,18,0,18)
    knob.Position = UDim2.new(0,3,0.5,-9)
    knob.BackgroundColor3 = Color3.fromRGB(130,130,165)
    knob.BorderSizePixel = 0; knob.Parent = bg
    Instance.new("UICorner",knob).CornerRadius = UDim.new(1,0)

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1,0,1,0)
    btn.BackgroundTransparency = 1; btn.Text = ""
    btn.Parent = bg

    local function setV(on)
        TweenService:Create(bg, TweenInfo.new(0.13), {
            BackgroundColor3 = on and Color3.fromRGB(75,115,255) or Color3.fromRGB(40,40,70)
        }):Play()
        TweenService:Create(knob, TweenInfo.new(0.13), {
            Position = on and UDim2.new(1,-21,0.5,-9) or UDim2.new(0,3,0.5,-9),
            BackgroundColor3 = on and Color3.new(1,1,1) or Color3.fromRGB(130,130,165)
        }):Play()
    end

    btn.MouseButton1Click:Connect(function()
        settings[key] = not settings[key]
        setV(settings[key])
        if settings[key] then onEnable() else onDisable() end
    end)
end

local function createSlider(yPos, labelPrefix, key, minV, maxV, fillColor)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1,-28,0,15)
    lbl.Position = UDim2.new(0,14,0,yPos)
    lbl.BackgroundTransparency = 1
    lbl.Text = labelPrefix .. settings[key]
    lbl.TextColor3 = Color3.fromRGB(120,135,185)
    lbl.TextSize = 11; lbl.Font = Enum.Font.Gotham
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = scrollFrame

    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(1,-28,0,7)
    bg.Position = UDim2.new(0,14,0,yPos+17)
    bg.BackgroundColor3 = Color3.fromRGB(32,32,56)
    bg.BorderSizePixel = 0; bg.Parent = scrollFrame
    Instance.new("UICorner",bg).CornerRadius = UDim.new(1,0)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new((settings[key]-minV)/(maxV-minV),0,1,0)
    fill.BackgroundColor3 = fillColor
    fill.BorderSizePixel = 0; fill.Parent = bg
    Instance.new("UICorner",fill).CornerRadius = UDim.new(1,0)

    local hitbox = Instance.new("TextButton")
    hitbox.Size = UDim2.new(1,0,0,24)
    hitbox.Position = UDim2.new(0,0,0.5,-12)
    hitbox.BackgroundTransparency = 1; hitbox.Text = ""
    hitbox.Parent = bg

    hitbox.MouseButton1Down:Connect(function()
        local c2
        c2 = RunService.RenderStepped:Connect(function()
            local mouse = LocalPlayer:GetMouse()
            local rel = math.clamp((mouse.X - bg.AbsolutePosition.X) / bg.AbsoluteSize.X, 0, 1)
            settings[key] = math.floor(minV + rel*(maxV-minV))
            fill.Size = UDim2.new(rel,0,1,0)
            lbl.Text = labelPrefix .. settings[key]
            if not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
                c2:Disconnect()
            end
        end)
    end)
end

-- =====================
--   LOGIKA MODÓW
-- =====================

local function enableSpeed()
    local c=LocalPlayer.Character; if not c then return end
    local h=c:FindFirstChild("Humanoid"); if h then h.WalkSpeed=settings.speedValue end
end
local function disableSpeed()
    local c=LocalPlayer.Character; if not c then return end
    local h=c:FindFirstChild("Humanoid"); if h then h.WalkSpeed=originalWalkSpeed end
end

local function enableJump()
    local c=LocalPlayer.Character; if not c then return end
    local h=c:FindFirstChild("Humanoid"); if h then h.JumpPower=settings.jumpValue end
end
local function disableJump()
    local c=LocalPlayer.Character; if not c then return end
    local h=c:FindFirstChild("Humanoid"); if h then h.JumpPower=originalJumpPower end
end

local function enableInfJump()
    ijConn = UserInputService.JumpRequest:Connect(function()
        local c=LocalPlayer.Character; if not c then return end
        local h=c:FindFirstChild("Humanoid")
        if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end
    end)
end
local function disableInfJump()
    if ijConn then ijConn:Disconnect(); ijConn=nil end
end

local starSky = nil

local function enableDarkSky()
    -- ClockTime ~22 = późny wieczór, niebo WIDOCZNE (granatowe) ale ciemne
    Lighting.ClockTime      = 22
    Lighting.Brightness     = 0.3
    Lighting.Ambient        = Color3.fromRGB(15, 8, 40)
    Lighting.OutdoorAmbient = Color3.fromRGB(25, 12, 65)
    Lighting.FogEnd         = 100000
    Lighting.FogColor       = Color3.fromRGB(8, 3, 25)

    -- Usuń stary Sky
    local oldSky = Lighting:FindFirstChildOfClass("Sky")
    if oldSky then oldSky:Destroy() end

    -- Sky z dużą ilością gwiazd
    starSky = Instance.new("Sky")
    starSky.StarCount = 5000
    starSky.Parent    = Lighting

    -- Atmosphere: gęsta fioletowo-granatowa jak Droga Mleczna
    local oldAtm = Lighting:FindFirstChildOfClass("Atmosphere")
    if oldAtm then oldAtm:Destroy() end
    local atm = Instance.new("Atmosphere")
    atm.Name    = "SigmaAtmosphere"
    atm.Density = 0.35          -- lekkie zamglenie horyzontu
    atm.Offset  = 0.1
    atm.Color   = Color3.fromRGB(60, 20, 130)   -- głęboki fiolet
    atm.Decay   = Color3.fromRGB(20, 8, 60)
    atm.Glare   = 0.1
    atm.Haze    = 1.5           -- delikatna mgła jak na zdjęciu
    atm.Parent  = Lighting

    -- ColorCorrection: fioletowy tint + kontrast jak na fotografii
    local oldCC = Lighting:FindFirstChild("SigmaCC")
    if oldCC then oldCC:Destroy() end
    local cc = Instance.new("ColorCorrectionEffect")
    cc.Name       = "SigmaCC"
    cc.Brightness = 0.0
    cc.Contrast   = 0.45
    cc.Saturation = 1.2
    cc.TintColor  = Color3.fromRGB(120, 85, 230)  -- fioletowo-niebieski tint
    cc.Parent     = Lighting

    -- BloomEffect: poświata gwiazd
    local oldBloom = Lighting:FindFirstChild("SigmaBloom")
    if oldBloom then oldBloom:Destroy() end
    local bloom = Instance.new("BloomEffect")
    bloom.Name      = "SigmaBloom"
    bloom.Intensity = 0.4
    bloom.Size      = 24
    bloom.Threshold = 0.85
    bloom.Parent    = Lighting
end

local function disableDarkSky()
    Lighting.Ambient        = originalAmbient
    Lighting.OutdoorAmbient = originalOutdoor
    Lighting.Brightness     = originalBrightness
    Lighting.ClockTime      = originalClockTime
    if starSky then starSky:Destroy(); starSky = nil end
    local atm = Lighting:FindFirstChild("SigmaAtmosphere")
    if atm then atm:Destroy() end
    local cc = Lighting:FindFirstChild("SigmaCC")
    if cc then cc:Destroy() end
    local bloom = Lighting:FindFirstChild("SigmaBloom")
    if bloom then bloom:Destroy() end
end

local function enableFullbright()
    Lighting.Ambient=Color3.fromRGB(255,255,255)
    Lighting.OutdoorAmbient=Color3.fromRGB(255,255,255)
    Lighting.Brightness=2
end
local function disableFullbright()
    if not settings.darkSky then
        Lighting.Ambient=originalAmbient
        Lighting.OutdoorAmbient=originalOutdoor
        Lighting.Brightness=originalBrightness
    end
end

local function applyFOV() Camera.FieldOfView=settings.fovValue end
local function disableFOV() Camera.FieldOfView=70 end

local function enableNoclip()
    noclipConn = RunService.Stepped:Connect(function()
        local c=LocalPlayer.Character; if not c then return end
        for _,p in ipairs(c:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide=false end
        end
    end)
end
local function disableNoclip()
    if noclipConn then noclipConn:Disconnect(); noclipConn=nil end
    local c=LocalPlayer.Character; if not c then return end
    for _,p in ipairs(c:GetDescendants()) do
        if p:IsA("BasePart") then p.CanCollide=true end
    end
end

local function enableFly()
    local c=LocalPlayer.Character; if not c then return end
    local hrp=c:FindFirstChild("HumanoidRootPart")
    local hum=c:FindFirstChild("Humanoid")
    if not hrp or not hum then return end
    hum.PlatformStand=true

    local bg2=Instance.new("BodyGyro")
    bg2.MaxTorque=Vector3.new(9e9,9e9,9e9); bg2.P=9e4; bg2.Parent=hrp

    local bv=Instance.new("BodyVelocity")
    bv.Velocity=Vector3.zero; bv.MaxForce=Vector3.new(9e9,9e9,9e9); bv.Parent=hrp

    flyConn=RunService.RenderStepped:Connect(function()
        if not settings.fly then return end
        local dir=Vector3.zero
        local cf=Camera.CFrame
        if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir=dir+cf.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir=dir-cf.LookVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir=dir-cf.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir=dir+cf.RightVector end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir=dir+Vector3.new(0,1,0) end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then dir=dir-Vector3.new(0,1,0) end
        bv.Velocity=dir.Magnitude>0 and dir.Unit*settings.flySpeed or Vector3.zero
        bg2.CFrame=cf
    end)
end
local function disableFly()
    if flyConn then flyConn:Disconnect(); flyConn=nil end
    local c=LocalPlayer.Character; if not c then return end
    local hrp=c:FindFirstChild("HumanoidRootPart")
    local hum=c:FindFirstChild("Humanoid")
    if hrp then
        local x=hrp:FindFirstChildOfClass("BodyGyro"); if x then x:Destroy() end
        local x2=hrp:FindFirstChildOfClass("BodyVelocity"); if x2 then x2:Destroy() end
    end
    if hum then hum.PlatformStand=false end
end

-- ESP helpers
local function removeEspFor(player)
    if espObjects[player] then espObjects[player]:Destroy(); espObjects[player]=nil end
    if espHPObjs[player] then espHPObjs[player]:Destroy(); espHPObjs[player]=nil end
    if espNameObjs[player] then espNameObjs[player]:Destroy(); espNameObjs[player]=nil end
end

local function addEspFor(player)
    if player==LocalPlayer then return end
    local char=player.Character; if not char then return end
    local hrp=char:FindFirstChild("HumanoidRootPart"); if not hrp then return end

    if settings.esp and not espObjects[player] then
        local box=Instance.new("SelectionBox")
        box.Color3=Color3.fromRGB(255,65,65)
        box.LineThickness=0.05
        box.SurfaceTransparency=0.85
        box.SurfaceColor3=Color3.fromRGB(255,65,65)
        box.Adornee=char; box.Parent=screenGui
        espObjects[player]=box
    end

    if settings.espHP and not espHPObjs[player] then
        local hum=char:FindFirstChild("Humanoid")
        local bb=Instance.new("BillboardGui")
        bb.Size=UDim2.new(0,90,0,20)
        bb.StudsOffset=Vector3.new(0,3.5,0)
        bb.AlwaysOnTop=true; bb.Adornee=hrp; bb.Parent=screenGui
        local hl=Instance.new("TextLabel")
        hl.Size=UDim2.new(1,0,1,0); hl.BackgroundTransparency=1
        hl.TextColor3=Color3.fromRGB(80,255,80)
        hl.TextSize=13; hl.Font=Enum.Font.GothamBold
        hl.Text=hum and ("❤ "..math.floor(hum.Health)) or "❤ ?"
        hl.Parent=bb; espHPObjs[player]=bb
        if hum then
            hum:GetPropertyChangedSignal("Health"):Connect(function()
                if not espHPObjs[player] then return end
                local pct=math.clamp(hum.Health/hum.MaxHealth,0,1)
                hl.TextColor3=Color3.fromRGB(math.floor(255*(1-pct)),math.floor(255*pct),0)
                hl.Text="❤ "..math.floor(hum.Health)
            end)
        end
    end

    if settings.espNames and not espNameObjs[player] then
        local bb2=Instance.new("BillboardGui")
        bb2.Size=UDim2.new(0,130,0,20)
        bb2.StudsOffset=Vector3.new(0,5.2,0)
        bb2.AlwaysOnTop=true; bb2.Adornee=hrp; bb2.Parent=screenGui
        local nl=Instance.new("TextLabel")
        nl.Size=UDim2.new(1,0,1,0); nl.BackgroundTransparency=1
        nl.TextColor3=Color3.fromRGB(140,185,255)
        nl.TextSize=13; nl.Font=Enum.Font.GothamBold
        nl.Text="👤 "..player.Name
        nl.Parent=bb2; espNameObjs[player]=bb2
    end
end

local function refreshAllEsp()
    for _,p in ipairs(Players:GetPlayers()) do removeEspFor(p); addEspFor(p) end
end

local function enableEsp()   for _,p in ipairs(Players:GetPlayers()) do addEspFor(p) end end
local function disableEsp()
    for p,o in pairs(espObjects) do if o then o:Destroy() end; espObjects[p]=nil end
end
local function enableEspHP() for _,p in ipairs(Players:GetPlayers()) do addEspFor(p) end end
local function disableEspHP()
    for p,o in pairs(espHPObjs) do if o then o:Destroy() end; espHPObjs[p]=nil end
end
local function enableEspNames() for _,p in ipairs(Players:GetPlayers()) do addEspFor(p) end end
local function disableEspNames()
    for p,o in pairs(espNameObjs) do if o then o:Destroy() end; espNameObjs[p]=nil end
end

Players.PlayerAdded:Connect(function(p)
    p.CharacterAdded:Connect(function() task.wait(1); addEspFor(p) end)
end)
Players.PlayerRemoving:Connect(removeEspFor)

-- heartbeat: apply persistent mods
RunService.Heartbeat:Connect(function()
    if settings.speed then enableSpeed() end
    if settings.fov then applyFOV() end
end)

-- =====================
--   BUDOWA GUI
-- =====================
local y = 8

-- ── RUCH ──
makeSection(y, "─── RUCH ───") ; y = y + 22
createToggle(y, "⚡  Szybkość  (Speed)", "speed", enableSpeed, disableSpeed) ; y = y + 47
createSlider(y, "Prędkość: ", "speedValue", 16, 250, Color3.fromRGB(75,115,255)) ; y = y + 34

createToggle(y, "🦘  Wysoki skok  (Jump)", "jump", enableJump, disableJump) ; y = y + 47
createSlider(y, "Siła skoku: ", "jumpValue", 50, 500, Color3.fromRGB(75,210,120)) ; y = y + 34

createToggle(y, "∞  Infinite Jump", "infiniteJump", enableInfJump, disableInfJump) ; y = y + 47

createToggle(y, "✈️  Latanie  (Fly)", "fly", enableFly, disableFly) ; y = y + 47
createSlider(y, "Prędkość lotu: ", "flySpeed", 10, 200, Color3.fromRGB(180,100,255)) ; y = y + 34

createToggle(y, "👻  Noclip  (przez ściany)", "noclip", enableNoclip, disableNoclip) ; y = y + 52

-- ── WIZUALNE ──
makeSection(y, "─── WIZUALNE ───") ; y = y + 22
createToggle(y, "🌌  Gwiaździste niebo", "darkSky", enableDarkSky, disableDarkSky) ; y = y + 47
createToggle(y, "☀️  Fullbright", "fullbright", enableFullbright, disableFullbright) ; y = y + 47
createToggle(y, "📷  FOV changer", "fov", applyFOV, disableFOV) ; y = y + 47
createSlider(y, "FOV: ", "fovValue", 50, 130, Color3.fromRGB(255,175,55)) ; y = y + 38

-- ── ESP ──
makeSection(y, "─── ESP / GRACZE ───") ; y = y + 22
createToggle(y, "👁️  ESP  (ramki graczy)", "esp", enableEsp, disableEsp) ; y = y + 47
createToggle(y, "❤️  ESP HP  (zdrowie)", "espHP", enableEspHP, disableEspHP) ; y = y + 47
createToggle(y, "🏷️  ESP Nazwy  (przez ściany)", "espNames", enableEspNames, disableEspNames) ; y = y + 47

-- =====================
--   RESPAWN
-- =====================
LocalPlayer.CharacterAdded:Connect(function(char)
    char:WaitForChild("Humanoid"); task.wait(0.5)
    if settings.speed then enableSpeed() end
    if settings.jump then enableJump() end
    if settings.infiniteJump then enableInfJump() end
    if settings.fly then enableFly() end
    if settings.noclip then enableNoclip() end
    if settings.esp or settings.espHP or settings.espNames then refreshAllEsp() end
end)

-- =====================
--   KEYBIND: INSERT
-- =====================
UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if input.KeyCode == Enum.KeyCode.Insert then
        mainFrame.Visible = not mainFrame.Visible
    end
end)

print("✅ SigmaHub v1.0 załadowany! INSERT = pokaż/ukryj GUI")
print("✈️  Fly: WASD + SPACE (góra) + LCTRL (dół)")

-- =====================
--   TELEPORT DO GRACZA
-- =====================

-- Okno teleportu
local tpFrame = Instance.new("Frame")
tpFrame.Size = UDim2.new(0, 230, 0, 320)
tpFrame.Position = UDim2.new(0, 320, 0.5, -160)
tpFrame.BackgroundColor3 = Color3.fromRGB(9, 9, 17)
tpFrame.BorderSizePixel = 0
tpFrame.Active = true
tpFrame.Draggable = true
tpFrame.Visible = false
tpFrame.Parent = screenGui
Instance.new("UICorner", tpFrame).CornerRadius = UDim.new(0, 12)
local tpBorder = Instance.new("UIStroke", tpFrame)
tpBorder.Color = Color3.fromRGB(80, 200, 120); tpBorder.Thickness = 1.5

local tpTitle = Instance.new("Frame")
tpTitle.Size = UDim2.new(1, 0, 0, 40)
tpTitle.BackgroundColor3 = Color3.fromRGB(16, 16, 32)
tpTitle.BorderSizePixel = 0; tpTitle.Parent = tpFrame
Instance.new("UICorner", tpTitle).CornerRadius = UDim.new(0, 12)
local tpFix = Instance.new("Frame")
tpFix.Size = UDim2.new(1,0,0.5,0); tpFix.Position = UDim2.new(0,0,0.5,0)
tpFix.BackgroundColor3 = Color3.fromRGB(16,16,32); tpFix.BorderSizePixel = 0; tpFix.Parent = tpTitle

local tpTitleLbl = Instance.new("TextLabel")
tpTitleLbl.Size = UDim2.new(1,-10,1,0); tpTitleLbl.Position = UDim2.new(0,12,0,0)
tpTitleLbl.BackgroundTransparency = 1
tpTitleLbl.Text = "🌀  Teleport"
tpTitleLbl.TextColor3 = Color3.fromRGB(80,210,120)
tpTitleLbl.TextSize = 14; tpTitleLbl.Font = Enum.Font.GothamBold
tpTitleLbl.TextXAlignment = Enum.TextXAlignment.Left
tpTitleLbl.Parent = tpTitle

-- zamknij okno TP
local tpClose = Instance.new("TextButton")
tpClose.Size = UDim2.new(0,26,0,26); tpClose.Position = UDim2.new(1,-32,0.5,-13)
tpClose.BackgroundColor3 = Color3.fromRGB(200,55,55); tpClose.Text = "✕"
tpClose.TextColor3 = Color3.new(1,1,1); tpClose.TextSize = 11
tpClose.Font = Enum.Font.GothamBold; tpClose.BorderSizePixel = 0
tpClose.Parent = tpTitle
Instance.new("UICorner", tpClose).CornerRadius = UDim.new(0,6)
tpClose.MouseButton1Click:Connect(function() tpFrame.Visible = false end)

-- lista graczy scroll
local tpScroll = Instance.new("ScrollingFrame")
tpScroll.Size = UDim2.new(1,-16,1,-50)
tpScroll.Position = UDim2.new(0,8,0,46)
tpScroll.BackgroundTransparency = 1
tpScroll.BorderSizePixel = 0
tpScroll.ScrollBarThickness = 3
tpScroll.ScrollBarImageColor3 = Color3.fromRGB(80,200,120)
tpScroll.Parent = tpFrame

local tpLayout = Instance.new("UIListLayout")
tpLayout.Padding = UDim.new(0,6)
tpLayout.Parent = tpScroll

local function refreshTpList()
    for _, c in ipairs(tpScroll:GetChildren()) do
        if c:IsA("TextButton") then c:Destroy() end
    end
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local btn2 = Instance.new("TextButton")
            btn2.Size = UDim2.new(1,0,0,38)
            btn2.BackgroundColor3 = Color3.fromRGB(18,18,34)
            btn2.Text = "👤  " .. player.Name
            btn2.TextColor3 = Color3.fromRGB(200,220,255)
            btn2.TextSize = 13; btn2.Font = Enum.Font.Gotham
            btn2.BorderSizePixel = 0
            btn2.Parent = tpScroll
            Instance.new("UICorner", btn2).CornerRadius = UDim.new(0,8)

            btn2.MouseEnter:Connect(function()
                btn2.BackgroundColor3 = Color3.fromRGB(30,60,40)
            end)
            btn2.MouseLeave:Connect(function()
                btn2.BackgroundColor3 = Color3.fromRGB(18,18,34)
            end)

            btn2.MouseButton1Click:Connect(function()
                local myChar = LocalPlayer.Character
                local targetChar = player.Character
                if myChar and targetChar then
                    local myHRP = myChar:FindFirstChild("HumanoidRootPart")
                    local tgtHRP = targetChar:FindFirstChild("HumanoidRootPart")
                    if myHRP and tgtHRP then
                        myHRP.CFrame = tgtHRP.CFrame + Vector3.new(0, 3, 0)
                    end
                end
            end)
        end
    end
    tpScroll.CanvasSize = UDim2.new(0, 0, 0, tpLayout.AbsoluteContentSize.Y + 10)
end

-- Przycisk odśwież w TP
local tpRefreshBtn = Instance.new("TextButton")
tpRefreshBtn.Size = UDim2.new(1,-16,0,30)
tpRefreshBtn.Position = UDim2.new(0,8,1,-36)
tpRefreshBtn.BackgroundColor3 = Color3.fromRGB(25,70,40)
tpRefreshBtn.Text = "🔄  Odśwież listę"
tpRefreshBtn.TextColor3 = Color3.fromRGB(80,220,120)
tpRefreshBtn.TextSize = 12; tpRefreshBtn.Font = Enum.Font.GothamBold
tpRefreshBtn.BorderSizePixel = 0
tpRefreshBtn.Parent = tpFrame
Instance.new("UICorner", tpRefreshBtn).CornerRadius = UDim.new(0,8)
tpRefreshBtn.MouseButton1Click:Connect(refreshTpList)

-- Przycisk otwierający okno TP (w głównym panelu)
-- (dodajemy sekcję do istniejącego scrollFrame)
makeSection(y, "─── NARZĘDZIA ───") ; y = y + 22

local tpOpenBtn = Instance.new("TextButton")
tpOpenBtn.Size = UDim2.new(1,-28,0,42)
tpOpenBtn.Position = UDim2.new(0,14,0,y)
tpOpenBtn.BackgroundColor3 = Color3.fromRGB(18,40,24)
tpOpenBtn.Text = "🌀  Teleport do gracza"
tpOpenBtn.TextColor3 = Color3.fromRGB(80,220,120)
tpOpenBtn.TextSize = 13; tpOpenBtn.Font = Enum.Font.GothamBold
tpOpenBtn.BorderSizePixel = 0
tpOpenBtn.Parent = scrollFrame
Instance.new("UICorner", tpOpenBtn).CornerRadius = UDim.new(0,8)

tpOpenBtn.MouseEnter:Connect(function()
    tpOpenBtn.BackgroundColor3 = Color3.fromRGB(25,60,35)
end)
tpOpenBtn.MouseLeave:Connect(function()
    tpOpenBtn.BackgroundColor3 = Color3.fromRGB(18,40,24)
end)
tpOpenBtn.MouseButton1Click:Connect(function()
    refreshTpList()
    tpFrame.Visible = not tpFrame.Visible
end)
y = y + 48

-- =====================
--   ANTI-AFK
-- =====================
settings.antiAfk = false
local antiAfkConn

local function enableAntiAfk()
    antiAfkConn = RunService.Heartbeat:Connect(function()
        -- co 60 sekund wykonaj wirtualny ruch myszy
    end)
    -- VirtualUser symuluje aktywność
    local VU = game:GetService("VirtualUser")
    task.spawn(function()
        while settings.antiAfk do
            task.wait(60)
            if settings.antiAfk then
                VU:CaptureController()
                VU:ClickButton2(Vector2.new())
            end
        end
    end)
end

local function disableAntiAfk()
    if antiAfkConn then antiAfkConn:Disconnect(); antiAfkConn=nil end
end

local afkRow = Instance.new("Frame")
afkRow.Size = UDim2.new(1,-28,0,42)
afkRow.Position = UDim2.new(0,14,0,y)
afkRow.BackgroundColor3 = Color3.fromRGB(18,18,32)
afkRow.BorderSizePixel = 0; afkRow.Parent = scrollFrame
Instance.new("UICorner", afkRow).CornerRadius = UDim.new(0,8)

local afkLbl2 = Instance.new("TextLabel")
afkLbl2.Size = UDim2.new(1,-68,1,0); afkLbl2.Position = UDim2.new(0,12,0,0)
afkLbl2.BackgroundTransparency = 1
afkLbl2.Text = "🔄  Anti-AFK"
afkLbl2.TextColor3 = Color3.fromRGB(210,220,255)
afkLbl2.TextSize = 13; afkLbl2.Font = Enum.Font.Gotham
afkLbl2.TextXAlignment = Enum.TextXAlignment.Left
afkLbl2.Parent = afkRow

local afkBg = Instance.new("Frame")
afkBg.Size = UDim2.new(0,46,0,24); afkBg.Position = UDim2.new(1,-54,0.5,-12)
afkBg.BackgroundColor3 = Color3.fromRGB(40,40,70); afkBg.BorderSizePixel = 0
afkBg.Parent = afkRow
Instance.new("UICorner",afkBg).CornerRadius = UDim.new(1,0)

local afkKnob = Instance.new("Frame")
afkKnob.Size = UDim2.new(0,18,0,18); afkKnob.Position = UDim2.new(0,3,0.5,-9)
afkKnob.BackgroundColor3 = Color3.fromRGB(130,130,165); afkKnob.BorderSizePixel = 0
afkKnob.Parent = afkBg
Instance.new("UICorner",afkKnob).CornerRadius = UDim.new(1,0)

local afkBtn = Instance.new("TextButton")
afkBtn.Size = UDim2.new(1,0,1,0); afkBtn.BackgroundTransparency = 1
afkBtn.Text = ""; afkBtn.Parent = afkBg

afkBtn.MouseButton1Click:Connect(function()
    settings.antiAfk = not settings.antiAfk
    TweenService:Create(afkBg, TweenInfo.new(0.13), {
        BackgroundColor3 = settings.antiAfk and Color3.fromRGB(75,115,255) or Color3.fromRGB(40,40,70)
    }):Play()
    TweenService:Create(afkKnob, TweenInfo.new(0.13), {
        Position = settings.antiAfk and UDim2.new(1,-21,0.5,-9) or UDim2.new(0,3,0.5,-9),
        BackgroundColor3 = settings.antiAfk and Color3.new(1,1,1) or Color3.fromRGB(130,130,165)
    }):Play()
    if settings.antiAfk then enableAntiAfk() else disableAntiAfk() end
end)

print("🌀 Teleport i Anti-AFK dodane!")
