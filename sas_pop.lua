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

print("[SusPop] started")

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
        home_hint = "Выберите раздел слева, чтобы настроить интерфейс",
        grp_esp_main = "ОСНОВНОЙ ESP",
        grp_chams = "CHAMS / ПОДСВЕТКА",
        grp_particles = "ЧАСТИЦЫ",
        grp_world = "МИР И ЭФФЕКТЫ",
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
        btn_load = "Загрузить конфиг", btn_save = "Сохранить конфиг",
        btn_export = "Экспорт в буфер", btn_import = "Импорт из буфера",
        theme_glass = "Жидкое стекло", theme_dark = "Тёмная", theme_light = "Светлая", theme_neon = "Неоновая",
        toast_saved = "Конфигурация сохранена", toast_loaded = "Конфигурация загружена",
        toast_exported = "JSON скопирован в буфер", toast_imported = "Данные импортированы",
        toast_lang = "Язык изменён", toast_theme = "Тема обновлена",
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
        home_hint = "Select a section on the left to customize UI",
        grp_esp_main = "MAIN ESP",
        grp_chams = "CHAMS / GLOW",
        grp_particles = "PARTICLES",
        grp_world = "WORLD & FX",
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
        btn_load = "Load Config", btn_save = "Save Config",
        btn_export = "Export to Clipboard", btn_import = "Import from Clipboard",
        theme_glass = "Liquid Glass", theme_dark = "Dark", theme_light = "Light", theme_neon = "Neon",
        toast_saved = "Configuration saved", toast_loaded = "Configuration loaded",
        toast_exported = "JSON copied to clipboard", toast_imported = "Data imported",
        toast_lang = "Language changed", toast_theme = "Theme updated",
    },
    DE = {
        lang_title = "Sprache auswählen",
        lang_sub = "Wählen Sie Ihre bevorzugte Sprache",
        welcome = "Willkommen bei SusPop Studio",
        welcome_sub = "Premium-Oberfläche erfolgreich geladen",
        enter = "Menü betreten",
        confirm = "Bestätigen",
        tabs = { home="Start", visuals="Visuell", aim="Aim", misc="Sonstiges", configs="Konfigs", settings="Einstellungen" },
        home_title = "Dashboard",
        home_sub = "Willkommen bei SusPop Studio",
        home_active = "Aktive Module",
        home_fps = "Bildrate",
        home_ping = "Netzwerklatenz",
        home_status = "Abonnement: PREMIUM",
        home_hint = "Wählen Sie links einen Bereich aus",
        grp_esp_main = "HAUPT-ESP",
        grp_chams = "CHAMS / LEUCHTEN",
        grp_particles = "PARTIKEL",
        grp_world = "WELT & EFFEKTE",
        grp_aim = "AIM ASSIST",
        grp_tracers = "BULLET TRACERS",
        grp_move = "BEWEGUNG",
        grp_configs = "KONFIG-MANAGER",
        grp_cfg_io = "ZWISCHENABLAGE",
        grp_themes = "DESIGN-THEMEN",
        grp_accent = "AKZENTFARBE",
        grp_lang = "SPRACHE",
        esp_players = "ESP Spieler", esp_name = "Name", esp_dist = "Distanz", esp_hp = "HP-Leiste",
        chams_enable = "Chams aktivieren", chams_monsters = "Monster-Chams", chams_pulse = "Pulsieren (RGB)",
        particles_enable = "Hintergrund-Partikel", fullbright = "Fullbright", nofog = "Kein Nebel",
        max_dist = "Max. Distanz", chams_range = "Chams-Reichweite", chams_opacity = "Deckkraft",
        particles_count = "Partikelanzahl", particles_size = "Partikelgröße", particles_speed = "Geschwindigkeit",
        aim_circle = "Aim-Kreis", aim_fov = "Aim-FOV", aim_smooth = "Glättung",
        tracers_enable = "Bullet Tracers", speedhack = "Speedhack", speed = "Geschwindigkeit", noclip = "NoClip",
        col_esp = "ESP / Chams Farbe", col_hp = "HP-Farbe", col_accent = "Akzentfarbe",
        btn_load = "Konfig laden", btn_save = "Konfig speichern",
        btn_export = "In Zwischenablage kopieren", btn_import = "Aus Zwischenablage importieren",
        theme_glass = "Liquid Glass", theme_dark = "Dunkel", theme_light = "Hell", theme_neon = "Neon",
        toast_saved = "Konfiguration gespeichert", toast_loaded = "Konfiguration geladen",
        toast_exported = "JSON in Zwischenablage kopiert", toast_imported = "Daten importiert",
        toast_lang = "Sprache geändert", toast_theme = "Design aktualisiert",
    },
    ES = {
        lang_title = "Seleccionar idioma",
        lang_sub = "Elige tu idioma preferido para la interfaz",
        welcome = "Bienvenido a SusPop Studio",
        welcome_sub = "Interfaz premium cargada correctamente",
        enter = "Entrar al menú",
        confirm = "Confirmar",
        tabs = { home="Inicio", visuals="Visual", aim="Aim", misc="Varios", configs="Configs", settings="Ajustes" },
        home_title = "Panel principal",
        home_sub = "Bienvenido a SusPop Studio",
        home_active = "Módulos activos",
        home_fps = "Fotogramas por segundo",
        home_ping = "Latencia de red",
        home_status = "Suscripción: PREMIUM",
        home_hint = "Selecciona una sección a la izquierda",
        grp_esp_main = "ESP PRINCIPAL",
        grp_chams = "CHAMS / BRILLO",
        grp_particles = "PARTÍCULAS",
        grp_world = "MUNDO Y EFECTOS",
        grp_aim = "AIM ASSIST",
        grp_tracers = "BULLET TRACERS",
        grp_move = "MOVIMIENTO",
        grp_configs = "GESTOR DE CONFIGS",
        grp_cfg_io = "PORTAPAPELES",
        grp_themes = "TEMAS DE INTERFAZ",
        grp_accent = "COLOR DE ACENTO",
        grp_lang = "IDIOMA",
        esp_players = "ESP Jugadores", esp_name = "Nombre", esp_dist = "Distancia", esp_hp = "Barra de HP",
        chams_enable = "Activar Chams", chams_monsters = "Chams de monstruos", chams_pulse = "Pulso (RGB)",
        particles_enable = "Partículas de fondo", fullbright = "Fullbright", nofog = "Quitar niebla",
        max_dist = "Distancia máxima", chams_range = "Alcance de Chams", chams_opacity = "Opacidad",
        particles_count = "Cantidad de partículas", particles_size = "Tamaño de partícula", particles_speed = "Velocidad",
        aim_circle = "Círculo de Aim", aim_fov = "FOV de Aim", aim_smooth = "Suavidad",
        tracers_enable = "Trazadores de bala", speedhack = "Speedhack", speed = "Velocidad", noclip = "NoClip",
        col_esp = "Color de ESP / Chams", col_hp = "Color de barra HP", col_accent = "Color de acento",
        btn_load = "Cargar config", btn_save = "Guardar config",
        btn_export = "Exportar al portapapeles", btn_import = "Importar del portapapeles",
        theme_glass = "Liquid Glass", theme_dark = "Oscuro", theme_light = "Claro", theme_neon = "Neón",
        toast_saved = "Configuración guardada", toast_loaded = "Configuración cargada",
        toast_exported = "JSON copiado al portapapeles", toast_imported = "Datos importados",
        toast_lang = "Idioma cambiado", toast_theme = "Tema actualizado",
    },
}

