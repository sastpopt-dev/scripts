local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CoreGui = game:GetService("CoreGui")

local LP = Players.LocalPlayer
local TS = TweenService
local UIS = UserInputService

local function GetGuiParent()
    local ok, cg = pcall(function() return CoreGui end)
    if ok and cg then return cg end
    return LP:WaitForChild("PlayerGui")
end
local GUIPARENT = GetGuiParent()

local Hooks = {
    onToggle = function(id, value) end,
    onSlider = function(id, value) end,
    onTheme = function(theme, accent) end,
    onLang = function(code) end,
    onAction = function(tab) end,
}

local State = {
    Lang = "RU",
    Theme = "purple",
    AccentName = "purple",
    Corner = 18,
    MenuVisible = false,
}
local LOC = {
    RU = {
        title = "sAs_pop",
        choose = "Выберите язык",
        sub = "sAs_pop · ULTIMATE v7",
        ru = "Русский",
        en = "English",
        tabs = { main = "Главная", visuals = "Визуал", aim = "Аим", misc = "Прочее", configs = "Конфиги", settings = "Настройки" },
        sections = { preview = "LIVE PREVIEW", toggles = "Переключатели", sliders = "Ползунки", themes = "Темы оформления", accent = "Акцентный цвет", corner = "Радиус скругления", lang = "Язык" },
        rows = {
            espPlayers = "ESP игроки", espMonsters = "ESP монстры", espLoot = "ESP лут",
            chams = "Chams", chamsPlayers = "Chams игроки", chamsMonsters = "Chams монстры",
            aim = "Включить аим", aimCircle = "Круг аима",
            speed = "Скорость", fov = "FOV", smooth = "Плавность", size = "Размер ESP",
            themeGlass = "Жидкое стекло", themePurple = "Тёмно-фиолетовый", themeDark = "Тёмный", themeLight = "Светлый",
            previewHint = "Крути мышкой / пальцем",
        },
    },
    EN = {
        title = "sAs_pop",
        choose = "Choose language",
        sub = "sAs_pop · ULTIMATE v7",
        ru = "Русский",
        en = "English",
        tabs = { main = "Main", visuals = "Visuals", aim = "Aim", misc = "Misc", configs = "Configs", settings = "Settings" },
        sections = { preview = "LIVE PREVIEW", toggles = "Toggles", sliders = "Sliders", themes = "Themes", accent = "Accent color", corner = "Corner radius", lang = "Language" },
        rows = {
            espPlayers = "ESP players", espMonsters = "ESP monsters", espLoot = "ESP loot",
            chams = "Chams", chamsPlayers = "Chams players", chamsMonsters = "Chams monsters",
            aim = "Enable aim", aimCircle = "Aim circle",
            speed = "Speed", fov = "FOV", smooth = "Smoothness", size = "ESP size",
            themeGlass = "Liquid Glass", themePurple = "Dark Purple", themeDark = "Dark", themeLight = "Light",
            previewHint = "Drag with mouse / finger",
        },
    },
}

local function T(key)
    local lang = LOC[State.Lang] or LOC.RU
    local cur = lang
    for part in string.gmatch(key, "[^%.]+") do cur = cur and cur[part] end
    if cur == nil then
        cur = LOC.RU
        for part in string.gmatch(key, "[^%.]+") do cur = cur and cur[part] end
    end
    return cur or key
end
local PALETTES = {
    glass = {
        bg = Color3.fromRGB(20, 24, 48), bgTrans = 0.35,
        glass = Color3.fromRGB(255, 255, 255), glassTrans = 0.42,
        card = Color3.fromRGB(255, 255, 255), cardTrans = 0.55,
        border = Color3.fromRGB(255, 255, 255), borderTrans = 0.65,
        text = Color3.fromRGB(245, 247, 255), muted = Color3.fromRGB(190, 200, 230),
        accent = Color3.fromRGB(120, 200, 255), accent2 = Color3.fromRGB(80, 140, 255),
    },
    purple = {
        bg = Color3.fromRGB(16, 12, 26), bgTrans = 0.08,
        glass = Color3.fromRGB(22, 16, 36), glassTrans = 0.1,
        card = Color3.fromRGB(26, 20, 42), cardTrans = 0.12,
        border = Color3.fromRGB(157, 78, 221), borderTrans = 0.35,
        text = Color3.fromRGB(242, 238, 252), muted = Color3.fromRGB(170, 160, 200),
        accent = Color3.fromRGB(157, 78, 221), accent2 = Color3.fromRGB(92, 52, 220),
    },
    dark = {
        bg = Color3.fromRGB(18, 18, 22), bgTrans = 0.06,
        glass = Color3.fromRGB(24, 24, 30), glassTrans = 0.1,
        card = Color3.fromRGB(28, 28, 34), cardTrans = 0.12,
        border = Color3.fromRGB(90, 95, 110), borderTrans = 0.5,
        text = Color3.fromRGB(245, 246, 250), muted = Color3.fromRGB(150, 155, 170),
        accent = Color3.fromRGB(59, 130, 246), accent2 = Color3.fromRGB(30, 80, 200),
    },
    light = {
        bg = Color3.fromRGB(242, 242, 247), bgTrans = 0.1,
        glass = Color3.fromRGB(255, 255, 255), glassTrans = 0.25,
        card = Color3.fromRGB(255, 255, 255), cardTrans = 0.35,
        border = Color3.fromRGB(180, 170, 220), borderTrans = 0.6,
        text = Color3.fromRGB(20, 20, 25), muted = Color3.fromRGB(90, 84, 120),
        accent = Color3.fromRGB(124, 58, 237), accent2 = Color3.fromRGB(91, 33, 182),
    },
}

