-- ============================================================
--  SusPop Studio · Premium UI Shell (Liquid Glass / RGB Edition)
--  Полностью автономный визуальный интерфейс (UI-only)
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

local FONT_BOLD   = Enum.Font.GothamBold
local FONT_MED    = Enum.Font.GothamMedium
local FONT_REG    = Enum.Font.Gotham

-- ============================================================
-- 1. ЛОКАЛИЗАЦИЯ (RU / EN / DE / ES)
-- ============================================================
local LOC = {
    RU = {
        lang_title = "Выберите язык",
        lang_sub = "Выберите предпочитаемый язык интерфейса",
        ru = "Русский", en = "English", de = "Deutsch", es = "Español",
        welcome = "Вас приветствует SusPop Studio",
        welcome_sub = "Премиальный интерфейс успешно загружен",
        enter = "Войти в меню",
        loading = "Инициализация Liquid Glass...",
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
        esp_players = "ESP игроки",
        esp_name = "Имя",
        esp_dist = "Дистанция",
        esp_hp = "HP-полоса",
        chams_enable = "Включить Chams",
        chams_monsters = "Чамсы монстров",
        chams_pulse = "Пульсация (RGB)",
        particles_enable = "Частицы на фоне",
        fullbright = "Fullbright",
        nofog = "Убрать туман",
        max_dist = "Макс. дистанция",
        chams_range = "Дальность Chams",
        chams_opacity = "Прозрачность",
        particles_count = "Количество частиц",
        particles_size = "Размер частиц",
        particles_speed = "Скорость полёта",
        aim_circle = "Круг аима",
        aim_fov = "FOV аима",
        aim_smooth = "Плавность",
        tracers_enable = "Трейсеры пуль",
        speedhack = "Speedhack",
        speed = "Скорость",
        noclip = "NoClip",
        col_esp = "Цвет ESP / Chams",
        col_hp = "Цвет HP-полосы",
        col_accent = "Цвет акцента",
        rgb_mode = "RGB переливание",
        btn_load = "Загрузить конфиг",
        btn_save = "Сохранить конфиг",
        btn_export = "Экспорт в буфер",
        btn_import = "Импорт из буфера",
        theme_glass = "Жидкое стекло",
        theme_dark = "Тёмная",
        theme_light = "Светлая",
        theme_neon = "Неоновая",
        toast_saved = "Конфигурация сохранена",
        toast_loaded = "Конфигурация загружена",
        toast_exported = "JSON скопирован в буфер обмена",
        toast_imported = "Данные импортированы из буфера",
        toast_lang = "Язык успешно изменён",
        toast_theme = "Тема оформления обновлена",
        live_fps = "FPS",
        live_ping = "PING",
        preview_name = "Target_Player",
        preview_dist = "[48m]",
        status_premium = "PREMIUM",
    },
    EN = {
    lang_title = "Select Language",
    lang_sub = "Choose your preferred interface language",
    ru = "Русский", en = "English", de = "Deutsch", es = "Español",
    welcome = "Welcome to SusPop Studio",
    welcome_sub = "Premium interface loaded successfully",
    enter = "Enter Menu",
    loading = "Initializing Liquid Glass...",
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
    esp_players = "ESP Players",
    esp_name = "Name",
    esp_dist = "Distance",
    esp_hp = "HP Bar",
    chams_enable = "Enable Chams",
    chams_monsters = "Monster Chams",
    chams_pulse = "Pulse (RGB)",
    particles_enable = "Background Particles",
    fullbright = "Fullbright",
    nofog = "No Fog",
    max_dist = "Max Distance",
    chams_range = "Chams Range",
    chams_opacity = "Opacity",
    particles_count = "Particle Count",
    particles_size = "Particle Size",
    particles_speed = "Particle Speed",
    aim_circle = "Aim Circle",
    aim_fov = "Aim FOV",
    aim_smooth = "Smoothness",
    tracers_enable = "Bullet Tracers",
    speedhack = "Speedhack",
    speed = "Speed",
    noclip = "NoClip",
    col_esp = "ESP / Chams Color",
    col_hp = "HP Bar Color",
    col_accent = "Accent Color",
    rgb_mode = "RGB Gradient",
    btn_load = "Load Config",
    btn_save = "Save Config",
    btn_export = "Export to Clipboard",
    btn_import = "Import from Clipboard",
    theme_glass = "Liquid Glass",
    theme_dark = "Dark",
    theme_light = "Light",
    theme_neon = "Neon",
    toast_saved = "Configuration saved",
    toast_loaded = "Configuration loaded",
    toast_exported = "JSON copied to clipboard",
    toast_imported = "Data imported from clipboard",
    toast_lang = "Language changed",
    toast_theme = "Theme updated",
    live_fps = "FPS",
    live_ping = "PING",
    preview_name = "Target_Player",
    preview_dist = "[48m]",
    status_premium = "PREMIUM",
},
DE = {
    lang_title = "Sprache auswählen",
    lang_sub = "Wählen Sie Ihre bevorzugte Sprache",
    ru = "Русский", en = "English", de = "Deutsch", es = "Español",
    welcome = "Willkommen bei SusPop Studio",
    welcome_sub = "Premium-Oberfläche erfolgreich geladen",
    enter = "Menü betreten",
    loading = "Liquid Glass wird initialisiert...",
    tabs = { home="Start", visuals="Visuell", aim="Aim", misc="Sonstiges", configs="Konfigs", settings="Einstellungen" },
    home_title = "Dashboard",
    home_sub = "Willkommen bei SusPop Studio",
    home_active = "Aktive Module",
    home_fps = "Bildrate",
    home_ping = "Netzwerklatenz",
    home_status = "Abonnement: PREMIUM",
    home_hint = "Wählen Sie links einen Bereich aus",
    grp_esp_preview = "LIVE ESP VORSCHAU",
    grp_esp_main = "HAUPT-ESP",
    grp_esp_colors = "FARBEN & PALETTE",
    grp_chams = "CHAMS / LEUCHTEN",
    grp_world = "WELT & EFFEKTE",
    grp_particles = "PARTIKEL",
    grp_aim = "AIM ASSIST",
    grp_tracers = "BULLET TRACERS",
    grp_move = "BEWEGUNG",
    grp_configs = "KONFIG-MANAGER",
    grp_cfg_io = "ZWISCHENABLAGE",
    grp_themes = "DESIGN-THEMEN",
    grp_accent = "AKZENTFARBE",
    grp_lang = "SPRACHE",
    esp_players = "ESP Spieler",
    esp_name = "Name",
    esp_dist = "Distanz",
    esp_hp = "HP-Leiste",
    chams_enable = "Chams aktivieren",
    chams_monsters = "Monster-Chams",
    chams_pulse = "Pulsieren (RGB)",
    particles_enable = "Hintergrund-Partikel",
    fullbright = "Fullbright",
    nofog = "Kein Nebel",
    max_dist = "Max. Distanz",
    chams_range = "Chams-Reichweite",
    chams_opacity = "Deckkraft",
    particles_count = "Partikelanzahl",
    particles_size = "Partikelgröße",
    particles_speed = "Geschwindigkeit",
    aim_circle = "Aim-Kreis",
    aim_fov = "Aim-FOV",
    aim_smooth = "Glättung",
    tracers_enable = "Bullet Tracers",
    speedhack = "Speedhack",
    speed = "Geschwindigkeit",
    noclip = "NoClip",
    col_esp = "ESP / Chams Farbe",
    col_hp = "HP-Farbe",
    col_accent = "Akzentfarbe",
    rgb_mode = "RGB-Verlauf",
    btn_load = "Konfig laden",
    btn_save = "Konfig speichern",
    btn_export = "In Zwischenablage kopieren",
    btn_import = "Aus Zwischenablage importieren",
    theme_glass = "Liquid Glass",
    theme_dark = "Dunkel",
    theme_light = "Hell",
    theme_neon = "Neon",
    toast_saved = "Konfiguration gespeichert",
    toast_loaded = "Konfiguration geladen",
    toast_exported = "JSON in Zwischenablage kopiert",
    toast_imported = "Daten importiert",
    toast_lang = "Sprache geändert",
    toast_theme = "Design aktualisiert",
    live_fps = "FPS",
    live_ping = "PING",
    preview_name = "Target_Player",
    preview_dist = "[48m]",
    status_premium = "PREMIUM",
},
        ES = {
        lang_title = "Seleccionar idioma",
        lang_sub = "Elige tu idioma preferido para la interfaz",
        ru = "Русский", en = "English", de = "Deutsch", es = "Español",
        welcome = "Bienvenido a SusPop Studio",
        welcome_sub = "Interfaz premium cargada correctamente",
        enter = "Entrar al menú",
        loading = "Inicializando Liquid Glass...",
        tabs = { home="Inicio", visuals="Visual", aim="Aim", misc="Varios", configs="Configs", settings="Ajustes" },
        home_title = "Panel principal",
        home_sub = "Bienvenido a SusPop Studio",
        home_active = "Módulos activos",
        home_fps = "Fotogramas por segundo",
        home_ping = "Latencia de red",
        home_status = "Suscripción: PREMIUM",
        home_hint = "Selecciona una sección a la izquierda",
        grp_esp_preview = "VISTA PREVIA ESP EN VIVO",
        grp_esp_main = "ESP PRINCIPAL",
        grp_esp_colors = "COLORES Y PALETA",
        grp_chams = "CHAMS / BRILLO",
        grp_world = "MUNDO Y EFECTOS",
        grp_particles = "PARTÍCULAS",
        grp_aim = "AIM ASSIST",
        grp_tracers = "BULLET TRACERS",
        grp_move = "MOVIMIENTO",
        grp_configs = "GESTOR DE CONFIGS",
        grp_cfg_io = "PORTAPAPELES",
        grp_themes = "TEMAS DE INTERFAZ",
        grp_accent = "COLOR DE ACENTO",
        grp_lang = "IDIOMA",
        esp_players = "ESP Jugadores",
        esp_name = "Nombre",
        esp_dist = "Distancia",
        esp_hp = "Barra de HP",
        chams_enable = "Activar Chams",
        chams_monsters = "Chams de monstruos",
        chams_pulse = "Pulso (RGB)",
        particles_enable = "Partículas de fondo",
        fullbright = "Fullbright",
        nofog = "Quitar niebla",
        max_dist = "Distancia máxima",
        chams_range = "Alcance de Chams",
        chams_opacity = "Opacidad",
        particles_count = "Cantidad de partículas",
        particles_size = "Tamaño de partícula",
        particles_speed = "Velocidad",
        aim_circle = "Círculo de Aim",
        aim_fov = "FOV de Aim",
        aim_smooth = "Suavidad",
        tracers_enable = "Trazadores de bala",
        speedhack = "Speedhack",
        speed = "Velocidad",
        noclip = "NoClip",
        col_esp = "Color de ESP / Chams",
        col_hp = "Color de barra HP",
        col_accent = "Color de acento",
        rgb_mode = "Modo RGB",
        btn_load = "Cargar config",
        btn_save = "Guardar config",
        btn_export = "Exportar al portapapeles",
        btn_import = "Importar del portapapeles",
        theme_glass = "Liquid Glass",
        theme_dark = "Oscuro",
        theme_light = "Claro",
        theme_neon = "Neón",
        toast_saved = "Configuración guardada",
        toast_loaded = "Configuración cargada",
        toast_exported = "JSON copiado al portapapeles",
        toast_imported = "Datos importados",
        toast_lang = "Idioma cambiado",
        toast_theme = "Tema actualizado",
        live_fps = "FPS",
        live_ping = "PING",
        preview_name = "Target_Player",
        preview_dist = "[48m]",
        status_premium = "PREMIUM",
    },
}

