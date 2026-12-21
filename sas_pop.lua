-- ============================================================
-- SusPop Studio · sAs_pop PREMIUM v3.1 — ALL FUNCTIONS
-- ============================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local HttpService = game:GetService("HttpService")

local LP  = Players.LocalPlayer
local RS  = RunService
local TS  = TweenService
local UIS = UserInputService
local FB  = Enum.Font.GothamBold
local FM  = Enum.Font.GothamMedium
local FR  = Enum.Font.Gotham

local PARENT = (function()
    local ok, cg = pcall(function() return CoreGui end)
    if ok and cg then return cg end
    return LP:WaitForChild("PlayerGui")
end)()

for _, g in ipairs(PARENT:GetChildren()) do
    if g:IsA("ScreenGui") and g.Name:sub(1, 6) == "sAs_pop" then g:Destroy() end
end

local hasFS = (typeof(writefile) == "function") and (typeof(readfile) == "function")

local LOC = {
    RU = {
        lang_title="Выберите язык", lang_sub="Выберите предпочитаемый язык интерфейса",
        welcome="Вас приветствует SusPop Studio", welcome_sub="Премиальный интерфейс успешно загружен",
        enter="Войти в меню", confirm="Подтвердить",
        tabs={home="Главная", visuals="Визуал", aim="Аим", misc="Прочее", configs="Конфиги", settings="Настройки"},
        home_title="Главная", home_profile="ПРОФИЛЬ", home_quick="БЫСТРЫЕ ДЕЙСТВИЯ",
        home_prem="Premium | активен", home_active="активные", home_fps="FPS", home_ping="ms",
        q_panic="Panic Key - выгрузить всё", q_reset="Сбросить настройки", q_save="Сохранить конфиг",
        grp_esp="ESP", grp_chams="CHAMS", grp_world="МИР", grp_camera="КАМЕРА",
        grp_aim="АИМ", grp_move="ДВИЖЕНИЕ",
        grp_cfg="МЕНЕДЖЕР КОНФИГОВ", grp_io="ЭКСПОРТ / ИМПОРТ",
        grp_look="ВНЕШНИЙ ВИД И СТЕКЛО", grp_ui="ИНТЕРФЕЙС И УПРАВЛЕНИЕ", grp_color="ЦВЕТА И ТЕМА",
        esp_players="ESP игроки", esp_monsters="ESP монстры", esp_loot="ESP лут", esp_sellers="ESP продавцы", esp_size="Размер ESP",
        chams_en="Включить Chams", chams_pl="Chams игроки", chams_mon="Chams монстры", chams_range="Дальность",
        world_boxes="ESP ящики", world_marks="Метки", world_fb="FullBright", camera_fov="FOV",
        aim_en="Включить аим", aim_circle="Круг аима", aim_smooth="Плавность", aim_fov="FOV",
        move_speed="Спидхак", move_speed_v="Скорость", move_noclip="NoClip",
        cfg_name="Название конфига...", cfg_save="Сохранить", cfg_create="+ Создать конфиг", cfg_load="Загрузить", cfg_del="Удалить",
        io_export="Экспорт в буфер обмена", io_import="Импорт из буфера",
        look_alpha="Прозрачность фона", look_blur="Сила размытия (Blur)", look_corner="Скругление углов", look_glint="Стеклянные блики (рамки)",
        ui_scale="Масштаб меню", ui_key="Назначить клавишу...", ui_hud="Показывать HUD", ui_lang="Язык",
        col_accent="АКЦЕНТНЫЙ ЦВЕТ", col_themes="ТЕМЫ",
        toast_saved="Конфиг сохранён", toast_loaded="Конфиг загружен", toast_exported="JSON в буфере",
        toast_imported="JSON импортирован", toast_theme="Тема изменена", toast_lang="Язык изменён",
        toast_reset="Настройки сброшены", toast_deleted="Конфиг удалён",
    },
EN = {
    lang_title="Select Language", lang_sub="Choose your preferred interface language",
    welcome="Welcome to SusPop Studio", welcome_sub="Premium interface loaded successfully",
    enter="Enter Menu", confirm="Confirm",
    tabs={home="Home", visuals="Visuals", aim="Aim", misc="Misc", configs="Configs", settings="Settings"},
    home_title="Home", home_profile="PROFILE", home_quick="QUICK ACTIONS",
    home_prem="Premium | active", home_active="active", home_fps="FPS", home_ping="ms",
    q_panic="Panic Key - unload all", q_reset="Reset settings", q_save="Save config",
    grp_esp="ESP", grp_chams="CHAMS", grp_world="WORLD", grp_camera="CAMERA",
    grp_aim="AIM", grp_move="MOVEMENT",
    grp_cfg="CONFIG MANAGER", grp_io="EXPORT / IMPORT",
    grp_look="APPEARANCE & GLASS", grp_ui="INTERFACE & CONTROLS", grp_color="COLORS & THEME",
    esp_players="ESP players", esp_monsters="ESP monsters", esp_loot="ESP loot", esp_sellers="ESP sellers", esp_size="ESP size",
    chams_en="Enable Chams", chams_pl="Chams players", chams_mon="Chams monsters", chams_range="Range",
    world_boxes="ESP boxes", world_marks="Waypoints", world_fb="FullBright", camera_fov="FOV",
    aim_en="Enable aim", aim_circle="Aim circle", aim_smooth="Smoothness", aim_fov="FOV",
    move_speed="Speedhack", move_speed_v="Speed", move_noclip="NoClip",
    cfg_name="Config name...", cfg_save="Save", cfg_create="+ Create config", cfg_load="Load", cfg_del="Delete",
    io_export="Export to clipboard", io_import="Import from clipboard",
    look_alpha="Background opacity", look_blur="Blur strength", look_corner="Corner radius", look_glint="Glass glints (borders)",
    ui_scale="Menu scale", ui_key="Assign key...", ui_hud="Show HUD", ui_lang="Language",
    col_accent="ACCENT COLOR", col_themes="THEMES",
    toast_saved="Config saved", toast_loaded="Config loaded", toast_exported="JSON copied",
    toast_imported="JSON imported", toast_theme="Theme changed", toast_lang="Language changed",
    toast_reset="Settings reset", toast_deleted="Config deleted",
},
DE = {
    lang_title="Sprache auswählen", lang_sub="Wählen Sie Ihre bevorzugte Sprache",
    welcome="Willkommen bei SusPop Studio", welcome_sub="Premium-Oberfläche erfolgreich geladen",
    enter="Menü betreten", confirm="Bestätigen",
    tabs={home="Start", visuals="Visuell", aim="Aim", misc="Sonstiges", configs="Konfigs", settings="Einstellungen"},
    home_title="Start", home_profile="PROFIL", home_quick="SCHNELLE AKTIONEN",
    home_prem="Premium | aktiv", home_active="aktiv", home_fps="FPS", home_ping="ms",
    q_panic="Panic Key - alles entladen", q_reset="Einstellungen zurücksetzen", q_save="Konfig speichern",
    grp_esp="ESP", grp_chams="CHAMS", grp_world="WELT", grp_camera="KAMERA",
    grp_aim="AIM", grp_move="BEWEGUNG",
    grp_cfg="KONFIG-MANAGER", grp_io="EXPORT / IMPORT",
    grp_look="AUSSEHEN & GLAS", grp_ui="OBERFLÄCHE & STEUERUNG", grp_color="FARBEN & DESIGN",
    esp_players="ESP Spieler", esp_monsters="ESP Monster", esp_loot="ESP Loot", esp_sellers="ESP Verkäufer", esp_size="ESP-Größe",
    chams_en="Chams aktivieren", chams_pl="Chams Spieler", chams_mon="Chams Monster", chams_range="Reichweite",
    world_boxes="ESP Kisten", world_marks="Markierungen", world_fb="FullBright", camera_fov="FOV",
    aim_en="Aim aktivieren", aim_circle="Aim-Kreis", aim_smooth="Glättung", aim_fov="FOV",
    move_speed="Speedhack", move_speed_v="Geschwindigkeit", move_noclip="NoClip",
    cfg_name="Konfig-Name...", cfg_save="Speichern", cfg_create="+ Konfig erstellen", cfg_load="Laden", cfg_del="Löschen",
    io_export="In Zwischenablage kopieren", io_import="Aus Zwischenablage importieren",
    look_alpha="Hintergrund-Deckkraft", look_blur="Unschärfe", look_corner="Eckenradius", look_glint="Glas-Glanz (Rahmen)",
    ui_scale="Menüskalierung", ui_key="Taste zuweisen...", ui_hud="HUD anzeigen", ui_lang="Sprache",
    col_accent="AKZENTFARBE", col_themes="THEMEN",
    toast_saved="Konfig gespeichert", toast_loaded="Konfig geladen", toast_exported="JSON kopiert",
    toast_imported="JSON importiert", toast_theme="Design geändert", toast_lang="Sprache geändert",
    toast_reset="Einstellungen zurückgesetzt", toast_deleted="Konfig gelöscht",
},
    ES = {
        lang_title="Seleccionar idioma", lang_sub="Elige tu idioma preferido",
        welcome="Bienvenido a SusPop Studio", welcome_sub="Interfaz premium cargada correctamente",
        enter="Entrar al menú", confirm="Confirmar",
        tabs={home="Inicio", visuals="Visual", aim="Aim", misc="Varios", configs="Configs", settings="Ajustes"},
        home_title="Inicio", home_profile="PERFIL", home_quick="ACCIONES RÁPIDAS",
        home_prem="Premium | activo", home_active="activos", home_fps="FPS", home_ping="ms",
        q_panic="Panic Key - descargar todo", q_reset="Restablecer ajustes", q_save="Guardar config",
        grp_esp="ESP", grp_chams="CHAMS", grp_world="MUNDO", grp_camera="CÁMARA",
        grp_aim="AIM", grp_move="MOVIMIENTO",
        grp_cfg="GESTOR DE CONFIGS", grp_io="EXPORTAR / IMPORTAR",
        grp_look="APARIENCIA Y CRISTAL", grp_ui="INTERFAZ Y CONTROLES", grp_color="COLORES Y TEMA",
        esp_players="ESP jugadores", esp_monsters="ESP monstruos", esp_loot="ESP botín", esp_sellers="ESP vendedores", esp_size="Tamaño ESP",
        chams_en="Activar Chams", chams_pl="Chams jugadores", chams_mon="Chams monstruos", chams_range="Alcance",
        world_boxes="ESP cajas", world_marks="Marcadores", world_fb="FullBright", camera_fov="FOV",
        aim_en="Activar aim", aim_circle="Círculo de aim", aim_smooth="Suavidad", aim_fov="FOV",
        move_speed="Speedhack", move_speed_v="Velocidad", move_noclip="NoClip",
        cfg_name="Nombre de config...", cfg_save="Guardar", cfg_create="+ Crear config", cfg_load="Cargar", cfg_del="Eliminar",
        io_export="Exportar al portapapeles", io_import="Importar del portapapeles",
        look_alpha="Opacidad del fondo", look_blur="Intensidad de desenfoque", look_corner="Radio de esquinas", look_glint="Brillo de cristal (bordes)",
        ui_scale="Escala del menú", ui_key="Asignar tecla...", ui_hud="Mostrar HUD", ui_lang="Idioma",
        col_accent="COLOR DE ACENTO", col_themes="TEMAS",
        toast_saved="Config guardada", toast_loaded="Config cargada", toast_exported="JSON copiado",
        toast_imported="JSON importado", toast_theme="Tema cambiado", toast_lang="Idioma cambiado",
        toast_reset="Ajustes restablecidos", toast_deleted="Config eliminada",
    },
}