local ACCENTS = {
    purple = Color3.fromRGB(157, 78, 221),
    blue   = Color3.fromRGB(59, 130, 246),
    pink   = Color3.fromRGB(236, 72, 153),
    teal   = Color3.fromRGB(20, 184, 166),
    green  = Color3.fromRGB(34, 197, 94),
    orange = Color3.fromRGB(249, 115, 22),
}
local ThemeRegistry = {
    bg = {}, panels = {}, cards = {}, texts = {}, muted = {}, strokes = {}, accents = {}, accentFills = {}, corners = {},
}

local function reg(list, inst) table.insert(list, inst); return inst end

local function new(class, props, parent)
    local i = Instance.new(class)
    for k, v in pairs(props or {}) do i[k] = v end
    if parent then i.Parent = parent end
    return i
end

local function applyTheme()
    local p = PALETTES[State.Theme] or PALETTES.purple
    local acc = ACCENTS[State.AccentName] or p.accent
    local ti = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    for _, f in ipairs(ThemeRegistry.bg) do
        TS:Create(f, ti, { BackgroundColor3 = p.bg, BackgroundTransparency = p.bgTrans }):Play()
    end
    for _, f in ipairs(ThemeRegistry.panels) do
        TS:Create(f, ti, { BackgroundColor3 = p.glass, BackgroundTransparency = p.glassTrans }):Play()
    end
    for _, f in ipairs(ThemeRegistry.cards) do
        TS:Create(f, ti, { BackgroundColor3 = p.card, BackgroundTransparency = p.cardTrans }):Play()
    end
    for _, l in ipairs(ThemeRegistry.texts) do
        TS:Create(l, ti, { TextColor3 = p.text }):Play()
    end
    for _, l in ipairs(ThemeRegistry.muted) do
        TS:Create(l, ti, { TextColor3 = p.muted }):Play()
    end
    for _, s in ipairs(ThemeRegistry.strokes) do
        TS:Create(s, ti, { Color = p.border, Transparency = p.borderTrans }):Play()
    end
    for _, f in ipairs(ThemeRegistry.accents) do
        TS:Create(f, ti, { BackgroundColor3 = acc }):Play()
    end
    for _, s in ipairs(ThemeRegistry.accentFills) do
        TS:Create(s, ti, { Color = acc }):Play()
    end
    for _, c in ipairs(ThemeRegistry.corners) do
        TS:Create(c, ti, { CornerRadius = UDim.new(0, State.Corner) }):Play()
    end
    Hooks.onTheme(State.Theme, State.AccentName)
end
local function addCorner(parent, radius)
    local c = new("UICorner", { CornerRadius = UDim.new(0, radius or State.Corner) }, parent)
    reg(ThemeRegistry.corners, c)
    return c
end

local function addStroke(parent, color, trans, thick)
    local s = new("UIStroke", { Color = color, Transparency = trans or 0.5, Thickness = thick or 1 }, parent)
    reg(ThemeRegistry.strokes, s)
    return s
end

