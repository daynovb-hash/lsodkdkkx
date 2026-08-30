-- // netcom.el - Ultimate xone.fun Style Hub for Delta Executor
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

if CoreGui:FindFirstChild("NetcomHub") then
    CoreGui.NetcomHub:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NetcomHub"
ScreenGui.Parent = CoreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- Универсальная функция перетаскивания окон (Mouse & Touch)
local function makeDraggable(frame, handle)
    handle = handle or frame
    local dragging = false
    local dragInput, dragStart, startPos

    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position

            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    handle.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end)
end

-- Кнопка открытия/закрытия меню
local ToggleMenuButton = Instance.new("TextButton")
ToggleMenuButton.Size = UDim2.new(0, 40, 0, 40)
ToggleMenuButton.Position = UDim2.new(0, 20, 0, 100)
ToggleMenuButton.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
ToggleMenuButton.TextColor3 = Color3.fromRGB(220, 50, 50)
ToggleMenuButton.Text = "NET"
ToggleMenuButton.TextSize = 12
ToggleMenuButton.Font = Enum.Font.GothamBold
ToggleMenuButton.Parent = ScreenGui

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(0, 6)
ToggleCorner.Parent = ToggleMenuButton

makeDraggable(ToggleMenuButton)

-- Авторизация
local AuthFrame = Instance.new("Frame")
AuthFrame.Size = UDim2.new(0, 320, 0, 200)
AuthFrame.Position = UDim2.new(0.5, -160, 0.5, -100)
AuthFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
AuthFrame.BorderSizePixel = 0
AuthFrame.Parent = ScreenGui

local AuthCorner = Instance.new("UICorner")
AuthCorner.CornerRadius = UDim.new(0, 6)
AuthCorner.Parent = AuthFrame

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, 0, 0, 40)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "netcom.el auth"
TitleLabel.TextColor3 = Color3.fromRGB(220, 50, 50)
TitleLabel.TextSize = 16
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.Parent = AuthFrame

makeDraggable(AuthFrame, TitleLabel)

local KeyBox = Instance.new("TextBox")
KeyBox.Size = UDim2.new(0.8, 0, 0, 36)
KeyBox.Position = UDim2.new(0.1, 0, 0.35, 0)
KeyBox.BackgroundColor3 = Color3.fromRGB(25, 25, 32)
KeyBox.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyBox.PlaceholderText = "Введите ключ..."
KeyBox.PlaceholderColor3 = Color3.fromRGB(100, 100, 110)
KeyBox.Text = ""
KeyBox.TextSize = 12
KeyBox.Font = Enum.Font.Gotham
KeyBox.Parent = AuthFrame

local KeyCorner = Instance.new("UICorner")
KeyCorner.CornerRadius = UDim.new(0, 4)
KeyCorner.Parent = KeyBox

local LoginButton = Instance.new("TextButton")
LoginButton.Size = UDim2.new(0.8, 0, 0, 36)
LoginButton.Position = UDim2.new(0.1, 0, 0.68, 0)
LoginButton.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
LoginButton.TextColor3 = Color3.fromRGB(255, 255, 255)
LoginButton.Text = "Войти"
LoginButton.TextSize = 13
LoginButton.Font = Enum.Font.GothamBold
LoginButton.Parent = AuthFrame

local LoginCorner = Instance.new("UICorner")
LoginCorner.CornerRadius = UDim.new(0, 4)
LoginCorner.Parent = LoginButton

local ValidKeys = {
    ["freenetcom"] = true,
    ["netcom"] = true,
    ["net.cc"] = true,
    ["free"] = true
}

-- Главное окно
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 560, 0, 340)
MainFrame.Position = UDim2.new(0.5, -280, 0.5, -170)
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 6)
MainCorner.Parent = MainFrame

ToggleMenuButton.MouseButton1Click:Connect(function()
    if MainFrame.Visible then
        MainFrame.Visible = false
    elseif not AuthFrame.Parent then
        MainFrame.Visible = true
    end
end)

-- Header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0, 35)
Header.BackgroundColor3 = Color3.fromRGB(14, 14, 18)
Header.BorderSizePixel = 0
Header.Parent = MainFrame

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 6)
HeaderCorner.Parent = Header

makeDraggable(MainFrame, Header)

local LogoText = Instance.new("TextLabel")
LogoText.Size = UDim2.new(0, 110, 1, 0)
LogoText.Position = UDim2.new(0, 10, 0, 0)
LogoText.BackgroundTransparency = 1
LogoText.Text = "netcom.el"
LogoText.TextColor3 = Color3.fromRGB(220, 50, 50)
LogoText.TextSize = 14
LogoText.Font = Enum.Font.GothamBold
LogoText.Parent = Header