local Config = {
    language="RU", theme="glass", accent=Color3.fromRGB(124,92,255),
    glass_alpha=5, glass_blur=20, corner=24, menu_scale=100,
    glass_glint=true, hud_visible=true,
    esp_players=true, esp_monsters=true, esp_loot=false, esp_sellers=false, esp_size=100,
    chams=true, chams_players=true, chams_monsters=false, chams_range=500,
    esp_boxes=true, waypoints=false, fullbright=false,
    aim=false, aim_circle=true, aim_smooth=1, aim_fov=90,
    speedhack=false, speed=22, noclip=false,
}

local THEMES = {
    glass = { bg=Color3.fromRGB(16,18,26), bgT=0.14, cardBg=Color3.fromRGB(255,255,255), cardT=0.955, text=Color3.fromRGB(245,247,252), muted=Color3.fromRGB(140,146,165), accent=Color3.fromRGB(124,92,255), corner=24, activeBg=Color3.fromRGB(124,92,255), activeT=0.82, sideBg=Color3.fromRGB(255,255,255), sideT=0.985 },
    liquid = { bg=Color3.fromRGB(28,34,48), bgT=0.32, cardBg=Color3.fromRGB(255,255,255), cardT=0.88, text=Color3.fromRGB(245,247,252), muted=Color3.fromRGB(170,178,200), accent=Color3.fromRGB(94,168,255), corner=22, activeBg=Color3.fromRGB(94,168,255), activeT=0.78, sideBg=Color3.fromRGB(255,255,255), sideT=0.92 },
    dark = { bg=Color3.fromRGB(8,9,14), bgT=0.04, cardBg=Color3.fromRGB(20,22,32), cardT=0.10, text=Color3.fromRGB(240,242,250), muted=Color3.fromRGB(120,126,145), accent=Color3.fromRGB(56,189,248), corner=12, activeBg=Color3.fromRGB(56,189,248), activeT=0.80, sideBg=Color3.fromRGB(20,22,32), sideT=0.20 },
    light = { bg=Color3.fromRGB(230,233,245), bgT=0.10, cardBg=Color3.fromRGB(255,255,255), cardT=0.10, text=Color3.fromRGB(20,24,38), muted=Color3.fromRGB(96,106,130), accent=Color3.fromRGB(124,58,237), corner=18, activeBg=Color3.fromRGB(124,58,237), activeT=0.85, sideBg=Color3.fromRGB(245,247,255), sideT=0.20 },
    midnight = { bg=Color3.fromRGB(4,5,12), bgT=0.04, cardBg=Color3.fromRGB(14,15,30), cardT=0.12, text=Color3.fromRGB(240,246,255), muted=Color3.fromRGB(130,145,185), accent=Color3.fromRGB(167,139,250), corner=16, activeBg=Color3.fromRGB(167,139,250), activeT=0.78, sideBg=Color3.fromRGB(14,15,30), sideT=0.15 },
    crimson = { bg=Color3.fromRGB(20,6,10), bgT=0.10, cardBg=Color3.fromRGB(40,10,18), cardT=0.15, text=Color3.fromRGB(255,240,245), muted=Color3.fromRGB(200,140,160), accent=Color3.fromRGB(239,68,68), corner=18, activeBg=Color3.fromRGB(239,68,68), activeT=0.82, sideBg=Color3.fromRGB(40,10,18), sideT=0.20 },
    ice = { bg=Color3.fromRGB(10,20,30), bgT=0.10, cardBg=Color3.fromRGB(20,40,60), cardT=0.15, text=Color3.fromRGB(230,245,255), muted=Color3.fromRGB(150,190,220), accent=Color3.fromRGB(56,189,248), corner=20, activeBg=Color3.fromRGB(56,189,248), activeT=0.80, sideBg=Color3.fromRGB(20,40,60), sideT=0.20 },
}
    ES = {
        lang_title="Seleccionar idioma", lang_sub="Elige tu idioma preferido",
        welcome="Bienvenido a SusPop Studio", welcome_sub="Interfaz premium cargada correctamente",
        enter="Entrar al menú", confirm="Confirmar",
        tabs={home="Inicio", visuals="Visual", aim="Aim", misc="Varios", configs="Configs", settings="Ajustes"},
        home_title="Inicio", home_profile="PERFIL", home_quick="ACCIONES RÁPIDAS",
        home_prem="Premium | activo", home_active="activos", home_fps="FPS", home_ping="ms",
        q_panic="Panic Key - descargar todo", q_reset="Restablecer ajustes", q_save="Guardar config",
        grp_esp="ESP", grp_chams="CHAMS", grp_world="MUNDO", grp_camera="CÁMARA",
        grp_aim="AIM", grp_move="MOVIMIENTO",
        grp_cfg="GESTOR DE CONFIGS", grp_io="EXPORTAR / IMPORTAR",
        grp_look="APARIENCIA Y CRISTAL", grp_ui="INTERFAZ Y CONTROLES", grp_color="COLORES Y TEMA",
        esp_players="ESP jugadores", esp_monsters="ESP monstruos", esp_loot="ESP botín", esp_sellers="ESP vendedores", esp_size="Tamaño ESP",
        chams_en="Activar Chams", chams_pl="Chams jugadores", chams_mon="Chams monstruos", chams_range="Alcance",
        world_boxes="ESP cajas", world_marks="Marcadores", world_fb="FullBright", camera_fov="FOV",
        aim_en="Activar aim", aim_circle="Círculo de aim", aim_smooth="Suavidad", aim_fov="FOV",
        move_speed="Speedhack", move_speed_v="Velocidad", move_noclip="NoClip",
        cfg_name="Nombre de config...", cfg_save="Guardar", cfg_create="+ Crear config", cfg_load="Cargar", cfg_del="Eliminar",
        io_export="Exportar al portapapeles", io_import="Importar del portapapeles",
        look_alpha="Opacidad del fondo", look_blur="Intensidad de desenfoque", look_corner="Radio de esquinas", look_glint="Brillo de cristal (bordes)",
        ui_scale="Escala del menú", ui_key="Asignar tecla...", ui_hud="Mostrar HUD", ui_lang="Idioma",
        col_accent="COLOR DE ACENTO", col_themes="TEMAS",
        toast_saved="Config guardada", toast_loaded="Config cargada", toast_exported="JSON copiado",
        toast_imported="JSON importado", toast_theme="Tema cambiado", toast_lang="Idioma cambiado",
        toast_reset="Ajustes restablecidos", toast_deleted="Config eliminada",
    },
}

local Config = {
    language="RU", theme="glass", accent=Color3.fromRGB(124,92,255),
    glass_alpha=5, glass_blur=20, corner=24, menu_scale=100,
    glass_glint=true, hud_visible=true,
    esp_players=true, esp_monsters=true, esp_loot=false, esp_sellers=false, esp_size=100,
    chams=true, chams_players=true, chams_monsters=false, chams_range=500,
    esp_boxes=true, waypoints=false, fullbright=false,
    aim=false, aim_circle=true, aim_smooth=1, aim_fov=90,
    speedhack=false, speed=22, noclip=false,
}

local THEMES = {
    glass = { bg=Color3.fromRGB(16,18,26), bgT=0.14, cardBg=Color3.fromRGB(255,255,255), cardT=0.955, text=Color3.fromRGB(245,247,252), muted=Color3.fromRGB(140,146,165), accent=Color3.fromRGB(124,92,255), corner=24, activeBg=Color3.fromRGB(124,92,255), activeT=0.82, sideBg=Color3.fromRGB(255,255,255), sideT=0.985 },
    liquid = { bg=Color3.fromRGB(28,34,48), bgT=0.32, cardBg=Color3.fromRGB(255,255,255), cardT=0.88, text=Color3.fromRGB(245,247,252), muted=Color3.fromRGB(170,178,200), accent=Color3.fromRGB(94,168,255), corner=22, activeBg=Color3.fromRGB(94,168,255), activeT=0.78, sideBg=Color3.fromRGB(255,255,255), sideT=0.92 },
    dark = { bg=Color3.fromRGB(8,9,14), bgT=0.04, cardBg=Color3.fromRGB(20,22,32), cardT=0.10, text=Color3.fromRGB(240,242,250), muted=Color3.fromRGB(120,126,145), accent=Color3.fromRGB(56,189,248), corner=12, activeBg=Color3.fromRGB(56,189,248), activeT=0.80, sideBg=Color3.fromRGB(20,22,32), sideT=0.20 },
    light = { bg=Color3.fromRGB(230,233,245), bgT=0.10, cardBg=Color3.fromRGB(255,255,255), cardT=0.10, text=Color3.fromRGB(20,24,38), muted=Color3.fromRGB(96,106,130), accent=Color3.fromRGB(124,58,237), corner=18, activeBg=Color3.fromRGB(124,58,237), activeT=0.85, sideBg=Color3.fromRGB(245,247,255), sideT=0.20 },
    midnight = { bg=Color3.fromRGB(4,5,12), bgT=0.04, cardBg=Color3.fromRGB(14,15,30), cardT=0.12, text=Color3.fromRGB(240,246,255), muted=Color3.fromRGB(130,145,185), accent=Color3.fromRGB(167,139,250), corner=16, activeBg=Color3.fromRGB(167,139,250), activeT=0.78, sideBg=Color3.fromRGB(14,15,30), sideT=0.15 },
    crimson = { bg=Color3.fromRGB(20,6,10), bgT=0.10, cardBg=Color3.fromRGB(40,10,18), cardT=0.15, text=Color3.fromRGB(255,240,245), muted=Color3.fromRGB(200,140,160), accent=Color3.fromRGB(239,68,68), corner=18, activeBg=Color3.fromRGB(239,68,68), activeT=0.82, sideBg=Color3.fromRGB(40,10,18), sideT=0.20 },
    ice = { bg=Color3.fromRGB(10,20,30), bgT=0.10, cardBg=Color3.fromRGB(20,40,60), cardT=0.15, text=Color3.fromRGB(230,245,255), muted=Color3.fromRGB(150,190,220), accent=Color3.fromRGB(56,189,248), corner=20, activeBg=Color3.fromRGB(56,189,248), activeT=0.80, sideBg=Color3.fromRGB(20,40,60), sideT=0.20 },
}
local Theme = { Windows={}, Cards={}, Strokes={}, Accents={}, AccentStrokes={}, Corners={}, MainTexts={}, MutedTexts={}, LocTexts={}, SliderFills={} }
local function reg(list, i) table.insert(list, i); return i end
local function bindLoc(obj, key) obj:SetAttribute("LocKey", key); reg(Theme.LocTexts, obj); return obj end

