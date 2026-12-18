local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local Lighting         = game:GetService("Lighting")
local Workspace        = game:GetService("Workspace")
local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui          = game:GetService("CoreGui")
local HttpService      = game:GetService("HttpService")

local LP  = Players.LocalPlayer
local P   = Players
local CAM = Workspace.CurrentCamera
local L   = Lighting
local RS  = RunService
local TS  = TweenService
local UIS = UserInputService
local FB  = Enum.Font.GothamBold
local FNM = Enum.Font.GothamMedium

local function GetGuiParent()
    local ok, cg = pcall(function() return CoreGui end)
    if ok and cg then return cg end
    return LP:WaitForChild("PlayerGui")
end
local GUIPARENT = GetGuiParent()

local hasFS = (typeof(writefile) == "function") and (typeof(readfile) == "function")
local SAVE_FILE = "sAs_pop_config.json"

local Config = {
    speedhack=false, speed=22, noclip=false,
    fov=90, fullbright=false, nofog=true,
    aim=false, aim_fov=90, aim_smooth=5, aim_circle=true,
    aim_color=Color3.fromRGB(124,92,255),
    tracker=false, tracker_mode="legit", tracker_speed=50,
    tracker_radius=80, tracker_line=false,
    tracker_line_color=Color3.fromRGB(34,211,238),
    tracers=false, tracers_color=Color3.fromRGB(34,211,238),
    tracers_rainbow=false, tracers_style="glow",
    tracers_life=2.0, tracers_width=2, tracers_hitmarker=true,
    p_esp=false, p_color=Color3.fromRGB(0,170,255),
    p_hidden=Color3.fromRGB(255,50,50), p_dist=500,
    p_hp=true, p_glow=true, p_glow_intensity=60,
    esp_show_name=true, esp_show_dist=true, esp_show_hp=true,
    esp_max_dist=500, esp_opacity=0.85, esp_glow=true,
    esp_box_color=Color3.fromRGB(0,170,255),
    esp_name_color=Color3.fromRGB(245,247,250),
    esp_hp_color=Color3.fromRGB(0,255,100),
    esp_hp_bg=Color3.fromRGB(30,30,30),
    esp_glow_color=Color3.fromRGB(0,170,255),
    esp_glow_int=60,
    m_esp=false, m_color=Color3.fromRGB(0,255,120),
    m_dist=500, m_hp=true,
    l_esp=false, l_dist=500,
    s_esp=false, s_color=Color3.fromRGB(0,255,120), s_dist=500,
    boxes_esp=false, boxes_color=Color3.fromRGB(245,158,11),
    waypoints=false,
    chams=false, chams_players=true, chams_monsters=true,
    chams_range=500,
    chams_vis=Color3.fromRGB(0,150,255), chams_hid=Color3.fromRGB(255,50,50),
    chams_color=Color3.fromRGB(0,150,255),
    chams_color_hidden=Color3.fromRGB(255,50,50),
    chams_opacity=0.35,
    chams_outline=true,
    chams_outline_color=Color3.fromRGB(0,150,255),
    chams_pulse=true,
    chams_pulse_speed=1.5,
    chams_transp=0.5,
    fx_enabled=false, fx_mode="sparks",
    fx_show="menu", fx_count=45, fx_size=3,
    fx_glow=50, fx_direction="bottomToTop",
    fx_spawn_area=80, fx_speed=1.0, fx_turbulence=30,
    fx_color_sync=true, fx_color=Color3.fromRGB(124,92,255),
    fx_random=false,
    vignette=false, vignette_color=Color3.fromRGB(0,0,0),
    vignette_intensity=50,
    ripple=false, parallax=false,
    glass_alpha=0.45, glass_blur=24, corner_radius=16,
    menu_scale=1.0, theme="glass", accent="purple",
    language="RU", hud_visible=true,
    _loaded=false,
}

local DEFAULTS = {}
for k,v in pairs(Config) do DEFAULTS[k] = v end

local LOC = {
    RU = {
        title="Главная", visuals="Визуал", aim="Аим", misc="Прочее",
        configs="Конфиги", settings="Настройки",
        section_esp="ESP", section_chams="Chams", section_fx="Частицы",
        section_screen="Экранные эффекты", section_aim="АИМ",
        section_tracker="Авто-трекер", section_tracers="Трейсеры пуль",
        section_move="Движение", section_configs="Менеджер конфигов",
        section_appearance="Внешний вид", section_hud="HUD",
        p_esp="ESP игроки", p_hp="HP-полоса (игроки)", p_glow="Свечение ESP",
        p_glow_intensity="Интенсивность свечения", p_dist="Дистанция ESP",
        esp_show_name="Имя", esp_show_dist="Дистанция", esp_show_hp="HP-полоса",
        esp_max_dist="Макс. дистанция", esp_opacity="Прозрачность рамки",
        esp_box_color="Цвет рамки", esp_name_color="Цвет имени",
        esp_hp_color="Цвет HP", esp_glow_color="Цвет свечения",
        m_esp="ESP монстры", m_hp="HP-полоса (монстры)",
        m_dist="Дистанция монстров", l_esp="ESP лут", s_esp="ESP продавцы",
        boxes_esp="ESP ящики", waypoints="Метки",
        fullbright="FullBright", nofog="Убрать туман",
        chams="Включить Chams", chams_players="Chams игроки",
        chams_monsters="Chams монстры", chams_range="Дальность Chams",
        chams_transp="Прозрачность", chams_outline="Обводка",
        chams_opacity="Прозрачность Chams", chams_pulse="Материализация (пульсация)",
        chams_pulse_speed="Скорость пульсации",
        chams_color="Цвет Chams", chams_outline_color="Цвет обводки",
        fx_enabled="Включить частицы", fx_count="Количество",
        fx_size="Размер", fx_glow="Свечение", fx_speed="Скорость",
        fx_turbulence="Турбулентность",
        vignette="Виньетка", vignette_intensity="Интенсивность виньетки",
        ripple="Touch Ripple", parallax="3D-параллакс",
        aim="Включить аим", aim_fov="FOV аима", aim_smooth="Плавность",
        aim_circle="Круг аима",
        tracker="Авто-трекер цели", tracker_speed="Скорость сопровождения",
        tracker_radius="Зона захвата (px)", tracker_line="Линия до цели",
        tracers="Трейсеры пуль", tracers_rainbow="Радужный градиент",
        tracers_life="Время жизни следа", tracers_width="Толщина линии",
        tracers_hitmarker="Маркер попадания",
        speedhack="Спидхак", speed="Скорость", noclip="NoClip",
        fov="FOV камеры",
        glass_alpha="Прозрачность фона", glass_blur="Сила размытия",
        corner_radius="Скругление углов", menu_scale="Масштаб меню",
        hud_visible="Показывать HUD",
        panic="⛔ Panic Key · выгрузить всё",
        reset="↺ Сбросить настройки",
        profile="Профиль", quick="Быстрые действия",
        status="Premium · активен",
        save="Сохранить", export="Экспорт в буфер",
        import="Импорт из буфера",
        cfg_placeholder="Название конфига...",
        welcome_title="Вас приветствует SusPop Studio",
        welcome_sub="Интерфейс успешно загружен",
        lang_ru="Русский", lang_en="English",
    },
    EN = {
        title="Main", visuals="Visuals", aim="Aim", misc="Misc",
        configs="Configs", settings="Settings",
        section_esp="ESP", section_chams="Chams", section_fx="Particles",
        section_screen="Screen FX", section_aim="AIM",
        section_tracker="Auto-Tracker", section_tracers="Bullet Tracers",
        section_move="Movement", section_configs="Config Manager",
        section_appearance="Appearance", section_hud="HUD",
        p_esp="ESP players", p_hp="HP bar (players)", p_glow="ESP glow",
        p_glow_intensity="Glow intensity", p_dist="ESP distance",
        esp_show_name="Name", esp_show_dist="Distance", esp_show_hp="HP bar",
        esp_max_dist="Max distance", esp_opacity="Box opacity",
        esp_box_color="Box color", esp_name_color="Name color",
        esp_hp_color="HP color", esp_glow_color="Glow color",
        m_esp="ESP monsters", m_hp="HP bar (monsters)",
        m_dist="Monster distance", l_esp="ESP loot", s_esp="ESP sellers",
        boxes_esp="ESP boxes", waypoints="Waypoints",
        fullbright="FullBright", nofog="Remove fog",
        chams="Enable Chams", chams_players="Chams players",
        chams_monsters="Chams monsters", chams_range="Chams range",
        chams_transp="Transparency", chams_outline="Outline",
        chams_opacity="Chams opacity", chams_pulse="Materialize (pulse)",
        chams_pulse_speed="Pulse speed",
        chams_color="Chams color", chams_outline_color="Outline color",
        fx_enabled="Enable particles", fx_count="Count",
        fx_size="Size", fx_glow="Glow", fx_speed="Speed",
        fx_turbulence="Turbulence",
        vignette="Vignette", vignette_intensity="Vignette intensity",
        ripple="Touch Ripple", parallax="3D parallax",
        aim="Enable aim", aim_fov="Aim FOV", aim_smooth="Smoothness",
        aim_circle="Aim circle",
        tracker="Auto-Tracker", tracker_speed="Tracking speed",
        tracker_radius="Lock radius (px)", tracker_line="Target line",
        tracers="Bullet tracers", tracers_rainbow="Rainbow gradient",
        tracers_life="Tracer lifetime", tracers_width="Line width",
        tracers_hitmarker="Hitmarker",
        speedhack="Speedhack", speed="Speed", noclip="NoClip",
        fov="Camera FOV",
        glass_alpha="Background opacity", glass_blur="Blur strength",
        corner_radius="Corner radius", menu_scale="Menu scale",
        hud_visible="Show HUD",
        panic="⛔ Panic Key · unload all",
        reset="↺ Reset settings",
        profile="Profile", quick="Quick actions",
        status="Premium · active",
        save="Save", export="Export to clipboard",
        import="Import from clipboard",
        cfg_placeholder="Config name...",
        welcome_title="Welcome to SusPop Studio",
        welcome_sub="Interface loaded successfully",
        lang_ru="Русский", lang_en="English",
    },
}
local function T(key)
    local lang = LOC[Config.language] or LOC.RU
    return lang[key] or LOC.RU[key] or key
