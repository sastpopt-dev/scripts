-- ============================================================
-- sAs_pop PREMIUM — PART 1: CORE / CONFIG / ROOT UI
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

sAs = sAs or {}
sAs.Services = {
    Players = Players, RunService = RunService, UserInputService = UserInputService,
    CoreGui = CoreGui, Lighting = Lighting, Workspace = Workspace,
    HttpService = HttpService, TweenService = TweenService, Stats = Stats,
    LP = LP, CAM = CAM,
}

-- Родитель GUI (CoreGui если доступен, иначе PlayerGui)
local GUIPARENT = (function()
    local ok, cg = pcall(function() return CoreGui end)
    if ok and cg then return cg end
    return LP:WaitForChild("PlayerGui")
end)()
sAs.GUIPARENT = GUIPARENT

-- Чистим старые версии
for _, g in ipairs(GUIPARENT:GetChildren()) do
    if g:IsA("ScreenGui") and (g.Name:sub(1, 6) == "sAs_pop" or g.Name == "sAs_pop_Menu" or g.Name == "sAs_pop_ESP") then
        pcall(function() g:Destroy() end)
    end
end

sAs.hasFS = (typeof(writefile) == "function") and (typeof(readfile) == "function")
sAs.alive = true
sAs.menuOpen = true

-- ================= CONFIG =================
sAs.Config = {
    -- UI
    accent = Color3.fromRGB(235, 68, 68),
    accent2 = Color3.fromRGB(255, 118, 68),
    bg = Color3.fromRGB(16, 16, 23),
    sidebar_bg = Color3.fromRGB(19, 19, 28),
    theme = "Crimson",
    corner = 24,
    glass = 8,
    menu_scale = 100,
    language = "RU",
    hud_visible = true,

    -- Движение / Главная / Прочее
    speedhack = false,
    speed = 22,
    noclip = false,
    fullbright = false,
    cam_fov = 90,

    -- ESP (Визуал)
    esp_players = true,
    esp_monsters = true,
    esp_loot = false,
    esp_sellers = false,
    esp_crates = false,
    esp_size = 100,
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

    -- Аим
    aim = false,
    aim_players = true,
    aim_monsters = false,
    aim_part = 1,
    aim_hold = false,
    aim_circle = true,
    aim_fov = 90,
    aim_smooth = 5,
    aim_max_dist = 500,
    aim_vis_check = false,
    aim_team_check = false,

    -- Доп. движение
    jumphack = false,
    jump_power = 80,
    inf_jump = false,
    fly = false,
    fly_speed = 60,

    -- Мир / Эффекты
    light_brightness = 3,
    effects_enabled = false,
    effect_type = 1, -- 1 firefly, 2 spark, 3 aura
}
local Config = sAs.Config

-- ================= ЛОКАЛИЗАЦИЯ =================
sAs.L = {
    RU = {
        home="Главная", visuals="Визуал", aim="Аим", misc="Прочее", configs="Конфиги", settings="Настройки",
        search="Поиск функций...", ver="v6 • Neverlose style",
        move="ДВИЖЕНИЕ", camera="КАМЕРА", misc_card="ПРОЧЕЕ",
        speedhack="Спидхак", noclip="NoClip", speed="Скорость",
        fov="FOV", fullbright="FullBright",
        esp="ESP", esp_players="ESP игроки", esp_monsters="ESP монстры",
        esp_loot="ESP лут", esp_sellers="ESP продавцы", esp_size="Размер ESP",
        chams="CHAMS", chams_en="Включить Chams", chams_players="Chams игроки",
        chams_monsters="Chams монстры", chams_range="Дальность",
        aim_card="АИМ", aim_en="Включить аим", aim_circle="Круг аима",
        aim_smooth="Плавность", aim_fov="FOV",
        world="МИР", esp_boxes="ESP ящики", waypoints="Метки",
        extra="ГИБКИЕ НАСТРОЙКИ", extra_sub="Дополнительно",
        esp_crates="ESP ящики (Crates)", esp_box="Рамка ESP", esp_bg="Фон-плашка",
        esp_glow="Градиент-свечение", esp_health="Полоска HP", esp_name="Ник",
        esp_dist="Дистанция", esp_hp_text="Текст HP", esp_skeleton="Скелет (из игры)",
        esp_tracers="Трейсеры", tracer_pos="Позиция трейсера",
        tracer_thick="Толщина трейсера", skel_thick="Толщина скелета",
        box_thick="Толщина рамки", esp_max_dist="Макс. дистанция ESP",
        esp_team_check="Игнор тиммейтов", waypoint_radius="Радиус стрелок",
        chams_range_flex="Дальность Chams", chams_max="Лимит целей Chams",
        chams_fill="Прозрачность заливки", chams_outline="Контур Chams",
        chams_ontop="Поверх всего (AlwaysOnTop)", chams_hp="Цвет по HP",
        light_bright="Яркость мира", aim_pl="Цели: игроки", aim_mon="Цели: монстры",
        aim_part="Часть тела", aim_hold="Режим удержания (Hold)",
        aim_max_dist="Макс. дистанция аима", aim_vis="Проверка видимости",
        aim_team="Игнор тиммейтов", jumphack="Прыжок (JumpPower)",
        jump_power="Сила прыжка", inf_jump="Infinite Jump", fly="Fly (полёт)",
        fly_speed="Скорость полёта", effects_en="Эффекты", effect_type="Тип эффекта",
        cfg_card="МЕНЕДЖЕР КОНФИГОВ", cfg_ph="Название конфига...",
        cfg_save="Сохранить", cfg_load="Загрузить", cfg_del="Удалить",
        cfg_create="+ Создать конфиг", cfg_saved="сохранён",
        io_card="ЭКСПОРТ / ИМПОРТ", io_exp="Экспорт в буфер", io_imp="Импорт из буфера",
        themes_card="ТЕМЫ ОФОРМЛЕНИЯ", lang_card="ЯЗЫК", accent_card="АКЦЕНТНЫЙ ЦВЕТ",
        rus="Русский", eng="English",
        t_low="Низ экрана", t_center="Центр экрана", t_top="Верх экрана",
        p_head="Голова", p_torso="Торс", p_near="Ближайшая",
        e_firefly="Светлячки", e_spark="Искры", e_aura="Аура",
    },
    EN = {
        home="Home", visuals="Visuals", aim="Aim", misc="Misc", configs="Configs", settings="Settings",
        search="Search features...", ver="v6 • Neverlose style",
        move="MOVEMENT", camera="CAMERA", misc_card="MISC",
        speedhack="Speedhack", noclip="NoClip", speed="Speed",
        fov="FOV", fullbright="FullBright",
        esp="ESP", esp_players="ESP players", esp_monsters="ESP monsters",
        esp_loot="ESP loot", esp_sellers="ESP sellers", esp_size="ESP size",
        chams="CHAMS", chams_en="Enable Chams", chams_players="Chams players",
        chams_monsters="Chams monsters", chams_range="Range",
        aim_card="AIM", aim_en="Enable aim", aim_circle="Aim circle",
        aim_smooth="Smoothness", aim_fov="FOV",
        world="WORLD", esp_boxes="ESP boxes", waypoints="Waypoints",
        extra="FLEXIBLE SETTINGS", extra_sub="Additional",
        esp_crates="ESP crates", esp_box="Box", esp_bg="Box fill",
        esp_glow="Gradient glow", esp_health="HP bar", esp_name="Name",
        esp_dist="Distance", esp_hp_text="HP text", esp_skeleton="Skeleton (in-game)",
        esp_tracers="Tracers", tracer_pos="Tracer origin",
        tracer_thick="Tracer thickness", skel_thick="Skeleton thickness",
        box_thick="Box thickness", esp_max_dist="ESP max distance",
        esp_team_check="Ignore teammates", waypoint_radius="Waypoint radius",
        chams_range_flex="Chams range", chams_max="Chams target limit",
        chams_fill="Fill transparency", chams_outline="Chams outline",
        chams_ontop="AlwaysOnTop", chams_hp="Health-based color",
        light_bright="World brightness", aim_pl="Target: players", aim_mon="Target: monsters",
        aim_part="Hit part", aim_hold="Hold mode",
        aim_max_dist="Aim max distance", aim_vis="Visibility check",
        aim_team="Ignore teammates", jumphack="JumpPower override",
        jump_power="Jump power", inf_jump="Infinite Jump", fly="Fly",
        fly_speed="Fly speed", effects_en="Effects", effect_type="Effect type",
        cfg_card="CONFIG MANAGER", cfg_ph="Config name...",
        cfg_save="Save", cfg_load="Load", cfg_del="Delete",
        cfg_create="+ Create config", cfg_saved="saved",
        io_card="EXPORT / IMPORT", io_exp="Export to clipboard", io_imp="Import from clipboard",
        themes_card="THEMES", lang_card="LANGUAGE", accent_card="ACCENT COLOR",
        rus="Русский", eng="English",
        t_low="Bottom", t_center="Center", t_top="Top",
        p_head="Head", p_torso="Torso", p_near="Nearest",
        e_firefly="Fireflies", e_spark="Sparks", e_aura="Aura",
    }
}

