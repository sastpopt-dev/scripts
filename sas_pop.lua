-- ============================================================
-- SusPop Studio · Premium UI Shell (Liquid Glass / RGB Edition)
-- Full standalone script — copy everything below
-- ============================================================

local Players           = game:GetService("Players")
local RunService        = game:GetService("RunService")
local TweenService      = game:GetService("TweenService")
local UserInputService  = game:GetService("UserInputService")
local CoreGui           = game:GetService("CoreGui")
local HttpService       = game:GetService("HttpService")
local Lighting          = game:GetService("Lighting")
local Workspace         = game:GetService("Workspace")

local LP  = Players.LocalPlayer
local RS  = RunService
local TS  = TweenService
local UIS = UserInputService

print("[SusPop] script started")

local function getParent()
    local ok, cg = pcall(function() return CoreGui end)
    if ok and cg then return cg end
    return LP:WaitForChild("PlayerGui")
end
local PARENT = getParent()

for _, g in ipairs(PARENT:GetChildren()) do
    if g:IsA("ScreenGui") and g.Name:sub(1, 7) == "SusPop_" then
        g:Destroy()
    end
end

local FONT_BOLD = Enum.Font.GothamBold
local FONT_MED  = Enum.Font.GothamMedium
local FONT_REG  = Enum.Font.Gotham

-- ============================================================
-- 1. ЛОКАЛИЗАЦИЯ
-- ============================================================
local LOC = {
    RU = {
        lang_title = "Выберите язык",
        lang_sub = "Выберите предпочитаемый язык интерфейса",
        welcome = "Вас приветствует SusPop Studio",
        welcome_sub = "Премиальный интерфейс успешно загружен",
        enter = "Войти в меню",
        confirm = "Подтвердить",
        tabs = { home="Главная", visuals="Визуал", aim="Аим", misc="Прочее", configs="Конфиги", settings="Настройки" },
        home_title = "Панель управления",
        home_sub = "Добро пожаловать в SusPop Studio",
        home_active = "Активных модулей",
        home_fps = "Частота кадров",
        home_ping = "Задержка сети",
        home_status = "Статус подписки: PREMIUM",
        home_hint = "Выберите раздел слева, чтобы настроить интерфейс и превью ESP",
        grp_esp_preview = "LIVE ESP PREVIEW",
        grp_esp_main = "ОСНОВНОЙ ESP",
        grp_esp_colors = "ЦВЕТА И ПАЛИТРА",
        grp_chams = "CHAMS / ПОДСВЕТКА",
        grp_world = "МИР И ЭФФЕКТЫ",
        grp_particles = "ЧАСТИЦЫ",
        grp_aim = "AIM ASSIST",
        grp_tracers = "BULLET TRACERS",
        grp_move = "ПЕРЕМЕЩЕНИЕ",
        grp_configs = "МЕНЕДЖЕР КОНФИГОВ",
        grp_cfg_io = "ОБМЕН ДАННЫМИ",
        grp_themes = "ТЕМЫ ОФОРМЛЕНИЯ",
        grp_accent = "АКЦЕНТНЫЙ ЦВЕТ",
        grp_lang = "ЯЗЫК ИНТЕРФЕЙСА",
        esp_players = "ESP игроки", esp_name = "Имя", esp_dist = "Дистанция", esp_hp = "HP-полоса",
        chams_enable = "Включить Chams", chams_monsters = "Чамсы монстров", chams_pulse = "Пульсация (RGB)",
        particles_enable = "Частицы на фоне", fullbright = "Fullbright", nofog = "Убрать туман",
        max_dist = "Макс. дистанция", chams_range = "Дальность Chams", chams_opacity = "Прозрачность",
        particles_count = "Количество частиц", particles_size = "Размер частиц", particles_speed = "Скорость полёта",
        aim_circle = "Круг аима", aim_fov = "FOV аима", aim_smooth = "Плавность",
        tracers_enable = "Трейсеры пуль", speedhack = "Speedhack", speed = "Скорость", noclip = "NoClip",
        col_esp = "Цвет ESP / Chams", col_hp = "Цвет HP-полосы", col_accent = "Цвет акцента",
        rgb_mode = "RGB переливание",
        btn_load = "Загрузить конфиг", btn_save = "Сохранить конфиг",
        btn_export = "Экспорт в буфер", btn_import = "Импорт из буфера",
        theme_glass = "Жидкое стекло", theme_dark = "Тёмная", theme_light = "Светлая", theme_neon = "Неоновая",
        toast_saved = "Конфигурация сохранена", toast_loaded = "Конфигурация загружена",
        toast_exported = "JSON скопирован в буфер обмена", toast_imported = "Данные импортированы",
        toast_lang = "Язык изменён", toast_theme = "Тема обновлена",
        preview_name = "Target_Player", preview_dist = "[48m]",
    },
    EN = {
        lang_title = "Select Language",
        lang_sub = "Choose your preferred interface language",
        welcome = "Welcome to SusPop Studio",
        welcome_sub = "Premium interface loaded successfully",
        enter = "Enter Menu",
        confirm = "Confirm",
        tabs = { home="Home", visuals="Visuals", aim="Aim", misc="Misc", configs="Configs", settings="Settings" },
        home_title = "Dashboard",
        home_sub = "Welcome to SusPop Studio",
        home_active = "Active modules",
        home_fps = "Frame rate",
        home_ping = "Network latency",
        home_status = "Subscription status: PREMIUM",
        home_hint = "Select a section on the left to customize UI and ESP preview",
        grp_esp_preview = "LIVE ESP PREVIEW",
        grp_esp_main = "MAIN ESP",
        grp_esp_colors = "COLORS & PALETTE",
        grp_chams = "CHAMS / GLOW",
        grp_world = "WORLD & FX",
        grp_particles = "PARTICLES",
        grp_aim = "AIM ASSIST",
        grp_tracers = "BULLET TRACERS",
        grp_move = "MOVEMENT",
        grp_configs = "CONFIG MANAGER",
        grp_cfg_io = "CLIPBOARD / JSON",
        grp_themes = "UI THEMES",
        grp_accent = "ACCENT COLOR",
        grp_lang = "INTERFACE LANGUAGE",
        esp_players = "ESP Players", esp_name = "Name", esp_dist = "Distance", esp_hp = "HP Bar",
        chams_enable = "Enable Chams", chams_monsters = "Monster Chams", chams_pulse = "Pulse (RGB)",
        particles_enable = "Background Particles", fullbright = "Fullbright", nofog = "No Fog",
        max_dist = "Max Distance", chams_range = "Chams Range", chams_opacity = "Opacity",
        particles_count = "Particle Count", particles_size = "Particle Size", particles_speed = "Particle Speed",
        aim_circle = "Aim Circle", aim_fov = "Aim FOV", aim_smooth = "Smoothness",
        tracers_enable = "Bullet Tracers", speedhack = "Speedhack", speed = "Speed", noclip = "NoClip",
        col_esp = "ESP / Chams Color", col_hp = "HP Bar Color", col_accent = "Accent Color",
        rgb_mode = "RGB Gradient",
        btn_load = "Load Config", btn_save = "Save Config",
        btn_export = "Export to Clipboard", btn_import = "Import from Clipboard",
        theme_glass = "Liquid Glass", theme_dark = "Dark", theme_light = "Light", theme_neon = "Neon",
        toast_saved = "Configuration saved", toast_loaded = "Configuration loaded",
        toast_exported = "JSON copied to clipboard", toast_imported = "Data imported",
        toast_lang = "Language changed", toast_theme = "Theme updated",
        preview_name = "Target_Player", preview_dist = "[48m]",
    },
}

