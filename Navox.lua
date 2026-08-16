-- =====================================================================
-- NAVOX HUB v3.0 - OFFICIAL RAW SOURCE CODE
-- =====================================================================

local NavoxHub = {
    Language = "TR",
    Platform = "Mobile",
    GameMode = "MM2",
    CurrentTheme = "VoidMor",
    CorrectKey = "N1ko1xx@@@<67>0x0",
    Settings = {
        EspAll = false, Wallhop = false, SpeedGlitch = false,
        AimAssistMurder = false, AimAssistSheriff = false, Crosshair = false,
        CrosshairType = "Normal", CrosshairColor = Color3.fromRGB(255, 0, 0),
        FakeName = "Ayırok", GoldBombJump = false, GoldBombDelay = 2,
        KillAura = false, Godmode = false, AutoWin = false, Xray = false,
        AntiFling = false, LagSwitch = false, HitboxExpander = false,
        AntiAFK = false, RGBMode = false, FakeLag = false, CustomFOV = 70,
        StretchedRes = false, BlindEnemies = false
    }
}

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local CoreGui = game:GetService("CoreGui")

if CoreGui:FindFirstChild("NavoxHubUI") then CoreGui:FindFirstChild("NavoxHubUI"):Destroy() end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NavoxHubUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

local KeyFrame = Instance.new("Frame")
KeyFrame.Size = UDim2.new(0, 420, 0, 260)
KeyFrame.Position = UDim2.new(0.5, -210, 0.5, -130)
KeyFrame.BackgroundColor3 = Color3.fromRGB(20, 15, 30)
KeyFrame.Active = true
KeyFrame.Draggable = true
KeyFrame.Parent = ScreenGui
Instance.new("UICorner", KeyFrame).CornerRadius = UDim.new(0, 12)

local KeyTitle = Instance.new("TextLabel")
KeyTitle.Size = UDim2.new(1, 0, 0, 50)
KeyTitle.Text = "🔮 NAVOX HUB - ANAHTAR SİSTEMİ"
KeyTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyTitle.TextSize = 18
KeyTitle.Font = Enum.Font.FredokaOne
KeyTitle.BackgroundTransparency = 1
KeyTitle.Parent = KeyFrame

local KeyInput = Instance.new("TextBox")
KeyInput.Size = UDim2.new(0, 320, 0, 45)
KeyInput.Position = UDim2.new(0.5, -160, 0.3, 0)
KeyInput.BackgroundColor3 = Color3.fromRGB(35, 25, 50)
KeyInput.Text = ""
KeyInput.PlaceholderText = "Anahtarı Buraya Yapıştırın..."
KeyInput.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyInput.TextSize = 15
KeyInput.Font = Enum.Font.SourceSansBold
KeyInput.Parent = KeyFrame
Instance.new("UICorner", KeyInput).CornerRadius = UDim.new(0, 8)

local GetKeyBtn = Instance.new("TextButton")
GetKeyBtn.Size = UDim2.new(0, 150, 0, 45)
GetKeyBtn.Position = UDim2.new(0.1, 0, 0.6, 0)
GetKeyBtn.BackgroundColor3 = Color3.fromRGB(130, 30, 200)
GetKeyBtn.Text = "🔑 Anahtar Al (Link)"
GetKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
GetKeyBtn.Font = Enum.Font.SourceSansBold
GetKeyBtn.TextSize = 16
GetKeyBtn.Parent = KeyFrame
Instance.new("UICorner", GetKeyBtn).CornerRadius = UDim.new(0, 8)

local CheckKeyBtn = Instance.new("TextButton")
CheckKeyBtn.Size = UDim2.new(0, 150, 0, 45)
CheckKeyBtn.Position = UDim2.new(0.53, 0, 0.6, 0)
CheckKeyBtn.BackgroundColor3 = Color3.fromRGB(30, 160, 80)
CheckKeyBtn.Text = "✅ Onayla"
CheckKeyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CheckKeyBtn.Font = Enum.Font.SourceSansBold
CheckKeyBtn.TextSize = 16
CheckKeyBtn.Parent = KeyFrame
Instance.new("UICorner", CheckKeyBtn).CornerRadius = UDim.new(0, 8)

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, 0, 0, 30)
StatusLabel.Position = UDim2.new(0, 0, 0.85, 0)
StatusLabel.Text = "Lütfen geçerli bir anahtar girin."
StatusLabel.TextColor3 = Color3.fromRGB(180, 180, 180)
StatusLabel.TextSize = 14
StatusLabel.Font = Enum.Font.SourceSans
StatusLabel.BackgroundTransparency = 1
StatusLabel.Parent = KeyFrame