local function makeToggle(parent, key, labelKey, initial, order)
    local card = new("Frame", { Size = UDim2.new(1, 0, 0, 48), BackgroundColor3 = PALETTES[State.Theme].card, BackgroundTransparency = 0.2, BorderSizePixel = 0, LayoutOrder = order, ClipsDescendants = true }, parent)
    addCorner(card); reg(ThemeRegistry.cards, card); addStroke(card, PALETTES[State.Theme].border, 0.5, 1)

    local lbl = new("TextLabel", { Size = UDim2.new(1, -70, 1, 0), Position = UDim2.new(0, 14, 0, 0), BackgroundTransparency = 1, Text = T("rows." .. labelKey), Font = Enum.Font.GothamMedium, TextSize = 13, TextColor3 = PALETTES[State.Theme].text, TextXAlignment = Enum.TextXAlignment.Left }, card)
    reg(ThemeRegistry.texts, lbl)

    local sw = new("Frame", { Size = UDim2.new(0, 40, 0, 22), Position = UDim2.new(1, -54, 0.5, -11), BackgroundColor3 = initial and PALETTES[State.Theme].accent or Color3.fromRGB(110, 110, 125), BorderSizePixel = 0 }, card)
    addCorner(sw, 11)
    local knob = new("Frame", { Size = UDim2.new(0, 16, 0, 16), Position = initial and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 3, 0.5, -8), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 }, sw)
    addCorner(knob, 8)

    local btn = new("TextButton", { Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "" }, card)
    btn.MouseButton1Click:Connect(function()
        initial = not initial
        TS:Create(knob, TweenInfo.new(0.2), { Position = initial and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 3, 0.5, -8) }):Play()
        TS:Create(sw, TweenInfo.new(0.2), { BackgroundColor3 = initial and ACCENTS[State.AccentName] or Color3.fromRGB(110, 110, 125) }):Play()
        Hooks.onToggle(key, initial)
    end)
    return card