-- ============================================================
-- 2. СОСТОЯНИЕ И КОНФИГУРАЦИЯ
-- ============================================================
local hasFS = (typeof(writefile) == "function") and (typeof(readfile) == "function")
local CFG_FILE = "SusPopStudio_ui_config.json"

local Config = {
    language = "RU",
    theme = "glass",
    accentRGB = true,
    particles = true,

    esp_players = true,
    esp_name = true,
    esp_dist = true,
    esp_hp = true,
    chams = true,
    chams_monsters = true,
    chams_pulse = true,
    fullbright = false,
    nofog = false,

    max_dist = 500,
    chams_range = 450,
    chams_opacity = 0.42,
    particles_count = 45,
    particles_size = 6,
    particles_speed = 1.0,

    aim_circle = true,
    aim_fov = 90,
    aim_smooth = 5,
    tracers = true,

    speedhack = false,
    speed = 22,
    noclip = false,

    accent_color = Color3.fromRGB(124, 92, 255),
    esp_color = Color3.fromRGB(0, 190, 255),
    hp_color = Color3.fromRGB(0, 255, 120),
    accent_palette = Color3.fromRGB(124, 92, 255),
}

local function serialize(v)
    if typeof(v) == "Color3" then
        return { __c = true, r = v.R, g = v.G, b = v.B }
    end
    return v
end

local function deserialize(v)
    if type(v) == "table" and v.__c then
        return Color3.new(v.r, v.g, v.b)
    end
    return v
end

local function saveConfig()
    if not hasFS then return end
    pcall(function()
        local out = {}
        for k, v in pairs(Config) do
            out[k] = serialize(v)
        end
        writefile(CFG_FILE, HttpService:JSONEncode(out))
    end)
end

local function loadConfig()
    if not hasFS then return end
    pcall(function()
        if isfile(CFG_FILE) then
            local data = HttpService:JSONDecode(readfile(CFG_FILE))
            for k, v in pairs(data) do
                if Config[k] ~= nil then
                    Config[k] = deserialize(v)
                end
            end
        end
    end)
end

loadConfig()
-- ============================================================
-- 3. ТЕМЫ И РЕЕСТР ЭЛЕМЕНТОВ
-- ============================================================
local ThemeRegistry = {
    Windows = {},
    Panels = {},
    Cards = {},
    Strokes = {},
    AccentFills = {},
    AccentStrokes = {},
    AccentTexts = {},
    MainTexts = {},
    MutedTexts = {},
    Corners = {},
    RGBGradients = {},
    TabButtons = {},
    TabIndicators = {},
}

local function reg(list, item)
    table.insert(list, item)
    return item
end

local THEMES = {
    glass = {
        windowBg = Color3.fromRGB(14, 17, 27),
        windowTrans = 0.16,
        panelBg = Color3.fromRGB(18, 22, 35),
        panelTrans = 0.22,
        cardBg = Color3.fromRGB(24, 29, 46),
        cardTrans = 0.30,
        border = Color3.fromRGB(255, 255, 255),
        borderTrans = 0.72,
        text = Color3.fromRGB(245, 247, 252),
        muted = Color3.fromRGB(148, 158, 180),
        accent1 = Color3.fromRGB(124, 92, 255),
        accent2 = Color3.fromRGB(34, 211, 238),
        corner = 16,
        isLight = false,
    },
    dark = {
        windowBg = Color3.fromRGB(10, 11, 15),
        windowTrans = 0.05,
        panelBg = Color3.fromRGB(16, 17, 23),
        panelTrans = 0.08,
        cardBg = Color3.fromRGB(22, 23, 32),
        cardTrans = 0.10,
        border = Color3.fromRGB(255, 255, 255),
        borderTrans = 0.82,
        text = Color3.fromRGB(242, 244, 250),
        muted = Color3.fromRGB(130, 136, 150),
        accent1 = Color3.fromRGB(56, 189, 248),
        accent2 = Color3.fromRGB(129, 140, 248),
        corner = 12,
        isLight = false,
    },
    light = {
        windowBg = Color3.fromRGB(238, 241, 250),
        windowTrans = 0.12,
        panelBg = Color3.fromRGB(246, 248, 255),
        panelTrans = 0.18,
        cardBg = Color3.fromRGB(255, 255, 255),
        cardTrans = 0.25,
        border = Color3.fromRGB(255, 255, 255),
        borderTrans = 0.45,
        text = Color3.fromRGB(20, 24, 38),
        muted = Color3.fromRGB(96, 106, 130),
        accent1 = Color3.fromRGB(124, 58, 237),
        accent2 = Color3.fromRGB(37, 99, 235),
        corner = 18,
        isLight = true,
    },
    neon = {
        windowBg = Color3.fromRGB(5, 6, 12),
        windowTrans = 0.04,
        panelBg = Color3.fromRGB(9, 10, 20),
        panelTrans = 0.10,
        cardBg = Color3.fromRGB(14, 15, 30),
        cardTrans = 0.16,
        border = Color3.fromRGB(255, 255, 255),
        borderTrans = 0.65,
        text = Color3.fromRGB(240, 246, 255),
        muted = Color3.fromRGB(130, 145, 185),
        accent1 = Color3.fromRGB(236, 72, 153),
        accent2 = Color3.fromRGB(34, 211, 238),
        corner = 14,
        isLight = false,
    },
}

local function rgbColor(t, offset)
    return Color3.fromHSV((t * 0.12 + (offset or 0)) % 1, 0.72, 1)
end
local function applyTheme(themeName)
    local th = THEMES[themeName] or THEMES.glass
    Config.theme = themeName
    local ti = TweenInfo.new(0.28, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    for _, f in ipairs(ThemeRegistry.Windows) do
        TS:Create(f, ti, { BackgroundColor3 = th.windowBg, BackgroundTransparency = th.windowTrans }):Play()
    end
    for _, f in ipairs(ThemeRegistry.Panels) do
        TS:Create(f, ti, { BackgroundColor3 = th.panelBg, BackgroundTransparency = th.panelTrans }):Play()
    end
    for _, f in ipairs(ThemeRegistry.Cards) do
        TS:Create(f, ti, { BackgroundColor3 = th.cardBg, BackgroundTransparency = th.cardTrans }):Play()
    end
    for _, s in ipairs(ThemeRegistry.Strokes) do
        TS:Create(s, ti, { Color = th.border, Transparency = th.borderTrans }):Play()
    end
    for _, t in ipairs(ThemeRegistry.MainTexts) do
        TS:Create(t, ti, { TextColor3 = th.text }):Play()
    end
    for _, t in ipairs(ThemeRegistry.MutedTexts) do
        TS:Create(t, ti, { TextColor3 = th.muted }):Play()
    end
    for _, c in ipairs(ThemeRegistry.Corners) do
        TS:Create(c, ti, { CornerRadius = UDim.new(0, th.corner) }):Play()
    end
    for _, f in ipairs(ThemeRegistry.AccentFills) do
        if not Config.accentRGB then
            TS:Create(f, ti, { BackgroundColor3 = Config.accent_color }):Play()
        end
    end
    for _, s in ipairs(ThemeRegistry.AccentStrokes) do
        if not Config.accentRGB then
            TS:Create(s, ti, { Color = Config.accent_color }):Play()
        end
    end
    for _, t in ipairs(ThemeRegistry.AccentTexts) do
        if not Config.accentRGB then
            TS:Create(t, ti, { TextColor3 = Config.accent_color }):Play()
        end
    end
    for _, g in ipairs(ThemeRegistry.RGBGradients) do
        if not Config.accentRGB then
            g.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Config.accent_color),
                ColorSequenceKeypoint.new(1, Config.accent_color:Lerp(Color3.new(1,1,1), 0.25)),
            })
        end
    end
end
-- ============================================================
-- 4. БАЗОВЫЕ ХЕЛПЕРЫ UI
-- ============================================================
local function create(class, props, parent)
    local inst = Instance.new(class)
    for k, v in pairs(props or {}) do
        inst[k] = v
    end
    if parent then
        inst.Parent = parent
    end
    return inst
end

local function addCorner(parent, radius)
    local c = create("UICorner", { CornerRadius = UDim.new(0, radius or 12) }, parent)
    return reg(ThemeRegistry.Corners, c)
end

local function addStroke(parent, color, trans, thick)
    local s = create("UIStroke", {
        Color = color or Color3.fromRGB(255, 255, 255),
        Transparency = trans or 0.75,
        Thickness = thick or 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, parent)
    return reg(ThemeRegistry.Strokes, s)
end

local function makeRGBGradient(parent, angle)
    local g = create("UIGradient", {
        Rotation = angle or 0,
    }, parent)
    reg(ThemeRegistry.RGBGradients, g)
    return g
end

local function tween(inst, time, props, style, dir)
    local ti = TweenInfo.new(
        time or 0.22,
        style or Enum.EasingStyle.Quint,
        dir or Enum.EasingDirection.Out
    )
    local tw = TS:Create(inst, ti, props)
    tw:Play()
    return tw
end

-- ============================================================
-- 5. ТОСТЫ (УВЕДОМЛЕНИЯ)
-- ============================================================
local toastGui = create("ScreenGui", {
    Name = "SusPop_Toasts",
    ResetOnSpawn = false,
    DisplayOrder = 99999,
    IgnoreGuiInset = true,
}, PARENT)

local toastHolder = create("Frame", {
    Size = UDim2.new(0, 320, 1, -20),
    Position = UDim2.new(1, -340, 0, 14),
    BackgroundTransparency = 1,
}, toastGui)

local toastLayout = create("UIListLayout", {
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
    local st = create("UIStroke", {
        Color = accent or Config.accent_color,
        Transparency = 0.45,
        Thickness = 1.2,
    }, card)

    local dot = create("Frame", {
        Size = UDim2.new(0, 10, 0, 10),
        Position = UDim2.new(0, 14, 0.5, -5),
        BackgroundColor3 = accent or Config.accent_color,
        BorderSizePixel = 0,
    }, card)
    addCorner(dot, 99)

    local lbl = create("TextLabel", {
        Size = UDim2.new(1, -44, 1, 0),
        Position = UDim2.new(0, 34, 0, 0),
        BackgroundTransparency = 1,
        Text = text,
        Font = FONT_MED,
        TextSize = 13,
        TextColor3 = Color3.fromRGB(245, 247, 252),
        TextXAlignment = Enum.TextXAlignment.Left,
    }, card)

    local bar = create("Frame", {
        Size = UDim2.new(0, 0, 0, 2),
        Position = UDim2.new(0, 0, 1, -2),
        BackgroundColor3 = accent or Config.accent_color,
        BorderSizePixel = 0,
    }, card)

    tween(card, 0.3, { Position = UDim2.new(0, 0, 0, 0) })
    tween(bar, 2.2, { Size = UDim2.new(1, 0, 0, 2) }, Enum.EasingStyle.Linear)
    task.delay(2.4, function()
        tween(card, 0.25, { Position = UDim2.new(1, 60, 0, 0), BackgroundTransparency = 1 })
        task.delay(0.28, function() card:Destroy() end)
    end)
end
-- ============================================================
-- 6. СИСТЕМА ЖИВЫХ 2D-ЧАСТИЦ И ГЛАВНЫХ АНИМАЦИЙ RGB
-- ============================================================
local bgFXGui = create("ScreenGui", {
    Name = "SusPop_BackgroundFX",
    ResetOnSpawn = false,
    DisplayOrder = 50,
    IgnoreGuiInset = true,
}, PARENT)

local fxLayer = create("Frame", {
    Size = UDim2.fromScale(1, 1),
    BackgroundTransparency = 1,
}, bgFXGui)

local PARTICLE_POOL = 60
local particles = {}

for i = 1, PARTICLE_POOL do
    local p = create("Frame", {
        Size = UDim2.new(0, 6, 0, 6),
        BackgroundColor3 = Config.esp_color,
        BackgroundTransparency = 0.45,
        BorderSizePixel = 0,
        Visible = false,
    }, fxLayer)
    addCorner(p, 99)
    particles[i] = {
        frame = p,
        x = math.random() * 1920,
        y = math.random() * 1080,
        vx = (math.random() - 0.5) * 35,
        vy = -(15 + math.random() * 45),
        phase = math.random() * math.pi * 2,
        active = false,
    }
end

-- ============================================================
-- 7. ШАГ 1 — ЭКРАН ВЫБОРА ЯЗЫКА
-- ============================================================
local langGui = create("ScreenGui", {
    Name = "SusPop_LangSelect",
    ResetOnSpawn = false,
    DisplayOrder = 10000,
    IgnoreGuiInset = true,
}, PARENT)

local langDim = create("Frame", {
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Color3.fromRGB(4, 5, 10),
    BackgroundTransparency = 0.12,
    BorderSizePixel = 0,
    Active = true,
    ZIndex = 1,
}, langGui)

local langCard = create("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.new(0, 500, 0, 420),
    BackgroundColor3 = Color3.fromRGB(14, 17, 27),
    BackgroundTransparency = 0.08,
    BorderSizePixel = 0,
    Active = true,
    ZIndex = 2,
}, langDim)
addCorner(langCard, 20)

local langStroke = create("UIStroke", {
    Color = Color3.fromRGB(255, 255, 255),
    Transparency = 0.75,
    Thickness = 1.2,
}, langCard)
local langGradStroke = create("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 92, 255)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(34, 211, 238)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(236, 72, 153)),
    }),
}, langStroke)

