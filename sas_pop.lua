-- ============================================================
-- sAs_pop PREMIUM v6.0 — PART 1: CORE
-- ============================================================
-- Этот модуль содержит:
--   * Сервисы Roblox
--   * Глобальную таблицу sAs
--   * Конфигурацию (Config)
--   * Локализацию (L / tr)
--   * Утилиты (mk, corner, stroke, gradient, tw, addBtnFx, makeDraggable)
--   * Создание корневых ScreenGui и главного окна
--   * Сайдбар с навигацией
--   * Топбар с поиском и кнопками закрытия/минимизации
--   * Плавное открытие/закрытие меню
-- ============================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local HttpService = game:GetService("HttpService")
local TweenService = game:GetService("TweenService")
local Stats = game:GetService("Stats")

local LP = Players.LocalPlayer
local CAM = Workspace.CurrentCamera

-- Глобальная таблица для шаринга между частями
sAs = sAs or {}
sAs.Services = {
    Players = Players,
    RunService = RunService,
    UserInputService = UserInputService,
    CoreGui = CoreGui,
    Lighting = Lighting,
    Workspace = Workspace,
    HttpService = HttpService,
    TweenService = TweenService,
    Stats = Stats,
    LP = LP,
    CAM = CAM,
}

-- Определяем родителя для GUI
local GUIPARENT = (function()
    local ok, cg = pcall(function() return CoreGui end)
    if ok and cg then return cg end
    return LP:WaitForChild("PlayerGui")
end)()
sAs.GUIPARENT = GUIPARENT

-- Удаляем старые версии
for _, g in ipairs(GUIPARENT:GetChildren()) do
    if g:IsA("ScreenGui") and g.Name:sub(1, 6) == "sAs_pop" then
        pcall(function() g:Destroy() end)
    end
end

sAs.hasFS = (typeof(writefile) == "function") and (typeof(readfile) == "function")
sAs.alive = true

-- ================= CONFIG =================
sAs.Config = {
    -- UI
    accent = Color3.fromRGB(239, 68, 68),
    accent2 = Color3.fromRGB(255, 140, 90),
    bg = Color3.fromRGB(13, 13, 19),
    theme = "glass",
    corner = 24,
    glass = 8,
    menu_scale = 100,
    language = "RU",
    hud_visible = true,

    -- ESP
    esp_players = true,
    esp_monsters = true,
    esp_loot = false,
    esp_sellers = false,
    esp_crates = false,
    esp_box = true,
    esp_bg = true,
    esp_glow = true,
    esp_health = true,
    esp_name = true,
    esp_dist = true,
    esp_hp_text = true,
    esp_skeleton = true,
    esp_tracers = true,
    tracer_pos = 1,
    tracer_thick = 1.4,
    skel_thick = 1.4,
    box_thick = 1.6,
    esp_size = 100,
    esp_max_dist = 1000,
    esp_team_check = false,
    waypoints = false,
    waypoint_radius = 170,

    -- Chams
    chams = true,
    chams_players = true,
    chams_monsters = false,
    chams_range = 500,
    chams_max = 28,
    chams_fill_trans = 55,
    chams_outline = true,
    chams_on_top = true,
    chams_health_color = false,

    -- World / Camera
    fullbright = false,
    light_brightness = 3,
    cam_fov = 90,

    -- Aim
    aim = false,
    aim_players = true,
    aim_monsters = false,
    aim_part = 1,
    aim_hold = false,
    aim_circle = true,
    aim_fov = 90,
    aim_smooth = 8,
    aim_max_dist = 500,
    aim_vis_check = false,
    aim_team_check = false,

    -- Misc
    speedhack = false,
    speed = 24,
    jumphack = false,
    jump_power = 80,
    inf_jump = false,
    noclip = false,
    fly = false,
    fly_speed = 60,
}

local Config = sAs.Config

-- ================= LOCALIZATION =================
sAs.L = {
    RU = {
        home="Главная", visuals="Визуал", aim="Аим", misc="Прочее", configs="Конфиги", settings="Настройки",
        search="Поиск функций...", profile="ПРОФИЛЬ", premium="Premium • активен", active="активно", fps="FPS", ping="ms",
        quick="БЫСТРЫЕ ДЕЙСТВИЯ", panic="⚠  Паник Кей — выгрузить всё", reset="↺  Сбросить всё", save="▣  Сохранить конфиг",
        esp_card="ESP • СУЩНОСТИ", esp_players="ESP игроки", esp_monsters="ESP монстры", esp_loot="ESP лут",
        esp_sellers="ESP продавцы", esp_crates="ESP ящики", esp_box="Рамка", esp_bg="Фон-плашка", esp_glow="Градиент-свечение",
        esp_health="Полоска HP", esp_name="Ник", esp_dist="Дистанция", esp_hp_text="Текст HP", esp_skeleton="Скелет (из игры)",
        esp_tracers="Трейсеры", tracer_pos="Позиция трейсера", tracer_thick="Толщина трейсера", skel_thick="Толщина скелета",
        box_thick="Толщина рамки", esp_size="Размер ESP", esp_max_dist="Макс. дистанция ESP", esp_team_check="Игнор тиммейтов",
        waypoints="Оффскрин стрелки (Waypoints)", waypoint_radius="Радиус стрелок",
        chams_card="CHAMS & ПОДСВЕТКА", chams_en="Включить Chams", chams_pl="Chams игроки", chams_mon="Chams монстры",
        chams_range="Дальность Chams", chams_max="Лимит целей Chams", chams_fill="Прозрачность заливки", chams_outline="Контур Chams",
        chams_ontop="Поверх всего (AlwaysOnTop)", chams_hp="Цвет по HP",
        world_card="МИР И КАМЕРА", fullbright="FullBright", light_bright="Яркость мира", cam_fov="FOV камеры",
        style_card="СТИЛЬ ВИЗУАЛОВ", style_acc="Акцент ESP / Chams",
        aim_card="АИМ", aim_en="Включить аим", aim_pl="Цели: игроки", aim_mon="Цели: монстры", aim_part="Часть тела",
        aim_hold="Режим удержания (Hold)", aim_circle="Круг FOV", aim_fov="FOV аима", aim_smooth="Плавность",
        aim_max_dist="Макс. дистанция аима", aim_vis="Проверка видимости", aim_team="Игнор тиммейтов",
        misc_card="ДВИЖЕНИЕ", speedhack="Спидхак", speed="Скорость", jumphack="Прыжок (JumpPower)", jump_power="Сила прыжка",
        inf_jump="Infinite Jump", noclip="NoClip", fly="Fly (полёт)", fly_speed="Скорость полёта",
        cfg_card="МЕНЕДЖЕР КОНФИГОВ", cfg_ph="Название конфига...", cfg_load="Загрузить", cfg_del="Удалить",
        cfg_create="+ Создать конфиг", io_card="ЭКСПОРТ / ИМПОРТ", io_exp="Экспорт в буфер", io_imp="Импорт из буфера",
        look_card="ВНЕШНИЙ ВИД И СТЕКЛО", look_glass="Прозрачность фона", look_corner="Скругление углов",
        look_scale="Масштаб меню", theme_card="ТЕМА И АКЦЕНТ", theme_lbl="ТЕМА ОФОРМЛЕНИЯ", accent_lbl="АКЦЕНТНЫЙ ЦВЕТ",
        ui_card="ИНТЕРФЕЙС", ui_hud="Показывать HUD", ui_lang="Язык",
        t_low="Низ экрана", t_center="Центр экрана", t_top="Верх экрана",
        p_head="Голова", p_torso="Торс", p_near="Ближайшая",
        th_glass="Glass", th_midnight="Midnight", th_crimson="Crimson", th_dark="Dark", th_light="Light",
        rus="Русский", eng="English",
    },
    EN = {
        home="Home", visuals="Visuals", aim="Aim", misc="Misc", configs="Configs", settings="Settings",
        search="Search features...", profile="PROFILE", premium="Premium • active", active="active", fps="FPS", ping="ms",
        quick="QUICK ACTIONS", panic="⚠  Panic Key — unload all", reset="↺  Reset all", save="▣  Save config",
        esp_card="ESP • ENTITIES", esp_players="ESP players", esp_monsters="ESP monsters", esp_loot="ESP loot",
        esp_sellers="ESP sellers", esp_crates="ESP crates", esp_box="Box", esp_bg="Box fill", esp_glow="Gradient glow",
        esp_health="HP bar", esp_name="Name", esp_dist="Distance", esp_hp_text="HP text", esp_skeleton="Skeleton (in-game)",
        esp_tracers="Tracers", tracer_pos="Tracer origin", tracer_thick="Tracer thickness", skel_thick="Skeleton thickness",
        box_thick="Box thickness", esp_size="ESP size", esp_max_dist="ESP max distance", esp_team_check="Ignore teammates",
        waypoints="Off-screen waypoints", waypoint_radius="Waypoint radius",
        chams_card="CHAMS & HIGHLIGHT", chams_en="Enable Chams", chams_pl="Chams players", chams_mon="Chams monsters",
        chams_range="Chams range", chams_max="Chams target limit", chams_fill="Fill transparency", chams_outline="Chams outline",
        chams_ontop="AlwaysOnTop", chams_hp="Health-based color",
        world_card="WORLD & CAMERA", fullbright="FullBright", light_bright="World brightness", cam_fov="Camera FOV",
        style_card="VISUAL STYLE", style_acc="ESP / Chams accent",
        aim_card="AIMBOT", aim_en="Enable aim", aim_pl="Target: players", aim_mon="Target: monsters", aim_part="Hit part",
        aim_hold="Hold mode", aim_circle="FOV circle", aim_fov="Aim FOV", aim_smooth="Smoothness",
        aim_max_dist="Aim max distance", aim_vis="Visibility check", aim_team="Ignore teammates",
        misc_card="MOVEMENT", speedhack="Speedhack", speed="Speed", jumphack="JumpPower override", jump_power="Jump power",
        inf_jump="Infinite Jump", noclip="NoClip", fly="Fly", fly_speed="Fly speed",
        cfg_card="CONFIG MANAGER", cfg_ph="Config name...", cfg_load="Load", cfg_del="Delete",
        cfg_create="+ Create config", io_card="EXPORT / IMPORT", io_exp="Export to clipboard", io_imp="Import from clipboard",
        look_card="APPEARANCE & GLASS", look_glass="Background opacity", look_corner="Corner radius",
        look_scale="Menu scale", theme_card="THEME & ACCENT", theme_lbl="THEME", accent_lbl="ACCENT COLOR",
        ui_card="INTERFACE", ui_hud="Show HUD", ui_lang="Language",
        t_low="Bottom", t_center="Center", t_top="Top",
        p_head="Head", p_torso="Torso", p_near="Nearest",
        th_glass="Glass", th_midnight="Midnight", th_crimson="Crimson", th_dark="Dark", th_light="Light",
        rus="Русский", eng="English",
    }
}

function sAs.tr(key)
    local t = sAs.L[Config.language] or sAs.L.RU
    return t[key] or key
end

sAs.langRefs = {}
function sAs.regText(obj, key)
    table.insert(sAs.langRefs, { obj = obj, key = key })
    return obj
end

-- ================= HELPERS =================
function sAs.mk(class, props, parent)
    local o = Instance.new(class)
    for k, v in pairs(props or {}) do o[k] = v end
    if parent then o.Parent = parent end
    return o
end

function sAs.corner(parent, r)
    return sAs.mk("UICorner", { CornerRadius = UDim.new(0, r or 14) }, parent)
end

function sAs.stroke(parent, color, trans, thick)
    return sAs.mk("UIStroke", {
        Color = color or Color3.fromRGB(255,255,255),
        Transparency = trans or 0.85,
        Thickness = thick or 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    }, parent)
end

function sAs.gradient(parent, c1, c2, rot)
    return sAs.mk("UIGradient", {
        Color = ColorSequence.new(c1, c2),
        Rotation = rot or 0
    }, parent)
end

function sAs.tw(obj, t, props, style, dir)
    if not obj or not obj.Parent then return nil end
    local ti = TweenInfo.new(t or 0.16, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out)
    local tween = TweenService:Create(obj, ti, props)
    tween:Play()
    return tween
end

