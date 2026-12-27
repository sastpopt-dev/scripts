-- ============================================================
-- sAs_pop PREMIUM v6.5 — PART 1: CORE / CONFIG / ROOT / ANIM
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

local GUIPARENT = (function()
    local ok, cg = pcall(function() return CoreGui end)
    if ok and cg then return cg end
    return LP:WaitForChild("PlayerGui")
end)()

for _, g in ipairs(GUIPARENT:GetChildren()) do
    if g:IsA("ScreenGui") and string.sub(g.Name, 1, 6) == "sAs_pop" then
        pcall(function() g:Destroy() end)
    end
end

sAs = sAs or {}
sAs.alive = true
sAs.menuOpen = true
sAs.hasFS = (typeof(writefile) == "function") and (typeof(readfile) == "function")

sAs.S = {
    Players = Players, RunService = RunService, UIS = UserInputService,
    Lighting = Lighting, Workspace = Workspace, Http = HttpService,
    Tween = TweenService, Stats = Stats, LP = LP, CAM = CAM,
}

-- ================= ПОЛНЫЙ ГИБКИЙ КОНФИГ =================
sAs.C = {
    -- UI / Оформление
    accent = Color3.fromRGB(235, 68, 68),
    accent2 = Color3.fromRGB(255, 120, 75),
    bg = Color3.fromRGB(15, 15, 22),
    sidebar = Color3.fromRGB(18, 18, 27),
    card = Color3.fromRGB(22, 22, 33),
    text = Color3.fromRGB(225, 228, 242),
    sub = Color3.fromRGB(145, 150, 175),
    track = Color3.fromRGB(44, 46, 64),
    theme = "Crimson",
    language = "RU",
    menu_glass = 4,
    menu_scale = 100,
    corner_r = 18,
    hud_visible = true,
    anim_enabled = true,

    -- Главная / Движение
    speedhack = false,
    speed = 22,
    noclip = false,
    jumphack = false,
    jump_power = 80,
    inf_jump = false,
    fly = false,
    fly_speed = 60,

    -- Камера / Мир
    cam_fov = 90,
    fullbright = false,
    light_bright = 3,
    clock_time = 14,

    -- Визуал: ESP
    esp_players = true,
    esp_monsters = true,
    esp_loot = false,
    esp_sellers = false,
    esp_size = 100,
    esp_crates = false,
    esp_marks = false,
    esp_box = true,
    esp_fill = true,
    esp_glow = true,
    esp_health = true,
    esp_name = true,
    esp_dist = true,
    esp_hp_text = true,
    esp_skeleton = true,
    esp_tracers = true,
    tracer_pos = 1,          -- 1=низ, 2=центр, 3=верх
    tracer_thick = 1.4,
    skel_thick = 1.4,
    box_thick = 1.6,
    esp_max_dist = 1000,
    esp_team_check = false,
    waypoint_radius = 170,
    esp_vis_color = true,

    -- Визуал: Chams
    chams = true,
    chams_players = true,
    chams_monsters = false,
    chams_range = 500,
    chams_max = 28,
    chams_fill_trans = 55,
    chams_outline = true,
    chams_ontop = true,
    chams_hp_color = false,

    -- Аим (всегда по невидимым)
    aim = false,
    aim_players = true,
    aim_monsters = false,
    aim_part = 1,            -- 1=Head, 2=Torso, 3=Nearest, 4=Random
    aim_hold = false,
    aim_circle = true,
    aim_fov = 90,
    aim_smooth = 5,
    aim_max_dist = 600,
    aim_vis_check = false,   -- всегда false: бьёт невидимых
    aim_team_check = false,
    aim_fov_thick = 1.5,
}
local C = sAs.C

-- ================= ЛОКАЛИЗАЦИЯ =================
sAs.LOC = {
    RU = {
        home="Главная", visuals="Визуал", aim="Аим", misc="Прочее", configs="Конфиги", settings="Настройки",
        search="Поиск функций...", ver="v6 • Neverlose style",
        move="ДВИЖЕНИЕ", speedhack="Спидхак", noclip="NoClip", speed="Скорость",
        camera="КАМЕРА", fov="FOV", fullbright="FullBright",
        esp="ESP", esp_players="ESP игроки", esp_monsters="ESP монстры",
        esp_loot="ESP лут", esp_sellers="ESP продавцы", esp_size="Размер ESP",
        chams="CHAMS", chams_en="Включить Chams", chams_pl="Chams игроки",
        chams_mon="Chams монстры", chams_range="Дальность",
        aim_card="АИМ", aim_en="Включить аим", aim_circle="Круг аима",
        aim_smooth="Плавность", aim_fov="FOV",
        world="МИР", esp_boxes="ESP ящики", esp_marks="Метки",
        misc_card="ПРОЧЕЕ",
        cfg_card="МЕНЕДЖЕР КОНФИГОВ", cfg_ph="Название конфига...", cfg_save="Сохранить",
        cfg_saved="сохранён", cfg_load="Загрузить", cfg_del="Удалить", cfg_create="+ Создать конфиг",
        io_card="ЭКСПОРТ / ИМПОРТ", io_exp="Экспорт в буфер обмена", io_imp="Импорт из буфера",
        themes_card="ТЕМЫ ОФОРМЛЕНИЯ", accent_card="АКЦЕНТНЫЙ ЦВЕТ", lang_card="ЯЗЫК",
        rus="Русский", eng="English",

        -- Гибкие настройки (ниже скролла)
        flex_move="ГИБКИЕ НАСТРОЙКИ: ДВИЖЕНИЕ И МИР",
        jumphack="Прыжок (JumpPower)", jump_power="Сила прыжка", inf_jump="Infinite Jump",
        fly="Полёт (Fly)", fly_speed="Скорость полёта", light_bright="Яркость мира",
        flex_esp="ГИБКИЕ НАСТРОЙКИ: ESP И СКЕЛЕТ",
        esp_box="Рамка ESP", esp_fill="Фон-плашка", esp_glow="Градиент-свечение",
        esp_health="Полоска HP", esp_name="Показывать ник", esp_dist="Показывать дистанцию",
        esp_hp_text="Текст HP", esp_skeleton="Скелет (из игры)", esp_tracers="Трейсеры",
        tracer_pos="Позиция трейсера", tracer_thick="Толщина трейсера", skel_thick="Толщина скелета",
        box_thick="Толщина рамки", esp_max_dist="Макс. дистанция ESP", esp_team_check="Игнор тиммейтов",
        waypoint_radius="Радиус стрелок", esp_vis_color="Цвет по видимости",
        flex_chams="ГИБКИЕ НАСТРОЙКИ: CHAMS И АИМ",
        chams_outline="Контур Chams", chams_ontop="Поверх всего (AlwaysOnTop)",
        chams_hp_color="Цвет Chams по HP", chams_max="Лимит целей Chams",
        chams_fill_trans="Прозрачность заливки", aim_players="Цели: игроки",
        aim_monsters="Цели: монстры", aim_part="Часть тела", aim_hold="Режим удержания (Hold)",
        aim_max_dist="Макс. дистанция аима", aim_team_check="Игнор тиммейтов (аим)",
        aim_vis_check="Проверка стен (выкл = бьёт невидимых)",
        t_low="Низ экрана", t_center="Центр экрана", t_top="Верх экрана",
        p_head="Голова", p_torso="Торс", p_nearest="Ближайшая", p_random="Случайная",
        flex_ui="СТЕКЛО И ИНТЕРФЕЙС", menu_glass="Прозрачность окна",
        menu_scale="Масштаб меню", corner_r="Скругление углов",
        hud_visible="Показывать HUD", anim_enabled="Анимация появления",
        th_midnight="Midnight", th_emerald="Emerald", th_crimson="Crimson", th_ice="Ice",
    },
    EN = {
        home="Home", visuals="Visuals", aim="Aim", misc="Misc", configs="Configs", settings="Settings",
        search="Search features...", ver="v6 • Neverlose style",
        move="MOVEMENT", speedhack="Speedhack", noclip="NoClip", speed="Speed",
        camera="CAMERA", fov="FOV", fullbright="FullBright",
        esp="ESP", esp_players="ESP players", esp_monsters="ESP monsters",
        esp_loot="ESP loot", esp_sellers="ESP sellers", esp_size="ESP size",
        chams="CHAMS", chams_en="Enable Chams", chams_pl="Chams players",
        chams_mon="Chams monsters", chams_range="Range",
        aim_card="AIM", aim_en="Enable aim", aim_circle="Aim circle",
        aim_smooth="Smoothness", aim_fov="FOV",
        world="WORLD", esp_boxes="ESP crates", esp_marks="Waypoints",
        misc_card="MISC",
        cfg_card="CONFIG MANAGER", cfg_ph="Config name...", cfg_save="Save",
        cfg_saved="saved", cfg_load="Load", cfg_del="Delete", cfg_create="+ Create config",
        io_card="EXPORT / IMPORT", io_exp="Export to clipboard", io_imp="Import from clipboard",
        themes_card="THEMES", accent_card="ACCENT COLOR", lang_card="LANGUAGE",
        rus="Русский", eng="English",

        flex_move="FLEX SETTINGS: MOVEMENT & WORLD",
        jumphack="JumpPower override", jump_power="Jump power", inf_jump="Infinite Jump",
        fly="Fly", fly_speed="Fly speed", light_bright="World brightness",
        flex_esp="FLEX SETTINGS: ESP & SKELETON",
        esp_box="Box", esp_fill="Box fill", esp_glow="Gradient glow",
        esp_health="HP bar", esp_name="Show name", esp_dist="Show distance",
        esp_hp_text="HP text", esp_skeleton="Skeleton (in-game)", esp_tracers="Tracers",
        tracer_pos="Tracer origin", tracer_thick="Tracer thickness", skel_thick="Skeleton thickness",
        box_thick="Box thickness", esp_max_dist="ESP max distance", esp_team_check="Ignore teammates",
        waypoint_radius="Waypoint radius", esp_vis_color="Color by visibility",
        flex_chams="FLEX SETTINGS: CHAMS & AIM",
        chams_outline="Chams outline", chams_ontop="AlwaysOnTop",
        chams_hp_color="Chams color by HP", chams_max="Chams target limit",
        chams_fill_trans="Fill transparency", aim_players="Target: players",
        aim_monsters="Target: monsters", aim_part="Hit part", aim_hold="Hold mode",
        aim_max_dist="Aim max distance", aim_team_check="Ignore teammates (aim)",
        aim_vis_check="Wall check (off = hits invisible)",
        t_low="Bottom", t_center="Center", t_top="Top",
        p_head="Head", p_torso="Torso", p_nearest="Nearest", p_random="Random",
        flex_ui="GLASS & INTERFACE", menu_glass="Window transparency",
        menu_scale="Menu scale", corner_r="Corner radius",
        hud_visible="Show HUD", anim_enabled="Appear animation",
        th_midnight="Midnight", th_emerald="Emerald", th_crimson="Crimson", th_ice="Ice",
    }
}