local function resolveLoc(key)
    if not key then return "" end
    local loc = LOC[Config.language] or LOC.RU
    local cur = loc
    for part in string.gmatch(key, "[^%.]+") do
        if type(cur) == "table" and cur[part] ~= nil then
            cur = cur[part]
        else
            cur = nil
            break
        end
    end
    if cur == nil then
        cur = LOC.RU
        for part in string.gmatch(key, "[^%.]+") do
            if type(cur) == "table" and cur[part] ~= nil then
                cur = cur[part]
            else
                return key
            end
        end
    end
    return tostring(cur)
end

-- ============================================================
-- 2. КОНФИГ
-- ============================================================
local hasFS = (typeof(writefile) == "function") and (typeof(readfile) == "function")
local CFG_FILE = "SusPopStudio_ui_config.json"

local Config = {
    language = "RU", theme = "glass", accentRGB = true, particles = true,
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
    if typeof(v) == "Color3" then return { __c = true, r = v.R, g = v.G, b = v.B } end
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
local function bindText(obj, key)
    obj:SetAttribute("LocKey", key)
    return obj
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
        BackgroundTransparency = 0.12, BorderSizePixel = 0, ClipsDescendants = true,
    }, toastHolder)
    addCorner(card, 12)
    create("UIStroke", { Color = accent or Config.accent_color, Transparency = 0.45, Thickness = 1.2 }, card)
    local dot = create("Frame", {
        Size = UDim2.new(0, 10, 0, 10), Position = UDim2.new(0, 14, 0.5, -5),
        BackgroundColor3 = accent or Config.accent_color, BorderSizePixel = 0,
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
        Size = UDim2.new(0, 6, 0, 6), BackgroundColor3 = Config.esp_color,
        BackgroundTransparency = 0.45, BorderSizePixel = 0, Visible = false,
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
    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0),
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
    Size = UDim2.new(0, 54, 0, 54), Position = UDim2.new(0.5, -27, 0, 34),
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
local langTitleLbl = bindText(create("TextLabel", {
    Size = UDim2.new(1, -40, 0, 34), Position = UDim2.new(0, 20, 0, 104),
    BackgroundTransparency = 1, Text = "Выберите язык",
    Font = FONT_BOLD, TextSize = 22, TextColor3 = Color3.fromRGB(245, 247, 252),
}, langCard), "lang_title")
local langSubLbl = bindText(create("TextLabel", {
    Size = UDim2.new(1, -40, 0, 22), Position = UDim2.new(0, 20, 0, 138),
    BackgroundTransparency = 1, Text = "Выберите предпочитаемый язык интерфейса",
    Font = FONT_REG, TextSize = 13, TextColor3 = Color3.fromRGB(148, 158, 180),
}, langCard), "lang_sub")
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
            BackgroundTransparency = 0.25, BorderSizePixel = 0,
            Text = "", AutoButtonColor = false, LayoutOrder = idx,
        }, langGrid)
        addCorner(b, 12)
        local st = create("UIStroke", { Color = Color3.fromRGB(255,255,255), Transparency = 0.82, Thickness = 1 }, b)
        create("TextLabel", {
            Size = UDim2.new(1, -12, 0, 26), Position = UDim2.new(0, 8, 0, 8),
            BackgroundTransparency = 1, Text = item.label,
            Font = FONT_BOLD, TextSize = 14, TextColor3 = Color3.fromRGB(245, 247, 252),
            TextXAlignment = Enum.TextXAlignment.Left, Active = false,
        }, b)
        create("TextLabel", {
            Size = UDim2.new(1, -12, 0, 16), Position = UDim2.new(0, 8, 0, 34),
            BackgroundTransparency = 1, Text = item.sub,
            Font = FONT_MED, TextSize = 11, TextColor3 = Color3.fromRGB(148, 158, 180),
            TextXAlignment = Enum.TextXAlignment.Left, Active = false,
        }, b)
        langButtons[item.code] = { btn = b, stroke = st }
        b.MouseEnter:Connect(function() tween(b, 0.16, { BackgroundTransparency = 0.08 }); st.Transparency = 0.3 end)
        b.MouseLeave:Connect(function() tween(b, 0.16, { BackgroundTransparency = 0.25 }); st.Transparency = 0.82 end)
    end