function sAs.addBtnFx(btn)
    local sc = sAs.mk("UIScale", { Scale = 1 }, btn)
    btn.MouseEnter:Connect(function() sAs.tw(sc, 0.12, { Scale = 1.03 }) end)
    btn.MouseLeave:Connect(function() sAs.tw(sc, 0.12, { Scale = 1 }) end)
    btn.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            sAs.tw(sc, 0.07, { Scale = 0.95 })
        end
    end)
    btn.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            sAs.tw(sc, 0.12, { Scale = 1.03 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        end
    end)
    return sc
end

function sAs.makeDraggable(frame, handle)
    local dragging, dragStart, startPos
    handle.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local d = input.Position - dragStart
            frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

-- ================= ROOT GUI =================
sAs.gui = sAs.mk("ScreenGui", {
    Name = "sAs_pop_Menu",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 1500,
}, GUIPARENT)

sAs.visualGui = sAs.mk("ScreenGui", {
    Name = "sAs_pop_ESP",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 1000,
}, GUIPARENT)

local gui = sAs.gui
local visualGui = sAs.visualGui

-- Главное окно
sAs.main = sAs.mk("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.new(0, 780, 0, 470),
    BackgroundColor3 = Config.bg,
    BackgroundTransparency = Config.glass / 100,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    Visible = true,
}, gui)

local main = sAs.main
sAs.mainCorner = sAs.corner(main, Config.corner)
sAs.mainStroke = sAs.stroke(main, Color3.fromRGB(255,255,255), 0.82, 1.5)
sAs.mainGrad = sAs.gradient(sAs.mainStroke, Config.accent, Config.accent2, 45)
sAs.mainScale = sAs.mk("UIScale", { Scale = Config.menu_scale / 100 }, main)

-- ================= SIDEBAR =================
local sidebar = sAs.mk("Frame", {
    Size = UDim2.new(0, 150, 1, 0),
    BackgroundColor3 = Color3.fromRGB(17, 17, 26),
    BackgroundTransparency = 0.12,
    BorderSizePixel = 0,
}, main)
sAs.sidebar = sidebar
sAs.corner(sidebar, Config.corner)
sAs.stroke(sidebar, Color3.fromRGB(255,255,255), 0.92, 1)

local brand = sAs.mk("Frame", {
    Size = UDim2.new(1, -20, 0, 42),
    Position = UDim2.new(0, 10, 0, 10),
    BackgroundTransparency = 1,
}, sidebar)

local bdot = sAs.mk("Frame", {
    Size = UDim2.new(0, 22, 0, 22),
    Position = UDim2.new(0, 0, 0.5, -11),
    BackgroundColor3 = Config.accent,
    BorderSizePixel = 0,
}, brand)
sAs.bdot = bdot
sAs.corner(bdot, 7)
sAs.bdotGrad = sAs.gradient(bdot, Config.accent, Config.accent2, 45)

sAs.mk("TextLabel", {
    Size = UDim2.new(1,0,1,0),
    BackgroundTransparency = 1,
    Text = "S",
    Font = Enum.Font.GothamBold,
    TextSize = 11,
    TextColor3 = Color3.new(1,1,1),
}, bdot)

sAs.mk("TextLabel", {
    Size = UDim2.new(1, -28, 0, 14),
    Position = UDim2.new(0, 28, 0, 4),
    BackgroundTransparency = 1,
    Text = "sAs_pop",
    Font = Enum.Font.GothamBold,
    TextSize = 14,
    TextColor3 = Color3.fromRGB(245,247,252),
    TextXAlignment = Enum.TextXAlignment.Left,
}, brand)

sAs.mk("TextLabel", {
    Size = UDim2.new(1, -28, 0, 10),
    Position = UDim2.new(0, 28, 0, 20),
    BackgroundTransparency = 1,
    Text = "PREMIUM",
    Font = Enum.Font.GothamMedium,
    TextSize = 8,
    TextColor3 = Color3.fromRGB(140,146,165),
    TextXAlignment = Enum.TextXAlignment.Left,
}, brand)

sAs.navList = sAs.mk("Frame", {
    Size = UDim2.new(1, -20, 1, -70),
    Position = UDim2.new(0, 10, 0, 58),
    BackgroundTransparency = 1,
}, sidebar)

sAs.pageKeys = {"home","visuals","aim","misc","configs","settings"}
sAs.navIcons = {home="⌂", visuals="◉", aim="◎", misc="✦", configs="⚙", settings="⚙"}
sAs.pages = {}
sAs.navButtons = {}
sAs.currentPage = nil
sAs.pageTitleRef = nil

sAs.navHighlight = sAs.mk("Frame", {
    Size = UDim2.new(1, 0, 0, 34),
    Position = UDim2.new(0, 0, 0, 0),
    BackgroundColor3 = Config.accent,
    BackgroundTransparency = 0.15,
    BorderSizePixel = 0,
    ZIndex = 1,
}, sAs.navList)
sAs.corner(sAs.navHighlight, 10)
sAs.navHighlightGrad = sAs.gradient(sAs.navHighlight, Config.accent, Config.accent2, 0)