function sAs.tr(k)
    local t = sAs.LOC[C.language] or sAs.LOC.RU
    return t[k] or k
end

sAs.langRefs = {}
function sAs.regText(obj, key, prefix)
    if prefix then obj:SetAttribute("Prefix", prefix) end
    table.insert(sAs.langRefs, { obj = obj, key = key })
    return obj
end

-- ================= УТИЛИТЫ =================
function sAs.mk(cls, props, parent)
    local o = Instance.new(cls)
    for k, v in pairs(props or {}) do o[k] = v end
    if parent then o.Parent = parent end
    return o
end

function sAs.corner(parent, r)
    return sAs.mk("UICorner", { CornerRadius = UDim.new(0, r or 12) }, parent)
end

function sAs.stroke(parent, color, trans, thick)
    return sAs.mk("UIStroke", {
        Color = color or Color3.fromRGB(255,255,255),
        Transparency = trans or 0.86,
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
    local ti = TweenInfo.new(t or 0.15, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out)
    local tw = TweenService:Create(obj, ti, props)
    tw:Play()
    return tw
end

function sAs.addBtnFx(btn)
    local sc = sAs.mk("UIScale", { Scale = 1 }, btn)
    btn.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            sAs.tw(sc, 0.06, { Scale = 0.95 })
        end
    end)
    btn.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            sAs.tw(sc, 0.12, { Scale = 1 }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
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
    Name = "sAs_pop_Menu", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 1500
}, GUIPARENT)

sAs.visualGui = sAs.mk("ScreenGui", {
    Name = "sAs_pop_ESP", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 1000
}, GUIPARENT)

sAs.main = sAs.mk("Frame", {
    Name = "Main",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.new(0, 760, 0, 460),
    BackgroundColor3 = C.bg,
    BackgroundTransparency = C.menu_glass / 100,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    Visible = true,
}, sAs.gui)

local main = sAs.main
sAs.mainCorner = sAs.corner(main, C.corner_r)
sAs.mainStroke = sAs.stroke(main, Color3.fromRGB(255,255,255), 0.88, 1.2)
sAs.mainGrad = sAs.gradient(sAs.mainStroke, C.accent, C.accent2, 45)
sAs.mainScale = sAs.mk("UIScale", { Scale = C.menu_scale / 100 }, main)

-- ================= SIDEBAR =================
local sidebar = sAs.mk("Frame", {
    Size = UDim2.new(0, 145, 1, 0),
    BackgroundColor3 = C.sidebar,
    BackgroundTransparency = 0.06,
    BorderSizePixel = 0,
}, main)
sAs.corner(sidebar, C.corner_r)
sAs.stroke(sidebar, Color3.fromRGB(255,255,255), 0.94, 1)

local brand = sAs.mk("Frame", {
    Size = UDim2.new(1, -16, 0, 40),
    Position = UDim2.new(0, 8, 0, 10),
    BackgroundTransparency = 1,
}, sidebar)

local bdot = sAs.mk("Frame", {
    Size = UDim2.new(0, 24, 0, 24),
    Position = UDim2.new(0, 0, 0.5, -12),
    BackgroundColor3 = C.accent,
    BorderSizePixel = 0,
}, brand)
sAs.bdot = bdot
sAs.corner(bdot, 7)
sAs.bdotGrad = sAs.gradient(bdot, C.accent, C.accent2, 45)
sAs.mk("TextLabel", {
    Size = UDim2.new(1,0,1,0), BackgroundTransparency = 1, Text = "S",
    Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = Color3.new(1,1,1)
}, bdot)

sAs.mk("TextLabel", {
    Size = UDim2.new(1, -30, 0, 14), Position = UDim2.new(0, 30, 0, 2),
    BackgroundTransparency = 1, Text = "sAs_pop",
    Font = Enum.Font.GothamBold, TextSize = 14, TextColor3 = Color3.fromRGB(245,247,252),
    TextXAlignment = Enum.TextXAlignment.Left
}, brand)
sAs.mk("TextLabel", {
    Size = UDim2.new(1, -30, 0, 10), Position = UDim2.new(0, 30, 0, 19),
    BackgroundTransparency = 1, Text = "PREMIUM",
    Font = Enum.Font.Gotham, TextSize = 7, TextColor3 = C.sub,
    TextXAlignment = Enum.TextXAlignment.Left
}, brand)

sAs.navList = sAs.mk("Frame", {
    Size = UDim2.new(1, -16, 1, -68),
    Position = UDim2.new(0, 8, 0, 54),
    BackgroundTransparency = 1,
}, sidebar)

sAs.pageKeys = {"home","visuals","aim","misc","configs","settings"}
sAs.navIcons = {home="⌂", visuals="✦", aim="◎", misc="✦", configs="▣", settings="⚙"}
sAs.pages = {}
sAs.navButtons = {}
sAs.currentPage = nil
sAs.pageTitleRef = nil

sAs.navHighlight = sAs.mk("Frame", {
    Size = UDim2.new(1, 0, 0, 34),
    Position = UDim2.new(0, 0, 0, 0),
    BackgroundColor3 = C.accent,
    BackgroundTransparency = 0.12,
    BorderSizePixel = 0,
    ZIndex = 1,
}, sAs.navList)
sAs.corner(sAs.navHighlight, 10)
sAs.navHighlightGrad = sAs.gradient(sAs.navHighlight, C.accent, C.accent2, 0)

for i, key in ipairs(sAs.pageKeys) do
    local btn = sAs.mk("TextButton", {
        Size = UDim2.new(1, 0, 0, 34),
        Position = UDim2.new(0, 0, 0, (i-1)*37),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = "   " .. sAs.tr(key),
        TextColor3 = C.sub,
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
        AutoButtonColor = false,
        ZIndex = 2,
    }, sAs.navList)
    sAs.corner(btn, 10)
    sAs.addBtnFx(btn)
    btn.MouseButton1Click:Connect(function()
        if sAs.selectPage then sAs.selectPage(key) end
    end)
    sAs.navButtons[key] = btn
    sAs.regText(btn, key, "   ")
    sAs.mk("TextLabel", {
        Size = UDim2.new(0, 20, 1, 0),
        Position = UDim2.new(0, 8, 0, 0),
        BackgroundTransparency = 1,
        Text = sAs.navIcons[key],
        TextColor3 = Color3.fromRGB(180,190,220),
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        ZIndex = 3,
    }, btn)
end

local verLbl = sAs.mk("TextLabel", {
    Size = UDim2.new(1, 0, 0, 16), Position = UDim2.new(0, 12, 1, -20),
    BackgroundTransparency = 1, Text = sAs.tr("ver"),
    TextColor3 = Color3.fromRGB(95,105,135), Font = Enum.Font.Gotham, TextSize = 9,
    TextXAlignment = Enum.TextXAlignment.Left, Parent = sidebar,
})
sAs.regText(verLbl, "ver")

-- ================= TOPBAR =================
sAs.topbar = sAs.mk("Frame", {
    Size = UDim2.new(1, -145, 0, 46),
    Position = UDim2.new(0, 145, 0, 0),
    BackgroundTransparency = 1,
    ZIndex = 10,
}, main)

local dragArea = sAs.mk("Frame", {
    Size = UDim2.new(1, -310, 1, 0),
    BackgroundTransparency = 1,
    Active = true,
}, sAs.topbar)
sAs.makeDraggable(main, dragArea)

sAs.pageTitleRef = sAs.mk("TextLabel", {
    Size = UDim2.new(0, 200, 1, 0),
    Position = UDim2.new(0, 16, 0, 0),
    BackgroundTransparency = 1,
    Text = sAs.tr("home"),
    TextColor3 = Color3.new(1,1,1),
    Font = Enum.Font.GothamBold,
    TextSize = 13,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 11,
}, dragArea)
sAs.regText(sAs.pageTitleRef, "home")

sAs.searchBox = sAs.mk("TextBox", {
    Size = UDim2.new(0, 175, 0, 28),
    Position = UDim2.new(1, -262, 0.5, -14),
    BackgroundColor3 = Color3.fromRGB(25, 25, 37),
    BackgroundTransparency = 0.15,
    BorderSizePixel = 0,
    Text = "",
    PlaceholderText = sAs.tr("search"),
    PlaceholderColor3 = Color3.fromRGB(105, 112, 138),
    TextColor3 = Color3.new(1,1,1),
    Font = Enum.Font.Gotham,
    TextSize = 11,
    ClearTextOnFocus = false,
    ZIndex = 11,
}, sAs.topbar)
sAs.corner(sAs.searchBox, 8)

-- Кнопки сверху (исправлены позиции и ZIndex)
sAs.minBtn = sAs.mk("TextButton", {
    Size = UDim2.new(0, 28, 0, 28),
    Position = UDim2.new(1, -64, 0.5, -14),
    BackgroundColor3 = Color3.fromRGB(30, 30, 44),
    BackgroundTransparency = 0.1,
    Text = "—",
    TextColor3 = Color3.fromRGB(210,215,240),
    Font = Enum.Font.GothamBold,
    TextSize = 14,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    ZIndex = 30,
}, main)
sAs.corner(sAs.minBtn, 8)
sAs.stroke(sAs.minBtn, Color3.fromRGB(90, 100, 155), 0.75, 1)
sAs.addBtnFx(sAs.minBtn)

sAs.closeBtn = sAs.mk("TextButton", {
    Size = UDim2.new(0, 28, 0, 28),
    Position = UDim2.new(1, -33, 0.5, -14),
    BackgroundColor3 = Color3.fromRGB(95, 28, 38),
    BackgroundTransparency = 0.1,
    Text = "×",
    TextColor3 = Color3.fromRGB(255,220,225),
    Font = Enum.Font.GothamBold,
    TextSize = 17,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    ZIndex = 30,
}, main)
sAs.corner(sAs.closeBtn, 8)
sAs.stroke(sAs.closeBtn, Color3.fromRGB(255,95,105), 0.6, 1)
sAs.addBtnFx(sAs.closeBtn)

-- ================= CONTENT =================
sAs.content = sAs.mk("Frame", {
    Size = UDim2.new(1, -162, 1, -56),
    Position = UDim2.new(0, 155, 0, 48),
    BackgroundTransparency = 1,
    ClipsDescendants = true,
}, main)

print("[sAs_pop] PART 1 OK")
-- ============================================================
-- sAs_pop PREMIUM v6.5 — PART 2: UI COMPONENTS / SEARCH / SYNC
-- ============================================================
local C = sAs.C
local tr = sAs.tr
local mk = sAs.mk
local corner = sAs.corner
local stroke = sAs.stroke
local gradient = sAs.gradient
local tw = sAs.tw