local function tween(inst, t, props, style, dir)
    local tw = TS:Create(inst, TweenInfo.new(t or 0.22, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props)
    tw:Play(); return tw
end
local function mk(class, props, parent)
    local i = Instance.new(class)
    for k, v in pairs(props or {}) do i[k] = v end
    if parent then i.Parent = parent end
    return i
end
local function corner(p, r)
    local c = mk("UICorner", {}, p); c.CornerRadius = UDim.new(0, r or 12); return c
end
local function stroke(p, col, tr, th)
    return mk("UIStroke", { Color = col or Color3.fromRGB(255,255,255), Transparency = tr or 0.88, Thickness = th or 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, p)
end
local function rgbGrad(p, rot)
    return mk("UIGradient", { Rotation = rot or 0, Color = ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(124,92,255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(34,211,238)) }) }, p)
end

local function resolveLoc(key)
    if not key then return "" end
    local loc = LOC[Config.language] or LOC.RU
    local cur = loc
    for part in string.gmatch(key, "[^%.]+") do
        if type(cur) == "table" and cur[part] ~= nil then cur = cur[part] else return key end
    end
    return tostring(cur)
end

local toastGui = mk("ScreenGui", { Name="sAs_pop_Toasts", ResetOnSpawn=false, DisplayOrder=99999, IgnoreGuiInset=true }, PARENT)
local toastHolder = mk("Frame", { Size=UDim2.new(0,320,1,-20), Position=UDim2.new(1,-340,0,14), BackgroundTransparency=1 }, toastGui)
mk("UIListLayout", { Padding=UDim.new(0,8), VerticalAlignment=Enum.VerticalAlignment.Top, HorizontalAlignment=Enum.HorizontalAlignment.Right, SortOrder=Enum.SortOrder.LayoutOrder }, toastHolder)

local function showToast(key, accent)
    local text = resolveLoc(key)
    local card = mk("Frame", { Size=UDim2.new(1,0,0,48), Position=UDim2.new(1,60,0,0), BackgroundColor3=Color3.fromRGB(16,19,30), BackgroundTransparency=0.12, BorderSizePixel=0, ClipsDescendants=true }, toastHolder)
    corner(card, 12); stroke(card, accent or Config.accent, 0.45, 1.2)
    local d = mk("Frame", { Size=UDim2.new(0,8,0,8), Position=UDim2.new(0,14,0.5,-4), BackgroundColor3=accent or Config.accent, BorderSizePixel=0 }, card); corner(d, 99)
    mk("TextLabel", { Size=UDim2.new(1,-40,1,0), Position=UDim2.new(0,30,0,0), BackgroundTransparency=1, Text=text, Font=FM, TextSize=12, TextColor3=Color3.fromRGB(245,247,252), TextXAlignment=Enum.TextXAlignment.Left }, card)
    tween(card, 0.3, { Position = UDim2.new(0,0,0,0) })
    task.delay(2.2, function()
        tween(card, 0.25, { Position = UDim2.new(1,60,0,0), BackgroundTransparency=1 })
        task.delay(0.28, function() card:Destroy() end)
    end)
end

-- ШАГ 1: ВЫБОР ЯЗЫКА
local langGui = mk("ScreenGui", { Name="sAs_pop_Lang", ResetOnSpawn=false, DisplayOrder=10000, IgnoreGuiInset=true }, PARENT)
local langDim = mk("Frame", { Size=UDim2.new(1,0,1,0), BackgroundColor3=Color3.fromRGB(4,5,10), BackgroundTransparency=0.15, BorderSizePixel=0 }, langGui)
local langCard = mk("Frame", { AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.new(0.5,0,0.5,0), Size=UDim2.new(0,480,0,420), BackgroundColor3=Color3.fromRGB(14,17,27), BackgroundTransparency=0.06, BorderSizePixel=0 }, langDim)
corner(langCard, 22)
local langStroke = stroke(langCard, Color3.fromRGB(255,255,255), 0.7, 1.4)
mk("UIGradient", { Color=ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(124,92,255)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(34,211,238)), ColorSequenceKeypoint.new(1, Color3.fromRGB(236,72,153)) }) }, langStroke)
local lLogo = mk("Frame", { Size=UDim2.new(0,54,0,54), Position=UDim2.new(0.5,-27,0,30), BackgroundColor3=Color3.fromRGB(124,92,255), BorderSizePixel=0 }, langCard)
corner(lLogo, 16); rgbGrad(lLogo, 45)
mk("TextLabel", { Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, Text="S", Font=FB, TextSize=26, TextColor3=Color3.new(1,1,1) }, lLogo)

bindLoc(mk("TextLabel", { Size=UDim2.new(1,-40,0,30), Position=UDim2.new(0,20,0,100), BackgroundTransparency=1, Text="", Font=FB, TextSize=20, TextColor3=Color3.fromRGB(245,247,252) }, langCard), "lang_title")
bindLoc(mk("TextLabel", { Size=UDim2.new(1,-40,0,18), Position=UDim2.new(0,20,0,134), BackgroundTransparency=1, Text="", Font=FR, TextSize=12, TextColor3=Color3.fromRGB(148,158,180) }, langCard), "lang_sub")

local langGrid = mk("Frame", { Size=UDim2.new(1,-40,0,130), Position=UDim2.new(0,20,0,172), BackgroundTransparency=1 }, langCard)
mk("UIGridLayout", { CellSize=UDim2.new(0.48,0,0,60), CellPadding=UDim2.new(0.04,0,0,10), SortOrder=Enum.SortOrder.LayoutOrder }, langGrid)
local langButtons = {}
for i, it in ipairs({{code="RU",label="Русский",sub="RU"},{code="EN",label="English",sub="EN"},{code="DE",label="Deutsch",sub="DE"},{code="ES",label="Español",sub="ES"}}) do
    local b = mk("TextButton", { BackgroundColor3=Color3.fromRGB(24,29,46), BackgroundTransparency=0.25, BorderSizePixel=0, Text="", AutoButtonColor=false, LayoutOrder=i }, langGrid)
    corner(b, 12)
    local st = stroke(b, Color3.fromRGB(255,255,255), 0.82, 1)
    mk("TextLabel", { Size=UDim2.new(1,-12,0,26), Position=UDim2.new(0,8,0,8), BackgroundTransparency=1, Text=it.label, Font=FB, TextSize=14, TextColor3=Color3.fromRGB(245,247,252), TextXAlignment=Enum.TextXAlignment.Left, Active=false }, b)
    mk("TextLabel", { Size=UDim2.new(1,-12,0,16), Position=UDim2.new(0,8,0,34), BackgroundTransparency=1, Text=it.sub, Font=FM, TextSize=11, TextColor3=Color3.fromRGB(148,158,180), TextXAlignment=Enum.TextXAlignment.Left, Active=false }, b)
    langButtons[it.code] = { btn=b, stroke=st }
    b.MouseEnter:Connect(function() tween(b, 0.16, { BackgroundTransparency=0.08 }); st.Transparency=0.3 end)
    b.MouseLeave:Connect(function() tween(b, 0.16, { BackgroundTransparency=0.25 }); st.Transparency=0.82 end)
end

local confirmBtn = bindLoc(mk("TextButton", { AnchorPoint=Vector2.new(0.5,1), Position=UDim2.new(0.5,0,1,-26), Size=UDim2.new(0,220,0,46), BackgroundColor3=Color3.fromRGB(124,92,255), BorderSizePixel=0, Text="", Font=FB, TextSize=14, TextColor3=Color3.new(1,1,1), AutoButtonColor=false }, langCard), "confirm")
corner(confirmBtn, 12)
mk("UIGradient", { Color=ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(124,92,255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(34,211,238)) }) }, confirmBtn)

local selectedLang = "RU"
local function setSel(code)
    selectedLang = code
    for c, d in pairs(langButtons) do
        local a = (c == code)
        tween(d.stroke, 0.16, { Transparency=a and 0 or 0.82, Color=Color3.new(1,1,1) })
        tween(d.btn, 0.16, { BackgroundColor3=a and Color3.fromRGB(40,46,70) or Color3.fromRGB(24,29,46) })
    end
end
setSel("RU")
for code, d in pairs(langButtons) do d.btn.MouseButton1Click:Connect(function() setSel(code) end) end

-- ШАГ 2: SPLASH
local splashGui = mk("ScreenGui", { Name="sAs_pop_Splash", ResetOnSpawn=false, DisplayOrder=9999, IgnoreGuiInset=true }, PARENT)
local splashBg = mk("Frame", { Size=UDim2.new(1,0,1,0), BackgroundColor3=Color3.fromRGB(4,5,10), BackgroundTransparency=0.1, BorderSizePixel=0, Visible=false }, splashGui)
local splashCard = mk("Frame", { AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.new(0.5,0,0.5,40), Size=UDim2.new(0,520,0,320), BackgroundColor3=Color3.fromRGB(14,17,27), BackgroundTransparency=0.06, BorderSizePixel=0, Visible=false }, splashBg)
corner(splashCard, 22)
local splashStroke = stroke(splashCard, Color3.fromRGB(255,255,255), 0.7, 1.4)
mk("UIGradient", { Color=ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(124,92,255)), ColorSequenceKeypoint.new(0.5, Color3.fromRGB(34,211,238)), ColorSequenceKeypoint.new(1, Color3.fromRGB(236,72,153)) }) }, splashStroke)
local sLogo = mk("Frame", { AnchorPoint=Vector2.new(0.5,0), Position=UDim2.new(0.5,0,0,32), Size=UDim2.new(0,64,0,64), BackgroundColor3=Color3.fromRGB(124,92,255), BorderSizePixel=0 }, splashCard)
corner(sLogo, 20); rgbGrad(sLogo, 45)
mk("TextLabel", { Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, Text="S", Font=FB, TextSize=30, TextColor3=Color3.new(1,1,1) }, sLogo)
bindLoc(mk("TextLabel", { Size=UDim2.new(1,-40,0,36), Position=UDim2.new(0,20,0,116), BackgroundTransparency=1, Text="", Font=FB, TextSize=22, TextColor3=Color3.fromRGB(245,247,252) }, splashCard), "welcome")
bindLoc(mk("TextLabel", { Size=UDim2.new(1,-40,0,22), Position=UDim2.new(0,20,0,158), BackgroundTransparency=1, Text="", Font=FR, TextSize=13, TextColor3=Color3.fromRGB(148,158,180) }, splashCard), "welcome_sub")
local sEnter = bindLoc(mk("TextButton", { AnchorPoint=Vector2.new(0.5,1), Position=UDim2.new(0.5,0,1,-26), Size=UDim2.new(0,200,0,42), BackgroundColor3=Color3.fromRGB(124,92,255), BorderSizePixel=0, Text="", Font=FB, TextSize=14, TextColor3=Color3.new(1,1,1), AutoButtonColor=false }, splashCard), "enter")
corner(sEnter, 12)
mk("UIGradient", { Color=ColorSequence.new({ ColorSequenceKeypoint.new(0, Color3.fromRGB(124,92,255)), ColorSequenceKeypoint.new(1, Color3.fromRGB(34,211,238)) }) }, sEnter)
-- HUD
local hudGui = mk("ScreenGui", { Name="sAs_pop_HUD", ResetOnSpawn=false, DisplayOrder=2000 }, PARENT)
local hud = mk("TextButton", { Size=UDim2.new(0,320,0,28), Position=UDim2.new(0.5,-160,0,10), BackgroundColor3=Color3.fromRGB(14,16,22), BackgroundTransparency=0.32, BorderSizePixel=0, Text="", AutoButtonColor=false, Active=true }, hudGui)
corner(hud, 14); stroke(hud, Color3.fromRGB(255,255,255), 0.86, 1)
local dot = mk("Frame", { Size=UDim2.new(0,6,0,6), Position=UDim2.new(0,14,0.5,-3), BackgroundColor3=Config.accent, BorderSizePixel=0 }, hud); corner(dot, 99)
local logo = mk("TextLabel", { Size=UDim2.new(0,60,1,0), Position=UDim2.new(0,26,0,0), BackgroundTransparency=1, Text="sAs_pop", Font=FB, TextSize=11, TextColor3=Color3.fromRGB(245,247,252), TextXAlignment=Enum.TextXAlignment.Left, Active=false }, hud)
mk("TextLabel", { Size=UDim2.new(0,8,1,0), Position=UDim2.new(0,88,0,0), BackgroundTransparency=1, Text="|", Font=FM, TextSize=11, TextColor3=Color3.fromRGB(90,95,110), Active=false }, hud)
local fpsLbl = mk("TextLabel", { Size=UDim2.new(0,56,1,0), Position=UDim2.new(0,102,0,0), BackgroundTransparency=1, Text="120 FPS", Font=FM, TextSize=11, TextColor3=Color3.fromRGB(200,205,220), TextXAlignment=Enum.TextXAlignment.Center, Active=false }, hud)
mk("TextLabel", { Size=UDim2.new(0,8,1,0), Position=UDim2.new(0,162,0,0), BackgroundTransparency=1, Text="|", Font=FM, TextSize=11, TextColor3=Color3.fromRGB(90,95,110), Active=false }, hud)
local pingLbl = mk("TextLabel", { Size=UDim2.new(0,56,1,0), Position=UDim2.new(0,176,0,0), BackgroundTransparency=1, Text="8.3 ms", Font=FM, TextSize=11, TextColor3=Color3.fromRGB(200,205,220), TextXAlignment=Enum.TextXAlignment.Center, Active=false }, hud)
mk("TextLabel", { Size=UDim2.new(0,8,1,0), Position=UDim2.new(0,236,0,0), BackgroundTransparency=1, Text="|", Font=FM, TextSize=11, TextColor3=Color3.fromRGB(90,95,110), Active=false }, hud)
local timeLbl = mk("TextLabel", { Size=UDim2.new(0,70,1,0), Position=UDim2.new(0,246,0,0), BackgroundTransparency=1, Text="00:00:00", Font=FM, TextSize=11, TextColor3=Color3.fromRGB(245,247,252), TextXAlignment=Enum.TextXAlignment.Left, Active=false }, hud)