GetKeyBtn.MouseButton1Click:Connect(function()
    GetKeyBtn.Visible = false; CheckKeyBtn.Visible = false; KeyInput.Visible = false
    for i = 5, 1, -1 do
        StatusLabel.Text = "Linkvertise Geçiliyor... " .. i .. " saniye bekleyin."
        task.wait(1)
    end
    if setclipboard then
        setclipboard(NavoxHub.CorrectKey)
        StatusLabel.Text = "KOD OTOMATİK KOPYALANDI! Kutucuğa yapıştırın."
    else
        StatusLabel.Text = "Kopyalanamadı! Manuel Kod: " .. NavoxHub.CorrectKey
    end
    task.wait(2)
    GetKeyBtn.Visible = true; CheckKeyBtn.Visible = true; KeyInput.Visible = true
end)

local function MainScriptInit()
    KeyFrame:Destroy()

    local QuickActionFrame = Instance.new("Frame")
    QuickActionFrame.Size = UDim2.new(0, 200, 0, 420)
    QuickActionFrame.Position = UDim2.new(0.02, 0, 0.2, 0)
    QuickActionFrame.BackgroundTransparency = 1
    QuickActionFrame.Parent = ScreenGui

    local function CreateQuickBtn(name, color, y, callback)
        local b = Instance.new("TextButton")
        b.Size = UDim2.new(1, 0, 0, 45)
        b.Position = UDim2.new(0, 0, 0, y)
        b.BackgroundColor3 = color
        b.Text = name
        b.Font = Enum.Font.FredokaOne
        b.TextSize = 15
        b.TextColor3 = Color3.fromRGB(255, 255, 255)
        b.Parent = QuickActionFrame
        Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
        b.MouseButton1Click:Connect(callback)
    end

    CreateQuickBtn("🎯 SHOOT MURD", Color3.fromRGB(220, 30, 70), 0, function()
        for _, v in pairs(Players:GetPlayers()) do
            if v.Character and (v.Backpack:FindFirstChild("Knife") or v.Character:FindFirstChild("Knife")) then
                if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Gun") then
                    LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(LocalPlayer.Character.HumanoidRootPart.Position, v.Character.HumanoidRootPart.Position)
                end
            end
        end
    end)

    CreateQuickBtn("🔄 FLICK", Color3.fromRGB(180, 20, 180), 55, function()
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            for i = 1, 8 do
                LocalPlayer.Character.HumanoidRootPart.CFrame = LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.Angles(0, math.rad(45), 0)
                task.wait(0.01)
            end
        end
    end)

    CreateQuickBtn("📺 STRETCHED: OFF", Color3.fromRGB(30, 160, 160), 110, function()
        NavoxHub.Settings.StretchedRes = not NavoxHub.Settings.StretchedRes
    end)

    CreateQuickBtn("🦘 WALLHOP: OFF", Color3.fromRGB(40, 180, 80), 165, function()
        NavoxHub.Settings.Wallhop = not NavoxHub.Settings.Wallhop
    end)

    CreateQuickBtn("🔫 GET GUN", Color3.fromRGB(240, 140, 20), 220, function()
        local gd = workspace:FindFirstChild("GunDrop") or workspace:FindFirstChild("Gun")
        if gd and LocalPlayer.Character then LocalPlayer.Character.HumanoidRootPart.CFrame = gd.CFrame end
    end)

    local MainHub = Instance.new("Frame")
    MainHub.Size = UDim2.new(0, 500, 0, 320)
    MainHub.Position = UDim2.new(0.35, 0, 0.25, 0)
    MainHub.BackgroundColor3 = Color3.fromRGB(25, 10, 45)
    MainHub.Active = true
    MainHub.Draggable = true
    MainHub.Parent = ScreenGui
    Instance.new("UICorner", MainHub).CornerRadius = UDim.new(0, 12)

    local HubTitle = Instance.new("TextLabel")
    HubTitle.Size = UDim2.new(1, 0, 0, 40)
    HubTitle.Text = "  NAVOX HUB v3.0 - God Stream Edition"
    HubTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
    HubTitle.TextSize = 16
    HubTitle.Font = Enum.Font.FredokaOne
    HubTitle.TextXAlignment = Enum.TextXAlignment.Left
    HubTitle.BackgroundTransparency = 1
    HubTitle.Parent = MainHub

    local Cam = workspace.CurrentCamera
    RunService.RenderStepped:Connect(function()
        if NavoxHub.Settings.StretchedRes then
            Cam.FieldOfView = 115
            local currentCFrame = Cam.CFrame
            Cam.CFrame = currentCFrame * CFrame.new(0, 0, 0) * CFrame.fromMatrix(Vector3.new(), currentCFrame.RightVector * 1.35, currentCFrame.UpVector * 0.9, currentCFrame.LookVector)
        end
    end)

    task.spawn(function()
        while task.wait(1) do
            if NavoxHub.Settings.HitboxExpander then
                for _, p in pairs(Players:GetPlayers()) do
                    if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                        p.Character.HumanoidRootPart.Size = Vector3.new(14, 14, 14)
                        p.Character.HumanoidRootPart.CanCollide = false
                    end
                end
            end
        end
    end)

    task.spawn(function()
        LocalPlayer.Idled:Connect(function()
            game:GetService("VirtualUser"):Button2Down(Vector2.new(0,0), Cam.CFrame)
            task.wait(0.5)
            game:GetService("VirtualUser"):Button2Up(Vector2.new(0,0), Cam.CFrame)
        end)
    end)

    local RadarLabel = Instance.new("TextLabel")
    RadarLabel.Size = UDim2.new(0, 400, 0, 30)
    RadarLabel.Position = UDim2.new(0.5, -200, 0.05, 0)
    RadarLabel.BackgroundTransparency = 0.4
    RadarLabel.BackgroundColor3 = Color3.fromRGB(15, 10, 25)
    RadarLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    RadarLabel.Font = Enum.Font.SourceSansBold
    RadarLabel.TextSize = 16
    RadarLabel.Parent = ScreenGui

    task.spawn(function()
        while task.wait(2) do
            local mName, sName = "Bulunamadı", "Bulunamadı"
            for _, p in pairs(Players:GetPlayers()) do
                if p.Backpack:FindFirstChild("Knife") or (p.Character and p.Character:FindFirstChild("Knife")) then mName = p.Name end
                if p.Backpack:FindFirstChild("Gun") or (p.Character and p.Character:FindFirstChild("Gun")) then sName = p.Name end
            end
            RadarLabel.Text = "👁️ NAVOX RADAR | Katil: " .. mName .. " | Şerif: " .. sName
        end
    end)

    local ToggleButton = Instance.new("TextButton")
    ToggleButton.Size = UDim2.new(0, 50, 0, 50)
ToggleButton.Position = UDim2.new(0.93, 0, 0.05, 0)ToggleButton.BackgroundColor3 = Color3.fromRGB(150, 0, 255)ToggleButton.Text = "NX"ToggleButton.Font = Enum.Font.FredokaOneToggleButton.TextSize = 18ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)ToggleButton.Parent = ScreenGuiInstance.new("UICorner", ToggleButton).CornerRadius = UDim.new(1, 0)ToggleButton.MouseButton1Click:Connect(function()MainHub.Visible = not MainHub.VisibleQuickActionFrame.Visible = MainHub.Visibleend)endCheckKeyBtn.MouseButton1Click:Connect(function()if KeyInput.Text == NavoxHub.CorrectKey thenStatusLabel.Text = "Giriş Başarılı! Navox Hub Yükleniyor..."StatusLabel.TextColor3 = Color3.fromRGB(0, 255, 100)task.wait(1)MainScriptInit()elseStatusLabel.Text = "Hatalı Anahtar! Lütfen tekrar deneyin."StatusLabel.TextColor3 = Color3.fromRGB(255, 50, 50)endend)