-- ============================================================
-- 2. КОНФИГ
-- ============================================================
local hasFS = (typeof(writefile) == "function") and (typeof(readfile) == "function")
local CFG_FILE = "SusPopStudio_ui_config.json"

local Config = {
    language = "RU",
    theme = "glass",
    accentRGB = true,
    particles = true,
    esp_players = true, esp_name = true, esp_dist = true, esp_hp = true,
    chams = true, chams_monsters = true, chams_pulse = true,
    fullbright = false, nofog = false,
    max_dist = 500, chams_range = 450, chams_opacity = 0.42,
    particles_count = 45, particles_size = 6, particles_speed = 1.0,
    aim_circle = true, aim_fov = 90, aim_smooth = 5,
    tracers = true, speedhack = false, speed = 22, noclip = false,
    accent_color = Color3.fromRGB(124, 92, 255),
    esp_color = Color3.fromRGB(0, 190, 255),
    hp_color = Color3.fromRGB(0, 255, 120),
}

local function serialize(v)
    if typeof(v) == "Color3" then
        return { __c = true, r = v.R, g = v.G, b = v.B }
    end
    return v
end
local function deserialize(v)
    if type(v) == "table" and v.__c then return Color3.new(v.r, v.g, v.b) end
    return v
end
local function saveConfig()
    if not hasFS then return end
    pcall(function()
        local out = {}
        for k, v in pairs(Config) do out[k] = serialize(v) end
        writefile(CFG_FILE, HttpService:JSONEncode(out))
    end)
end
local function loadConfig()
    if not hasFS then return end
    pcall(function()
        if isfile(CFG_FILE) then
            local data = HttpService:JSONDecode(readfile(CFG_FILE))
            for k, v in pairs(data) do
                if Config[k] ~= nil then Config[k] = deserialize(v) end
            end
        end
    end)
end
loadConfig()

-- ============================================================
-- 3. ТЕМЫ
-- ============================================================
local ThemeRegistry = {
    Windows = {}, Panels = {}, Cards = {}, Strokes = {},
    AccentFills = {}, AccentStrokes = {}, AccentTexts = {},
    MainTexts = {}, MutedTexts = {}, Corners = {}, RGBGradients = {},
}
local function reg(list, item) table.insert(list, item); return item end

local THEMES = {
    glass = { windowBg=Color3.fromRGB(14,17,27), windowTrans=0.16, panelBg=Color3.fromRGB(18,22,35), panelTrans=0.22, cardBg=Color3.fromRGB(24,29,46), cardTrans=0.30, border=Color3.fromRGB(255,255,255), borderTrans=0.72, text=Color3.fromRGB(245,247,252), muted=Color3.fromRGB(148,158,180), corner=16 },
    dark  = { windowBg=Color3.fromRGB(10,11,15), windowTrans=0.05, panelBg=Color3.fromRGB(16,17,23), panelTrans=0.08, cardBg=Color3.fromRGB(22,23,32), cardTrans=0.10, border=Color3.fromRGB(255,255,255), borderTrans=0.82, text=Color3.fromRGB(242,244,250), muted=Color3.fromRGB(130,136,150), corner=12 },
    light = { windowBg=Color3.fromRGB(238,241,250), windowTrans=0.12, panelBg=Color3.fromRGB(246,248,255), panelTrans=0.18, cardBg=Color3.fromRGB(255,255,255), cardTrans=0.25, border=Color3.fromRGB(255,255,255), borderTrans=0.45, text=Color3.fromRGB(20,24,38), muted=Color3.fromRGB(96,106,130), corner=18 },
    neon  = { windowBg=Color3.fromRGB(5,6,12), windowTrans=0.04, panelBg=Color3.fromRGB(9,10,20), panelTrans=0.10, cardBg=Color3.fromRGB(14,15,30), cardTrans=0.16, border=Color3.fromRGB(255,255,255), borderTrans=0.65, text=Color3.fromRGB(240,246,255), muted=Color3.fromRGB(130,145,185), corner=14 },
}

local function rgbColor(t, offset)
    return Color3.fromHSV((t * 0.12 + (offset or 0)) % 1, 0.72, 1)
end

local function applyTheme(themeName)
    local th = THEMES[themeName] or THEMES.glass
    Config.theme = themeName
    local ti = TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    for _, f in ipairs(ThemeRegistry.Windows) do TS:Create(f, ti, { BackgroundColor3 = th.windowBg, BackgroundTransparency = th.windowTrans }):Play() end
    for _, f in ipairs(ThemeRegistry.Panels)  do TS:Create(f, ti, { BackgroundColor3 = th.panelBg,  BackgroundTransparency = th.panelTrans  }):Play() end
    for _, f in ipairs(ThemeRegistry.Cards)   do TS:Create(f, ti, { BackgroundColor3 = th.cardBg,   BackgroundTransparency = th.cardTrans   }):Play() end
    for _, s in ipairs(ThemeRegistry.Strokes) do TS:Create(s, ti, { Color = th.border, Transparency = th.borderTrans }):Play() end
    for _, t in ipairs(ThemeRegistry.MainTexts)  do TS:Create(t, ti, { TextColor3 = th.text }):Play() end
    for _, t in ipairs(ThemeRegistry.MutedTexts) do TS:Create(t, ti, { TextColor3 = th.muted }):Play() end
    for _, c in ipairs(ThemeRegistry.Corners) do TS:Create(c, ti, { CornerRadius = UDim.new(0, th.corner) }):Play() end