local langLogo = create("Frame", {
    Size = UDim2.new(0, 54, 0, 54),
    Position = UDim2.new(0.5, -27, 0, 34),
    BackgroundColor3 = Color3.fromRGB(124, 92, 255),
    BorderSizePixel = 0,
    ZIndex = 3,
}, langCard)
addCorner(langLogo, 16)
local langLogoGrad = create("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 92, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(34, 211, 238)),
    }),
}, langLogo)
local langLogoText = create("TextLabel", {
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    Text = "S",
    Font = FONT_BOLD,
    TextSize = 26,
    TextColor3 = Color3.new(1, 1, 1),
    ZIndex = 4,
}, langLogo)

local langTitleLbl = create("TextLabel", {
    Size = UDim2.new(1, -40, 0, 34),
    Position = UDim2.new(0, 20, 0, 104),
    BackgroundTransparency = 1,
    Text = "Выберите язык",
    Font = FONT_BOLD,
    TextSize = 22,
    TextColor3 = Color3.fromRGB(245, 247, 252),
    ZIndex = 3,
}, langCard)

local langSubLbl = create("TextLabel", {
    Size = UDim2.new(1, -40, 0, 22),
    Position = UDim2.new(0, 20, 0, 138),
    BackgroundTransparency = 1,
    Text = "Выберите предпочитаемый язык интерфейса",
    Font = FONT_REG,
    TextSize = 13,
    TextColor3 = Color3.fromRGB(148, 158, 180),
    ZIndex = 3,
}, langCard)

local langGrid = create("Frame", {
    Size = UDim2.new(1, -40, 0, 140),
    Position = UDim2.new(0, 20, 0, 176),
    BackgroundTransparency = 1,
    Active = true,
    ZIndex = 3,
}, langCard)

local langGridLayout = create("UIGridLayout", {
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
            BorderSizePixel = 0,
            Text = "",
            AutoButtonColor = false,
            Active = true,
            ZIndex = 4,
            LayoutOrder = idx,
        }, langGrid)
        addCorner(b, 12)
        local st = create("UIStroke", {
            Color = Color3.fromRGB(255, 255, 255),
            Transparency = 0.82,
            Thickness = 1,
        }, b)
        local t = create("TextLabel", {
            Size = UDim2.new(1, -12, 0, 26),
            Position = UDim2.new(0, 8, 0, 8),
            BackgroundTransparency = 1,
            Text = item.label,
            Font = FONT_BOLD,
            TextSize = 14,
            TextColor3 = Color3.fromRGB(245, 247, 252),
            TextXAlignment = Enum.TextXAlignment.Left,
            Active = false,
            ZIndex = 5,
        }, b)
        local s = create("TextLabel", {
            Size = UDim2.new(1, -12, 0, 16),
            Position = UDim2.new(0, 8, 0, 34),
            BackgroundTransparency = 1,
            Text = item.sub,
            Font = FONT_MED,
            TextSize = 11,
            TextColor3 = Color3.fromRGB(148, 158, 180),
            TextXAlignment = Enum.TextXAlignment.Left,
            Active = false,
            ZIndex = 5,
        }, b)
        langButtons[item.code] = { btn = b, stroke = st, title = t, sub = s }
        b.MouseEnter:Connect(function()
            tween(b, 0.16, { BackgroundTransparency = 0.08 })
            st.Transparency = 0.3
        end)
        b.MouseLeave:Connect(function()
            tween(b, 0.16, { BackgroundTransparency = 0.25 })
            st.Transparency = 0.82
        end)
    end
end
buildLangButtons()
-- ============================================================
-- 8. ШАГ 2 — ЭКРАН ПРИВЕТСТВИЯ
-- ============================================================
local welcomeGui = create("ScreenGui", {
    Name = "SusPop_Welcome",
    ResetOnSpawn = false,
    DisplayOrder = 9999,
    IgnoreGuiInset = true,
}, PARENT)

local welcomeDim = create("Frame", {
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Color3.fromRGB(4, 5, 10),
    BackgroundTransparency = 0.15,
    BorderSizePixel = 0,
    Visible = false,
}, welcomeGui)

local welcomeCard = create("CanvasGroup", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 30),
    Size = UDim2.new(0, 520, 0, 330),
    BackgroundColor3 = Color3.fromRGB(14, 17, 27),
    BackgroundTransparency = 0.06,
    BorderSizePixel = 0,
    GroupTransparency = 1,
    Visible = false,
}, welcomeDim)
addCorner(welcomeCard, 22)
local welcomeStroke = create("UIStroke", {
    Color = Color3.fromRGB(255, 255, 255),
    Transparency = 0.7,
    Thickness = 1.4,
}, welcomeCard)
local welcomeStrokeGrad = create("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 92, 255)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(34, 211, 238)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(236, 72, 153)),
    }),
}, welcomeStroke)

local wLogo = create("Frame", {
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 34),
    Size = UDim2.new(0, 68, 0, 68),
    BackgroundColor3 = Color3.fromRGB(124, 92, 255),
    BorderSizePixel = 0,
}, welcomeCard)
addCorner(wLogo, 20)
local wLogoGrad = create("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 92, 255)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(34, 211, 238)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(236, 72, 153)),
    }),
    Rotation = 45,
}, wLogo)
local wLogoIcon = create("TextLabel", {
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    Text = "S",
    Font = FONT_BOLD,
    TextSize = 32,
    TextColor3 = Color3.new(1, 1, 1),
}, wLogo)

local wTitle = create("TextLabel", {
    Size = UDim2.new(1, -40, 0, 38),
    Position = UDim2.new(0, 20, 0, 120),
    BackgroundTransparency = 1,
    Text = "Вас приветствует SusPop Studio",
    Font = FONT_BOLD,
    TextSize = 22,
    TextColor3 = Color3.fromRGB(245, 247, 252),
    TextScaled = false,
}, welcomeCard)
local wTitleGrad = create("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(180, 160, 255)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(120, 230, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 150, 220)),
    }),
}, wTitle)

local wSub = create("TextLabel", {
    Size = UDim2.new(1, -40, 0, 22),
    Position = UDim2.new(0, 20, 0, 164),
    BackgroundTransparency = 1,
    Text = "Премиальный интерфейс успешно загружен",
    Font = FONT_REG,
    TextSize = 13,
    TextColor3 = Color3.fromRGB(148, 158, 180),
}, welcomeCard)

local wEnterBtn = create("TextButton", {
    AnchorPoint = Vector2.new(0.5, 1),
    Position = UDim2.new(0.5, 0, 1, -28),
    Size = UDim2.new(0, 200, 0, 42),
    BackgroundColor3 = Color3.fromRGB(124, 92, 255),
    BorderSizePixel = 0,
    Text = "Войти в меню",
    Font = FONT_BOLD,
    TextSize = 14,
    TextColor3 = Color3.new(1, 1, 1),
    AutoButtonColor = false,
}, welcomeCard)
addCorner(wEnterBtn, 12)
local wEnterGrad = create("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 92, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(34, 211, 238)),
    }),
    Rotation = 0,
}, wEnterBtn)
-- ============================================================
-- 9. ГЛАВНОЕ ОКНО МЕНЮ (ИЗНАЧАЛЬНО СКРЫТО)
-- ============================================================
local menuGui = create("ScreenGui", {
    Name = "SusPop_MainMenu",
    ResetOnSpawn = false,
    DisplayOrder = 5000,
    IgnoreGuiInset = true,
}, PARENT)

local mainCanvas = create("CanvasGroup", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.new(0, 920, 0, 590),
    BackgroundColor3 = Color3.fromRGB(14, 17, 27),
    BackgroundTransparency = 0.16,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    GroupTransparency = 1,
    Visible = false,
}, menuGui)
reg(ThemeRegistry.Windows, mainCanvas)
addCorner(mainCanvas, 16)
local mainStroke = addStroke(mainCanvas, Color3.fromRGB(255, 255, 255), 0.72, 1.2)
local mainStrokeGrad = makeRGBGradient(mainStroke, 0)

-- Тонкий внутренний блик сверху (эффект Liquid Glass)
local topGlint = create("Frame", {
    Size = UDim2.new(1, -32, 0, 1),
    Position = UDim2.new(0, 16, 0, 1),
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BackgroundTransparency = 0.72,
    BorderSizePixel = 0,
}, mainCanvas)

-- Шапка окна (перетаскивание)
local topBar = create("Frame", {
    Size = UDim2.new(1, 0, 0, 46),
    BackgroundTransparency = 1,
    Active = true,
}, mainCanvas)

