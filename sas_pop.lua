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

local UIState = {
    Language = "RU",
    Theme = "glass", -- glass | purple | dark | light
    Tab = "visuals",
    MenuVisible = true,
}

local THEMES = {
    glass = {
        name = "Liquid Glass",
        bg1 = Color3.fromRGB(20, 24, 48),
        bg2 = Color3.fromRGB(8, 10, 24),
        glass = Color3.fromRGB(255, 255, 255),
        glassTransparency = 0.5,
        border = Color3.fromRGB(255, 255, 255),
        borderTransparency = 0.15,
        text = Color3.fromRGB(245, 247, 255),
        muted = Color3.fromRGB(190, 200, 230),
        accent = Color3.fromRGB(120, 200, 255),
        accent2 = Color3.fromRGB(80, 140, 255),
        card = Color3.fromRGB(255, 255, 255),
        cardTransparency = 0.55,
        glow = Color3.fromRGB(180, 220, 255),
    },
    purple = {
        name = "Dark Purple",
        bg1 = Color3.fromRGB(18, 13, 29),
        bg2 = Color3.fromRGB(10, 7, 18),
        glass = Color3.fromRGB(30, 22, 48),
        glassTransparency = 0.15,
        border = Color3.fromRGB(157, 78, 221),
        borderTransparency = 0.35,
        text = Color3.fromRGB(242, 238, 252),
        muted = Color3.fromRGB(170, 160, 200),
        accent = Color3.fromRGB(157, 78, 221),
        accent2 = Color3.fromRGB(92, 52, 220),
        card = Color3.fromRGB(40, 30, 64),
        cardTransparency = 0.25,
        glow = Color3.fromRGB(190, 130, 255),
    },
    dark = {
        name = "Dark",
        bg1 = Color3.fromRGB(20, 20, 24),
        bg2 = Color3.fromRGB(8, 8, 10),
        glass = Color3.fromRGB(28, 28, 34),
        glassTransparency = 0.12,
        border = Color3.fromRGB(90, 95, 110),
        borderTransparency = 0.5,
        text = Color3.fromRGB(245, 246, 250),
        muted = Color3.fromRGB(150, 155, 170),
        accent = Color3.fromRGB(59, 130, 246),
        accent2 = Color3.fromRGB(30, 80, 200),
        card = Color3.fromRGB(36, 36, 44),
        cardTransparency = 0.2,
        glow = Color3.fromRGB(120, 170, 255),
    },
    light = {
        name = "Light",
        bg1 = Color3.fromRGB(242, 242, 247),
        bg2 = Color3.fromRGB(228, 228, 238),
        glass = Color3.fromRGB(255, 255, 255),
        glassTransparency = 0.35,
        border = Color3.fromRGB(180, 170, 220),
        borderTransparency = 0.6,
        text = Color3.fromRGB(28, 24, 48),
        muted = Color3.fromRGB(90, 84, 120),
        accent = Color3.fromRGB(124, 58, 237),
        accent2 = Color3.fromRGB(91, 33, 182),
        card = Color3.fromRGB(255, 255, 255),
        cardTransparency = 0.45,
        glow = Color3.fromRGB(160, 120, 255),
    },
}
local LOC = {
    RU = {
        choose_lang = "Выберите язык",
        lang_sub = "sAs_pop · ULTIMATE v7",
        ru = "Русский",
        en = "English",
        tabs = {
            visuals = "Visuals",
            aim = "Aim",
            esp = "ESP",
            chams = "Chams",
            effects = "Effects",
            settings = "Settings",
        },
        sections = {
            preview = "LIVE PREVIEW",
            toggles = "Переключатели",
            sliders = "Ползунки",
            themes = "Темы оформления",
            language = "Язык",
        },
        rows = {
            espPlayers = "ESP игроки",
            espMonsters = "ESP монстры",
            espLoot = "ESP лут",
            chams = "Chams",
            chamsPlayers = "Chams игроки",
            chamsMonsters = "Chams монстры",
            aim = "Включить аим",
            aimCircle = "Круг аима",
            speed = "Скорость",
            fov = "FOV",
            smooth = "Плавность",
            size = "Размер ESP",
            themeGlass = "Жидкое стекло",
            themePurple = "Тёмно-фиолетовый",
            themeDark = "Тёмный",
            themeLight = "Светлый",
            previewHint = "Крути мышкой / пальцем",
        },
        close = "Закрыть",
    },
    EN = {
        choose_lang = "Choose language",
        lang_sub = "sAs_pop · ULTIMATE v7",
        ru = "Русский",
        en = "English",
        tabs = {
            visuals = "Visuals",
            aim = "Aim",
            esp = "ESP",
            chams = "Chams",
            effects = "Effects",
            settings = "Settings",
        },
        sections = {
            preview = "LIVE PREVIEW",
            toggles = "Toggles",
            sliders = "Sliders",
            themes = "Themes",
            language = "Language",
        },
        rows = {
            espPlayers = "ESP players",
            espMonsters = "ESP monsters",
            espLoot = "ESP loot",
            chams = "Chams",
            chamsPlayers = "Chams players",
            chamsMonsters = "Chams monsters",
            aim = "Enable aim",
            aimCircle = "Aim circle",
            speed = "Speed",
            fov = "FOV",
            smooth = "Smoothness",
            size = "ESP size",
            themeGlass = "Liquid Glass",
            themePurple = "Dark Purple",
            themeDark = "Dark",
            themeLight = "Light",
            previewHint = "Drag with mouse / finger",
        },
        close = "Close",
    },
}