end

-- ============================================================
-- 4. ХЕЛПЕРЫ
-- ============================================================
local function create(class, props, parent)
    local inst = Instance.new(class)
    for k, v in pairs(props or {}) do inst[k] = v end
    if parent then inst.Parent = parent end
    return inst
end
local function addCorner(parent, radius)
    local c = create("UICorner", { CornerRadius = UDim.new(0, radius or 12) }, parent)
    return reg(ThemeRegistry.Corners, c)
end
local function addStroke(parent, color, trans, thick)
    local s = create("UIStroke", {
        Color = color or Color3.fromRGB(255,255,255),
        Transparency = trans or 0.75,
        Thickness = thick or 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, parent)
    return reg(ThemeRegistry.Strokes, s)
end
local function makeRGBGradient(parent, angle)
    local g = create("UIGradient", { Rotation = angle or 0 }, parent)
    reg(ThemeRegistry.RGBGradients, g)
    return g
end
local function tween(inst, time, props, style, dir)
    local ti = TweenInfo.new(time or 0.22, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out)
    local tw = TS:Create(inst, ti, props)
    tw:Play()
    return tw
end

-- ============================================================
-- 5. ТОСТЫ
-- ============================================================
local toastGui = create("ScreenGui", {
    Name = "SusPop_Toasts", ResetOnSpawn = false, DisplayOrder = 99999, IgnoreGuiInset = true,
}, PARENT)
local toastHolder = create("Frame", {
    Size = UDim2.new(0, 320, 1, -20), Position = UDim2.new(1, -340, 0, 14), BackgroundTransparency = 1,
}, toastGui)
create("UIListLayout", {
    Padding = UDim.new(0, 8),
    VerticalAlignment = Enum.VerticalAlignment.Top,
    HorizontalAlignment = Enum.HorizontalAlignment.Right,
    SortOrder = Enum.SortOrder.LayoutOrder,
}, toastHolder)

local function showToast(text, accent)
    local card = create("Frame", {
        Size = UDim2.new(1, 0, 0, 52),
        Position = UDim2.new(1, 60, 0, 0),
        BackgroundColor3 = Color3.fromRGB(16, 19, 30),
        BackgroundTransparency = 0.12,
        BorderSizePixel = 0,
        ClipsDescendants = true,
    }, toastHolder)
    addCorner(card, 12)
    create("UIStroke", { Color = accent or Config.accent_color, Transparency = 0.45, Thickness = 1.2 }, card)
    local dot = create("Frame", {
        Size = UDim2.new(0, 10, 0, 10),
        Position = UDim2.new(0, 14, 0.5, -5),
        BackgroundColor3 = accent or Config.accent_color,
        BorderSizePixel = 0,
    }, card)
    addCorner(dot, 99)
    create("TextLabel", {
        Size = UDim2.new(1, -44, 1, 0), Position = UDim2.new(0, 34, 0, 0),
        BackgroundTransparency = 1, Text = text,
        Font = FONT_MED, TextSize = 13, TextColor3 = Color3.fromRGB(245, 247, 252),
        TextXAlignment = Enum.TextXAlignment.Left,
    }, card)
    local bar = create("Frame", {
        Size = UDim2.new(0, 0, 0, 2), Position = UDim2.new(0, 0, 1, -2),
        BackgroundColor3 = accent or Config.accent_color, BorderSizePixel = 0,
    }, card)
    tween(card, 0.3, { Position = UDim2.new(0, 0, 0, 0) })
    tween(bar, 2.2, { Size = UDim2.new(1, 0, 0, 2) }, Enum.EasingStyle.Linear)
    task.delay(2.4, function()
        tween(card, 0.25, { Position = UDim2.new(1, 60, 0, 0), BackgroundTransparency = 1 })
        task.delay(0.28, function() card:Destroy() end)
    end)
end

-- ============================================================
-- 6. 2D-ЧАСТИЦЫ
-- ============================================================
local bgFXGui = create("ScreenGui", {
    Name = "SusPop_BackgroundFX", ResetOnSpawn = false, DisplayOrder = 50, IgnoreGuiInset = true,
}, PARENT)
local fxLayer = create("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1 }, bgFXGui)

local PARTICLE_POOL = 60
local particles = {}
for i = 1, PARTICLE_POOL do
    local p = create("Frame", {
        Size = UDim2.new(0, 6, 0, 6),
        BackgroundColor3 = Config.esp_color, BackgroundTransparency = 0.45,
        BorderSizePixel = 0, Visible = false,
    }, fxLayer)
    addCorner(p, 99)
    particles[i] = { frame = p, x = 0, y = 0, vx = 0, vy = 0, phase = math.random() * math.pi * 2, active = false }
end

-- ============================================================
-- 7. ЭКРАН ВЫБОРА ЯЗЫКА
-- ============================================================
local langGui = create("ScreenGui", {
    Name = "SusPop_LangSelect", ResetOnSpawn = false, DisplayOrder = 10000, IgnoreGuiInset = true,
}, PARENT)
local langDim = create("Frame", {
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Color3.fromRGB(4, 5, 10),
    BackgroundTransparency = 0.12, BorderSizePixel = 0,
}, langGui)

local langCard = create("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.new(0, 500, 0, 420),
    BackgroundColor3 = Color3.fromRGB(14, 17, 27),
    BackgroundTransparency = 0.08, BorderSizePixel = 0,
}, langDim)
addCorner(langCard, 20)
local langStroke = create("UIStroke", { Color = Color3.fromRGB(255,255,255), Transparency = 0.75, Thickness = 1.2 }, langCard)
create("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 92, 255)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(34, 211, 238)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(236, 72, 153)),
    }),
}, langStroke)

local langLogo = create("Frame", {
    Size = UDim2.new(0, 54, 0, 54),
    Position = UDim2.new(0.5, -27, 0, 34),
    BackgroundColor3 = Color3.fromRGB(124, 92, 255), BorderSizePixel = 0,
}, langCard)
addCorner(langLogo, 16)
create("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 92, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(34, 211, 238)),
    }),
}, langLogo)
create("TextLabel", {
    Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1,
    Text = "S", Font = FONT_BOLD, TextSize = 26, TextColor3 = Color3.new(1,1,1),
}, langLogo)