end

local langRefresh = {}
local function bindText(label, key)
    langRefresh[#langRefresh+1] = function() label.Text = T(key) end
end
local function refreshLang()
    for _,f in ipairs(langRefresh) do pcall(f) end
end

local function ser(v)
    if typeof(v) == "Color3" then return {__c=true,r=v.R,g=v.G,b=v.B} end
    return v
end
local function deser(v)
    if type(v) == "table" and v.__c then return Color3.new(v.r,v.g,v.b) end
    return v
end

local function saveConfig()
    if not hasFS then return end
    pcall(function()
        local data = {}
        for k,v in pairs(Config) do
            if k:sub(1,1) ~= "_" then data[k] = ser(v) end
        end
        writefile(SAVE_FILE, HttpService:JSONEncode(data))
    end)
end

local function loadConfig()
    if not hasFS then return end
    pcall(function()
        if not isfile(SAVE_FILE) then return end
        local data = HttpService:JSONDecode(readfile(SAVE_FILE))
        for k,v in pairs(data) do
            if Config[k] ~= nil then Config[k] = deser(v) end
        end
        Config._loaded = true
    end)
end

local function resetConfig()
    for k,v in pairs(DEFAULTS) do
        if k ~= "_loaded" then Config[k] = v end
    end
    saveConfig()
    refreshLang()
end

loadConfig()

local listeners = {}
local function onChange(key, fn) listeners[#listeners+1] = {key=key, fn=fn} end
local function updateConfig(section, key, value)
    if Config[key] == nil then return end
    Config[key] = value
    saveConfig()
    if key == "language" then refreshLang() end
    for _,l in ipairs(listeners) do
        if l.key == key or l.key == "*" then pcall(l.fn, value) end
    end
end

local function showWelcome()
    local gui = Instance.new("ScreenGui")
    gui.Name = "sAs_pop_Welcome"
    gui.ResetOnSpawn = false
    gui.DisplayOrder = 5000
    gui.IgnoreGuiInset = true
    gui.Parent = GUIPARENT

    local backdrop = Instance.new("Frame", gui)
    backdrop.Size = UDim2.fromScale(1, 1)
    backdrop.BackgroundColor3 = Color3.fromRGB(8, 10, 16)
    backdrop.BackgroundTransparency = 0.25
    backdrop.BorderSizePixel = 0
    backdrop.ZIndex = 100
    Instance.new("UIGradient", backdrop).Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(8,10,16)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(20,16,40)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(8,10,16)),
    })

    local card = Instance.new("Frame", backdrop)
    card.AnchorPoint = Vector2.new(0.5, 0.5)
    card.Position = UDim2.fromScale(0.5, 0.5)
    card.Size = UDim2.new(0, 420, 0, 140)
    card.BackgroundColor3 = Color3.fromRGB(14,16,22)
    card.BackgroundTransparency = 0.35
    card.BorderSizePixel = 0
    card.ZIndex = 101
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 20)
    local st = Instance.new("UIStroke", card)
    st.Color = Color3.fromRGB(255,255,255); st.Transparency = 0.8; st.Thickness = 1
    local glow = Instance.new("UIStroke", card)
    glow.Color = Config.aim_color; glow.Transparency = 0.4; glow.Thickness = 2

    local cardScale = Instance.new("UIScale", card)
    cardScale.Scale = 0.92

    local badge = Instance.new("Frame", card)
    badge.Size = UDim2.new(0, 44, 0, 44)
    badge.Position = UDim2.new(0, 20, 0.5, -22)
    badge.BackgroundColor3 = Config.aim_color
    badge.BorderSizePixel = 0
    badge.ZIndex = 102
    Instance.new("UICorner", badge).CornerRadius = UDim.new(0, 12)
    local badgeLbl = Instance.new("TextLabel", badge)
    badgeLbl.Size = UDim2.new(1,0,1,0); badgeLbl.BackgroundTransparency = 1
    badgeLbl.Text = "sAs"; badgeLbl.Font = FB; badgeLbl.TextSize = 13
    badgeLbl.TextColor3 = Color3.new(1,1,1); badgeLbl.ZIndex = 103

    local title = Instance.new("TextLabel", card)
    title.Size = UDim2.new(1,-90,0,26); title.Position = UDim2.new(0,80,0,26)
    title.BackgroundTransparency = 1; title.Text = T("welcome_title")
    title.Font = FB; title.TextSize = 16; title.TextColor3 = Color3.fromRGB(245,247,250)
    title.TextXAlignment = Enum.TextXAlignment.Left; title.ZIndex = 102

    local sub = Instance.new("TextLabel", card)
    sub.Size = UDim2.new(1,-90,0,18); sub.Position = UDim2.new(0,80,0,54)
    sub.BackgroundTransparency = 1; sub.Text = T("welcome_sub")
    sub.Font = FNM; sub.TextSize = 11; sub.TextColor3 = Color3.fromRGB(154,164,178)
    sub.TextXAlignment = Enum.TextXAlignment.Left; sub.ZIndex = 102

    local pb = Instance.new("Frame", card)
    pb.Size = UDim2.new(1,-40,0,4); pb.Position = UDim2.new(0,20,1,-26)
    pb.BackgroundColor3 = Color3.fromRGB(255,255,255); pb.BackgroundTransparency = 0.85
    pb.BorderSizePixel = 0; pb.ZIndex = 102
    Instance.new("UICorner", pb).CornerRadius = UDim.new(1,0)
    local prog = Instance.new("Frame", pb)
    prog.Size = UDim2.new(0,0,1,0); prog.BackgroundColor3 = Config.aim_color
    prog.BorderSizePixel = 0; prog.ZIndex = 103
    Instance.new("UICorner", prog).CornerRadius = UDim.new(1,0)

    TS:Create(cardScale, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
        {Scale = 1.0}):Play()
    TS:Create(prog, TweenInfo.new(2.8), {Size = UDim2.new(1,0,1,0)}):Play()

    local closed = false
    local function close()
        if closed then return end
        closed = true
        TS:Create(backdrop, TweenInfo.new(0.5), {BackgroundTransparency = 1}):Play()
        TS:Create(card, TweenInfo.new(0.4), {BackgroundTransparency = 1}):Play()
        TS:Create(cardScale, TweenInfo.new(0.4), {Scale = 0.92}):Play()
        for _,ch in ipairs(card:GetDescendants()) do
            if ch:IsA("TextLabel") then
                TS:Create(ch, TweenInfo.new(0.3), {TextTransparency = 1}):Play()
            end
        end
        task.delay(0.55, function() gui:Destroy() end)
    end
    backdrop.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or
           input.UserInputType == Enum.UserInputType.Touch then close() end
    end)
    task.delay(3.0, close)