local ff, fs = 0, tick()
RS.RenderStepped:Connect(function()
    ff = ff + 1
    local dt = tick() - fs
    if dt >= 0.5 then fpsLbl.Text = math.floor(ff/dt + 0.5) .. " FPS"; ff = 0; fs = tick() end
end)
task.spawn(function() while task.wait(1) do local d = os.date("*t"); timeLbl.Text = string.format("%02d:%02d:%02d", d.hour, d.min, d.sec) end end)
task.spawn(function() while task.wait(2) do local t0 = tick(); RS.Heartbeat:Wait(); pingLbl.Text = string.format("%.1f ms", (tick()-t0)*1000) end end)

-- MENU
local menuGui = mk("ScreenGui", { Name="sAs_pop_Menu", ResetOnSpawn=false, DisplayOrder=1500 }, PARENT)
local main = mk("Frame", { AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.new(0.5,0,0.5,0), Size=UDim2.new(0,760,0,470), BackgroundColor3=THEMES.glass.bg, BackgroundTransparency=THEMES.glass.bgT, BorderSizePixel=0, ClipsDescendants=true, Visible=false }, menuGui)
local mainScale = mk("UIScale", { Scale = Config.menu_scale / 100 }, main)
reg(Theme.Corners, corner(main, Config.corner))
local mainStroke = reg(Theme.Strokes, stroke(main, Color3.fromRGB(255,255,255), 0.86, 1))
reg(Theme.Windows, main)
mk("Frame", { Size=UDim2.new(1,-40,0,1), Position=UDim2.new(0,20,0,1), BackgroundColor3=Color3.fromRGB(255,255,255), BackgroundTransparency=0.78, BorderSizePixel=0 }, main)

local sidebar = mk("Frame", { Size=UDim2.new(0,150,1,0), BackgroundColor3=Color3.fromRGB(255,255,255), BackgroundTransparency=0.985, BorderSizePixel=0 }, main)
reg(Theme.Cards, sidebar); reg(Theme.Corners, corner(sidebar, Config.corner))
reg(Theme.Strokes, stroke(sidebar, Color3.fromRGB(255,255,255), 0.92, 1))
local brand = mk("Frame", { Size=UDim2.new(1,-20,0,42), Position=UDim2.new(0,10,0,10), BackgroundTransparency=1 }, sidebar)
local bdot = mk("Frame", { Size=UDim2.new(0,22,0,22), Position=UDim2.new(0,0,0.5,-11), BackgroundColor3=Config.accent, BorderSizePixel=0 }, brand)
reg(Theme.Accents, bdot); corner(bdot, 7); rgbGrad(bdot, 45)
mk("TextLabel", { Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, Text="S", Font=FB, TextSize=11, TextColor3=Color3.new(1,1,1) }, bdot)
reg(Theme.MainTexts, mk("TextLabel", { Size=UDim2.new(1,-28,0,14), Position=UDim2.new(0,28,0,4), BackgroundTransparency=1, Text="sAs_pop", Font=FB, TextSize=12, TextColor3=THEMES.glass.text, TextXAlignment=Enum.TextXAlignment.Left }, brand))
reg(Theme.MutedTexts, mk("TextLabel", { Size=UDim2.new(1,-28,0,10), Position=UDim2.new(0,28,0,20), BackgroundTransparency=1, Text="PREMIUM", Font=FM, TextSize=7, TextColor3=THEMES.glass.muted, TextXAlignment=Enum.TextXAlignment.Left }, brand))
mk("Frame", { Size=UDim2.new(1,-24,0,1), Position=UDim2.new(0,12,0,54), BackgroundColor3=Color3.fromRGB(255,255,255), BackgroundTransparency=0.92, BorderSizePixel=0 }, sidebar)

local nav = mk("Frame", { Size=UDim2.new(1,-16,1,-110), Position=UDim2.new(0,8,0,64), BackgroundTransparency=1 }, sidebar)
mk("UIListLayout", { Padding=UDim.new(0,4), SortOrder=Enum.SortOrder.LayoutOrder }, nav)
reg(Theme.MutedTexts, mk("TextLabel", { Size=UDim2.new(1,-16,0,14), Position=UDim2.new(0,8,1,-22), BackgroundTransparency=1, Text="v3.1 - premium", Font=FM, TextSize=8, TextColor3=THEMES.glass.muted, TextXAlignment=Enum.TextXAlignment.Left }, sidebar))

local pageHolder = mk("Frame", { Size=UDim2.new(1,-150,1,0), Position=UDim2.new(0,150,0,0), BackgroundTransparency=1 }, main)
local topbar = mk("Frame", { Size=UDim2.new(1,0,0,46), BackgroundTransparency=1 }, pageHolder)
local pageTitle = bindLoc(mk("TextLabel", { Size=UDim2.new(0,200,1,0), Position=UDim2.new(0,16,0,0), BackgroundTransparency=1, Text="", Font=FB, TextSize=14, TextColor3=THEMES.glass.text, TextXAlignment=Enum.TextXAlignment.Left }, topbar), "home_title")
reg(Theme.MainTexts, pageTitle)

local search = mk("Frame", { Size=UDim2.new(0,170,0,26), Position=UDim2.new(1,-212,0.5,-13), BackgroundColor3=Color3.fromRGB(255,255,255), BackgroundTransparency=0.95, BorderSizePixel=0 }, topbar)
reg(Theme.Cards, search); corner(search, 8); reg(Theme.Strokes, stroke(search, Color3.fromRGB(255,255,255), 0.9, 1))
local searchIn = mk("TextBox", { Size=UDim2.new(1,-16,1,0), Position=UDim2.new(0,8,0,0), BackgroundTransparency=1, Text="", PlaceholderText="Поиск...", Font=FM, TextSize=10, TextColor3=THEMES.glass.text, ClearTextOnFocus=false }, search)
reg(Theme.MutedTexts, searchIn)

local closeBtn = mk("TextButton", { Size=UDim2.new(0,26,0,26), Position=UDim2.new(1,-34,0.5,-13), BackgroundColor3=Color3.fromRGB(255,255,255), BackgroundTransparency=0.94, BorderSizePixel=0, Text="×", Font=FB, TextSize=14, TextColor3=THEMES.glass.text, AutoButtonColor=false }, topbar)
reg(Theme.Cards, closeBtn); reg(Theme.MainTexts, closeBtn)
corner(closeBtn, 8); reg(Theme.Strokes, stroke(closeBtn, Color3.fromRGB(255,255,255), 0.9, 1))
closeBtn.MouseButton1Click:Connect(function()
    tween(main, 0.22, { BackgroundTransparency = 1 })
    task.delay(0.24, function() main.Visible = false; main.BackgroundTransparency = THEMES[Config.theme].bgT end)
end)

local pageBody = mk("Frame", { Size=UDim2.new(1,0,1,-46), Position=UDim2.new(0,0,0,46), BackgroundTransparency=1 }, pageHolder)

local tabOrder = {"home","visuals","aim","misc","configs","settings"}
local tabNames = { home="home_title", visuals="tabs.visuals", aim="tabs.aim", misc="tabs.misc", configs="tabs.configs", settings="tabs.settings" }
local tabIcons = { home="⌂", visuals="◉", aim="◎", misc="✦", configs="◫", settings="⚙" }
local tabBtns, tabPages = {}, {}
local currentTab = "home"

local function switchTab(id)
    if currentTab == id then return end
    currentTab = id
    for pid, p in pairs(tabPages) do p.Visible = (pid == id) end
    local th = THEMES[Config.theme] or THEMES.glass
    for tid, d in pairs(tabBtns) do
        local a = (tid == id)
        tween(d.btn, 0.16, { BackgroundColor3 = a and th.activeBg or th.accent, BackgroundTransparency = a and th.activeT or 1 })
        tween(d.lbl, 0.16, { TextColor3 = a and th.text or th.muted })
        tween(d.ico, 0.16, { TextColor3 = a and th.accent or th.muted })
    end
    pageTitle:SetAttribute("LocKey", tabNames[id])
    pageTitle.Text = resolveLoc(tabNames[id])
end