function sAs.tr(k)
    local t = sAs.L[Config.language] or sAs.L.RU
    return t[k] or k
end

sAs.langRefs = {}
function sAs.regText(obj, key, prefix)
    if prefix then obj:SetAttribute("Prefix", prefix) end
    table.insert(sAs.langRefs, { obj = obj, key = key })
    return obj
end

-- ================= УТИЛИТЫ =================
function sAs.mk(class, props, parent)
    local o = Instance.new(class)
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
    local tween = TweenService:Create(obj, ti, props)
    tween:Play()
    return tween
end

function sAs.addBtnFx(btn)
    local sc = sAs.mk("UIScale", { Scale = 1 }, btn)
    btn.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            sAs.tw(sc, 0.06, { Scale = 0.96 })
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

-- Главное окно (1:1 пропорции 780x470)
sAs.main = sAs.mk("Frame", {
    Name = "Main",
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
sAs.mainStroke = sAs.stroke(main, Color3.fromRGB(255,255,255), 0.85, 1.4)
sAs.mainGrad = sAs.gradient(sAs.mainStroke, Config.accent, Config.accent2, 45)
sAs.mainScale = sAs.mk("UIScale", { Scale = Config.menu_scale / 100 }, main)

-- ================= SIDEBAR =================
local sidebar = sAs.mk("Frame", {
    Size = UDim2.new(0, 155, 1, 0),
    BackgroundColor3 = Config.sidebar_bg,
    BackgroundTransparency = 0.08,
    BorderSizePixel = 0,
}, main)
sAs.sidebar = sidebar
sAs.corner(sidebar, Config.corner)
sAs.stroke(sidebar, Color3.fromRGB(255,255,255), 0.93, 1)

-- Бренд
local brand = sAs.mk("Frame", {
    Size = UDim2.new(1, -20, 0, 42),
    Position = UDim2.new(0, 10, 0, 10),
    BackgroundTransparency = 1,
}, sidebar)

local bdot = sAs.mk("Frame", {
    Size = UDim2.new(0, 24, 0, 24),
    Position = UDim2.new(0, 0, 0.5, -12),
    BackgroundColor3 = Config.accent,
    BorderSizePixel = 0,
}, brand)
sAs.bdot = bdot
sAs.corner(bdot, 7)
sAs.bdotGrad = sAs.gradient(bdot, Config.accent, Config.accent2, 45)

sAs.mk("TextLabel", {
    Size = UDim2.new(1,0,1,0), BackgroundTransparency = 1, Text = "S",
    Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = Color3.new(1,1,1),
}, bdot)

sAs.mk("TextLabel", {
    Size = UDim2.new(1, -30, 0, 14), Position = UDim2.new(0, 30, 0, 3),
    BackgroundTransparency = 1, Text = "sAs_pop",
    Font = Enum.Font.GothamBold, TextSize = 14,
    TextColor3 = Color3.fromRGB(245,247,252), TextXAlignment = Enum.TextXAlignment.Left,
}, brand)
sAs.mk("TextLabel", {
    Size = UDim2.new(1, -30, 0, 10), Position = UDim2.new(0, 30, 0, 20),
    BackgroundTransparency = 1, Text = "PREMIUM",
    Font = Enum.Font.GothamMedium, TextSize = 8,
    TextColor3 = Color3.fromRGB(140,146,165), TextXAlignment = Enum.TextXAlignment.Left,
}, brand)

sAs.navList = sAs.mk("Frame", {
    Size = UDim2.new(1, -20, 1, -70),
    Position = UDim2.new(0, 10, 0, 58),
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
    BackgroundColor3 = Config.accent,
    BackgroundTransparency = 0.12,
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
        sAs.tw(sAs.navHighlight, 0.2, { Position = UDim2.new(0, 0, 0, b.Position.Y.Offset) }, Enum.EasingStyle.Quint)
    end
    for n, btn in pairs(sAs.navButtons) do
        local active = (n == name)
        sAs.tw(btn, 0.16, { TextColor3 = active and Color3.fromRGB(255,255,255) or Color3.fromRGB(150,158,180) })
    end

    if old and old ~= name and sAs.pages[old] then
        sAs.pages[old].Visible = false
    end
    local np = sAs.pages[name]
    if np then
        np.Visible = true
        np.Position = UDim2.new(0, 10, 0, 0)
        sAs.tw(np, 0.18, { Position = UDim2.new(0, 0, 0, 0) }, Enum.EasingStyle.Quint)
    end
    if sAs.applySearch then sAs.applySearch() end
end

for i, key in ipairs(sAs.pageKeys) do
    local btn = sAs.mk("TextButton", {
        Size = UDim2.new(1, 0, 0, 34),
        Position = UDim2.new(0, 0, 0, (i-1)*38),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = "   " .. sAs.tr(key),
        TextColor3 = Color3.fromRGB(150,158,180),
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
    sAs.regText(btn, key, "   ")

    -- Маленькая иконка слева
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
    Size = UDim2.new(1, 0, 0, 16), Position = UDim2.new(0, 14, 1, -22),
    BackgroundTransparency = 1, Text = sAs.tr("ver"),
    TextColor3 = Color3.fromRGB(95,105,135), Font = Enum.Font.Gotham, TextSize = 9,
    TextXAlignment = Enum.TextXAlignment.Left, Parent = sidebar,
})
sAs.regText(verLbl, "ver")

-- ================= TOPBAR =================
sAs.topbar = sAs.mk("Frame", {
    Size = UDim2.new(1, -155, 0, 48),
    Position = UDim2.new(0, 155, 0, 0),
    BackgroundTransparency = 1,
    ZIndex = 10,
}, main)

local dragArea = sAs.mk("Frame", {
    Size = UDim2.new(1, -320, 1, 0),
    Position = UDim2.new(0, 0, 0, 0),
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
    TextSize = 14,
    TextXAlignment = Enum.TextXAlignment.Left,
    ZIndex = 11,
}, dragArea)
sAs.regText(sAs.pageTitleRef, "home")

sAs.searchBox = sAs.mk("TextBox", {
    Size = UDim2.new(0, 180, 0, 28),
    Position = UDim2.new(1, -270, 0.5, -14),
    BackgroundColor3 = Color3.fromRGB(26, 26, 38),
    BackgroundTransparency = 0.15,
    BorderSizePixel = 0,
    Text = "",
    PlaceholderText = sAs.tr("search"),
    PlaceholderColor3 = Color3.fromRGB(110,118,145),
    TextColor3 = Color3.new(1,1,1),
    Font = Enum.Font.Gotham,
    TextSize = 11,
    ClearTextOnFocus = false,
    ZIndex = 11,
}, sAs.topbar)
sAs.corner(sAs.searchBox, 8)

-- Кнопки сверху: свернуть и закрыть
sAs.minBtn = sAs.mk("TextButton", {
    Size = UDim2.new(0, 28, 0, 28),
    Position = UDim2.new(1, -66, 0.5, -14),
    BackgroundColor3 = Color3.fromRGB(35, 35, 52),
    BackgroundTransparency = 0.15,
    Text = "—",
    TextColor3 = Color3.fromRGB(210,215,240),
    Font = Enum.Font.GothamBold,
    TextSize = 14,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    ZIndex = 30,
}, main)
sAs.corner(sAs.minBtn, 8)
sAs.stroke(sAs.minBtn, Color3.fromRGB(100,110,165), 0.8, 1)
sAs.addBtnFx(sAs.minBtn)

sAs.closeBtn = sAs.mk("TextButton", {
    Size = UDim2.new(0, 28, 0, 28),
    Position = UDim2.new(1, -34, 0.5, -14),
    BackgroundColor3 = Color3.fromRGB(110, 32, 42),
    BackgroundTransparency = 0.15,
    Text = "×",
    TextColor3 = Color3.fromRGB(255,220,225),
    Font = Enum.Font.GothamBold,
    TextSize = 17,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    ZIndex = 30,
}, main)
sAs.corner(sAs.closeBtn, 8)
sAs.stroke(sAs.closeBtn, Color3.fromRGB(255,100,110), 0.65, 1)
sAs.addBtnFx(sAs.closeBtn)

-- Открытие / закрытие
function sAs.setMenuOpen(open)
    sAs.menuOpen = open
    local base = Config.menu_scale / 100
    if open then
        main.Visible = true
        sAs.mainScale.Scale = base * 0.86
        main.BackgroundTransparency = 0.78
        sAs.tw(sAs.mainScale, 0.2, { Scale = base }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        sAs.tw(main, 0.2, { BackgroundTransparency = Config.glass / 100 })
    else
        sAs.tw(sAs.mainScale, 0.16, { Scale = base * 0.86 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
        sAs.tw(main, 0.16, { BackgroundTransparency = 0.8 })
        task.delay(0.16, function()
            if not sAs.menuOpen and sAs.alive then main.Visible = false end
        end)
    end
end

sAs.minBtn.MouseButton1Click:Connect(function() sAs.setMenuOpen(false) end)
sAs.closeBtn.MouseButton1Click:Connect(function() sAs.setMenuOpen(false) end)

-- ================= CONTENT AREA =================
sAs.content = sAs.mk("Frame", {
    Size = UDim2.new(1, -175, 1, -60),
    Position = UDim2.new(0, 165, 0, 50),
    BackgroundTransparency = 1,
    ClipsDescendants = true,
}, main)

sAs.searchEntries = {}
function sAs.registerSearch(row, text, card, page)
    table.insert(sAs.searchEntries, { row = row, text = string.lower(text), card = card, page = page })
end

print("[sAs_pop] PART 1 loaded")
-- ============================================================
-- sAs_pop PREMIUM — PART 2: UI COMPONENTS
-- ============================================================
local Config = sAs.Config
local tr = sAs.tr
local mk = sAs.mk
local corner = sAs.corner
local stroke = sAs.stroke
local gradient = sAs.gradient
local tw = sAs.tw
local addBtnFx = sAs.addBtnFx

-- Страница без CanvasGroup (обычный Frame — 100% работает на мобиле)
function sAs.createPage(name)
    local page = mk("Frame", {
        Name = name,
        Size = UDim2.new(1, 0, 1, 0),
        Position = UDim2.new(0, 0, 0, 0),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Visible = false,
    }, sAs.content)
    sAs.pages[name] = page
    return page
end

-- Карточка 1:1 как на скрине
function sAs.makeCard(parent, pageName, titleKey, x, y, w, h)
    local card = mk("Frame", {
        Size = UDim2.new(0, w, 0, h),
        Position = UDim2.new(0, x, 0, y),
        BackgroundColor3 = Color3.fromRGB(24, 24, 35),
        BackgroundTransparency = 0.12,
        BorderSizePixel = 0,
    }, parent)
    corner(card, 12)
    stroke(card, Color3.fromRGB(65, 68, 95), 0.55, 1)

    local lbl = mk("TextLabel", {
        Size = UDim2.new(1, -20, 0, 18),
        Position = UDim2.new(0, 12, 0, 7),
        BackgroundTransparency = 1,
        Text = "▎ " .. tr(titleKey),
        TextColor3 = Color3.fromRGB(175, 182, 210),
        Font = Enum.Font.GothamBold,
        TextSize = 9,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, card)
    sAs.regText(lbl, titleKey, "▎ ")
    return card
end

-- Реестр UI
sAs.UI = { toggles = {}, sliders = {}, cycles = {}, buttons = {} }

function sAs.refreshToggleVisual(key)
    local e = sAs.UI.toggles[key]
    if not e then return end
    local on = Config[key] and true or false
    e.track.BackgroundColor3 = on and Config.accent or Color3.fromRGB(46, 48, 68)
    e.knob.Position = on and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)
    if e.dot then
        e.dot.BackgroundTransparency = on and 0 or 0.25
    end
end

function sAs.syncAllUI()
    for k in pairs(sAs.UI.toggles) do sAs.refreshToggleVisual(k) end
    for k, e in pairs(sAs.UI.sliders) do e.set(Config[k], false) end
    for k, e in pairs(sAs.UI.cycles) do e.refresh(false) end
end

-- Тумблер (с опциональной цветной точкой как на скрине ESP/Chams)
function sAs.makeToggle(parent, pageName, labelKey, y, key, onChange, dotColor)
    local row = mk("Frame", {
        Size = UDim2.new(1, -20, 0, 26),
        Position = UDim2.new(0, 10, 0, y),
        BackgroundTransparency = 1,
    }, parent)

    local lbl = mk("TextLabel", {
        Size = UDim2.new(1, -78, 1, 0),
        BackgroundTransparency = 1,
        Text = tr(labelKey),
        TextColor3 = Color3.fromRGB(205, 212, 232),
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row)
    sAs.regText(lbl, labelKey)

    local dot = nil
    if dotColor then
        dot = mk("Frame", {
            Size = UDim2.new(0, 11, 0, 11),
            Position = UDim2.new(1, -56, 0.5, -5.5),
            BackgroundColor3 = dotColor,
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
        }, row)
        corner(dot, 3)
    end

    local track = mk("Frame", {
        Size = UDim2.new(0, 38, 0, 20),
        Position = UDim2.new(1, -38, 0.5, -10),
        BackgroundColor3 = Color3.fromRGB(46, 48, 68),
        BorderSizePixel = 0,
    }, row)
    corner(track, 10)

    local knob = mk("Frame", {
        Size = UDim2.new(0, 16, 0, 16),
        Position = UDim2.new(0, 2, 0.5, -8),
        BackgroundColor3 = Color3.fromRGB(235, 238, 250),
        BorderSizePixel = 0,
    }, track)
    corner(knob, 8)

    sAs.UI.toggles[key] = { track = track, knob = knob, row = row, dot = dot }
    sAs.refreshToggleVisual(key)

    local btn = mk("TextButton", {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
    }, row)

    btn.MouseButton1Click:Connect(function()
        Config[key] = not Config[key]
        local on = Config[key] and true or false
        tw(track, 0.15, { BackgroundColor3 = on and Config.accent or Color3.fromRGB(46, 48, 68) })
        tw(knob, 0.16, { Position = on and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        sAs.refreshToggleVisual(key)
        if onChange then onChange(on) end
    end)

    if pageName and sAs.registerSearch then
        sAs.registerSearch(row, tr(labelKey), parent, pageName)
    end
    return row
end

-- Слайдер 1:1 (тонкая линия, оранжево-красное значение, бегунок)
function sAs.makeSlider(parent, pageName, labelKey, y, min, max, key, onChange, isFloat)
    local row = mk("Frame", {
        Size = UDim2.new(1, -20, 0, 38),
        Position = UDim2.new(0, 10, 0, y),
        BackgroundTransparency = 1,
    }, parent)

    local lbl = mk("TextLabel", {
        Size = UDim2.new(1, -56, 0, 18),
        BackgroundTransparency = 1,
        Text = tr(labelKey),
        TextColor3 = Color3.fromRGB(205, 212, 232),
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
        TextColor3 = Config.accent,
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Right,
    }, row)

    local track = mk("Frame", {
        Size = UDim2.new(1, 0, 0, 4),
        Position = UDim2.new(0, 0, 0, 28),
        BackgroundColor3 = Color3.fromRGB(46, 48, 68),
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
        Size = UDim2.new(0, 10, 0, 10),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new((Config[key]-min)/(max-min), 0, 0.5, 0),
        BackgroundColor3 = Config.accent,
        BorderSizePixel = 0,
    }, track)
    corner(knob, 5)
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

    sAs.UI.sliders[key] = { row = row, set = setValue, fill = fill, fillGrad = fillGrad, valLabel = valLabel }
    setValue(Config[key], false)

    local dragging = false
    local function setFromX(x)
        local rel = math.clamp((x - track.AbsolutePosition.X) / math.max(track.AbsoluteSize.X, 1), 0, 1)
        setValue(min + (max - min) * rel, true)
    end

    hit.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            tw(knobScale, 0.1, { Scale = 1.5 })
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

    if pageName and sAs.registerSearch then
        sAs.registerSearch(row, tr(labelKey), parent, pageName)
    end
    return row
end

-- Циклический переключатель
function sAs.makeCycle(parent, pageName, labelKey, y, key, options, onChange)
    local row = mk("Frame", {
        Size = UDim2.new(1, -20, 0, 26),
        Position = UDim2.new(0, 10, 0, y),
        BackgroundTransparency = 1,
    }, parent)

    local lbl = mk("TextLabel", {
        Size = UDim2.new(1, -100, 1, 0),
        BackgroundTransparency = 1,
        Text = tr(labelKey),
        TextColor3 = Color3.fromRGB(205, 212, 232),
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row)
    sAs.regText(lbl, labelKey)

    local btn = mk("TextButton", {
        Size = UDim2.new(0, 88, 0, 22),
        Position = UDim2.new(1, -88, 0.5, -11),
        BackgroundColor3 = Color3.fromRGB(32, 34, 50),
        BackgroundTransparency = 0.1,
        Text = "",
        TextColor3 = Color3.fromRGB(230, 235, 255),
        Font = Enum.Font.Gotham,
        TextSize = 10,
        BorderSizePixel = 0,
        AutoButtonColor = false,
    }, row)
    corner(btn, 7)
    stroke(btn, Color3.fromRGB(90, 100, 150), 0.75, 1)
    addBtnFx(btn)

    local function refresh()
        local idx = Config[key] or 1
        local opt = options[idx] or options[1]
        btn.Text = tr(opt[1])
    end
    sAs.UI.cycles[key] = { refresh = refresh, btn = btn }
    refresh()

    btn.MouseButton1Click:Connect(function()
        local n = #options
        Config[key] = ((Config[key] or 1) % n) + 1
        refresh()
        if onChange then onChange(Config[key]) end
    end)

    if pageName and sAs.registerSearch then
        sAs.registerSearch(row, tr(labelKey), parent, pageName)
    end
    return row
end

-- Кнопка
function sAs.makeButton(parent, textKey, x, y, w, h, cb, rawText, accentBtn)
    local b = mk("TextButton", {
        Size = UDim2.new(0, w, 0, h),
        Position = UDim2.new(0, x, 0, y),
        BackgroundColor3 = accentBtn and Config.accent or Color3.fromRGB(32, 34, 50),
        BackgroundTransparency = 0.1,
        Text = rawText or tr(textKey),
        TextColor3 = accentBtn and Color3.new(1,1,1) or Color3.fromRGB(215, 222, 245),
        Font = Enum.Font.Gotham,
        TextSize = 11,
        BorderSizePixel = 0,
        AutoButtonColor = false,
    }, parent)
    corner(b, 8)
    if not accentBtn then
        stroke(b, Color3.fromRGB(90, 100, 150), 0.75, 1)
    end
    addBtnFx(b)
    b.MouseButton1Click:Connect(cb or function() end)
    if not rawText and textKey then sAs.regText(b, textKey) end
    return b
end

-- Применение акцента
function sAs.applyAccent()
    local C = sAs.Config
    sAs.mainGrad.Color = ColorSequence.new(C.accent, C.accent2)
    sAs.navHighlight.BackgroundColor3 = C.accent
    sAs.navHighlightGrad.Color = ColorSequence.new(C.accent, C.accent2)
    sAs.bdot.BackgroundColor3 = C.accent
    sAs.bdotGrad.Color = ColorSequence.new(C.accent, C.accent2)
    if sAs.floatStroke then
        sAs.floatStroke.Color = C.accent
        sAs.floatStroke.Transparency = 0.55
    end
    if sAs.aimHoldBtn then
        sAs.aimHoldBtn.BackgroundColor3 = C.accent
    end
    for k in pairs(sAs.UI.toggles) do sAs.refreshToggleVisual(k) end
    for _, e in pairs(sAs.UI.sliders) do
        if e.fill then e.fill.BackgroundColor3 = C.accent end
        if e.fillGrad then e.fillGrad.Color = ColorSequence.new(C.accent, C.accent2) end
        if e.valLabel then e.valLabel.TextColor3 = C.accent end
    end
    if sAs.fovStroke then sAs.fovStroke.Color = C.accent end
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
        if e.card then
            e.card.Visible = (q == "") or (cardHas[e.card] == true)
        end
    end
end

sAs.searchBox:GetPropertyChangedSignal("Text"):Connect(function()
    if sAs.applySearch then sAs.applySearch() end
end)

print("[sAs_pop] PART 2 loaded")
-- ============================================================
-- sAs_pop PREMIUM — PART 3: 6 TABS (1:1 LAYOUT) + HUD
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

-- ================= 1. ГЛАВНАЯ (1:1: ДВИЖЕНИЕ + КАМЕРА + доп. ниже) =================
local pHome = sAs.createPage("home")

local moveCard = sAs.makeCard(pHome, "home", "move", 0, 0, 285, 138)
sAs.makeToggle(moveCard, "home", "speedhack", 30, "speedhack")
sAs.makeToggle(moveCard, "home", "noclip", 58, "noclip", function(v)
    if LP.Character then
        for _, p in ipairs(LP.Character:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide = not v end
        end
    end
end)
sAs.makeSlider(moveCard, "home", "speed", 86, 16, 150, "speed")

local camCard = sAs.makeCard(pHome, "home", "camera", 298, 0, 285, 115)
sAs.makeSlider(camCard, "home", "fov", 30, 60, 120, "cam_fov", function(v)
    if CAM then CAM.FieldOfView = v end
end)
sAs.makeToggle(camCard, "home", "fullbright", 70, "fullbright", function(v)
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

-- Доп. карточка внизу Главной (гибкие настройки движения)
local homeExtra = sAs.makeCard(pHome, "home", "extra", 0, 148, 583, 110)
sAs.makeToggle(homeExtra, "home", "jumphack", 30, "jumphack", function(v)
    local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum then
        hum.UseJumpPower = v
        if v then hum.JumpPower = Config.jump_power end
    end
end)
sAs.makeToggle(homeExtra, "home", "inf_jump", 58, "inf_jump")
sAs.makeToggle(homeExtra, "home", "fly", 86, "fly")
sAs.makeSlider(homeExtra, "home", "jump_power", 30, 50, 400, "jump_power", function(v)
    local hum = LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")
    if hum and Config.jumphack then hum.JumpPower = v end
end)

-- ================= 2. ВИЗУАЛ (1:1: ESP + CHAMS + АИМ + МИР) =================
local pVis = sAs.createPage("visuals")

-- ESP
local espCard = sAs.makeCard(pVis, "visuals", "esp", 0, 0, 285, 185)
sAs.makeToggle(espCard, "visuals", "esp_players", 30, "esp_players", nil, Color3.fromRGB(70, 130, 255))
sAs.makeToggle(espCard, "visuals", "esp_monsters", 56, "esp_monsters", nil, Color3.fromRGB(60, 210, 120))
sAs.makeToggle(espCard, "visuals", "esp_loot", 82, "esp_loot", nil, Color3.fromRGB(255, 190, 60))
sAs.makeToggle(espCard, "visuals", "esp_sellers", 108, "esp_sellers", nil, Color3.fromRGB(255, 110, 150))
sAs.makeSlider(espCard, "visuals", "esp_size", 138, 40, 200, "esp_size")

-- CHAMS
local chamsCard = sAs.makeCard(pVis, "visuals", "chams", 298, 0, 285, 165)
sAs.makeToggle(chamsCard, "visuals", "chams_en", 30, "chams")
sAs.makeToggle(chamsCard, "visuals", "chams_players", 56, "chams_players", nil, Color3.fromRGB(70, 130, 255))
sAs.makeToggle(chamsCard, "visuals", "chams_monsters", 82, "chams_monsters", nil, Color3.fromRGB(60, 210, 120))
sAs.makeSlider(chamsCard, "visuals", "chams_range", 118, 50, 1500, "chams_range")

-- АИМ (внутри Визуала как на скрине)
local aimMiniCard = sAs.makeCard(pVis, "visuals", "aim_card", 0, 195, 285, 195)
sAs.makeToggle(aimMiniCard, "visuals", "aim_en", 30, "aim")
sAs.makeToggle(aimMiniCard, "visuals", "aim_circle", 56, "aim_circle")
sAs.makeSlider(aimMiniCard, "visuals", "aim_smooth", 88, 1, 30, "aim_smooth")
sAs.makeSlider(aimMiniCard, "visuals", "aim_fov", 128, 20, 300, "aim_fov")

-- МИР
local worldCard = sAs.makeCard(pVis, "visuals", "world", 298, 175, 285, 110)
sAs.makeToggle(worldCard, "visuals", "esp_boxes", 30, "esp_crates", nil, Color3.fromRGB(255, 170, 70))
sAs.makeToggle(worldCard, "visuals", "waypoints", 60, "waypoints")

-- Доп. визуальные настройки ниже (скелет, трейсеры, waypoints радиус и т.д.)
local visExtra = sAs.makeCard(pVis, "visuals", "extra", 0, 396, 583, 180)
sAs.makeToggle(visExtra, "visuals", "esp_skeleton", 28, "esp_skeleton")
sAs.makeToggle(visExtra, "visuals", "esp_tracers", 54, "esp_tracers")
sAs.makeToggle(visExtra, "visuals", "esp_health", 80, "esp_health")
sAs.makeToggle(visExtra, "visuals", "esp_bg", 106, "esp_bg")
sAs.makeToggle(visExtra, "visuals", "esp_glow", 132, "esp_glow")
sAs.makeToggle(visExtra, "visuals", "chams_outline", 28, "chams_outline")
sAs.makeToggle(visExtra, "visuals", "chams_ontop", 54, "chams_on_top")
sAs.makeCycle(visExtra, "visuals", "tracer_pos", 82, "tracer_pos", {
    {"t_low", 1}, {"t_center", 2}, {"t_top", 3}
})
sAs.makeSlider(visExtra, "visuals", "tracer_thick", 112, 1, 4, "tracer_thick", nil, true)
sAs.makeSlider(visExtra, "visuals", "skel_thick", 112, 1, 4, "skel_thick", nil, true)
sAs.makeSlider(visExtra, "visuals", "waypoint_radius", 148, 80, 300, "waypoint_radius")

-- ================= 3. АИМ (расширенная вкладка) =================
local pAim = sAs.createPage("aim")
local aimCard = sAs.makeCard(pAim, "aim", "aim_card", 0, 0, 285, 220)
sAs.makeToggle(aimCard, "aim", "aim_en", 30, "aim")
sAs.makeToggle(aimCard, "aim", "aim_circle", 56, "aim_circle")
sAs.makeSlider(aimCard, "aim", "aim_smooth", 88, 1, 30, "aim_smooth")
sAs.makeSlider(aimCard, "aim", "aim_fov", 126, 20, 300, "aim_fov")
sAs.makeToggle(aimCard, "aim", "aim_hold", 164, "aim_hold")
sAs.makeToggle(aimCard, "aim", "aim_vis", 190, "aim_vis_check")

local aimExtra = sAs.makeCard(pAim, "aim", "extra", 298, 0, 285, 220)
sAs.makeToggle(aimExtra, "aim", "aim_pl", 30, "aim_players")
sAs.makeToggle(aimExtra, "aim", "aim_mon", 56, "aim_monsters")
sAs.makeToggle(aimExtra, "aim", "aim_team", 82, "aim_team_check")
sAs.makeCycle(aimExtra, "aim", "aim_part", 110, "aim_part", {
    {"p_head", 1}, {"p_torso", 2}, {"p_near", 3}
})
sAs.makeSlider(aimExtra, "aim", "aim_max_dist", 146, 50, 1500, "aim_max_dist")

-- ================= 4. ПРОЧЕЕ (1:1 как на скрине + доп. ниже) =================
local pMisc = sAs.createPage("misc")
local miscCard = sAs.makeCard(pMisc, "misc", "misc_card", 0, 0, 285, 115)
sAs.makeToggle(miscCard, "misc", "fov", 30, "aim_circle")
sAs.makeToggle(miscCard, "misc", "noclip", 58, "noclip", function(v)
    if LP.Character then
        for _, p in ipairs(LP.Character:GetDescendants()) do
            if p:IsA("BasePart") then p.CanCollide = not v end
        end
    end
end)
sAs.makeToggle(miscCard, "misc", "speedhack", 86, "speedhack")

local miscExtra = sAs.makeCard(pMisc, "misc", "extra", 0, 128, 285, 140)
sAs.makeToggle(miscExtra, "misc", "fly", 30, "fly")
sAs.makeSlider(miscExtra, "misc", "fly_speed", 62, 10, 250, "fly_speed")
sAs.makeToggle(miscExtra, "misc", "inf_jump", 100, "inf_jump")

-- ================= 5. КОНФИГИ (1:1) =================
local pCfg = sAs.createPage("configs")
local cfgCard = sAs.makeCard(pCfg, "configs", "cfg_card", 0, 0, 360, 250)

sAs.cfgInput = mk("TextBox", {
    Size = UDim2.new(1, -110, 0, 30),
    Position = UDim2.new(0, 12, 0, 34),
    BackgroundColor3 = Color3.fromRGB(28, 30, 44),
    BackgroundTransparency = 0.15,
    PlaceholderText = tr("cfg_ph"),
    PlaceholderColor3 = Color3.fromRGB(110, 118, 145),
    Text = "",
    TextColor3 = Color3.new(1,1,1),
    Font = Enum.Font.Gotham,
    TextSize = 11,
    BorderSizePixel = 0,
    ClearTextOnFocus = false,
}, cfgCard)
corner(sAs.cfgInput, 8)

sAs.cfgs = sAs.cfgs or {}
local cfgListHolder = mk("Frame", {
    Size = UDim2.new(1, -24, 0, 130),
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
    local ok, enc = pcall(function() return sAs.Services.HttpService:JSONEncode(data) end)
    if ok then
        sAs.cfgs[name] = enc
        local ok2, all = pcall(function() return sAs.Services.HttpService:JSONEncode(sAs.cfgs) end)
        if ok2 and sAs.hasFS then pcall(function() writefile("sAs_pop_configs.json", all) end) end
        sAs.refreshCfgList()
    end
end

function sAs.loadConfig(name)
    if not sAs.cfgs[name] then return end
    local ok, dec = pcall(function() return sAs.Services.HttpService:JSONDecode(sAs.cfgs[name]) end)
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
            BackgroundColor3 = Color3.fromRGB(28, 30, 44),
            BackgroundTransparency = 0.35,
            BorderSizePixel = 0,
        }, cfgListHolder)
        corner(row, 7)
        mk("TextLabel", {
            Size = UDim2.new(0, 110, 1, 0),
            Position = UDim2.new(0, 8, 0, 0),
            BackgroundTransparency = 1,
            Text = name,
            TextColor3 = Color3.new(1,1,1),
            Font = Enum.Font.Gotham,
            TextSize = 11,
            TextXAlignment = Enum.TextXAlignment.Left,
        }, row)
        sAs.makeButton(row, "cfg_load", 150, 4, 74, 24, function() sAs.loadConfig(name) end)
        sAs.makeButton(row, "cfg_del", 232, 4, 68, 24, function()
            sAs.cfgs[name] = nil
            sAs.refreshCfgList()
        end)
    end
end

local saveCfgBtn = sAs.makeButton(cfgCard, "cfg_save", 264, 34, 84, 30, function()
    sAs.saveConfig(sAs.cfgInput.Text ~= "" and sAs.cfgInput.Text or ("Config_" .. os.time()))
end, nil, true)
sAs.regText(saveCfgBtn, "cfg_save")

sAs.makeButton(cfgCard, "cfg_create", 12, 214, 170, 26, function()
    sAs.saveConfig("Config_" .. math.random(100,999))
end)

-- Экспорт/Импорт
local ioCard = sAs.makeCard(pCfg, "configs", "io_card", 374, 0, 209, 115)
sAs.makeButton(ioCard, "io_exp", 12, 32, 185, 28, function()
    local data = {}
    for k, v in pairs(Config) do
        if type(v) ~= "function" then
            if typeof(v) == "Color3" then data[k] = { r=v.R, g=v.G, b=v.B, isColor=true } else data[k] = v end
        end
    end
    local ok, s = pcall(function() return sAs.Services.HttpService:JSONEncode(data) end)
    if ok and setclipboard then pcall(function() setclipboard(s) end) end
end)
sAs.makeButton(ioCard, "io_imp", 12, 68, 185, 28, function()
    if not getclipboard then return end
    local s = getclipboard()
    if not s or s == "" then return end
    local ok, dec = pcall(function() return sAs.Services.HttpService:JSONDecode(s) end)
    if ok and type(dec) == "table" then
        for k, v in pairs(dec) do
            if Config[k] ~= nil then
                if type(v) == "table" and v.isColor then Config[k] = Color3.new(v.r,v.g,v.b) else Config[k] = v end
            end
        end
        sAs.syncAllUI(); sAs.applyAccent()
    end
end)

do
    if sAs.hasFS then
        pcall(function()
            if isfile("sAs_pop_configs.json") then
                sAs.cfgs = sAs.Services.HttpService:JSONDecode(readfile("sAs_pop_configs.json")) or {}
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

-- ================= 6. НАСТРОЙКИ (1:1) =================
local pSet = sAs.createPage("settings")

-- Темы
local themesCard = sAs.makeCard(pSet, "settings", "themes_card", 0, 0, 285, 110)
local themes = {
    {"Midnight", Color3.fromRGB(14, 16, 28), Color3.fromRGB(115, 95, 255)},
    {"Emerald",  Color3.fromRGB(12, 22, 18), Color3.fromRGB(50, 210, 130)},
    {"Crimson",  Color3.fromRGB(16, 16, 23), Color3.fromRGB(235, 68, 68)},
    {"Ice",      Color3.fromRGB(14, 20, 28), Color3.fromRGB(80, 180, 255)},
}
for i, th in ipairs(themes) do
    local b = sAs.makeButton(themesCard, nil, 10 + (i-1)*66, 34, 60, 42, function()
        Config.bg = th[2]
        Config.accent = th[3]
        Config.accent2 = th[3]:Lerp(Color3.new(1,1,1), 0.25)
        sAs.main.BackgroundColor3 = Config.bg
        sAs.applyAccent()
    end, th[1])
    b.TextSize = 10
    b.TextWrapped = true
    if th[1] == Config.theme then
        stroke(b, Config.accent, 0.2, 1.5)
    end
end

-- Язык
local langCard = sAs.makeCard(pSet, "settings", "lang_card", 0, 122, 285, 95)
sAs.makeButton(langCard, "rus", 10, 34, 125, 32, function()
    Config.language = "RU"; sAs.applyLanguage()
end)
sAs.makeButton(langCard, "eng", 144, 34, 125, 32, function()
    Config.language = "EN"; sAs.applyLanguage()
end)

-- Акцентный цвет (8 кружков как на скрине)
local accentCard = sAs.makeCard(pSet, "settings", "accent_card", 298, 0, 285, 110)
local pal = {
    Color3.fromRGB(130, 110, 255), Color3.fromRGB(90, 190, 255), Color3.fromRGB(70, 220, 140),
    Color3.fromRGB(240, 210, 60),  Color3.fromRGB(255, 150, 60), Color3.fromRGB(235, 68, 68),
    Color3.fromRGB(255, 90, 170),  Color3.fromRGB(100, 120, 255),
}
for i, c in ipairs(pal) do
    local colIdx = (i-1) % 7
    local rowIdx = math.floor((i-1) / 7)
    local dot = mk("TextButton", {
        Size = UDim2.new(0, 20, 0, 20),
        Position = UDim2.new(0, 14 + colIdx*26, 0, 34 + rowIdx*26),
        BackgroundColor3 = c,
        Text = "",
        BorderSizePixel = 0,
        AutoButtonColor = false,
    }, accentCard)
    corner(dot, 10)
    sAs.addBtnFx(dot)
    dot.MouseButton1Click:Connect(function()
        Config.accent = c
        Config.accent2 = c:Lerp(Color3.new(1,1,1), 0.25)
        sAs.applyAccent()
    end)
end

-- Доп. настройки окна/стекла
local setExtra = sAs.makeCard(pSet, "settings", "extra", 298, 122, 285, 120)
sAs.makeSlider(setExtra, "settings", "look_glass", 28, 0, 40, "glass", function(v)
    if sAs.menuOpen then sAs.main.BackgroundTransparency = v / 100 end
end, nil)
sAs.makeSlider(setExtra, "settings", "look_scale", 66, 70, 120, "menu_scale", function(v)
    sAs.mainScale.Scale = v / 100
end)

-- ================= HUD & FLOAT =================
sAs.hudFrame = mk("Frame", {
    Size = UDim2.new(0, 270, 0, 22),
    Position = UDim2.new(0.5, -135, 0, 6),
    BackgroundColor3 = Color3.fromRGB(14, 14, 22),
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
    TextColor3 = Color3.fromRGB(185, 200, 255),
    Font = Enum.Font.Gotham,
    TextSize = 10,
}, sAs.hudFrame)

-- Плавающая кнопка вызова
sAs.floatBtn = mk("TextButton", {
    Size = UDim2.new(0, 44, 0, 44),
    Position = UDim2.new(1, -60, 1, -60),
    BackgroundColor3 = Color3.fromRGB(20, 20, 32),
    BackgroundTransparency = 0.12,
    Text = "sAs",
    TextColor3 = Color3.fromRGB(245, 245, 255),
    Font = Enum.Font.GothamBold,
    TextSize = 11,
    BorderSizePixel = 0,
    AutoButtonColor = false,
}, sAs.gui)
corner(sAs.floatBtn, 22)
sAs.floatStroke = stroke(sAs.floatBtn, Config.accent, 0.55, 1.5)
sAs.addBtnFx(sAs.floatBtn)
sAs.floatBtn.MouseButton1Click:Connect(function()
    sAs.setMenuOpen(not sAs.menuOpen)
end)

-- Кнопка AIM Hold
sAs.aimHoldBtn = mk("TextButton", {
    Size = UDim2.new(0, 52, 0, 52),
    Position = UDim2.new(1, -70, 1, -120),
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
corner(sAs.aimHoldBtn, 26)
stroke(sAs.aimHoldBtn, Config.accent, 0.3, 1.5)
sAs.aimHeld = false
sAs.aimHoldBtn.InputBegan:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then sAs.aimHeld = true end
end)
sAs.aimHoldBtn.InputEnded:Connect(function(i)
    if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then sAs.aimHeld = false end
end)

print("[sAs_pop] PART 3 loaded")
-- ============================================================
-- sAs_pop PREMIUM — PART 4: VISUAL ENGINE & MAIN LOOP
-- ============================================================
local Config = sAs.Config
local mk = sAs.mk
local corner = sAs.corner
local stroke = sAs.stroke
local gradient = sAs.gradient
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

-- ================= FOV CIRCLE (Frame, работает везде) =================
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

-- ================= ПРЕДИКАТЫ =================
local function isAliveMob(m)
    local h = m:FindFirstChildOfClass("Humanoid")
    return not (h and h.Health <= 0)
end

local function isSameTeam(plr)
    return LP.Team and plr.Team and LP.Team == plr.Team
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
    return n:find("crate", 1, true) or n:find("chest", 1, true) or n:find("safe", 1, true) or n:find("lootbox", 1, true) or n:find("barrel", 1, true) or n:find("case", 1, true) or n:find("box", 1, true)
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
    local targetPart = model:IsA("BasePart") and model or (model:FindFirstChild("Head") or model:FindFirstChild("HumanoidRootPart") or model:FindFirstChildOfClass("BasePart"))
    if not targetPart then return false end
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances = { ch, model }
    local hit = Workspace:Raycast(lpRoot.Position, targetPart.Position - lpRoot.Position, params)
    if not hit then return true end
    return hit.Instance.Transparency > 0.5
end

-- ================= СКЕЛЕТ =================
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

-- ================= ЛИНИИ И ОБЪЕКТЫ ESP =================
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
    local box = mk("Frame", { BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false, Parent = visualGui })
    corner(box, 3)
    local boxFill = mk("Frame", { Size = UDim2.new(1,0,1,0), BackgroundColor3 = color, BackgroundTransparency = 0.88, BorderSizePixel = 0, Visible = false, Parent = box })
    corner(boxFill, 3)
    local boxStroke = stroke(box, color, 0.15, Config.box_thick)
    local boxGrad = gradient(boxStroke, color, Config.accent2, 45)

    local hpBg = mk("Frame", { Size = UDim2.new(0, 3, 1, 0), Position = UDim2.new(0, -7, 0, 0), BackgroundColor3 = Color3.fromRGB(20,20,30), BackgroundTransparency = 0.3, BorderSizePixel = 0, Visible = false, Parent = box })
    corner(hpBg, 2)
    local hpFill = mk("Frame", { Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = Color3.fromRGB(80, 255, 140), BorderSizePixel = 0, Parent = hpBg })
    corner(hpFill, 2)

    local tag = mk("TextLabel", { Size = UDim2.new(0, 260, 0, 28), BackgroundTransparency = 1, TextColor3 = color, Font = Enum.Font.GothamBold, TextSize = 11, TextStrokeTransparency = 0.2, TextStrokeColor3 = Color3.new(0,0,0), Visible = false, Parent = visualGui })

    local tracer = newLine(visualGui, color, Config.tracer_thick)
    local bones = {}
    for i = 1, 24 do bones[i] = newLine(visualGui, color, Config.skel_thick) end

    local wp = mk("TextLabel", {
        Size = UDim2.new(0, 40, 0, 40), AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = Color3.fromRGB(15,15,25), BackgroundTransparency = 0.25,
        Text = "➤", TextColor3 = color, Font = Enum.Font.GothamBold, TextSize = 20,
        BorderSizePixel = 0, Visible = false, Parent = visualGui,
    })
    corner(wp, 20)
    stroke(wp, color, 0.4, 1.2)

    local wpDist = mk("TextLabel", {
        Size = UDim2.new(0, 70, 0, 16), BackgroundTransparency = 1, Text = "",
        TextColor3 = color, Font = Enum.Font.GothamBold, TextSize = 10,
        TextStrokeTransparency = 0.3, Visible = false, Parent = visualGui,
    })

    return { box = box, fill = boxFill, stroke = boxStroke, grad = boxGrad, hpBg = hpBg, hpFill = hpFill, tag = tag, tracer = tracer, bones = bones, wp = wp, wpDist = wpDist }
end

function sAs.destroyVisual(v)
    for _, obj in ipairs({ v.box, v.tag, v.tracer, v.wp, v.wpDist }) do
        if obj then pcall(function() obj:Destroy() end) end
    end
    for _, b in ipairs(v.bones) do if b then pcall(function() b:Destroy() end) end end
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
        if Config.waypoints then
            local rel = CAM.CFrame:PointToObjectSpace(head.Position)
            local dot = CAM.CFrame.LookVector:Dot(head.Position - CAM.CFrame.Position)
            local rx, uy = rel.X, -rel.Y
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
            v.wpDist.Position = UDim2.new(0, px - 35, 0, py + 22)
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
        w = sz; h = sz; bx = hp.X - w / 2; by = hp.Y - h / 2
    else
        h = math.abs(hp.Y - rp.Y) * (Config.esp_size / 100)
        if h < 4 then h = 4 end
        w = h * 0.52; bx = hp.X - w / 2; by = hp.Y - h * 0.15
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
        v.tag.Position = UDim2.new(0, hp.X - 130, 0, by - 24)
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
        updateLine(v.tracer, origin, Vector2.new(hp.X, hp.Y), Config.tracer_thick, color, true)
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
                local s1, on1 = CAM:WorldToViewportPoint(pair[1].Position)
                local s2, on2 = CAM:WorldToViewportPoint(pair[2].Position)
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

-- ================= СКАНЕР =================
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
                        if isMob(o) then
                            if isAliveMob(o) then table.insert(m, o) end
                        elseif isSeller(o) then table.insert(s, o)
                        elseif isCrate(o) then table.insert(c, o) end
                    elseif o:IsA("BasePart") then
                        if isLoot(o) then table.insert(l, o)
                        elseif isCrate(o) then table.insert(c, o) end
                    end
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
                if not Config.esp_team_check or not isSameTeam(plr) then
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
        local clr = vis and Config.accent or Color3.fromRGB(255, 60, 60)
        if cand.isMonster then
            clr = vis and Color3.fromRGB(80, 255, 150) or Color3.fromRGB(255, 60, 60)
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

    local function checkModel(model, ignoreTeam, plrObj)
        if ignoreTeam and plrObj and isSameTeam(plrObj) then return end
        local head, root = getParts(model)
        if not head or not root then return end
        if (root.Position - camPos).Magnitude > Config.aim_max_dist then return end
        if Config.aim_vis_check and not rayVisible(model) then return end

        local targetPart = head
        if Config.aim_part == 2 then
            targetPart = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("UpperTorso") or model:FindFirstChild("Torso") or head
        elseif Config.aim_part == 3 then
            local spH, spR = CAM:WorldToViewportPoint(head.Position), CAM:WorldToViewportPoint(root.Position)
            if (Vector2.new(spH.X, spH.Y) - center).Magnitude <= (Vector2.new(spR.X, spR.Y) - center).Magnitude then
                targetPart = head
            else
                targetPart = root
            end
        end
        local sp, on = CAM:WorldToViewportPoint(targetPart.Position)
        if on and sp.Z > 0 then
            local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
            if d < bestDist then best = targetPart; bestDist = d end
        end
    end

    if Config.aim_players then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LP and plr.Character then
                checkModel(plr.Character, Config.aim_team_check, plr)
            end
        end
    end
    if Config.aim_monsters then
        for _, m in ipairs(sAs.Monsters) do
            if m and m.Parent and isAliveMob(m) then
                checkModel(m, false, nil)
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
    fpsAccum += dt; fpsFrames += 1
    if fpsAccum >= 0.5 then
        local fps = math.floor(fpsFrames / fpsAccum)
        fpsAccum = 0; fpsFrames = 0
        pcall(function()
            local item = Stats.Network.ServerStatsItem["Data Ping"]
            if item then lastPing = math.floor(item:GetValue() or 0) end
        end)
        if sAs.hudText then
            sAs.hudText.Text = string.format("sAs_pop  |  %d FPS  |  %d ms", fps, lastPing)
        end
    end

    -- FOV круг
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

    -- Аим
    if Config.aim and (not Config.aim_hold or sAs.aimHeld or UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)) then
        local target = findAimTarget()
        if target then
            local smooth = math.clamp(1 - Config.aim_smooth / 32, 0.02, 0.98)
            local camPos = CAM.CFrame.Position
            local dir = target.Position - camPos
            if dir.Magnitude > 0.1 then
                CAM.CFrame = CAM.CFrame:Lerp(CFrame.new(camPos, camPos + dir.Unit), smooth)
            end
        end
    end

    -- Персонаж: Speed / Jump / NoClip / Fly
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
            for p in pairs(restoredCanCollide) do
                if p and p.Parent then p.CanCollide = true end
                restoredCanCollide[p] = nil
            end
        end

        if Config.fly and hrp then
            hrp.Velocity = Vector3.new(0, 0, 0)
            local camCF = CAM.CFrame
            local move = Vector3.new(0, 0, 0)
            if hum and hum.MoveDirection.Magnitude > 0.05 then
                move += hum.MoveDirection * Config.fly_speed
            end
            if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move += Vector3.new(0, Config.fly_speed, 0) end
            if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then move -= Vector3.new(0, Config.fly_speed, 0) end
            hrp.Velocity = move
        end
    end

    -- ESP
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

print("[sAs_pop] ALL 4 PARTS LOADED — 1:1 MENU READY")