local tbLogo = create("Frame", {
    Size = UDim2.new(0, 26, 0, 26),
    Position = UDim2.new(0, 18, 0.5, -13),
    BackgroundColor3 = Config.accent_color,
    BorderSizePixel = 0,
}, topBar)
reg(ThemeRegistry.AccentFills, tbLogo)
addCorner(tbLogo, 8)
local tbLogoGrad = makeRGBGradient(tbLogo, 45)
local tbLogoText = create("TextLabel", {
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    Text = "S",
    Font = FONT_BOLD,
    TextSize = 13,
    TextColor3 = Color3.new(1, 1, 1),
}, tbLogo)

local tbTitle = create("TextLabel", {
    Size = UDim2.new(0, 180, 1, 0),
    Position = UDim2.new(0, 52, 0, 0),
    BackgroundTransparency = 1,
    Text = "SusPop Studio",
    Font = FONT_BOLD,
    TextSize = 14,
    TextColor3 = Color3.fromRGB(245, 247, 252),
    TextXAlignment = Enum.TextXAlignment.Left,
}, topBar)
reg(ThemeRegistry.MainTexts, tbTitle)

local tbBadge = create("Frame", {
    Size = UDim2.new(0, 72, 0, 22),
    Position = UDim2.new(0, 178, 0.5, -11),
    BackgroundColor3 = Config.accent_color,
    BackgroundTransparency = 0.82,
    BorderSizePixel = 0,
}, topBar)
reg(ThemeRegistry.AccentFills, tbBadge)
addCorner(tbBadge, 99)
local tbBadgeStroke = create("UIStroke", {
    Color = Config.accent_color,
    Transparency = 0.45,
    Thickness = 1,
}, tbBadge)
reg(ThemeRegistry.AccentStrokes, tbBadgeStroke)
local tbBadgeText = create("TextLabel", {
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    Text = "PREMIUM",
    Font = FONT_BOLD,
    TextSize = 9,
    TextColor3 = Config.accent_color,
}, tbBadge)
reg(ThemeRegistry.AccentTexts, tbBadgeText)