end
buildLangButtons()

local confirmBtn = bindText(create("TextButton", {
    AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 336),
    Size = UDim2.new(0, 220, 0, 46),
    BackgroundColor3 = Color3.fromRGB(124, 92, 255),
    BorderSizePixel = 0, Text = "Подтвердить",
    Font = FONT_BOLD, TextSize = 14, TextColor3 = Color3.new(1, 1, 1),
    AutoButtonColor = false,
}, langCard), "confirm")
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
    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 30),
    Size = UDim2.new(0, 520, 0, 330),
    BackgroundColor3 = Color3.fromRGB(14, 17, 27),
    BackgroundTransparency = 0.06, BorderSizePixel = 0, Visible = false,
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
local wTitle = bindText(create("TextLabel", {
    Size = UDim2.new(1, -40, 0, 38), Position = UDim2.new(0, 20, 0, 120),
    BackgroundTransparency = 1, Text = "Вас приветствует SusPop Studio",
    Font = FONT_BOLD, TextSize = 22, TextColor3 = Color3.fromRGB(245, 247, 252),
}, welcomeCard), "welcome")
create("UIGradient", {
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(180, 160, 255)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(120, 230, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 150, 220)),
    }),
}, wTitle)
local wSub = bindText(create("TextLabel", {
    Size = UDim2.new(1, -40, 0, 22), Position = UDim2.new(0, 20, 0, 164),
    BackgroundTransparency = 1, Text = "Премиальный интерфейс успешно загружен",
    Font = FONT_REG, TextSize = 13, TextColor3 = Color3.fromRGB(148, 158, 180),
}, welcomeCard), "welcome_sub")
local wEnterBtn = bindText(create("TextButton", {
    AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -28),
    Size = UDim2.new(0, 200, 0, 42),
    BackgroundColor3 = Color3.fromRGB(124, 92, 255),
    BorderSizePixel = 0, Text = "Войти в меню",
    Font = FONT_BOLD, TextSize = 14, TextColor3 = Color3.new(1,1,1),
    AutoButtonColor = false,
}, welcomeCard), "enter")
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
    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0),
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