end
showWelcome()
local hudGui = Instance.new("ScreenGui")
hudGui.Name = "sAs_pop_HUD"
hudGui.ResetOnSpawn = false
hudGui.DisplayOrder = 2000
hudGui.Parent = GUIPARENT

local hud = Instance.new("TextButton", hudGui)
hud.Size = UDim2.new(0, 320, 0, 34)
hud.Position = UDim2.new(0.5, -160, 0, 12)
hud.BackgroundColor3 = Color3.fromRGB(14,16,22)
hud.BackgroundTransparency = 0.4
hud.BorderSizePixel = 0; hud.Text = ""; hud.AutoButtonColor = false
hud.Active = true
hud.Visible = Config.hud_visible
Instance.new("UICorner", hud).CornerRadius = UDim.new(0,17)
local hst = Instance.new("UIStroke", hud)
hst.Color = Color3.fromRGB(255,255,255); hst.Transparency = 0.85; hst.Thickness = 1

local dot = Instance.new("Frame", hud)
dot.Size = UDim2.new(0,8,0,8); dot.Position = UDim2.new(0,14,0.5,-4)
dot.BackgroundColor3 = Config.aim_color; dot.BorderSizePixel = 0
Instance.new("UICorner", dot).CornerRadius = UDim.new(1,0)

local logoLbl = Instance.new("TextLabel", hud)
logoLbl.Size = UDim2.new(0,70,1,0); logoLbl.Position = UDim2.new(0,28,0,0)
logoLbl.BackgroundTransparency = 1; logoLbl.Text = "sAs_pop"
logoLbl.Font = FB; logoLbl.TextSize = 11; logoLbl.TextColor3 = Config.aim_color
logoLbl.TextXAlignment = Enum.TextXAlignment.Left

local function mksep(pos)
    local s = Instance.new("TextLabel", hud)
    s.Size = UDim2.new(0,10,1,0); s.Position = UDim2.new(0,pos,0,0)
    s.BackgroundTransparency = 1; s.Text = "|"
    s.TextColor3 = Color3.fromRGB(255,255,255); s.TextTransparency = 0.7
    s.Font = FNM; s.TextSize = 11
    return s
end
mksep(100); mksep(180); mksep(250)

local fpsLbl = Instance.new("TextLabel", hud)
fpsLbl.Size = UDim2.new(0,70,1,0); fpsLbl.Position = UDim2.new(0,112,0,0)
fpsLbl.BackgroundTransparency = 1; fpsLbl.Text = "-- FPS"
fpsLbl.Font = FNM; fpsLbl.TextSize = 11; fpsLbl.TextColor3 = Color3.fromRGB(154,164,178)
fpsLbl.TextXAlignment = Enum.TextXAlignment.Left

local pingLbl = Instance.new("TextLabel", hud)
pingLbl.Size = UDim2.new(0,70,1,0); pingLbl.Position = UDim2.new(0,192,0,0)
pingLbl.BackgroundTransparency = 1; pingLbl.Text = "-- ms"
pingLbl.Font = FNM; pingLbl.TextSize = 11; pingLbl.TextColor3 = Color3.fromRGB(154,164,178)
pingLbl.TextXAlignment = Enum.TextXAlignment.Left

local timeLbl = Instance.new("TextLabel", hud)
timeLbl.Size = UDim2.new(0,60,1,0); timeLbl.Position = UDim2.new(0,260,0,0)
timeLbl.BackgroundTransparency = 1; timeLbl.Text = "--:--:--"
timeLbl.Font = FNM; timeLbl.TextSize = 11; timeLbl.TextColor3 = Color3.fromRGB(245,247,250)
timeLbl.TextXAlignment = Enum.TextXAlignment.Left

local fpsFrames = 0
local fpsTimeStart = tick()
RS.RenderStepped:Connect(function()
    fpsFrames = fpsFrames + 1
    local dt = tick() - fpsTimeStart
    if dt >= 0.5 then
        fpsLbl.Text = tostring(math.floor(fpsFrames/dt + 0.5)) .. " FPS"
        fpsFrames = 0
        fpsTimeStart = tick()
    end
end)

task.spawn(function()
    while task.wait(1) do
        local d = os.date("*t")
        timeLbl.Text = string.format("%02d:%02d:%02d", d.hour, d.min, d.sec)
    end
end)

task.spawn(function()
    while task.wait(2) do
        local t0 = tick()
        RS.Heartbeat:Wait()
        local ms = math.floor((tick() - t0) * 1000)
        pingLbl.Text = tostring(ms) .. " ms"
    end
end)

local menuGui = Instance.new("ScreenGui")
menuGui.Name = "sAs_pop_Menu"
menuGui.ResetOnSpawn = false
menuGui.DisplayOrder = 1500
menuGui.Parent = GUIPARENT

local main = Instance.new("Frame", menuGui)
main.Size = UDim2.new(0, 880, 0, 560)
main.Position = UDim2.new(0.5, -440, 0.5, -280)
main.BackgroundColor3 = Color3.fromRGB(14,16,22)
main.BackgroundTransparency = 0.45
main.BorderSizePixel = 0
main.ClipsDescendants = true
Instance.new("UICorner", main).CornerRadius = UDim.new(0,16)
local mainSt = Instance.new("UIStroke", main)
mainSt.Color = Color3.fromRGB(255,255,255); mainSt.Transparency = 0.85; mainSt.Thickness = 1

local menuVisible = true
hud.MouseButton1Click:Connect(function()
    menuVisible = not menuVisible
    main.Visible = menuVisible
    dot.BackgroundColor3 = menuVisible and Config.aim_color or Color3.fromRGB(120,120,130)
end)
local sidebar = Instance.new("Frame", main)
sidebar.Size = UDim2.new(0, 190, 1, 0)
sidebar.BackgroundColor3 = Color3.fromRGB(255,255,255)
sidebar.BackgroundTransparency = 0.98
sidebar.BorderSizePixel = 0
Instance.new("UICorner", sidebar).CornerRadius = UDim.new(0,16)

local brand = Instance.new("Frame", sidebar)
brand.Size = UDim2.new(1,-20,0,54); brand.Position = UDim2.new(0,10,0,10)
brand.BackgroundTransparency = 1
local bd = Instance.new("Frame", brand)
bd.Size = UDim2.new(0,30,0,30); bd.Position = UDim2.new(0,0,0.5,-15)
bd.BackgroundColor3 = Config.aim_color; bd.BorderSizePixel = 0
Instance.new("UICorner", bd).CornerRadius = UDim.new(0,9)
local bl = Instance.new("TextLabel", brand)
bl.Size = UDim2.new(1,-40,1,0); bl.Position = UDim2.new(0,40,0,0)
bl.BackgroundTransparency = 1; bl.Text = "sAs_pop"
bl.Font = FB; bl.TextSize = 14; bl.TextColor3 = Color3.fromRGB(245,247,250)
bl.TextXAlignment = Enum.TextXAlignment.Left

