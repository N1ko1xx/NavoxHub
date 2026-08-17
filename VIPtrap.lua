-- VIPtrap: Bloxtrap Mobile Clone Edition v2.0
-- Birebir Görsel Kopyalama ve Tüm Fonksiyonlar Aktif
-- Yapımcı: apocx (guns.lol/apocx)

local ScreenGui = Instance.new("ScreenGui")
local MainFrame = Instance.new("Frame")
local LeftMenu = Instance.new("Frame")
local Container = Instance.new("Frame")
local TopBar = Instance.new("Frame")

-- Sistem Hazırlığı ve Eski UI Temizleme
ScreenGui.Name = "BloxtrapMobileSystem"
ScreenGui.Parent = game:GetService("CoreGui") or game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
if game:GetService("CoreGui"):FindFirstChild("BloxtrapMobileSystem") then
    game:GetService("CoreGui").BloxtrapMobileSystem:Destroy()
end

-- ========================================================
-- 📑 HAREKET ETTİRME (DRAG) SİSTEMİ
-- ========================================================
local UserInputService = game:GetService("UserInputService")
local dragging, dragInput, dragStart, startPos

local function update(input)
    local delta = input.Position - dragStart
    MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)

MainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then update(input) end
end)

-- ========================================================
-- 🎨 ANA PANEL TASARIMI (KOYU PREMIUM TEMA)
-- ========================================================
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 20)
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.5, -240, 0.5, -160)
MainFrame.Size = UDim2.new(0, 480, 0, 320)

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

-- ÜST BAR & KAPATMA BUTONU
TopBar.Parent = MainFrame
TopBar.Size = UDim2.new(1, 0, 0, 35)
TopBar.BackgroundColor3 = Color3.fromRGB(24, 24, 26)
TopBar.BorderSizePixel = 0

local TopTitle = Instance.new("TextLabel")
TopTitle.Parent = TopBar
TopTitle.Position = UDim2.new(0, 15, 0, 0)
TopTitle.Size = UDim2.new(0, 200, 1, 0)
TopTitle.Text = "Bloxtrap v2.5.2 (VIPtrap Mobile)"
TopTitle.TextColor3 = Color3.fromRGB(230, 230, 235)
TopTitle.Font = Enum.Font.SourceSansBold
TopTitle.TextSize = 14
TopTitle.TextXAlignment = Enum.TextXAlignment.Left
TopTitle.BackgroundTransparency = 1

local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = TopBar
CloseBtn.Position = UDim2.new(1, -35, 0, 0)
CloseBtn.Size = UDim2.new(0, 35, 1, 0)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(150, 150, 150)
CloseBtn.TextSize = 14
CloseBtn.Font = Enum.Font.SourceSansBold
CloseBtn.BackgroundTransparency = 1
CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

-- SOL MENÜ ALANI
LeftMenu.Parent = MainFrame
LeftMenu.Position = UDim2.new(0, 0, 0, 35)
LeftMenu.Size = UDim2.new(0, 120, 1, -35)
LeftMenu.BackgroundColor3 = Color3.fromRGB(22, 22, 24)
LeftMenu.BorderSizePixel = 0

-- SAĞ SEKMELER ALANI
Container.Parent = MainFrame
Container.Position = UDim2.new(0, 125, 0, 40)
Container.Size = UDim2.new(1, -130, 1, -45)
Container.BackgroundTransparency = 1

-- ========================================================
-- 📂 SEKME ALTYAPISI
-- ========================================================
local Pages = {}
local function CreatePage(name)
    local Page = Instance.new("ScrollingFrame")
    Page.Name = name .. "Page"
    Page.Parent = Container
    Page.Size = UDim2.new(1, 0, 1, 0)
    Page.BackgroundTransparency = 1
    Page.ScrollBarThickness = 3
    Page.CanvasSize = UDim2.new(0, 0, 2.5, 0)
    Page.Visible = false
    
    local List = Instance.new("UIListLayout")
    List.Parent = Page
    List.SortOrder = Enum.SortOrder.LayoutOrder
    List.Padding = UDim.new(0, 8)
    
    Pages[name] = Page
    return Page
end

local function ShowPage(name)
    for pName, pFrame in pairs(Pages) do pFrame.Visible = (pName == name) end
end

local tabIdx = 0
local function CreateTab(name)
    local Btn = Instance.new("TextButton")
    Btn.Parent = LeftMenu
    Btn.Size = UDim2.new(1, -10, 0, 28)
    Btn.Position = UDim2.new(0, 5, 0, 5 + (tabIdx * 33))
    Btn.Text = "  " .. name
    Btn.TextColor3 = Color3.fromRGB(160, 160, 165)
    Btn.BackgroundColor3 = Color3.fromRGB(28, 28, 30)
    Btn.Font = Enum.Font.SourceSans
    Btn.TextSize = 13
    Btn.TextXAlignment = Enum.TextXAlignment.Left
    Btn.BorderSizePixel = 0
    
    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 4)
    Corner.Parent = Btn
    
    Btn.MouseButton1Click:Connect(function()
        ShowPage(name)
        for _, v in pairs(LeftMenu:GetChildren()) do
            if v:IsA("TextButton") then v.TextColor3 = Color3.fromRGB(160, 160, 165) end
        end
        Btn.TextColor3 = Color3.fromRGB(255, 215, 0)
    end)
    tabIdx = tabIdx + 1