local dragging, dragStart, startPos = false, nil, nil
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
local pageTitle = bindText(create("TextLabel", {
    Size = UDim2.new(1, -20, 0, 32), Position = UDim2.new(0, 10, 0, 2),
    BackgroundTransparency = 1, Text = "Главная",
    Font = FONT_BOLD, TextSize = 18, TextColor3 = Color3.fromRGB(245, 247, 252),
    TextXAlignment = Enum.TextXAlignment.Left,
}, pageHolder), "home_title")
reg(ThemeRegistry.MainTexts, pageTitle)

local function switchTab(id)
    if currentTab == id then return end
    currentTab = id
    for pid, p in pairs(pages) do p.Visible = (pid == id) end
    for tid, data in pairs(tabButtons) do
        local isActive = (tid == id)
        tween(data.lbl, 0.18, { TextColor3 = isActive and Color3.fromRGB(255,255,255) or Color3.fromRGB(148,158,180) })
    end
    pageTitle:SetAttribute("LocKey", (id == "home") and "home_title" or ("tabs." .. id))
    pageTitle.Text = resolveLoc(pageTitle:GetAttribute("LocKey"))
end

local function makeTabButton(id, locKey, order)
    local btn = create("TextButton", {
        Size = UDim2.new(1, 0, 0, 38), BackgroundTransparency = 1, Text = "",
        AutoButtonColor = false, LayoutOrder = order,
    }, navHolder)
    local lbl = bindText(create("TextLabel", {
        Size = UDim2.new(1, -36, 1, 0), Position = UDim2.new(0, 30, 0, 0),
        BackgroundTransparency = 1, Text = "Tab",
        Font = FONT_MED, TextSize = 13, TextColor3 = Color3.fromRGB(148, 158, 180),
        TextXAlignment = Enum.TextXAlignment.Left,
    }, btn), locKey)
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
local function makeGroup(pageId, side, locKey)
    local sf = pages[pageId]
    local children = {}
    for _, c in ipairs(sf:GetChildren()) do if c:IsA("Frame") then table.insert(children, c) end end
    local col = (side == "L") and children[1] or children[2]
    if not col then return nil end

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
    bindText(create("TextLabel", {
        Size = UDim2.new(1, -14, 1, 0), Position = UDim2.new(0, 12, 0, 0),
        BackgroundTransparency = 1, Text = locKey or "SECTION",
        Font = FONT_BOLD, TextSize = 10, TextColor3 = Color3.fromRGB(148, 158, 180),
        TextXAlignment = Enum.TextXAlignment.Left,
    }, header), locKey)
    return group
end

local function makeToggle(parent, cfgKey, locKey)
    local row = create("Frame", {
        Size = UDim2.new(1, 0, 0, 30), BackgroundTransparency = 1,
        LayoutOrder = #parent:GetChildren() + 1,
    }, parent)
    bindText(create("TextLabel", {
        Size = UDim2.new(1, -54, 1, 0), BackgroundTransparency = 1,
        Text = locKey or cfgKey, Font = FONT_MED, TextSize = 12,
        TextColor3 = Color3.fromRGB(235, 240, 252),
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row), locKey)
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
        tween(sw, 0.18, { BackgroundColor3 = nv and Config.accent_color or Color3.fromRGB(60,66,86), BackgroundTransparency = nv and 0.1 or 0.25 })
        saveConfig()
    end)
end