local tbClose = create("TextButton", {
    Size = UDim2.new(0, 28, 0, 28),
    Position = UDim2.new(1, -40, 0.5, -14),
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BackgroundTransparency = 0.92,
    BorderSizePixel = 0,
    Text = "×",
    Font = FONT_BOLD,
    TextSize = 18,
    TextColor3 = Color3.fromRGB(245, 247, 252),
    AutoButtonColor = false,
}, topBar)
addCorner(tbClose, 9)
tbClose.MouseEnter:Connect(function()
    tween(tbClose, 0.14, { BackgroundColor3 = Color3.fromRGB(239, 68, 68), BackgroundTransparency = 0.25 })
end)
tbClose.MouseLeave:Connect(function()
    tween(tbClose, 0.14, { BackgroundColor3 = Color3.fromRGB(255, 255, 255), BackgroundTransparency = 0.92 })
end)
tbClose.MouseButton1Click:Connect(function()
    tween(mainCanvas, 0.24, { GroupTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    task.delay(0.25, function()
        mainCanvas.Visible = false
        mainCanvas.GroupTransparency = 0
    end)
end)

-- Перетаскивание окна за шапку
local dragging = false
local dragStart = nil
local startPos = nil

topBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = mainCanvas.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        mainCanvas.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end
end)
-- ============================================================
-- 10. САЙДБАР И НАВИГАЦИЯ
-- ============================================================
local sidebar = create("Frame", {
    Size = UDim2.new(0, 184, 1, -58),
    Position = UDim2.new(0, 10, 0, 50),
    BackgroundColor3 = Color3.fromRGB(18, 22, 35),
    BackgroundTransparency = 0.22,
    BorderSizePixel = 0,
}, mainCanvas)
reg(ThemeRegistry.Panels, sidebar)
addCorner(sidebar, 14)
addStroke(sidebar, Color3.fromRGB(255, 255, 255), 0.86, 1)

-- Блок профиля снизу сайдбара
local profileBox = create("Frame", {
    Size = UDim2.new(1, -16, 0, 54),
    Position = UDim2.new(0, 8, 1, -62),
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BackgroundTransparency = 0.94,
    BorderSizePixel = 0,
}, sidebar)
reg(ThemeRegistry.Cards, profileBox)
addCorner(profileBox, 10)

local profAvatar = create("Frame", {
    Size = UDim2.new(0, 34, 0, 34),
    Position = UDim2.new(0, 10, 0.5, -17),
    BackgroundColor3 = Config.accent_color,
    BorderSizePixel = 0,
}, profileBox)
reg(ThemeRegistry.AccentFills, profAvatar)
addCorner(profAvatar, 99)
local profAvatarGrad = makeRGBGradient(profAvatar, 45)
local profAvatarText = create("TextLabel", {
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    Text = string.sub(LP.Name, 1, 1):upper(),
    Font = FONT_BOLD,
    TextSize = 15,
    TextColor3 = Color3.new(1, 1, 1),
}, profAvatar)

local profName = create("TextLabel", {
    Size = UDim2.new(1, -56, 0, 18),
    Position = UDim2.new(0, 52, 0, 9),
    BackgroundTransparency = 1,
    Text = LP.DisplayName,
    Font = FONT_BOLD,
    TextSize = 12,
    TextColor3 = Color3.fromRGB(245, 247, 252),
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
}, profileBox)
reg(ThemeRegistry.MainTexts, profName)

local profSub = create("TextLabel", {
    Size = UDim2.new(1, -56, 0, 15),
    Position = UDim2.new(0, 52, 0, 27),
    BackgroundTransparency = 1,
    Text = "Premium · Active",
    Font = FONT_MED,
    TextSize = 10,
    TextColor3 = Config.accent_color,
    TextXAlignment = Enum.TextXAlignment.Left,
}, profileBox)
reg(ThemeRegistry.AccentTexts, profSub)

-- Контейнер вкладок
local navHolder = create("Frame", {
    Size = UDim2.new(1, -16, 1, -116),
    Position = UDim2.new(0, 8, 0, 10),
    BackgroundTransparency = 1,
}, sidebar)
create("UIListLayout", {
    Padding = UDim.new(0, 5),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, navHolder)

local activePill = create("Frame", {
    Size = UDim2.new(1, 0, 0, 38),
    Position = UDim2.new(0, 0, 0, 0),
    BackgroundColor3 = Config.accent_color,
    BackgroundTransparency = 0.82,
    BorderSizePixel = 0,
    ZIndex = 2,
}, navHolder)
reg(ThemeRegistry.AccentFills, activePill)
addCorner(activePill, 10)
local activePillGrad = makeRGBGradient(activePill, 0)
local activePillStroke = create("UIStroke", {
    Color = Config.accent_color,
    Transparency = 0.45,
    Thickness = 1,
}, activePill)
reg(ThemeRegistry.AccentStrokes, activePillStroke)

local tabOrder = {"home", "visuals", "aim", "misc", "configs", "settings"}
local tabButtons = {}
local pages = {}
local currentTab = "home"

local pageHolder = create("Frame", {
    Size = UDim2.new(1, -204, 1, -68),
    Position = UDim2.new(0, 194, 0, 54),
    BackgroundTransparency = 1,
    ClipsDescendants = true,
}, mainCanvas)

local pageTitle = create("TextLabel", {
    Size = UDim2.new(1, -20, 0, 32),
    Position = UDim2.new(0, 10, 0, 2),
    BackgroundTransparency = 1,
    Text = "Главная",
    Font = FONT_BOLD,
    TextSize = 18,
    TextColor3 = Color3.fromRGB(245, 247, 252),
    TextXAlignment = Enum.TextXAlignment.Left,
}, pageHolder)
reg(ThemeRegistry.MainTexts, pageTitle)

local function bindText(obj, key)
    obj:SetAttribute("LocKey", key)
    return obj
end

local function makeTabButton(id, locKey, order)
    local btn = create("TextButton", {
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        LayoutOrder = order,
        ZIndex = 3,
    }, navHolder)
    local icon = create("Frame", {
        Size = UDim2.new(0, 8, 0, 8),
        Position = UDim2.new(0, 14, 0.5, -4),
        BackgroundColor3 = Config.accent_color,
        BackgroundTransparency = 0.3,
        BorderSizePixel = 0,
    }, btn)
    reg(ThemeRegistry.AccentFills, icon)
    addCorner(icon, 99)

    local lbl = create("TextLabel", {
        Size = UDim2.new(1, -36, 1, 0),
        Position = UDim2.new(0, 30, 0, 0),
        BackgroundTransparency = 1,
        Text = "Tab",
        Font = FONT_MED,
        TextSize = 13,
        TextColor3 = Color3.fromRGB(148, 158, 180),
        TextXAlignment = Enum.TextXAlignment.Left,
    }, btn)
    bindText(lbl, locKey)
    reg(ThemeRegistry.MutedTexts, lbl)

    btn.MouseEnter:Connect(function()
        if currentTab ~= id then
            tween(lbl, 0.14, { TextColor3 = Color3.fromRGB(235, 240, 255) })
        end
    end)
    btn.MouseLeave:Connect(function()
        if currentTab ~= id then
            lbl.TextColor3 = THEMES[Config.theme].muted
        end
    end)

    tabButtons[id] = { btn = btn, lbl = lbl, icon = icon }
    return btn
end

local function switchTab(id)
    if currentTab == id then return end
    currentTab = id
    for tid, data in pairs(tabButtons) do
        local isActive = (tid == id)
        tween(data.lbl, 0.18, {
            TextColor3 = isActive and Color3.fromRGB(255, 255, 255) or THEMES[Config.theme].muted
        })
        data.icon.BackgroundTransparency = isActive and 0 or 0.55
        if isActive then
            local y = data.btn.AbsolutePosition.Y - navHolder.AbsolutePosition.Y
            tween(activePill, 0.25, { Position = UDim2.new(0, 0, 0, y) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
        end
    end

    for pid, p in pairs(pages) do
        local isActive = (pid == id)
        if isActive then
            p.frame.Visible = true
            p.canvas.GroupTransparency = 0.25
            p.canvas.Position = UDim2.new(0, 0, 0, 12)
            tween(p.canvas, 0.22, { GroupTransparency = 0, Position = UDim2.new(0, 0, 0, 0) })
        else
            p.frame.Visible = false
        end
    end

    local th = THEMES[Config.theme]
    if id == "home" then
        pageTitle:SetAttribute("LocKey", "home_title")
    else
        pageTitle:SetAttribute("LocKey", "tabs." .. id)
    end
    refreshLanguage()
end

local function makePage(id)
    local sf = create("ScrollingFrame", {
        Name = id,
        Size = UDim2.new(1, 0, 1, -42),
        Position = UDim2.new(0, 0, 0, 42),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 2,
        ScrollBarImageColor3 = Config.accent_color,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Visible = (id == currentTab),
        ClipsDescendants = true,
    }, pageHolder)
    create("UIPadding", {
        PaddingLeft = UDim.new(0, 4),
        PaddingRight = UDim.new(0, 8),
        PaddingTop = UDim.new(0, 4),
        PaddingBottom = UDim.new(0, 12),
    }, sf)

    local leftCol = create("Frame", {
        Size = UDim2.new(0.488, 0, 0, 0),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
    }, sf)
    local ll = create("UIListLayout", {
        Padding = UDim.new(0, 10),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, leftCol)

    local rightCol = create("Frame", {
        Size = UDim2.new(0.488, 0, 0, 0),
        Position = UDim2.new(0.512, 0, 0, 0),
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
    }, sf)
    local rl = create("UIListLayout", {
        Padding = UDim.new(0, 10),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, rightCol)

    local canvasProxy = create("CanvasGroup", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        GroupTransparency = 0,
    }, sf)
    canvasProxy.ZIndex = 0

    pages[id] = { sf = sf, left = leftCol, right = rightCol, frame = sf, canvas = canvasProxy }
    return sf
end
-- ============================================================
-- 11. КОМПОНЕНТЫ (ГРУППЫ, ТОГГЛЫ, ПОЛЗУНКИ, ПАЛИТРЫ)
-- ============================================================
local function makeGroup(pageId, side, locTitle)
    local page = pages[pageId]
    local col = (side == "L") and page.left or page.right

    local group = create("Frame", {
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = Color3.fromRGB(24, 29, 46),
        BackgroundTransparency = 0.30,
        BorderSizePixel = 0,
        LayoutOrder = #col:GetChildren() + 1,
        ClipsDescendants = true,
    }, col)
    reg(ThemeRegistry.Cards, group)
    addCorner(group, 12)
    local st = addStroke(group, Color3.fromRGB(255, 255, 255), 0.88, 1)

    local pad = create("UIPadding", {
        PaddingLeft = UDim.new(0, 12),
        PaddingRight = UDim.new(0, 12),
        PaddingTop = UDim.new(0, 10),
        PaddingBottom = UDim.new(0, 10),
    }, group)

    local layout = create("UIListLayout", {
        Padding = UDim.new(0, 8),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, group)

    local header = create("Frame", {
        Size = UDim2.new(1, 0, 0, 18),
        BackgroundTransparency = 1,
        LayoutOrder = 1,
    }, group)
    local headerDot = create("Frame", {
        Size = UDim2.new(0, 6, 0, 12),
        Position = UDim2.new(0, 0, 0.5, -6),
        BackgroundColor3 = Config.accent_color,
        BorderSizePixel = 0,
    }, header)
    reg(ThemeRegistry.AccentFills, headerDot)
    addCorner(headerDot, 99)
    makeRGBGradient(headerDot, 90)

    local headerLbl = create("TextLabel", {
        Size = UDim2.new(1, -14, 1, 0),
        Position = UDim2.new(0, 12, 0, 0),
        BackgroundTransparency = 1,
        Text = locTitle or "SECTION",
        Font = FONT_BOLD,
        TextSize = 10,
        TextColor3 = Color3.fromRGB(148, 158, 180),
        TextXAlignment = Enum.TextXAlignment.Left,
    }, header)
    if locTitle then
        bindText(headerLbl, locTitle)
    end
    reg(ThemeRegistry.MutedTexts, headerLbl)

    return group, headerLbl
end

local function makeToggle(parent, cfgKey, locKey)
    local row = create("Frame", {
        Size = UDim2.new(1, 0, 0, 30),
        BackgroundTransparency = 1,
        LayoutOrder = #parent:GetChildren() + 1,
    }, parent)

    local lbl = create("TextLabel", {
        Size = UDim2.new(1, -54, 1, 0),
        BackgroundTransparency = 1,
        Text = locKey or cfgKey,
        Font = FONT_MED,
        TextSize = 12,
        TextColor3 = Color3.fromRGB(235, 240, 252),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    }, row)
    if locKey then bindText(lbl, locKey) end
    reg(ThemeRegistry.MainTexts, lbl)

    local switch = create("Frame", {
        Size = UDim2.new(0, 36, 0, 18),
        Position = UDim2.new(1, -40, 0.5, -9),
        BackgroundColor3 = Config[cfgKey] and Config.accent_color or Color3.fromRGB(60, 66, 86),
        BackgroundTransparency = Config[cfgKey] and 0.1 or 0.25,
        BorderSizePixel = 0,
    }, row)
    addCorner(switch, 99)
    local swGrad = makeRGBGradient(switch, 0)
    local swStroke = create("UIStroke", {
        Color = Color3.fromRGB(255, 255, 255),
        Transparency = 0.88,
        Thickness = 1,
    }, switch)

    local knob = create("Frame", {
        Size = UDim2.new(0, 14, 0, 14),
        Position = Config[cfgKey] and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0,
    }, switch)
    addCorner(knob, 99)

    local click = create("TextButton", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "",
    }, row)

    click.MouseButton1Click:Connect(function()
        local newVal = not Config[cfgKey]
        Config[cfgKey] = newVal
        tween(knob, 0.18, {
            Position = newVal and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)
        })
        tween(switch, 0.18, {
            BackgroundTransparency = newVal and 0.1 or 0.25
        })
        if not newVal then
            swGrad.Color = ColorSequence.new(Color3.fromRGB(60, 66, 86))
        else
            swGrad.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Config.accent_color),
                ColorSequenceKeypoint.new(1, Config.accent_color:Lerp(Color3.new(1, 1, 1), 0.25)),
            })
        end
        saveConfig()
        if updateLivePreview then updateLivePreview() end
    end)

    return row, switch, knob
end

local function makeSlider(parent, cfgKey, locKey, minVal, maxVal, isFloat)
    local row = create("Frame", {
        Size = UDim2.new(1, 0, 0, 42),
        BackgroundTransparency = 1,
        LayoutOrder = #parent:GetChildren() + 1,
    }, parent)

    local lbl = create("TextLabel", {
        Size = UDim2.new(1, -54, 0, 16),
        BackgroundTransparency = 1,
        Text = locKey or cfgKey,
        Font = FONT_MED,
        TextSize = 11,
        TextColor3 = Color3.fromRGB(220, 226, 242),
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row)
    if locKey then bindText(lbl, locKey) end
    reg(ThemeRegistry.MainTexts, lbl)

    local valLbl = create("TextLabel", {
        Size = UDim2.new(0, 50, 0, 16),
        Position = UDim2.new(1, -50, 0, 0),
        BackgroundTransparency = 1,
        Text = tostring(Config[cfgKey]),
        Font = FONT_BOLD,
        TextSize = 11,
        TextColor3 = Config.accent_color,
        TextXAlignment = Enum.TextXAlignment.Right,
    }, row)
    reg(ThemeRegistry.AccentTexts, valLbl)

    local track = create("Frame", {
        Size = UDim2.new(1, 0, 0, 4),
        Position = UDim2.new(0, 0, 0, 26),
        BackgroundColor3 = Color3.fromRGB(50, 56, 74),
        BackgroundTransparency = 0.25,
        BorderSizePixel = 0,
    }, row)
    addCorner(track, 99)

    local initPct = (Config[cfgKey] - minVal) / (maxVal - minVal)
    local fill = create("Frame", {
        Size = UDim2.new(math.clamp(initPct, 0, 1), 0, 1, 0),
        BackgroundColor3 = Config.accent_color,
        BorderSizePixel = 0,
    }, track)
    addCorner(fill, 99)
    makeRGBGradient(fill, 0)

    local knob = create("Frame", {
        Size = UDim2.new(0, 12, 0, 12),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(math.clamp(initPct, 0, 1), 0, 0.5, 0),
        BackgroundColor3 = Color3.new(1, 1, 1),
        BorderSizePixel = 0,
    }, track)
    addCorner(knob, 99)
    local knobStroke = create("UIStroke", {
        Color = Config.accent_color,
        Thickness = 2,
        Transparency = 0.1,
    }, knob)

    local sliding = false
    local function updateFromX(x)
        local absPos = track.AbsolutePosition.X
        local absSize = track.AbsoluteSize.X
        if absSize <= 0 then return end
        local alpha = math.clamp((x - absPos) / absSize, 0, 1)
        local rawVal = minVal + alpha * (maxVal - minVal)
        local val
        if isFloat then
            val = math.floor(rawVal * 100 + 0.5) / 100
        else
            val = math.floor(rawVal + 0.5)
        end
        Config[cfgKey] = val
        fill.Size = UDim2.new(alpha, 0, 1, 0)
        knob.Position = UDim2.new(alpha, 0, 0.5, 0)
        valLbl.Text = tostring(val)
        if updateLivePreview then updateLivePreview() end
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
            if sliding then
                sliding = false
                saveConfig()
            end
        end
    end)

    return row, fill, knob, valLbl
end

local function makeColorPalette(parent, cfgKey, locKey, isHP)
    local row = create("Frame", {
        Size = UDim2.new(1, 0, 0, 48),
        BackgroundTransparency = 1,
        LayoutOrder = #parent:GetChildren() + 1,
    }, parent)

    local lbl = create("TextLabel", {
        Size = UDim2.new(1, 0, 0, 16),
        BackgroundTransparency = 1,
        Text = locKey or cfgKey,
        Font = FONT_MED,
        TextSize = 11,
        TextColor3 = Color3.fromRGB(220, 226, 242),
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row)
    if locKey then bindText(lbl, locKey) end
    reg(ThemeRegistry.MainTexts, lbl)

    local palette = {
        Color3.fromRGB(124, 92, 255),
        Color3.fromRGB(34, 211, 238),
        Color3.fromRGB(34, 197, 94),
        Color3.fromRGB(236, 72, 153),
        Color3.fromRGB(249, 115, 22),
        Color3.fromRGB(239, 68, 68),
        Color3.fromRGB(59, 130, 246),
        Color3.fromRGB(255, 255, 255),
    }

    local holder = create("Frame", {
        Size = UDim2.new(1, 0, 0, 22),
        Position = UDim2.new(0, 0, 0, 20),
        BackgroundTransparency = 1,
    }, row)
    create("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, holder)

    local circles = {}
    local function refreshSelection()
        for _, c in ipairs(circles) do
            local active = (Config[cfgKey] == c.color)
            tween(c.stroke, 0.16, { Transparency = active and 0 or 1 })
            tween(c.btn, 0.16, { Size = active and UDim2.new(0, 20, 0, 20) or UDim2.new(0, 16, 0, 16) })
        end
    end

    for _, col in ipairs(palette) do
        local btn = create("TextButton", {
            Size = (Config[cfgKey] == col) and UDim2.new(0, 20, 0, 20) or UDim2.new(0, 16, 0, 16),
            BackgroundColor3 = col,
            BorderSizePixel = 0,
            Text = "",
            AutoButtonColor = false,
        }, holder)
        addCorner(btn, 99)
        local st = create("UIStroke", {
            Color = Color3.new(1, 1, 1),
            Thickness = 2,
            Transparency = (Config[cfgKey] == col) and 0 or 1,
        }, btn)
        table.insert(circles, { btn = btn, color = col, stroke = st })
        btn.MouseButton1Click:Connect(function()
            Config[cfgKey] = col
            if cfgKey == "accent_color" then
                Config.accentRGB = false
                applyTheme(Config.theme)
            end
            refreshSelection()
            saveConfig()
            if updateLivePreview then updateLivePreview() end
        end)
    end
    refreshSelection()
    return row
end

local function makeButton(parent, locKey, callback, primary)
    local btn = create("TextButton", {
        Size = UDim2.new(1, 0, 0, 34),
        BackgroundColor3 = primary and Config.accent_color or Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = primary and 0.15 or 0.94,
        BorderSizePixel = 0,
        Text = locKey or "Button",
        Font = FONT_BOLD,
        TextSize = 12,
        TextColor3 = primary and Color3.new(1, 1, 1) or Color3.fromRGB(235, 240, 252),
        AutoButtonColor = false,
        LayoutOrder = #parent:GetChildren() + 1,
    }, parent)
    addCorner(btn, 9)
    if primary then
        makeRGBGradient(btn, 0)
    else
        local st = create("UIStroke", {
            Color = Color3.fromRGB(255, 255, 255),
            Transparency = 0.82,
            Thickness = 1,
        }, btn)
    end
    if locKey then bindText(btn, locKey) end

    btn.MouseEnter:Connect(function()
        tween(btn, 0.14, { BackgroundTransparency = primary and 0.05 or 0.86 })
    end)
    btn.MouseLeave:Connect(function()
        tween(btn, 0.14, { BackgroundTransparency = primary and 0.15 or 0.94 })
    end)
    btn.MouseButton1Click:Connect(function()
        tween(btn, 0.08, { BackgroundTransparency = 0.35 })
        task.wait(0.06)
        tween(btn, 0.14, { BackgroundTransparency = primary and 0.15 or 0.94 })
        if callback then callback() end
    end)
    return btn
end
-- ============================================================
-- 12. LIVE ESP PREVIEW (ПРИВЯЗАН К МЕНЮ)
-- ============================================================
local previewRefs = {}

local function createLiveESPPreview(pageId)
    local group, _ = makeGroup(pageId, "L", "grp_esp_preview")

    local box = create("Frame", {
        Size = UDim2.new(1, 0, 0, 190),
        BackgroundColor3 = Color3.fromRGB(10, 12, 20),
        BackgroundTransparency = 0.18,
        BorderSizePixel = 0,
        LayoutOrder = 2,
        ClipsDescendants = true,
    }, group)
    addCorner(box, 12)
    local boxSt = create("UIStroke", {
        Color = Color3.fromRGB(255, 255, 255),
        Transparency = 0.85,
        Thickness = 1,
    }, box)

    local vp = create("ViewportFrame", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Ambient = Color3.fromRGB(180, 190, 220),
        LightColor = Color3.fromRGB(255, 255, 255),
    }, box)

    local world = create("WorldModel", {}, vp)
    local cam = create("Camera", {
        FieldOfView = 34,
        CFrame = CFrame.new(0, 1.2, -7.2) * CFrame.Angles(0, math.rad(180), 0),
    }, vp)
    vp.CurrentCamera = cam

    local function part(name, size, pos, color)
        local p = create("Part", {
            Name = name,
            Size = size,
            CFrame = CFrame.new(pos),
            Color = color,
            Material = Enum.Material.SmoothPlastic,
            Anchored = true,
            CanCollide = false,
        }, world)
        return p
    end

    local dummyColor = Color3.fromRGB(52, 58, 82)
    part("Torso", Vector3.new(2, 2, 1), Vector3.new(0, 1, 0), dummyColor)
    part("Head", Vector3.new(1.2, 1.2, 1.2), Vector3.new(0, 2.6, 0), dummyColor)
    part("LeftArm", Vector3.new(0.9, 2, 0.9), Vector3.new(-1.5, 1, 0), dummyColor)
    part("RightArm", Vector3.new(0.9, 2, 0.9), Vector3.new(1.5, 1, 0), dummyColor)
    part("LeftLeg", Vector3.new(0.95, 2, 0.95), Vector3.new(-0.5, -1, 0), dummyColor)
    part("RightLeg", Vector3.new(0.95, 2, 0.95), Vector3.new(0.5, -1, 0), dummyColor)

    local chamsGlow = create("Frame", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.53, 0),
        Size = UDim2.new(0, 96, 0, 138),
        BackgroundColor3 = Config.esp_color,
        BackgroundTransparency = 0.55,
        BorderSizePixel = 0,
        ZIndex = 5,
    }, box)
    addCorner(chamsGlow, 14)
    local chamsStroke = create("UIStroke", {
        Color = Config.esp_color,
        Transparency = 0.1,
        Thickness = 2,
    }, chamsGlow)

    local hpBg = create("Frame", {
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 0.5, -74),
        Size = UDim2.new(0, 96, 0, 5),
        BackgroundColor3 = Color3.fromRGB(25, 28, 40),
        BackgroundTransparency = 0.2,
        BorderSizePixel = 0,
        ZIndex = 6,
    }, box)
    addCorner(hpBg, 99)
    local hpFill = create("Frame", {
        Size = UDim2.new(0.74, 0, 1, 0),
        BackgroundColor3 = Config.hp_color,
        BorderSizePixel = 0,
        ZIndex = 7,
    }, hpBg)
    addCorner(hpFill, 99)

    local nameTag = create("TextLabel", {
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.new(0.5, 0, 0.5, -82),
        Size = UDim2.new(0, 140, 0, 16),
        BackgroundTransparency = 1,
        Text = "Target_Player",
        Font = FONT_BOLD,
        TextSize = 11,
        TextColor3 = Color3.fromRGB(245, 247, 252),
        TextStrokeTransparency = 0.4,
        ZIndex = 8,
    }, box)

    local distTag = create("TextLabel", {
        AnchorPoint = Vector2.new(0.5, 0),
        Position = UDim2.new(0.5, 0, 0.5, 74),
        Size = UDim2.new(0, 100, 0, 14),
        BackgroundTransparency = 1,
        Text = "[48m]",
        Font = FONT_MED,
        TextSize = 10,
        TextColor3 = Color3.fromRGB(200, 210, 230),
        ZIndex = 8,
    }, box)

    previewRefs = {
        chamsGlow = chamsGlow,
        chamsStroke = chamsStroke,
        hpBg = hpBg,
        hpFill = hpFill,
        nameTag = nameTag,
        distTag = distTag,
    }