end
local function makeSlider(parent, key, labelKey, min, max, value, order)
    local card = new("Frame", { Size = UDim2.new(1, 0, 0, 60), BackgroundColor3 = PALETTES[State.Theme].card, BackgroundTransparency = 0.2, BorderSizePixel = 0, LayoutOrder = order, ClipsDescendants = true }, parent)
    addCorner(card); reg(ThemeRegistry.cards, card); addStroke(card, PALETTES[State.Theme].border, 0.5, 1)

    local lbl = new("TextLabel", { Size = UDim2.new(1, -70, 0, 20), Position = UDim2.new(0, 14, 0, 6), BackgroundTransparency = 1, Text = T("rows." .. labelKey), Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = PALETTES[State.Theme].text, TextXAlignment = Enum.TextXAlignment.Left }, card)
    reg(ThemeRegistry.texts, lbl)
    local valLbl = new("TextLabel", { Size = UDim2.new(0, 50, 0, 20), Position = UDim2.new(1, -64, 0, 6), BackgroundTransparency = 1, Text = tostring(value), Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = PALETTES[State.Theme].accent, TextXAlignment = Enum.TextXAlignment.Right }, card)
    reg(ThemeRegistry.texts, valLbl)

    local bar = new("Frame", { Size = UDim2.new(1, -28, 0, 4), Position = UDim2.new(0, 14, 1, -16), BackgroundColor3 = Color3.fromRGB(80, 80, 100), BackgroundTransparency = 0.4, BorderSizePixel = 0 }, card)
    addCorner(bar, 2)
    local fill = new("Frame", { Size = UDim2.new((value - min) / (max - min), 0, 1, 0), BackgroundColor3 = PALETTES[State.Theme].accent, BorderSizePixel = 0 }, bar)
    addCorner(fill, 2); reg(ThemeRegistry.accents, fill)
    local knob = new("Frame", { Size = UDim2.new(0, 12, 0, 12), Position = UDim2.new((value - min) / (max - min), -6, 0.5, -6), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 }, bar)
    addCorner(knob, 6)

    local dragging = false
    local function setX(x)
        local rel = math.clamp((x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        local v = math.floor((min + rel * (max - min)) + 0.5)
        v = math.clamp(v, min, max)
        value = v
        fill.Size = UDim2.new((v - min) / (max - min), 0, 1, 0)
        knob.Position = UDim2.new((v - min) / (max - min), -6, 0.5, -6)
        valLbl.Text = tostring(v)
        Hooks.onSlider(key, v)
    end
    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true; setX(input.Position.X)
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            setX(input.Position.X)
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    return card
end
local gui = new("ScreenGui", { Name = "sAs_pop_UI", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 1000 }, GUIPARENT)

local backdrop = new("Frame", { Name = "Backdrop", Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(5, 4, 10), BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false, ZIndex = 50 }, gui)
reg(ThemeRegistry.bg, backdrop)

local main = new("Frame", { Name = "MainFrame", Size = UDim2.new(0, 580, 0, 370), Position = UDim2.new(0.5, 0, 0.5, 0), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = PALETTES[State.Theme].glass, BackgroundTransparency = 0.15, BorderSizePixel = 0, ClipsDescendants = true, Active = true, Visible = false, ZIndex = 60 }, gui)
addCorner(main); reg(ThemeRegistry.panels, main); addStroke(main, PALETTES[State.Theme].border, 0.35, 1.5)

local mainScale = new("UIScale", { Scale = 0.85 }, main)

local sidebar = new("Frame", { Name = "Sidebar", Size = UDim2.new(0, 155, 1, 0), BackgroundColor3 = PALETTES[State.Theme].glass, BackgroundTransparency = 0.2, BorderSizePixel = 0, ClipsDescendants = true }, main)
addCorner(sidebar); reg(ThemeRegistry.panels, sidebar)

local brand = new("Frame", { Name = "Brand", Size = UDim2.new(1, -20, 0, 54), Position = UDim2.new(0, 10, 0, 10), BackgroundTransparency = 1 }, sidebar)
local dot = new("Frame", { Size = UDim2.new(0, 32, 0, 32), Position = UDim2.new(0, 0, 0.5, -16), BackgroundColor3 = PALETTES[State.Theme].accent, BorderSizePixel = 0 }, brand)
addCorner(dot, 10); reg(ThemeRegistry.accents, dot)
local brandLbl = new("TextLabel", { Size = UDim2.new(1, -40, 1, 0), Position = UDim2.new(0, 40, 0, 0), BackgroundTransparency = 1, Text = "sAs_pop", Font = Enum.Font.GothamBold, TextSize = 14, TextColor3 = PALETTES[State.Theme].text, TextXAlignment = Enum.TextXAlignment.Left }, brand)
reg(ThemeRegistry.texts, brandLbl)

local nav = new("Frame", { Name = "Nav", Size = UDim2.new(1, -16, 1, -80), Position = UDim2.new(0, 8, 0, 70), BackgroundTransparency = 1 }, sidebar)
new("UIListLayout", { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder }, nav)
local tabsOrder = {"main","visuals","aim","misc","configs","settings"}
local navButtons = {}
local indicator = new("Frame", { Name = "ActiveIndicator", Size = UDim2.new(0, 3, 0, 24), Position = UDim2.new(0, 4, 0, 0), BackgroundColor3 = PALETTES[State.Theme].accent, BorderSizePixel = 0, ZIndex = 2 }, nav)
addCorner(indicator, 2); reg(ThemeRegistry.accents, indicator)

local function makeTabButton(id, icon, labelKey, order)
    local btn = new("TextButton", { Size = UDim2.new(1, 0, 0, 36), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, LayoutOrder = order, ZIndex = 3 }, nav)
    local ic = new("TextLabel", { Size = UDim2.new(0, 22, 1, 0), Position = UDim2.new(0, 10, 0, 0), BackgroundTransparency = 1, Text = icon, Font = Enum.Font.GothamMedium, TextSize = 15, TextColor3 = PALETTES[State.Theme].muted }, btn)
    local lb = new("TextLabel", { Size = UDim2.new(1, -40, 1, 0), Position = UDim2.new(0, 36, 0, 0), BackgroundTransparency = 1, Text = T("tabs." .. labelKey), Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = PALETTES[State.Theme].muted, TextXAlignment = Enum.TextXAlignment.Left }, btn)
    reg(ThemeRegistry.muted, ic); reg(ThemeRegistry.muted, lb)
    btn.MouseButton1Click:Connect(function()
        for _, b in pairs(navButtons) do
            b.icon.TextColor3 = PALETTES[State.Theme].muted
            b.label.TextColor3 = PALETTES[State.Theme].muted
            b.btn.BackgroundTransparency = 1
        end
        ic.TextColor3 = PALETTES[State.Theme].text
        lb.TextColor3 = PALETTES[State.Theme].text
        btn.BackgroundTransparency = 0.85
        indicator.Position = UDim2.new(0, 4, 0, btn.Position.Y.Offset + 6)
        Hooks.onAction(id)
    end)
    navButtons[id] = { btn = btn, icon = ic, label = lb }
    return btn
end

local icons = { main = "⌂", visuals = "◈", aim = "◎", misc = "✦", configs = "◫", settings = "⚙" }
for i, id in ipairs(tabsOrder) do makeTabButton(id, icons[id], id, i) end

local topbar = new("Frame", { Name = "TopBar", Size = UDim2.new(1, -155, 0, 42), Position = UDim2.new(0, 155, 0, 0), BackgroundTransparency = 1, ZIndex = 5 }, main)
local pageTitle = new("TextLabel", { Size = UDim2.new(1, -60, 1, 0), Position = UDim2.new(0, 14, 0, 0), BackgroundTransparency = 1, Text = T("tabs.visuals"), Font = Enum.Font.GothamBold, TextSize = 16, TextColor3 = PALETTES[State.Theme].text, TextXAlignment = Enum.TextXAlignment.Left }, topbar)
reg(ThemeRegistry.texts, pageTitle)

local closeBtn = new("TextButton", { Size = UDim2.new(0, 28, 0, 28), Position = UDim2.new(1, -12, 0.5, 0), AnchorPoint = Vector2.new(1, 0.5), BackgroundColor3 = PALETTES[State.Theme].card, BackgroundTransparency = 0.2, BorderSizePixel = 0, Text = "×", Font = Enum.Font.GothamBold, TextSize = 18, TextColor3 = PALETTES[State.Theme].text, AutoButtonColor = false, ZIndex = 20 }, topbar)
addCorner(closeBtn, 14); addStroke(closeBtn, PALETTES[State.Theme].border, 0.5, 1)
local pages = {}
local pageHolder = new("Frame", { Name = "PageHolder", Size = UDim2.new(1, -155, 1, -42), Position = UDim2.new(0, 155, 0, 42), BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 4 }, main)
for _, id in ipairs(tabsOrder) do
    local sf = new("ScrollingFrame", { Name = id, Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, BorderSizePixel = 0, CanvasSize = UDim2.new(0, 0, 0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y, ScrollingDirection = Enum.ScrollingDirection.Y, ScrollBarThickness = 3, ScrollBarImageColor3 = PALETTES[State.Theme].accent, ClipsDescendants = true, Visible = (id == "visuals") }, pageHolder)
    new("UIPadding", { PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 16), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 12) }, sf)
    new("UIListLayout", { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }, sf)
    pages[id] = sf
end

local function create3DPreview(parent)
    local section = new("TextLabel", { Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1, Text = T("sections.preview"), Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = PALETTES[State.Theme].accent, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 0 }, parent)
    reg(ThemeRegistry.texts, section)

    local vp = new("ViewportFrame", { Size = UDim2.new(1, 0, 0, 175), BackgroundColor3 = PALETTES[State.Theme].bg, BackgroundTransparency = 0.25, BorderSizePixel = 0, ClipsDescendants = true, LayoutOrder = 1 }, parent)
    addCorner(vp); addStroke(vp, PALETTES[State.Theme].border, 0.5, 1)
    vp.Ambient = Color3.fromRGB(170, 170, 190)
    vp.LightColor = Color3.fromRGB(255, 255, 255)

    local world = new("WorldModel", {}, vp)
    local cam = new("Camera", { FieldOfView = 40 }, vp)
    vp.CurrentCamera = cam
    cam.CFrame = CFrame.new(0, 0, -5.5)

    local char = LP.Character or LP.CharacterAdded:Wait()
    char.Archivable = true
    local clone = char:Clone()
    char.Archivable = false
    for _, d in ipairs(clone:GetDescendants()) do
        if d:IsA("Script") or d:IsA("LocalScript") or d:IsA("Sound") then d:Destroy() end
    end
    local h = clone:FindFirstChildOfClass("Humanoid")
    if h then h:ChangeState(Enum.HumanoidStateType.Physics); h.PlatformStand = true end
    clone.Parent = world

    local rootPart = clone:FindFirstChild("HumanoidRootPart")
    local rotX, rotY = 0, math.rad(180)
    local auto = true

    local hl = new("Highlight", { Adornee = clone, FillColor = ACCENTS[State.AccentName], FillTransparency = 0.75, OutlineColor = ACCENTS[State.AccentName], OutlineTransparency = 0, DepthMode = Enum.HighlightDepthMode.AlwaysOnTop, Enabled = true }, clone)
    reg(ThemeRegistry.accentFills, hl)

    local ring = new("Part", { Size = Vector3.new(4, 0.1, 4), Shape = Enum.PartType.Cylinder, Color = ACCENTS[State.AccentName], Material = Enum.Material.Neon, Transparency = 0.15, Anchored = true, CanCollide = false, CFrame = CFrame.new(0, -3.5, 0) * CFrame.Angles(0, 0, math.rad(90)) }, world)
    reg(ThemeRegistry.accents, ring)

    local dragging, lastX, lastY = false, 0, 0
    vp.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true; auto = false
            lastX, lastY = input.Position.X, input.Position.Y
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local dx = input.Position.X - lastX
            local dy = input.Position.Y - lastY
            lastX, lastY = input.Position.X, input.Position.Y
            rotY = rotY + math.rad(dx * 0.6)
            rotX = math.clamp(rotX + math.rad(dy * 0.4), math.rad(-45), math.rad(45))
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
            task.delay(2, function() auto = true end)
        end
    end)

    RunService.RenderStepped:Connect(function(dt)
        if not vp.Parent then return end
        if auto then rotY = rotY + dt * 0.6 end
        local center = clone:GetPivot()
        clone:PivotTo(CFrame.new(center.Position) * CFrame.Angles(rotX, rotY, 0))
    end)

    local hint = new("TextLabel", { Size = UDim2.new(1, 0, 0, 16), Position = UDim2.new(0, 0, 1, -20), BackgroundTransparency = 1, Text = T("rows.previewHint"), Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = PALETTES[State.Theme].muted, TextXAlignment = Enum.TextXAlignment.Center }, vp)
    reg(ThemeRegistry.muted, hint)
    return vp, clone, hl, ring