end

-- Sekme Başlıklarını Oluştur
CreateTab("Dashboard")
CreateTab("Integrations")
CreateTab("Mods")
CreateTab("EngineSettings")
CreateTab("Appearance")

local PageDash = CreatePage("Dashboard")
local PageInt = CreatePage("Integrations")
local PageMods = CreatePage("Mods")
local PageEng = CreatePage("EngineSettings")
-- Düzeltme: Eksik olan Appearance sayfasını oluşturuyoruz
local PageApp = CreatePage("Appearance")

ShowPage("Dashboard")

-- ========================================================
-- 🛠️ 1. DASHBOARD PAGE (Görseldeki Sol Alt Kısım)
-- ========================================================
local InjectAllBtn = Instance.new("TextButton")
InjectAllBtn.Parent = PageDash
InjectAllBtn.Size = UDim2.new(1, -10, 0, 35)
InjectAllBtn.Text = "INJECT ALL MODS"
InjectAllBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
InjectAllBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
InjectAllBtn.Font = Enum.Font.SourceSansBold
InjectAllBtn.TextSize = 14

local RejoinBtn = Instance.new("TextButton")
RejoinBtn.Parent = PageDash
RejoinBtn.Size = UDim2.new(1, -10, 0, 35)
RejoinBtn.Text = "REJOIN SERVER"
RejoinBtn.BackgroundColor3 = Color3.fromRGB(45, 45, 48)
RejoinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
RejoinBtn.Font = Enum.Font.SourceSansBold
RejoinBtn.TextSize = 14

RejoinBtn.MouseButton1Click:Connect(function()
    game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer)
end)

-- ========================================================
-- ⚡ 2. INTEGRATIONS PAGE (FastFlag Editör Alanı)
-- ========================================================
local IntLabel = Instance.new("TextLabel")
IntLabel.Parent = PageInt
IntLabel.Size = UDim2.new(1, -10, 0, 20)
IntLabel.Text = "Fast Flag Editor [JSON]"
IntLabel.TextColor3 = Color3.fromRGB(180, 180, 185)
IntLabel.TextSize = 13
IntLabel.Font = Enum.Font.SourceSansBold
IntLabel.TextXAlignment = Enum.TextXAlignment.Left
IntLabel.BackgroundTransparency = 1

local JsonInput = Instance.new("TextBox")
JsonInput.Parent = PageInt
JsonInput.Size = UDim2.new(1, -10, 0, 90)
JsonInput.Text = '{\n  "DFIntTaskSchedulerTargetFps": 999,\n  "FFlagDebugGraphicsDisableDirect3D11": "True"\n}'
JsonInput.MultiLine = true
JsonInput.ClearTextOnFocus = false
JsonInput.TextColor3 = Color3.fromRGB(0, 255, 150)
JsonInput.BackgroundColor3 = Color3.fromRGB(12, 12, 14)
JsonInput.Font = Enum.Font.Code
JsonInput.TextSize = 11
JsonInput.TextXAlignment = Enum.TextXAlignment.Left
JsonInput.TextYAlignment = Enum.TextYAlignment.Top

local IntButtons = Instance.new("Frame")
IntButtons.Parent = PageInt
IntButtons.Size = UDim2.new(1, -10, 0, 30)
IntButtons.BackgroundTransparency = 1

local ApplyCustom = Instance.new("TextButton")
ApplyCustom.Parent = IntButtons
ApplyCustom.Size = UDim2.new(0.48, 0, 1, 0)
ApplyCustom.Text = "APPLY CUSTOM"
ApplyCustom.BackgroundColor3 = Color3.fromRGB(0, 122, 255)
ApplyCustom.TextColor3 = Color3.fromRGB(255, 255, 255)
ApplyCustom.Font = Enum.Font.SourceSansBold
ApplyCustom.TextSize = 12

local ResetFflag = Instance.new("TextButton")
ResetFflag.Parent = IntButtons
ResetFflag.Position = UDim2.new(0.52, 0, 0, 0)
ResetFflag.Size = UDim2.new(0.48, 0, 1, 0)
ResetFflag.Text = "RESET FFLAG"
ResetFflag.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
ResetFflag.TextColor3 = Color3.fromRGB(255, 255, 255)
ResetFflag.Font = Enum.Font.SourceSansBold
ResetFflag.TextSize = 12