end

function updateLivePreview()
    if not previewRefs.chamsGlow then return end
    previewRefs.chamsGlow.Visible = Config.esp_players or Config.chams
    previewRefs.chamsStroke.Visible = Config.chams
    previewRefs.chamsGlow.BackgroundColor3 = Config.esp_color
    previewRefs.chamsStroke.Color = Config.esp_color
    previewRefs.chamsGlow.BackgroundTransparency = 1 - math.clamp(Config.chams_opacity, 0.05, 0.95)
    previewRefs.hpBg.Visible = Config.esp_hp
    previewRefs.nameTag.Visible = Config.esp_name
    previewRefs.distTag.Visible = Config.esp_dist
    previewRefs.hpFill.BackgroundColor3 = Config.hp_color
    local loc = LOC[Config.language] or LOC.RU
    previewRefs.nameTag.Text = loc.preview_name
    previewRefs.distTag.Text = loc.preview_dist
end

-- ============================================================
-- 13. НАПОЛНЕНИЕ ВКЛАДОК
-- ============================================================
for i, id in ipairs(tabOrder) do
    local locKey = "tabs." .. id
    makeTabButton(id, locKey, i)
    makePage(id)
end

-- ---------- ГЛАВНАЯ ----------
local homeLeft = pages.home.left
local homeRight = pages.home.right

local homeWelcomeCard = create("Frame", {
    Size = UDim2.new(1, 0, 0, 130),
    BackgroundColor3 = Color3.fromRGB(24, 29, 46),
    BackgroundTransparency = 0.28,
    BorderSizePixel = 0,
    LayoutOrder = 1,
    ClipsDescendants = true,
}, homeLeft)
reg(ThemeRegistry.Cards, homeWelcomeCard)
addCorner(homeWelcomeCard, 14)
addStroke(homeWelcomeCard, Color3.fromRGB(255, 255, 255), 0.86, 1)

local hwTitle = create("TextLabel", {
    Size = UDim2.new(1, -28, 0, 28),
    Position = UDim2.new(0, 16, 0, 16),
    BackgroundTransparency = 1,
    Text = "Добро пожаловать в SusPop Studio",
    Font = FONT_BOLD,
    TextSize = 16,
    TextColor3 = Color3.fromRGB(245, 247, 252),
    TextXAlignment = Enum.TextXAlignment.Left,
}, homeWelcomeCard)
bindText(hwTitle, "home_sub")
reg(ThemeRegistry.MainTexts, hwTitle)

local hwSub = create("TextLabel", {
    Size = UDim2.new(1, -28, 0, 44),
    Position = UDim2.new(0, 16, 0, 50),
    BackgroundTransparency = 1,
    Text = "Выберите раздел слева, чтобы настроить интерфейс и превью ESP",
    Font = FONT_REG,
    TextSize = 12,
    TextColor3 = Color3.fromRGB(148, 158, 180),
    TextXAlignment = Enum.TextXAlignment.Left,
    TextWrapped = true,
}, homeWelcomeCard)
bindText(hwSub, "home_hint")
reg(ThemeRegistry.MutedTexts, hwSub)

local hwBadge = create("Frame", {
    Size = UDim2.new(0, 130, 0, 26),
    Position = UDim2.new(0, 16, 1, -42),
    BackgroundColor3 = Config.accent_color,
    BackgroundTransparency = 0.82,
    BorderSizePixel = 0,
}, homeWelcomeCard)
addCorner(hwBadge, 99)
local hwBadgeLbl = create("TextLabel", {
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    Text = "Статус подписки: PREMIUM",
    Font = FONT_BOLD,
    TextSize = 10,
    TextColor3 = Config.accent_color,
}, hwBadge)
bindText(hwBadgeLbl, "home_status")

local statsGroup = create("Frame", {
    Size = UDim2.new(1, 0, 0, 110),
    BackgroundColor3 = Color3.fromRGB(24, 29, 46),
    BackgroundTransparency = 0.28,
    BorderSizePixel = 0,
    LayoutOrder = 2,
}, homeLeft)
reg(ThemeRegistry.Cards, statsGroup)
addCorner(statsGroup, 14)
addStroke(statsGroup, Color3.fromRGB(255, 255, 255), 0.86, 1)

local statFpsTitle = create("TextLabel", {
    Size = UDim2.new(0, 120, 0, 16),
    Position = UDim2.new(0, 16, 0, 14),
    BackgroundTransparency = 1,
    Text = "Частота кадров",
    Font = FONT_MED,
    TextSize = 11,
    TextColor3 = Color3.fromRGB(148, 158, 180),
    TextXAlignment = Enum.TextXAlignment.Left,
}, statsGroup)
bindText(statFpsTitle, "home_fps")

local liveFpsLbl = create("TextLabel", {
    Size = UDim2.new(1, -32, 0, 34),
    Position = UDim2.new(0, 16, 0, 32),
    BackgroundTransparency = 1,
    Text = "60 FPS",
    Font = FONT_BOLD,
    TextSize = 24,
    TextColor3 = Config.accent_color,
    TextXAlignment = Enum.TextXAlignment.Left,
}, statsGroup)
reg(ThemeRegistry.AccentTexts, liveFpsLbl)

local statPingTitle = create("TextLabel", {
    Size = UDim2.new(0, 120, 0, 16),
    Position = UDim2.new(1, -136, 0, 14),
    BackgroundTransparency = 1,
    Text = "Задержка сети",
    Font = FONT_MED,
    TextSize = 11,
    TextColor3 = Color3.fromRGB(148, 158, 180),
    TextXAlignment = Enum.TextXAlignment.Right,
}, statsGroup)
bindText(statPingTitle, "home_ping")