local CloseButton = Instance.new("TextButton")
CloseButton.Size = UDim2.new(0, 35, 0, 35)
CloseButton.Position = UDim2.new(1, -35, 0, 0)
CloseButton.BackgroundTransparency = 1
CloseButton.Text = "✕"
CloseButton.TextColor3 = Color3.fromRGB(150, 150, 160)
CloseButton.TextSize = 14
CloseButton.Font = Enum.Font.GothamBold
CloseButton.Parent = Header

CloseButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
end)

local TabsContainer = Instance.new("Frame")
TabsContainer.Size = UDim2.new(0, 300, 1, 0)
TabsContainer.Position = UDim2.new(0, 125, 0, 0)
TabsContainer.BackgroundTransparency = 1
TabsContainer.Parent = Header

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.FillDirection = Enum.FillDirection.Horizontal
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Padding = UDim.new(0, 10)
UIListLayout.Parent = TabsContainer

local ContentContainer = Instance.new("Frame")
ContentContainer.Size = UDim2.new(1, 0, 1, -35)
ContentContainer.Position = UDim2.new(0, 0, 0, 35)
ContentContainer.BackgroundTransparency = 1
ContentContainer.Parent = MainFrame

local pages = {}
local tabButtons = {}

local function createTab(name)
    local tabBtn = Instance.new("TextButton")
    tabBtn.Size = UDim2.new(0, 60, 1, 0)
    tabBtn.BackgroundTransparency = 1
    tabBtn.Text = name
    tabBtn.TextColor3 = Color3.fromRGB(120, 120, 130)
    tabBtn.TextSize = 13
    tabBtn.Font = Enum.Font.GothamMedium
    tabBtn.Parent = TabsContainer

    local page = Instance.new("ScrollingFrame")
    page.Size = UDim2.new(1, -20, 1, -20)
    page.Position = UDim2.new(0, 10, 0, 10)
    page.BackgroundTransparency = 1
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.ScrollBarThickness = 3
    page.Visible = false
    page.Parent = ContentContainer

    local pageLayout = Instance.new("UIListLayout")
    pageLayout.SortOrder = Enum.SortOrder.LayoutOrder
    pageLayout.Padding = UDim.new(0, 8)
    pageLayout.Parent = page

    pages[name] = page
    tabButtons[name] = tabBtn

    tabBtn.MouseButton1Click:Connect(function()
        for _, p in pairs(pages) do p.Visible = false end
        for _, b in pairs(tabButtons) do b.TextColor3 = Color3.fromRGB(120, 120, 130) end
        page.Visible = true
        tabBtn.TextColor3 = Color3.fromRGB(220, 50, 50)
    end)

    return page
end

LoginButton.MouseButton1Click:Connect(function()
    local key = KeyBox.Text:gsub("%s+", ""):lower()
    if ValidKeys[key] then
        AuthFrame:Destroy()
        MainFrame.Visible = true
    else
        KeyBox.Text = ""
        KeyBox.PlaceholderText = "Неверный ключ!"
        task.wait(1.5)
        KeyBox.PlaceholderText = "Введите ключ..."
    end
end)

local visualPage = createTab("Visual")
local movementPage = createTab("Movement")
local miscPage = createTab("Misc")

pages["Visual"].Visible = true
tabButtons["Visual"].TextColor3 = Color3.fromRGB(220, 50, 50)

-- Конструктор переключателей
local function createToggle(page, text, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(1, 0, 0, 32)
    frame.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
    frame.BorderSizePixel = 0
    frame.Parent = page

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 4)
    corner.Parent = frame

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.7, 0, 1, 0)
    label.Position = UDim2.new(0, 10, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(180, 180, 190)
    label.TextSize = 12
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = frame

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 36, 0, 18)
    btn.Position = UDim2.new(1, -46, 0.5, -9)
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    btn.Text = ""
    btn.Parent = frame

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(1, 0)
    btnCorner.Parent = btn

    local circle = Instance.new("Frame")
    circle.Size = UDim2.new(0, 14, 0, 14)
    circle.Position = UDim2.new(0, 2, 0.5, -7)
    circle.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
    circle.Parent = btn

    local circleCorner = Instance.new("UICorner")
    circleCorner.CornerRadius = UDim.new(1, 0)
    circleCorner.Parent = circle

    local enabled = false
    btn.MouseButton1Click:Connect(function()
        enabled = not enabled
        if enabled then
            TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(200, 40, 40)}):Play()
            circle:TweenPosition(UDim2.new(1, -16, 0.5, -7), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.15, true)
        else
            TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(40, 40, 50)}):Play()
            circle:TweenPosition(UDim2.new(0, 2, 0.5, -7), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.15, true)
        end
        callback(enabled)
    end)
end