sAs.UI = { toggles = {}, sliders = {}, cycles = {}, buttons = {} }
sAs.searchEntries = {}

function sAs.registerSearch(row, text, card)
    table.insert(sAs.searchEntries, { row = row, text = string.lower(text), card = card })
end

-- Страница с невидимым скроллом: верх 1:1, ниже — гибкие настройки
function sAs.createPage(name)
    local page = mk("Frame", {
        Name = name,
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Visible = false,
    }, sAs.content)

    local scroll = mk("ScrollingFrame", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        CanvasSize = UDim2.new(0, 0, 0, 440),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 0,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ElasticBehavior = Enum.ElasticBehavior.WhenScrollable,
        ClipsDescendants = true,
    }, page)

    sAs.pages[name] = page
    sAs.pages[name]._scroll = scroll
    return page, scroll
end

-- Карточка 1:1
function sAs.makeCard(scroll, titleKey, x, y, w, h)
    local card = mk("Frame", {
        Size = UDim2.new(0, w, 0, h),
        Position = UDim2.new(0, x, 0, y),
        BackgroundColor3 = C.card,
        BackgroundTransparency = 0.14,
        BorderSizePixel = 0,
    }, scroll)
    corner(card, 12)
    local st = stroke(card, Color3.fromRGB(60, 63, 88), 0.55, 1)
    card:SetAttribute("StrokeRef", st)

    local lbl = mk("TextLabel", {
        Size = UDim2.new(1, -20, 0, 18),
        Position = UDim2.new(0, 10, 0, 6),
        BackgroundTransparency = 1,
        Text = "| " .. tr(titleKey),
        TextColor3 = Color3.fromRGB(175, 182, 210),
        Font = Enum.Font.GothamBold,
        TextSize = 9,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, card)
    sAs.regText(lbl, titleKey, "| ")
    return card
end

-- Тумблер
function sAs.makeToggle(parent, labelKey, y, key, dotColor, onChange)
    local row = mk("Frame", {
        Size = UDim2.new(1, -20, 0, 26),
        Position = UDim2.new(0, 10, 0, y),
        BackgroundTransparency = 1,
    }, parent)

    local lbl = mk("TextLabel", {
        Size = UDim2.new(1, -76, 1, 0),
        BackgroundTransparency = 1,
        Text = tr(labelKey),
        TextColor3 = Color3.fromRGB(205, 212, 232),
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row)
    sAs.regText(lbl, labelKey)

    local dot = nil
    if dotColor then
        dot = mk("Frame", {
            Size = UDim2.new(0, 10, 0, 10),
            Position = UDim2.new(1, -54, 0.5, -5),
            BackgroundColor3 = dotColor,
            BorderSizePixel = 0,
        }, row)
        corner(dot, 2.5)
    end

    local track = mk("Frame", {
        Size = UDim2.new(0, 36, 0, 18),
        Position = UDim2.new(1, -36, 0.5, -9),
        BackgroundColor3 = C.track,
        BorderSizePixel = 0,
    }, row)
    corner(track, 9)

    local knob = mk("Frame", {
        Size = UDim2.new(0, 14, 0, 14),
        Position = UDim2.new(0, 2, 0.5, -7),
        BackgroundColor3 = Color3.fromRGB(235, 238, 250),
        BorderSizePixel = 0,
    }, track)
    corner(knob, 7)

    sAs.UI.toggles[key] = { track = track, knob = knob, row = row, dot = dot }
    sAs.refreshToggle(key)

    local btn = mk("TextButton", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        ZIndex = 5,
    }, row)

    btn.MouseButton1Click:Connect(function()
        C[key] = not C[key]
        local on = C[key] and true or false
        tw(track, 0.14, { BackgroundColor3 = on and C.accent or C.track })
        tw(knob, 0.16, { Position = on and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7) },
            Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        sAs.refreshToggle(key)
        if onChange then onChange(on) end
    end)

    sAs.registerSearch(row, tr(labelKey), parent)
    return row
end

function sAs.refreshToggle(key)
    local e = sAs.UI.toggles[key]
    if not e then return end
    local on = C[key] and true or false
    e.track.BackgroundColor3 = on and C.accent or C.track
    e.knob.Position = on and UDim2.new(1, -16, 0.5, -7) or UDim2.new(0, 2, 0.5, -7)
    if e.dot then e.dot.BackgroundTransparency = on and 0 or 0.25 end
end

-- Слайдер с полноценным тач-хитбоксом
function sAs.makeSlider(parent, labelKey, y, min, max, key, onChange, isFloat)
    local row = mk("Frame", {
        Size = UDim2.new(1, -20, 0, 38),
        Position = UDim2.new(0, 10, 0, y),
        BackgroundTransparency = 1,
    }, parent)

    local lbl = mk("TextLabel", {
        Size = UDim2.new(1, -54, 0, 18),
        BackgroundTransparency = 1,
        Text = tr(labelKey),
        TextColor3 = Color3.fromRGB(205, 212, 232),
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row)
    sAs.regText(lbl, labelKey)

    local valLbl = mk("TextLabel", {
        Size = UDim2.new(0, 48, 0, 18),
        Position = UDim2.new(1, -48, 0, 0),
        BackgroundTransparency = 1,
        Text = tostring(C[key]),
        TextColor3 = C.accent,
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Right,
    }, row)

    local track = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 4),
        Position = UDim2.new(0, 0, 0, 28),
        BackgroundColor3 = C.track,
        BorderSizePixel = 0,
    }, row)
    corner(track, 2)

    local fill = mk("Frame", {
        Size = UDim2.new((C[key]-min)/(max-min), 0, 1, 0),
        BackgroundColor3 = C.accent,
        BorderSizePixel = 0,
    }, track)
    corner(fill, 2)
    local fillGrad = gradient(fill, C.accent, C.accent2, 0)

    local knob = mk("Frame", {
        Size = UDim2.new(0, 10, 0, 10),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new((C[key]-min)/(max-min), 0, 0.5, 0),
        BackgroundColor3 = C.accent,
        BorderSizePixel = 0,
    }, track)
    corner(knob, 5)
    local knobSc = mk("UIScale", { Scale = 1 }, knob)

    local hit = mk("TextButton", {
        Size = UDim2.new(1, 16, 0, 28),
        Position = UDim2.new(0, -8, 0, 16),
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        ZIndex = 6,
    }, row)

    local function setVal(v, fire)
        if isFloat then
            C[key] = math.floor(v * 100 + 0.5) / 100
        else
            C[key] = math.floor(v + 0.5)
        end
        local cur = C[key]
        valLbl.Text = isFloat and string.format("%.2f", cur) or tostring(cur)
        local rel = math.clamp((cur - min) / (max - min), 0, 1)
        fill.Size = UDim2.new(rel, 0, 1, 0)
        knob.Position = UDim2.new(rel, 0, 0.5, 0)
        if fire and onChange then onChange(cur) end
    end

    sAs.UI.sliders[key] = { row = row, set = setVal, fill = fill, fillGrad = fillGrad, valLbl = valLbl }
    setVal(C[key], false)

    local dragging = false
    local function fromX(x)
        local rel = math.clamp((x - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
        setVal(min + (max - min) * rel, true)
    end

    hit.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            tw(knobSc, 0.08, { Scale = 1.5 })
            fromX(i.Position.X)
        end
    end)
    sAs.S.UIS.InputChanged:Connect(function(i)
        if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
            fromX(i.Position.X)
        end
    end)
    sAs.S.UIS.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            if dragging then
                dragging = false
                tw(knobSc, 0.1, { Scale = 1 })
            end
        end
    end)

    sAs.registerSearch(row, tr(labelKey), parent)
    return row
end