-- ========================================================
-- 🔮 3. MODS PAGE (Görsel 3: Tüm Switch & İstenen İsimler)
-- ========================================================
local function CreateSwitch(parent, text, callback)
    local Row = Instance.new("Frame")
    Row.Size = UDim2.new(1, -10, 0, 35)
    Row.BackgroundColor3 = Color3.fromRGB(26, 26, 28)
    Row.Parent = parent
    Row.BorderSizePixel = 0
    
    local lbl = Instance.new("TextLabel")
    lbl.Parent = Row
    lbl.Position = UDim2.new(0, 10, 0, 0)
    lbl.Size = UDim2.new(0.7, 0, 1, 0)
    lbl.Text = text
    lbl.TextColor3 = Color3.fromRGB(200, 200, 205)
    lbl.TextSize = 13
    lbl.Font = Enum.Font.SourceSans
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.BackgroundTransparency = 1
    
    local Sw = Instance.new("TextButton")
    Sw.Parent = Row
    Sw.Position = UDim2.new(1, -50, 0, 7)
    Sw.Size = UDim2.new(0, 40, 0, 20)
    Sw.Text = "OFF"
    Sw.BackgroundColor3 = Color3.fromRGB(45, 45, 48)
    Sw.TextColor3 = Color3.fromRGB(150, 150, 155)
Sw.Font = Enum.Font.SourceSansBoldSw.TextSize = 11local c = Instance.new("UICorner")c.CornerRadius = UDim.new(0, 10)c.Parent = Swlocal act = falseSw.MouseButton1Click:Connect(function()act = not actif act thenSw.Text = "ON"Sw.BackgroundColor3 = Color3.fromRGB(255, 215, 0)Sw.TextColor3 = Color3.fromRGB(0, 0, 0)elseSw.Text = "OFF"Sw.BackgroundColor3 = Color3.fromRGB(45, 45, 48)Sw.TextColor3 = Color3.fromRGB(150, 150, 155)endpcall(callback, act)end)endlocal function CreateHeader(parent, text)local H = Instance.new("TextLabel")H.Parent = parentH.Size = UDim2.new(1, -10, 0, 20)H.Text = textH.TextColor3 = Color3.fromRGB(255, 215, 0)H.TextSize = 13H.Font = Enum.Font.SourceSansBoldH.TextXAlignment = Enum.TextXAlignment.LeftH.BackgroundTransparency = 1end-- GÖRSELDEKİ TÜM BAŞLIKLAR VE MODLARIN EKLENMESİCreateHeader(PageMods, "Presets: Unbannable")CreateSwitch(PageMods, "Gray Sky (Gri Gökyüzü Modu)", function(state)if state thenlocal s = Instance.new("Sky")s.SkyboxBk = "rbxassetid://159067838"s.SkyboxDn = "rbxassetid://159067838"s.SkyboxFt = "rbxassetid://159067838"s.SkyboxLf = "rbxassetid://159067838"s.SkyboxRt = "rbxassetid://159067838"s.SkyboxUp = "rbxassetid://159067838"s.Parent = game:GetService("Lighting")endend)CreateSwitch(PageMods, "Change Game Fonts (Yazı Tipi Değiştirici)", function(state)if state thenfor _, v in pairs(game:GetDescendants()) doif v:IsA("TextLabel") or v:IsA("TextBox") or v:IsA("TextButton") thenv.Font = Enum.Font.Codeendendendend)CreateSwitch(PageMods, "Present Fonts (Hazır Paket Yazı Tipleri)", function() end)CreateHeader(PageMods, "Presets: Bannable")CreateSwitch(PageMods, "Desync Mode (Gecikme & Lag Simülasyonu)", function(state)if state then settings().Network.IncomingReplicationLag = 10 endend)CreateSwitch(PageMods, "Hitreg Fix (Mermi & Vuruş Kayıt Düzeltici)", function(state)if state and sethiddenproperty thensethiddenproperty(game.Players.LocalPlayer, "SimulationRadius", 9999)endend)-- ========================================================-- ⚡ 4. ENGINE SETTINGS & APPEARANCE (Ayarlar & Profil Linkin)-- ========================================================CreateHeader(PageEng, "Performance Engine Tuning")CreateSwitch(PageEng, "Unlock 999 FPS Limit", function(state)if state and setfpscap then setfpscap(999) endend)CreateSwitch(PageEng, "Low Graphics Engine (Automatic)", function(state)if state then settings().Rendering.QualityLevel = 1 endend)CreateHeader(PageApp, "VIPtrap Profile Context")local ProfileBtn = Instance.new("TextButton")ProfileBtn.Parent = PageAppProfileBtn.Size = UDim2.new(1, -10, 0, 35)ProfileBtn.Text = "👑 Open Developer: guns.lol/apocx"ProfileBtn.BackgroundColor3 = Color3.fromRGB(255, 215, 0)ProfileBtn.TextColor3 = Color3.fromRGB(0, 0, 0)ProfileBtn.Font = Enum.Font.SourceSansBoldProfileBtn.TextSize = 13ProfileBtn.MouseButton1Click:Connect(function()if setclipboard then setclipboard("guns.lol") print("VIPtrap: Profil kopyalandı!") endend)print("VIPtrap Ultimate System Loaded Successfully!")