-- Панель настройки скорости
local SpeedPanel = Instance.new("Frame")
SpeedPanel.Size = UDim2.new(0, 220, 0, 70)
SpeedPanel.Position = UDim2.new(0, 70, 0, 100)
SpeedPanel.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
SpeedPanel.BorderSizePixel = 0
SpeedPanel.Visible = false
SpeedPanel.Parent = ScreenGui

local SpeedPanelCorner = Instance.new("UICorner")
SpeedPanelCorner.CornerRadius = UDim.new(0, 6)
SpeedPanelCorner.Parent = SpeedPanel

local SpeedTitle = Instance.new("TextLabel")
SpeedTitle.Size = UDim2.new(1, 0, 0, 25)
SpeedTitle.Position = UDim2.new(0, 10, 0, 0)
SpeedTitle.BackgroundTransparency = 1
SpeedTitle.Text = "Speedhack Config: 32"
SpeedTitle.TextColor3 = Color3.fromRGB(220, 50, 50)
SpeedTitle.TextSize = 12
SpeedTitle.Font = Enum.Font.GothamBold
SpeedTitle.TextXAlignment = Enum.TextXAlignment.Left
SpeedTitle.Parent = SpeedPanel

makeDraggable(SpeedPanel, SpeedTitle)

local SliderBar = Instance.new("Frame")
SliderBar.Size = UDim2.new(0.85, 0, 0, 6)
SliderBar.Position = UDim2.new(0.075, 0, 0.6, 0)
SliderBar.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
SliderBar.BorderSizePixel = 0
SliderBar.Parent = SpeedPanel

local SliderBarCorner = Instance.new("UICorner")
SliderBarCorner.CornerRadius = UDim.new(1, 0)
SliderBarCorner.Parent = SliderBar

local SliderButton = Instance.new("TextButton")
SliderButton.Size = UDim2.new(0, 14, 0, 14)
SliderButton.Position = UDim2.new(0.1, -7, 0.5, -7)
SliderButton.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
SliderButton.Text = ""
SliderButton.Parent = SliderBar

local SliderBtnCorner = Instance.new("UICorner")
SliderBtnCorner.CornerRadius = UDim.new(1, 0)
SliderBtnCorner.Parent = SliderButton

local customSpeed = 32
local speedEnabled = false
local draggingSlider = false

-- Панель ТП Вперёд
local TpForwardPanel = Instance.new("Frame")
TpForwardPanel.Size = UDim2.new(0, 190, 0, 90)
TpForwardPanel.Position = UDim2.new(1, -200, 0, 50)
TpForwardPanel.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
TpForwardPanel.BorderSizePixel = 0
TpForwardPanel.Visible = false
TpForwardPanel.Parent = ScreenGui

local TpForwardCorner = Instance.new("UICorner")
TpForwardCorner.CornerRadius = UDim.new(0, 6)
TpForwardCorner.Parent = TpForwardPanel

makeDraggable(TpForwardPanel, TpForwardPanel)

local TpActionButton = Instance.new("TextButton")
TpActionButton.Size = UDim2.new(0.9, 0, 0, 30)
TpActionButton.Position = UDim2.new(0.05, 0, 0.1, 0)
TpActionButton.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
TpActionButton.TextColor3 = Color3.fromRGB(255, 255, 255)
TpActionButton.Text = "ТП Вперёд"
TpActionButton.TextSize = 13
TpActionButton.Font = Enum.Font.GothamBold
TpActionButton.Parent = TpForwardPanel

local TpActionCorner = Instance.new("UICorner")
TpActionCorner.CornerRadius = UDim.new(0, 4)
TpActionCorner.Parent = TpActionButton

local TpDistTitle = Instance.new("TextLabel")
TpDistTitle.Size = UDim2.new(1, 0, 0, 20)
TpDistTitle.Position = UDim2.new(0, 10, 0, 42)
TpDistTitle.BackgroundTransparency = 1
TpDistTitle.Text = "Дистанция: 15 м"
TpDistTitle.TextColor3 = Color3.fromRGB(200, 200, 210)
TpDistTitle.TextSize = 11
TpDistTitle.Font = Enum.Font.Gotham
TpDistTitle.TextXAlignment = Enum.TextXAlignment.Left
TpDistTitle.Parent = TpForwardPanel

local TpSliderBar = Instance.new("Frame")
TpSliderBar.Size = UDim2.new(0.9, 0, 0, 6)
TpSliderBar.Position = UDim2.new(0.05, 0, 0.78, 0)
TpSliderBar.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
TpSliderBar.BorderSizePixel = 0
TpSliderBar.Parent = TpForwardPanel

local TpSliderBarCorner = Instance.new("UICorner")
TpSliderBarCorner.CornerRadius = UDim.new(1, 0)
TpSliderBarCorner.Parent = TpSliderBar