local langTitleLbl = create("TextLabel", {
    Size = UDim2.new(1, -40, 0, 34), Position = UDim2.new(0, 20, 0, 104),
    BackgroundTransparency = 1, Text = "Выберите язык",
    Font = FONT_BOLD, TextSize = 22, TextColor3 = Color3.fromRGB(245, 247, 252),
}, langCard)
local langSubLbl = create("TextLabel", {
    Size = UDim2.new(1, -40, 0, 22), Position = UDim2.new(0, 20, 0, 138),
    BackgroundTransparency = 1, Text = "Выберите предпочитаемый язык интерфейса",
    Font = FONT_REG, TextSize = 13, TextColor3 = Color3.fromRGB(148, 158, 180),
}, langCard)

local langGrid = create("Frame", {
    Size = UDim2.new(1, -40, 0, 140), Position = UDim2.new(0, 20, 0, 176),
    BackgroundTransparency = 1,
}, langCard)
create("UIGridLayout", {
    CellSize = UDim2.new(0.48, 0, 0, 60),
    CellPadding = UDim2.new(0.04, 0, 0, 10),
    SortOrder = Enum.SortOrder.LayoutOrder,
    HorizontalAlignment = Enum.HorizontalAlignment.Left,
    VerticalAlignment = Enum.VerticalAlignment.Top,
}, langGrid)

local langButtons = {}
local function buildLangButtons()
    local list = {
        { code = "RU", label = "Русский", sub = "RU" },
        { code = "EN", label = "English", sub = "EN" },
        { code = "DE", label = "Deutsch", sub = "DE" },
        { code = "ES", label = "Español", sub = "ES" },
    }
    for idx, item in ipairs(list) do
        local b = create("TextButton", {
            BackgroundColor3 = Color3.fromRGB(24, 29, 46),
            BackgroundTransparency = 0.25,
            BorderSizePixel = 0, Text = "",
            AutoButtonColor = false,
            LayoutOrder = idx,
        }, langGrid)
        addCorner(b, 12)
        local st = create("UIStroke", { Color = Color3.fromRGB(255,255,255), Transparency = 0.82, Thickness = 1 }, b)
        local t = create("TextLabel", {
            Size = UDim2.new(1, -12, 0, 26), Position = UDim2.new(0, 8, 0, 8),
            BackgroundTransparency = 1, Text = item.label,
            Font = FONT_BOLD, TextSize = 14, TextColor3 = Color3.fromRGB(245, 247, 252),
            TextXAlignment = Enum.TextXAlignment.Left, Active = false,
        }, b)
        local s = create("TextLabel", {
            Size = UDim2.new(1, -12, 0, 16), Position = UDim2.new(0, 8, 0, 34),
            BackgroundTransparency = 1, Text = item.sub,
            Font = FONT_MED, TextSize = 11, TextColor3 = Color3.fromRGB(148, 158, 180),
            TextXAlignment = Enum.TextXAlignment.Left, Active = false,
        }, b)
        langButtons[item.code] = { btn = b, stroke = st, title = t, sub = s }
        b.MouseEnter:Connect(function() tween(b, 0.16, { BackgroundTransparency = 0.08 }); st.Transparency = 0.3 end)
        b.MouseLeave:Connect(function() tween(b, 0.16, { BackgroundTransparency = 0.25 }); st.Transparency = 0.82 end)
    end
end
buildLangButtons()

local confirmBtn = create("TextButton", {
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 336),
    Size = UDim2.new(0, 220, 0, 46),
    BackgroundColor3 = Color3.fromRGB(124, 92, 255),
    BorderSizePixel = 0, Text = "Подтвердить",
    Font = FONT_BOLD, TextSize = 14, TextColor3 = Color3.new(1, 1, 1),
    AutoButtonColor = false,
}, langCard)
addCorner(confirmBtn, 12)
create("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 92, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(34, 211, 238)),
    }),
}, confirmBtn)

-- ============================================================
-- 8. ЭКРАН ПРИВЕТСТВИЯ
-- ============================================================
local welcomeGui = create("ScreenGui", {
    Name = "SusPop_Welcome", ResetOnSpawn = false, DisplayOrder = 9999, IgnoreGuiInset = true,
}, PARENT)
local welcomeDim = create("Frame", {
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Color3.fromRGB(4, 5, 10),
    BackgroundTransparency = 0.15, BorderSizePixel = 0, Visible = false,
}, welcomeGui)
local welcomeCard = create("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 30),
    Size = UDim2.new(0, 520, 0, 330),
    BackgroundColor3 = Color3.fromRGB(14, 17, 27),
    BackgroundTransparency = 0.06, BorderSizePixel = 0,
    Visible = false,
}, welcomeDim)
addCorner(welcomeCard, 22)
local welcomeStroke = create("UIStroke", { Color = Color3.fromRGB(255,255,255), Transparency = 0.7, Thickness = 1.4 }, welcomeCard)
create("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 92, 255)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(34, 211, 238)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(236, 72, 153)),
    }),
}, welcomeStroke)
local wLogo = create("Frame", {
    AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 34),
    Size = UDim2.new(0, 68, 0, 68),
    BackgroundColor3 = Color3.fromRGB(124, 92, 255), BorderSizePixel = 0,
}, welcomeCard)
addCorner(wLogo, 20)
create("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 92, 255)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(34, 211, 238)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(236, 72, 153)),
    }),
    Rotation = 45,
}, wLogo)
create("TextLabel", {
    Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1,
    Text = "S", Font = FONT_BOLD, TextSize = 32, TextColor3 = Color3.new(1,1,1),
}, wLogo)
local wTitle = create("TextLabel", {
    Size = UDim2.new(1, -40, 0, 38), Position = UDim2.new(0, 20, 0, 120),
    BackgroundTransparency = 1, Text = "Вас приветствует SusPop Studio",
    Font = FONT_BOLD, TextSize = 22, TextColor3 = Color3.fromRGB(245, 247, 252),
}, welcomeCard)
create("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(180, 160, 255)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(120, 230, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 150, 220)),
    }),
}, wTitle)
local wSub = create("TextLabel", {
    Size = UDim2.new(1, -40, 0, 22), Position = UDim2.new(0, 20, 0, 164),
    BackgroundTransparency = 1, Text = "Премиальный интерфейс успешно загружен",
    Font = FONT_REG, TextSize = 13, TextColor3 = Color3.fromRGB(148, 158, 180),
}, welcomeCard)
local wEnterBtn = create("TextButton", {
    AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -28),
    Size = UDim2.new(0, 200, 0, 42),
    BackgroundColor3 = Color3.fromRGB(124, 92, 255),
    BorderSizePixel = 0, Text = "Войти в меню",
    Font = FONT_BOLD, TextSize = 14, TextColor3 = Color3.new(1,1,1),
    AutoButtonColor = false,
}, welcomeCard)
addCorner(wEnterBtn, 12)
create("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 92, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(34, 211, 238)),
    }),
}, wEnterBtn)