end

create3DPreview(pages.visuals)
makeToggle(pages.visuals, "espPlayers", "espPlayers", true, 2)
makeToggle(pages.visuals, "espMonsters", "espMonsters", true, 3)
makeToggle(pages.visuals, "espLoot", "espLoot", false, 4)

makeToggle(pages.aim, "aim", "aim", false, 1)
makeToggle(pages.aim, "aimCircle", "aimCircle", true, 2)
makeSlider(pages.aim, "smooth", "smooth", 1, 20, 5, 3)
makeSlider(pages.aim, "fov", "fov", 70, 140, 90, 4)

makeToggle(pages.misc, "chams", "chams", true, 1)
makeToggle(pages.misc, "chamsPlayers", "chamsPlayers", true, 2)
makeToggle(pages.misc, "chamsMonsters", "chamsMonsters", false, 3)

makeSlider(pages.configs, "speed", "speed", 16, 300, 22, 1)
local function makeSettings(parent)
    local s1 = new("TextLabel", { Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1, Text = T("sections.themes"), Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = PALETTES[State.Theme].accent, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 1 }, parent)
    reg(ThemeRegistry.texts, s1)

    local row = new("Frame", { Size = UDim2.new(1, 0, 0, 60), BackgroundTransparency = 1, LayoutOrder = 2 }, parent)
    new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, row)
    local themeBtns = {}
    local themes = {
        { id = "glass", key = "themeGlass" },
        { id = "purple", key = "themePurple" },
        { id = "dark", key = "themeDark" },
        { id = "light", key = "themeLight" },
    }
    local function refreshThemes()
        for id, b in pairs(themeBtns) do
            local active = (State.Theme == id)
            b.BackgroundTransparency = active and 0.2 or 0.75
            local st = b:FindFirstChildOfClass("UIStroke")
            if st then st.Transparency = active and 0.1 or 0.6 end
        end
    end
    for i, th in ipairs(themes) do
        local b = new("TextButton", { Size = UDim2.new(0.25, -6, 1, 0), BackgroundColor3 = PALETTES[State.Theme].card, BackgroundTransparency = 0.75, BorderSizePixel = 0, Text = T("rows." .. th.key), Font = Enum.Font.GothamMedium, TextSize = 10, TextColor3 = PALETTES[State.Theme].text, AutoButtonColor = false, LayoutOrder = i, TextWrapped = true }, row)
        addCorner(b, 12); addStroke(b, PALETTES[State.Theme].border, 0.6, 1); reg(ThemeRegistry.texts, b)
        b.MouseButton1Click:Connect(function()
            State.Theme = th.id
            applyTheme()
            refreshThemes()
        end)
        themeBtns[th.id] = b
    end
    refreshThemes()

    local s2 = new("TextLabel", { Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1, Text = T("sections.accent"), Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = PALETTES[State.Theme].accent, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 3 }, parent)
    reg(ThemeRegistry.texts, s2)

    local accRow = new("Frame", { Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, LayoutOrder = 4 }, parent)
    new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, accRow)
    for i, name in ipairs({"purple", "blue", "pink", "teal", "green", "orange"}) do
        local b = new("TextButton", { Size = UDim2.new(0, 36, 0, 36), BackgroundColor3 = ACCENTS[name], BorderSizePixel = 0, Text = "", AutoButtonColor = false, LayoutOrder = i }, accRow)
        addCorner(b, 18)
        b.MouseButton1Click:Connect(function()
            State.AccentName = name
            applyTheme()
        end)
    end

    local s3 = new("TextLabel", { Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1, Text = T("sections.corner"), Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = PALETTES[State.Theme].accent, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 5 }, parent)
    reg(ThemeRegistry.texts, s3)

    local cornerCard = new("Frame", { Size = UDim2.new(1, 0, 0, 60), BackgroundColor3 = PALETTES[State.Theme].card, BackgroundTransparency = 0.2, BorderSizePixel = 0, LayoutOrder = 6 }, parent)
    addCorner(cornerCard); reg(ThemeRegistry.cards, cornerCard); addStroke(cornerCard, PALETTES[State.Theme].border, 0.5, 1)
    local valLbl = new("TextLabel", { Size = UDim2.new(0, 50, 0, 20), Position = UDim2.new(1, -64, 0, 6), BackgroundTransparency = 1, Text = tostring(State.Corner), Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = PALETTES[State.Theme].accent, TextXAlignment = Enum.TextXAlignment.Right }, cornerCard)
    reg(ThemeRegistry.texts, valLbl)
    local bar = new("Frame", { Size = UDim2.new(1, -28, 0, 4), Position = UDim2.new(0, 14, 1, -16), BackgroundColor3 = Color3.fromRGB(80, 80, 100), BackgroundTransparency = 0.4, BorderSizePixel = 0 }, cornerCard)
    addCorner(bar, 2)
    local fill = new("Frame", { Size = UDim2.new((State.Corner - 4) / 36, 0, 1, 0), BackgroundColor3 = PALETTES[State.Theme].accent, BorderSizePixel = 0 }, bar)
    addCorner(fill, 2); reg(ThemeRegistry.accents, fill)
    local knob = new("Frame", { Size = UDim2.new(0, 12, 0, 12), Position = UDim2.new((State.Corner - 4) / 36, -6, 0.5, -6), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0 }, bar)
    addCorner(knob, 6)
    local dragging = false
    local function setX(x)
        local rel = math.clamp((x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        local v = math.floor(4 + rel * 36 + 0.5)
        v = math.clamp(v, 4, 40)
        State.Corner = v
        fill.Size = UDim2.new((v - 4) / 36, 0, 1, 0)
        knob.Position = UDim2.new((v - 4) / 36, -6, 0.5, -6)
        valLbl.Text = tostring(v)
        applyTheme()
    end
    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true; setX(input.Position.X)
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            setX(input.Position.X)
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    local s4 = new("TextLabel", { Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1, Text = T("sections.lang"), Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = PALETTES[State.Theme].accent, TextXAlignment = Enum.TextXAlignment.Left, LayoutOrder = 7 }, parent)
    reg(ThemeRegistry.texts, s4)
    local langRow = new("Frame", { Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, LayoutOrder = 8 }, parent)
    new("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, langRow)
    for i, code in ipairs({"RU", "EN"}) do
        local b = new("TextButton", { Size = UDim2.new(0.5, -4, 1, 0), BackgroundColor3 = PALETTES[State.Theme].card, BackgroundTransparency = 0.7, BorderSizePixel = 0, Text = (code == "RU") and "Русский" or "English", Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = PALETTES[State.Theme].text, AutoButtonColor = false, LayoutOrder = i }, langRow)
        addCorner(b, 12); addStroke(b, PALETTES[State.Theme].border, 0.5, 1); reg(ThemeRegistry.texts, b)
        b.MouseButton1Click:Connect(function()
            State.Lang = code
            Hooks.onLang(code)
        end)
    end
end

makeSettings(pages.settings)

local function setMenuVisible(v)
    State.MenuVisible = v
    if v then
        backdrop.Visible = true
        main.Visible = true
        mainScale.Scale = 0.85
        TS:Create(backdrop, TweenInfo.new(0.3), { BackgroundTransparency = 0.45 }):Play()
        TS:Create(mainScale, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Scale = 1 }):Play()
    else
        TS:Create(backdrop, TweenInfo.new(0.25), { BackgroundTransparency = 1 }):Play()
        TS:Create(mainScale, TweenInfo.new(0.25), { Scale = 0.85 }):Play()
        task.delay(0.26, function()
            if not State.MenuVisible then
                backdrop.Visible = false
                main.Visible = false
            end
        end)
    end
end

closeBtn.MouseButton1Click:Connect(function() setMenuVisible(false) end)
UIS.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.KeyCode == Enum.KeyCode.RightShift or input.KeyCode == Enum.KeyCode.Insert then
        setMenuVisible(not State.MenuVisible)
    end
end)

local reopen = new("TextButton", { Name = "Reopen", Size = UDim2.new(0, 46, 0, 46), Position = UDim2.new(0, 18, 0.35, 0), BackgroundColor3 = Color3.fromRGB(24, 18, 40), BackgroundTransparency = 0.25, BorderSizePixel = 0, Text = "sAs", Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = Color3.new(1, 1, 1), AutoButtonColor = false, Visible = false, ZIndex = 100 }, gui)
addCorner(reopen, 23); addStroke(reopen, PALETTES[State.Theme].border, 0.4, 1.5)
local rDrag, rStart, rOffset = false, 0, nil
reopen.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        rDrag = true; rStart = tick(); rOffset = input.Position - reopen.AbsolutePosition
    end
end)
UIS.InputChanged:Connect(function(input)
    if rDrag and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local p = input.Position - rOffset
        reopen.Position = UDim2.new(0, p.X, 0, p.Y)
    end
end)
UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        local wasClick = rDrag and (tick() - rStart) < 0.2
        rDrag = false
        if wasClick then reopen.Visible = false; setMenuVisible(true) end
    end