function sAs.selectPage(name)
    if not sAs.pages[name] then return end
    local old = sAs.currentPage
    sAs.currentPage = name
    if sAs.pageTitleRef then sAs.pageTitleRef.Text = sAs.tr(name) end

    local b = sAs.navButtons[name]
    if b then
        sAs.tw(sAs.navHighlight, 0.22, { Position = UDim2.new(0, 0, 0, b.Position.Y.Offset) }, Enum.EasingStyle.Quint)
    end

    for n, btn in pairs(sAs.navButtons) do
        local active = (n == name)
        sAs.tw(btn, 0.18, { TextColor3 = active and Color3.fromRGB(255,255,255) or Color3.fromRGB(160,168,190) })
    end

    if old and old ~= name and sAs.pages[old] then
        local op = sAs.pages[old]
        if op:IsA("CanvasGroup") then
            sAs.tw(op, 0.14, { GroupTransparency = 1, Position = UDim2.new(0.03, 0, 0, 0) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
            task.delay(0.14, function()
                if sAs.currentPage ~= old and sAs.alive then
                    op.Visible = false
                    op.Position = UDim2.new(0,0,0,0)
                    op.GroupTransparency = 0
                end
            end)
        else
            op.Visible = false
        end
    end

    local np = sAs.pages[name]
    if np then
        np.Visible = true
        if np:IsA("CanvasGroup") then
            np.Position = UDim2.new(0.03, 0, 0, 0)
            np.GroupTransparency = 1
            sAs.tw(np, 0.22, { GroupTransparency = 0, Position = UDim2.new(0,0,0,0) }, Enum.EasingStyle.Quint)
        end
    end
    if sAs.applySearch then sAs.applySearch() end
end

for i, key in ipairs(sAs.pageKeys) do
    local btn = sAs.mk("TextButton", {
        Size = UDim2.new(1, 0, 0, 34),
        Position = UDim2.new(0, 0, 0, (i-1)*38),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = "  " .. sAs.navIcons[key] .. "   " .. sAs.tr(key),
        TextColor3 = Color3.fromRGB(160,168,190),
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        AutoButtonColor = false,
        ZIndex = 2,
    }, sAs.navList)
    sAs.corner(btn, 10)
    sAs.addBtnFx(btn)
    btn.MouseButton1Click:Connect(function() sAs.selectPage(key) end)
    sAs.navButtons[key] = btn
    sAs.regText(btn, key)
    btn:SetAttribute("NavIcon", sAs.navIcons[key])
end

sAs.mk("TextLabel", {
    Size = UDim2.new(1, 0, 0, 16),
    Position = UDim2.new(0, 14, 1, -22),
    BackgroundTransparency = 1,
    Text = "v6.0 • flexible",
    TextColor3 = Color3.fromRGB(100,110,140),
    Font = Enum.Font.Gotham,
    TextSize = 9,
    TextXAlignment = Enum.TextXAlignment.Left,
    Parent = sidebar,
})

-- ================= TOPBAR =================
sAs.topbar = sAs.mk("Frame", {
    Size = UDim2.new(1, -150, 0, 48),
    Position = UDim2.new(0, 150, 0, 0),
    BackgroundTransparency = 1,
    ZIndex = 10,
}, main)

local dragArea = sAs.mk("Frame", {
    Size = UDim2.new(1, -330, 1, 0),
    Position = UDim2.new(0, 0, 0, 0),
    BackgroundTransparency = 1,
    Active = true,
}, sAs.topbar)
sAs.makeDraggable(main, dragArea)

sAs.pageTitleRef = sAs.mk("TextLabel", {
    Size = UDim2.new(0, 260, 1, 0),
    Position = UDim2.new(0, 20, 0, 0),
    BackgroundTransparency = 1,
    Text = sAs.tr("home"),
    TextColor3 = Color3.new(1,1,1),
    Font = Enum.Font.GothamBold,
    TextSize = 15,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 11,
}, dragArea)

sAs.mk("TextLabel", {
    Size = UDim2.new(0, 30, 1, 0),
    Position = UDim2.new(1, -34, 0, 0),
    BackgroundTransparency = 1,
    Text = "⋮⋮",
    TextColor3 = Color3.fromRGB(90,98,125),
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    TextXAlignment = Enum.TextXAlignment.Right,
    ZIndex = 12,
}, dragArea)

sAs.searchBox = sAs.mk("TextBox", {
    Size = UDim2.new(0, 190, 0, 30),
    Position = UDim2.new(1, -284, 0.5, -15),
    BackgroundColor3 = Color3.fromRGB(25, 25, 38),
    BackgroundTransparency = 0.2,
    BorderSizePixel = 0,
    Text = "",
    PlaceholderText = sAs.tr("search"),
    PlaceholderColor3 = Color3.fromRGB(110,120,150),
    TextColor3 = Color3.new(1,1,1),
    Font = Enum.Font.Gotham,
    TextSize = 12,
    ClearTextOnFocus = false,
    ZIndex = 11,
}, sAs.topbar)
sAs.corner(sAs.searchBox, 8)

-- Кнопки сверху
sAs.minBtn = sAs.mk("TextButton", {
    Size = UDim2.new(0, 30, 0, 30),
    Position = UDim2.new(1, -72, 0, 9),
    BackgroundColor3 = Color3.fromRGB(35, 35, 52),
    BackgroundTransparency = 0.15,
    Text = "—",
    TextColor3 = Color3.fromRGB(220,225,245),
    Font = Enum.Font.GothamBold,
    TextSize = 16,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    ZIndex = 30,
}, main)
sAs.corner(sAs.minBtn, 9)
sAs.stroke(sAs.minBtn, Color3.fromRGB(110,120,170), 0.8, 1)
sAs.addBtnFx(sAs.minBtn)

sAs.closeBtn = sAs.mk("TextButton", {
    Size = UDim2.new(0, 30, 0, 30),
    Position = UDim2.new(1, -36, 0, 9),
    BackgroundColor3 = Color3.fromRGB(120, 35, 45),
    BackgroundTransparency = 0.15,
    Text = "×",
    TextColor3 = Color3.fromRGB(255,225,230),
    Font = Enum.Font.GothamBold,
    TextSize = 19,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    ZIndex = 30,
}, main)
sAs.corner(sAs.closeBtn, 9)
sAs.stroke(sAs.closeBtn, Color3.fromRGB(255,100,110), 0.7, 1)
sAs.addBtnFx(sAs.closeBtn)

-- ================= OPEN / CLOSE =================
sAs.menuOpen = true
function sAs.setMenuOpen(open)
    sAs.menuOpen = open
    local base = Config.menu_scale / 100
    if open then
        main.Visible = true
        sAs.mainScale.Scale = base * 0.85
        main.BackgroundTransparency = 0.78
        sAs.tw(sAs.mainScale, 0.22, { Scale = base }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        sAs.tw(main, 0.22, { BackgroundTransparency = Config.glass / 100 })
    else
        sAs.tw(sAs.mainScale, 0.18, { Scale = base * 0.85 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        sAs.tw(main, 0.18, { BackgroundTransparency = 0.8 })
        task.delay(0.18, function()
            if not sAs.menuOpen and sAs.alive then main.Visible = false end
        end)
    end
end

sAs.minBtn.MouseButton1Click:Connect(function() sAs.setMenuOpen(false) end)
sAs.closeBtn.MouseButton1Click:Connect(function() sAs.setMenuOpen(false) end)

-- ================= CONTENT =================
sAs.content = sAs.mk("Frame", {
    Size = UDim2.new(1, -170, 1, -64),
    Position = UDim2.new(0, 160, 0, 54),
    BackgroundTransparency = 1,
    ClipsDescendants = true,
}, main)

sAs.searchEntries = {}
function sAs.registerSearch(row, text, card, page)
    table.insert(sAs.searchEntries, { row = row, text = string.lower(text), card = card, page = page })
end

print("[sAs_pop v6] PART 1 loaded")
-- ============================================================
-- sAs_pop PREMIUM v6.0 — PART 2: UI BUILDERS
-- ============================================================
-- Содержит:
--   * createPage (ScrollingFrame + CanvasGroup)
--   * updateCanvas
--   * makeCard
--   * makeToggle / makeSlider / makeCycle / makeButton
--   * UI registry (toggles, sliders, cycles)
--   * syncAllUI / refreshToggleVisual
--   * applyAccent / applyLanguage / applySearch
-- ============================================================

local Config = sAs.Config
local tr = sAs.tr
local mk = sAs.mk
local corner = sAs.corner
local stroke = sAs.stroke
local gradient = sAs.gradient
local tw = sAs.tw
local addBtnFx = sAs.addBtnFx

-- ================= PAGE CREATION =================
function sAs.createPage(name)
    local holder
    local ok, cg = pcall(function() return Instance.new("CanvasGroup") end)
    if ok and cg then
        holder = cg
        holder.BackgroundTransparency = 1
        holder.GroupTransparency = 1
    else
        holder = Instance.new("Frame")
        holder.BackgroundTransparency = 1
    end
    holder.Name = name
    holder.Size = UDim2.new(1, 0, 1, 0)
    holder.Position = UDim2.new(0, 0, 0, 0)
    holder.BorderSizePixel = 0
    holder.Visible = false
    holder.Parent = sAs.content

    local scroll = mk("ScrollingFrame", {
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = Config.accent,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
        ClipsDescendants = true,
    }, holder)

    sAs.pages[name] = holder
    sAs.pages[name]._scroll = scroll
    sAs.pages[name]._maxY = 0
    return scroll, holder
end

function sAs.updateCanvas(scroll, y)
    if y > scroll.CanvasSize.Y.Offset then
        scroll.CanvasSize = UDim2.new(0, 0, 0, y + 16)
    end
end

-- ================= CARD =================
function sAs.makeCard(scrollFrame, pageName, titleKey, x, y, w, h)
    local card = mk("Frame", {
        Size = UDim2.new(0, w, 0, h),
        Position = UDim2.new(0, x, 0, y),
        BackgroundColor3 = Color3.fromRGB(22, 22, 34),
        BackgroundTransparency = 0.25,
        BorderSizePixel = 0,
    }, scrollFrame)
    corner(card, 14)
    stroke(card, Color3.fromRGB(110,120,170), 0.86, 1)
    local lbl = mk("TextLabel", {
        Size = UDim2.new(1, -20, 0, 20),
        Position = UDim2.new(0, 12, 0, 6),
        BackgroundTransparency = 1,
        Text = "▎ " .. tr(titleKey),
        TextColor3 = Color3.fromRGB(190,198,225),
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, card)
    sAs.regText(lbl, titleKey)
    lbl:SetAttribute("Prefix", "▎ ")
    sAs.updateCanvas(scrollFrame, y + h)
    return card
end

-- ================= UI REGISTRY =================
sAs.UI = { toggles = {}, sliders = {}, cycles = {} }

function sAs.refreshToggleVisual(key)
    local entry = sAs.UI.toggles[key]
    if not entry then return end
    local enabled = Config[key] and true or false
    entry.track.BackgroundColor3 = enabled and Config.accent or Color3.fromRGB(45,45,70)
    entry.knob.Position = enabled and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
end

function sAs.syncAllUI()
    for key, _ in pairs(sAs.UI.toggles) do sAs.refreshToggleVisual(key) end
    for key, entry in pairs(sAs.UI.sliders) do
        entry.set(Config[key], false)
    end
    for key, entry in pairs(sAs.UI.cycles) do
        entry.refresh(false)
    end
end

-- ================= TOGGLE =================
function sAs.makeToggle(parent, pageName, labelKey, y, key, onChange)
    local row = mk("Frame", {
        Size = UDim2.new(1, -20, 0, 26),
        Position = UDim2.new(0, 10, 0, y),
        BackgroundTransparency = 1,
    }, parent)

    local lbl = mk("TextLabel", {
        Size = UDim2.new(1, -50, 1, 0),
        BackgroundTransparency = 1,
        Text = tr(labelKey),
        TextColor3 = Color3.fromRGB(205,212,232),
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row)
    sAs.regText(lbl, labelKey)

    local track = mk("Frame", {
        Size = UDim2.new(0, 38, 0, 20),
        Position = UDim2.new(1, -38, 0.5, -10),
        BackgroundColor3 = Color3.fromRGB(45, 45, 70),
        BorderSizePixel = 0,
    }, row)
    corner(track, 10)

    local knob = mk("Frame", {
        Size = UDim2.new(0, 16, 0, 16),
        Position = UDim2.new(0, 2, 0.5, -8),
        BackgroundColor3 = Color3.fromRGB(230,235,250),
        BorderSizePixel = 0,
    }, track)
    corner(knob, 8)

    sAs.UI.toggles[key] = { track = track, knob = knob, row = row }
    sAs.refreshToggleVisual(key)

    local btn = mk("TextButton", {
        Size = UDim2.new(1,0,1,0),
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
    }, row)

    btn.MouseButton1Click:Connect(function()
        Config[key] = not Config[key]
        local enabled = Config[key] and true or false
        tw(track, 0.16, { BackgroundColor3 = enabled and Config.accent or Color3.fromRGB(45,45,70) })
        tw(knob, 0.18, { Position = enabled and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        if onChange then onChange(enabled) end
    end)

    sAs.registerSearch(row, tr(labelKey), parent, pageName)
    return row
end

-- ================= SLIDER =================
function sAs.makeSlider(parent, pageName, labelKey, y, min, max, key, onChange, isFloat)
    local row = mk("Frame", {
        Size = UDim2.new(1, -20, 0, 38),
        Position = UDim2.new(0, 10, 0, y),
        BackgroundTransparency = 1,
    }, parent)

    local lbl = mk("TextLabel", {
        Size = UDim2.new(1, -50, 0, 18),
        BackgroundTransparency = 1,
        Text = tr(labelKey),
        TextColor3 = Color3.fromRGB(205,212,232),
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row)
    sAs.regText(lbl, labelKey)

    local valLabel = mk("TextLabel", {
        Size = UDim2.new(0, 50, 0, 18),
        Position = UDim2.new(1, -50, 0, 0),
        BackgroundTransparency = 1,
        Text = tostring(Config[key]),
        TextColor3 = Color3.fromRGB(170,180,220),
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Right,
    }, row)

    local track = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 4),
        Position = UDim2.new(0, 0, 0, 28),
        BackgroundColor3 = Color3.fromRGB(45, 45, 70),
        BorderSizePixel = 0,
    }, row)
    corner(track, 2)

    local fill = mk("Frame", {
        Size = UDim2.new((Config[key]-min)/(max-min), 0, 1, 0),
        BackgroundColor3 = Config.accent,
        BorderSizePixel = 0,
    }, track)
    corner(fill, 2)
    local fillGrad = gradient(fill, Config.accent, Config.accent2, 0)

    local knob = mk("Frame", {
        Size = UDim2.new(0, 12, 0, 12),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new((Config[key]-min)/(max-min), 0, 0.5, 0),
        BackgroundColor3 = Color3.new(1,1,1),
        BorderSizePixel = 0,
    }, track)
    corner(knob, 6)
    local knobScale = mk("UIScale", { Scale = 1 }, knob)

    local hit = mk("TextButton", {
        Size = UDim2.new(1, 20, 0, 28),
        Position = UDim2.new(0, -10, 0, 16),
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        ZIndex = 5,
    }, row)

    local function setValue(val, fire)
        if isFloat then
            Config[key] = math.floor(val * 100 + 0.5) / 100
        else
            Config[key] = math.floor(val + 0.5)
        end
        local cur = Config[key]
        valLabel.Text = isFloat and string.format("%.2f", cur) or tostring(cur)
        local rel = math.clamp((cur - min) / (max - min), 0, 1)
        fill.Size = UDim2.new(rel, 0, 1, 0)
        knob.Position = UDim2.new(rel, 0, 0.5, 0)
        if fire and onChange then onChange(cur) end
    end

    sAs.UI.sliders[key] = { row = row, set = setValue, fill = fill, fillGrad = fillGrad }
    setValue(Config[key], false)

    local dragging = false
    local function setFromX(x)
        local rel = math.clamp((x - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
        setValue(min + (max - min) * rel, true)
    end

    hit.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            tw(knobScale, 0.1, { Scale = 1.45 })
            setFromX(i.Position.X)
        end
    end)

    sAs.Services.UserInputService.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            setFromX(i.Position.X)
        end
    end)

    sAs.Services.UserInputService.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            if dragging then
                dragging = false
                tw(knobScale, 0.12, { Scale = 1 })
            end
        end
    end)

    sAs.registerSearch(row, tr(labelKey), parent, pageName)
    return row
end

-- ================= CYCLE =================
function sAs.makeCycle(parent, pageName, labelKey, y, key, options, onChange)
    local row = mk("Frame", {
        Size = UDim2.new(1, -20, 0, 28),
        Position = UDim2.new(0, 10, 0, y),
        BackgroundTransparency = 1,
    }, parent)

    local lbl = mk("TextLabel", {
        Size = UDim2.new(1, -100, 1, 0),
        BackgroundTransparency = 1,
        Text = tr(labelKey),
        TextColor3 = Color3.fromRGB(205,212,232),
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row)
    sAs.regText(lbl, labelKey)

    local btn = mk("TextButton", {
        Size = UDim2.new(0, 88, 0, 22),
        Position = UDim2.new(1, -88, 0.5, -11),
        BackgroundColor3 = Color3.fromRGB(35,35,52),
        BackgroundTransparency = 0.15,
        Text = "",
        TextColor3 = Color3.fromRGB(230,235,255),
        Font = Enum.Font.Gotham,
        TextSize = 10,
        BorderSizePixel = 0,
        AutoButtonColor = false,
    }, row)
    corner(btn, 7)
    stroke(btn, Color3.fromRGB(100,115,170), 0.8, 1)
    addBtnFx(btn)

    local function refresh(anim)
        local idx = Config[key] or 1
        local opt = options[idx] or options[1]
        btn.Text = tr(opt[1])
        if anim then
            tw(btn, 0.12, { BackgroundColor3 = Config.accent }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
            tw(btn, 0.2, { BackgroundColor3 = Color3.fromRGB(35,35,52) }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
        end
    end
    sAs.UI.cycles[key] = { refresh = refresh, btn = btn }
    refresh(false)

    btn.MouseButton1Click:Connect(function()
        local n = #options
        Config[key] = ((Config[key] or 1) % n) + 1
        refresh(true)
        if onChange then onChange(Config[key]) end
    end)

    sAs.registerSearch(row, tr(labelKey), parent, pageName)
    return row
end

-- ================= BUTTON =================
function sAs.makeButton(parent, textKey, x, y, w, h, cb, rawText)
    local b = mk("TextButton", {
        Size = UDim2.new(0, w, 0, h),
        Position = UDim2.new(0, x, 0, y),
        BackgroundColor3 = Color3.fromRGB(35, 35, 52),
        BackgroundTransparency = 0.15,
        Text = rawText or tr(textKey),
        TextColor3 = Color3.fromRGB(220,230,255),
        Font = Enum.Font.Gotham,
        TextSize = 12,
        BorderSizePixel = 0,
        AutoButtonColor = false,
    }, parent)
    corner(b, 10)
    stroke(b, Color3.fromRGB(100,115,170), 0.8, 1)
    addBtnFx(b)
    b.MouseButton1Click:Connect(cb or function() end)
    if not rawText and textKey then sAs.regText(b, textKey) end
    return b
end

-- ================= APPLY ACCENT =================
function sAs.applyAccent()
    local Config = sAs.Config
    sAs.mainGrad.Color = ColorSequence.new(Config.accent, Config.accent2)
    sAs.navHighlight.BackgroundColor3 = Config.accent
    sAs.navHighlightGrad.Color = ColorSequence.new(Config.accent, Config.accent2)
    sAs.bdot.BackgroundColor3 = Config.accent
    sAs.bdotGrad.Color = ColorSequence.new(Config.accent, Config.accent2)
    if sAs.floatStroke then
        sAs.floatStroke.Color = Config.accent
        sAs.floatStroke.Transparency = 0.6
    end
    if sAs.aimHoldBtn then
        sAs.aimHoldBtn.BackgroundColor3 = Config.accent
    end
    for key, _ in pairs(sAs.UI.toggles) do sAs.refreshToggleVisual(key) end
    for key, entry in pairs(sAs.UI.sliders) do
        if entry.fill then entry.fill.BackgroundColor3 = Config.accent end
        if entry.fillGrad then entry.fillGrad.Color = ColorSequence.new(Config.accent, Config.accent2) end
    end
    if sAs.fovFrame then
        local st = sAs.fovFrame:FindFirstChildOfClass("UIStroke")
        if st then st.Color = Config.accent end
    end
end

-- ================= APPLY LANGUAGE =================
function sAs.applyLanguage()
    for _, ref in ipairs(sAs.langRefs) do
        local o = ref.obj
        if o and o.Parent then
            local prefix = o:GetAttribute("Prefix") or ""
            o.Text = prefix .. tr(ref.key)
        end
    end
    sAs.searchBox.PlaceholderText = tr("search")
    if sAs.cfgInput then sAs.cfgInput.PlaceholderText = tr("cfg_ph") end
    for key, btn in pairs(sAs.navButtons) do
        local icon = btn:GetAttribute("NavIcon") or ""
        btn.Text = "  " .. icon .. "   " .. tr(key)
    end
    if sAs.pageTitleRef and sAs.currentPage then
        sAs.pageTitleRef.Text = tr(sAs.currentPage)
    end
end

-- ================= SEARCH FILTER =================
function sAs.applySearch()
    local q = string.lower(sAs.searchBox.Text or "")
    local cardHasMatch = {}
    for _, e in ipairs(sAs.searchEntries) do
        local match = (q == "") or (e.text:find(q, 1, true) ~= nil)
        e.row.Visible = match
        if match then cardHasMatch[e.card] = true end
    end
    for _, e in ipairs(sAs.searchEntries) do
        if e.card then
            e.card.Visible = (q == "") or (cardHasMatch[e.card] == true)
        end
    end
end

sAs.searchBox:GetPropertyChangedSignal("Text"):Connect(function()
    if sAs.applySearch then sAs.applySearch() end
end)

print("[sAs_pop v6] PART 2 loaded")
-- ============================================================
-- sAs_pop PREMIUM v6.0 — PART 3: PAGES HOME & VISUALS
-- ============================================================
-- Содержит:
--   * Страница «Главная»: профиль, статистика, быстрые действия
--   * Страница «Визуал»: ESP, Chams, World & Camera, Style
--   * Все тумблеры/слайдеры/циклы для визуалов
-- ============================================================

local Config = sAs.Config
local tr = sAs.tr
local mk = sAs.mk
local corner = sAs.corner
local stroke = sAs.stroke
local gradient = sAs.gradient
local tw = sAs.tw
local LP = sAs.Services.LP
local Lighting = sAs.Services.Lighting
local CAM = sAs.Services.CAM

-- forward
sAs.saveConfig = sAs.saveConfig or function() end
sAs.loadConfig = sAs.loadConfig or function() end
sAs.refreshCfgList = sAs.refreshCfgList or function() end

-- ================= ГЛАВНАЯ =================
local homeScroll, homeHolder = sAs.createPage("home")

local profileCard = sAs.makeCard(homeScroll, "home", "profile", 0, 0, 282, 170)

local avatar = mk("Frame", {
    Size = UDim2.new(0, 48, 0, 48),
    Position = UDim2.new(0, 14, 0, 38),
    BackgroundColor3 = Config.accent,
    BorderSizePixel = 0,
}, profileCard)
corner(avatar, 24)
gradient(avatar, Config.accent, Config.accent2, 45)

mk("TextLabel", {
    Size = UDim2.new(1,0,1,0),
    BackgroundTransparency = 1,
    Text = string.sub(LP.Name,1,1):upper(),
    TextColor3 = Color3.new(1,1,1),
    Font = Enum.Font.GothamBold,
    TextSize = 20,
}, avatar)

mk("TextLabel", {
    Size = UDim2.new(1, -80, 0, 20),
    Position = UDim2.new(0, 72, 0, 40),
    BackgroundTransparency = 1,
    Text = LP.DisplayName,
    TextColor3 = Color3.new(1,1,1),
    Font = Enum.Font.GothamBold,
    TextSize = 13,
    TextXAlignment = Enum.TextXAlignment.Left,
}, profileCard)

local premLbl = mk("TextLabel", {
    Size = UDim2.new(1, -80, 0, 16),
    Position = UDim2.new(0, 72, 0, 60),
    BackgroundTransparency = 1,
    Text = tr("premium"),
    TextColor3 = Color3.fromRGB(140,160,240),
    Font = Enum.Font.Gotham,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
}, profileCard)
sAs.regText(premLbl, "premium")

local statsBox = mk("Frame", {
    Size = UDim2.new(1, -28, 0, 56),
    Position = UDim2.new(0, 14, 0, 94),
    BackgroundColor3 = Color3.fromRGB(28, 28, 42),
    BackgroundTransparency = 0.3,
    BorderSizePixel = 0,
}, profileCard)
corner(statsBox, 10)

local activeCountLbl
local function statCol(x, val, lblKey, isDynamic)
    local v = mk("TextLabel", {
        Size = UDim2.new(0, 80, 0, 22),
        Position = UDim2.new(0, x, 0, 6),
        BackgroundTransparency = 1,
        Text = val,
        TextColor3 = Color3.new(1,1,1),
        Font = Enum.Font.GothamBold,
        TextSize = 14,
        Parent = statsBox,
    })
    local l = mk("TextLabel", {
        Size = UDim2.new(0, 80, 0, 14),
        Position = UDim2.new(0, x, 0, 30),
        BackgroundTransparency = 1,
        Text = tr(lblKey),
        TextColor3 = Color3.fromRGB(130,140,170),
        Font = Enum.Font.Gotham,
        TextSize = 9,
        Parent = statsBox,
    })
    sAs.regText(l, lblKey)
    if isDynamic then return v end
end

activeCountLbl = statCol(10, "0", "active", true)
sAs.activeCountLbl = activeCountLbl
local fpsStatLbl = statCol(95, "60", "fps", true)
sAs.fpsStatLbl = fpsStatLbl
local pingStatLbl = statCol(180, "0", "ping", true)
sAs.pingStatLbl = pingStatLbl

local quickCard = sAs.makeCard(homeScroll, "home", "quick", 295, 0, 282, 170)

sAs.makeButton(quickCard, "panic", 12, 36, 258, 32, function()
    sAs.alive = false
    pcall(function()
        Lighting.Brightness = 2
        Lighting.Ambient = Color3.fromRGB(70,70,70)
        Lighting.ClockTime = 14
    end)
    if LP.Character then
        local hum = LP.Character:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.WalkSpeed = 16
            hum.JumpPower = 50
            hum.UseJumpPower = false
        end
        for _, p in ipairs(LP.Character:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide = true end
        end
    end
    if sAs.Chams then
        for _, hl in pairs(sAs.Chams) do
            if hl then pcall(function() hl:Destroy() end) end
        end
    end
    if sAs.ESP then
        for model, v in pairs(sAs.ESP) do
            pcall(function() sAs.destroyVisual(v) end)
        end
    end
    pcall(function() sAs.visualGui:Destroy() end)
    pcall(function() sAs.gui:Destroy() end)
end)

sAs.makeButton(quickCard, "reset", 12, 76, 258, 32, function()
    Config.esp_players = false
    Config.esp_monsters = false
    Config.esp_loot = false
    Config.esp_sellers = false
    Config.esp_crates = false
    Config.esp_skeleton = false
    Config.esp_tracers = false
    Config.waypoints = false
    Config.chams = false
    Config.aim = false
    Config.speedhack = false
    Config.noclip = false
    Config.fly = false
    Config.fullbright = false
    Config.inf_jump = false
    Config.jumphack = false
    Lighting.Brightness = 2
    Lighting.Ambient = Color3.fromRGB(70,70,70)
    Lighting.ClockTime = 14
    if CAM then CAM.FieldOfView = 90 end
    sAs.syncAllUI()
end)

sAs.makeButton(quickCard, "save", 12, 116, 258, 32, function()
    if sAs.saveConfig then sAs.saveConfig("Default") end
end)

-- ================= ВИЗУАЛ =================
local visScroll, visHolder = sAs.createPage("visuals")

-- Карта ESP
local espCard = sAs.makeCard(visScroll, "visuals", "esp_card", 0, 0, 282, 550)

sAs.makeToggle(espCard, "visuals", "esp_players", 30, "esp_players")
sAs.makeToggle(espCard, "visuals", "esp_monsters", 56, "esp_monsters")
sAs.makeToggle(espCard, "visuals", "esp_loot", 82, "esp_loot")
sAs.makeToggle(espCard, "visuals", "esp_sellers", 108, "esp_sellers")
sAs.makeToggle(espCard, "visuals", "esp_crates", 134, "esp_crates")
sAs.makeToggle(espCard, "visuals", "esp_box", 160, "esp_box")
sAs.makeToggle(espCard, "visuals", "esp_bg", 186, "esp_bg")
sAs.makeToggle(espCard, "visuals", "esp_glow", 212, "esp_glow")
sAs.makeToggle(espCard, "visuals", "esp_health", 238, "esp_health")
sAs.makeToggle(espCard, "visuals", "esp_name", 264, "esp_name")
sAs.makeToggle(espCard, "visuals", "esp_dist", 290, "esp_dist")
sAs.makeToggle(espCard, "visuals", "esp_hp_text", 316, "esp_hp_text")
sAs.makeToggle(espCard, "visuals", "esp_skeleton", 342, "esp_skeleton")
sAs.makeToggle(espCard, "visuals", "esp_tracers", 368, "esp_tracers")
sAs.makeCycle(espCard, "visuals", "tracer_pos", 394, "tracer_pos", {
    {"t_low", 1}, {"t_center", 2}, {"t_top", 3}
})
sAs.makeToggle(espCard, "visuals", "waypoints", 422, "waypoints")
sAs.makeToggle(espCard, "visuals", "esp_team_check", 448, "esp_team_check")
sAs.makeSlider(espCard, "visuals", "esp_size", 476, 40, 200, "esp_size")
sAs.makeSlider(espCard, "visuals", "box_thick", 514, 1, 4, "box_thick", nil, true)

local espCard2 = sAs.makeCard(visScroll, "visuals", "esp_card", 0, 566, 282, 190)
sAs.makeSlider(espCard2, "visuals", "skel_thick", 30, 1, 4, "skel_thick", nil, true)
sAs.makeSlider(espCard2, "visuals", "tracer_thick", 68, 1, 4, "tracer_thick", nil, true)
sAs.makeSlider(espCard2, "visuals", "esp_max_dist", 106, 50, 2000, "esp_max_dist")
sAs.makeSlider(espCard2, "visuals", "waypoint_radius", 144, 80, 300, "waypoint_radius")

-- Chams
local chamsCard = sAs.makeCard(visScroll, "visuals", "chams_card", 295, 0, 282, 270)
sAs.makeToggle(chamsCard, "visuals", "chams_en", 30, "chams")
sAs.makeToggle(chamsCard, "visuals", "chams_pl", 56, "chams_players")
sAs.makeToggle(chamsCard, "visuals", "chams_mon", 82, "chams_monsters")
sAs.makeToggle(chamsCard, "visuals", "chams_outline", 108, "chams_outline")
sAs.makeToggle(chamsCard, "visuals", "chams_ontop", 134, "chams_on_top")
sAs.makeToggle(chamsCard, "visuals", "chams_hp", 160, "chams_health_color")
sAs.makeSlider(chamsCard, "visuals", "chams_range", 190, 50, 1500, "chams_range")
sAs.makeSlider(chamsCard, "visuals", "chams_max", 228, 5, 30, "chams_max")

-- World & Camera
local worldCard = sAs.makeCard(visScroll, "visuals", "world_card", 295, 282, 282, 160)
sAs.makeToggle(worldCard, "visuals", "fullbright", 30, "fullbright", function(v)
    if v then
        Lighting.Brightness = Config.light_brightness
        Lighting.ClockTime = 12
        Lighting.Ambient = Color3.fromRGB(150,150,150)
    else
        Lighting.Brightness = 2
        Lighting.ClockTime = 14
        Lighting.Ambient = Color3.fromRGB(70,70,70)
    end
end)
sAs.makeSlider(worldCard, "visuals", "light_bright", 60, 1, 10, "light_brightness", function(v)
    if Config.fullbright then Lighting.Brightness = v end
end)
sAs.makeSlider(worldCard, "visuals", "cam_fov", 98, 60, 120, "cam_fov", function(v)
    if CAM then CAM.FieldOfView = v end
end)

-- Chams fill transparency
local chamsCard2 = sAs.makeCard(visScroll, "visuals", "chams_card", 295, 454, 282, 74)
sAs.makeSlider(chamsCard2, "visuals", "chams_fill", 30, 0, 100, "chams_fill_trans")

-- Style card
local styleCard = sAs.makeCard(visScroll, "visuals", "style_card", 0, 768, 282, 68)
local previewRow = mk("Frame", {
    Size = UDim2.new(1, -20, 0, 30),
    Position = UDim2.new(0, 10, 0, 30),
    BackgroundTransparency = 1,
}, styleCard)

local function styleDot(x, c, c2)
    local b = mk("TextButton", {
        Size = UDim2.new(0, 24, 0, 24),
        Position = UDim2.new(0, x, 0.5, -12),
        BackgroundColor3 = c,
        Text = "",
        BorderSizePixel = 0,
        AutoButtonColor = false,
    }, previewRow)
    corner(b, 12)
    sAs.addBtnFx(b)
    b.MouseButton1Click:Connect(function()
        Config.accent = c
        Config.accent2 = c2
        sAs.applyAccent()
    end)
    return b
end

styleDot(0, Color3.fromRGB(239,68,68), Color3.fromRGB(255,140,90))
styleDot(30, Color3.fromRGB(130,120,255), Color3.fromRGB(90,150,255))
styleDot(60, Color3.fromRGB(80,220,160), Color3.fromRGB(120,255,200))
styleDot(90, Color3.fromRGB(255,190,70), Color3.fromRGB(255,110,70))

local styleLbl = mk("TextLabel", {
    Size = UDim2.new(0, 160, 1, 0),
    Position = UDim2.new(0, 122, 0, 0),
    BackgroundTransparency = 1,
    Text = tr("style_acc"),
    TextColor3 = Color3.fromRGB(160,170,200),
    Font = Enum.Font.Gotham,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
}, previewRow)
sAs.regText(styleLbl, "style_acc")

print("[sAs_pop v6] PART 3 loaded")
-- ============================================================
-- sAs_pop PREMIUM v6.0 — PART 4: PAGES AIM & MISC
-- ============================================================
-- Содержит:
--   * Страница «Аим»: все настройки аима
--   * Страница «Прочее»: движение, спидхак, jump, noclip, fly
-- ============================================================

local Config = sAs.Config
local tr = sAs.tr
local mk = sAs.mk
local LP = sAs.Services.LP

-- ================= АИМ =================
local aimScroll, aimHolder = sAs.createPage("aim")

local aimCard = sAs.makeCard(aimScroll, "aim", "aim_card", 0, 0, 282, 370)

sAs.makeToggle(aimCard, "aim", "aim_en", 30, "aim")
sAs.makeToggle(aimCard, "aim", "aim_pl", 56, "aim_players")
sAs.makeToggle(aimCard, "aim", "aim_mon", 82, "aim_monsters")
sAs.makeCycle(aimCard, "aim", "aim_part", 110, "aim_part", {
    {"p_head", 1}, {"p_torso", 2}, {"p_near", 3}
})
sAs.makeToggle(aimCard, "aim", "aim_hold", 138, "aim_hold")
sAs.makeToggle(aimCard, "aim", "aim_circle", 164, "aim_circle")
sAs.makeToggle(aimCard, "aim", "aim_vis", 190, "aim_vis_check")
sAs.makeToggle(aimCard, "aim", "aim_team", 216, "aim_team_check")
sAs.makeSlider(aimCard, "aim", "aim_fov", 246, 20, 300, "aim_fov")
sAs.makeSlider(aimCard, "aim", "aim_smooth", 284, 1, 30, "aim_smooth")
sAs.makeSlider(aimCard, "aim", "aim_max_dist", 322, 50, 1500, "aim_max_dist")

-- ================= ПРОЧЕЕ =================
local miscScroll, miscHolder = sAs.createPage("misc")

local moveCard = sAs.makeCard(miscScroll, "misc", "misc_card", 0, 0, 282, 330)

sAs.makeToggle(moveCard, "misc", "speedhack", 30, "speedhack")
sAs.makeSlider(moveCard, "misc", "speed", 62, 16, 300, "speed")

sAs.makeToggle(moveCard, "misc", "jumphack", 100, "jumphack", function(v)
    local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.UseJumpPower = v
        if v then hum.JumpPower = Config.jump_power end
    end
end)
sAs.makeSlider(moveCard, "misc", "jump_power", 132, 50, 500, "jump_power", function(v)
    local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum and Config.jumphack then hum.JumpPower = v end
end)

sAs.makeToggle(moveCard, "misc", "inf_jump", 170, "inf_jump")
sAs.makeToggle(moveCard, "misc", "noclip", 196, "noclip", function(v)
    if LP.Character then
        for _, p in ipairs(LP.Character:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide = not v end
        end
    end
end)

sAs.makeToggle(moveCard, "misc", "fly", 222, "fly")
sAs.makeSlider(moveCard, "misc", "fly_speed", 256, 10, 250, "fly_speed")

print("[sAs_pop v6] PART 4 loaded")
-- ============================================================
-- sAs_pop PREMIUM v6.0 — PART 5: PAGES CONFIGS & SETTINGS + HUD/FLOAT
-- ============================================================
-- Содержит:
--   * Страница «Конфиги»: менеджер, экспорт/импорт
--   * Страница «Настройки»: внешний вид, темы, акценты, язык
--   * HUD (FPS/пинг/актив)
--   * Плавающая кнопка
--   * Кнопки AIM Hold, Fly Up/Down
-- ============================================================

local Config = sAs.Config
local tr = sAs.tr
local mk = sAs.mk
local corner = sAs.corner
local stroke = sAs.stroke
local gradient = sAs.gradient
local tw = sAs.tw
local HttpService = sAs.Services.HttpService
local CAM = sAs.Services.CAM
local hasFS = sAs.hasFS

-- ================= КОНФИГИ =================
local cfgScroll, cfgHolder = sAs.createPage("configs")

local cfgCard = sAs.makeCard(cfgScroll, "configs", "cfg_card", 0, 0, 360, 320)

sAs.cfgInput = mk("TextBox", {
    Size = UDim2.new(1, -100, 0, 30),
    Position = UDim2.new(0, 12, 0, 34),
    BackgroundColor3 = Color3.fromRGB(28,28,42),
    BackgroundTransparency = 0.2,
    PlaceholderText = tr("cfg_ph"),
    Text = "",
    TextColor3 = Color3.new(1,1,1),
    Font = Enum.Font.Gotham,
    TextSize = 12,
    BorderSizePixel = 0,
    ClearTextOnFocus = false,
}, cfgCard)
corner(sAs.cfgInput, 8)

sAs.cfgs = {}
local cfgListHolder = mk("Frame", {
    Size = UDim2.new(1, -24, 0, 190),
    Position = UDim2.new(0, 12, 0, 74),
    BackgroundTransparency = 1,
}, cfgCard)

function sAs.saveConfig(name)
    if not name or name == "" then return end
    local data = {}
    for k, v in pairs(Config) do
        if type(v) ~= "function" then
            if typeof(v) == "Color3" then
                data[k] = { r = v.R, g = v.G, b = v.B, isColor = true }
            else
                data[k] = v
            end
        end
    end
    local ok, enc = pcall(function() return HttpService:JSONEncode(data) end)
    if ok then
        sAs.cfgs[name] = enc
        local ok2, all = pcall(function() return HttpService:JSONEncode(sAs.cfgs) end)
        if ok2 and hasFS then
            pcall(function() writefile("sAs_pop_configs.json", all) end)
        end
        sAs.refreshCfgList()
    end
end

function sAs.loadConfig(name)
    if not sAs.cfgs[name] then return end
    local ok, dec = pcall(function() return HttpService:JSONDecode(sAs.cfgs[name]) end)
    if ok and type(dec) == "table" then
        for k, v in pairs(dec) do
            if Config[k] ~= nil then
                if type(v) == "table" and v.isColor then
                    Config[k] = Color3.new(v.r, v.g, v.b)
                else
                    Config[k] = v
                end
            end
        end
        sAs.main.BackgroundColor3 = Config.bg
        sAs.main.BackgroundTransparency = Config.glass / 100
        sAs.mainCorner.CornerRadius = UDim.new(0, Config.corner)
        sAs.mainScale.Scale = Config.menu_scale / 100
        if CAM then CAM.FieldOfView = Config.cam_fov end
        sAs.applyAccent()
        sAs.syncAllUI()
    end
end

function sAs.refreshCfgList()
    for _, ch in ipairs(cfgListHolder:GetChildren()) do ch:Destroy() end
    local i = 0
    for name, _ in pairs(sAs.cfgs) do
        i += 1
        local row = mk("Frame", {
            Size = UDim2.new(1, 0, 0, 32),
            Position = UDim2.new(0, 0, 0, (i-1)*36),
            BackgroundColor3 = Color3.fromRGB(28,28,42),
            BackgroundTransparency = 0.35,
            BorderSizePixel = 0,
        }, cfgListHolder)
        corner(row, 8)
        mk("TextLabel", {
            Size = UDim2.new(0, 140, 1, 0),
            Position = UDim2.new(0, 8, 0, 0),
            BackgroundTransparency = 1,
            Text = name,
            TextColor3 = Color3.new(1,1,1),
            Font = Enum.Font.Gotham,
            TextSize = 12,
            TextXAlignment = Enum.TextXAlignment.Left,
        }, row)
        sAs.makeButton(row, "cfg_load", 160, 4, 76, 24, function() sAs.loadConfig(name) end)
        sAs.makeButton(row, "cfg_del", 242, 4, 72, 24, function()
            sAs.cfgs[name] = nil
            sAs.refreshCfgList()
        end)
    end
end

sAs.makeButton(cfgCard, "save", 268, 34, 80, 30, function()
    sAs.saveConfig(sAs.cfgInput.Text ~= "" and sAs.cfgInput.Text or ("Config_" .. os.time()))
end)

sAs.makeButton(cfgCard, "cfg_create", 12, 276, 160, 26, function()
    sAs.saveConfig("Config_" .. math.random(100,999))
end)

-- Экспорт/импорт
local expCard = sAs.makeCard(cfgScroll, "configs", "io_card", 375, 0, 205, 130)

sAs.makeButton(expCard, "io_exp", 12, 34, 180, 30, function()
    local data = {}
    for k, v in pairs(Config) do
        if type(v) ~= "function" then
            if typeof(v) == "Color3" then
                data[k] = { r = v.R, g = v.G, b = v.B, isColor = true }
            else
                data[k] = v
            end
        end
    end
    local ok, s = pcall(function() return HttpService:JSONEncode(data) end)
    if ok and setclipboard then pcall(function() setclipboard(s) end) end
end)

sAs.makeButton(expCard, "io_imp", 12, 70, 180, 30, function()
    if not getclipboard then return end
    local s = getclipboard()
    if not s or s == "" then return end
    local ok, dec = pcall(function() return HttpService:JSONDecode(s) end)
    if ok and type(dec) == "table" then
        for k, v in pairs(dec) do
            if Config[k] ~= nil then
                if type(v) == "table" and v.isColor then
                    Config[k] = Color3.new(v.r, v.g, v.b)
                else
                    Config[k] = v
                end
            end
        end
        sAs.syncAllUI()
        sAs.applyAccent()
        if CAM then CAM.FieldOfView = Config.cam_fov end
    end
end)

-- init configs
do
    if hasFS then
        pcall(function()
            if isfile("sAs_pop_configs.json") then
                sAs.cfgs = HttpService:JSONDecode(readfile("sAs_pop_configs.json")) or {}
            end
        end)
    end
    if not next(sAs.cfgs) then
        sAs.cfgs["Default"] = "{}"
        sAs.cfgs["PvP"] = "{}"
        sAs.cfgs["Farm"] = "{}"
    end
    sAs.refreshCfgList()
end

-- ================= НАСТРОЙКИ =================
local setScroll, setHolder = sAs.createPage("settings")

local lookCard = sAs.makeCard(setScroll, "settings", "look_card", 0, 0, 282, 200)

sAs.makeSlider(lookCard, "settings", "look_glass", 30, 0, 50, "glass", function(v)
    if sAs.menuOpen then sAs.main.BackgroundTransparency = v / 100 end
end)

sAs.makeSlider(lookCard, "settings", "look_corner", 68, 0, 30, "corner", function(v)
    sAs.mainCorner.CornerRadius = UDim.new(0, v)
end)

sAs.makeSlider(lookCard, "settings", "look_scale", 106, 70, 130, "menu_scale", function(v)
    local base = v / 100
    sAs.mainScale.Scale = sAs.menuOpen and base or base * 0.85
end)

sAs.makeToggle(lookCard, "settings", "ui_hud", 146, "hud_visible", function(v)
    if sAs.hudFrame then sAs.hudFrame.Visible = v end
end)

-- Тема и акцент
local themeCard = sAs.makeCard(setScroll, "settings", "theme_card", 295, 0, 282, 200)

local thLbl = mk("TextLabel", {
    Size = UDim2.new(0, 150, 0, 14),
    Position = UDim2.new(0, 12, 0, 30),
    BackgroundTransparency = 1,
    Text = tr("theme_lbl"),
    TextColor3 = Color3.fromRGB(150,160,190),
    Font = Enum.Font.Gotham,
    TextSize = 9,
}, themeCard)
sAs.regText(thLbl, "theme_lbl")

local themes = {
    {"th_glass", "glass", Color3.fromRGB(13,13,19)},
    {"th_midnight", "midnight", Color3.fromRGB(8,10,24)},
    {"th_crimson", "crimson", Color3.fromRGB(24,8,14)},
    {"th_dark", "dark", Color3.fromRGB(8,8,10)},
    {"th_light", "light", Color3.fromRGB(205,210,225)},
}

for i, th in ipairs(themes) do
    local b = sAs.makeButton(themeCard, th[1], 12 + ((i-1)%3)*86, 48 + math.floor((i-1)/3)*30, 80, 24, function()
        Config.theme = th[2]
        Config.bg = th[3]
        sAs.main.BackgroundColor3 = th[3]
    end)
    b.TextSize = 10
end

local accLbl = mk("TextLabel", {
    Size = UDim2.new(0, 150, 0, 14),
    Position = UDim2.new(0, 12, 0, 114),
    BackgroundTransparency = 1,
    Text = tr("accent_lbl"),
    TextColor3 = Color3.fromRGB(150,160,190),
    Font = Enum.Font.Gotham,
    TextSize = 9,
}, themeCard)
sAs.regText(accLbl, "accent_lbl")

local palette = {
    {Color3.fromRGB(239,68,68), Color3.fromRGB(255,140,90)},
    {Color3.fromRGB(255,130,80), Color3.fromRGB(255,200,100)},
    {Color3.fromRGB(130,120,255), Color3.fromRGB(90,150,255)},
    {Color3.fromRGB(90,130,255), Color3.fromRGB(80,210,255)},
    {Color3.fromRGB(90,220,140), Color3.fromRGB(150,255,190)},
    {Color3.fromRGB(255,90,180), Color3.fromRGB(255,150,210)},
    {Color3.fromRGB(255,190,70), Color3.fromRGB(255,110,70)},
    {Color3.fromRGB(160,160,180), Color3.fromRGB(220,220,240)},
}

for i, c in ipairs(palette) do
    local dot = mk("TextButton", {
        Size = UDim2.new(0, 22, 0, 22),
        Position = UDim2.new(0, 12 + ((i-1)%8)*26, 0, 138 + math.floor((i-1)/8)*28),
        BackgroundColor3 = c[1],
        Text = "",
        BorderSizePixel = 0,
        AutoButtonColor = false,
    }, themeCard)
    corner(dot, 11)
    sAs.addBtnFx(dot)
    dot.MouseButton1Click:Connect(function()
        Config.accent = c[1]
        Config.accent2 = c[2]
        sAs.applyAccent()
    end)
end

-- Язык
local langCard = sAs.makeCard(setScroll, "settings", "ui_card", 0, 214, 282, 110)

local langLbl = mk("TextLabel", {
    Size = UDim2.new(0, 150, 0, 14),
    Position = UDim2.new(0, 12, 0, 30),
    BackgroundTransparency = 1,
    Text = tr("ui_lang"),
    TextColor3 = Color3.fromRGB(150,160,190),
    Font = Enum.Font.Gotham,
    TextSize = 9,
}, langCard)
sAs.regText(langLbl, "ui_lang")

sAs.makeButton(langCard, "rus", 12, 50, 120, 28, function()
    Config.language = "RU"
    sAs.applyLanguage()
end)

sAs.makeButton(langCard, "eng", 144, 50, 120, 28, function()
    Config.language = "EN"
    sAs.applyLanguage()
end)

-- ================= HUD & FLOAT =================
sAs.hudFrame = mk("Frame", {
    Size = UDim2.new(0, 280, 0, 22),
    Position = UDim2.new(0.5, -140, 0, 6),
    BackgroundColor3 = Color3.fromRGB(13,13,19),
    BackgroundTransparency = 0.35,
    BorderSizePixel = 0,
    Visible = Config.hud_visible,
}, sAs.gui)
corner(sAs.hudFrame, 8)

sAs.hudText = mk("TextLabel", {
    Size = UDim2.new(1, -10, 1, 0),
    Position = UDim2.new(0, 5, 0, 0),
    BackgroundTransparency = 1,
    Text = "sAs_pop  |  60 FPS  |  0 ms",
    TextColor3 = Color3.fromRGB(185,200,255),
    Font = Enum.Font.Gotham,
    TextSize = 10,
}, sAs.hudFrame)

-- Плавающая кнопка
sAs.floatBtn = mk("TextButton", {
    Size = UDim2.new(0, 46, 0, 46),
    Position = UDim2.new(1, -66, 1, -66),
    BackgroundColor3 = Color3.fromRGB(20, 20, 32),
    BackgroundTransparency = 0.1,
    Text = "sAs",
    TextColor3 = Color3.fromRGB(240,240,255),
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    BorderSizePixel = 0,
    AutoButtonColor = false,
}, sAs.gui)
corner(sAs.floatBtn, 23)
sAs.floatStroke = stroke(sAs.floatBtn, Config.accent, 0.6, 1.5)
sAs.addBtnFx(sAs.floatBtn)
sAs.floatBtn.MouseButton1Click:Connect(function()
    sAs.setMenuOpen(not sAs.menuOpen)
end)

-- AIM Hold кнопка
sAs.aimHoldBtn = mk("TextButton", {
    Size = UDim2.new(0, 54, 0, 54),
    Position = UDim2.new(1, -74, 1, -130),
    BackgroundColor3 = Config.accent,
    BackgroundTransparency = 0.35,
    Text = "AIM",
    TextColor3 = Color3.new(1,1,1),
    Font = Enum.Font.GothamBold,
    TextSize = 11,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Visible = false,
}, sAs.gui)
corner(sAs.aimHoldBtn, 27)
stroke(sAs.aimHoldBtn, Config.accent, 0.3, 1.5)

sAs.aimHeld = false
sAs.aimHoldBtn.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        sAs.aimHeld = true
    end
end)
sAs.aimHoldBtn.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        sAs.aimHeld = false
    end
end)

-- Fly кнопки
sAs.flyUpBtn = mk("TextButton", {
    Size = UDim2.new(0, 40, 0, 40),
    Position = UDim2.new(1, -60, 1, -190),
    BackgroundColor3 = Color3.fromRGB(30,30,48),
    BackgroundTransparency = 0.25,
    Text = "▲",
    TextColor3 = Color3.new(1,1,1),
    Font = Enum.Font.GothamBold,
    TextSize = 16,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Visible = false,
}, sAs.gui)
corner(sAs.flyUpBtn, 20)

sAs.flyDownBtn = mk("TextButton", {
    Size = UDim2.new(0, 40, 0, 40),
    Position = UDim2.new(1, -110, 1, -190),
    BackgroundColor3 = Color3.fromRGB(30,30,48),
    BackgroundTransparency = 0.25,
    Text = "▼",
    TextColor3 = Color3.new(1,1,1),
    Font = Enum.Font.GothamBold,
    TextSize = 16,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Visible = false,
}, sAs.gui)
corner(sAs.flyDownBtn, 20)

sAs.flyUpHeld, sAs.flyDownHeld = false, false

sAs.flyUpBtn.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        sAs.flyUpHeld = true
    end
end)
sAs.flyUpBtn.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        sAs.flyUpHeld = false
    end
end)
sAs.flyDownBtn.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        sAs.flyDownHeld = true
    end
end)
sAs.flyDownBtn.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
        sAs.flyDownHeld = false
    end
end)

print("[sAs_pop v6] PART 5 loaded")
-- ============================================================
-- sAs_pop PREMIUM v6.0 — PART 6: VISUAL ENGINE
-- ============================================================
-- Содержит:
--   * FOV-круг
--   * Утилиты: isMob / isLoot / isSeller / isCrate / isSameTeam / getParts / getModelHealth / rayVisible
--   * Скелет: R15 / R6 / Motor6D
--   * createVisualObjects / destroyVisual / updateVisual / updateLine
--   * Scanner (GetDescendants)
--   * Chams с лимитером
--   * Aim target finder
--   * Main RenderStepped loop
-- ============================================================

local Config = sAs.Config
local mk = sAs.mk
local corner = sAs.corner
local stroke = sAs.stroke
local gradient = sAs.gradient
local tw = sAs.tw
local LP = sAs.Services.LP
local CAM = sAs.Services.CAM
local Workspace = sAs.Services.Workspace
local Players = sAs.Services.Players
local RunService = sAs.Services.RunService
local UserInputService = sAs.Services.UserInputService
local Stats = sAs.Services.Stats
local Lighting = sAs.Services.Lighting
local visualGui = sAs.visualGui

sAs.ESP = sAs.ESP or {}
sAs.Chams = sAs.Chams or {}
sAs.Monsters, sAs.Loot, sAs.Sellers, sAs.Crates = {}, {}, {}, {}
local ESP = sAs.ESP
local Chams = sAs.Chams
local restoredCanCollide = {}

-- ================= FOV CIRCLE =================
sAs.fovFrame = mk("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0, CAM.ViewportSize.X / 2, 0, CAM.ViewportSize.Y / 2),
    Size = UDim2.new(0, 0, 0, 0),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Visible = false,
    Parent = visualGui,
})
corner(sAs.fovFrame, 9999)
sAs.fovStroke = stroke(sAs.fovFrame, Config.accent, 0.25, 1.5)
local fovFrame = sAs.fovFrame
local fovStroke = sAs.fovStroke
local curFovRadius = Config.aim_fov

-- ================= PREDICATES =================
local function isAliveMob(m)
    local h = m:FindFirstChildOfClass("Humanoid")
    return not (h and h.Health <= 0)
end

local function isSameTeam(plr)
    local myTeam = LP.Team
    local pTeam = plr.Team
    if myTeam and pTeam and myTeam == pTeam then return true end
    return false
end

local function isMob(o)
    if not o or not o:IsA("Model") or o == LP.Character or Players:GetPlayerFromCharacter(o) then return false end
    local n = string.lower(o.Name)
    if o:FindFirstChildOfClass("Humanoid") then return true end
    if n:find("monster", 1, true) or n:find("zombie", 1, true) or n:find("bacteria", 1, true) or n:find("hound", 1, true) or n:find("enemy", 1, true) or n:find("boss", 1, true) or n:find("mob", 1, true) then
        return true
    end
    return false
end

local function isLoot(o)
    if not o or not o:IsA("BasePart") then return false end
    local n = string.lower(o.Name)
    return n:find("gold", 1, true) or n:find("item", 1, true) or n:find("key", 1, true) or n:find("coin", 1, true) or n:find("gem", 1, true) or n:find("drop", 1, true) or n:find("weapon", 1, true) or n:find("cash", 1, true)
end

local function isSeller(o)
    if not o or not o:IsA("Model") then return false end
    local n = string.lower(o.Name)
    return n:find("seller", 1, true) or n:find("shop", 1, true) or n:find("trader", 1, true) or n:find("vendor", 1, true) or n:find("merchant", 1, true) or n:find("npc", 1, true) or n:find("store", 1, true) or n:find("market", 1, true)
end

local function isCrate(o)
    if not o or not (o:IsA("Model") or o:IsA("BasePart")) then return false end
    local n = string.lower(o.Name)
    return n:find("crate", 1, true) or n:find("chest", 1, true) or n:find("safe", 1, true) or n:find("lootbox", 1, true) or n:find("barrel", 1, true) or n:find("case", 1, true)
end

local function getParts(model)
    if model:IsA("BasePart") then return model, model end
    local head = model:FindFirstChild("Head")
    local root = model:FindFirstChild("HumanoidRootPart")
        or model:FindFirstChild("UpperTorso")
        or model:FindFirstChild("Torso")
        or head
        or model:FindFirstChildOfClass("BasePart")
    if not head then head = root end
    return head, root
end

local function getModelHealth(model)
    local hum = model:FindFirstChildOfClass("Humanoid")
    if not hum then return nil, nil end
    return hum.Health, hum.MaxHealth
end

local function rayVisible(model)
    local ch = LP.Character
    if not ch then return false end
    local lpRoot = ch:FindFirstChild("HumanoidRootPart")
    if not lpRoot then return false end
    local targetPart
    if model:IsA("BasePart") then
        targetPart = model
    else
        targetPart = model:FindFirstChild("Head")
            or model:FindFirstChild("HumanoidRootPart")
            or model:FindFirstChildOfClass("BasePart")
    end
    if not targetPart then return false end
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = { ch, model }
    local hit = Workspace:Raycast(lpRoot.Position, targetPart.Position - lpRoot.Position, params)
    if not hit then return true end
    return hit.Instance.Transparency > 0.5
end

-- ================= SKELETON =================
local R15_PAIRS = {
    {"Head", "UpperTorso"}, {"UpperTorso", "LowerTorso"},
    {"UpperTorso", "LeftUpperArm"}, {"LeftUpperArm", "LeftLowerArm"}, {"LeftLowerArm", "LeftHand"},
    {"UpperTorso", "RightUpperArm"}, {"RightUpperArm", "RightLowerArm"}, {"RightLowerArm", "RightHand"},
    {"LowerTorso", "LeftUpperLeg"}, {"LeftUpperLeg", "LeftLowerLeg"}, {"LeftLowerLeg", "LeftFoot"},
    {"LowerTorso", "RightUpperLeg"}, {"RightUpperLeg", "RightLowerLeg"}, {"RightLowerLeg", "RightFoot"},
}
local boneCache = setmetatable({}, { __mode = "k" })

local function getBonePairs(model)
    local cached = boneCache[model]
    if cached then return cached end
    local list = {}
    local isR15 = model:FindFirstChild("UpperTorso") ~= nil
    if isR15 then
        for _, p in ipairs(R15_PAIRS) do
            local a, b = model:FindFirstChild(p[1]), model:FindFirstChild(p[2])
            if a and b and a:IsA("BasePart") and b:IsA("BasePart") then
                table.insert(list, { a, b })
            end
        end
    else
        local torso = model:FindFirstChild("Torso")
        if torso and torso:IsA("BasePart") then
            local head = model:FindFirstChild("Head")
            if head and head:IsA("BasePart") then table.insert(list, { torso, head }) end
            for _, nm in ipairs({"Left Arm", "Right Arm", "Left Leg", "Right Leg"}) do
                local p = model:FindFirstChild(nm)
                if p and p:IsA("BasePart") then table.insert(list, { torso, p }) end
            end
        end
    end
    if #list == 0 then
        for _, d in ipairs(model:GetDescendants()) do
            if d:IsA("Motor6D") then
                local p0, p1 = d.Part0, d.Part1
                if p0 and p1 and p0:IsA("BasePart") and p1:IsA("BasePart")
                    and p0:IsDescendantOf(model) and p1:IsDescendantOf(model) then
                    table.insert(list, { p0, p1 })
                    if #list >= 24 then break end
                end
            end
        end
    end
    boneCache[model] = list
    return list
end

-- ================= LINE / VISUAL OBJECTS =================
local function newLine(parent, color, thick)
    return mk("Frame", {
        BackgroundColor3 = color,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Visible = false,
        Parent = parent,
    })
end

local function updateLine(line, p1, p2, thick, color, visible)
    if not visible then line.Visible = false; return end
    local delta = p2 - p1
    local len = delta.Magnitude
    if len < 1 then line.Visible = false; return end
    local mid = (p1 + p2) / 2
    line.Size = UDim2.new(0, len, 0, thick or 1.5)
    line.Position = UDim2.new(0, mid.X, 0, mid.Y)
    line.Rotation = math.deg(math.atan2(delta.Y, delta.X))
    line.BackgroundColor3 = color
    line.Visible = true
end

local function createVisualObjects(color)
    local box = mk("Frame", {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Visible = false,
        Parent = visualGui,
    })
    corner(box, 3)

    local boxFill = mk("Frame", {
        Size = UDim2.new(1,0,1,0),
        BackgroundColor3 = color,
        BackgroundTransparency = 0.88,
        BorderSizePixel = 0,
        Visible = false,
        Parent = box,
    })
    corner(boxFill, 3)

    local boxStroke = stroke(box, color, 0.15, Config.box_thick)
    local boxGrad = gradient(boxStroke, color, Config.accent2, 45)

    local hpBg = mk("Frame", {
        Size = UDim2.new(0, 3, 1, 0),
        Position = UDim2.new(0, -7, 0, 0),
        BackgroundColor3 = Color3.fromRGB(20,20,30),
        BackgroundTransparency = 0.3,
        BorderSizePixel = 0,
        Visible = false,
        Parent = box,
    })
    corner(hpBg, 2)

    local hpFill = mk("Frame", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = Color3.fromRGB(80, 255, 140),
        BorderSizePixel = 0,
        Parent = hpBg,
    })
    corner(hpFill, 2)

    local tag = mk("TextLabel", {
        Size = UDim2.new(0, 260, 0, 28),
        BackgroundTransparency = 1,
        TextColor3 = color,
        Font = Enum.Font.GothamBold,
        TextSize = 12,
        TextStrokeTransparency = 0.2,
        TextStrokeColor3 = Color3.new(0,0,0),
        Visible = false,
        Parent = visualGui,
    })

    local tracer = newLine(visualGui, color, Config.tracer_thick)
    local bones = {}
    for i = 1, 24 do bones[i] = newLine(visualGui, color, Config.skel_thick) end

    local wp = mk("TextLabel", {
        Size = UDim2.new(0, 44, 0, 44),
        AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Color3.fromRGB(15,15,25),
        BackgroundTransparency = 0.25,
        Text = "➤",
        TextColor3 = color,
        Font = Enum.Font.GothamBold,
        TextSize = 22,
        BorderSizePixel = 0,
        Visible = false,
        Parent = visualGui,
    })
    corner(wp, 22)
    stroke(wp, color, 0.4, 1.2)

    local wpDist = mk("TextLabel", {
        Size = UDim2.new(0, 70, 0, 16),
        BackgroundTransparency = 1,
        Text = "",
        TextColor3 = color,
        Font = Enum.Font.GothamBold,
        TextSize = 10,
        TextStrokeTransparency = 0.3,
        Visible = false,
        Parent = visualGui,
    })

    return {
        box = box, fill = boxFill, stroke = boxStroke, grad = boxGrad,
        hpBg = hpBg, hpFill = hpFill, tag = tag, tracer = tracer,
        bones = bones, wp = wp, wpDist = wpDist,
    }
end

function sAs.destroyVisual(v)
    for _, obj in ipairs({ v.box, v.tag, v.tracer, v.wp, v.wpDist }) do
        if obj then pcall(function() obj:Destroy() end) end
    end
    for _, b in ipairs(v.bones) do
        if b then pcall(function() b:Destroy() end) end
    end
end

local function updateVisual(model, v, color, name, dist)
    if dist > Config.esp_max_dist then
        v.box.Visible = false; v.tag.Visible = false; v.tracer.Visible = false
        v.wp.Visible = false; v.wpDist.Visible = false
        for _, b in ipairs(v.bones) do b.Visible = false end
        return
    end

    local head, root = getParts(model)
    if not head or not root then
        v.box.Visible = false; v.tag.Visible = false; v.tracer.Visible = false
        v.wp.Visible = false; v.wpDist.Visible = false
        for _, b in ipairs(v.bones) do b.Visible = false end
        return
    end

    local hp, hon = CAM:WorldToViewportPoint(head.Position)
    local rp, ron = CAM:WorldToViewportPoint(root.Position)
    local vp = CAM.ViewportSize
    local onScreen = hon and ron and hp.Z > 0 and rp.Z > 0 and hp.X >= 0 and hp.X <= vp.X and hp.Y >= 0 and hp.Y <= vp.Y

    if not onScreen then
        v.box.Visible = false; v.tag.Visible = false; v.tracer.Visible = false
        for _, b in ipairs(v.bones) do b.Visible = false end
        if Config.waypoints then
            local rel = CAM.CFrame:PointToObjectSpace(head.Position)
            local dot = CAM.CFrame.LookVector:Dot(head.Position - CAM.CFrame.Position)
            local rx = rel.X
            local uy = -rel.Y
            if dot < 0 then
                if math.abs(rx) < 1e-3 and math.abs(uy) < 1e-3 then uy = 1 end
                uy = -math.abs(uy) - 0.05
            end
            local ang = math.atan2(uy, rx)
            local R = Config.waypoint_radius
            local px = vp.X / 2 + math.cos(ang) * R
            local py = vp.Y / 2 - math.sin(ang) * R
            v.wp.Position = UDim2.new(0, px, 0, py)
            v.wp.Rotation = -math.deg(ang) + 90
            v.wp.TextColor3 = color
            v.wp.Visible = true
            local st = v.wp:FindFirstChildOfClass("UIStroke")
            if st then st.Color = color end
            v.wpDist.Text = string.format("%dm", math.floor(dist))
            v.wpDist.Position = UDim2.new(0, px - 35, 0, py + 24)
            v.wpDist.TextColor3 = color
            v.wpDist.Visible = true
        else
            v.wp.Visible = false; v.wpDist.Visible = false
        end
        return
    end
    v.wp.Visible = false; v.wpDist.Visible = false

    local bx, by, w, h
    if head == root and model:IsA("BasePart") then
        local sz = 20 * (Config.esp_size / 100)
        w = sz; h = sz
        bx = hp.X - w / 2; by = hp.Y - h / 2
    else
        h = math.abs(hp.Y - rp.Y) * (Config.esp_size / 100)
        if h < 4 then h = 4 end
        w = h * 0.52
        bx = hp.X - w / 2
        by = hp.Y - h * 0.15
    end

    v.box.Size = UDim2.new(0, w, 0, h)
    v.box.Position = UDim2.new(0, bx, 0, by)
    v.box.Visible = Config.esp_box
    v.stroke.Thickness = Config.box_thick
    v.stroke.Color = color
    v.grad.Enabled = Config.esp_glow
    v.grad.Color = ColorSequence.new(color, Config.accent2)
    v.fill.BackgroundColor3 = color
    v.fill.Visible = Config.esp_bg

    local curHP, maxHP = getModelHealth(model)
    if Config.esp_health and curHP and maxHP and maxHP > 0 then
        local pct = math.clamp(curHP / maxHP, 0, 1)
        v.hpBg.Visible = true
        v.hpFill.Size = UDim2.new(1, 0, pct, 0)
        v.hpFill.Position = UDim2.new(0, 0, 1 - pct, 0)
        if pct > 0.6 then v.hpFill.BackgroundColor3 = Color3.fromRGB(80, 255, 140)
        elseif pct > 0.3 then v.hpFill.BackgroundColor3 = Color3.fromRGB(255, 210, 70)
        else v.hpFill.BackgroundColor3 = Color3.fromRGB(255, 70, 70) end
    else
        v.hpBg.Visible = false
    end

    local partsText = {}
    if Config.esp_name then table.insert(partsText, name) end
    if Config.esp_dist then table.insert(partsText, math.floor(dist) .. "m") end
    if Config.esp_hp_text and curHP and maxHP then table.insert(partsText, math.floor(curHP) .. " HP") end
    if #partsText > 0 then
        v.tag.Text = table.concat(partsText, "  •  ")
        v.tag.Position = UDim2.new(0, hp.X - 130, 0, by - 26)
        v.tag.TextColor3 = color
        v.tag.Visible = true
    else
        v.tag.Visible = false
    end

    if Config.esp_tracers then
        local origin
        if Config.tracer_pos == 1 then origin = Vector2.new(vp.X / 2, vp.Y)
        elseif Config.tracer_pos == 2 then origin = Vector2.new(vp.X / 2, vp.Y / 2)
        else origin = Vector2.new(vp.X / 2, 0) end
        local dest = Vector2.new(hp.X, hp.Y)
        updateLine(v.tracer, origin, dest, Config.tracer_thick, color, true)
    else
        v.tracer.Visible = false
    end

    if Config.esp_skeleton and not model:IsA("BasePart") then
        local pairsList = getBonePairs(model)
        local idx = 0
        for _, pair in ipairs(pairsList) do
            idx += 1
            local line = v.bones[idx]
            if line then
                local p1, p2 = pair[1], pair[2]
                local s1, on1 = CAM:WorldToViewportPoint(p1.Position)
                local s2, on2 = CAM:WorldToViewportPoint(p2.Position)
                if on1 and on2 and s1.Z > 0 and s2.Z > 0 then
                    updateLine(line, Vector2.new(s1.X, s1.Y), Vector2.new(s2.X, s2.Y), Config.skel_thick, color, true)
                else
                    line.Visible = false
                end
            end
        end
        for i = idx + 1, #v.bones do v.bones[i].Visible = false end
    else
        for _, b in ipairs(v.bones) do b.Visible = false end
    end
end

-- ================= SCANNER =================
task.spawn(function()
    while sAs.alive do
        task.wait(1.5)
        if not sAs.alive then break end
        local m, l, s, c = {}, {}, {}, {}
        local ok, desc = pcall(function() return Workspace:GetDescendants() end)
        if ok and desc then
            for _, o in ipairs(desc) do
                if o == LP.Character then
                    -- skip
                elseif o:IsA("Model") then
                    if isMob(o) then
                        if isAliveMob(o) then table.insert(m, o) end
                    elseif isSeller(o) then
                        table.insert(s, o)
                    elseif isCrate(o) then
                        table.insert(c, o)
                    end
                elseif o:IsA("BasePart") then
                    if isLoot(o) then table.insert(l, o)
                    elseif isCrate(o) then table.insert(c, o) end
                end
            end
        end
        sAs.Monsters, sAs.Loot, sAs.Sellers, sAs.Crates = m, l, s, c
    end
end)

-- ================= CHAMS =================
local function updateChams()
    if not Config.chams then
        for model, hl in pairs(Chams) do
            pcall(function() hl:Destroy() end)
            Chams[model] = nil
        end
        return
    end
    local candidates = {}
    local lpRoot = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if not lpRoot then return end

    if Config.chams_players then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LP and plr.Character then
                if not (Config.esp_team_check or Config.aim_team_check) or not isSameTeam(plr) then
                    local root = plr.Character:FindFirstChild("HumanoidRootPart") or plr.Character:FindFirstChild("Head")
                    if root then
                        local d = (root.Position - lpRoot.Position).Magnitude
                        if d <= Config.chams_range then
                            table.insert(candidates, { model = plr.Character, dist = d, isMonster = false })
                        end
                    end
                end
            end
        end
    end
    if Config.chams_monsters then
        for _, m in ipairs(sAs.Monsters) do
            if m and m.Parent and isAliveMob(m) then
                local root = m:FindFirstChild("HumanoidRootPart") or m:FindFirstChild("Head")
                if root then
                    local d = (root.Position - lpRoot.Position).Magnitude
                    if d <= Config.chams_range then
                        table.insert(candidates, { model = m, dist = d, isMonster = true })
                    end
                end
            end
        end
    end
    table.sort(candidates, function(a, b) return a.dist < b.dist end)

    local used = {}
    for i, cand in ipairs(candidates) do
        if i > Config.chams_max then break end
        local model = cand.model
        local vis = rayVisible(model)
        local clr
        if Config.chams_health_color and not cand.isMonster then
            local hp, maxhp = getModelHealth(model)
            local pct = (hp and maxhp and maxhp > 0) and (hp / maxhp) or 1
            if pct > 0.6 then clr = Color3.fromRGB(80, 255, 140)
            elseif pct > 0.3 then clr = Color3.fromRGB(255, 210, 70)
            else clr = Color3.fromRGB(255, 70, 70) end
        else
            clr = vis and Config.accent or Color3.fromRGB(255, 60, 60)
            if cand.isMonster then clr = vis and Color3.fromRGB(80, 255, 150) or Color3.fromRGB(255, 60, 60) end
        end

        local hl = Chams[model]
        if not hl then
            hl = Instance.new("Highlight")
            hl.Name = "sAs_Chams"
            hl.Adornee = model
            hl.Parent = visualGui
            hl.FillTransparency = 1 - Config.chams_fill_trans / 100
            hl.OutlineTransparency = Config.chams_outline and 0 or 1
            hl.DepthMode = Config.chams_on_top and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded
            Chams[model] = hl
        end
        hl.FillColor = clr
        hl.OutlineColor = clr
        hl.FillTransparency = 1 - Config.chams_fill_trans / 100
        hl.OutlineTransparency = Config.chams_outline and 0 or 1
        hl.DepthMode = Config.chams_on_top and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded
        used[model] = true
    end

    for model, hl in pairs(Chams) do
        if not used[model] or not model.Parent then
            pcall(function() hl:Destroy() end)
            Chams[model] = nil
        end
    end
end

-- ================= AIM =================
local function findAimTarget()
    local best, bestDist = nil, Config.aim_fov
    local vp = CAM.ViewportSize
    local center = Vector2.new(vp.X / 2, vp.Y / 2)
    local camPos = CAM.CFrame.Position

    local function checkModel(model, isMonster, ignoreTeam, plrObj)
        if ignoreTeam and plrObj and isSameTeam(plrObj) then return end
        local head, root = getParts(model)
        if not head or not root then return end
        local dist3 = (root.Position - camPos).Magnitude
        if dist3 > Config.aim_max_dist then return end
        if Config.aim_vis_check and not rayVisible(model) then return end

        local targetPart
        if Config.aim_part == 1 then targetPart = head
        elseif Config.aim_part == 2 then targetPart = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("UpperTorso") or model:FindFirstChild("Torso") or head
        else
            local spH = Vector2.new(CAM:WorldToViewportPoint(head.Position).X, CAM:WorldToViewportPoint(head.Position).Y)
            local spR = Vector2.new(CAM:WorldToViewportPoint(root.Position).X, CAM:WorldToViewportPoint(root.Position).Y)
            if (spH - center).Magnitude <= (spR - center).Magnitude then targetPart = head else targetPart = root end
        end
        if not targetPart then return end
        local sp, on = CAM:WorldToViewportPoint(targetPart.Position)
        if on and sp.Z > 0 then
            local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
            if d < bestDist then
                best = targetPart
                bestDist = d
            end
        end
    end

    if Config.aim_players then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LP and plr.Character then
                checkModel(plr.Character, false, Config.aim_team_check, plr)
            end
        end
    end
    if Config.aim_monsters then
        for _, m in ipairs(sAs.Monsters) do
            if m and m.Parent and isAliveMob(m) then
                checkModel(m, true, false, nil)
            end
        end
    end
    return best
end

-- ================= MAIN LOOP =================
local fpsAccum, fpsFrames = 0, 0
local lastPing = 0

UserInputService.JumpRequest:Connect(function()
    if not sAs.alive or not Config.inf_jump then return end
    local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
end)

RunService.RenderStepped:Connect(function(dt)
    if not sAs.alive then return end

    local vp = CAM.ViewportSize
    fpsAccum += dt
    fpsFrames += 1
    if fpsAccum >= 0.5 then
        local fps = math.floor(fpsFrames / fpsAccum)
        fpsAccum = 0; fpsFrames = 0
        pcall(function()
            local item = Stats.Network.ServerStatsItem["Data Ping"]
            if item then lastPing = math.floor(item:GetValue() or 0) end
        end)
        sAs.hudText.Text = string.format("sAs_pop  |  %d FPS  |  %d ms", fps, lastPing)
        if sAs.fpsStatLbl then sAs.fpsStatLbl.Text = tostring(fps) end
        if sAs.pingStatLbl then sAs.pingStatLbl.Text = lastPing > 0 and tostring(lastPing) or "0" end
    end

    if sAs.activeCountLbl then
        local cnt = 0
        for k, v in pairs(Config) do
            if type(v) == "boolean" and v and (k:find("esp") or k:find("chams") or k == "aim" or k == "speedhack" or k == "noclip" or k == "fly" or k == "fullbright" or k == "inf_jump" or k == "jumphack") then
                cnt += 1
            end
        end
        sAs.activeCountLbl.Text = tostring(cnt)
    end

    local targetRadius = Config.aim_circle and Config.aim_fov or 0
    curFovRadius = curFovRadius + (targetRadius - curFovRadius) * math.clamp(dt * 12, 0, 1)
    if Config.aim_circle and curFovRadius > 1 then
        fovFrame.Visible = true
        fovFrame.Position = UDim2.new(0, vp.X / 2, 0, vp.Y / 2)
        fovFrame.Size = UDim2.new(0, curFovRadius * 2, 0, curFovRadius * 2)
        fovStroke.Color = Config.accent
    else
        fovFrame.Visible = false
    end

    sAs.aimHoldBtn.Visible = Config.aim and Config.aim_hold
    sAs.flyUpBtn.Visible = Config.fly
    sAs.flyDownBtn.Visible = Config.fly

    if Config.aim and (not Config.aim_hold or sAs.aimHeld or UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)) then
        local target = findAimTarget()
        if target then
            local smooth = math.clamp(1 - Config.aim_smooth / 32, 0.02, 0.98)
            local camPos = CAM.CFrame.Position
            local dir = (target.Position - camPos)
            if dir.Magnitude > 0.1 then
                local goal = CFrame.new(camPos, camPos + dir.Unit)
                CAM.CFrame = CAM.CFrame:Lerp(goal, smooth)
            end
        end
    end

    local char = LP.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if hum then
            hum.WalkSpeed = Config.speedhack and Config.speed or 16
            if Config.jumphack then
                hum.UseJumpPower = true
                hum.JumpPower = Config.jump_power
            end
        end

        if Config.noclip then
            for _, p in ipairs(char:GetDescendants()) do
                if p:IsA("BasePart") and p.CanCollide then
                    p.CanCollide = false
                    restoredCanCollide[p] = true
                end
            end
        else
            for p, _ in pairs(restoredCanCollide) do
                if p and p.Parent then p.CanCollide = true end
                restoredCanCollide[p] = nil
            end
        end

        if Config.fly and hrp then
            hrp.Velocity = Vector3.new(0, 0, 0)
            local camCF = CAM.CFrame
            local move = Vector3.new(0, 0, 0)
            if hum then
                local md = hum.MoveDirection
                if md.Magnitude > 0.05 then
                    move += md * Config.fly_speed
                end
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.W) then move += camCF.LookVector * Config.fly_speed end
            if UserInputService:IsKeyDown(Enum.KeyCode.S) then move -= camCF.LookVector * Config.fly_speed end
            if UserInputService:IsKeyDown(Enum.KeyCode.A) then move -= camCF.RightVector * Config.fly_speed end
            if UserInputService:IsKeyDown(Enum.KeyCode.D) then move += camCF.RightVector * Config.fly_speed end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) or sAs.flyUpHeld then move += Vector3.new(0, Config.fly_speed, 0) end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or sAs.flyDownHeld then move -= Vector3.new(0, Config.fly_speed, 0) end
            hrp.Velocity = move
        end
    end

    local active = {}

    if Config.esp_players then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LP and plr.Character then
                if not Config.esp_team_check or not isSameTeam(plr) then
                    local model = plr.Character
                    local v = ESP[model]
                    if not v then v = createVisualObjects(Config.accent); ESP[model] = v end
                    local vis = rayVisible(model)
                    local clr = vis and Config.accent or Color3.fromRGB(255, 65, 65)
                    local root = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Head")
                    local dist = root and (root.Position - CAM.CFrame.Position).Magnitude or 0
                    updateVisual(model, v, clr, plr.Name, dist)
                    active[model] = true
                end
            end
        end
    end

    if Config.esp_monsters then
        for _, m in ipairs(sAs.Monsters) do
            if m and m.Parent and isAliveMob(m) then
                local v = ESP[m]
                if not v then v = createVisualObjects(Color3.fromRGB(80,255,150)); ESP[m] = v end
                local vis = rayVisible(m)
                local clr = vis and Color3.fromRGB(80,255,150) or Color3.fromRGB(255,65,65)
                local root = m:FindFirstChild("HumanoidRootPart") or m:FindFirstChild("Head")
                local dist = root and (root.Position - CAM.CFrame.Position).Magnitude or 0
                updateVisual(m, v, clr, m.Name, dist)
                active[m] = true
            end
        end
    end

    if Config.esp_loot then
        for _, o in ipairs(sAs.Loot) do
            if o and o.Parent then
                local v = ESP[o]
                if not v then v = createVisualObjects(Color3.fromRGB(255,220,80)); ESP[o] = v end
                local dist = (o.Position - CAM.CFrame.Position).Magnitude
                updateVisual(o, v, Color3.fromRGB(255,220,80), o.Name, dist)
                active[o] = true
            end
        end
    end

    if Config.esp_sellers then
        for _, o in ipairs(sAs.Sellers) do
            if o and o.Parent then
                local v = ESP[o]
                if not v then v = createVisualObjects(Config.accent); ESP[o] = v end
                local root = o:FindFirstChild("HumanoidRootPart") or o:FindFirstChild("Head") or o:FindFirstChildOfClass("BasePart")
                local dist = root and (root.Position - CAM.CFrame.Position).Magnitude or 0
                updateVisual(o, v, Config.accent, o.Name, dist)
                active[o] = true
            end
        end
    end

    if Config.esp_crates then
        for _, o in ipairs(sAs.Crates) do
            if o and o.Parent then
                local v = ESP[o]
                if not v then v = createVisualObjects(Color3.fromRGB(255,170,60)); ESP[o] = v end
                local root = o:IsA("BasePart") and o or o:FindFirstChildOfClass("BasePart")
                local dist = root and (root.Position - CAM.CFrame.Position).Magnitude or 0
                updateVisual(o, v, Color3.fromRGB(255,170,60), o.Name, dist)
                active[o] = true
            end
        end
    end

    for model, v in pairs(ESP) do
        if not active[model] or not model.Parent then
            sAs.destroyVisual(v)
            ESP[model] = nil
        end
    end

    updateChams()
end)

-- ================= INIT =================
sAs.selectPage("home")
if CAM then CAM.FieldOfView = Config.cam_fov end
sAs.mainScale.Scale = Config.menu_scale / 100
sAs.main.BackgroundTransparency = Config.glass / 100
sAs.applyAccent()
sAs.applyLanguage()

print("[sAs_pop v6] PART 6 loaded — ALL SYSTEMS GO")