-- ============================================================
-- 9. ГЛАВНОЕ МЕНЮ
-- ============================================================
local menuGui = create("ScreenGui", {
    Name = "SusPop_MainMenu", ResetOnSpawn = false, DisplayOrder = 5000, IgnoreGuiInset = true,
}, PARENT)
local mainCanvas = create("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.new(0, 920, 0, 590),
    BackgroundColor3 = Color3.fromRGB(14, 17, 27),
    BackgroundTransparency = 0.16, BorderSizePixel = 0,
    ClipsDescendants = true, Visible = false,
}, menuGui)
reg(ThemeRegistry.Windows, mainCanvas)
addCorner(mainCanvas, 16)
local mainStroke = addStroke(mainCanvas, Color3.fromRGB(255,255,255), 0.72, 1.2)
makeRGBGradient(mainStroke, 0)

local topBar = create("Frame", {
    Size = UDim2.new(1, 0, 0, 46), BackgroundTransparency = 1, Active = true,
}, mainCanvas)
local tbLogo = create("Frame", {
    Size = UDim2.new(0, 26, 0, 26), Position = UDim2.new(0, 18, 0.5, -13),
    BackgroundColor3 = Config.accent_color, BorderSizePixel = 0,
}, topBar)
reg(ThemeRegistry.AccentFills, tbLogo)
addCorner(tbLogo, 8)
makeRGBGradient(tbLogo, 45)
create("TextLabel", {
    Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1,
    Text = "S", Font = FONT_BOLD, TextSize = 13, TextColor3 = Color3.new(1,1,1),
}, tbLogo)
local tbTitle = create("TextLabel", {
    Size = UDim2.new(0, 180, 1, 0), Position = UDim2.new(0, 52, 0, 0),
    BackgroundTransparency = 1, Text = "SusPop Studio",
    Font = FONT_BOLD, TextSize = 14, TextColor3 = Color3.fromRGB(245, 247, 252),
    TextXAlignment = Enum.TextXAlignment.Left,
}, topBar)
reg(ThemeRegistry.MainTexts, tbTitle)
local tbBadge = create("Frame", {
    Size = UDim2.new(0, 72, 0, 22), Position = UDim2.new(0, 178, 0.5, -11),
    BackgroundColor3 = Config.accent_color, BackgroundTransparency = 0.82, BorderSizePixel = 0,
}, topBar)
reg(ThemeRegistry.AccentFills, tbBadge)
addCorner(tbBadge, 99)
create("UIStroke", { Color = Config.accent_color, Transparency = 0.45, Thickness = 1 }, tbBadge)
create("TextLabel", {
    Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1,
    Text = "PREMIUM", Font = FONT_BOLD, TextSize = 9, TextColor3 = Config.accent_color,
}, tbBadge)
local tbClose = create("TextButton", {
    Size = UDim2.new(0, 28, 0, 28), Position = UDim2.new(1, -40, 0.5, -14),
    BackgroundColor3 = Color3.fromRGB(255,255,255), BackgroundTransparency = 0.92,
    BorderSizePixel = 0, Text = "×",
    Font = FONT_BOLD, TextSize = 18, TextColor3 = Color3.fromRGB(245,247,252),
    AutoButtonColor = false,
}, topBar)
addCorner(tbClose, 9)
tbClose.MouseButton1Click:Connect(function()
    tween(mainCanvas, 0.24, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    task.delay(0.25, function()
        mainCanvas.Visible = false
        mainCanvas.BackgroundTransparency = 0.16
    end)
end)

-- Перетаскивание
local dragging = false
local dragStart = nil
local startPos = nil
topBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = mainCanvas.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        mainCanvas.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

-- Сайдбар
local sidebar = create("Frame", {
    Size = UDim2.new(0, 184, 1, -58), Position = UDim2.new(0, 10, 0, 50),
    BackgroundColor3 = Color3.fromRGB(18, 22, 35), BackgroundTransparency = 0.22, BorderSizePixel = 0,
}, mainCanvas)
reg(ThemeRegistry.Panels, sidebar)
addCorner(sidebar, 14)
addStroke(sidebar, Color3.fromRGB(255,255,255), 0.86, 1)

local navHolder = create("Frame", {
    Size = UDim2.new(1, -16, 1, -110), Position = UDim2.new(0, 8, 0, 10), BackgroundTransparency = 1,
}, sidebar)
create("UIListLayout", { Padding = UDim.new(0, 5), SortOrder = Enum.SortOrder.LayoutOrder }, navHolder)

local tabOrder = {"home", "visuals", "aim", "misc", "configs", "settings"}
local tabButtons = {}
local pages = {}
local currentTab = "home"

local pageHolder = create("Frame", {
    Size = UDim2.new(1, -204, 1, -68), Position = UDim2.new(0, 194, 0, 54),
    BackgroundTransparency = 1, ClipsDescendants = true,
}, mainCanvas)

local pageTitle = create("TextLabel", {
    Size = UDim2.new(1, -20, 0, 32), Position = UDim2.new(0, 10, 0, 2),
    BackgroundTransparency = 1, Text = "Главная",
    Font = FONT_BOLD, TextSize = 18, TextColor3 = Color3.fromRGB(245, 247, 252),
    TextXAlignment = Enum.TextXAlignment.Left,
}, pageHolder)
reg(ThemeRegistry.MainTexts, pageTitle)

local function switchTab(id)
    if currentTab == id then return end
    currentTab = id
    for pid, p in pairs(pages) do
        if pid == id then
            p.Visible = true
        else
            p.Visible = false
        end
    end
    for tid, data in pairs(tabButtons) do
        local isActive = (tid == id)
        tween(data.lbl, 0.18, { TextColor3 = isActive and Color3.fromRGB(255,255,255) or Color3.fromRGB(148,158,180) })
    end
end

local function makeTabButton(id, locKey, order)
    local btn = create("TextButton", {
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundTransparency = 1, Text = "",
        AutoButtonColor = false, LayoutOrder = order,
    }, navHolder)
    local lbl = create("TextLabel", {
        Size = UDim2.new(1, -36, 1, 0), Position = UDim2.new(0, 30, 0, 0),
        BackgroundTransparency = 1, Text = "Tab",
        Font = FONT_MED, TextSize = 13, TextColor3 = Color3.fromRGB(148, 158, 180),
        TextXAlignment = Enum.TextXAlignment.Left,
    }, btn)
    btn.MouseButton1Click:Connect(function() switchTab(id) end)
    tabButtons[id] = { btn = btn, lbl = lbl }
    return btn
end

local function makePage(id)
    local sf = create("ScrollingFrame", {
        Name = id, Size = UDim2.new(1, 0, 1, -42), Position = UDim2.new(0, 0, 0, 42),
        BackgroundTransparency = 1, BorderSizePixel = 0,
        ScrollBarThickness = 2, ScrollBarImageColor3 = Config.accent_color,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Visible = (id == currentTab),
    }, pageHolder)
    create("UIPadding", {
        PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 8),
        PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 12),
    }, sf)

    local leftCol = create("Frame", {
        Size = UDim2.new(0.488, 0, 0, 0), Position = UDim2.new(0, 0, 0, 0),
        BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y,
    }, sf)
    create("UIListLayout", { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }, leftCol)

    local rightCol = create("Frame", {
        Size = UDim2.new(0.488, 0, 0, 0), Position = UDim2.new(0.512, 0, 0, 0),
        BackgroundTransparency = 1, AutomaticSize = Enum.AutomaticSize.Y,
    }, sf)
    create("UIListLayout", { Padding = UDim.new(0, 10), SortOrder = Enum.SortOrder.LayoutOrder }, rightCol)

    pages[id] = sf
    return sf