end)

local splash = new("Frame", { Name = "LangSplash", Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(5, 4, 10), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 200 }, gui)
reg(ThemeRegistry.bg, splash)
TS:Create(splash, TweenInfo.new(0.35), { BackgroundTransparency = 0.45 }):Play()

local card = new("Frame", { Size = UDim2.new(0, 360, 0, 210), Position = UDim2.new(0.5, 0, 0.5, 0), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Color3.fromRGB(18, 14, 28), BackgroundTransparency = 0.05, BorderSizePixel = 0, ClipsDescendants = true, ZIndex = 201 }, splash)
addCorner(card, 20)
local cardStroke = addStroke(card, Color3.fromRGB(157, 78, 221), 0.2, 1.5)
local cardGrad = new("UIGradient", { Rotation = 90, Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 24, 70)), ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 8, 18)) }) }, card)

local title = new("TextLabel", { Size = UDim2.new(1, -40, 0, 30), Position = UDim2.new(0, 20, 0, 18), BackgroundTransparency = 1, Text = "sAs_pop", Font = Enum.Font.GothamBold, TextSize = 22, TextColor3 = Color3.new(1, 1, 1), ZIndex = 202 }, card)
local sub = new("TextLabel", { Size = UDim2.new(1, -40, 0, 18), Position = UDim2.new(0, 20, 0, 50), BackgroundTransparency = 1, Text = "Выберите язык / Choose Language", Font = Enum.Font.Gotham, TextSize = 13, TextColor3 = Color3.fromRGB(170, 160, 190), ZIndex = 202 }, card)