local nav = Instance.new("Frame", sidebar)
nav.Size = UDim2.new(1,-16,1,-80); nav.Position = UDim2.new(0,8,0,70)
nav.BackgroundTransparency = 1
local navLayout = Instance.new("UIListLayout", nav)
navLayout.Padding = UDim.new(0,4); navLayout.SortOrder = Enum.SortOrder.LayoutOrder

local pagesHolder = Instance.new("Frame", main)
pagesHolder.Size = UDim2.new(1,-190,1,0); pagesHolder.Position = UDim2.new(0,190,0,0)
pagesHolder.BackgroundTransparency = 1

local pages = {}
local tabsList = {"main","visuals","aim","misc","configs","settings"}
local tabBtns = {}
local tabLabels = {main="title",visuals="visuals",aim="aim",misc="misc",configs="configs",settings="settings"}
local currentTab = "visuals"

local function switchTab(id)
    currentTab = id
    for tid,p in pairs(pages) do p.Visible = (tid == id) end
    for tid,btn in pairs(tabBtns) do
        local active = (tid == id)
        btn.BackgroundTransparency = active and 0.75 or 1
        btn.TextColor3 = active and Color3.fromRGB(255,255,255) or Color3.fromRGB(154,164,178)
    end
end

for i,id in ipairs(tabsList) do
    local btn = Instance.new("TextButton", nav)
    btn.Size = UDim2.new(1,0,0,38)
    btn.BackgroundTransparency = 1
    btn.BackgroundColor3 = Config.aim_color
    btn.Text = T(tabLabels[id])
    btn.Font = FNM; btn.TextSize = 12
    btn.TextColor3 = Color3.fromRGB(154,164,178)
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.AutoButtonColor = false
    btn.LayoutOrder = i
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0,10)
    btn.MouseButton1Click:Connect(function() switchTab(id) end)
    tabBtns[id] = btn
    bindText(btn, tabLabels[id])

    local page = Instance.new("ScrollingFrame", pagesHolder)
    page.Size = UDim2.new(1,0,1,0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 2
    page.CanvasSize = UDim2.new(0,0,0,0)
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.Visible = (id == currentTab)
    local pl = Instance.new("UIListLayout", page)
    pl.Padding = UDim.new(0,8); pl.SortOrder = Enum.SortOrder.LayoutOrder
    pages[id] = page
end
local function Section(parent, key)
    local f = Instance.new("Frame", parent)
    f.Size = UDim2.new(1,0,0,24); f.BackgroundTransparency = 1
    local l = Instance.new("TextLabel", f)
    l.Size = UDim2.new(1,0,1,0); l.BackgroundTransparency = 1
    l.Text = string.upper(T(key))
    l.Font = FB; l.TextSize = 10
    l.TextColor3 = Color3.fromRGB(154,164,178)
    l.TextXAlignment = Enum.TextXAlignment.Left
    bindText(l, key)
    return f
end

local function makeToggle(parent, key, labelKey)
    local card = Instance.new("Frame", parent)
    card.Size = UDim2.new(1,0,0,38)
    card.BackgroundColor3 = Color3.fromRGB(255,255,255)
    card.BackgroundTransparency = 0.96
    card.BorderSizePixel = 0
    Instance.new("UICorner", card).CornerRadius = UDim.new(0,8)

    local lbl = Instance.new("TextLabel", card)
    lbl.Size = UDim2.new(1,-60,1,0); lbl.Position = UDim2.new(0,12,0,0)
    lbl.BackgroundTransparency = 1; lbl.Text = T(labelKey)
    lbl.Font = FNM; lbl.TextSize = 12
    lbl.TextColor3 = Color3.fromRGB(245,247,250)
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    bindText(lbl, labelKey)

    local sw = Instance.new("Frame", card)
    sw.Size = UDim2.new(0,34,0,18); sw.Position = UDim2.new(1,-46,0.5,-9)
    sw.BackgroundColor3 = Config[key] and Config.aim_color or Color3.fromRGB(110,110,125)
    sw.BorderSizePixel = 0
    Instance.new("UICorner", sw).CornerRadius = UDim.new(1,0)

    local knob = Instance.new("Frame", sw)
    knob.Size = UDim2.new(0,14,0,14)
    knob.Position = Config[key] and UDim2.new(1,-16,0.5,-7) or UDim2.new(0,2,0.5,-7)
    knob.BackgroundColor3 = Color3.new(1,1,1); knob.BorderSizePixel = 0
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1,0)

    local btn = Instance.new("TextButton", card)
    btn.Size = UDim2.new(1,0,1,0); btn.BackgroundTransparency = 1; btn.Text = ""
    btn.MouseButton1Click:Connect(function()
        local nv = not Config[key]
        updateConfig("toggle", key, nv)
        TS:Create(sw, TweenInfo.new(0.2), {
            BackgroundColor3 = nv and Config.aim_color or Color3.fromRGB(110,110,125)
        }):Play()
        TS:Create(knob, TweenInfo.new(0.2), {
            Position = nv and UDim2.new(1,-16,0.5,-7) or UDim2.new(0,2,0.5,-7)
        }):Play()
    end)
    return card
end