local livePingLbl = create("TextLabel", {
    Size = UDim2.new(0, 120, 0, 34),
    Position = UDim2.new(1, -136, 0, 32),
    BackgroundTransparency = 1,
    Text = "18 ms",
    Font = FONT_BOLD,
    TextSize = 24,
    TextColor3 = Color3.fromRGB(245, 247, 252),
    TextXAlignment = Enum.TextXAlignment.Right,
}, statsGroup)
reg(ThemeRegistry.MainTexts, livePingLbl)

local activeGroup = create("Frame", {
    Size = UDim2.new(1, 0, 0, 74),
    BackgroundColor3 = Color3.fromRGB(24, 29, 46),
    BackgroundTransparency = 0.28,
    BorderSizePixel = 0,
    LayoutOrder = 1,
}, homeRight)
reg(ThemeRegistry.Cards, activeGroup)
addCorner(activeGroup, 14)
addStroke(activeGroup, Color3.fromRGB(255, 255, 255), 0.86, 1)

local activeTitle = create("TextLabel", {
    Size = UDim2.new(1, -32, 0, 16),
    Position = UDim2.new(0, 16, 0, 12),
    BackgroundTransparency = 1,
    Text = "Активных модулей",
    Font = FONT_MED,
    TextSize = 11,
    TextColor3 = Color3.fromRGB(148, 158, 180),
    TextXAlignment = Enum.TextXAlignment.Left,
}, activeGroup)
bindText(activeTitle, "home_active")

local activeCountLbl = create("TextLabel", {
    Size = UDim2.new(1, -32, 0, 32),
    Position = UDim2.new(0, 16, 0, 30),
    BackgroundTransparency = 1,
    Text = "0 / 16",
    Font = FONT_BOLD,
    TextSize = 22,
    TextColor3 = Config.accent_color,
    TextXAlignment = Enum.TextXAlignment.Left,
}, activeGroup)
reg(ThemeRegistry.AccentTexts, activeCountLbl)

-- ---------- ВИЗУАЛ ----------
createLiveESPPreview("visuals")

local gEspMain = makeGroup("visuals", "L", "grp_esp_main")
makeToggle(gEspMain, "esp_players", "esp_players")
makeToggle(gEspMain, "esp_name", "esp_name")
makeToggle(gEspMain, "esp_dist", "esp_dist")
makeToggle(gEspMain, "esp_hp", "esp_hp")
makeSlider(gEspMain, "max_dist", "max_dist", 50, 1000, false)

local gEspColors = makeGroup("visuals", "L", "grp_esp_colors")
makeColorPalette(gEspColors, "esp_color", "col_esp")
makeColorPalette(gEspColors, "hp_color", "col_hp")

local gChams = makeGroup("visuals", "R", "grp_chams")
makeToggle(gChams, "chams", "chams_enable")
makeToggle(gChams, "chams_monsters", "chams_monsters")
makeToggle(gChams, "chams_pulse", "chams_pulse")
makeSlider(gChams, "chams_range", "chams_range", 50, 1000, false)
makeSlider(gChams, "chams_opacity", "chams_opacity", 0.05, 0.95, true)

local gWorld = makeGroup("visuals", "R", "grp_world")
makeToggle(gWorld, "fullbright", "fullbright")
makeToggle(gWorld, "nofog", "nofog")

local gParticles = makeGroup("visuals", "R", "grp_particles")
makeToggle(gParticles, "particles", "particles_enable")
makeSlider(gParticles, "particles_count", "particles_count", 10, 60, false)
makeSlider(gParticles, "particles_size", "particles_size", 2, 12, false)
makeSlider(gParticles, "particles_speed", "particles_speed", 0.2, 3.0, true)

-- ---------- АИМ ----------
local gAim = makeGroup("aim", "L", "grp_aim")
makeToggle(gAim, "aim_circle", "aim_circle")
makeSlider(gAim, "aim_fov", "aim_fov", 10, 300, false)
makeSlider(gAim, "aim_smooth", "aim_smooth", 1, 20, false)

local gTracers = makeGroup("aim", "R", "grp_tracers")
makeToggle(gTracers, "tracers", "tracers_enable")
makeColorPalette(gTracers, "accent_color", "col_accent")

-- ---------- ПРОЧЕЕ ----------
local gMove = makeGroup("misc", "L", "grp_move")
makeToggle(gMove, "speedhack", "speedhack")
makeSlider(gMove, "speed", "speed", 16, 120, false)
makeToggle(gMove, "noclip", "noclip")

-- ---------- КОНФИГИ ----------
local gCfg = makeGroup("configs", "L", "grp_configs")
makeButton(gCfg, "btn_load", function()
    loadConfig()
    applyTheme(Config.theme)
    showToast(LOC[Config.language].toast_loaded, Config.accent_color)
    if updateLivePreview then updateLivePreview() end
end, true)
makeButton(gCfg, "btn_save", function()
    saveConfig()
    showToast(LOC[Config.language].toast_saved, Config.accent_color)
end, false)

local gCfgIO = makeGroup("configs", "R", "grp_cfg_io")
makeButton(gCfgIO, "btn_export", function()
    local out = {}
    for k, v in pairs(Config) do out[k] = serialize(v) end
    pcall(function() setclipboard(HttpService:JSONEncode(out)) end)
    showToast(LOC[Config.language].toast_exported, Config.accent_color)
end, false)
makeButton(gCfgIO, "btn_import", function()
    local ok, clip = pcall(function() return getclipboard() end)
    if ok and clip and clip ~= "" then
        pcall(function()
            local data = HttpService:JSONDecode(clip)
            for k, v in pairs(data) do
                if Config[k] ~= nil then Config[k] = deserialize(v) end
            end
            applyTheme(Config.theme)
            if updateLivePreview then updateLivePreview() end
        end)
        showToast(LOC[Config.language].toast_imported, Config.accent_color)
    end
end, false)

-- ---------- НАСТРОЙКИ ----------
local gThemes = makeGroup("settings", "L", "grp_themes")
local themeIds = {"glass", "dark", "light", "neon"}
local themeButtons = {}

local function refreshThemeButtons()
    for tid, btn in pairs(themeButtons) do
        local active = (Config.theme == tid)
        tween(btn.stroke, 0.18, { Transparency = active and 0 or 0.85 })
        tween(btn, 0.18, { BackgroundTransparency = active and 0.72 or 0.94 })
    end
end

for _, tid in ipairs(themeIds) do
    local b = create("TextButton", {
        Size = UDim2.new(1, 0, 0, 34),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = (Config.theme == tid) and 0.72 or 0.94,
        BorderSizePixel = 0,
        Text = tid,
        Font = FONT_MED,
        TextSize = 12,
        TextColor3 = Color3.fromRGB(235, 240, 252),
        AutoButtonColor = false,
        LayoutOrder = #gThemes:GetChildren() + 1,
    }, gThemes)
    addCorner(b, 9)
    local st = create("UIStroke", {
        Color = Config.accent_color,
        Transparency = (Config.theme == tid) and 0 or 0.85,
        Thickness = 1.2,
    }, b)
    bindText(b, "theme_" .. tid)
    themeButtons[tid] = { btn = b, stroke = st }
    b.MouseButton1Click:Connect(function()
        applyTheme(tid)
        refreshThemeButtons()
        showToast(LOC[Config.language].toast_theme, Config.accent_color)
    end)
end

local gAccent = makeGroup("settings", "R", "grp_accent")
makeColorPalette(gAccent, "accent_color", "col_accent")

local rgbRow = create("Frame", {
    Size = UDim2.new(1, 0, 0, 30),
    BackgroundTransparency = 1,
    LayoutOrder = #gAccent:GetChildren() + 1,
}, gAccent)
local rgbLbl = create("TextLabel", {
    Size = UDim2.new(1, -50, 1, 0),
    BackgroundTransparency = 1,
    Text = "RGB Gradient",
    Font = FONT_MED,
    TextSize = 12,
    TextColor3 = Color3.fromRGB(235, 240, 252),
    TextXAlignment = Enum.TextXAlignment.Left,
}, rgbRow)
bindText(rgbLbl, "rgb_mode")

local rgbSwitch = create("Frame", {
    Size = UDim2.new(0, 36, 0, 18),
    Position = UDim2.new(1, -40, 0.5, -9),
    BackgroundColor3 = Config.accentRGB and Config.accent_color or Color3.fromRGB(60, 66, 86),
    BorderSizePixel = 0,
}, rgbRow)
addCorner(rgbSwitch, 99)
local rgbKnob = create("Frame", {
    Size = UDim2.new(0, 14, 0, 14),
    Position = Config.accentRGB and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7),
    BackgroundColor3 = Color3.new(1, 1, 1),
    BorderSizePixel = 0,
}, rgbSwitch)
addCorner(rgbKnob, 99)
local rgbClick = create("TextButton", {
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundTransparency = 1,
    Text = "",
}, rgbRow)
rgbClick.MouseButton1Click:Connect(function()
    Config.accentRGB = not Config.accentRGB
    tween(rgbKnob, 0.18, {
        Position = Config.accentRGB and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)
    })
    applyTheme(Config.theme)
end)

local gLang = makeGroup("settings", "R", "grp_lang")
local langCodes = {"RU", "EN", "DE", "ES"}
local langSwitchBtns = {}

local function refreshLangButtons()
    for code, b in pairs(langSwitchBtns) do
        local active = (Config.language == code)
        tween(b.stroke, 0.16, { Transparency = active and 0 or 0.85 })
    end
end

for _, code in ipairs(langCodes) do
    local b = create("TextButton", {
        Size = UDim2.new(1, 0, 0, 30),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
        BackgroundTransparency = 0.93,
        BorderSizePixel = 0,
        Text = code,
        Font = FONT_BOLD,
        TextSize = 12,
        TextColor3 = Color3.fromRGB(235, 240, 252),
        AutoButtonColor = false,
        LayoutOrder = #gLang:GetChildren() + 1,
    }, gLang)
    addCorner(b, 8)
    local st = create("UIStroke", {
        Color = Config.accent_color,
        Transparency = (Config.language == code) and 0 or 0.85,
        Thickness = 1.2,
    }, b)
    langSwitchBtns[code] = { btn = b, stroke = st }
    b.MouseButton1Click:Connect(function()
        Config.language = code
        refreshLangButtons()
        refreshLanguage()
        if updateLivePreview then updateLivePreview() end
        showToast(LOC[code].toast_lang, Config.accent_color)
    end)
end

        end
        
        ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 92, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(34, 211, 238)),
    }),
}, confirmBtn)
confirmBtn.Visible = true

confirmBtn.MouseEnter:Connect(function()
    tween(confirmBtn, 0.14, { BackgroundTransparency = 0.15 })
end)
confirmBtn.MouseLeave:Connect(function()
    tween(confirmBtn, 0.14, { BackgroundTransparency = 0 })
end)

-- выбор языка (только выделение)
local selectedLang = nil
local function setSelectedLang(code)
    selectedLang = code
    for c, data in pairs(langButtons) do
        local active = (c == code)
        tween(data.stroke, 0.16, {
            Transparency = active and 0 or 0.82,
            Color = active and Color3.new(1, 1, 1) or Color3.fromRGB(255, 255, 255)
        })
        tween(data.btn, 0.16, {
            BackgroundColor3 = active and Color3.fromRGB(40, 46, 70) or Color3.fromRGB(24, 29, 46)
        })
    end