for i, id in ipairs(tabOrder) do
    local b = mk("TextButton", { Size=UDim2.new(1,0,0,34), BackgroundColor3=Config.accent, BackgroundTransparency=(id=="home") and 0.82 or 1, BorderSizePixel=0, Text="", AutoButtonColor=false, LayoutOrder=i }, nav)
    reg(Theme.Accents, b); corner(b, 9); reg(Theme.Strokes, stroke(b, Color3.fromRGB(255,255,255), 0.92, 1))
    local ico = mk("TextLabel", { Size=UDim2.new(0,20,1,0), Position=UDim2.new(0,10,0,0), BackgroundTransparency=1, Text=tabIcons[id], Font=FM, TextSize=12, TextColor3=(id=="home") and Config.accent or THEMES.glass.muted, Active=false }, b)
    local lbl = bindLoc(mk("TextLabel", { Size=UDim2.new(1,-32,1,0), Position=UDim2.new(0,30,0,0), BackgroundTransparency=1, Text="Tab", Font=FM, TextSize=11, TextColor3=(id=="home") and THEMES.glass.text or THEMES.glass.muted, TextXAlignment=Enum.TextXAlignment.Left, Active=false }, b), tabNames[id])
    b.MouseButton1Click:Connect(function() switchTab(id) end)
    tabBtns[id] = { btn=b, ico=ico, lbl=lbl }

    local sf = mk("ScrollingFrame", { Name=id, Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, BorderSizePixel=0, ScrollBarThickness=2, ScrollBarImageColor3=Config.accent, CanvasSize=UDim2.new(0,0,0,0), AutomaticCanvasSize=Enum.AutomaticSize.Y, Visible=(id=="home") }, pageBody)
    mk("UIPadding", { PaddingLeft=UDim.new(0,14), PaddingRight=UDim.new(0,14), PaddingTop=UDim.new(0,4), PaddingBottom=UDim.new(0,14) }, sf)
    local cols = mk("Frame", { Size=UDim2.new(1,0,0,0), BackgroundTransparency=1, AutomaticSize=Enum.AutomaticSize.Y }, sf)
    mk("UIListLayout", { FillDirection=Enum.FillDirection.Horizontal, Padding=UDim.new(0.02,0), SortOrder=Enum.SortOrder.LayoutOrder }, cols)
    local left = mk("Frame", { Size=UDim2.new(0.49,0,0,0), BackgroundTransparency=1, AutomaticSize=Enum.AutomaticSize.Y, LayoutOrder=1 }, cols)
    mk("UIListLayout", { Padding=UDim.new(0,10), SortOrder=Enum.SortOrder.LayoutOrder }, left)
    local right = mk("Frame", { Size=UDim2.new(0.49,0,0,0), BackgroundTransparency=1, AutomaticSize=Enum.AutomaticSize.Y, LayoutOrder=2 }, cols)
    mk("UIListLayout", { Padding=UDim.new(0,10), SortOrder=Enum.SortOrder.LayoutOrder }, right)
    tabPages[id] = sf