local function makeSlider(parent, key, labelKey, min, max, step)
    local card = Instance.new("Frame", parent)
    card.Size = UDim2.new(1,0,0,54)
    card.BackgroundColor3 = Color3.fromRGB(255,255,255)
    card.BackgroundTransparency = 0.96
    card.BorderSizePixel = 0
    Instance.new("UICorner", card).CornerRadius = UDim.new(0,8)

    local lbl = Instance.new("TextLabel", card)
    lbl.Size = UDim2.new(1,-70,0,20); lbl.Position = UDim2.new(0,12,0,4)
    lbl.BackgroundTransparency = 1; lbl.Text = T(labelKey)
    lbl.Font = FNM; lbl.TextSize = 11
    lbl.TextColor3 = Color3.fromRGB(245,247,250)
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    bindText(lbl, labelKey)

    local valLbl = Instance.new("TextLabel", card)
    valLbl.Size = UDim2.new(0,50,0,20); valLbl.Position = UDim2.new(1,-62,0,4)
    valLbl.BackgroundTransparency = 1
    valLbl.Text = tostring(Config[key])
    valLbl.Font = FB; valLbl.TextSize = 11
    valLbl.TextColor3 = Config.aim_color
    valLbl.TextXAlignment = Enum.TextXAlignment.Right

    local bar = Instance.new("Frame", card)
    bar.Size = UDim2.new(1,-24,0,4); bar.Position = UDim2.new(0,12,1,-12)
    bar.BackgroundColor3 = Color3.fromRGB(80,80,100)
    bar.BackgroundTransparency = 0.5
    bar.BorderSizePixel = 0
    Instance.new("UICorner", bar).CornerRadius = UDim.new(1,0)

    local fill = Instance.new("Frame", bar)
    fill.Size = UDim2.new((Config[key]-min)/(max-min),0,1,0)
    fill.BackgroundColor3 = Config.aim_color
    fill.BorderSizePixel = 0
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1,0)

    local dragging = false
    local function setFromX(x)
        local alpha = math.clamp((x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        local v = math.floor(min + alpha*(max-min) + 0.5)
        v = math.clamp(v, min, max)
        if step then v = math.floor(v/step + 0.5)*step end
        fill.Size = UDim2.new((v-min)/(max-min),0,1,0)
        valLbl.Text = tostring(v)
        updateConfig("slider", key, v)
    end

    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or
           input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            setFromX(input.Position.X)
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or
                         input.UserInputType == Enum.UserInputType.Touch) then
            setFromX(input.Position.X)
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or
           input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    return card
end

local function makeColor(parent, key, labelKey)
    local card = Instance.new("Frame", parent)
    card.Size = UDim2.new(1,0,0,34)
    card.BackgroundColor3 = Color3.fromRGB(255,255,255)
    card.BackgroundTransparency = 0.96
    card.BorderSizePixel = 0
    Instance.new("UICorner", card).CornerRadius = UDim.new(0,8)
    local lbl = Instance.new("TextLabel", card)
    lbl.Size = UDim2.new(1,-60,1,0); lbl.Position = UDim2.new(0,12,0,0)
    lbl.BackgroundTransparency = 1
    lbl.Text = T(labelKey)
    lbl.Font = FNM; lbl.TextSize = 12
    lbl.TextColor3 = Color3.fromRGB(245,247,250)
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    bindText(lbl, labelKey)

    local swatch = Instance.new("Frame", card)
    swatch.Size = UDim2.new(0,22,0,22)
    swatch.Position = UDim2.new(1,-34,0.5,-11)
    swatch.BackgroundColor3 = Config[key]
    swatch.BorderSizePixel = 0
    Instance.new("UICorner", swatch).CornerRadius = UDim.new(0,6)
    local st = Instance.new("UIStroke", swatch)
    st.Color = Color3.fromRGB(255,255,255); st.Transparency = 0.5; st.Thickness = 1

    local btn = Instance.new("TextButton", card)
    btn.Size = UDim2.new(1,0,1,0); btn.BackgroundTransparency = 1; btn.Text = ""
    btn.MouseButton1Click:Connect(function()
        local colors = {
            Color3.fromRGB(124,92,255), Color3.fromRGB(34,211,238),
            Color3.fromRGB(34,197,94), Color3.fromRGB(236,72,153),
            Color3.fromRGB(249,115,22), Color3.fromRGB(239,68,68),
            Color3.fromRGB(59,130,246), Color3.fromRGB(20,184,166),
            Color3.fromRGB(255,255,255), Color3.fromRGB(0,0,0),
        }
        local cur = Config[key]
        local nextIdx = 1
        for i,c in ipairs(colors) do
            if c == cur then nextIdx = i+1; break end
        end
        if nextIdx > #colors then nextIdx = 1 end
        local newColor = colors[nextIdx]
        updateConfig("color", key, newColor)
        swatch.BackgroundColor3 = newColor
    end)
    return card
end
Section(pages.main, "profile")
local profileCard = Instance.new("Frame", pages.main)
profileCard.Size = UDim2.new(1,0,0,60)
profileCard.BackgroundColor3 = Color3.fromRGB(255,255,255)
profileCard.BackgroundTransparency = 0.96
profileCard.BorderSizePixel = 0
Instance.new("UICorner", profileCard).CornerRadius = UDim.new(0,8)
local avatar = Instance.new("Frame", profileCard)
avatar.Size = UDim2.new(0,44,0,44); avatar.Position = UDim2.new(0,8,0.5,-22)
avatar.BackgroundColor3 = Config.aim_color; avatar.BorderSizePixel = 0
Instance.new("UICorner", avatar).CornerRadius = UDim.new(1,0)
local avatarLbl = Instance.new("TextLabel", avatar)
avatarLbl.Size = UDim2.new(1,0,1,0); avatarLbl.BackgroundTransparency = 1
avatarLbl.Text = "S"; avatarLbl.Font = FB; avatarLbl.TextSize = 18
avatarLbl.TextColor3 = Color3.new(1,1,1)
local nameLbl = Instance.new("TextLabel", profileCard)
nameLbl.Size = UDim2.new(1,-70,0,20); nameLbl.Position = UDim2.new(0,60,0,10)
nameLbl.BackgroundTransparency = 1; nameLbl.Text = "sastpopt"
nameLbl.Font = FB; nameLbl.TextSize = 13
nameLbl.TextColor3 = Color3.fromRGB(245,247,250)
nameLbl.TextXAlignment = Enum.TextXAlignment.Left
local statusLbl = Instance.new("TextLabel", profileCard)
statusLbl.Size = UDim2.new(1,-70,0,16); statusLbl.Position = UDim2.new(0,60,0,32)
statusLbl.BackgroundTransparency = 1; statusLbl.Text = T("status")
statusLbl.Font = FNM; statusLbl.TextSize = 10
statusLbl.TextColor3 = Color3.fromRGB(154,164,178)
statusLbl.TextXAlignment = Enum.TextXAlignment.Left
bindText(statusLbl, "status")

Section(pages.main, "quick")
local panicBtn = Instance.new("TextButton", pages.main)
panicBtn.Size = UDim2.new(1,0,0,36)
panicBtn.BackgroundColor3 = Color3.fromRGB(255,255,255)
panicBtn.BackgroundTransparency = 0.96
panicBtn.BorderSizePixel = 0
panicBtn.Text = T("panic")
panicBtn.Font = FNM; panicBtn.TextSize = 12
panicBtn.TextColor3 = Color3.fromRGB(245,247,250)
panicBtn.AutoButtonColor = false
Instance.new("UICorner", panicBtn).CornerRadius = UDim.new(0,8)
bindText(panicBtn, "panic")
panicBtn.MouseButton1Click:Connect(function()
    for k,v in pairs(Config) do
        if type(v) == "boolean" and k ~= "_loaded" then Config[k] = false end
    end
    saveConfig()
end)

local resetBtn = Instance.new("TextButton", pages.main)
resetBtn.Size = UDim2.new(1,0,0,36)
resetBtn.BackgroundColor3 = Color3.fromRGB(255,255,255)
resetBtn.BackgroundTransparency = 0.96
resetBtn.BorderSizePixel = 0
resetBtn.Text = T("reset")
resetBtn.Font = FNM; resetBtn.TextSize = 12
resetBtn.TextColor3 = Color3.fromRGB(245,247,250)
resetBtn.AutoButtonColor = false
Instance.new("UICorner", resetBtn).CornerRadius = UDim.new(0,8)
bindText(resetBtn, "reset")
resetBtn.MouseButton1Click:Connect(function()
    resetConfig()
end)

Section(pages.visuals, "section_esp")
makeToggle(pages.visuals, "p_esp", "p_esp")
makeToggle(pages.visuals, "esp_show_name", "esp_show_name")
makeToggle(pages.visuals, "esp_show_dist", "esp_show_dist")
makeToggle(pages.visuals, "esp_show_hp", "esp_show_hp")
makeSlider(pages.visuals, "esp_max_dist", "esp_max_dist", 50, 1000)
makeSlider(pages.visuals, "esp_opacity", "esp_opacity", 0.1, 1, 0.05)
makeSlider(pages.visuals, "esp_glow_int", "p_glow_intensity", 0, 100)
makeToggle(pages.visuals, "esp_glow", "p_glow")
makeColor(pages.visuals, "esp_box_color", "esp_box_color")
makeColor(pages.visuals, "esp_name_color", "esp_name_color")
makeColor(pages.visuals, "esp_hp_color", "esp_hp_color")
makeColor(pages.visuals, "esp_glow_color", "esp_glow_color")
makeToggle(pages.visuals, "m_esp", "m_esp")
makeSlider(pages.visuals, "m_dist", "m_dist", 50, 1000)
makeToggle(pages.visuals, "l_esp", "l_esp")
makeToggle(pages.visuals, "s_esp", "s_esp")
makeToggle(pages.visuals, "boxes_esp", "boxes_esp")
makeToggle(pages.visuals, "waypoints", "waypoints")
makeToggle(pages.visuals, "fullbright", "fullbright")
makeToggle(pages.visuals, "nofog", "nofog")

Section(pages.visuals, "section_chams")
makeToggle(pages.visuals, "chams", "chams")
makeToggle(pages.visuals, "chams_players", "chams_players")
makeToggle(pages.visuals, "chams_monsters", "chams_monsters")
makeSlider(pages.visuals, "chams_range", "chams_range", 50, 1000)
makeSlider(pages.visuals, "chams_opacity", "chams_opacity", 0, 1, 0.05)
makeToggle(pages.visuals, "chams_outline", "chams_outline")
makeToggle(pages.visuals, "chams_pulse", "chams_pulse")
makeSlider(pages.visuals, "chams_pulse_speed", "chams_pulse_speed", 0.2, 5, 0.1)
makeColor(pages.visuals, "chams_color", "chams_color")
makeColor(pages.visuals, "chams_outline_color", "chams_outline_color")

Section(pages.visuals, "section_fx")
makeToggle(pages.visuals, "fx_enabled", "fx_enabled")
makeSlider(pages.visuals, "fx_count", "fx_count", 10, 150)
makeSlider(pages.visuals, "fx_size", "fx_size", 1, 15)
makeSlider(pages.visuals, "fx_glow", "fx_glow", 0, 100)
makeSlider(pages.visuals, "fx_speed", "fx_speed", 0.2, 3.0, 0.1)
makeSlider(pages.visuals, "fx_turbulence", "fx_turbulence", 0, 100)

Section(pages.visuals, "section_screen")
makeToggle(pages.visuals, "vignette", "vignette")
makeSlider(pages.visuals, "vignette_intensity", "vignette_intensity", 0, 100)
makeToggle(pages.visuals, "ripple", "ripple")
makeToggle(pages.visuals, "parallax", "parallax")
Section(pages.aim, "section_aim")
makeToggle(pages.aim, "aim", "aim")
makeSlider(pages.aim, "aim_fov", "aim_fov", 10, 600)
makeSlider(pages.aim, "aim_smooth", "aim_smooth", 1, 20)
makeToggle(pages.aim, "aim_circle", "aim_circle")
makeColor(pages.aim, "aim_color", "aim_color")

Section(pages.aim, "section_tracker")
makeToggle(pages.aim, "tracker", "tracker")
makeSlider(pages.aim, "tracker_speed", "tracker_speed", 1, 100)
makeSlider(pages.aim, "tracker_radius", "tracker_radius", 10, 200)
makeToggle(pages.aim, "tracker_line", "tracker_line")
makeColor(pages.aim, "tracker_line_color", "tracker_line_color")

Section(pages.aim, "section_tracers")
makeToggle(pages.aim, "tracers", "tracers")
makeToggle(pages.aim, "tracers_rainbow", "tracers_rainbow")
makeSlider(pages.aim, "tracers_life", "tracers_life", 0.5, 5.0, 0.1)
makeSlider(pages.aim, "tracers_width", "tracers_width", 1, 6)
makeToggle(pages.aim, "tracers_hitmarker", "tracers_hitmarker")
makeColor(pages.aim, "tracers_color", "tracers_color")

Section(pages.misc, "section_move")
makeToggle(pages.misc, "speedhack", "speedhack")
makeSlider(pages.misc, "speed", "speed", 16, 300)
makeToggle(pages.misc, "noclip", "noclip")
makeSlider(pages.misc, "fov", "fov", 60, 140)

Section(pages.configs, "section_configs")
local cfgTop = Instance.new("Frame", pages.configs)
cfgTop.Size = UDim2.new(1,0,0,34)
cfgTop.BackgroundTransparency = 1
local cfgInput = Instance.new("TextBox", cfgTop)
cfgInput.Size = UDim2.new(1,-90,1,0)
cfgInput.BackgroundColor3 = Color3.fromRGB(255,255,255)
cfgInput.BackgroundTransparency = 0.96
cfgInput.BorderSizePixel = 0
cfgInput.PlaceholderText = T("cfg_placeholder")
cfgInput.Font = FNM; cfgInput.TextSize = 11
cfgInput.TextColor3 = Color3.fromRGB(245,247,250)
cfgInput.PlaceholderColor3 = Color3.fromRGB(154,164,178)
Instance.new("UICorner", cfgInput).CornerRadius = UDim.new(0,8)
bindText(cfgInput, "cfg_placeholder")

local cfgSave = Instance.new("TextButton", cfgTop)
cfgSave.Size = UDim2.new(0,80,1,0); cfgSave.Position = UDim2.new(1,-80,0,0)
cfgSave.BackgroundColor3 = Config.aim_color
cfgSave.BorderSizePixel = 0
cfgSave.Text = T("save")
cfgSave.Font = FB; cfgSave.TextSize = 11
cfgSave.TextColor3 = Color3.new(1,1,1)
cfgSave.AutoButtonColor = false
Instance.new("UICorner", cfgSave).CornerRadius = UDim.new(0,8)
bindText(cfgSave, "save")
cfgSave.MouseButton1Click:Connect(function()
    local name = cfgInput.Text
    if name == "" then return end
    local data = {}
    for k,v in pairs(Config) do
        if k:sub(1,1) ~= "_" then data[k] = ser(v) end
    end
    if hasFS then
        pcall(function()
            writefile("sAs_pop_cfg_" .. name .. ".json", HttpService:JSONEncode(data))
        end)
    end
end)

local exportBtn = Instance.new("TextButton", pages.configs)
exportBtn.Size = UDim2.new(1,0,0,32)
exportBtn.BackgroundColor3 = Color3.fromRGB(255,255,255)
exportBtn.BackgroundTransparency = 0.96
exportBtn.BorderSizePixel = 0
exportBtn.Text = T("export")
exportBtn.Font = FNM; exportBtn.TextSize = 11
exportBtn.TextColor3 = Color3.fromRGB(245,247,250)
exportBtn.AutoButtonColor = false
Instance.new("UICorner", exportBtn).CornerRadius = UDim.new(0,8)
bindText(exportBtn, "export")
exportBtn.MouseButton1Click:Connect(function()
    local data = {}
    for k,v in pairs(Config) do
        if k:sub(1,1) ~= "_" then data[k] = ser(v) end
    end
    pcall(function() setclipboard(HttpService:JSONEncode(data)) end)
end)

local importBtn = Instance.new("TextButton", pages.configs)
importBtn.Size = UDim2.new(1,0,0,32)
importBtn.BackgroundColor3 = Color3.fromRGB(255,255,255)
importBtn.BackgroundTransparency = 0.96
importBtn.BorderSizePixel = 0
importBtn.Text = T("import")
importBtn.Font = FNM; importBtn.TextSize = 11
importBtn.TextColor3 = Color3.fromRGB(245,247,250)
importBtn.AutoButtonColor = false
Instance.new("UICorner", importBtn).CornerRadius = UDim.new(0,8)
bindText(importBtn, "import")
importBtn.MouseButton1Click:Connect(function()
    local ok, clip = pcall(function() return getclipboard() end)
    if ok and clip and clip ~= "" then
        pcall(function()
            local data = HttpService:JSONDecode(clip)
            for k,v in pairs(data) do
                if Config[k] ~= nil then Config[k] = deser(v) end
            end
            refreshLang()
        end)
    end
end)

Section(pages.settings, "section_appearance")
makeSlider(pages.settings, "glass_alpha", "glass_alpha", 0.05, 0.85, 0.05)
makeSlider(pages.settings, "glass_blur", "glass_blur", 0, 40)
makeSlider(pages.settings, "corner_radius", "corner_radius", 0, 24)
makeSlider(pages.settings, "menu_scale", "menu_scale", 0.8, 1.2, 0.05)

Section(pages.settings, "section_hud")
makeToggle(pages.settings, "hud_visible", "hud_visible")

local langRow = Instance.new("Frame", pages.settings)
langRow.Size = UDim2.new(1,0,0,38)
langRow.BackgroundTransparency = 1
local ruBtn = Instance.new("TextButton", langRow)
ruBtn.Size = UDim2.new(0.5,-4,1,0)
ruBtn.BackgroundColor3 = Color3.fromRGB(255,255,255)
ruBtn.BackgroundTransparency = 0.96
ruBtn.BorderSizePixel = 0
ruBtn.Text = T("lang_ru")
ruBtn.Font = FNM; ruBtn.TextSize = 11
ruBtn.TextColor3 = Color3.fromRGB(245,247,250)
ruBtn.AutoButtonColor = false
Instance.new("UICorner", ruBtn).CornerRadius = UDim.new(0,8)
bindText(ruBtn, "lang_ru")
ruBtn.MouseButton1Click:Connect(function() updateConfig("lang","language","RU") end)

local enBtn = Instance.new("TextButton", langRow)
enBtn.Size = UDim2.new(0.5,-4,1,0)
enBtn.Position = UDim2.new(0.5,4,0,0)
enBtn.BackgroundColor3 = Color3.fromRGB(255,255,255)
enBtn.BackgroundTransparency = 0.96
enBtn.BorderSizePixel = 0
enBtn.Text = T("lang_en")
enBtn.Font = FNM; enBtn.TextSize = 11
enBtn.TextColor3 = Color3.fromRGB(245,247,250)
enBtn.AutoButtonColor = false
Instance.new("UICorner", enBtn).CornerRadius = UDim.new(0,8)
bindText(enBtn, "lang_en")
enBtn.MouseButton1Click:Connect(function() updateConfig("lang","language","EN") end)

switchTab("visuals")
local monsters, loot, sellers = {}, {}, {}
local activeChams = {}
local origLighting = { Ambient = L.Ambient, Brightness = L.Brightness }
local espCache = {}

local function isAlive(m)
    local h = m:FindFirstChildOfClass("Humanoid")
    return h and h.Health > 0
end
local function isMob(o)
    if not o or not o:IsA("Model") or o == LP.Character or P:GetPlayerFromCharacter(o) then return false end
    local n = string.lower(o.Name)
    if o:FindFirstChildOfClass("Humanoid") then return true end
    if string.find(n,"monster") or string.find(n,"bacteria") or string.find(n,"hound") then return true end
    return false
end
local function isLoot(o)
    if not o or not o:IsA("BasePart") then return false end
    local n = string.lower(o.Name)
    return string.find(n,"gold") or string.find(n,"item") or string.find(n,"key")
end
local function isSeller(o)
    if not o or not o:IsA("Model") then return false end
    local n = string.lower(o.Name)
    for _,k in ipairs({"seller","shop","trader","vendor","merchant","npc","armory","store","market","buy"}) do
        if string.find(n,k) then return true end
    end
    return false
end

task.spawn(function()
    while task.wait(1.5) do
        local m,l,s = {},{},{}
        local function scan(f)
            for _,o in ipairs(f:GetChildren()) do
                if isMob(o) and isAlive(o) then
                    local p = o:FindFirstChild("Head") or o:FindFirstChild("HumanoidRootPart") or o:FindFirstChildOfClass("BasePart")
                    if p then table.insert(m,{M=o,P=p}) end
                elseif isLoot(o) then table.insert(l,o)
                elseif isSeller(o) then table.insert(s,o)
                elseif (o:IsA("Folder") or o:IsA("Model")) and o ~= LP.Character then scan(o) end
            end
        end
        scan(Workspace)
        monsters, loot, sellers = m,l,s
    end
end)

local function removeESP(o)
    local d = espCache[o]
    if d then
        if d.gui and d.gui.Parent then d.gui:Destroy() end
        espCache[o] = nil
    end
end

local function makeESP(model, root)
    local gui = Instance.new("BillboardGui")
    gui.Name = "sAs_ESP"
    gui.AlwaysOnTop = true
    gui.StudsOffset = Vector3.new(0, 2.2, 0)
    gui.Size = UDim2.new(0, 120, 0, 34)
    gui.Adornee = root
    gui.Parent = GUIPARENT

    local box = Instance.new("Frame", gui)
    box.BackgroundTransparency = 1
    box.BorderSizePixel = 0
    box.Size = UDim2.new(1, 0, 1, 0)

    local boxStroke = Instance.new("UIStroke", box)
    boxStroke.Thickness = 1.5
    boxStroke.Color = Config.esp_box_color
    boxStroke.Transparency = 1 - Config.esp_opacity
    Instance.new("UICorner", box).CornerRadius = UDim.new(0, 4)

    local name = Instance.new("TextLabel", gui)
    name.BackgroundTransparency = 1
    name.Size = UDim2.new(1, 0, 0, 12)
    name.Position = UDim2.new(0, 0, 0, -14)
    name.Font = FB; name.TextSize = 11
    name.TextColor3 = Config.esp_name_color
    name.TextStrokeTransparency = 0.4
    name.Text = ""

    local dist = Instance.new("TextLabel", gui)
    dist.BackgroundTransparency = 1
    dist.Size = UDim2.new(1, 0, 0, 12)
    dist.Position = UDim2.new(0, 0, 1, 0)
    dist.Font = FNM; dist.TextSize = 10
    dist.TextColor3 = Color3.fromRGB(200,200,200)
    dist.Text = ""

    local hpBg = Instance.new("Frame", gui)
    hpBg.BackgroundColor3 = Config.esp_hp_bg
    hpBg.BorderSizePixel = 0
    hpBg.Size = UDim2.new(1, 0, 0, 3)
    hpBg.Position = UDim2.new(0, 0, 1, 12)
    Instance.new("UICorner", hpBg).CornerRadius = UDim.new(1, 0)

    local hpFill = Instance.new("Frame", hpBg)
    hpFill.BackgroundColor3 = Config.esp_hp_color
    hpFill.BorderSizePixel = 0
    hpFill.Size = UDim2.new(1, 0, 1, 0)
    Instance.new("UICorner", hpFill).CornerRadius = UDim.new(1, 0)

    local glow = Instance.new("UIStroke", gui)
    glow.Color = Config.esp_glow_color
    glow.Thickness = 1
    glow.Transparency = Config.esp_glow and (1 - Config.esp_glow_int/100) or 1
    glow.Enabled = Config.esp_glow

    espCache[model] = {
        gui = gui, box = box, boxStroke = boxStroke,
        name = name, dist = dist, hpBg = hpBg, hpFill = hpFill, glow = glow,
    }
end

local function updateESP(d, model, distToLP)
    local humanoid = model:FindFirstChildOfClass("Humanoid")
    local hp = humanoid and (humanoid.Health / math.max(humanoid.MaxHealth, 1)) or 0

    d.name.Text = model.Name
    d.dist.Text = string.format("[%dm]", math.floor(distToLP))
    d.hpFill.Size = UDim2.new(hp, 0, 1, 0)
    d.hpFill.BackgroundColor3 = (hp > 0.5) and Color3.fromRGB(0,255,100)
        or (hp > 0.25 and Color3.fromRGB(255,200,0) or Color3.fromRGB(255,50,50))

    d.boxStroke.Color = Config.esp_box_color
    d.boxStroke.Transparency = 1 - Config.esp_opacity
    d.name.TextColor3 = Config.esp_name_color
    d.glow.Enabled = Config.esp_glow
    d.glow.Color = Config.esp_glow_color
    d.glow.Transparency = Config.esp_glow and (1 - Config.esp_glow_int/100) or 1
    d.name.Visible = Config.esp_show_name
    d.dist.Visible = Config.esp_show_dist
    d.hpBg.Visible = Config.esp_show_hp
end

task.spawn(function()
    while task.wait(0.15) do
        local lpRoot = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
        if lpRoot and Config.p_esp then
            for _, plr in ipairs(P:GetPlayers()) do
                if plr ~= LP and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                    local root = plr.Character.HumanoidRootPart
                    local dist = (root.Position - lpRoot.Position).Magnitude
                    if dist <= Config.esp_max_dist then
                        if not espCache[plr.Character] then
                            makeESP(plr.Character, root)
                        end
                        updateESP(espCache[plr.Character], plr.Character, dist)
                    else
                        removeESP(plr.Character)
                    end
                end
            end
        else
            for m in pairs(espCache) do removeESP(m) end
        end

        if lpRoot and Config.m_esp then
            for _, d in ipairs(monsters) do
                if d.M and d.M.Parent and isAlive(d.M) then
                    local dist = (d.P.Position - lpRoot.Position).Magnitude
                    if dist <= Config.m_dist then
                        if not espCache[d.M] then makeESP(d.M, d.P) end
                        updateESP(espCache[d.M], d.M, dist)
                    end
                end
            end
        end
    end
end)

local function makeChams(model)
    local hl = Instance.new("Highlight")
    hl.Name = "sAs_Chams"
    hl.Adornee = model
    hl.FillColor = Config.chams_color
    hl.FillTransparency = Config.chams_opacity
    hl.OutlineColor = Config.chams_outline and Config.chams_outline_color or Color3.new(0,0,0)
    hl.OutlineTransparency = Config.chams_outline and 0 or 1
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.Parent = GUIPARENT
    activeChams[model] = hl
end

local function removeChams(model)
    local hl = activeChams[model]
    if hl then hl:Destroy(); activeChams[model] = nil end
end

task.spawn(function()
    while task.wait(0.2) do
        if Config.chams then
            for _, plr in ipairs(P:GetPlayers()) do
                if plr ~= LP and plr.Character and Config.chams_players then
                    if not activeChams[plr.Character] then makeChams(plr.Character) end
                    local hl = activeChams[plr.Character]
                    if hl then
                        hl.FillColor = Config.chams_color
                        hl.FillTransparency = Config.chams_opacity
                        hl.OutlineColor = Config.chams_outline and Config.chams_outline_color or Color3.new(0,0,0)
                        hl.OutlineTransparency = Config.chams_outline and 0 or 1
                    end
                end
            end
            if Config.chams_monsters then
                for _, d in ipairs(monsters) do
                    if d.M and d.M.Parent and isAlive(d.M) then
                        if not activeChams[d.M] then makeChams(d.M) end
                        local hl = activeChams[d.M]
                        if hl then
                            hl.FillColor = Config.chams_color
                            hl.FillTransparency = Config.chams_opacity
                            hl.OutlineColor = Config.chams_outline and Config.chams_outline_color or Color3.new(0,0,0)
                            hl.OutlineTransparency = Config.chams_outline and 0 or 1
                        end
                    end
                end
            end
        else
            for m in pairs(activeChams) do removeChams(m) end
        end
    end
end)

RS.RenderStepped:Connect(function(dt)
    if Config.chams and Config.chams_pulse then
        local pulse = 0.5 + 0.5 * math.sin(tick() * Config.chams_pulse_speed * 2)
        for model, hl in pairs(activeChams) do
            if hl and hl.Parent then
                hl.OutlineTransparency = Config.chams_outline and (1 - pulse * 0.6) or 1
                hl.FillTransparency = Config.chams_opacity - 0.1 * pulse
            end
        end
    end

    if Config.aim then
        local ctr = Vector2.new(CAM.ViewportSize.X*0.5, CAM.ViewportSize.Y*0.5)
        local best, bestD = nil, Config.aim_fov
        for _, d in ipairs(monsters) do
            if d.P and d.P.Parent and isAlive(d.M) then
                local sp, on = CAM:WorldToViewportPoint(d.P.Position)
                if on then
                    local md = (Vector2.new(sp.X,sp.Y) - ctr).Magnitude
                    if md < bestD then bestD = md; best = d.P end
                end
            end
        end
        if best then
            local target = CFrame.new(CAM.CFrame.Position, best.Position)
            CAM.CFrame = CAM.CFrame:Lerp(target, math.clamp(dt * (60/math.max(Config.aim_smooth,1)), 0, 1))
        end
    end

    local char = LP.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = Config.speedhack and Config.speed or 16 end
        local root = char:FindFirstChild("HumanoidRootPart")
        if root and Config.noclip then
            for _,p in ipairs(char:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = false end
            end
        end
    end

    if math.abs(CAM.FieldOfView - Config.fov) > 0.1 then CAM.FieldOfView = Config.fov end

    if Config.fullbright then
        L.Ambient = Color3.fromRGB(255,255,255); L.Brightness = 2
    else
        L.Ambient = origLighting.Ambient; L.Brightness = origLighting.Brightness
    end
end)

RS.Heartbeat:Connect(function()
    if Config.nofog then
        L.FogStart = 0; L.FogEnd = 100000
    end
end)

local function spawnTracer(fromPos, toPos)
    if not Config.tracers then return end
    local p = Instance.new("Part")
    p.Anchored = true; p.CanCollide = false
    p.Material = Enum.Material.Neon
    p.Color = Config.tracers_color
    p.Transparency = 0.2
    local dist = (toPos - fromPos).Magnitude
    p.Size = Vector3.new(Config.tracers_width/20, Config.tracers_width/20, dist)
    p.CFrame = CFrame.new(fromPos, toPos) * CFrame.new(0,0,-dist/2)
    p.Parent = Workspace
    task.delay(Config.tracers_life, function()
        if p and p.Parent then p:Destroy() end
    end)
end

UIS.InputBegan:Connect(function(input, processed)
    if processed then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        if Config.tracers then
            local char = LP.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if root then
                local target = nil
                local ctr = Vector2.new(CAM.ViewportSize.X*0.5, CAM.ViewportSize.Y*0.5)
                local bestD = Config.tracker_radius
                for _, d in ipairs(monsters) do
                    if d.P and d.P.Parent then
                        local sp, on = CAM:WorldToViewportPoint(d.P.Position)
                        if on then
                            local md = (Vector2.new(sp.X,sp.Y) - ctr).Magnitude
                            if md < bestD then bestD = md; target = d.P.Position end
                        end
                    end
                end
                spawnTracer(root.Position, target or (root.Position + CAM.CFrame.LookVector*100))
            end
        end
    end
end)

local fxParts = {}
local function stopFx()
    for _,p in ipairs(fxParts) do if p and p.Parent then p:Destroy() end end
    fxParts = {}
end
local function startFx()
    stopFx()
    if not Config.fx_enabled then return end
    local char = LP.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    for i = 1, Config.fx_count do
        local p = Instance.new("Part")
        p.Shape = Enum.PartType.Ball
        p.Size = Vector3.new(Config.fx_size/10, Config.fx_size/10, Config.fx_size/10)
        p.Material = Enum.Material.Neon
        p.Color = Config.fx_color
        p.Transparency = 0.4
        p.CanCollide = false; p.Anchored = true
        p.Parent = Workspace
        table.insert(fxParts, p)
    end
end

task.spawn(function()
    while task.wait(0.05) do
        if Config.fx_enabled and #fxParts > 0 then
            local char = LP.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if root then
                for i,p in ipairs(fxParts) do
                    if p and p.Parent then
                        local angle = tick() * Config.fx_speed + i
                        local r = 3 + math.sin(angle*0.5) * 2
                        p.Position = root.Position + Vector3.new(math.cos(angle)*r, math.sin(angle*0.7)*2, math.sin(angle)*r)
                        p.Color = Config.fx_color
                    end
                end
            end
        end
    end
end)

onChange("fx_enabled", function(v) if v then startFx() else stopFx() end end)
onChange("fx_count", function() if Config.fx_enabled then startFx() end end)
onChange("fx_size", function() if Config.fx_enabled then startFx() end end)
onChange("fx_color", function() for _,p in ipairs(fxParts) do if p and p.Parent then p.Color = Config.fx_color end end end)