local function makeLangBtn(text, code, posX)
    local b = new("TextButton", { Size = UDim2.new(0, 145, 0, 46), Position = UDim2.new(0.5, posX, 0, 120), BackgroundColor3 = Color3.fromRGB(40, 28, 70), BackgroundTransparency = 0.1, BorderSizePixel = 0, Text = text, Font = Enum.Font.GothamBold, TextSize = 15, TextColor3 = Color3.new(1, 1, 1), AutoButtonColor = false, ZIndex = 202 }, card)
    addCorner(b, 14)
    local st = addStroke(b, Color3.fromRGB(157, 78, 221), 0.4, 1)
    local sc = new("UIScale", { Scale = 1 }, b)
    b.MouseEnter:Connect(function() TS:Create(sc, TweenInfo.new(0.15), { Scale = 1.04 }):Play() end)
    b.MouseLeave:Connect(function() TS:Create(sc, TweenInfo.new(0.15), { Scale = 1 }):Play() end)
    b.MouseButton1Click:Connect(function()
        State.Lang = code
        Hooks.onLang(code)
        local cardScale = new("UIScale", { Scale = 1 }, card)
        TS:Create(cardScale, TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Scale = 0.85 }):Play()
        TS:Create(card, TweenInfo.new(0.25), { BackgroundTransparency = 1 }):Play()
        TS:Create(cardStroke, TweenInfo.new(0.25), { Transparency = 1 }):Play()
        for _, ch in ipairs(card:GetDescendants()) do
            if ch:IsA("TextLabel") or ch:IsA("TextButton") then
                TS:Create(ch, TweenInfo.new(0.2), { TextTransparency = 1 }):Play()
                if ch:IsA("TextButton") then TS:Create(ch, TweenInfo.new(0.2), { BackgroundTransparency = 1 }):Play() end
            end
        end
        TS:Create(splash, TweenInfo.new(0.3), { BackgroundTransparency = 1 }):Play()
        task.delay(0.32, function()
            splash:Destroy()
            setMenuVisible(true)
            applyTheme()
        end)
    end)
    return b
end
makeLangBtn("Русский", "RU", -155)
makeLangBtn("English", "EN", 10)

applyTheme()