local TpSliderBtn = Instance.new("TextButton")
TpSliderBtn.Size = UDim2.new(0, 14, 0, 14)
TpSliderBtn.Position = UDim2.new(0.1, -7, 0.5, -7)
TpSliderBtn.BackgroundColor3 = Color3.fromRGB(220, 50, 50)
TpSliderBtn.Text = ""
TpSliderBtn.Parent = TpSliderBar

local TpSliderBtnCorner = Instance.new("UICorner")
TpSliderBtnCorner.CornerRadius = UDim.new(1, 0)
TpSliderBtnCorner.Parent = TpSliderBtn

local tpDistance = 15
local draggingTpSlider = false

TpActionButton.MouseButton1Click:Connect(function()
    local char = LocalPlayer.Character
    if char and char:FindFirstChild("HumanoidRootPart") then
        local hrp = char.HumanoidRootPart
        hrp.CFrame = hrp.CFrame + (hrp.CFrame.LookVector * tpDistance)
    end
end)

SliderButton.MouseButton1Down:Connect(function() draggingSlider = true end)
TpSliderBtn.MouseButton1Down:Connect(function() draggingTpSlider = true end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        draggingSlider = false
        draggingTpSlider = false
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if draggingSlider and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local mousePos = UserInputService:GetMouseLocation().X
        local barPos = SliderBar.AbsolutePosition.X
        local barSize = SliderBar.AbsoluteSize.X
        local percent = math.clamp((mousePos - barPos) / barSize, 0, 1)
        SliderButton.Position = UDim2.new(percent, -7, 0.5, -7)
        customSpeed = math.floor(16 + (percent * 150))
        SpeedTitle.Text = "Speedhack Config: " .. customSpeed
    end

    if draggingTpSlider and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local mousePos = UserInputService:GetMouseLocation().X
        local barPos = TpSliderBar.AbsolutePosition.X
        local barSize = TpSliderBar.AbsoluteSize.X
        local percent = math.clamp((mousePos - barPos) / barSize, 0, 1)
        TpSliderBtn.Position = UDim2.new(percent, -7, 0.5, -7)
        tpDistance = math.floor(5 + (percent * 95))
        TpDistTitle.Text = "Дистанция: " .. tpDistance .. " м"
    end
end)

-- Панель телепортации
local TpPanel = Instance.new("Frame")
TpPanel.Size = UDim2.new(0, 240, 0, 260)
TpPanel.Position = UDim2.new(0, 310, 0, 100)
TpPanel.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
TpPanel.BorderSizePixel = 0
TpPanel.Visible = false
TpPanel.Parent = ScreenGui

local TpPanelCorner = Instance.new("UICorner")
TpPanelCorner.CornerRadius = UDim.new(0, 6)
TpPanelCorner.Parent = TpPanel

local TpTitle = Instance.new("TextLabel")
TpTitle.Size = UDim2.new(1, 0, 0, 30)
TpTitle.Position = UDim2.new(0, 10, 0, 0)
TpTitle.BackgroundTransparency = 1
TpTitle.Text = "Teleport to Player"
TpTitle.TextColor3 = Color3.fromRGB(220, 50, 50)
TpTitle.TextSize = 12
TpTitle.Font = Enum.Font.GothamBold
TpTitle.TextXAlignment = Enum.TextXAlignment.Left
TpTitle.Parent = TpPanel

makeDraggable(TpPanel, TpTitle)

local TpScroll = Instance.new("ScrollingFrame")
TpScroll.Size = UDim2.new(1, -20, 1, -40)
TpScroll.Position = UDim2.new(0, 10, 0, 35)
TpScroll.BackgroundTransparency = 1
TpScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
TpScroll.ScrollBarThickness = 3
TpScroll.Parent = TpPanel

local TpListLayout = Instance.new("UIListLayout")
TpListLayout.SortOrder = Enum.SortOrder.LayoutOrder
TpListLayout.Padding = UDim.new(0, 5)
TpListLayout.Parent = TpScroll