end

-- ОБЪЯВЛЯЕМ selectLanguageAndProceed ДО ПОДПИСКИ НА КНОПКУ
local function selectLanguageAndProceed(code)
    if not code then return end
    Config.language = code
    refreshLanguage()
    refreshLangButtons()

    tween(langCard, 0.3, { BackgroundTransparency = 1, Position = UDim2.new(0.5, 0, 0.5, -40) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    tween(langStroke, 0.3, { Transparency = 1 })
    tween(confirmBtn, 0.3, { BackgroundTransparency = 1, TextTransparency = 1 })
    task.wait(0.32)
    langGui:Destroy()

    welcomeDim.Visible = true
    welcomeCard.Visible = true
    welcomeCard.GroupTransparency = 1
    welcomeCard.Position = UDim2.new(0.5, 0, 0.5, 48)
    local loc = LOC[Config.language] or LOC.RU
    wTitle.Text = loc.welcome
    wSub.Text = loc.welcome_sub
    wEnterBtn.Text = loc.enter

    tween(welcomeCard, 0.42, { GroupTransparency = 0, Position = UDim2.new(0.5, 0, 0.5, 0) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

    local finished = false
    local function finishWelcome()
        if finished then return end
        finished = true
        tween(welcomeCard, 0.3, { GroupTransparency = 1, Position = UDim2.new(0.5, 0, 0.5, -40) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        tween(welcomeDim, 0.32, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        task.wait(0.34)
        welcomeGui:Destroy()

        mainCanvas.Visible = true
        mainCanvas.GroupTransparency = 1
        mainCanvas.Position = UDim2.new(0.5, 0, 0.5, 28)
        mainCanvas.Size = UDim2.new(0, 900, 0, 580)
        tween(mainCanvas, 0.45, {
            GroupTransparency = 0,
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.new(0, 920, 0, 590),
        }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

        task.wait(0.15)
        switchTab("home")
        activePill.Position = UDim2.new(0, 0, 0, 0)
    end
-- ============================================================
-- 14. ФУНКЦИЯ ОБНОВЛЕНИЯ ЛОКАЛИЗАЦИИ
-- ============================================================
function refreshLanguage()
    local loc = LOC[Config.language] or LOC.RU
    local function resolve(key)
        if not key then return "" end
        if loc[key] ~= nil and type(loc[key]) ~= "table" then return loc[key] end
        local parts = string.split(key, ".")
        local cur = loc
        for _, p in ipairs(parts) do
            if type(cur) == "table" and cur[p] ~= nil then
                cur = cur[p]
            else
                return key
            end
        end
        return tostring(cur)
    end

    for _, obj in ipairs(PARENT:GetDescendants()) do
        local lk = obj:GetAttribute("LocKey")
        if lk and (obj:IsA("TextLabel") or obj:IsA("TextButton")) then
            obj.Text = resolve(lk)
        end
    end

    local curKey = (currentTab == "home") and "home_title" or ("tabs." .. currentTab)
    pageTitle.Text = resolve(curKey)

    if wTitle then
        wTitle.Text = loc.welcome
        wSub.Text = loc.welcome_sub
        wEnterBtn.Text = loc.enter
    end
    langTitleLbl.Text = loc.lang_title
    langSubLbl.Text = loc.lang_sub

    if updateLivePreview then updateLivePreview() end
end

-- ============================================================
-- 15. ГЛАВНЫЙ ЦИКЛ АНИМАЦИЙ
-- ============================================================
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
        for _, g in ipairs(ThemeRegistry.RGBGradients) do
            g.Color = seq
        end
        for _, f in ipairs(ThemeRegistry.AccentFills) do
            f.BackgroundColor3 = c2
        end
        for _, s in ipairs(ThemeRegistry.AccentStrokes) do
            s.Color = c2
        end
        for _, t in ipairs(ThemeRegistry.AccentTexts) do
            t.TextColor3 = c2
        end
    end

    if previewRefs.chamsGlow then
        if Config.chams_pulse and Config.chams then
            local pulse = 0.5 + 0.5 * math.sin(now * 4)
            local baseTrans = 1 - math.clamp(Config.chams_opacity, 0.05, 0.95)
            previewRefs.chamsGlow.BackgroundTransparency = math.clamp(baseTrans - pulse * 0.15, 0.05, 0.95)
            previewRefs.chamsStroke.Transparency = 1 - pulse * 0.7
        else
            previewRefs.chamsGlow.BackgroundTransparency = 1 - math.clamp(Config.chams_opacity, 0.05, 0.95)
            previewRefs.chamsStroke.Transparency = 0.15
        end
        previewRefs.chamsGlow.BackgroundColor3 = Config.esp_color
        previewRefs.chamsStroke.Color = Config.esp_color
        previewRefs.hpFill.BackgroundColor3 = Config.hp_color
    end

    if bgFXGui.Enabled then
        local vp = fxLayer.AbsoluteSize
        if vp.X > 0 and vp.Y > 0 then
            for i = 1, PARTICLE_POOL do
                local p = particles[i]
                local shouldShow = Config.particles and (i <= Config.particles_count)
                if shouldShow then
                    if not p.active then
                        p.active = true
                        p.frame.Visible = true
                        p.x = math.random() * vp.X
                        p.y = vp.Y + math.random() * 40
                        p.vx = (math.random() - 0.5) * 30
                        p.vy = -(20 + math.random() * 40) * Config.particles_speed
                    end
                    p.x = p.x + p.vx * dt + math.sin(now * 2 + p.phase) * 12 * dt
                    p.y = p.y + p.vy * dt
                    if p.y < -30 or p.x < -30 or p.x > vp.X + 30 then
                        p.x = math.random() * vp.X
                        p.y = vp.Y + math.random() * 30
                        p.vy = -(20 + math.random() * 40) * Config.particles_speed
                    end
                    local sz = Config.particles_size
                    p.frame.Size = UDim2.new(0, sz, 0, sz)
                    p.frame.Position = UDim2.new(0, p.x, 0, p.y)
                    p.frame.BackgroundColor3 = Config.esp_color
                    p.frame.BackgroundTransparency = 0.45 + 0.25 * math.abs(math.sin(now * 1.5 + p.phase))
                else
                    if p.active then
                        p.active = false
                        p.frame.Visible = false
                    end
                end
            end
        end
    end

    frameCounter = frameCounter + 1
    if now - frameTimer >= 0.5 then
        local fps = math.floor(frameCounter / (now - frameTimer) + 0.5)
        frameCounter = 0
        frameTimer = now
        if liveFpsLbl then
            liveFpsLbl.Text = tostring(fps) .. " FPS"
        end
        if livePingLbl then
            local ping = math.floor(14 + math.random() * 12)
            livePingLbl.Text = tostring(ping) .. " ms"
        end
    end
end)

-- ============================================================
-- 16. ЗАПУСК: ШАГ 1 -> ШАГ 2 -> ШАГ 3
-- ============================================================
mainCanvas.Visible = false
welcomeDim.Visible = false
welcomeCard.Visible = false

langCard.BackgroundTransparency = 1
langStroke.Transparency = 1
langCard.Position = UDim2.new(0.5, 0, 0.5, 60)
tween(langCard, 0.45, { BackgroundTransparency = 0.08, Position = UDim2.new(0.5, 0, 0.5, 0) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
tween(langStroke, 0.45, { Transparency = 0.75 })

-- Кнопка "Подтвердить" — НЕ ПЕРЕКРЫВАЕТ сетку, ниже неё
local confirmBtn = create("TextButton", {
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 336),
    Size = UDim2.new(0, 220, 0, 46),
    BackgroundColor3 = Color3.fromRGB(124, 92, 255),
    BorderSizePixel = 0,
    Text = "Подтвердить",
    Font = FONT_BOLD,
    TextSize = 14,
    TextColor3 = Color3.new(1, 1, 1),
    AutoButtonColor = false,
    Active = true,
    ZIndex = 20,
}, langCard)
addCorner(confirmBtn, 12)
local confirmGrad = create("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(124, 92, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(34, 211, 238)),
    }),
}, confirmBtn)

confirmBtn.MouseEnter:Connect(function()
    tween(confirmBtn, 0.14, { BackgroundTransparency = 0.15 })
end)
confirmBtn.MouseLeave:Connect(function()
    tween(confirmBtn, 0.14, { BackgroundTransparency = 0 })
end)

local selectedLang = Config.language or "RU"

local function setSelectedLang(code)
    selectedLang = code
    for c, data in pairs(langButtons) do
        local active = (c == code)
        tween(data.stroke, 0.16, {
            Transparency = active and 0 or 0.82,
            Color = Color3.new(1, 1, 1)
        })
        tween(data.btn, 0.16, {
            BackgroundColor3 = active and Color3.fromRGB(40, 46, 70) or Color3.fromRGB(24, 29, 46)
        })
    end
end

setSelectedLang(selectedLang)

local function selectLanguageAndProceed(code)
    if not code then return end
    Config.language = code
    refreshLanguage()
    refreshLangButtons()

    tween(langCard, 0.3, { BackgroundTransparency = 1, Position = UDim2.new(0.5, 0, 0.5, -40) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    tween(langStroke, 0.3, { Transparency = 1 })
    tween(confirmBtn, 0.3, { BackgroundTransparency = 1, TextTransparency = 1 })
    task.wait(0.32)
    langGui:Destroy()

    welcomeDim.Visible = true
    welcomeCard.Visible = true
    welcomeCard.GroupTransparency = 1
    welcomeCard.Position = UDim2.new(0.5, 0, 0.5, 48)
    local loc = LOC[Config.language] or LOC.RU
    wTitle.Text = loc.welcome
    wSub.Text = loc.welcome_sub
    wEnterBtn.Text = loc.enter

    tween(welcomeCard, 0.42, { GroupTransparency = 0, Position = UDim2.new(0.5, 0, 0.5, 0) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)

    local finished = false
    local function finishWelcome()
        if finished then return end
        finished = true
        tween(welcomeCard, 0.3, { GroupTransparency = 1, Position = UDim2.new(0.5, 0, 0.5, -40) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        tween(welcomeDim, 0.32, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        task.wait(0.34)
        welcomeGui:Destroy()

        mainCanvas.Visible = true
        mainCanvas.GroupTransparency = 1
        mainCanvas.Position = UDim2.new(0.5, 0, 0.5, 28)
        mainCanvas.Size = UDim2.new(0, 900, 0, 580)
        tween(mainCanvas, 0.45, {
            GroupTransparency = 0,
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.new(0, 920, 0, 590),
        }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

        task.wait(0.15)
        switchTab("home")
        activePill.Position = UDim2.new(0, 0, 0, 0)
    end

    wEnterBtn.MouseButton1Click:Connect(finishWelcome)
    task.delay(3.2, finishWelcome)
end

confirmBtn.MouseButton1Click:Connect(function()
    selectLanguageAndProceed(selectedLang)
end)

for code, data in pairs(langButtons) do
    data.btn.MouseButton1Click:Connect(function()
        setSelectedLang(code)
    end)
end

applyTheme(Config.theme)
refreshLanguage()
refreshLangButtons()
refreshThemeButtons()
updateLivePreview()