local function T(key)
    local lang = LOC[UIState.Language] or LOC.RU
    local cur = lang
    for part in string.gmatch(key, "[^%.]+") do
        cur = cur and cur[part]
    end
    if cur == nil then
        cur = LOC.RU
        for part in string.gmatch(key, "[^%.]+") do
            cur = cur and cur[part]
        end
    end
    return cur or key
end

local Hooks = {
    onToggle = function(id, value) end,
    onSlider = function(id, value) end,
    onThemeChanged = function(themeName) end,
    onLanguageChanged = function(lang) end,
    onAction = function(name) end,
}
local function new(class, props, parent)
    local inst = Instance.new(class)
    for k, v in pairs(props or {}) do
        inst[k] = v
    end
    if parent then inst.Parent = parent end
    return inst
end

local function tween(inst, props, time, style)
    local tw = TS:Create(inst, TweenInfo.new(time or 0.25, style or Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props)
    tw:Play()
    return tw
end

local function applyTheme(root, themeName, animated)
    local th = THEMES[themeName] or THEMES.glass
    local t = animated and 0.35 or 0.01

    if root.bg then
        TS:Create(root.bg, TweenInfo.new(t), {
            BackgroundColor3 = th.bg1,
            BackgroundTransparency = (themeName == "glass") and 0.2 or 0,
        }):Play()
    end
    for _, panel in ipairs(root.panels or {}) do
        TS:Create(panel, TweenInfo.new(t), {
            BackgroundColor3 = th.glass,
            BackgroundTransparency = th.glassTransparency,
        }):Play()
    end
    for _, stroke in ipairs(root.strokes or {}) do
        TS:Create(stroke, TweenInfo.new(t), {
            Color = th.border,
            Transparency = th.borderTransparency,
            Thickness = (themeName == "glass") and 2 or 1.2,
        }):Play()
    end
    for _, label in ipairs(root.texts or {}) do
        TS:Create(label, TweenInfo.new(t), {
            TextColor3 = th.text,
        }):Play()
    end
    for _, acc in ipairs(root.accents or {}) do
        TS:Create(acc, TweenInfo.new(t), {
            BackgroundColor3 = th.accent,
        }):Play()
    end
    for _, stroke in ipairs(root.accentStrokes or {}) do
        TS:Create(stroke, TweenInfo.new(t), {
            Color = th.accent,
        }):Play()
    end
    if themeName == "glass" then
        for _, stroke in ipairs(root.strokes or {}) do
            stroke.Color = Color3.fromRGB(255, 255, 255)
            stroke.Transparency = 0.15
            stroke.Thickness = 2
        end
    end
end
local function createMenu()
    local gui = new("ScreenGui", {
        Name = "sAs_pop_Menu",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 1000,
    }, GUIPARENT)

    local root = { gui = gui, panels = {}, strokes = {}, texts = {}, accents = {}, accentStrokes = {} }

    local bg = new("Frame", {
        Name = "Bg",
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = THEMES.purple.bg2,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Visible = false,
    }, gui)
    root.bg = bg

    local win = new("Frame", {
        Name = "Window",
        Size = UDim2.new(0, 900, 0, 560),
        Position = UDim2.new(0.5, -450, 0.5, -280),
        BackgroundColor3 = THEMES.purple.glass,
        BackgroundTransparency = THEMES.purple.glassTransparency,
        BorderSizePixel = 0,
        Visible = false,
        ClipsDescendants = true,
        Active = true,
        Draggable = true,
    }, gui)
    new("UICorner", { CornerRadius = UDim.new(0, 24) }, win)
    local winStroke = new("UIStroke", {
        Color = THEMES.purple.border,
        Transparency = THEMES.purple.borderTransparency,
        Thickness = 1.2,
    }, win)
    table.insert(root.panels, win)
    table.insert(root.strokes, winStroke)

    local winGrad = new("UIGradient", {
        Rotation = 135,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(230, 230, 250)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 200, 240)),
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.75),
            NumberSequenceKeypoint.new(0.5, 0.95),
            NumberSequenceKeypoint.new(1, 0.75),
        }),
    }, win)

    local side = new("Frame", {
        Name = "Sidebar",
        Size = UDim2.new(0, 200, 1, 0),
        BackgroundColor3 = THEMES.purple.glass,
        BackgroundTransparency = THEMES.purple.glassTransparency + 0.05,
        BorderSizePixel = 0,
    }, win)
    new("UICorner", { CornerRadius = UDim.new(0, 24) }, side)
    table.insert(root.panels, side)

    local brand = new("Frame", {
        Name = "Brand",
        Size = UDim2.new(1, -24, 0, 56),
        Position = UDim2.new(0, 12, 0, 12),
        BackgroundTransparency = 1,
    }, side)
    local dot = new("Frame", {
        Size = UDim2.new(0, 34, 0, 34),
        Position = UDim2.new(0, 0, 0.5, -17),
        BackgroundColor3 = THEMES.purple.accent,
        BorderSizePixel = 0,
    }, brand)
    new("UICorner", { CornerRadius = UDim.new(0, 10) }, dot)
    table.insert(root.accents, dot)

    local brandName = new("TextLabel", {
        Size = UDim2.new(1, -44, 0, 18),
        Position = UDim2.new(0, 44, 0.5, -18),
        BackgroundTransparency = 1,
        Text = "sAs_pop",
        Font = Enum.Font.GothamBold,
        TextSize = 14,
        TextColor3 = THEMES.purple.text,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, brand)
    local brandVer = new("TextLabel", {
        Size = UDim2.new(1, -44, 0, 14),
        Position = UDim2.new(0, 44, 0.5, 0),
        BackgroundTransparency = 1,
        Text = "ULTIMATE v7",
        Font = Enum.Font.GothamMedium,
        TextSize = 11,
        TextColor3 = THEMES.purple.muted,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, brand)
    table.insert(root.texts, brandName)
    table.insert(root.texts, brandVer)

    local nav = new("Frame", {
        Name = "Nav",
        Size = UDim2.new(1, -16, 1, -96),
        Position = UDim2.new(0, 8, 0, 80),
        BackgroundTransparency = 1,
    }, side)
    new("UIListLayout", {
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, nav)

    local content = new("Frame", {
        Name = "Content",
        Size = UDim2.new(1, -200, 1, 0),
        Position = UDim2.new(0, 200, 0, 0),
        BackgroundTransparency = 1,
    }, win)

    local top = new("Frame", {
        Name = "Topbar",
        Size = UDim2.new(1, -32, 0, 52),
        Position = UDim2.new(0, 16, 0, 12),
        BackgroundTransparency = 1,
    }, content)
    local pageTitle = new("TextLabel", {
        Size = UDim2.new(0, 300, 1, 0),
        BackgroundTransparency = 1,
        Text = T("tabs.visuals"),
        Font = Enum.Font.GothamBold,
        TextSize = 20,
        TextColor3 = THEMES.purple.text,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, top)
    table.insert(root.texts, pageTitle)

    local closeBtn = new("TextButton", {
        Size = UDim2.new(0, 34, 0, 34),
        Position = UDim2.new(1, -34, 0.5, -17),
        BackgroundColor3 = THEMES.purple.glass,
        BackgroundTransparency = 0.75,
        BorderSizePixel = 0,
        Text = "×",
        Font = Enum.Font.GothamBold,
        TextSize = 18,
        TextColor3 = THEMES.purple.text,
        AutoButtonColor = false,
    }, top)
    new("UICorner", { CornerRadius = UDim.new(0, 12) }, closeBtn)
    local closeStroke = new("UIStroke", {
        Color = THEMES.purple.border,
        Transparency = 0.55,
        Thickness = 1,
    }, closeBtn)
    table.insert(root.panels, closeBtn)
    table.insert(root.strokes, closeStroke)
    table.insert(root.texts, closeBtn)
    local pages = {}
local pageOrder = {"visuals", "aim", "esp", "chams", "effects", "settings"}
for _, id in ipairs(pageOrder) do
    local page = new("ScrollingFrame", {
        Name = id,
        Size = UDim2.new(1, -32, 1, -80),
        Position = UDim2.new(0, 16, 0, 68),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Visible = (id == "visuals"),
    }, content)
    new("UIListLayout", {
        Padding = UDim.new(0, 10),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, page)
    pages[id] = page
end

local navButtons = {}
local function makeNavButton(id, icon, labelKey, order)
    local btn = new("TextButton", {
        Size = UDim2.new(1, 0, 0, 40),
        BackgroundColor3 = THEMES.purple.accent,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
        LayoutOrder = order,
    }, nav)
    new("UICorner", { CornerRadius = UDim.new(0, 12) }, btn)

    local iconLbl = new("TextLabel", {
        Size = UDim2.new(0, 22, 1, 0),
        Position = UDim2.new(0, 10, 0, 0),
        BackgroundTransparency = 1,
        Text = icon,
        Font = Enum.Font.GothamMedium,
        TextSize = 15,
        TextColor3 = THEMES.purple.muted,
    }, btn)
    local lbl = new("TextLabel", {
        Size = UDim2.new(1, -44, 1, 0),
        Position = UDim2.new(0, 38, 0, 0),
        BackgroundTransparency = 1,
        Text = T("tabs." .. labelKey),
        Font = Enum.Font.GothamMedium,
        TextSize = 13,
        TextColor3 = THEMES.purple.muted,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, btn)
    table.insert(root.texts, lbl)

    btn.MouseEnter:Connect(function()
        if UIState.Tab ~= id then tween(btn, { BackgroundTransparency = 0.85 }, 0.15) end
    end)
    btn.MouseLeave:Connect(function()
        if UIState.Tab ~= id then tween(btn, { BackgroundTransparency = 1 }, 0.15) end
    end)
    btn.MouseButton1Click:Connect(function()
        UIState.Tab = id
        pageTitle.Text = T("tabs." .. id)
        for pid, pg in pairs(pages) do pg.Visible = (pid == id) end
        for nid, nb in pairs(navButtons) do
            local active = (nid == id)
            nb.BackgroundTransparency = active and 0.75 or 1
        end
        Hooks.onAction(id)
    end)

    navButtons[id] = btn
    return btn
end

makeNavButton("visuals", "◈", "visuals", 1)
makeNavButton("aim", "◎", "aim", 2)
makeNavButton("esp", "◉", "esp", 3)
makeNavButton("chams", "🎨", "chams", 4)
makeNavButton("effects", "✦", "effects", 5)
makeNavButton("settings", "⚙", "settings", 6)
    local function buildCharacterPreview(page)
    local section = new("TextLabel", {
        Size = UDim2.new(1, 0, 0, 20),
        BackgroundTransparency = 1,
        Text = T("sections.preview"),
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextColor3 = THEMES.purple.accent,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, page)
    table.insert(root.texts, section)

    local viewport = new("ViewportFrame", {
        Size = UDim2.new(1, 0, 0, 260),
        BackgroundColor3 = THEMES.purple.bg1,
        BackgroundTransparency = 0.25,
        BorderSizePixel = 0,
    }, page)
    new("UICorner", { CornerRadius = UDim.new(0, 18) }, viewport)
    local vpStroke = new("UIStroke", {
        Color = THEMES.purple.border,
        Transparency = 0.55,
        Thickness = 1,
    }, viewport)
    table.insert(root.strokes, vpStroke)

    local cam = new("Camera", { FieldOfView = 45 }, viewport)
    viewport.CurrentCamera = cam
    cam.CFrame = CFrame.new(0, 0, -6, 0, 0, -1)

    local model = new("Model", { Name = "R6Preview" }, viewport)
    local function part(name, size, color, cf)
        return new("Part", {
            Name = name,
            Size = size,
            Color = color,
            Material = Enum.Material.SmoothPlastic,
            Anchored = true,
            CanCollide = false,
            CFrame = cf,
        }, model)
    end

    local yellow = Color3.fromRGB(255, 222, 70)
    local blue = Color3.fromRGB(47, 123, 255)
    local green = Color3.fromRGB(61, 220, 132)

    part("Torso", Vector3.new(2, 2, 1), blue, CFrame.new(0, 0, 0))
    local head = part("Head", Vector3.new(2, 2, 2), yellow, CFrame.new(0, 2, 0))
    local face = new("Part", {
        Name = "Face",
        Size = Vector3.new(0.1, 0.1, 0.1),
        Transparency = 1,
        Anchored = true,
        CanCollide = false,
        CFrame = head.CFrame * CFrame.new(0, 0, -1.01),
    }, model)
    local faceGui = new("BillboardGui", {
        Size = UDim2.new(0, 40, 0, 40),
        StudsOffset = Vector3.new(0, 0, 0),
        AlwaysOnTop = true,
    }, face)
    new("TextLabel", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "🙂",
        TextSize = 24,
    }, faceGui)

    part("Left Arm", Vector3.new(1, 2, 1), yellow, CFrame.new(-1.5, 0, 0))
    part("Right Arm", Vector3.new(1, 2, 1), yellow, CFrame.new(1.5, 0, 0))
    part("Left Leg", Vector3.new(1, 2, 1), green, CFrame.new(-0.5, -2, 0))
    part("Right Leg", Vector3.new(1, 2, 1), green, CFrame.new(0.5, -2, 0))

    local hl = new("Highlight", {
        Adornee = model,
        FillColor = THEMES.purple.accent,
        FillTransparency = 0.8,
        OutlineColor = THEMES.purple.accent,
        OutlineTransparency = 0,
        DepthMode = Enum.HighlightDepthMode.AlwaysOnTop,
    }, model)

    local dragging, lastX = false, 0
    local yaw = 0
    viewport.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            lastX = input.Position.X
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local dx = input.Position.X - lastX
            lastX = input.Position.X
            yaw = yaw + dx * 0.6
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)

    RunService.RenderStepped:Connect(function()
        if viewport.Parent == nil then return end
        local rootCf = CFrame.new(0, 0, 0) * CFrame.Angles(0, math.rad(yaw), 0)
        model:PivotTo(rootCf)
    end)

    local hint = new("TextLabel", {
        Size = UDim2.new(1, 0, 0, 16),
        Position = UDim2.new(0, 0, 1, -20),
        BackgroundTransparency = 1,
        Text = T("rows.previewHint"),
        Font = Enum.Font.GothamMedium,
        TextSize = 11,
        TextColor3 = THEMES.purple.muted,
        TextXAlignment = Enum.TextXAlignment.Center,
    }, viewport)
    table.insert(root.texts, hint)

    return viewport, model, hl
    end
    local function makeCard(parent, order)
    local card = new("Frame", {
        Size = UDim2.new(1, 0, 0, 56),
        BackgroundColor3 = THEMES.purple.card,
        BackgroundTransparency = THEMES.purple.cardTransparency,
        BorderSizePixel = 0,
        LayoutOrder = order or 0,
    }, parent)
    new("UICorner", { CornerRadius = UDim.new(0, 14) }, card)
    local st = new("UIStroke", {
        Color = THEMES.purple.border,
        Transparency = 0.65,
        Thickness = 1,
    }, card)
    table.insert(root.strokes, st)
    return card
end

local function addToggle(page, id, labelKey, value, order)
    local card = makeCard(page, order)
    local lbl = new("TextLabel", {
        Size = UDim2.new(1, -80, 1, 0),
        Position = UDim2.new(0, 14, 0, 0),
        BackgroundTransparency = 1,
        Text = T("rows." .. labelKey),
        Font = Enum.Font.GothamMedium,
        TextSize = 13,
        TextColor3 = THEMES.purple.text,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, card)
    table.insert(root.texts, lbl)

    local sw = new("Frame", {
        Size = UDim2.new(0, 40, 0, 22),
        Position = UDim2.new(1, -54, 0.5, -11),
        BackgroundColor3 = value and THEMES.purple.accent or Color3.fromRGB(120, 120, 140),
        BorderSizePixel = 0,
    }, card)
    new("UICorner", { CornerRadius = UDim.new(1, 0) }, sw)
    local knob = new("Frame", {
        Size = UDim2.new(0, 16, 0, 16),
        Position = value and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 3, 0.5, -8),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0,
    }, sw)
    new("UICorner", { CornerRadius = UDim.new(1, 0) }, knob)

    local btn = new("TextButton", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "",
    }, card)
    btn.MouseButton1Click:Connect(function()
        value = not value
        tween(knob, { Position = value and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 3, 0.5, -8) }, 0.2)
        tween(sw, { BackgroundColor3 = value and THEMES[UIState.Theme].accent or Color3.fromRGB(120, 120, 140) }, 0.2)
        Hooks.onToggle(id, value)
    end)
    return card
end

local function addSlider(page, id, labelKey, min, max, value, order)
    local card = makeCard(page, order)
    card.Size = UDim2.new(1, 0, 0, 64)
    local lbl = new("TextLabel", {
        Size = UDim2.new(1, -70, 0, 20),
        Position = UDim2.new(0, 14, 0, 6),
        BackgroundTransparency = 1,
        Text = T("rows." .. labelKey),
        Font = Enum.Font.GothamMedium,
        TextSize = 12,
        TextColor3 = THEMES.purple.text,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, card)
    table.insert(root.texts, lbl)
    local valLbl = new("TextLabel", {
        Size = UDim2.new(0, 50, 0, 20),
        Position = UDim2.new(1, -64, 0, 6),
        BackgroundTransparency = 1,
        Text = tostring(value),
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextColor3 = THEMES.purple.accent,
        TextXAlignment = Enum.TextXAlignment.Right,
    }, card)
    table.insert(root.texts, valLbl)

    local bar = new("Frame", {
        Size = UDim2.new(1, -28, 0, 4),
        Position = UDim2.new(0, 14, 1, -18),
        BackgroundColor3 = Color3.fromRGB(80, 80, 100),
        BackgroundTransparency = 0.4,
        BorderSizePixel = 0,
    }, card)
    new("UICorner", { CornerRadius = UDim.new(1, 0) }, bar)
    local fill = new("Frame", {
        Size = UDim2.new((value - min) / (max - min), 0, 1, 0),
        BackgroundColor3 = THEMES.purple.accent,
        BorderSizePixel = 0,
    }, bar)
    new("UICorner", { CornerRadius = UDim.new(1, 0) }, fill)
    table.insert(root.accents, fill)
    local knob = new("Frame", {
        Size = UDim2.new(0, 12, 0, 12),
        Position = UDim2.new((value - min) / (max - min), -6, 0.5, -6),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0,
    }, bar)
    new("UICorner", { CornerRadius = UDim.new(1, 0) }, knob)

    local dragging = false
    local function setX(x)
        local rel = math.clamp((x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        local v = math.floor((min + rel * (max - min)) + 0.5)
        v = math.clamp(v, min, max)
        value = v
        fill.Size = UDim2.new((v - min) / (max - min), 0, 1, 0)
        knob.Position = UDim2.new((v - min) / (max - min), -6, 0.5, -6)
        valLbl.Text = tostring(v)
        Hooks.onSlider(id, v)
    end
    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            setX(input.Position.X)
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
        local function createThemeSwitcher(parent)
        local section = new("TextLabel", {
            Size = UDim2.new(1, 0, 0, 20),
            BackgroundTransparency = 1,
            Text = T("sections.themes"),
            Font = Enum.Font.GothamBold,
            TextSize = 11,
            TextColor3 = THEMES[UIState.Theme].accent,
            TextXAlignment = Enum.TextXAlignment.Left,
        }, parent)

        local row = new("Frame", {
            Size = UDim2.new(1, 0, 0, 76),
            BackgroundTransparency = 1,
        }, parent)
        new("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 8),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }, row)

        local themes = {
            { id = "glass",  labelKey = "themeGlass",  color = Color3.fromRGB(180, 220, 255) },
            { id = "purple", labelKey = "themePurple", color = Color3.fromRGB(157, 78, 221) },
            { id = "dark",   labelKey = "themeDark",   color = Color3.fromRGB(60, 130, 246) },
            { id = "light",  labelKey = "themeLight",  color = Color3.fromRGB(124, 58, 237) },
        }
        local buttons = {}

        local function refreshButtons()
            for id, btn in pairs(buttons) do
                local active = (UIState.Theme == id)
                local th = THEMES[UIState.Theme]
                TS:Create(btn, TweenInfo.new(0.2), {
                    BackgroundTransparency = active and 0.2 or 0.75,
                    BackgroundColor3 = active and th.accent or th.card,
                }):Play()
                local stroke = btn:FindFirstChildOfClass("UIStroke")
                if stroke then
                    TS:Create(stroke, TweenInfo.new(0.2), {
                        Color = active and th.accent or th.border,
                        Transparency = active and 0 or 0.6,
                    }):Play()
                end
            end
        end

        for i, th in ipairs(themes) do
            local btn = new("TextButton", {
                Size = UDim2.new(0.25, -6, 1, 0),
                BackgroundColor3 = THEMES[UIState.Theme].card,
                BackgroundTransparency = 0.75,
                BorderSizePixel = 0,
                Text = "",
                AutoButtonColor = false,
                LayoutOrder = i,
            }, row)
            new("UICorner", { CornerRadius = UDim.new(0, 14) }, btn)
            new("UIStroke", {
                Color = THEMES[UIState.Theme].border,
                Transparency = 0.6,
                Thickness = 1,
            }, btn)

            local swatch = new("Frame", {
                Size = UDim2.new(0, 22, 0, 22),
                Position = UDim2.new(0.5, -11, 0, 10),
                BackgroundColor3 = th.color,
                BorderSizePixel = 0,
            }, btn)
            new("UICorner", { CornerRadius = UDim.new(1, 0) }, swatch)

            local label = new("TextLabel", {
                Size = UDim2.new(1, -8, 0, 24),
                Position = UDim2.new(0, 4, 0, 38),
                BackgroundTransparency = 1,
                Text = T("rows." .. th.labelKey),
                Font = Enum.Font.GothamMedium,
                TextSize = 11,
                TextColor3 = THEMES[UIState.Theme].text,
                TextWrapped = true,
            }, btn)
            table.insert(root.texts, label)

            btn.MouseButton1Click:Connect(function()
                UIState.Theme = th.id
                applyTheme(root, th.id, true)
                refreshButtons()
                Hooks.onThemeChanged(th.id)
            end)
            buttons[th.id] = btn
        end
        refreshButtons()
        return row
    end

    local function createLangSwitcher(parent)
        local row = new("Frame", {
            Size = UDim2.new(1, 0, 0, 40),
            BackgroundTransparency = 1,
        }, parent)
        new("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 8),
            SortOrder = Enum.SortOrder.LayoutOrder,
        }, row)
        for i, code in ipairs({"RU", "EN"}) do
            local b = new("TextButton", {
                Size = UDim2.new(0.5, -4, 1, 0),
                BackgroundColor3 = THEMES[UIState.Theme].card,
                BackgroundTransparency = 0.7,
                BorderSizePixel = 0,
                Text = (code == "RU") and T("ru") or T("en"),
                Font = Enum.Font.GothamMedium,
                TextSize = 13,
                TextColor3 = THEMES[UIState.Theme].text,
                AutoButtonColor = false,
                LayoutOrder = i,
            }, row)
            new("UICorner", { CornerRadius = UDim.new(0, 12) }, b)
            b.MouseButton1Click:Connect(function()
                UIState.Language = code
                Hooks.onLanguageChanged(code)
            end)
        end
        return row
    end

    -- заполнение страниц
    buildCharacterPreview(pages.visuals)
    addToggle(pages.visuals, "espPlayers", "espPlayers", true, 10)
    addToggle(pages.visuals, "espMonsters", "espMonsters", true, 11)
    addToggle(pages.visuals, "espLoot", "espLoot", false, 12)

    addToggle(pages.aim, "aim", "aim", false, 1)
    addToggle(pages.aim, "aimCircle", "aimCircle", true, 2)
    addSlider(pages.aim, "smooth", "smooth", 1, 20, 5, 3)
    addSlider(pages.aim, "fov", "fov", 70, 140, 90, 4)

    addToggle(pages.esp, "espPlayers", "espPlayers", true, 1)
    addToggle(pages.esp, "espMonsters", "espMonsters", true, 2)
    addSlider(pages.esp, "size", "size", 10, 300, 100, 3)

    addToggle(pages.chams, "chams", "chams", true, 1)
    addToggle(pages.chams, "chamsPlayers", "chamsPlayers", true, 2)
    addToggle(pages.chams, "chamsMonsters", "chamsMonsters", false, 3)

    addSlider(pages.effects, "speed", "speed", 16, 300, 22, 1)

    createThemeSwitcher(pages.settings)
    createLangSwitcher(pages.settings)

    -- закрытие / возврат
    local reopen = new("TextButton", {
        Name = "ReopenBtn",
        Size = UDim2.new(0, 54, 0, 54),
        Position = UDim2.new(1, -76, 1, -76),
        BackgroundColor3 = THEMES[UIState.Theme].glass,
        BackgroundTransparency = 0.25,
        BorderSizePixel = 0,
        Text = "✦",
        Font = Enum.Font.GothamBold,
        TextSize = 20,
        TextColor3 = THEMES[UIState.Theme].text,
        AutoButtonColor = false,
        Visible = false,
        Active = true,
        ZIndex = 100,
    }, gui)
    new("UICorner", { CornerRadius = UDim.new(1, 0) }, reopen)
    local reopenStroke = new("UIStroke", {
        Color = THEMES[UIState.Theme].border,
        Transparency = 0.5,
        Thickness = 1,
    }, reopen)
    table.insert(root.strokes, reopenStroke)

    local function setMenuVisible(v)
        UIState.MenuVisible = v
        if v then
            bg.Visible = true
            win.Visible = true
            tween(bg, { BackgroundTransparency = (UIState.Theme == "glass") and 0.2 or 0 }, 0.3)
            tween(win, { BackgroundTransparency = THEMES[UIState.Theme].glassTransparency }, 0.3)
            reopen.Visible = false
        else
            tween(bg, { BackgroundTransparency = 1 }, 0.25)
            tween(win, { BackgroundTransparency = 1 }, 0.25)
            task.delay(0.26, function()
                if not UIState.MenuVisible then
                    bg.Visible = false
                    win.Visible = false
                    reopen.Visible = true
                end
            end)
        end
    end

    closeBtn.MouseButton1Click:Connect(function() setMenuVisible(false) end)
    reopen.MouseButton1Click:Connect(function() setMenuVisible(true) end)

    local draggingReopen, dragOffset = false, nil
    reopen.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingReopen = true
            dragOffset = input.Position - reopen.AbsolutePosition
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if draggingReopen and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local p = input.Position - dragOffset
            reopen.Position = UDim2.new(0, p.X, 0, p.Y)
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            draggingReopen = false
        end
    end)

    UIS.InputBegan:Connect(function(input, processed)
        if processed then return end
        if input.KeyCode == Enum.KeyCode.RightShift or input.KeyCode == Enum.KeyCode.Insert then
            setMenuVisible(not UIState.MenuVisible)
        end
    end)

    -- стартовое окно выбора языка
    local splash = new("Frame", {
        Name = "LangSplash",
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = Color3.fromRGB(8, 10, 24),
        BackgroundTransparency = 0.25,
        BorderSizePixel = 0,
        ZIndex = 200,
    }, gui)
    new("UICorner", { CornerRadius = UDim.new(0, 0) }, splash)

    local card = new("Frame", {
        Size = UDim2.new(0, 420, 0, 230),
        Position = UDim2.new(0.5, -210, 0.5, -115),
        BackgroundColor3 = THEMES.glass.glass,
        BackgroundTransparency = 0.5,
        BorderSizePixel = 0,
        ZIndex = 201,
    }, splash)
    new("UICorner", { CornerRadius = UDim.new(0, 24) }, card)
    local cardStroke = new("UIStroke", {
        Color = THEMES.glass.border,
        Transparency = 0.15,
        Thickness = 2,
    }, card)
    local cardGrad = new("UIGradient", {
        Rotation = 135,
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(230, 230, 250)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 200, 240)),
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.7),
            NumberSequenceKeypoint.new(0.5, 0.95),
            NumberSequenceKeypoint.new(1, 0.7),
        }),
    }, card)

    local title = new("TextLabel", {
        Size = UDim2.new(1, -40, 0, 34),
        Position = UDim2.new(0, 20, 0, 22),
        BackgroundTransparency = 1,
        Text = T("choose_lang"),
        Font = Enum.Font.GothamBold,
        TextSize = 20,
        TextColor3 = Color3.fromRGB(245, 247, 255),
        ZIndex = 202,
    }, card)
    local sub = new("TextLabel", {
        Size = UDim2.new(1, -40, 0, 18),
        Position = UDim2.new(0, 20, 0, 56),
        BackgroundTransparency = 1,
        Text = T("lang_sub"),
        Font = Enum.Font.GothamMedium,
        TextSize = 12,
        TextColor3 = Color3.fromRGB(190, 200, 230),
        ZIndex = 202,
    }, card)

    local function makeLangBtn(text, code, posX)
        local b = new("TextButton", {
            Size = UDim2.new(0, 170, 0, 54),
            Position = UDim2.new(0.5, posX, 0, 120),
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            BackgroundTransparency = 0.35,
            BorderSizePixel = 0,
            Text = text,
            Font = Enum.Font.GothamBold,
            TextSize = 16,
            TextColor3 = Color3.fromRGB(20, 24, 48),
            AutoButtonColor = false,
            ZIndex = 202,
        }, card)
        new("UICorner", { CornerRadius = UDim.new(0, 16) }, b)
        new("UIStroke", {
            Color = Color3.fromRGB(255, 255, 255),
            Transparency = 0.25,
            Thickness = 1.5,
        }, b)
        b.MouseButton1Click:Connect(function()
            UIState.Language = code
            Hooks.onLanguageChanged(code)
            TS:Create(splash, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                BackgroundTransparency = 1,
            }):Play()
            TS:Create(card, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                BackgroundTransparency = 1,
                Size = UDim2.new(0, 380, 0, 200),
            }):Play()
            for _, ch in ipairs(card:GetDescendants()) do
                if ch:IsA("TextLabel") then
                    TS:Create(ch, TweenInfo.new(0.25), { TextTransparency = 1 }):Play()
                elseif ch:IsA("TextButton") then
                    TS:Create(ch, TweenInfo.new(0.25), { BackgroundTransparency = 1, TextTransparency = 1 }):Play()
                end
            end
            task.delay(0.36, function()
                splash:Destroy()
                setMenuVisible(true)
                applyTheme(root, UIState.Theme, true)
            end)
        end)
        return b
    end
    makeLangBtn(T("ru"), "RU", -180)
    makeLangBtn(T("en"), "EN", 10)

    applyTheme(root, UIState.Theme, false)
    setMenuVisible(false)
    return gui, root, pages
end

local menuGui, menuRoot, menuPages = createMenu()