-- Циклический переключатель для гибких настроек
function sAs.makeCycle(parent, labelKey, y, key, options, onChange)
    local row = mk("Frame", {
        Size = UDim2.new(1, -20, 0, 26),
        Position = UDim2.new(0, 10, 0, y),
        BackgroundTransparency = 1,
    }, parent)

    local lbl = mk("TextLabel", {
        Size = UDim2.new(1, -98, 1, 0),
        BackgroundTransparency = 1,
        Text = tr(labelKey),
        TextColor3 = Color3.fromRGB(205, 212, 232),
        Font = Enum.Font.Gotham,
        TextSize = 11,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row)
    sAs.regText(lbl, labelKey)

    local btn = mk("TextButton", {
        Size = UDim2.new(0, 86, 0, 22),
        Position = UDim2.new(1, -86, 0.5, -11),
        BackgroundColor3 = Color3.fromRGB(30, 32, 47),
        BackgroundTransparency = 0.1,
        Text = "",
        TextColor3 = Color3.fromRGB(230, 235, 255),
        Font = Enum.Font.Gotham,
        TextSize = 10,
        BorderSizePixel = 0,
        AutoButtonColor = false,
    }, row)
    corner(btn, 7)
    stroke(btn, Color3.fromRGB(85, 95, 145), 0.75, 1)
    sAs.addBtnFx(btn)

    local function refresh()
        local idx = C[key] or 1
        local opt = options[idx] or options[1]
        btn.Text = tr(opt[1])
    end
    sAs.UI.cycles[key] = { refresh = refresh, btn = btn }
    refresh()

    btn.MouseButton1Click:Connect(function()
        local n = #options
        C[key] = ((C[key] or 1) % n) + 1
        refresh()
        if onChange then onChange(C[key]) end
    end)

    sAs.registerSearch(row, tr(labelKey), parent)
    return row
end

-- Кнопка
function sAs.makeButton(parent, textKey, x, y, w, h, cb, rawText, accentBtn)
    local b = mk("TextButton", {
        Size = UDim2.new(0, w, 0, h),
        Position = UDim2.new(0, x, 0, y),
        BackgroundColor3 = accentBtn and C.accent or Color3.fromRGB(30, 32, 47),
        BackgroundTransparency = 0.1,
        Text = rawText or tr(textKey),
        TextColor3 = accentBtn and Color3.new(1,1,1) or Color3.fromRGB(215, 222, 245),
        Font = Enum.Font.Gotham,
        TextSize = 11,
        BorderSizePixel = 0,
        AutoButtonColor = false,
    }, parent)
    corner(b, 8)
    if not accentBtn then stroke(b, Color3.fromRGB(85, 95, 145), 0.75, 1) end
    sAs.addBtnFx(b)
    b.MouseButton1Click:Connect(cb or function() end)
    if not rawText and textKey then sAs.regText(b, textKey) end
    return b
end

-- Применение языка
function sAs.applyLanguage()
    for _, ref in ipairs(sAs.langRefs) do
        local o = ref.obj
        if o and o.Parent then
            local prefix = o:GetAttribute("Prefix") or ""
            o.Text = prefix .. tr(ref.key)
        end
    end
    if sAs.searchBox then sAs.searchBox.PlaceholderText = tr("search") end
    if sAs.cfgInput then sAs.cfgInput.PlaceholderText = tr("cfg_ph") end
    if sAs.pageTitleRef and sAs.currentPage then
        sAs.pageTitleRef.Text = tr(sAs.currentPage)
    end
    for k, e in pairs(sAs.UI.cycles) do e.refresh() end
end

-- Применение акцента ко всему
function sAs.applyAccent()
    sAs.mainGrad.Color = ColorSequence.new(C.accent, C.accent2)
    sAs.navHighlight.BackgroundColor3 = C.accent
    sAs.navHighlightGrad.Color = ColorSequence.new(C.accent, C.accent2)
    sAs.bdot.BackgroundColor3 = C.accent
    sAs.bdotGrad.Color = ColorSequence.new(C.accent, C.accent2)
    if sAs.floatStroke then sAs.floatStroke.Color = C.accent end
    if sAs.aimHoldBtn then sAs.aimHoldBtn.BackgroundColor3 = C.accent end
    if sAs.fovStroke then sAs.fovStroke.Color = C.accent end
    for k in pairs(sAs.UI.toggles) do sAs.refreshToggle(k) end
    for _, e in pairs(sAs.UI.sliders) do
        if e.fill then e.fill.BackgroundColor3 = C.accent end
        if e.fillGrad then e.fillGrad.Color = ColorSequence.new(C.accent, C.accent2) end
        if e.valLbl then e.valLbl.TextColor3 = C.accent end
    end
    if sAs.themeButtons then
        for name, btn in pairs(sAs.themeButtons) do
            local st = btn:FindFirstChildOfClass("UIStroke")
            if st then st.Color = (name == C.theme) and C.accent or Color3.fromRGB(85,95,145) end
        end
    end
end

-- Применение темы
function sAs.applyTheme()
    local bgColor = Color3.fromRGB(15, 15, 22)
    if C.theme == "Midnight" then bgColor = Color3.fromRGB(12, 14, 28)
    elseif C.theme == "Emerald" then bgColor = Color3.fromRGB(10, 22, 18)
    elseif C.theme == "Ice" then bgColor = Color3.fromRGB(12, 20, 30) end
    C.bg = bgColor
    sAs.main.BackgroundColor3 = bgColor
    sAs.main.BackgroundTransparency = C.menu_glass / 100
    sAs.applyAccent()
end

-- Синхронизация всех элементов после загрузки конфига
function sAs.syncAllUI()
    for k in pairs(sAs.UI.toggles) do sAs.refreshToggle(k) end
    for k, e in pairs(sAs.UI.sliders) do e.set(C[k], false) end
    for k, e in pairs(sAs.UI.cycles) do e.refresh() end
    sAs.applyTheme()
    sAs.applyLanguage()
end

-- Поиск
function sAs.applySearch()
    local q = string.lower(sAs.searchBox.Text or "")
    local cardHas = {}
    for _, e in ipairs(sAs.searchEntries) do
        local match = (q == "") or (e.text:find(q, 1, true) ~= nil)
        e.row.Visible = match
        if match then cardHas[e.card] = true end
    end
    for _, e in ipairs(sAs.searchEntries) do
        if e.card then e.card.Visible = (q == "") or (cardHas[e.card] == true) end
    end
end

sAs.searchBox:GetPropertyChangedSignal("Text"):Connect(function()
    sAs.applySearch()
end)

-- Переключение вкладок с плавным выездом
function sAs.selectPage(name)
    if not sAs.pages[name] then return end
    local old = sAs.currentPage
    sAs.currentPage = name
    if sAs.pageTitleRef then sAs.pageTitleRef.Text = tr(name) end

    local b = sAs.navButtons[name]
    if b then
        tw(sAs.navHighlight, 0.18, { Position = UDim2.new(0, 0, 0, b.Position.Y.Offset) }, Enum.EasingStyle.Quint)
    end
    for n, btn in pairs(sAs.navButtons) do
        local active = (n == name)
        tw(btn, 0.14, { TextColor3 = active and Color3.new(1,1,1) or C.sub })
    end

    if old and old ~= name and sAs.pages[old] then
        sAs.pages[old].Visible = false
    end
    local np = sAs.pages[name]
    if np then
        np.Visible = true
        np.Position = UDim2.new(0, 10, 0, 0)
        tw(np, 0.16, { Position = UDim2.new(0, 0, 0, 0) }, Enum.EasingStyle.Quint)
    end
    sAs.applySearch()
end

print("[sAs_pop] PART 2 OK")
-- ============================================================
-- sAs_pop PREMIUM v6.5 — PART 3: 6 TABS (1:1 + FLEX BELOW)
-- ============================================================
local C = sAs.C
local tr = sAs.tr
local mk = sAs.mk
local LP = sAs.S.LP
local Lighting = sAs.S.Lighting
local CAM = sAs.S.CAM

-- ================= 1. ГЛАВНАЯ =================
local pHome, sHome = sAs.createPage("home")

local moveCard = sAs.makeCard(sHome, "move", 0, 0, 282, 134)
sAs.makeToggle(moveCard, "speedhack", 28, "speedhack")
sAs.makeToggle(moveCard, "noclip", 54, "noclip", nil, function(v)
    if LP.Character then
        for _, p in ipairs(LP.Character:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide = not v end
        end
    end
end)
sAs.makeSlider(moveCard, "speed", 82, 16, 150, "speed")

local camCard = sAs.makeCard(sHome, "camera", 295, 0, 282, 112)
sAs.makeSlider(camCard, "fov", 28, 60, 120, "cam_fov", function(v)
    if CAM then CAM.FieldOfView = v end
end)
sAs.makeToggle(camCard, "fullbright", 68, "fullbright", nil, function(v)
    if v then
        Lighting.Brightness = C.light_bright
        Lighting.ClockTime = 12
        Lighting.Ambient = Color3.fromRGB(150,150,150)
    else
        Lighting.Brightness = 2
        Lighting.ClockTime = 14
        Lighting.Ambient = Color3.fromRGB(70,70,70)
    end
end)

-- Гибкие настройки ниже (скролл)
local homeFlex = sAs.makeCard(sHome, "flex_move", 0, 146, 577, 195)
sAs.makeToggle(homeFlex, "jumphack", 28, "jumphack", nil, function(v)
    local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.UseJumpPower = v
        if v then hum.JumpPower = C.jump_power end
    end
end)
sAs.makeToggle(homeFlex, "inf_jump", 54, "inf_jump")
sAs.makeToggle(homeFlex, "fly", 80, "fly")
sAs.makeSlider(homeFlex, "jump_power", 110, 50, 400, "jump_power", function(v)
    local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum and C.jumphack then hum.JumpPower = v end
end)
sAs.makeSlider(homeFlex, "fly_speed", 150, 10, 250, "fly_speed")
sAs.makeSlider(homeFlex, "light_bright", 110, 1, 10, "light_bright", function(v)
    if C.fullbright then Lighting.Brightness = v end
end)

-- ================= 2. ВИЗУАЛ =================
local pVis, sVis = sAs.createPage("visuals")

-- Точь-в-точь по скрину
local espCard = sAs.makeCard(sVis, "esp", 0, 0, 282, 180)
sAs.makeToggle(espCard, "esp_players", 28, "esp_players", Color3.fromRGB(70, 130, 255))
sAs.makeToggle(espCard, "esp_monsters", 54, "esp_monsters", Color3.fromRGB(60, 210, 120))
sAs.makeToggle(espCard, "esp_loot", 80, "esp_loot", Color3.fromRGB(255, 190, 60))
sAs.makeToggle(espCard, "esp_sellers", 106, "esp_sellers", Color3.fromRGB(255, 110, 150))
sAs.makeSlider(espCard, "esp_size", 136, 40, 200, "esp_size")

local chamsCard = sAs.makeCard(sVis, "chams", 295, 0, 282, 158)
sAs.makeToggle(chamsCard, "chams_en", 28, "chams")
sAs.makeToggle(chamsCard, "chams_pl", 54, "chams_players", Color3.fromRGB(70, 130, 255))
sAs.makeToggle(chamsCard, "chams_mon", 80, "chams_monsters", Color3.fromRGB(60, 210, 120))
sAs.makeSlider(chamsCard, "chams_range", 112, 50, 1500, "chams_range")

local aimMiniCard = sAs.makeCard(sVis, "aim_card", 0, 190, 282, 185)
sAs.makeToggle(aimMiniCard, "aim_en", 28, "aim")
sAs.makeToggle(aimMiniCard, "aim_circle", 54, "aim_circle")
sAs.makeSlider(aimMiniCard, "aim_smooth", 86, 1, 30, "aim_smooth")
sAs.makeSlider(aimMiniCard, "aim_fov", 124, 20, 300, "aim_fov")

local worldCard = sAs.makeCard(sVis, "world", 295, 166, 282, 105)
sAs.makeToggle(worldCard, "esp_boxes", 28, "esp_crates", Color3.fromRGB(255, 170, 70))
sAs.makeToggle(worldCard, "esp_marks", 58, "waypoints")

-- Гибкие настройки ниже скролла
local visFlex1 = sAs.makeCard(sVis, "flex_esp", 0, 386, 282, 305)
sAs.makeToggle(visFlex1, "esp_box", 26, "esp_box")
sAs.makeToggle(visFlex1, "esp_fill", 52, "esp_fill")
sAs.makeToggle(visFlex1, "esp_glow", 78, "esp_glow")
sAs.makeToggle(visFlex1, "esp_health", 104, "esp_health")
sAs.makeToggle(visFlex1, "esp_name", 130, "esp_name")
sAs.makeToggle(visFlex1, "esp_dist", 156, "esp_dist")
sAs.makeToggle(visFlex1, "esp_hp_text", 182, "esp_hp_text")
sAs.makeToggle(visFlex1, "esp_skeleton", 208, "esp_skeleton")
sAs.makeToggle(visFlex1, "esp_tracers", 234, "esp_tracers")
sAs.makeCycle(visFlex1, "tracer_pos", 260, "tracer_pos", {
    {"t_low", 1}, {"t_center", 2}, {"t_top", 3}
})

local visFlex2 = sAs.makeCard(sVis, "flex_chams", 295, 280, 282, 345)
sAs.makeToggle(visFlex2, "chams_outline", 26, "chams_outline")
sAs.makeToggle(visFlex2, "chams_ontop", 52, "chams_ontop")
sAs.makeToggle(visFlex2, "chams_hp_color", 78, "chams_hp_color")
sAs.makeSlider(visFlex2, "chams_max", 106, 5, 30, "chams_max")
sAs.makeSlider(visFlex2, "chams_fill_trans", 142, 0, 100, "chams_fill_trans")
sAs.makeToggle(visFlex2, "aim_players", 180, "aim_players")
sAs.makeToggle(visFlex2, "aim_monsters", 206, "aim_monsters")
sAs.makeToggle(visFlex2, "aim_vis_check", 232, "aim_vis_check")
sAs.makeToggle(visFlex2, "esp_team_check", 258, "esp_team_check")
sAs.makeSlider(visFlex2, "box_thick", 286, 1, 4, "box_thick", nil, true)
sAs.makeSlider(visFlex2, "skel_thick", 286, 1, 4, "skel_thick", nil, true)
sAs.makeSlider(visFlex2, "tracer_thick", 320, 1, 4, "tracer_thick", nil, true)

-- ================= 3. АИМ =================
local pAim, sAim = sAs.createPage("aim")
local aimCard = sAs.makeCard(sAim, "aim_card", 0, 0, 282, 185)
sAs.makeToggle(aimCard, "aim_en", 28, "aim")
sAs.makeToggle(aimCard, "aim_circle", 54, "aim_circle")
sAs.makeSlider(aimCard, "aim_smooth", 86, 1, 30, "aim_smooth")
sAs.makeSlider(aimCard, "aim_fov", 124, 20, 300, "aim_fov")

local aimFlex = sAs.makeCard(sAim, "flex_chams", 0, 195, 282, 230)
sAs.makeToggle(aimFlex, "aim_players", 28, "aim_players")
sAs.makeToggle(aimFlex, "aim_monsters", 54, "aim_monsters")
sAs.makeCycle(aimFlex, "aim_part", 82, "aim_part", {
    {"p_head", 1}, {"p_torso", 2}, {"p_nearest", 3}, {"p_random", 4}
})
sAs.makeToggle(aimFlex, "aim_hold", 112, "aim_hold")
sAs.makeToggle(aimFlex, "aim_team_check", 138, "aim_team_check")
sAs.makeToggle(aimFlex, "aim_vis_check", 164, "aim_vis_check")
sAs.makeSlider(aimFlex, "aim_max_dist", 194, 50, 1500, "aim_max_dist")

-- ================= 4. ПРОЧЕЕ =================
local pMisc, sMisc = sAs.createPage("misc")
local miscCard = sAs.makeCard(sMisc, "misc_card", 0, 0, 282, 112)
sAs.makeToggle(miscCard, "fov", 28, "aim_circle")
sAs.makeToggle(miscCard, "noclip", 54, "noclip")
sAs.makeToggle(miscCard, "speedhack", 80, "speedhack")

local miscFlex = sAs.makeCard(sMisc, "flex_move", 0, 122, 282, 190)
sAs.makeToggle(miscFlex, "fly", 28, "fly")
sAs.makeSlider(miscFlex, "fly_speed", 60, 10, 250, "fly_speed")
sAs.makeToggle(miscFlex, "inf_jump", 98, "inf_jump")
sAs.makeToggle(miscFlex, "jumphack", 124, "jumphack")
sAs.makeSlider(miscFlex, "jump_power", 152, 50, 400, "jump_power")

-- ================= 5. КОНФИГИ =================
local pCfg, sCfg = sAs.createPage("configs")
sAs.cfgCard = sAs.makeCard(sCfg, "cfg_card", 0, 0, 355, 225)
local cfgCard = sAs.cfgCard

sAs.cfgInput = mk("TextBox", {
    Size = UDim2.new(1, -106, 0, 28),
    Position = UDim2.new(0, 10, 0, 30),
    BackgroundColor3 = Color3.fromRGB(27, 29, 43),
    BackgroundTransparency = 0.12,
    PlaceholderText = tr("cfg_ph"),
    PlaceholderColor3 = Color3.fromRGB(110, 118, 145),
    Text = "",
    TextColor3 = Color3.new(1,1,1),
    Font = Enum.Font.Gotham,
    TextSize = 11,
    BorderSizePixel = 0,
    ClearTextOnFocus = false,
}, cfgCard)
sAs.corner(sAs.cfgInput, 8)

sAs.cfgListHolder = mk("Frame", {
    Size = UDim2.new(1, -20, 0, 126),
    Position = UDim2.new(0, 10, 0, 66),
    BackgroundTransparency = 1,
}, cfgCard)

sAs.makeButton(cfgCard, "cfg_save", 266, 30, 78, 28, function()
    if sAs.saveConfig then
        sAs.saveConfig(sAs.cfgInput.Text ~= "" and sAs.cfgInput.Text or ("Config_" .. os.time()))
    end
end, nil, true)

sAs.makeButton(cfgCard, "cfg_create", 10, 194, 160, 24, function()
    if sAs.saveConfig then
        sAs.saveConfig("Config_" .. math.random(100, 999))
    end
end)

local ioCard = sAs.makeCard(sCfg, "io_card", 366, 0, 211, 112)
sAs.makeButton(ioCard, "io_exp", 10, 30, 190, 28, function()
    if sAs.exportConfig then sAs.exportConfig() end
end)
sAs.makeButton(ioCard, "io_imp", 10, 66, 190, 28, function()
    if sAs.importConfig then sAs.importConfig() end
end)

-- ================= 6. НАСТРОЙКИ =================
local pSet, sSet = sAs.createPage("settings")

sAs.themesCard = sAs.makeCard(sSet, "themes_card", 0, 0, 282, 94)
sAs.themeButtons = {}
local themeList = {
    {"Midnight", "th_midnight"},
    {"Emerald", "th_emerald"},
    {"Crimson", "th_crimson"},
    {"Ice", "th_ice"},
}
for i, th in ipairs(themeList) do
    local b = sAs.makeButton(sAs.themesCard, th[2], 10 + (i-1)*66, 30, 60, 42, function()
        C.theme = th[1]
        sAs.applyTheme()
    end)
    b.TextSize = 10
    b.TextWrapped = true
    sAs.themeButtons[th[1]] = b
end

local langCard = sAs.makeCard(sSet, "lang_card", 0, 104, 282, 82)
sAs.makeButton(langCard, "rus", 10, 30, 125, 30, function()
    C.language = "RU"
    sAs.applyLanguage()
end)
sAs.makeButton(langCard, "eng", 142, 30, 125, 30, function()
    C.language = "EN"
    sAs.applyLanguage()
end)

local accentCard = sAs.makeCard(sSet, "accent_card", 295, 0, 282, 94)
local pal = {
    Color3.fromRGB(130, 110, 255), Color3.fromRGB(90, 190, 255), Color3.fromRGB(70, 220, 140),
    Color3.fromRGB(240, 210, 60),  Color3.fromRGB(255, 150, 60), Color3.fromRGB(235, 68, 68),
    Color3.fromRGB(255, 90, 170),  Color3.fromRGB(100, 120, 255),
}
for i, c in ipairs(pal) do
    local dot = mk("TextButton", {
        Size = UDim2.new(0, 20, 0, 20),
        Position = UDim2.new(0, 14 + (i-1)*30, 0, 34),
        BackgroundColor3 = c,
        Text = "",
        BorderSizePixel = 0,
        AutoButtonColor = false,
    }, accentCard)
    sAs.corner(dot, 10)
    sAs.addBtnFx(dot)
    dot.MouseButton1Click:Connect(function()
        C.accent = c
        C.accent2 = c:Lerp(Color3.new(1,1,1), 0.22)
        sAs.applyAccent()
    end)
end

-- Гибкие настройки интерфейса ниже
local setFlex = sAs.makeCard(sSet, "flex_ui", 295, 104, 282, 195)
sAs.makeSlider(setFlex, "menu_glass", 28, 0, 40, "menu_glass", function(v)
    if sAs.menuOpen then sAs.main.BackgroundTransparency = v / 100 end
end)
sAs.makeSlider(setFlex, "menu_scale", 66, 70, 120, "menu_scale", function(v)
    sAs.mainScale.Scale = v / 100
end)
sAs.makeSlider(setFlex, "corner_r", 104, 0, 30, "corner_r", function(v)
    sAs.mainCorner.CornerRadius = UDim.new(0, v)
end)
sAs.makeToggle(setFlex, "hud_visible", 144, "hud_visible", nil, function(v)
    if sAs.hudFrame then sAs.hudFrame.Visible = v end
end)
sAs.makeToggle(setFlex, "anim_enabled", 170, "anim_enabled")

print("[sAs_pop] PART 3 OK")
-- ============================================================
-- sAs_pop PREMIUM v6.5 — PART 4: CONFIGS / HUD / FLOAT / INTRO
-- ============================================================
local C = sAs.C
local tr = sAs.tr
local mk = sAs.mk
local corner = sAs.corner
local stroke = sAs.stroke
local tw = sAs.tw
local Http = sAs.S.Http
local TweenService = sAs.S.Tween

-- ================= МЕНЕДЖЕР КОНФИГОВ =================
sAs.cfgs = sAs.cfgs or {}

function sAs.saveConfig(name)
    if not name or name == "" then return end
    local data = {}
    for k, v in pairs(C) do
        if type(v) ~= "function" then
            if typeof(v) == "Color3" then
                data[k] = { r = v.R, g = v.G, b = v.B, isColor = true }
            else
                data[k] = v
            end
        end
    end
    local ok, enc = pcall(function() return Http:JSONEncode(data) end)
    if ok then
        sAs.cfgs[name] = enc
        local ok2, all = pcall(function() return Http:JSONEncode(sAs.cfgs) end)
        if ok2 and sAs.hasFS then
            pcall(function() writefile("sAs_pop_configs.json", all) end)
        end
        sAs.refreshCfgList()
    end
end

function sAs.loadConfig(name)
    if not sAs.cfgs[name] then return end
    local ok, dec = pcall(function() return Http:JSONDecode(sAs.cfgs[name]) end)
    if ok and type(dec) == "table" then
        for k, v in pairs(dec) do
            if C[k] ~= nil then
                if type(v) == "table" and v.isColor then
                    C[k] = Color3.new(v.r, v.g, v.b)
                else
                    C[k] = v
                end
            end
        end
        if sAs.S.CAM then sAs.S.CAM.FieldOfView = C.cam_fov end
        sAs.main.BackgroundColor3 = C.bg
        sAs.main.BackgroundTransparency = C.menu_glass / 100
        sAs.mainCorner.CornerRadius = UDim.new(0, C.corner_r)
        sAs.mainScale.Scale = C.menu_scale / 100
        sAs.syncAllUI()
    end
end

function sAs.refreshCfgList()
    local holder = sAs.cfgListHolder
    if not holder then return end
    for _, ch in ipairs(holder:GetChildren()) do ch:Destroy() end
    local i = 0
    for name, _ in pairs(sAs.cfgs) do
        i += 1
        local row = mk("Frame", {
            Size = UDim2.new(1, 0, 0, 34),
            Position = UDim2.new(0, 0, 0, (i-1)*38),
            BackgroundColor3 = Color3.fromRGB(27, 29, 43),
            BackgroundTransparency = 0.3,
            BorderSizePixel = 0,
        }, holder)
        corner(row, 7)
        mk("TextLabel", {
            Size = UDim2.new(0, 100, 0, 14),
            Position = UDim2.new(0, 8, 0, 3),
            BackgroundTransparency = 1,
            Text = name,
            TextColor3 = Color3.new(1,1,1),
            Font = Enum.Font.GothamBold,
            TextSize = 10,
            TextXAlignment = Enum.TextXAlignment.Left,
        }, row)
        mk("TextLabel", {
            Size = UDim2.new(0, 100, 0, 12),
            Position = UDim2.new(0, 8, 0, 17),
            BackgroundTransparency = 1,
            Text = tr("cfg_saved"),
            TextColor3 = C.sub,
            Font = Enum.Font.Gotham,
            TextSize = 8,
            TextXAlignment = Enum.TextXAlignment.Left,
        }, row)
        sAs.makeButton(row, "cfg_load", 142, 5, 76, 24, function() sAs.loadConfig(name) end)
        sAs.makeButton(row, "cfg_del", 226, 5, 68, 24, function()
            sAs.cfgs[name] = nil
            sAs.refreshCfgList()
        end)
    end
end

function sAs.exportConfig()
    local data = {}
    for k, v in pairs(C) do
        if type(v) ~= "function" then
            if typeof(v) == "Color3" then data[k] = { r = v.R, g = v.G, b = v.B, isColor = true }
            else data[k] = v end
        end
    end
    local ok, s = pcall(function() return Http:JSONEncode(data) end)
    if ok and setclipboard then pcall(function() setclipboard(s) end) end
end

function sAs.importConfig()
    if not getclipboard then return end
    local s = getclipboard()
    if not s or s == "" then return end
    local ok, dec = pcall(function() return Http:JSONDecode(s) end)
    if ok and type(dec) == "table" then
        for k, v in pairs(dec) do
            if C[k] ~= nil then
                if type(v) == "table" and v.isColor then C[k] = Color3.new(v.r, v.g, v.b)
                else C[k] = v end
            end
        end
        sAs.syncAllUI()
    end
end

do
    if sAs.hasFS then
        pcall(function()
            if isfile("sAs_pop_configs.json") then
                sAs.cfgs = Http:JSONDecode(readfile("sAs_pop_configs.json")) or {}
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

-- ================= HUD =================
sAs.hudFrame = mk("Frame", {
    Size = UDim2.new(0, 260, 0, 22),
    Position = UDim2.new(0.5, -130, 0, 6),
    BackgroundColor3 = Color3.fromRGB(14, 14, 22),
    BackgroundTransparency = 0.35,
    BorderSizePixel = 0,
    Visible = C.hud_visible,
}, sAs.gui)
corner(sAs.hudFrame, 8)

sAs.hudText = mk("TextLabel", {
    Size = UDim2.new(1, -10, 1, 0),
    Position = UDim2.new(0, 5, 0, 0),
    BackgroundTransparency = 1,
    Text = "sAs_pop  |  60 FPS  |  0 ms",
    TextColor3 = Color3.fromRGB(185, 200, 255),
    Font = Enum.Font.Gotham,
    TextSize = 10,
}, sAs.hudFrame)

-- ================= ПЛАВАЮЩАЯ КНОПКА sAs =================
sAs.floatBtn = mk("TextButton", {
    Size = UDim2.new(0, 44, 0, 44),
    Position = UDim2.new(1, -60, 1, -60),
    BackgroundColor3 = Color3.fromRGB(18, 18, 30),
    BackgroundTransparency = 0.12,
    Text = "sAs",
    TextColor3 = Color3.fromRGB(245, 245, 255),
    Font = Enum.Font.GothamBold,
    TextSize = 11,
    BorderSizePixel = 0,
    AutoButtonColor = false,
}, sAs.gui)
corner(sAs.floatBtn, 22)
sAs.floatStroke = stroke(sAs.floatBtn, C.accent, 0.55, 1.5)
sAs.addBtnFx(sAs.floatBtn)
sAs.floatBtn.MouseButton1Click:Connect(function()
    sAs.setMenuOpen(not sAs.menuOpen)
end)

-- ================= КНОПКА AIM HOLD + FLY =================
sAs.aimHoldBtn = mk("TextButton", {
    Size = UDim2.new(0, 52, 0, 52),
    Position = UDim2.new(1, -70, 1, -120),
    BackgroundColor3 = C.accent,
    BackgroundTransparency = 0.35,
    Text = "AIM",
    TextColor3 = Color3.new(1,1,1),
    Font = Enum.Font.GothamBold,
    TextSize = 11,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Visible = false,
}, sAs.gui)
corner(sAs.aimHoldBtn, 26)
stroke(sAs.aimHoldBtn, C.accent, 0.3, 1.5)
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

sAs.flyUpBtn = mk("TextButton", {
    Size = UDim2.new(0, 38, 0, 38),
    Position = UDim2.new(1, -58, 1, -180),
    BackgroundColor3 = Color3.fromRGB(25, 25, 40),
    BackgroundTransparency = 0.25,
    Text = "▲",
    TextColor3 = Color3.new(1,1,1),
    Font = Enum.Font.GothamBold,
    TextSize = 15,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Visible = false,
}, sAs.gui)
corner(sAs.flyUpBtn, 19)

sAs.flyDownBtn = mk("TextButton", {
    Size = UDim2.new(0, 38, 0, 38),
    Position = UDim2.new(1, -104, 1, -180),
    BackgroundColor3 = Color3.fromRGB(25, 25, 40),
    BackgroundTransparency = 0.25,
    Text = "▼",
    TextColor3 = Color3.new(1,1,1),
    Font = Enum.Font.GothamBold,
    TextSize = 15,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Visible = false,
}, sAs.gui)
corner(sAs.flyDownBtn, 19)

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

-- ================= ОТКРЫТИЕ / ЗАКРЫТИЕ + КРАСИВОЕ ПОЯВЛЕНИЕ =================
function sAs.setMenuOpen(open)
    sAs.menuOpen = open
    local base = C.menu_scale / 100
    if open then
        sAs.main.Visible = true
        sAs.mainScale.Scale = base * 0.85
        sAs.main.BackgroundTransparency = 0.75
        tw(sAs.mainScale, 0.22, { Scale = base }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        tw(sAs.main, 0.2, { BackgroundTransparency = C.menu_glass / 100 })
    else
        tw(sAs.mainScale, 0.16, { Scale = base * 0.85 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        tw(sAs.main, 0.16, { BackgroundTransparency = 0.8 })
        task.delay(0.16, function()
            if not sAs.menuOpen and sAs.alive then sAs.main.Visible = false end
        end)
    end
end

sAs.minBtn.MouseButton1Click:Connect(function() sAs.setMenuOpen(false) end)
sAs.closeBtn.MouseButton1Click:Connect(function() sAs.setMenuOpen(false) end)

-- Каскадное появление при старте
local function playIntro()
    if not C.anim_enabled then return end
    local base = C.menu_scale / 100
    sAs.mainScale.Scale = base * 0.82
    sAs.main.BackgroundTransparency = 0.82
    tw(sAs.mainScale, 0.32, { Scale = base }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    tw(sAs.main, 0.28, { BackgroundTransparency = C.menu_glass / 100 })

    for i, key in ipairs(sAs.pageKeys) do
        local btn = sAs.navButtons[key]
        if btn then
            btn.Position = UDim2.new(0, -14, 0, (i-1)*37)
            task.delay(0.03 * i, function()
                tw(btn, 0.22, { Position = UDim2.new(0, 0, 0, (i-1)*37) }, Enum.EasingStyle.Quint)
            end)
        end
    end

    sAs.floatBtn.Size = UDim2.new(0, 10, 0, 10)
    task.delay(0.25, function()
        tw(sAs.floatBtn, 0.28, { Size = UDim2.new(0, 44, 0, 44) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    end)
end

task.spawn(playIntro)

print("[sAs_pop] PART 4 OK")
-- ============================================================
-- sAs_pop PREMIUM v6.5 — PART 5: ENGINE (ESP / SKELETON / CHAMS / AIM)
-- ============================================================
local C = sAs.C
local mk = sAs.mk
local corner = sAs.corner
local stroke = sAs.stroke
local gradient = sAs.gradient
local LP = sAs.S.LP
local CAM = sAs.S.CAM
local Workspace = sAs.S.Workspace
local Players = sAs.S.Players
local RunService = sAs.S.RunService
local UIS = sAs.S.UIS
local Stats = sAs.S.Stats
local Lighting = sAs.S.Lighting
local visualGui = sAs.visualGui

local ESP = {}
local Chams = {}
local Monsters, Loot, Sellers, Crates = {}, {}, {}, {}
local restoredCollide = {}

-- ================= FOV CIRCLE =================
sAs.fovFrame = mk("Frame", {
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.5, 0),
    Size = UDim2.new(0, 0, 0, 0),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Visible = false,
    Parent = visualGui,
})
corner(sAs.fovFrame, 9999)
sAs.fovStroke = stroke(sAs.fovFrame, C.accent, 0.25, C.aim_fov_thick)
local fovFrame = sAs.fovFrame
local curFovR = C.aim_fov

-- ================= ПРЕДИКАТЫ И КЭШ ЧАСТЕЙ =================
local partCache = setmetatable({}, { __mode = "k" })

local function isAlive(o)
    local h = o:FindFirstChildOfClass("Humanoid")
    return not (h and h.Health <= 0)
end

local function isSameTeam(plr)
    return LP.Team and plr.Team and LP.Team == plr.Team
end

local function classifyModel(o)
    if not o or o == LP.Character or Players:GetPlayerFromCharacter(o) then return nil end
    local n = string.lower(o.Name)
    if o:FindFirstChildOfClass("Humanoid") then return "monster" end
    if n:find("monster", 1, true) or n:find("zombie", 1, true) or n:find("enemy", 1, true) or n:find("boss", 1, true) or n:find("mob", 1, true) then
        return "monster"
    end
    if n:find("seller", 1, true) or n:find("shop", 1, true) or n:find("trader", 1, true) or n:find("vendor", 1, true) or n:find("npc", 1, true) then
        return "seller"
    end
    if n:find("crate", 1, true) or n:find("chest", 1, true) or n:find("safe", 1, true) or n:find("box", 1, true) then
        return "crate"
    end
    return nil
end

local function isLootPart(o)
    if not o or not o:IsA("BasePart") then return false end
    local n = string.lower(o.Name)
    return n:find("gold", 1, true) or n:find("item", 1, true) or n:find("key", 1, true) or n:find("coin", 1, true) or n:find("gem", 1, true) or n:find("drop", 1, true)
end

local function getParts(model)
    if model:IsA("BasePart") then return model, model end
    local cached = partCache[model]
    if cached and cached.head and cached.head.Parent and cached.root and cached.root.Parent then
        return cached.head, cached.root
    end
    local head = model:FindFirstChild("Head")
    local root = model:FindFirstChild("HumanoidRootPart")
        or model:FindFirstChild("UpperTorso")
        or model:FindFirstChild("Torso")
        or head
        or model:FindFirstChildOfClass("BasePart")
    if not head then head = root end
    partCache[model] = { head = head, root = root }
    return head, root
end

local function getHP(model)
    local hum = model:FindFirstChildOfClass("Humanoid")
    if not hum then return nil, nil end
    return hum.Health, hum.MaxHealth
end

-- ================= СКЕЛЕТ ИЗ ИГРЫ =================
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
    if cached and #cached > 0 then return cached end
    local list = {}
    if model:FindFirstChild("UpperTorso") then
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
            if d:IsA("Motor6D") and d.Part0 and d.Part1 then
                table.insert(list, { d.Part0, d.Part1 })
                if #list >= 24 then break end
            end
        end
    end
    boneCache[model] = list
    return list
end

-- ================= ОБЪЕКТЫ ESP =================
local function newLine(parent, color)
    return mk("Frame", {
        BackgroundColor3 = color,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Visible = false,
        Parent = parent,
    })
end

local function updateLine(line, p1, p2, thick, color)
    local d = p2 - p1
    local len = d.Magnitude
    if len < 1 then line.Visible = false; return end
    local mid = (p1 + p2) * 0.5
    line.Size = UDim2.new(0, len, 0, thick)
    line.Position = UDim2.new(0, mid.X, 0, mid.Y)
    line.Rotation = math.deg(math.atan2(d.Y, d.X))
    line.BackgroundColor3 = color
    line.Visible = true
end

local function createVisual(color)
    local box = mk("Frame", { BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false, Parent = visualGui })
    corner(box, 3)
    local fill = mk("Frame", { Size = UDim2.new(1,0,1,0), BackgroundColor3 = color, BackgroundTransparency = 0.88, BorderSizePixel = 0, Visible = false, Parent = box })
    corner(fill, 3)
    local st = stroke(box, color, 0.15, C.box_thick)
    local grad = gradient(st, color, C.accent2, 45)

    local hpBg = mk("Frame", { Size = UDim2.new(0, 3, 1, 0), Position = UDim2.new(0, -7, 0, 0), BackgroundColor3 = Color3.fromRGB(18,18,28), BackgroundTransparency = 0.25, BorderSizePixel = 0, Visible = false, Parent = box })
    corner(hpBg, 2)
    local hpFill = mk("Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(80, 255, 140), BorderSizePixel = 0, Parent = hpBg })
    corner(hpFill, 2)

    local tag = mk("TextLabel", { Size = UDim2.new(0, 260, 0, 26), BackgroundTransparency = 1, TextColor3 = color, Font = Enum.Font.GothamBold, TextSize = 11, TextStrokeTransparency = 0.2, TextStrokeColor3 = Color3.new(0,0,0), Visible = false, Parent = visualGui })
    local tracer = newLine(visualGui, color)
    local bones = {}
    for i = 1, 24 do bones[i] = newLine(visualGui, color) end

    local wp = mk("TextLabel", {
        Size = UDim2.new(0, 38, 0, 38), AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Color3.fromRGB(14,14,24), BackgroundTransparency = 0.25,
        Text = "➤", TextColor3 = color, Font = Enum.Font.GothamBold, TextSize = 18,
        BorderSizePixel = 0, Visible = false, Parent = visualGui,
    })
    corner(wp, 19)
    stroke(wp, color, 0.4, 1.2)

    local wpDist = mk("TextLabel", {
        Size = UDim2.new(0, 70, 0, 15), BackgroundTransparency = 1, Text = "",
        TextColor3 = color, Font = Enum.Font.GothamBold, TextSize = 10,
        TextStrokeTransparency = 0.3, Visible = false, Parent = visualGui,
    })

    return { box = box, fill = fill, stroke = st, grad = grad, hpBg = hpBg, hpFill = hpFill, tag = tag, tracer = tracer, bones = bones, wp = wp, wpDist = wpDist }
end

local function destroyVisual(v)
    for _, o in ipairs({ v.box, v.tag, v.tracer, v.wp, v.wpDist }) do
        if o then pcall(function() o:Destroy() end) end
    end
    for _, b in ipairs(v.bones) do if b then pcall(function() b:Destroy() end) end end
end

local function updateVisual(model, v, color, name, dist)
    if dist > C.esp_max_dist then
        v.box.Visible = false; v.tag.Visible = false; v.tracer.Visible = false; v.wp.Visible = false; v.wpDist.Visible = false
        for _, b in ipairs(v.bones) do b.Visible = false end
        return
    end
    local head, root = getParts(model)
    if not head or not root then
        v.box.Visible = false; v.tag.Visible = false; v.tracer.Visible = false; v.wp.Visible = false; v.wpDist.Visible = false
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
        if C.waypoints then
            local rel = CAM.CFrame:PointToObjectSpace(head.Position)
            local dot = CAM.CFrame.LookVector:Dot(head.Position - CAM.CFrame.Position)
            local rx, uy = rel.X, -rel.Y
            if dot < 0 then
                if math.abs(rx) < 1e-3 and math.abs(uy) < 1e-3 then uy = 1 end
                uy = -math.abs(uy) - 0.05
            end
            local ang = math.atan2(uy, rx)
            local R = C.waypoint_radius
            local px = vp.X/2 + math.cos(ang)*R
            local py = vp.Y/2 - math.sin(ang)*R
            v.wp.Position = UDim2.new(0, px, 0, py)
            v.wp.Rotation = -math.deg(ang) + 90
            v.wp.TextColor3 = color
            v.wp.Visible = true
            local st = v.wp:FindFirstChildOfClass("UIStroke")
            if st then st.Color = color end
            v.wpDist.Text = string.format("%dm", math.floor(dist))
            v.wpDist.Position = UDim2.new(0, px - 35, 0, py + 20)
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
        local sz = 20 * (C.esp_size / 100)
        w, h = sz, sz
        bx, by = hp.X - w/2, hp.Y - h/2
    else
        h = math.abs(hp.Y - rp.Y) * (C.esp_size / 100)
        if h < 4 then h = 4 end
        w = h * 0.52
        bx, by = hp.X - w/2, hp.Y - h*0.15
    end

    v.box.Size = UDim2.new(0, w, 0, h)
    v.box.Position = UDim2.new(0, bx, 0, by)
    v.box.Visible = C.esp_box
    v.stroke.Thickness = C.box_thick
    v.stroke.Color = color
    v.grad.Enabled = C.esp_glow
    v.grad.Color = ColorSequence.new(color, C.accent2)
    v.fill.BackgroundColor3 = color
    v.fill.Visible = C.esp_fill

    local curHP, maxHP = getHP(model)
    if C.esp_health and curHP and maxHP and maxHP > 0 then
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

    local parts = {}
    if C.esp_name then table.insert(parts, name) end
    if C.esp_dist then table.insert(parts, math.floor(dist) .. "m") end
    if C.esp_hp_text and curHP and maxHP then table.insert(parts, math.floor(curHP) .. " HP") end
    if #parts > 0 then
        v.tag.Text = table.concat(parts, "  •  ")
        v.tag.Position = UDim2.new(0, hp.X - 130, 0, by - 22)
        v.tag.TextColor3 = color
        v.tag.Visible = true
    else
        v.tag.Visible = false
    end

    if C.esp_tracers then
        local origin
        if C.tracer_pos == 1 then origin = Vector2.new(vp.X/2, vp.Y)
        elseif C.tracer_pos == 2 then origin = Vector2.new(vp.X/2, vp.Y/2)
        else origin = Vector2.new(vp.X/2, 0) end
        updateLine(v.tracer, origin, Vector2.new(hp.X, hp.Y), C.tracer_thick, color)
    else
        v.tracer.Visible = false
    end

    if C.esp_skeleton and not model:IsA("BasePart") then
        local pairsList = getBonePairs(model)
        local idx = 0
        for _, pair in ipairs(pairsList) do
            idx += 1
            local line = v.bones[idx]
            if line then
                local s1, on1 = CAM:WorldToViewportPoint(pair[1].Position)
                local s2, on2 = CAM:WorldToViewportPoint(pair[2].Position)
                if on1 and on2 and s1.Z > 0 and s2.Z > 0 then
                    updateLine(line, Vector2.new(s1.X, s1.Y), Vector2.new(s2.X, s2.Y), C.skel_thick, color)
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

-- ================= ФОНОВЫЙ СКАНЕР =================
task.spawn(function()
    while sAs.alive do
        task.wait(1.5)
        if not sAs.alive then break end
        local m, l, s, c = {}, {}, {}, {}
        local ok, desc = pcall(function() return Workspace:GetDescendants() end)
        if ok and desc then
            for _, o in ipairs(desc) do
                if o ~= LP.Character then
                    if o:IsA("Model") then
                        local cls = classifyModel(o)
                        if cls == "monster" then
                            if isAlive(o) then table.insert(m, o) end
                        elseif cls == "seller" then table.insert(s, o)
                        elseif cls == "crate" then table.insert(c, o) end
                    elseif o:IsA("BasePart") then
                        if isLootPart(o) then table.insert(l, o)
                        elseif string.lower(o.Name):find("crate", 1, true) or string.lower(o.Name):find("chest", 1, true) then
                            table.insert(c, o)
                        end
                    end
                end
            end
        end
        Monsters, Loot, Sellers, Crates = m, l, s, c
    end
end)

-- ================= CHAMS =================
local function updateChams()
    if not C.chams then
        for model, hl in pairs(Chams) do
            pcall(function() hl:Destroy() end)
            Chams[model] = nil
        end
        return
    end
    local lpRoot = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if not lpRoot then return end

    local cands = {}
    if C.chams_players then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LP and plr.Character and (not C.esp_team_check or not isSameTeam(plr)) then
                local root = plr.Character:FindFirstChild("HumanoidRootPart") or plr.Character:FindFirstChild("Head")
                if root then
                    local d = (root.Position - lpRoot.Position).Magnitude
                    if d <= C.chams_range then table.insert(cands, { m = plr.Character, d = d, mon = false }) end
                end
            end
        end
    end
    if C.chams_monsters then
        for _, m in ipairs(Monsters) do
            if m and m.Parent and isAlive(m) then
                local root = m:FindFirstChild("HumanoidRootPart") or m:FindFirstChild("Head")
                if root then
                    local d = (root.Position - lpRoot.Position).Magnitude
                    if d <= C.chams_range then table.insert(cands, { m = m, d = d, mon = true }) end
                end
            end
        end
    end
    table.sort(cands, function(a, b) return a.d < b.d end)

    local used = {}
    for i, cand in ipairs(cands) do
        if i > C.chams_max then break end
        local model = cand.m
        local clr
        if C.chams_hp_color and not cand.mon then
            local hp, mx = getHP(model)
            local pct = (hp and mx and mx > 0) and (hp/mx) or 1
            if pct > 0.6 then clr = Color3.fromRGB(80,255,140)
            elseif pct > 0.3 then clr = Color3.fromRGB(255,210,70)
            else clr = Color3.fromRGB(255,70,70) end
        else
            clr = cand.mon and Color3.fromRGB(80,255,150) or C.accent
        end
        local hl = Chams[model]
        if not hl then
            hl = Instance.new("Highlight")
            hl.Name = "sAs_Chams"
            hl.Adornee = model
            hl.Parent = visualGui
            Chams[model] = hl
        end
        hl.FillColor = clr
        hl.OutlineColor = clr
        hl.FillTransparency = 1 - C.chams_fill_trans / 100
        hl.OutlineTransparency = C.chams_outline and 0 or 1
        hl.DepthMode = C.chams_ontop and Enum.HighlightDepthMode.AlwaysOnTop or Enum.HighlightDepthMode.Occluded
        used[model] = true
    end
    for model, hl in pairs(Chams) do
        if not used[model] or not model.Parent then
            pcall(function() hl:Destroy() end)
            Chams[model] = nil
        end
    end
end

-- ================= АИМ (ВСЕГДА, ИГНОР НЕВИДИМЫХ) =================
local function findAimTarget()
    local bestPart, bestDist = nil, C.aim_fov
    local vp = CAM.ViewportSize
    local center = Vector2.new(vp.X/2, vp.Y/2)
    local camPos = CAM.CFrame.Position

    local function eval(model, isMon, plrObj)
        if C.aim_team_check and plrObj and isSameTeam(plrObj) then return end
        local head, root = getParts(model)
        if not head or not root then return end
        if (root.Position - camPos).Magnitude > C.aim_max_dist then return end

        local targetPart
        if C.aim_part == 1 then
            targetPart = head
        elseif C.aim_part == 2 then
            targetPart = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("UpperTorso") or model:FindFirstChild("Torso") or head
        elseif C.aim_part == 3 then
            local sH, sR = CAM:WorldToViewportPoint(head.Position), CAM:WorldToViewportPoint(root.Position)
            targetPart = ((Vector2.new(sH.X, sH.Y) - center).Magnitude <= (Vector2.new(sR.X, sR.Y) - center).Magnitude) and head or root
        else
            targetPart = (math.random(1, 2) == 1) and head or root
        end
        if not targetPart then return end

        -- Никаких проверок стен/прозрачности: цель лочится всегда, даже невидимая
        local sp, on = CAM:WorldToViewportPoint(targetPart.Position)
        if on and sp.Z > 0 then
            local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
            if d < bestDist then
                bestPart = targetPart
                bestDist = d
            end
        end
    end

    if C.aim_players then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LP and plr.Character then
                eval(plr.Character, false, plr)
            end
        end
    end
    if C.aim_monsters then
        for _, m in ipairs(Monsters) do
            if m and m.Parent and isAlive(m) then
                eval(m, true, nil)
            end
        end
    end
    return bestPart
end

-- ================= ОСНОВНОЙ ЦИКЛ =================
local fpsAccum, fpsFrames, lastPing = 0, 0, 0

UIS.JumpRequest:Connect(function()
    if not sAs.alive or not C.inf_jump then return end
    local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
end)

RunService.RenderStepped:Connect(function(dt)
    if not sAs.alive then return end

    local vp = CAM.ViewportSize
    fpsAccum += dt; fpsFrames += 1
    if fpsAccum >= 0.5 then
        local fps = math.floor(fpsFrames / fpsAccum)
        fpsAccum, fpsFrames = 0, 0
        pcall(function()
            local item = Stats.Network.ServerStatsItem["Data Ping"]
            if item then lastPing = math.floor(item:GetValue() or 0) end
        end)
        if sAs.hudText then
            sAs.hudText.Text = string.format("sAs_pop  |  %d FPS  |  %d ms", fps, lastPing)
        end
    end

    -- FOV круг
    local trR = C.aim_circle and C.aim_fov or 0
    curFovR += (trR - curFovR) * math.clamp(dt * 12, 0, 1)
    if C.aim_circle and curFovR > 1 then
        fovFrame.Visible = true
        fovFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
        fovFrame.Size = UDim2.new(0, curFovR * 2, 0, curFovR * 2)
        sAs.fovStroke.Color = C.accent
        sAs.fovStroke.Thickness = C.aim_fov_thick
    else
        fovFrame.Visible = false
    end

    sAs.aimHoldBtn.Visible = C.aim and C.aim_hold
    sAs.flyUpBtn.Visible = C.fly
    sAs.flyDownBtn.Visible = C.fly

    -- Аим
    if C.aim and (not C.aim_hold or sAs.aimHeld or UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)) then
        local target = findAimTarget()
        if target then
            local smooth = math.clamp(1 - C.aim_smooth / 32, 0.03, 0.98)
            local camPos = CAM.CFrame.Position
            local dir = target.Position - camPos
            if dir.Magnitude > 0.1 then
                CAM.CFrame = CAM.CFrame:Lerp(CFrame.new(camPos, camPos + dir.Unit), smooth)
            end
        end
    end

    -- Персонаж
    local char = LP.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        local hrp = char:FindFirstChild("HumanoidRootPart")
        if hum then
            hum.WalkSpeed = C.speedhack and C.speed or 16
            if C.jumphack then
                hum.UseJumpPower = true
                hum.JumpPower = C.jump_power
            end
        end

        if C.noclip then
            for _, p in ipairs(char:GetDescendants()) do
                if p:IsA("BasePart") and p.CanCollide then
                    p.CanCollide = false
                    restoredCollide[p] = true
                end
            end
        else
            for p in pairs(restoredCollide) do
                if p and p.Parent then p.CanCollide = true end
                restoredCollide[p] = nil
            end
        end

        if C.fly and hrp then
            hrp.Velocity = Vector3.new(0,0,0)
            local move = Vector3.new(0,0,0)
            if hum and hum.MoveDirection.Magnitude > 0.05 then
                move += hum.MoveDirection * C.fly_speed
            end
            if UIS:IsKeyDown(Enum.KeyCode.Space) or sAs.flyUpHeld then
                move += Vector3.new(0, C.fly_speed, 0)
            end
            if UIS:IsKeyDown(Enum.KeyCode.LeftControl) or sAs.flyDownHeld then
                move -= Vector3.new(0, C.fly_speed, 0)
            end
            hrp.Velocity = move
        end
    end

    -- ESP
    local active = {}

    if C.esp_players then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LP and plr.Character and (not C.esp_team_check or not isSameTeam(plr)) then
                local model = plr.Character
                local v = ESP[model]
                if not v then v = createVisual(C.accent); ESP[model] = v end
                local root = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Head")
                local dist = root and (root.Position - CAM.CFrame.Position).Magnitude or 0
                updateVisual(model, v, C.accent, plr.Name, dist)
                active[model] = true
            end
        end
    end

    if C.esp_monsters then
        for _, m in ipairs(Monsters) do
            if m and m.Parent and isAlive(m) then
                local v = ESP[m]
                if not v then v = createVisual(Color3.fromRGB(80,255,150)); ESP[m] = v end
                local root = m:FindFirstChild("HumanoidRootPart") or m:FindFirstChild("Head")
                local dist = root and (root.Position - CAM.CFrame.Position).Magnitude or 0
                updateVisual(m, v, Color3.fromRGB(80,255,150), m.Name, dist)
                active[m] = true
            end
        end
    end

    if C.esp_loot then
        for _, o in ipairs(Loot) do
            if o and o.Parent then
                local v = ESP[o]
                if not v then v = createVisual(Color3.fromRGB(255,220,80)); ESP[o] = v end
                local dist = (o.Position - CAM.CFrame.Position).Magnitude
                updateVisual(o, v, Color3.fromRGB(255,220,80), o.Name, dist)
                active[o] = true
            end
        end
    end

    if C.esp_sellers then
        for _, o in ipairs(Sellers) do
            if o and o.Parent then
                local v = ESP[o]
                if not v then v = createVisual(Color3.fromRGB(255,110,150)); ESP[o] = v end
                local root = o:FindFirstChild("HumanoidRootPart") or o:FindFirstChild("Head") or o:FindFirstChildOfClass("BasePart")
                local dist = root and (root.Position - CAM.CFrame.Position).Magnitude or 0
                updateVisual(o, v, Color3.fromRGB(255,110,150), o.Name, dist)
                active[o] = true
            end
        end
    end

    if C.esp_crates then
        for _, o in ipairs(Crates) do
            if o and o.Parent then
                local v = ESP[o]
                if not v then v = createVisual(Color3.fromRGB(255,170,70)); ESP[o] = v end
                local root = o:IsA("BasePart") and o or o:FindFirstChildOfClass("BasePart")
                local dist = root and (root.Position - CAM.CFrame.Position).Magnitude or 0
                updateVisual(o, v, Color3.fromRGB(255,170,70), o.Name, dist)
                active[o] = true
            end
        end
    end

    for model, v in pairs(ESP) do
        if not active[model] or not model.Parent then
            destroyVisual(v)
            ESP[model] = nil
        end
    end

    updateChams()
end)

-- ================= ПАНИК-ОЧИСТКА =================
function sAs.panic()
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
    for _, hl in pairs(Chams) do pcall(function() hl:Destroy() end) end
    for model, v in pairs(ESP) do destroyVisual(v) end
    pcall(function() visualGui:Destroy() end)
    pcall(function() sAs.gui:Destroy() end)
end

-- ================= СТАРТ =================
sAs.selectPage("home")
if CAM then CAM.FieldOfView = C.cam_fov end
sAs.mainScale.Scale = C.menu_scale / 100
sAs.main.BackgroundTransparency = C.menu_glass / 100
sAs.applyTheme()
sAs.applyLanguage()
sAs.applyAccent()

print("[sAs_pop] PART 5 OK — ALL 5 PARTS LOADED")