local function makeSlider(parent, cfgKey, locKey, minVal, maxVal, isFloat)
    local row = create("Frame", {
        Size = UDim2.new(1, 0, 0, 42), BackgroundTransparency = 1,
        LayoutOrder = #parent:GetChildren() + 1,
    }, parent)
    bindText(create("TextLabel", {
        Size = UDim2.new(1, -54, 0, 16), BackgroundTransparency = 1,
        Text = locKey or cfgKey, Font = FONT_MED, TextSize = 11,
        TextColor3 = Color3.fromRGB(220, 226, 242),
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row), locKey)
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

local function makeColorPalette(parent, cfgKey, locKey)
    local row = create("Frame", {
        Size = UDim2.new(1, 0, 0, 48), BackgroundTransparency = 1,
        LayoutOrder = #parent:GetChildren() + 1,
    }, parent)
    bindText(create("TextLabel", {
        Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1,
        Text = locKey or cfgKey, Font = FONT_MED, TextSize = 11,
        TextColor3 = Color3.fromRGB(220, 226, 242),
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row), locKey)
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
            BackgroundColor3 = col, BorderSizePixel = 0, Text = "", AutoButtonColor = false,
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

local function makeButton(parent, locKey, callback, primary)
    local btn = bindText(create("TextButton", {
        Size = UDim2.new(1, 0, 0, 34),
        BackgroundColor3 = primary and Config.accent_color or Color3.fromRGB(255,255,255),
        BackgroundTransparency = primary and 0.15 or 0.94,
        BorderSizePixel = 0, Text = locKey or "Button",
        Font = FONT_BOLD, TextSize = 12,
        TextColor3 = primary and Color3.new(1,1,1) or Color3.fromRGB(235, 240, 252),
        AutoButtonColor = false,
        LayoutOrder = #parent:GetChildren() + 1,
    }, parent), locKey)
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
-- 11. ЗАПОЛНЕНИЕ ВКЛАДОК
-- ============================================================
for i, id in ipairs(tabOrder) do
    makeTabButton(id, "tabs." .. id, i)
    makePage(id)
end

-- ГЛАВНАЯ
local gHome = makeGroup("home", "L", "home_title")
bindText(create("TextLabel", {
    Size = UDim2.new(1, 0, 0, 24), BackgroundTransparency = 1,
    Text = "Добро пожаловать в SusPop Studio",
    Font = FONT_BOLD, TextSize = 16, TextColor3 = Color3.fromRGB(245,247,252),
    TextXAlignment = Enum.TextXAlignment.Left,
    LayoutOrder = #gHome:GetChildren() + 1,
}, gHome), "home_sub")

-- ВИЗУАЛ
local gV1 = makeGroup("visuals", "L", "grp_esp_main")
makeToggle(gV1, "esp_players", "esp_players")
makeToggle(gV1, "esp_name", "esp_name")
makeToggle(gV1, "esp_dist", "esp_dist")
makeToggle(gV1, "esp_hp", "esp_hp")
makeSlider(gV1, "max_dist", "max_dist", 50, 1000, false)
makeColorPalette(gV1, "esp_color", "col_esp")
makeColorPalette(gV1, "hp_color", "col_hp")

local gV2 = makeGroup("visuals", "R", "grp_chams")
makeToggle(gV2, "chams", "chams_enable")
makeToggle(gV2, "chams_monsters", "chams_monsters")
makeToggle(gV2, "chams_pulse", "chams_pulse")
makeSlider(gV2, "chams_range", "chams_range", 50, 1000, false)
makeSlider(gV2, "chams_opacity", "chams_opacity", 0.05, 0.95, true)

local gV3 = makeGroup("visuals", "L", "grp_particles")
makeToggle(gV3, "particles", "particles_enable")
makeSlider(gV3, "particles_count", "particles_count", 10, 60, false)
makeSlider(gV3, "particles_size", "particles_size", 2, 12, false)
makeSlider(gV3, "particles_speed", "particles_speed", 0.2, 3.0, true)

local gV4 = makeGroup("visuals", "R", "grp_world")
makeToggle(gV4, "fullbright", "fullbright")
makeToggle(gV4, "nofog", "nofog")

-- АИМ
local gA1 = makeGroup("aim", "L", "grp_aim")
makeToggle(gA1, "aim_circle", "aim_circle")
makeSlider(gA1, "aim_fov", "aim_fov", 10, 300, false)
makeSlider(gA1, "aim_smooth", "aim_smooth", 1, 20, false)

local gA2 = makeGroup("aim", "R", "grp_tracers")
makeToggle(gA2, "tracers", "tracers_enable")

-- ПРОЧЕЕ
local gM1 = makeGroup("misc", "L", "grp_move")
makeToggle(gM1, "speedhack", "speedhack")
makeSlider(gM1, "speed", "speed", 16, 120, false)
makeToggle(gM1, "noclip", "noclip")

-- КОНФИГИ
local gC1 = makeGroup("configs", "L", "grp_configs")
makeButton(gC1, "btn_load", function()
    loadConfig()
    applyTheme(Config.theme)
    refreshLanguage()
    showToast(resolveLoc("toast_loaded"), Config.accent_color)
end, true)
makeButton(gC1, "btn_save", function()
    saveConfig()
    showToast(resolveLoc("toast_saved"), Config.accent_color)
end, false)

local gC2 = makeGroup("configs", "R", "grp_cfg_io")
makeButton(gC2, "btn_export", function()
    local out = {}
    for k, v in pairs(Config) do out[k] = serialize(v) end
    pcall(function() setclipboard(HttpService:JSONEncode(out)) end)
    showToast(resolveLoc("toast_exported"), Config.accent_color)
end, false)
makeButton(gC2, "btn_import", function()
    local ok, clip = pcall(function() return getclipboard() end)
    if ok and clip and clip ~= "" then
        pcall(function()
            local data = HttpService:JSONDecode(clip)
            for k, v in pairs(data) do
                if Config[k] ~= nil then Config[k] = deserialize(v) end
            end
            applyTheme(Config.theme)
            refreshLanguage()
        end)
        showToast(resolveLoc("toast_imported"), Config.accent_color)
    end
end, false)

-- НАСТРОЙКИ
local gS1 = makeGroup("settings", "L", "grp_themes")
for _, tid in ipairs({"glass", "dark", "light", "neon"}) do
    makeButton(gS1, "theme_" .. tid, function()
        applyTheme(tid)
        showToast(resolveLoc("toast_theme"), Config.accent_color)
    end, false)
end

local gS2 = makeGroup("settings", "R", "grp_accent")
makeColorPalette(gS2, "accent_color", "col_accent")

-- ============================================================
-- 12. ФУНКЦИИ (ESP, CHAMS, AIM, TRACERS, SPEEDHACK)
-- ============================================================
local monsters = {}
local espCache = {}
local chamsCache = {}
local origLighting = { Ambient = Lighting.Ambient, Brightness = Lighting.Brightness }

local function isAlive(m)
    local h = m:FindFirstChildOfClass("Humanoid")
    return h and h.Health > 0
end
local function isMob(o)
    if not o or not o:IsA("Model") or o == LP.Character or Players:GetPlayerFromCharacter(o) then return false end
    if o:FindFirstChildOfClass("Humanoid") then return true end
    local n = string.lower(o.Name)
    return n:find("monster") or n:find("bacteria") or n:find("hound")
end

task.spawn(function()
    while task.wait(1.5) do
        local m = {}
        local function scan(f)
            for _, o in ipairs(f:GetChildren()) do
                if isMob(o) and isAlive(o) then
                    local p = o:FindFirstChild("Head") or o:FindFirstChild("HumanoidRootPart")
                    if p then table.insert(m, { M = o, P = p }) end
                elseif (o:IsA("Folder") or o:IsA("Model")) and o ~= LP.Character then
                    scan(o)
                end
            end
        end
        scan(Workspace)
        monsters = m
    end
end)

local function removeESP(model)
    local d = espCache[model]
    if d then
        if d.gui and d.gui.Parent then d.gui:Destroy() end
        espCache[model] = nil
    end
end

local function makeESP(model, root)
    local gui = Instance.new("BillboardGui")
    gui.Name = "sAs_ESP"
    gui.AlwaysOnTop = true
    gui.StudsOffset = Vector3.new(0, 2.6, 0)
    gui.Size = UDim2.new(0, 120, 0, 24)
    gui.Adornee = root
    gui.Parent = PARENT

    local hpBg = Instance.new("Frame", gui)
    hpBg.BackgroundColor3 = Color3.fromRGB(30,30,30)
    hpBg.BackgroundTransparency = 0.25
    hpBg.BorderSizePixel = 0
    hpBg.Size = UDim2.new(1, 0, 0, 4)
    Instance.new("UICorner", hpBg).CornerRadius = UDim.new(1, 0)

    local hpFill = Instance.new("Frame", hpBg)
    hpFill.BackgroundColor3 = Config.hp_color
    hpFill.BorderSizePixel = 0
    hpFill.Size = UDim2.new(1, 0, 1, 0)
    Instance.new("UICorner", hpFill).CornerRadius = UDim.new(1, 0)

    local name = Instance.new("TextLabel", gui)
    name.BackgroundTransparency = 1
    name.Size = UDim2.new(1, 0, 0, 14)
    name.Position = UDim2.new(0, 0, 0, 6)
    name.Font = FONT_BOLD
    name.TextSize = 11
    name.TextColor3 = Color3.fromRGB(245, 247, 250)
    name.TextStrokeTransparency = 0.4

    local dist = Instance.new("TextLabel", gui)
    dist.BackgroundTransparency = 1
    dist.Size = UDim2.new(1, 0, 0, 12)
    dist.Position = UDim2.new(0, 0, 0, 20)
    dist.Font = FONT_MED
    dist.TextSize = 10
    dist.TextColor3 = Color3.fromRGB(200, 200, 200)

    espCache[model] = { gui = gui, hpBg = hpBg, hpFill = hpFill, name = name, dist = dist }
end

task.spawn(function()
    while task.wait(0.15) do
        local lpR = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
        for m, d in pairs(espCache) do
            if not Config.esp_players or not m.Parent then
                d.gui:Destroy()
                espCache[m] = nil
            end
        end
        if Config.esp_players and lpR then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LP and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                    local root = plr.Character.HumanoidRootPart
                    local dist = (root.Position - lpR.Position).Magnitude
                    if dist <= Config.max_dist then
                        if not espCache[plr.Character] then makeESP(plr.Character, root) end
                        local d = espCache[plr.Character]
                        local h = plr.Character:FindFirstChildOfClass("Humanoid")
                        local hp = h and (h.Health / math.max(h.MaxHealth, 1)) or 0
                        d.name.Text = plr.Name
                        d.name.Visible = Config.esp_name
                        d.dist.Text = "[" .. math.floor(dist) .. "m]"
                        d.dist.Visible = Config.esp_dist
                        d.hpFill.Size = UDim2.new(math.clamp(hp, 0, 1), 0, 1, 0)
                        d.hpFill.BackgroundColor3 = Config.hp_color
                        local sc = math.clamp(1.5 - (dist / Config.max_dist), 0.4, 1.5)
                        d.hpBg.Size = UDim2.new(sc, 0, 0, 4)
                        d.hpBg.Visible = Config.esp_hp
                    else
                        removeESP(plr.Character)
                    end
                end
            end
        end
    end
end)

local function makeChams(model, isMon)
    local hl = Instance.new("Highlight")
    hl.Adornee = model
    hl.FillColor = Config.esp_color
    hl.OutlineColor = Config.esp_color
    hl.FillTransparency = Config.chams_opacity
    hl.OutlineTransparency = 0
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.Parent = PARENT
    chamsCache[model] = { hl = hl, mon = isMon }
end

task.spawn(function()
    while task.wait(0.2) do
        if Config.chams then
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LP and plr.Character then
                    if not chamsCache[plr.Character] then makeChams(plr.Character, false) end
                end
            end
            if Config.chams_monsters then
                for _, d in ipairs(monsters) do
                    if d.M and d.M.Parent and not chamsCache[d.M] then makeChams(d.M, true) end
                end
            end
        else
            for m, c in pairs(chamsCache) do c.hl:Destroy(); chamsCache[m] = nil end
        end
    end
end)

-- Aim-круг
local aimGui = create("ScreenGui", {
    Name = "SusPop_AimCircle", ResetOnSpawn = false, DisplayOrder = 900, IgnoreGuiInset = true,
}, PARENT)
local aimC = create("Frame", aimGui, {
    AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0),
    BackgroundTransparency = 1, BorderSizePixel = 0,
    Size = UDim2.new(0, Config.aim_fov * 2, 0, Config.aim_fov * 2),
})
local aimS = create("UIStroke", aimC, { Thickness = 2, Transparency = 0.3, Color = Config.accent_color })
create("UICorner", aimC, { CornerRadius = UDim.new(1, 0) })

-- Render loop: Aim, Chams pulse, Speedhack, NoClip, FOV, FullBright, NoFog, RGB, particles
local frameCounter, frameTimer = 0, tick()

RS.RenderStepped:Connect(function(dt)
    local now = tick()

    aimC.Visible = Config.aim_circle
    aimC.Size = UDim2.new(0, Config.aim_fov * 2, 0, Config.aim_fov * 2)
    aimS.Color = Config.accent_color

    if Config.chams and Config.chams_pulse then
        local pulse = 0.5 + 0.5 * math.sin(now * 4)
        for _, c in pairs(chamsCache) do
            if c.hl and c.hl.Parent then
                c.hl.OutlineTransparency = 1 - pulse * 0.7
                c.hl.FillTransparency = Config.chams_opacity - 0.1 * pulse
            end
        end
    end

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

    -- частицы
    if Config.particles then
        local vp = fxLayer.AbsoluteSize
        if vp.X > 0 and vp.Y > 0 then
            for i = 1, math.min(Config.particles_count, PARTICLE_POOL) do
                local p = particles[i]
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
                p.frame.Size = UDim2.new(0, Config.particles_size, 0, Config.particles_size)
                p.frame.Position = UDim2.new(0, p.x, 0, p.y)
                p.frame.BackgroundColor3 = Config.esp_color
                p.frame.BackgroundTransparency = 0.45 + 0.25 * math.abs(math.sin(now * 1.5 + p.phase))
            end
            for i = math.min(Config.particles_count, PARTICLE_POOL) + 1, PARTICLE_POOL do
                if particles[i].active then particles[i].active = false; particles[i].frame.Visible = false end
            end
        end
    else
        for i = 1, PARTICLE_POOL do
            if particles[i].active then particles[i].active = false; particles[i].frame.Visible = false end
        end
    end

    -- движение
    local char = LP.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = Config.speedhack and Config.speed or 16 end
        if Config.noclip then
            for _, p in ipairs(char:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = false end
            end
        end
    end

    if math.abs(Workspace.CurrentCamera.FieldOfView - 90) > 0.1 then end
    if Config.fullbright then
        Lighting.Ambient = Color3.fromRGB(255,255,255); Lighting.Brightness = 2
    else
        Lighting.Ambient = origLighting.Ambient; Lighting.Brightness = origLighting.Brightness
    end
    if Config.nofog then Lighting.FogStart = 0; Lighting.FogEnd = 100000 end

    frameCounter = frameCounter + 1
    if now - frameTimer >= 0.5 then
        frameCounter = 0
        frameTimer = now
    end
end)

-- Tracers
local function spawnTracer(fromPos, toPos)
    local p = Instance.new("Part")
    p.Anchored = true; p.CanCollide = false
    p.Material = Enum.Material.Neon
    p.Color = Config.esp_color
    p.Transparency = 0.2
    local dist = (toPos - fromPos).Magnitude
    p.Size = Vector3.new(0.1, 0.1, dist)
    p.CFrame = CFrame.new(fromPos, toPos) * CFrame.new(0, 0, -dist / 2)
    p.Parent = Workspace
    task.delay(2.0, function() if p and p.Parent then p:Destroy() end end)
end

UIS.InputBegan:Connect(function(input, processed)
    if processed then return end
    if Config.tracers and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
        local char = LP.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if root then
            spawnTracer(root.Position, root.Position + Workspace.CurrentCamera.CFrame.LookVector * 100)
        end
    end
end)

-- ============================================================
-- 13. ЛОКАЛИЗАЦИЯ — ОБНОВЛЕНИЕ ВСЕХ ТЕКСТОВ
-- ============================================================
function refreshLanguage()
    for _, obj in ipairs(PARENT:GetDescendants()) do
        local lk = obj:GetAttribute("LocKey")
        if lk and (obj:IsA("TextLabel") or obj:IsA("TextButton")) then
            obj.Text = resolveLoc(lk)
        end
    end
    if pageTitle then
        local curKey = (currentTab == "home") and "home_title" or ("tabs." .. currentTab)
        pageTitle:SetAttribute("LocKey", curKey)
        pageTitle.Text = resolveLoc(curKey)
    end
end

-- ============================================================
-- 14. ЗАПУСК
-- ============================================================
mainCanvas.Visible = false
welcomeDim.Visible = false
welcomeCard.Visible = false

langCard.BackgroundTransparency = 1
langStroke.Transparency = 1
langCard.Position = UDim2.new(0.5, 0, 0.5, 60)
tween(langCard, 0.45, { BackgroundTransparency = 0.08, Position = UDim2.new(0.5, 0, 0.5, 0) }, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
tween(langStroke, 0.45, { Transparency = 0.75 })

local selectedLang = Config.language or "RU"
local function setSelectedLang(code)
    selectedLang = code
    for c, data in pairs(langButtons) do
        local active = (c == code)
        tween(data.stroke, 0.16, { Transparency = active and 0 or 0.82, Color = Color3.new(1,1,1) })
        tween(data.btn, 0.16, { BackgroundColor3 = active and Color3.fromRGB(40,46,70) or Color3.fromRGB(24,29,46) })
    end
end
setSelectedLang(selectedLang)

local function selectLanguageAndProceed(code)
    if not code then return end
    Config.language = code
    refreshLanguage()

    tween(langCard, 0.3, { BackgroundTransparency = 1, Position = UDim2.new(0.5, 0, 0.5, -40) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    tween(langStroke, 0.3, { Transparency = 1 })
    tween(confirmBtn, 0.3, { BackgroundTransparency = 1, TextTransparency = 1 })
    task.wait(0.32)
    langGui:Destroy()

    welcomeDim.Visible = true
    welcomeCard.Visible = true
    welcomeCard.BackgroundTransparency = 1
    welcomeCard.Position = UDim2.new(0.5, 0, 0.5, 48)
    refreshLanguage()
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
        switchTab("home")
    end

    wEnterBtn.MouseButton1Click:Connect(finishWelcome)
    task.delay(3.2, finishWelcome)
end

for code, data in pairs(langButtons) do
    data.btn.MouseButton1Click:Connect(function() setSelectedLang(code) end)
end
confirmBtn.MouseButton1Click:Connect(function() selectLanguageAndProceed(selectedLang) end)

applyTheme(Config.theme)
refreshLanguage()

print("[SusPop] fully loaded")