end

-- ============================================================
-- 10. КОМПОНЕНТЫ
-- ============================================================
local function makeGroup(pageId, side, locTitle)
    local sf = pages[pageId]
    local col = (side == "L") and sf:FindFirstChildWhichIsA("Frame") or nil
    local children = {}
    for _, c in ipairs(sf:GetChildren()) do
        if c:IsA("Frame") then table.insert(children, c) end
    end
    col = (side == "L") and children[1] or children[2]
    if not col then return end

local group = create("Frame", {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = Color3.fromRGB(24, 29, 46),
        BackgroundTransparency = 0.30, BorderSizePixel = 0,
        LayoutOrder = #col:GetChildren() + 1,
    }, col)
    reg(ThemeRegistry.Cards, group)
    addCorner(group, 12)
    addStroke(group, Color3.fromRGB(255,255,255), 0.88, 1)
    create("UIPadding", {
        PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12),
        PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10),
    }, group)
    create("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, group)

    local header = create("Frame", {
        Size = UDim2.new(1, 0, 0, 18), BackgroundTransparency = 1, LayoutOrder = 1,
    }, group)
    local dot = create("Frame", {
        Size = UDim2.new(0, 6, 0, 12), Position = UDim2.new(0, 0, 0.5, -6),
        BackgroundColor3 = Config.accent_color, BorderSizePixel = 0,
    }, header)
    reg(ThemeRegistry.AccentFills, dot)
    addCorner(dot, 99)
    create("TextLabel", {
        Size = UDim2.new(1, -14, 1, 0), Position = UDim2.new(0, 12, 0, 0),
        BackgroundTransparency = 1, Text = locTitle or "SECTION",
        Font = FONT_BOLD, TextSize = 10, TextColor3 = Color3.fromRGB(148, 158, 180),
        TextXAlignment = Enum.TextXAlignment.Left,
    }, header)
    return group
end

local function makeToggle(parent, cfgKey, label)
    local row = create("Frame", {
        Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1,
        LayoutOrder = #parent:GetChildren() + 1,
    }, parent)
    create("TextLabel", {
        Size = UDim2.new(1, -54, 1, 0), BackgroundTransparency = 1,
        Text = label, Font = FONT_MED, TextSize = 12,
        TextColor3 = Color3.fromRGB(235, 240, 252),
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row)
    local sw = create("Frame", {
        Size = UDim2.new(0, 36, 0, 18), Position = UDim2.new(1, -40, 0.5, -9),
        BackgroundColor3 = Config[cfgKey] and Config.accent_color or Color3.fromRGB(60, 66, 86),
        BackgroundTransparency = Config[cfgKey] and 0.1 or 0.25, BorderSizePixel = 0,
    }, row)
    addCorner(sw, 99)
    local knob = create("Frame", {
        Size = UDim2.new(0, 14, 0, 14),
        Position = Config[cfgKey] and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7),
        BackgroundColor3 = Color3.new(1,1,1), BorderSizePixel = 0,
    }, sw)
    addCorner(knob, 99)
    local btn = create("TextButton", {
        Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Text = "",
    }, row)
    btn.MouseButton1Click:Connect(function()
        local nv = not Config[cfgKey]
        Config[cfgKey] = nv
        tween(knob, 0.18, { Position = nv and UDim2.new(1,-16,0.5,-7) or UDim2.new(0,2,0.5,-7) })
        tween(sw, 0.18, { BackgroundTransparency = nv and 0.1 or 0.25 })
        saveConfig()
    end)
end

local function makeSlider(parent, cfgKey, label, minVal, maxVal, isFloat)
    local row = create("Frame", {
        Size = UDim2.new(1, 0, 0, 42), BackgroundTransparency = 1,
        LayoutOrder = #parent:GetChildren() + 1,
    }, parent)
    create("TextLabel", {
        Size = UDim2.new(1, -54, 0, 16), BackgroundTransparency = 1,
        Text = label, Font = FONT_MED, TextSize = 11,
        TextColor3 = Color3.fromRGB(220, 226, 242),
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row)
    local valLbl = create("TextLabel", {
        Size = UDim2.new(0, 50, 0, 16), Position = UDim2.new(1, -50, 0, 0),
        BackgroundTransparency = 1, Text = tostring(Config[cfgKey]),
        Font = FONT_BOLD, TextSize = 11, TextColor3 = Config.accent_color,
        TextXAlignment = Enum.TextXAlignment.Right,
    }, row)
    local track = create("Frame", {
        Size = UDim2.new(1, 0, 0, 4), Position = UDim2.new(0, 0, 0, 26),
        BackgroundColor3 = Color3.fromRGB(50, 56, 74), BackgroundTransparency = 0.25, BorderSizePixel = 0,
    }, row)
    addCorner(track, 99)
    local initPct = (Config[cfgKey] - minVal) / (maxVal - minVal)
    local fill = create("Frame", {
        Size = UDim2.new(math.clamp(initPct, 0, 1), 0, 1, 0),
        BackgroundColor3 = Config.accent_color, BorderSizePixel = 0,
    }, track)
    addCorner(fill, 99)
    local knob = create("Frame", {
        Size = UDim2.new(0, 12, 0, 12), AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(math.clamp(initPct, 0, 1), 0, 0.5, 0),
        BackgroundColor3 = Color3.new(1,1,1), BorderSizePixel = 0,
    }, track)
    addCorner(knob, 99)

    local sliding = false
    local function updateFromX(x)
        local absPos = track.AbsolutePosition.X
        local absSize = track.AbsoluteSize.X
        if absSize <= 0 then return end
        local alpha = math.clamp((x - absPos) / absSize, 0, 1)
        local rawVal = minVal + alpha * (maxVal - minVal)
        local val
        if isFloat then val = math.floor(rawVal * 100 + 0.5) / 100
        else val = math.floor(rawVal + 0.5) end
        Config[cfgKey] = val
        fill.Size = UDim2.new(alpha, 0, 1, 0)
        knob.Position = UDim2.new(alpha, 0, 0.5, 0)
        valLbl.Text = tostring(val)
    end
    track.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            sliding = true
            updateFromX(input.Position.X)
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if sliding and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            updateFromX(input.Position.X)
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            if sliding then sliding = false; saveConfig() end
        end
    end)
end

local function makeColorPalette(parent, cfgKey, label)
    local row = create("Frame", {
        Size = UDim2.new(1, 0, 0, 48), BackgroundTransparency = 1,
        LayoutOrder = #parent:GetChildren() + 1,
    }, parent)
    create("TextLabel", {
        Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1,
        Text = label, Font = FONT_MED, TextSize = 11,
        TextColor3 = Color3.fromRGB(220, 226, 242),
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row)
    local holder = create("Frame", {
        Size = UDim2.new(1, 0, 0, 22), Position = UDim2.new(0, 0, 0, 20),
        BackgroundTransparency = 1,
    }, row)
    create("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder,
    }, holder)
    local palette = {
        Color3.fromRGB(124,92,255), Color3.fromRGB(34,211,238),
        Color3.fromRGB(34,197,94), Color3.fromRGB(236,72,153),
        Color3.fromRGB(249,115,22), Color3.fromRGB(239,68,68),
        Color3.fromRGB(59,130,246), Color3.fromRGB(255,255,255),
    }
    for _, col in ipairs(palette) do
        local btn = create("TextButton", {
            Size = (Config[cfgKey] == col) and UDim2.new(0, 20, 0, 20) or UDim2.new(0, 16, 0, 16),
            BackgroundColor3 = col, BorderSizePixel = 0, Text = "",
            AutoButtonColor = false,
        }, holder)
        addCorner(btn, 99)
        create("UIStroke", { Color = Color3.new(1,1,1), Thickness = 2, Transparency = (Config[cfgKey] == col) and 0 or 1 }, btn)
        btn.MouseButton1Click:Connect(function()
            Config[cfgKey] = col
            if cfgKey == "accent_color" then Config.accentRGB = false end
            saveConfig()
        end)
    end
end

local function makeButton(parent, text, callback, primary)
    local btn = create("TextButton", {
        Size = UDim2.new(1, 0, 0, 34),
        BackgroundColor3 = primary and Config.accent_color or Color3.fromRGB(255,255,255),
        BackgroundTransparency = primary and 0.15 or 0.94,
        BorderSizePixel = 0, Text = text,
        Font = FONT_BOLD, TextSize = 12,
        TextColor3 = primary and Color3.new(1,1,1) or Color3.fromRGB(235, 240, 252),
        AutoButtonColor = false,
        LayoutOrder = #parent:GetChildren() + 1,
    }, parent)
    addCorner(btn, 9)
    if primary then makeRGBGradient(btn, 0)
    else create("UIStroke", { Color = Color3.fromRGB(255,255,255), Transparency = 0.82, Thickness = 1 }, btn) end
    btn.MouseButton1Click:Connect(function()
        tween(btn, 0.08, { BackgroundTransparency = 0.35 })
        task.wait(0.06)
        tween(btn, 0.14, { BackgroundTransparency = primary and 0.15 or 0.94 })
        if callback then callback() end
    end)
    return btn
end

-- ============================================================
-- 11. ВКЛАДКИ
-- ============================================================
for i, id in ipairs(tabOrder) do
    makeTabButton(id, "tabs." .. id, i)
    makePage(id)
end

-- ГЛАВНАЯ
local gHome1 = makeGroup("home", "L", "home_title")
create("TextLabel", {
    Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1,
    Text = "Добро пожаловать в SusPop Studio",
    Font = FONT_BOLD, TextSize = 16, TextColor3 = Color3.fromRGB(245,247,252),
    TextXAlignment = Enum.TextXAlignment.Left,
    LayoutOrder = #gHome1:GetChildren() + 1,
}, gHome1)

-- ВИЗУАЛ
local gVisuals = makeGroup("visuals", "L", "grp_esp_main")
makeToggle(gVisuals, "esp_players", "ESP игроки")
makeToggle(gVisuals, "esp_name", "Имя")
makeToggle(gVisuals, "esp_dist", "Дистанция")
makeToggle(gVisuals, "esp_hp", "HP-полоса")
makeSlider(gVisuals, "max_dist", "Макс. дистанция", 50, 1000, false)

local gChams = makeGroup("visuals", "R", "grp_chams")
makeToggle(gChams, "chams", "Включить Chams")
makeToggle(gChams, "chams_monsters", "Чамсы монстров")
makeToggle(gChams, "chams_pulse", "Пульсация")
makeSlider(gChams, "chams_range", "Дальность", 50, 1000, false)
makeSlider(gChams, "chams_opacity", "Прозрачность", 0.05, 0.95, true)

-- АИМ
local gAim = makeGroup("aim", "L", "grp_aim")
makeToggle(gAim, "aim_circle", "Круг аима")
makeSlider(gAim, "aim_fov", "FOV аима", 10, 300, false)
makeSlider(gAim, "aim_smooth", "Плавность", 1, 20, false)

local gTracers = makeGroup("aim", "R", "grp_tracers")
makeToggle(gTracers, "tracers", "Трейсеры пуль")

-- ПРОЧЕЕ
local gMove = makeGroup("misc", "L", "grp_move")
makeToggle(gMove, "speedhack", "Speedhack")
makeSlider(gMove, "speed", "Скорость", 16, 120, false)
makeToggle(gMove, "noclip", "NoClip")

-- КОНФИГИ
local gCfg = makeGroup("configs", "L", "grp_configs")
makeButton(gCfg, "Загрузить", function()
    loadConfig()
    applyTheme(Config.theme)
    showToast("Конфигурация загружена", Config.accent_color)
end, true)
makeButton(gCfg, "Сохранить", function()
    saveConfig()
    showToast("Конфигурация сохранена", Config.accent_color)
end, false)

local gCfgIO = makeGroup("configs", "R", "grp_cfg_io")
makeButton(gCfgIO, "Экспорт в буфер", function()
    local out = {}
    for k, v in pairs(Config) do out[k] = serialize(v) end
    pcall(function() setclipboard(HttpService:JSONEncode(out)) end)
    showToast("JSON скопирован", Config.accent_color)
end, false)
makeButton(gCfgIO, "Импорт из буфера", function()
    local ok, clip = pcall(function() return getclipboard() end)
    if ok and clip and clip ~= "" then
        pcall(function()
            local data = HttpService:JSONDecode(clip)
            for k, v in pairs(data) do
                if Config[k] ~= nil then Config[k] = deserialize(v) end
            end
            applyTheme(Config.theme)
        end)
        showToast("Данные импортированы", Config.accent_color)
    end
end, false)

-- НАСТРОЙКИ
local gThemes = makeGroup("settings", "L", "grp_themes")
local themeIds = {"glass", "dark", "light", "neon"}
for _, tid in ipairs(themeIds) do
    makeButton(gThemes, tid, function()
        applyTheme(tid)
        showToast("Тема обновлена", Config.accent_color)
    end, false)
end

local gAccent = makeGroup("settings", "R", "grp_accent")
makeColorPalette(gAccent, "accent_color", "Цвет акцента")

-- ============================================================
-- 12. ЛОКАЛИЗАЦИЯ + ЗАПУСК
-- ============================================================
local function refreshLanguage()
    local loc = LOC[Config.language] or LOC.RU
    if wTitle then
        wTitle.Text = loc.welcome
        wSub.Text = loc.welcome_sub
        wEnterBtn.Text = loc.enter
    end
    if langTitleLbl then
        langTitleLbl.Text = loc.lang_title
        langSubLbl.Text = loc.lang_sub
    end
    if confirmBtn then
        confirmBtn.Text = loc.confirm
    end
end

local function selectLanguageAndProceed(code)
    if not code then return end
    Config.language = code
    refreshLanguage()

    tween(langCard, 0.3, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    tween(langStroke, 0.3, { Transparency = 1 })
    tween(confirmBtn, 0.3, { BackgroundTransparency = 1, TextTransparency = 1 })
    task.wait(0.32)
    langGui:Destroy()

    welcomeDim.Visible = true
    welcomeCard.Visible = true
    welcomeCard.BackgroundTransparency = 1
    welcomeCard.Position = UDim2.new(0.5, 0, 0.5, 48)
    local loc = LOC[Config.language] or LOC.RU
    wTitle.Text = loc.welcome
    wSub.Text = loc.welcome_sub
    wEnterBtn.Text = loc.enter

    tween(welcomeCard, 0.42, { BackgroundTransparency = 0.06, Position = UDim2.new(0.5, 0, 0.5, 0) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

    local finished = false
    local function finishWelcome()
        if finished then return end
        finished = true
        tween(welcomeCard, 0.3, { BackgroundTransparency = 1, Position = UDim2.new(0.5, 0, 0.5, -40) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        tween(welcomeDim, 0.32, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        task.wait(0.34)
        welcomeGui:Destroy()

        mainCanvas.Visible = true
        mainCanvas.BackgroundTransparency = 1
        mainCanvas.Position = UDim2.new(0.5, 0, 0.5, 28)
        tween(mainCanvas, 0.45, {
            BackgroundTransparency = 0.16,
            Position = UDim2.new(0.5, 0, 0.5, 0),
        }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

        task.wait(0.15)
        switchTab("visuals")
        task.wait(0.15)
        switchTab("home")
    end

    wEnterBtn.MouseButton1Click:Connect(finishWelcome)
    task.delay(3.2, finishWelcome)
end

-- Подписки
local selectedLang = Config.language or "RU"
local function setSelectedLang(code)
    selectedLang = code
    for c, data in pairs(langButtons) do
        local active = (c == code)
        tween(data.stroke, 0.16, {
            Transparency = active and 0 or 0.82,
            Color = active and Color3.new(1,1,1) or Color3.fromRGB(255,255,255),
        })
        tween(data.btn, 0.16, {
            BackgroundColor3 = active and Color3.fromRGB(40,46,70) or Color3.fromRGB(24,29,46),
        })
    end
end
setSelectedLang(selectedLang)

for code, data in pairs(langButtons) do
    data.btn.MouseButton1Click:Connect(function()
        setSelectedLang(code)
    end)
end

confirmBtn.MouseButton1Click:Connect(function()
    selectLanguageAndProceed(selectedLang)
end)

-- RGB / частицы / FPS
local frameCounter = 0
local frameTimer = tick()
RS.RenderStepped:Connect(function(dt)
    local now = tick()
    if Config.accentRGB then
        local c1 = rgbColor(now, 0)
        local c2 = rgbColor(now, 0.35)
        local c3 = rgbColor(now, 0.7)
        local seq = ColorSequence.new({
            ColorSequenceKeypoint.new(0, c1),
            ColorSequenceKeypoint.new(0.5, c2),
            ColorSequenceKeypoint.new(1, c3),
        })
        for _, g in ipairs(ThemeRegistry.RGBGradients) do g.Color = seq end
        for _, f in ipairs(ThemeRegistry.AccentFills) do f.BackgroundColor3 = c2 end
        for _, s in ipairs(ThemeRegistry.AccentStrokes) do s.Color = c2 end
        for _, t in ipairs(ThemeRegistry.AccentTexts) do t.TextColor3 = c2 end
    end
    frameCounter = frameCounter + 1
    if now - frameTimer >= 0.5 then
        frameCounter = 0
        frameTimer = now
    end
end)

-- Запуск сцены выбора языка
langCard.BackgroundTransparency = 1
langStroke.Transparency = 1
langCard.Position = UDim2.new(0.5, 0, 0.5, 60)
tween(langCard, 0.45, { BackgroundTransparency = 0.08, Position = UDim2.new(0.5, 0, 0.5, 0) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
tween(langStroke, 0.45, { Transparency = 0.75 })

print("[SusPop] script fully loaded")

applyTheme(Config.theme)