end
local function makeGroup(pageId, side, locKey)
    local sf = tabPages[pageId]
    local cols = sf:FindFirstChildWhichIsA("Frame")
    local left = cols:GetChildren()[2]
    local right = cols:GetChildren()[3]
    local col = side == "L" and left or right

    local g = mk("Frame", { Size=UDim2.new(1,0,0,0), AutomaticSize=Enum.AutomaticSize.Y, BackgroundColor3=Color3.fromRGB(255,255,255), BackgroundTransparency=0.955, BorderSizePixel=0, LayoutOrder=#col:GetChildren()+1 }, col)
    reg(Theme.Cards, g); reg(Theme.Corners, corner(g, 11)); reg(Theme.Strokes, stroke(g, Color3.fromRGB(255,255,255), 0.93, 1))
    mk("UIPadding", { PaddingLeft=UDim.new(0,12), PaddingRight=UDim.new(0,12), PaddingTop=UDim.new(0,10), PaddingBottom=UDim.new(0,12) }, g)
    mk("UIListLayout", { Padding=UDim.new(0,8), SortOrder=Enum.SortOrder.LayoutOrder }, g)

    local head = mk("Frame", { Size=UDim2.new(1,0,0,14), BackgroundTransparency=1, LayoutOrder=1 }, g)
    local bar = mk("Frame", { Size=UDim2.new(0,3,0,9), Position=UDim2.new(0,0,0.5,-4.5), BackgroundColor3=Config.accent, BorderSizePixel=0 }, head)
    reg(Theme.Accents, bar); corner(bar, 99)
    reg(Theme.MutedTexts, bindLoc(mk("TextLabel", { Size=UDim2.new(1,-8,1,0), Position=UDim2.new(0,8,0,0), BackgroundTransparency=1, Text=locKey, Font=FB, TextSize=9, TextColor3=THEMES.glass.muted, TextXAlignment=Enum.TextXAlignment.Left }, head), locKey))
    return g
end

local function makeToggle(parent, key, locKey)
    local row = mk("Frame", { Size=UDim2.new(1,0,0,24), BackgroundTransparency=1, LayoutOrder=#parent:GetChildren()+1 }, parent)
    reg(Theme.MainTexts, bindLoc(mk("TextLabel", { Size=UDim2.new(1,-42,1,0), BackgroundTransparency=1, Text=locKey, Font=FM, TextSize=11, TextColor3=THEMES.glass.text, TextXAlignment=Enum.TextXAlignment.Left }, row), locKey))
    local sw = mk("Frame", { Size=UDim2.new(0,32,0,16), Position=UDim2.new(1,-34,0.5,-8), BackgroundColor3=Config[key] and Config.accent or Color3.fromRGB(70,75,92), BorderSizePixel=0 }, row)
    corner(sw, 99)
    local kn = mk("Frame", { Size=UDim2.new(0,12,0,12), Position=Config[key] and UDim2.new(1,-14,0.5,-6) or UDim2.new(0,2,0.5,-6), BackgroundColor3=Color3.new(1,1,1), BorderSizePixel=0 }, sw)
    corner(kn, 99)
    local b = mk("TextButton", { Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, Text="" }, row)
    b.MouseButton1Click:Connect(function()
        Config[key] = not Config[key]
        local nv = Config[key]
        tween(kn, 0.16, { Position = nv and UDim2.new(1,-14,0.5,-6) or UDim2.new(0,2,0.5,-6) })
        tween(sw, 0.16, { BackgroundColor3 = nv and Config.accent or Color3.fromRGB(70,75,92) })
    end)
end

local function makeSlider(parent, key, locKey, minV, maxV)
    local row = mk("Frame", { Size=UDim2.new(1,0,0,36), BackgroundTransparency=1, LayoutOrder=#parent:GetChildren()+1 }, parent)
    reg(Theme.MainTexts, bindLoc(mk("TextLabel", { Size=UDim2.new(1,-40,0,14), BackgroundTransparency=1, Text=locKey, Font=FM, TextSize=10, TextColor3=THEMES.glass.text, TextXAlignment=Enum.TextXAlignment.Left }, row), locKey))
    local valLbl = mk("TextLabel", { Size=UDim2.new(0,40,0,14), Position=UDim2.new(1,-40,0,0), BackgroundTransparency=1, Text=tostring(Config[key]), Font=FB, TextSize=10, TextColor3=Config.accent, TextXAlignment=Enum.TextXAlignment.Right }, row)
    reg(Theme.Accents, valLbl)

    local track = mk("Frame", { Size=UDim2.new(1,0,0,4), Position=UDim2.new(0,0,0,24), BackgroundColor3=Color3.fromRGB(55,60,78), BorderSizePixel=0 }, row)
    corner(track, 99)
    local initPct = (Config[key]-minV)/(maxV-minV)
    local fill = mk("Frame", { Size=UDim2.new(math.clamp(initPct,0,1),0,1,0), BackgroundColor3=Config.accent, BorderSizePixel=0 }, track)
    corner(fill, 99); reg(Theme.Accents, fill)
    local kn = mk("Frame", { Size=UDim2.new(0,10,0,10), AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.new(math.clamp(initPct,0,1),0,0.5,0), BackgroundColor3=Color3.new(1,1,1), BorderSizePixel=0 }, track)
    corner(kn, 99)

    local sliding = false
    local function apply(v)
        Config[key] = v
        valLbl.Text = tostring(v)
        if key == "glass_alpha" then main.BackgroundTransparency = math.clamp(1 - v/100, 0, 1)
        elseif key == "glass_blur" then
            local t = math.clamp(1 - v/40, 0.05, 0.95)
            for _, c in ipairs(Theme.Cards) do if c ~= sidebar then c.BackgroundTransparency = t end end
        elseif key == "corner" then for _, c in ipairs(Theme.Corners) do c.CornerRadius = UDim.new(0, v) end
        elseif key == "aim_fov" then Workspace.CurrentCamera.FieldOfView = v
        elseif key == "speed" then
            local ch = LP.Character
            if ch then local h = ch:FindFirstChildOfClass("Humanoid"); if h then h.WalkSpeed = v end end
        elseif key == "menu_scale" then mainScale.Scale = v / 100
        elseif key == "esp_size" then
            for _, d in pairs(espCache) do if d and d.gui then d.gui.Size = UDim2.new(0, 120 * v/100, 0, 24 * v/100) end end
        end
    end
    local function setX(x)
        local a = math.clamp((x - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
        local v = math.floor(minV + a*(maxV-minV) + 0.5)
        fill.Size = UDim2.new(a,0,1,0); kn.Position = UDim2.new(a,0,0.5,0); apply(v)
    end
    track.InputBegan:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then sliding=true; setX(i.Position.X) end
    end)
    UIS.InputChanged:Connect(function(i)
        if sliding and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then setX(i.Position.X) end
    end)
    UIS.InputEnded:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then sliding=false end
    end)
end

local function makeColor(parent, locKey)
    local row = mk("Frame", { Size=UDim2.new(1,0,0,34), BackgroundTransparency=1, LayoutOrder=#parent:GetChildren()+1 }, parent)
    reg(Theme.MainTexts, bindLoc(mk("TextLabel", { Size=UDim2.new(1,-40,0,14), BackgroundTransparency=1, Text=locKey, Font=FM, TextSize=10, TextColor3=THEMES.glass.text, TextXAlignment=Enum.TextXAlignment.Left }, row), locKey))
    local holder = mk("Frame", { Size=UDim2.new(1,0,0,16), Position=UDim2.new(0,0,0,16), BackgroundTransparency=1 }, row)
    mk("UIListLayout", { FillDirection=Enum.FillDirection.Horizontal, Padding=UDim.new(0,5), SortOrder=Enum.SortOrder.LayoutOrder }, holder)
    local palette = {
        Color3.fromRGB(124,92,255), Color3.fromRGB(34,211,238), Color3.fromRGB(34,197,94),
        Color3.fromRGB(236,72,153), Color3.fromRGB(249,115,22), Color3.fromRGB(239,68,68),
        Color3.fromRGB(59,130,246), Color3.fromRGB(167,139,250), Color3.fromRGB(20,184,166),
        Color3.fromRGB(255,255,255),
    }
    for i, col in ipairs(palette) do
        local b = mk("TextButton", { Size=UDim2.new(0,14,0,14), BackgroundColor3=col, BorderSizePixel=0, Text="", AutoButtonColor=false, LayoutOrder=i }, holder)
        corner(b, 99); local st = stroke(b, Color3.new(1,1,1), 0.5, 1)
        b.MouseButton1Click:Connect(function()
            Config.accent = col
            for _, a in ipairs(Theme.Accents) do if a:IsA("TextLabel") then a.TextColor3 = col else a.BackgroundColor3 = col end end
            bdot.BackgroundColor3 = col; dot.BackgroundColor3 = col; st.Transparency = 0
        end)
    end
end
-- ГЛАВНАЯ
local gH1 = makeGroup("home", "L", "home_profile")
local nick = (LP.DisplayName and LP.DisplayName ~= "") and LP.DisplayName or LP.Name
local firstLetter = string.sub(nick, 1, 1):upper()
local profileRow = mk("Frame", { Size=UDim2.new(1,0,0,42), BackgroundTransparency=1, LayoutOrder=#gH1:GetChildren()+1 }, gH1)
local av = mk("Frame", { Size=UDim2.new(0,38,0,38), Position=UDim2.new(0,0,0,2), BackgroundColor3=Config.accent, BorderSizePixel=0 }, profileRow)
reg(Theme.Accents, av); corner(av, 99); rgbGrad(av, 45)
mk("TextLabel", { Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, Text=firstLetter, Font=FB, TextSize=15, TextColor3=Color3.new(1,1,1) }, av)
reg(Theme.MainTexts, mk("TextLabel", { Size=UDim2.new(1,-48,0,14), Position=UDim2.new(0,46,0,4), BackgroundTransparency=1, Text=nick, Font=FB, TextSize=12, TextColor3=THEMES.glass.text, TextXAlignment=Enum.TextXAlignment.Left, TextTruncate=Enum.TextTruncate.AtEnd }, profileRow))
bindLoc(mk("TextLabel", { Size=UDim2.new(1,-48,0,12), Position=UDim2.new(0,46,0,22), BackgroundTransparency=1, Text="Premium | активен", Font=FM, TextSize=9, TextColor3=THEMES.glass.muted, TextXAlignment=Enum.TextXAlignment.Left }, profileRow), "home_prem")

local statsRow = mk("Frame", { Size=UDim2.new(1,0,0,44), BackgroundTransparency=1, LayoutOrder=#gH1:GetChildren()+1 }, gH1)
mk("UIListLayout", { FillDirection=Enum.FillDirection.Horizontal, Padding=UDim.new(0.02,0), SortOrder=Enum.SortOrder.LayoutOrder }, statsRow)
for i, s in ipairs({{"6","home_active"},{"74","home_fps"},{"8.3","home_ping"}}) do
    local stCard = mk("Frame", { Size=UDim2.new(0.32,0,1,0), BackgroundColor3=Color3.fromRGB(255,255,255), BackgroundTransparency=0.955, BorderSizePixel=0, LayoutOrder=i }, statsRow)
    reg(Theme.Cards, stCard); corner(stCard, 9)
    reg(Theme.Accents, mk("TextLabel", { Size=UDim2.new(1,0,0,20), Position=UDim2.new(0,0,0,6), BackgroundTransparency=1, Text=s[1], Font=FB, TextSize=14, TextColor3=Config.accent }, stCard))
    bindLoc(mk("TextLabel", { Size=UDim2.new(1,0,0,10), Position=UDim2.new(0,0,0,26), BackgroundTransparency=1, Text=s[2], Font=FM, TextSize=8, TextColor3=THEMES.glass.muted }, stCard), s[2])
end

local gH2 = makeGroup("home", "R", "home_quick")
for _, q in ipairs({"q_panic","q_reset","q_save"}) do
    local b = bindLoc(mk("TextButton", { Size=UDim2.new(1,0,0,28), BackgroundColor3=Color3.fromRGB(255,255,255), BackgroundTransparency=0.955, BorderSizePixel=0, Text=q, Font=FM, TextSize=10, TextColor3=THEMES.glass.text, TextXAlignment=Enum.TextXAlignment.Left, AutoButtonColor=false, LayoutOrder=#gH2:GetChildren()+1 }, gH2), q)
    reg(Theme.Cards, b); reg(Theme.MainTexts, b); corner(b, 8); reg(Theme.Strokes, stroke(b, Color3.fromRGB(255,255,255), 0.92, 1))
end

-- ВИЗУАЛ
local gV1 = makeGroup("visuals", "L", "grp_esp")
makeToggle(gV1, "esp_players", "esp_players"); makeToggle(gV1, "esp_monsters", "esp_monsters")
makeToggle(gV1, "esp_loot", "esp_loot"); makeToggle(gV1, "esp_sellers", "esp_sellers")
makeSlider(gV1, "esp_size", "esp_size", 10, 300)

local gV2 = makeGroup("visuals", "R", "grp_chams")
makeToggle(gV2, "chams", "chams_en"); makeToggle(gV2, "chams_players", "chams_pl")
makeToggle(gV2, "chams_monsters", "chams_mon"); makeSlider(gV2, "chams_range", "chams_range", 50, 1000)

local gV3 = makeGroup("visuals", "L", "grp_world")
makeToggle(gV3, "esp_boxes", "world_boxes"); makeToggle(gV3, "waypoints", "world_marks"); makeToggle(gV3, "fullbright", "world_fb")

local gV4 = makeGroup("visuals", "R", "grp_camera")
makeSlider(gV4, "aim_fov", "camera_fov", 70, 140)

-- АИМ
local gA1 = makeGroup("aim", "L", "grp_aim")
makeToggle(gA1, "aim", "aim_en"); makeToggle(gA1, "aim_circle", "aim_circle")
makeSlider(gA1, "aim_smooth", "aim_smooth", 1, 20); makeSlider(gA1, "aim_fov", "aim_fov", 10, 300)

-- ПРОЧЕЕ
local gM1 = makeGroup("misc", "L", "grp_move")
makeToggle(gM1, "speedhack", "move_speed"); makeSlider(gM1, "speed", "move_speed_v", 16, 120); makeToggle(gM1, "noclip", "move_noclip")

-- КОНФИГИ
local gC1 = makeGroup("configs", "L", "grp_cfg")
local cfgIn = bindLoc(mk("TextBox", { Size=UDim2.new(0.62,0,0,26), BackgroundColor3=Color3.fromRGB(255,255,255), BackgroundTransparency=0.94, BorderSizePixel=0, PlaceholderText="Config name...", Font=FM, TextSize=10, TextColor3=THEMES.glass.text, ClearTextOnFocus=false, LayoutOrder=#gC1:GetChildren()+1 }, gC1), "cfg_name")
reg(Theme.Cards, cfgIn); reg(Theme.MainTexts, cfgIn); corner(cfgIn, 7); reg(Theme.Strokes, stroke(cfgIn, Color3.fromRGB(255,255,255), 0.92, 1))
local saveBtn = bindLoc(mk("TextButton", { Size=UDim2.new(0.34,0,0,26), Position=UDim2.new(0.66,0,0,0), BackgroundColor3=Config.accent, BackgroundTransparency=0.05, BorderSizePixel=0, Text="", Font=FB, TextSize=10, TextColor3=Color3.new(1,1,1), AutoButtonColor=false, LayoutOrder=#gC1:GetChildren()+1 }, gC1), "cfg_save")
reg(Theme.Accents, saveBtn); corner(saveBtn, 7)

local cfgNames = {"Default","PvP","Farm"}
local cfgRows = {}
for _, c in ipairs(cfgNames) do
    local row = mk("Frame", { Size=UDim2.new(1,0,0,24), BackgroundColor3=Color3.fromRGB(255,255,255), BackgroundTransparency=0.955, BorderSizePixel=0, LayoutOrder=#gC1:GetChildren()+1 }, gC1)
    reg(Theme.Cards, row); corner(row, 7)
    reg(Theme.MainTexts, mk("TextLabel", { Size=UDim2.new(0.38,0,1,0), Position=UDim2.new(0,10,0,0), BackgroundTransparency=1, Text=c, Font=FM, TextSize=10, TextColor3=THEMES.glass.text, TextXAlignment=Enum.TextXAlignment.Left }, row))
    local loadL = reg(Theme.Accents, bindLoc(mk("TextLabel", { Size=UDim2.new(0.3,0,1,0), Position=UDim2.new(0.45,0,0,0), BackgroundTransparency=1, Text="Load", Font=FM, TextSize=9, TextColor3=Config.accent, TextXAlignment=Enum.TextXAlignment.Center }, row), "cfg_load"))
    local delL = bindLoc(mk("TextLabel", { Size=UDim2.new(0.25,0,1,0), Position=UDim2.new(0.75,0,0,0), BackgroundTransparency=1, Text="Delete", Font=FM, TextSize=9, TextColor3=Color3.fromRGB(220,120,120), TextXAlignment=Enum.TextXAlignment.Center }, row), "cfg_del")
    cfgRows[c] = { row=row, load=loadL, del=delL }
end
bindLoc(mk("TextButton", { Size=UDim2.new(1,0,0,26), BackgroundColor3=Color3.fromRGB(255,255,255), BackgroundTransparency=0.94, BorderSizePixel=0, Text="+ Создать конфиг", Font=FM, TextSize=10, TextColor3=THEMES.glass.text, AutoButtonColor=false, LayoutOrder=#gC1:GetChildren()+1 }, gC1), "cfg_create")

local gC2 = makeGroup("configs", "R", "grp_io")
for _, t in ipairs({"io_export","io_import"}) do
    local b = bindLoc(mk("TextButton", { Size=UDim2.new(1,0,0,28), BackgroundColor3=Color3.fromRGB(255,255,255), BackgroundTransparency=0.955, BorderSizePixel=0, Text=t, Font=FM, TextSize=10, TextColor3=THEMES.glass.text, TextXAlignment=Enum.TextXAlignment.Left, AutoButtonColor=false, LayoutOrder=#gC2:GetChildren()+1 }, gC2), t)
    reg(Theme.Cards, b); reg(Theme.MainTexts, b); corner(b, 8); reg(Theme.Strokes, stroke(b, Color3.fromRGB(255,255,255), 0.92, 1))
end
-- НАСТРОЙКИ
local gS1 = makeGroup("settings", "L", "grp_look")
makeSlider(gS1, "glass_alpha", "look_alpha", 5, 85)
makeSlider(gS1, "glass_blur", "look_blur", 0, 40)
makeSlider(gS1, "corner", "look_corner", 0, 24)
makeToggle(gS1, "glass_glint", "look_glint")

local gS2 = makeGroup("settings", "L", "grp_ui")
makeSlider(gS2, "menu_scale", "ui_scale", 80, 120)
local langRow = mk("Frame", { Size=UDim2.new(1,0,0,26), BackgroundTransparency=1, LayoutOrder=#gS2:GetChildren()+1 }, gS2)
local langL = mk("TextButton", { Size=UDim2.new(0.49,0,1,0), BackgroundColor3=Config.accent, BackgroundTransparency=0.15, BorderSizePixel=0, Text="RU", Font=FM, TextSize=10, TextColor3=Color3.new(1,1,1), AutoButtonColor=false, LayoutOrder=1 }, langRow)
reg(Theme.Accents, langL); corner(langL, 8); reg(Theme.Strokes, stroke(langL, Config.accent, 0.4, 1))
local langR = mk("TextButton", { Size=UDim2.new(0.49,0,1,0), Position=UDim2.new(0.51,0,0,0), BackgroundColor3=Color3.fromRGB(255,255,255), BackgroundTransparency=0.94, BorderSizePixel=0, Text="EN", Font=FM, TextSize=10, TextColor3=THEMES.glass.text, AutoButtonColor=false, LayoutOrder=2 }, langRow)
reg(Theme.Cards, langR); reg(Theme.MainTexts, langR); corner(langR, 8); reg(Theme.Strokes, stroke(langR, Color3.fromRGB(255,255,255), 0.92, 1))
bindLoc(mk("TextBox", { Size=UDim2.new(1,0,0,24), BackgroundColor3=Color3.fromRGB(255,255,255), BackgroundTransparency=0.94, BorderSizePixel=0, PlaceholderText="Assign key...", Font=FM, TextSize=10, TextColor3=THEMES.glass.text, ClearTextOnFocus=false, LayoutOrder=#gS2:GetChildren()+1 }, gS2), "ui_key")
makeToggle(gS2, "hud_visible", "ui_hud")

local gS3 = makeGroup("settings", "R", "grp_color")
bindLoc(mk("TextLabel", { Size=UDim2.new(1,0,0,12), BackgroundTransparency=1, Text="THEMES", Font=FB, TextSize=9, TextColor3=THEMES.glass.muted, TextXAlignment=Enum.TextXAlignment.Left, LayoutOrder=#gS3:GetChildren()+1 }, gS3), "col_themes")
local themeRow = mk("Frame", { Size=UDim2.new(1,0,0,38), BackgroundTransparency=1, LayoutOrder=#gS3:GetChildren()+1 }, gS3)
mk("UIListLayout", { FillDirection=Enum.FillDirection.Horizontal, Padding=UDim.new(0.02,0), SortOrder=Enum.SortOrder.LayoutOrder }, themeRow)

local themeList = {
    {id="glass",label="Glass"},{id="liquid",label="Liquid"},{id="dark",label="Dark"},
    {id="light",label="Light"},{id="midnight",label="Midnight"},{id="crimson",label="Crimson"},{id="ice",label="Ice"},
}
for i, th in ipairs(themeList) do
    local b = mk("TextButton", { Size=UDim2.new(0.135,0,1,0), BackgroundColor3=Color3.fromRGB(255,255,255), BackgroundTransparency=(Config.theme==th.id) and 0.86 or 0.955, BorderSizePixel=0, Text=th.label, Font=FM, TextSize=8, TextColor3=THEMES.glass.text, AutoButtonColor=false, LayoutOrder=i }, themeRow)
    reg(Theme.Cards, b); reg(Theme.MainTexts, b); corner(b, 8)
    reg(Theme.Strokes, stroke(b, Config.accent, (Config.theme==th.id) and 0.4 or 0.92, 1))
    b.MouseButton1Click:Connect(function()
        Config.theme = th.id
        local t = THEMES[th.id]
        Config.accent = t.accent
        tween(main, 0.25, { BackgroundColor3 = t.bg, BackgroundTransparency = t.bgT })
        tween(sidebar, 0.25, { BackgroundColor3 = t.sideBg, BackgroundTransparency = t.sideT })
        for _, c in ipairs(Theme.Cards) do tween(c, 0.25, { BackgroundColor3 = t.cardBg, BackgroundTransparency = t.cardT }) end
        for _, mt in ipairs(Theme.MainTexts) do tween(mt, 0.25, { TextColor3 = t.text }) end
        for _, mm in ipairs(Theme.MutedTexts) do tween(mm, 0.25, { TextColor3 = t.muted }) end
        for _, cn in ipairs(Theme.Corners) do tween(cn, 0.25, { CornerRadius = UDim.new(0, t.corner) }) end
        for _, a in ipairs(Theme.Accents) do
            if a:IsA("TextLabel") then tween(a, 0.25, { TextColor3 = t.accent })
            else tween(a, 0.25, { BackgroundColor3 = t.accent }) end
        end
        bdot.BackgroundColor3 = t.accent; dot.BackgroundColor3 = t.accent; logo.TextColor3 = t.accent
        for tid, d in pairs(tabBtns) do
            local isA = (tid == currentTab)
            tween(d.btn, 0.25, { BackgroundColor3 = isA and t.activeBg or t.accent, BackgroundTransparency = isA and t.activeT or 1 })
            tween(d.lbl, 0.25, { TextColor3 = isA and t.text or t.muted })
            tween(d.ico, 0.25, { TextColor3 = isA and t.accent or t.muted })
        end
        showToast("toast_theme", t.accent)
    end)
end
makeColor(gS3, "col_accent")

-- AIM CIRCLE
local aimCircleGui = mk("ScreenGui", { Name="sAs_pop_AimCircle", ResetOnSpawn=false, DisplayOrder=900, IgnoreGuiInset=true }, PARENT)
local aimC = mk("Frame", { AnchorPoint=Vector2.new(0.5,0.5), Position=UDim2.new(0.5,0,0.5,0), Size=UDim2.new(0, Config.aim_fov*2, 0, Config.aim_fov*2), BackgroundTransparency=1, BorderSizePixel=0 }, aimCircleGui)
local aimS = mk("UIStroke", { Thickness=2, Transparency=0.3, Color=Config.accent }, aimC)
corner(aimC, 999)
-- ESP + CHAMS + AIM
local espCache, chamsCache, monsters = {}, {}, {}
local function isAlive(m) local h = m:FindFirstChildOfClass("Humanoid"); return h and h.Health > 0 end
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
                    if p then table.insert(m, {M=o, P=p}) end
                elseif (o:IsA("Folder") or o:IsA("Model")) and o ~= LP.Character then scan(o) end
            end
        end
        scan(Workspace); monsters = m
    end
end)

local function makeESP(model, root)
    local gui = mk("BillboardGui", { AlwaysOnTop=true, StudsOffset=Vector3.new(0,2.6,0), Size=UDim2.new(0, 120*Config.esp_size/100, 0, 24*Config.esp_size/100), Adornee=root, Parent=PARENT }, nil)
    local hpBg = mk("Frame", { BackgroundColor3=Color3.fromRGB(30,30,30), BackgroundTransparency=0.25, BorderSizePixel=0, Size=UDim2.new(1,0,0,4) }, gui); corner(hpBg, 99)
    local hpFill = mk("Frame", { BackgroundColor3=Color3.fromRGB(0,255,120), BorderSizePixel=0, Size=UDim2.new(1,0,1,0) }, hpBg); corner(hpFill, 99)
    local nm = mk("TextLabel", { BackgroundTransparency=1, Size=UDim2.new(1,0,0,14), Position=UDim2.new(0,0,0,6), Font=FB, TextSize=11, TextColor3=Color3.fromRGB(245,247,250), TextStrokeTransparency=0.4 }, gui)
    local ds = mk("TextLabel", { BackgroundTransparency=1, Size=UDim2.new(1,0,0,12), Position=UDim2.new(0,0,0,20), Font=FM, TextSize=10, TextColor3=Color3.fromRGB(200,200,200) }, gui)
    espCache[model] = {gui=gui, hpFill=hpFill, hpBg=hpBg, name=nm, dist=ds}
end

local function removeESP(model) local d = espCache[model]; if d then d.gui:Destroy(); espCache[model]=nil end end

task.spawn(function()
    while task.wait(0.2) do
        local lpR = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
        for m, d in pairs(espCache) do if not m.Parent then removeESP(m) end end
        if lpR then
            if Config.esp_players then
                for _, plr in ipairs(Players:GetPlayers()) do
                    if plr ~= LP and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                        local root = plr.Character.HumanoidRootPart
                        local dist = (root.Position - lpR.Position).Magnitude
                        if dist <= 500 then
                            if not espCache[plr.Character] then makeESP(plr.Character, root) end
                            local d = espCache[plr.Character]
                            local h = plr.Character:FindFirstChildOfClass("Humanoid")
                            local hp = h and (h.Health / math.max(h.MaxHealth, 1)) or 0
                            d.name.Text = plr.Name
                            d.dist.Text = "["..math.floor(dist).."m]"
                            d.hpFill.Size = UDim2.new(math.clamp(hp,0,1),0,1,0)
                        else removeESP(plr.Character) end
                    end
                end
            else
                for m in pairs(espCache) do if Players:GetPlayerFromCharacter(m) then removeESP(m) end end
            end
            if Config.esp_monsters then
                for _, d in ipairs(monsters) do
                    if d.P and d.P.Parent then
                        local dist = (d.P.Position - lpR.Position).Magnitude
                        if dist <= 500 then
                            if not espCache[d.M] then makeESP(d.M, d.P) end
                            local e = espCache[d.M]
                            local h = d.M:FindFirstChildOfClass("Humanoid")
                            local hp = h and (h.Health / math.max(h.MaxHealth, 1)) or 0
                            e.name.Text = d.M.Name
                            e.dist.Text = "["..math.floor(dist).."m]"
                            e.hpFill.Size = UDim2.new(math.clamp(hp,0,1),0,1,0)
                        else removeESP(d.M) end
                    end
                end
            end
        end
    end
end)

local function makeChams(model)
    local hl = mk("Highlight", { Adornee=model, FillColor=Config.accent, OutlineColor=Config.accent, FillTransparency=0.5, OutlineTransparency=0, DepthMode=Enum.HighlightDepthMode.AlwaysOnTop, Parent=PARENT }, nil)
    chamsCache[model] = hl
end
local function removeChams(model) local hl = chamsCache[model]; if hl then hl:Destroy(); chamsCache[model]=nil end end

task.spawn(function()
    while task.wait(0.2) do
        if Config.chams then
            local lpR = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
            if Config.chams_players then
                for _, plr in ipairs(Players:GetPlayers()) do
                    if plr ~= LP and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                        local dist = (plr.Character.HumanoidRootPart.Position - (lpR and lpR.Position or Vector3.new())).Magnitude
                        if dist <= Config.chams_range then
                            if not chamsCache[plr.Character] then makeChams(plr.Character) end
                            chamsCache[plr.Character].FillColor = Config.accent
                            chamsCache[plr.Character].OutlineColor = Config.accent
                        else removeChams(plr.Character) end
                    end
                end
            end
            if Config.chams_monsters then
                for _, d in ipairs(monsters) do
                    if d.M and d.M.Parent then
                        local dist = (d.M:GetPivot().Position - (lpR and lpR.Position or Vector3.new())).Magnitude
                        if dist <= Config.chams_range then
                            if not chamsCache[d.M] then makeChams(d.M) end
                        else removeChams(d.M) end
                    end
                end
            end
        else
            for m in pairs(chamsCache) do removeChams(m) end
        end
    end
end)

local function findClosestTarget()
    local ctr = Vector2.new(Workspace.CurrentCamera.ViewportSize.X/2, Workspace.CurrentCamera.ViewportSize.Y/2)
    local best, bestD = nil, Config.aim_fov
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP and plr.Character then
            local head = plr.Character:FindFirstChild("Head")
            if head then
                local sp, on = Workspace.CurrentCamera:WorldToViewportPoint(head.Position)
                if on then
                    local md = (Vector2.new(sp.X, sp.Y) - ctr).Magnitude
                    if md < bestD then bestD = md; best = head end
                end
            end
        end
    end
    for _, d in ipairs(monsters) do
        if d.P and d.P.Parent then
            local sp, on = Workspace.CurrentCamera:WorldToViewportPoint(d.P.Position)
            if on then
                local md = (Vector2.new(sp.X, sp.Y) - ctr).Magnitude
                if md < bestD then bestD = md; best = d.P end
            end
        end
    end
    return best
end

RS.RenderStepped:Connect(function(dt)
    local cam = Workspace.CurrentCamera
    -- aim bot
    if Config.aim then
        local target = findClosestTarget()
        if target then
            local targetCF = CFrame.new(cam.CFrame.Position, target.Position)
            cam.CFrame = cam.CFrame:Lerp(targetCF, math.clamp(dt * (Config.aim_smooth / 5), 0, 1))
        end
    end
    -- aim circle
    aimCircleGui.Enabled = Config.aim_circle
    aimC.Size = UDim2.new(0, Config.aim_fov*2, 0, Config.aim_fov*2)
    aimS.Color = Config.accent
    -- speedhack / noclip
    local char = LP.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = Config.speedhack and Config.speed or 16 end
        if Config.noclip then
            for _, p in ipairs(char:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = false end end
        end
    end
    -- fullbright / nofog
    if Config.fullbright then
        Lighting.Ambient = Color3.fromRGB(255,255,255); Lighting.Brightness = 2
    else
        Lighting.Ambient = Color3.fromRGB(128,128,128); Lighting.Brightness = 1
    end
    if Config.fullbright then Lighting.FogStart = 0; Lighting.FogEnd = 100000 end
end)

-- HUD click → toggle menu
hud.MouseButton1Click:Connect(function()
    if main.Visible then
        tween(main, 0.22, { BackgroundTransparency = 1 })
        task.delay(0.24, function() main.Visible = false; main.BackgroundTransparency = THEMES[Config.theme].bgT end)
    else
        main.Visible = true
        main.BackgroundTransparency = 1
        tween(main, 0.25, { BackgroundTransparency = THEMES[Config.theme].bgT })
    end
end)
print("[sAs_pop] part 12: start")

-- ЛОКАЛИЗАЦИЯ НА ЛЕТУ
local function refreshLanguage()
    for _, obj in ipairs(PARENT:GetDescendants()) do
        local lk = obj:GetAttribute("LocKey")
        if lk then
            local txt = resolveLoc(lk)
            if obj:IsA("TextLabel") or obj:IsA("TextButton") then
                obj.Text = txt
            elseif obj:IsA("TextBox") then
                obj.PlaceholderText = txt
            end
        end
    end
    if pageTitle then
        local curKey = tabNames[currentTab] or "home_title"
        pageTitle:SetAttribute("LocKey", curKey)
        pageTitle.Text = resolveLoc(curKey)
    end
end

print("[sAs_pop] part 12: refreshLanguage defined")

-- Язык в настройках на лету
if langL and langL.MouseButton1Click then
    langL.MouseButton1Click:Connect(function()
        Config.language = "RU"
        refreshLanguage()
        showToast("toast_lang", Config.accent)
    end)
end
if langR and langR.MouseButton1Click then
    langR.MouseButton1Click:Connect(function()
        Config.language = "EN"
        refreshLanguage()
        showToast("toast_lang", Config.accent)
    end)
end

print("[sAs_pop] part 12: lang buttons connected")

-- Конфиги
local CONFIG_PREFIX = "sAs_"
local function saveCurrentConfig()
    if not hasFS then return end
    if not cfgIn or cfgIn.Text == "" then return end
    pcall(function()
        writefile(CONFIG_PREFIX..cfgIn.Text..".json", HttpService:JSONEncode({
            accent = Config.accent, theme = Config.theme, language = Config.language,
            esp_players = Config.esp_players, esp_monsters = Config.esp_monsters, esp_loot = Config.esp_loot, esp_sellers = Config.esp_sellers,
            chams = Config.chams, chams_players = Config.chams_players, chams_monsters = Config.chams_monsters, chams_range = Config.chams_range,
            aim = Config.aim, aim_circle = Config.aim_circle, aim_smooth = Config.aim_smooth, aim_fov = Config.aim_fov,
            speedhack = Config.speedhack, speed = Config.speed, noclip = Config.noclip,
            fullbright = Config.fullbright, esp_size = Config.esp_size,
        }))
    end)
    showToast("toast_saved", Config.accent)
end

if saveBtn and saveBtn.MouseButton1Click then
    saveBtn.MouseButton1Click:Connect(saveCurrentConfig)
end

if cfgRows then
    for name, cr in pairs(cfgRows) do
        if cr and cr.load and cr.load.MouseButton1Click then
            cr.load.MouseButton1Click:Connect(function()
                if not hasFS then return end
                pcall(function()
                    if isfile(CONFIG_PREFIX..name..".json") then
                        local d = HttpService:JSONDecode(readfile(CONFIG_PREFIX..name..".json"))
                        for k, v in pairs(d) do if Config[k] ~= nil then Config[k] = v end end
                        showToast("toast_loaded", Config.accent)
                    end
                end)
            end)
        end
        if cr and cr.del and cr.del.MouseButton1Click then
            cr.del.MouseButton1Click:Connect(function()
                if not hasFS then return end
                pcall(function()
                    if isfile(CONFIG_PREFIX..name..".json") then
                        writefile(CONFIG_PREFIX..name..".json", "")
                    end
                end)
                showToast("toast_deleted", Config.accent)
            end)
        end
    end
end

print("[sAs_pop] part 12: configs connected")

-- Экспорт / Импорт
if gC2 then
    for _, b in ipairs(gC2:GetChildren()) do
        if b:IsA("TextButton") then
            local lk = b:GetAttribute("LocKey")
            if lk == "io_export" then
                b.MouseButton1Click:Connect(function()
                    local data = {
                        accent = Config.accent, theme = Config.theme, language = Config.language,
                        esp_players = Config.esp_players, esp_monsters = Config.esp_monsters,
                        chams = Config.chams, chams_players = Config.chams_players, chams_monsters = Config.chams_monsters,
                        aim = Config.aim, aim_smooth = Config.aim_smooth, aim_fov = Config.aim_fov,
                        speedhack = Config.speedhack, speed = Config.speed, noclip = Config.noclip,
                    }
                    pcall(function() setclipboard(HttpService:JSONEncode(data)) end)
                    showToast("toast_exported", Config.accent)
                end)
            elseif lk == "io_import" then
                b.MouseButton1Click:Connect(function()
                    local ok, clip = pcall(function() return getclipboard() end)
                    if ok and clip and clip ~= "" then
                        pcall(function()
                            local d = HttpService:JSONDecode(clip)
                            for k, v in pairs(d) do if Config[k] ~= nil then Config[k] = v end end
                            refreshLanguage()
                        end)
                        showToast("toast_imported", Config.accent)
                    end
                end)
            end
        end
    end
end

print("[sAs_pop] part 12: IO connected")

-- Быстрые действия
if gH2 then
    for _, b in ipairs(gH2:GetChildren()) do
        if b:IsA("TextButton") then
            local lk = b:GetAttribute("LocKey")
            if lk == "q_panic" then
                b.MouseButton1Click:Connect(function()
                    for k, v in pairs(Config) do
                        if type(v) == "boolean" then Config[k] = false end
                    end
                    showToast("toast_reset", Config.accent)
                end)
            elseif lk == "q_save" then
                b.MouseButton1Click:Connect(function()
                    saveCurrentConfig()
                end)
            end
        end
    end
end

print("[sAs_pop] part 12: quick actions connected")

-- Стеклянные блики
if gS1 then
    for _, b in ipairs(gS1:GetChildren()) do
        if b:IsA("Frame") then
            local lbl = b:FindFirstChildWhichIsA("TextLabel")
            if lbl and lbl:GetAttribute("LocKey") == "look_glint" then
                local btn = b:FindFirstChildWhichIsA("TextButton")
                if btn then
                    btn.MouseButton1Click:Connect(function()
                        mainStroke.Transparency = Config.glass_glint and 0.86 or 1
                    end)
                end
            end
        end
    end
end

-- Waypoints
local waypointFolder = nil
local waypointsList = {
    { pos = Vector3.new(-731, 18, 679), text = "не шуми" },
    { pos = Vector3.new(-1134, 20, 462), text = "лестницы" },
    { pos = Vector3.new(-829, 10, -110), text = "главная база" }
}
local function updateWaypoints()
    if Config.waypoints and not waypointFolder then
        waypointFolder = mk("Folder", { Name = "sAs_Waypoints", Parent = Workspace }, nil)
        for _, wp in ipairs(waypointsList) do
            local m = mk("Part", { Shape=Enum.PartType.Ball, Size=Vector3.new(2,2,2), Position=wp.pos, Anchored=true, CanCollide=false, Material=Enum.Material.Neon, Color=Config.accent, Transparency=0 }, waypointFolder)
            local bb = mk("BillboardGui", { Size=UDim2.new(0,100,0,40), StudsOffset=Vector3.new(0,2.5,0), AlwaysOnTop=true }, m)
            mk("TextLabel", { Size=UDim2.new(1,0,1,0), BackgroundTransparency=1, Text=wp.text, TextColor3=Config.accent, Font=FB, TextSize=14 }, bb)
        end
    elseif not Config.waypoints and waypointFolder then
        waypointFolder:Destroy()
        waypointFolder = nil
    end
end
task.spawn(function() while task.wait(1) do updateWaypoints() end end)

print("[sAs_pop] part 12: waypoints started")

-- ЗАПУСК
local function startMenu()
    main.Visible = true
    main.BackgroundTransparency = 1
    tween(main, 0.3, { BackgroundTransparency = THEMES[Config.theme].bgT })
    switchTab("home")
end

local function showSplash()
    splashBg.Visible = true
    splashCard.Visible = true
    splashCard.BackgroundTransparency = 1
    splashCard.Position = UDim2.new(0.5, 0, 0.5, 40)
    refreshLanguage()
    tween(splashCard, 0.4, { BackgroundTransparency = 0.06, Position = UDim2.new(0.5, 0, 0.5, 0) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    local done = false
    local function finish()
        if done then return end
        done = true
        tween(splashCard, 0.3, { BackgroundTransparency = 1, Position = UDim2.new(0.5, 0, 0.5, -40) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        tween(splashBg, 0.3, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        task.delay(0.34, function()
            splashGui:Destroy()
            startMenu()
        end)
    end
    sEnter.MouseButton1Click:Connect(finish)
    task.delay(3.0, finish)
end

confirmBtn.MouseButton1Click:Connect(function()
    Config.language = selectedLang
    refreshLanguage()
    tween(langCard, 0.3, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
    tween(langStroke, 0.3, { Transparency = 1 })
    task.delay(0.32, function()
        langGui:Destroy()
        showSplash()
    end)
end)

print("[sAs_pop] part 12: confirmBtn connected")

refreshLanguage()
print("[sAs_pop] v3.1 loaded — lang screen should be visible")