local function updateTpList()
    for _, child in ipairs(TpScroll:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local pBtn = Instance.new("TextButton")
            pBtn.Size = UDim2.new(1, 0, 0, 28)
            pBtn.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
            pBtn.TextColor3 = Color3.fromRGB(200, 200, 210)
            pBtn.Text = player.Name
            pBtn.TextSize = 12
            pBtn.Font = Enum.Font.Gotham
            pBtn.Parent = TpScroll

            local pCorner = Instance.new("UICorner")
            pCorner.CornerRadius = UDim.new(0, 4)
            pCorner.Parent = pBtn

            pBtn.MouseButton1Click:Connect(function()
                local targetChar = player.Character
                local localChar = LocalPlayer.Character
                if targetChar and targetChar:FindFirstChild("HumanoidRootPart") and localChar and localChar:FindFirstChild("HumanoidRootPart") then
                    localChar.HumanoidRootPart.CFrame = targetChar.HumanoidRootPart.CFrame + Vector3.new(0, 3, 0)
                end
            end)
        end
    end
    TpScroll.CanvasSize = UDim2.new(0, 0, 0, TpListLayout.AbsoluteContentSize.Y)
end

Players.PlayerAdded:Connect(function() if TpPanel.Visible then updateTpList() end end)
Players.PlayerRemoving:Connect(function() if TpPanel.Visible then updateTpList() end end)

-- Панель убийства
local KillPanel = Instance.new("Frame")
KillPanel.Size = UDim2.new(0, 240, 0, 260)
KillPanel.Position = UDim2.new(0, 560, 0, 100)
KillPanel.BackgroundColor3 = Color3.fromRGB(18, 18, 22)
KillPanel.BorderSizePixel = 0
KillPanel.Visible = false
KillPanel.Parent = ScreenGui

local KillPanelCorner = Instance.new("UICorner")
KillPanelCorner.CornerRadius = UDim.new(0, 6)
KillPanelCorner.Parent = KillPanel

local KillTitle = Instance.new("TextLabel")
KillTitle.Size = UDim2.new(1, 0, 0, 30)
KillTitle.Position = UDim2.new(0, 10, 0, 0)
KillTitle.BackgroundTransparency = 1
KillTitle.Text = "Kill Menu"
KillTitle.TextColor3 = Color3.fromRGB(220, 50, 50)
KillTitle.TextSize = 12
KillTitle.Font = Enum.Font.GothamBold
KillTitle.TextXAlignment = Enum.TextXAlignment.Left
KillTitle.Parent = KillPanel

makeDraggable(KillPanel, KillTitle)

local KillScroll = Instance.new("ScrollingFrame")
KillScroll.Size = UDim2.new(1, -20, 1, -40)
KillScroll.Position = UDim2.new(0, 10, 0, 35)
KillScroll.BackgroundTransparency = 1
KillScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
KillScroll.ScrollBarThickness = 3
KillScroll.Parent = KillPanel

local KillListLayout = Instance.new("UIListLayout")
KillListLayout.SortOrder = Enum.SortOrder.LayoutOrder
KillListLayout.Padding = UDim.new(0, 5)
KillListLayout.Parent = KillScroll

local function updateKillList()
    for _, child in ipairs(KillScroll:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local pBtn = Instance.new("TextButton")
            pBtn.Size = UDim2.new(1, 0, 0, 28)
            pBtn.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
            pBtn.TextColor3 = Color3.fromRGB(200, 200, 210)
            pBtn.Text = player.Name
            pBtn.TextSize = 12
            pBtn.Font = Enum.Font.Gotham
            pBtn.Parent = KillScroll

            local pCorner = Instance.new("UICorner")
            pCorner.CornerRadius = UDim.new(0, 4)
            pCorner.Parent = pBtn

            pBtn.MouseButton1Click:Connect(function()
                local targetChar = player.Character
                if targetChar and targetChar:FindFirstChild("Humanoid") then
                    targetChar.Humanoid.Health = 0
                end
            end)
        end
    end
    KillScroll.CanvasSize = UDim2.new(0, 0, 0, KillListLayout.AbsoluteContentSize.Y)
end

Players.PlayerAdded:Connect(function() if KillPanel.Visible then updateKillList() end end)
Players.PlayerRemoving:Connect(function() if KillPanel.Visible then updateKillList() end end)

-- Переменные функций Visual
local boxEnabled = false
local skeletonEnabled = false
local tracersEnabled = false
local infoEnabled = false
local outlineEnabled = false
local healthBarEnabled = false
local snaplinesEnabled = false

-- Переменные Movement & Misc
local flyEnabled = false
local infJumpEnabled = false
local noclipEnabled = false
local godmodeEnabled = false
local invisibilityEnabled = false
local fullbrightEnabled = false
local noFogEnabled = false
local spinbotEnabled = false
local crosshairEnabled = false
local spinSpeed = 60

-- Кастомный прицел (Crosshair)
local crosshairLines = {
    Horizontal = Drawing.new("Line"),
    Vertical = Drawing.new("Line")
}
crosshairLines.Horizontal.Color = Color3.fromRGB(250, 50, 50)
crosshairLines.Horizontal.Thickness = 1.5
crosshairLines.Horizontal.Visible = false
crosshairLines.Vertical.Color = Color3.fromRGB(250, 50, 50)
crosshairLines.Vertical.Thickness = 1.5
crosshairLines.Vertical.Visible = false

RunService.RenderStepped:Connect(function()
    if crosshairEnabled then
        local center = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
        crosshairLines.Horizontal.From = center - Vector2.new(8, 0)
        crosshairLines.Horizontal.To = center + Vector2.new(8, 0)
        crosshairLines.Horizontal.Visible = true

        crosshairLines.Vertical.From = center - Vector2.new(0, 8)
        crosshairLines.Vertical.To = center + Vector2.new(0, 8)
        crosshairLines.Vertical.Visible = true
    else
        crosshairLines.Horizontal.Visible = false
        crosshairLines.Vertical.Visible = false
    end
end)

-- Таблица связи суставов для скелета (R6 и R15)
local R6Joints = {
    {"Head", "Torso"},
    {"Torso", "Left Arm"},
    {"Torso", "Right Arm"},
    {"Torso", "Left Leg"},
    {"Torso", "Right Leg"}
}

local R15Joints = {
    {"Head", "UpperTorso"},
    {"UpperTorso", "LowerTorso"},
    {"UpperTorso", "LeftUpperArm"},
    {"LeftUpperArm", "LeftLowerArm"},
    {"LeftLowerArm", "LeftHand"},
    {"UpperTorso", "RightUpperArm"},
    {"RightUpperArm", "RightLowerArm"},
    {"RightLowerArm", "RightHand"},
    {"LowerTorso", "LeftUpperLeg"},
    {"LeftUpperLeg", "LeftLowerLeg"},
    {"LeftLowerLeg", "LeftFoot"},
    {"LowerTorso", "RightUpperLeg"},
    {"RightUpperLeg", "RightLowerLeg"},
    {"RightLowerLeg", "RightFoot"}
}

-- ESP Кэш
local espCache = {}

local function createESP(player)
    if player == LocalPlayer then return end

    local drawings = {
        Box = Drawing.new("Square"),
        Tracer = Drawing.new("Line"),
        Snapline = Drawing.new("Line"),
        Name = Drawing.new("Text"),
        Info = Drawing.new("Text"),
        HealthBarOutline = Drawing.new("Square"),
        HealthBar = Drawing.new("Square"),
        Skeleton = {}
    }

    drawings.Box.Visible = false
    drawings.Box.Color = Color3.fromRGB(220, 50, 50)
    drawings.Box.Thickness = 1.5
    drawings.Box.Filled = false

    drawings.Tracer.Visible = false
    drawings.Tracer.Color = Color3.fromRGB(220, 50, 50)
    drawings.Tracer.Thickness = 1

    drawings.Snapline.Visible = false
    drawings.Snapline.Color = Color3.fromRGB(255, 255, 255)
    drawings.Snapline.Thickness = 1

    drawings.Name.Visible = false
    drawings.Name.Color = Color3.fromRGB(255, 255, 255)
    drawings.Name.Size = 13
    drawings.Name.Center = true
    drawings.Name.Outline = true

    drawings.Info.Visible = false
    drawings.Info.Color = Color3.fromRGB(200, 200, 200)
    drawings.Info.Size = 12
    drawings.Info.Center = true
    drawings.Info.Outline = true

    drawings.HealthBarOutline.Visible = false
    drawings.HealthBarOutline.Color = Color3.fromRGB(0, 0, 0)
    drawings.HealthBarOutline.Thickness = 1
    drawings.HealthBarOutline.Filled = true

    drawings.HealthBar.Visible = false
    drawings.HealthBar.Color = Color3.fromRGB(50, 220, 50)
    drawings.HealthBar.Thickness = 1
    drawings.HealthBar.Filled = true

    for i = 1, 15 do
        local line = Drawing.new("Line")
        line.Visible = false
        line.Color = Color3.fromRGB(255, 255, 255)
        line.Thickness = 1.5
        table.insert(drawings.Skeleton, line)
    end

    espCache[player] = drawings
end

for _, p in ipairs(Players:GetPlayers()) do createESP(p) end
Players.PlayerAdded:Connect(createESP)

Players.PlayerRemoving:Connect(function(p)
    if espCache[p] then
        espCache[p].Box:Remove()
        espCache[p].Tracer:Remove()
        espCache[p].Snapline:Remove()
        espCache[p].Name:Remove()
        espCache[p].Info:Remove()
        espCache[p].HealthBarOutline:Remove()
        espCache[p].HealthBar:Remove()
        for _, line in ipairs(espCache[p].Skeleton) do
            line:Remove()
        end
        espCache[p] = nil
    end
end)

-- Основной цикл рендеринга Visual
RunService.RenderStepped:Connect(function()
    for player, data in pairs(espCache) do
        local char = player.Character
        local rootPart = char and char:FindFirstChild("HumanoidRootPart")
        local humanoid = char and char:FindFirstChild("Humanoid")

        if rootPart and humanoid and humanoid.Health > 0 then
            local pos, onScreen = Camera:WorldToViewportPoint(rootPart.Position)

            if onScreen then
                local size = math.clamp(2000 / pos.Z, 10, 500)
                local boxSize = Vector2.new(size * 0.6, size)
                local boxPos = Vector2.new(pos.X - boxSize.X / 2, pos.Y - boxSize.Y / 2)

                data.Box.Size = boxSize
                data.Box.Position = boxPos
                data.Box.Visible = boxEnabled

                if tracersEnabled then
                    data.Tracer.From = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y)
                    data.Tracer.To = Vector2.new(pos.X, pos.Y)
                    data.Tracer.Visible = true
                else
                    data.Tracer.Visible = false
                end

                if snaplinesEnabled then
                    data.Snapline.From = Vector2.new(Camera.ViewportSize.X / 2, Camera.ViewportSize.Y / 2)
                    data.Snapline.To = Vector2.new(pos.X, pos.Y)
                    data.Snapline.Visible = true
                else
                    data.Snapline.Visible = false
                end

                if healthBarEnabled then
                    local hpPercent = math.clamp(humanoid.Health / humanoid.MaxHealth, 0, 1)
                    local barHeight = boxSize.Y * hpPercent

                    data.HealthBarOutline.Size = Vector2.new(4, boxSize.Y + 2)
                    data.HealthBarOutline.Position = Vector2.new(boxPos.X - 8, boxPos.Y - 1)
                    data.HealthBarOutline.Visible = true

                    data.HealthBar.Size = Vector2.new(2, barHeight)
                    data.HealthBar.Position = Vector2.new(boxPos.X - 7, boxPos.Y + (boxSize.Y - barHeight))
                    data.HealthBar.Color = Color3.fromRGB(255 - (hpPercent * 255), hpPercent * 255, 50)
                    data.HealthBar.Visible = true
                else
                    data.HealthBarOutline.Visible = false
                    data.HealthBar.Visible = false
                end

                if infoEnabled then
                    data.Name.Text = player.Name
                    data.Name.Position = Vector2.new(pos.X, boxPos.Y - 16)
                    data.Name.Visible = true

                    local distance = math.floor((Camera.CFrame.Position - rootPart.Position).Magnitude)
                    local hp = math.floor(humanoid.Health)
                    data.Info.Text = string.format("[%d HP] [%dm]", hp, distance)
                    data.Info.Position = Vector2.new(pos.X, boxPos.Y + boxSize.Y + 2)
                    data.Info.Visible = true
                else
                    data.Name.Visible = false
                    data.Info.Visible = false
                end

                if skeletonEnabled then
                    local joints = (humanoid.RigType == Enum.HumanoidRigType.R15) and R15Joints or R6Joints
                    local lineIndex = 1

                    for _, pair in ipairs(joints) do
                        local partA = char:FindFirstChild(pair[1])
                        local partB = char:FindFirstChild(pair[2])

                        if partA and partB then
                            local posA, visA = Camera:WorldToViewportPoint(partA.Position)
                            local posB, visB = Camera:WorldToViewportPoint(partB.Position)

                            if visA and visB then
                                local line = data.Skeleton[lineIndex]
                                line.From = Vector2.new(posA.X, posA.Y)
                                line.To = Vector2.new(posB.X, posB.Y)
                                line.Visible = true
                                lineIndex = lineIndex + 1
                            end
                        end
                    end

                    for i = lineIndex, #data.Skeleton do
                        data.Skeleton[i].Visible = false
                    end
                else
                    for _, line in ipairs(data.Skeleton) do
                        line.Visible = false
                    end
                end
            else
                data.Box.Visible = false
                data.Tracer.Visible = false
                data.Snapline.Visible = false
                data.Name.Visible = false
                data.Info.Visible = false
                data.HealthBarOutline.Visible = false
                data.HealthBar.Visible = false
                for _, l in ipairs(data.Skeleton) do l.Visible = false end
            end
        else
            data.Box.Visible = false
            data.Tracer.Visible = false
            data.Snapline.Visible = false
            data.Name.Visible = false
            data.Info.Visible = false
            data.HealthBarOutline.Visible = false
            data.HealthBar.Visible = false
            for _, l in ipairs(data.Skeleton) do l.Visible = false end
        end
    end
end)

-- Model Chams
RunService.RenderStepped:Connect(function()
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local hl = p.Character:FindFirstChild("NetcomHighlight")
            if outlineEnabled then
                if not hl then
                    hl = Instance.new("Highlight")
                    hl.Name = "NetcomHighlight"
                    hl.FillColor = Color3.fromRGB(220, 40, 40)
                    hl.OutlineColor = Color3.fromRGB(255, 255, 255)
                    hl.FillTransparency = 0.4
                    hl.OutlineTransparency = 0
                    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                    hl.Parent = p.Character
                end
            else
                if hl then hl:Destroy() end
            end
        end
    end
end)

-- Movement: Speedhack
RunService.Heartbeat:Connect(function()
    if speedEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid.WalkSpeed = customSpeed
    end
end)

-- Movement: Fly
RunService.RenderStepped:Connect(function()
    if flyEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local hrp = LocalPlayer.Character.HumanoidRootPart
        hrp.Velocity = Vector3.new(hrp.Velocity.X, 1, hrp.Velocity.Z)

        if UserInputService:IsKeyDown(Enum.KeyCode.W) then hrp.CFrame = hrp.CFrame + (Camera.CFrame.LookVector * 1.2) end
        if UserInputService:IsKeyDown(Enum.KeyCode.S) then hrp.CFrame = hrp.CFrame - (Camera.CFrame.LookVector * 1.2) end
        if UserInputService:IsKeyDown(Enum.KeyCode.A) then hrp.CFrame = hrp.CFrame - (Camera.CFrame.RightVector * 1.2) end
        if UserInputService:IsKeyDown(Enum.KeyCode.D) then hrp.CFrame = hrp.CFrame + (Camera.CFrame.RightVector * 1.2) end
    end
end)

-- Movement: Infinite Jump
UserInputService.JumpRequest:Connect(function()
    if infJumpEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end)

-- Movement: Noclip
RunService.Stepped:Connect(function()
    if noclipEnabled and LocalPlayer.Character then
        for _, part in ipairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

-- Movement: Godmode
RunService.Heartbeat:Connect(function()
    if godmodeEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
        local humanoid = LocalPlayer.Character.Humanoid
        humanoid.MaxHealth = math.huge
        humanoid.Health = math.huge
    end
end)

-- Movement: Invisibility
RunService.RenderStepped:Connect(function()
    local char = LocalPlayer.Character
    if char then
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                part.LocalTransparencyModifier = invisibilityEnabled and 1 or 0
            elseif part:IsA("Decal") then
                part.Transparency = invisibilityEnabled and 1 or 0
            end
        end
    end
end)

-- Misc: Fullbright & No Fog
RunService.RenderStepped:Connect(function()
    if fullbrightEnabled then
        Lighting.Brightness = 2
        Lighting.ClockTime = 14
        Lighting.GlobalShadows = false
    end

    if noFogEnabled then
        Lighting.FogEnd = 9e9
        Lighting.FogStart = 0
        for _, v in ipairs(Lighting:GetChildren()) do
            if v:IsA("Atmosphere") then v.Density = 0 end
        end
    end
end)

-- Misc: Spinbot
RunService.RenderStepped:Connect(function()
    if spinbotEnabled and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local hrp = LocalPlayer.Character.HumanoidRootPart
        hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(spinSpeed), 0)
    end
end)

-- Инициализация элементов управления во вкладках
createToggle(visualPage, "Box ESP", function(v) boxEnabled = v end)
createToggle(visualPage, "Skeleton ESP", function(v) skeletonEnabled = v end)
createToggle(visualPage, "Model Chams", function(v) outlineEnabled = v end)
createToggle(visualPage, "Health Bar ESP", function(v) healthBarEnabled = v end)
createToggle(visualPage, "Tracers", function(v) tracersEnabled = v end)
createToggle(visualPage, "Snaplines", function(v) snaplinesEnabled = v end)
createToggle(visualPage, "Info (HP & Dist)", function(v) infoEnabled = v end)

createToggle(movementPage, "Speedhack", function(v) speedEnabled = v SpeedPanel.Visible = v end)
createToggle(movementPage, "TP Forward (ТП Вперёд)", function(v) TpForwardPanel.Visible = v end)
createToggle(movementPage, "Teleport Menu", function(v) TpPanel.Visible = v if v then updateTpList() end end)
createToggle(movementPage, "Kill Menu", function(v) KillPanel.Visible = v if v then updateKillList() end end)
createToggle(movementPage, "Fly", function(v) flyEnabled = v end)
createToggle(movementPage, "Infinite Jump", function(v) infJumpEnabled = v end)
createToggle(movementPage, "Noclip", function(v) noclipEnabled = v end)
createToggle(movementPage, "Godmode (Бессмертие)", function(v) godmodeEnabled = v end)
createToggle(movementPage, "Invisibility", function(v) invisibilityEnabled = v end)

createToggle(miscPage, "Custom Crosshair", function(v) crosshairEnabled = v end)
createToggle(miscPage, "Fullbright", function(v) fullbrightEnabled = v end)
createToggle(miscPage, "No Fog (Без тумана)", function(v) noFogEnabled = v end)
createToggle(miscPage, "Spinbot", function(v) spinbotEnabled = v end)
