-- ============================================================
-- SusPop Studio · sAs_pop Premium · Full Fixed Build
-- ============================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")

local LP = Players.LocalPlayer
local P = Players
local CAM = Workspace.CurrentCamera
local L = Lighting
local RS = RunService
local TS = TweenService
local UIS = UserInputService
local FB = Enum.Font.GothamBold
local FNM = Enum.Font.GothamMedium

local function GetGuiParent()
    local ok, cg = pcall(function() return CoreGui end)
    if ok and cg then return cg end
    return LP:WaitForChild("PlayerGui")
end
local GUIPARENT = GetGuiParent()

for _, name in ipairs({"sAs_pop_Welcome","sAs_pop_HUD","sAs_pop_Menu","sAs_pop_Particles","sAs_pop_AimCircle"}) do
    local old = GUIPARENT:FindFirstChild(name)
    if old then old:Destroy() end
end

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
    p_dist=500, p_hp=true,
    esp_show_name=true, esp_show_dist=true, esp_show_hp=true,
    esp_max_dist=500, esp_opacity=0.85, esp_glow=true,
    esp_name_color=Color3.fromRGB(245,247,250),
    esp_hp_color=Color3.fromRGB(0,255,100),
    esp_hp_bg=Color3.fromRGB(30,30,30),
    esp_glow_color=Color3.fromRGB(0,170,255),
    esp_glow_int=60,

    m_esp=false, m_color=Color3.fromRGB(0,255,120),
    m_dist=500, m_hp=true,
    l_esp=false, l_dist=500,
    s_esp=false, s_color=Color3.fromRGB(0,255,120), s_dist=500,

    chams=false, chams_players=true, chams_monsters=true,
    chams_range=500,
    chams_color=Color3.fromRGB(0,150,255),
    chams_outline_color=Color3.fromRGB(0,150,255),
    chams_monster_color=Color3.fromRGB(0,255,120),
    chams_monster_outline_color=Color3.fromRGB(0,255,120),
    chams_opacity=0.35,
    chams_outline=true,
    chams_pulse=true,
    chams_pulse_speed=1.5,

    fx_enabled=false,
    fx_show="menu",
    fx_mode="sparks",
    fx_count=45, fx_size=3, fx_glow=50,
    fx_direction="bottomToTop",
    fx_spawn_area=80, fx_speed=1.0, fx_turbulence=30,
    fx_color_sync=true, fx_color=Color3.fromRGB(124,92,255),
    fx_random=false,

    vignette=false, vignette_color=Color3.fromRGB(0,0,0),
    vignette_intensity=50,
    ripple=false, parallax=false,

    glass_alpha=0.45, corner_radius=16,
    menu_scale=1.0, theme="glass",
    language="RU", hud_visible=true,
    _loaded=false,
}

local DEFAULTS = {}
for k,v in pairs(Config) do DEFAULTS[k] = v end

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
end

loadConfig()

local listeners = {}
local function onChange(key, fn) listeners[#listeners+1] = {key=key, fn=fn} end
local function updateConfig(key, value)
    if Config[key] == nil then return end
    Config[key] = value
    saveConfig()
    for _,l in ipairs(listeners) do
        if l.key == key or l.key == "*" then pcall(l.fn, value) end
    end
end

-- ============================================================
-- SPLASH (полноэкранный, чёрный)
-- ============================================================
local function showWelcome()
    local gui = Instance.new("ScreenGui")
    gui.Name = "sAs_pop_Welcome"
    gui.ResetOnSpawn = false
    gui.DisplayOrder = 5000
    gui.IgnoreGuiInset = true
    gui.Parent = GUIPARENT

    local bg = Instance.new("Frame", gui)
    bg.Size = UDim2.new(3, 0, 3, 0)
    bg.Position = UDim2.new(-1, 0, -1, 0)
    bg.BackgroundColor3 = Color3.new(0, 0, 0)
    bg.BackgroundTransparency = 0
    bg.BorderSizePixel = 0
    bg.ZIndex = 100

    local title = Instance.new("TextLabel", bg)
    title.AnchorPoint = Vector2.new(0.5, 0.5)
    title.Position = UDim2.new(0.5, 0, 0.5, 0)
    title.Size = UDim2.new(0, 700, 0, 80)
    title.BackgroundTransparency = 1
    title.Text = "SusPop приветствует вас"
    title.Font = FB
    title.TextSize = 34
    title.TextColor3 = Color3.new(1, 1, 1)
    title.ZIndex = 101

    local sub = Instance.new("TextLabel", bg)
    sub.AnchorPoint = Vector2.new(0.5, 0.5)
    sub.Position = UDim2.new(0.5, 0, 0.5, 54)
    sub.Size = UDim2.new(0, 700, 0, 30)
    sub.BackgroundTransparency = 1
    sub.Text = "Загрузка интерфейса..."
    sub.Font = FNM
    sub.TextSize = 15
    sub.TextColor3 = Color3.fromRGB(180, 180, 200)
    sub.ZIndex = 101

    local closed = false
    local function close()
        if closed then return end
        closed = true
        TS:Create(title, TweenInfo.new(0.45), {TextTransparency = 1}):Play()
        TS:Create(sub, TweenInfo.new(0.45), {TextTransparency = 1}):Play()
        TS:Create(bg, TweenInfo.new(0.45), {BackgroundTransparency = 1}):Play()
        task.delay(0.55, function() gui:Destroy() end)
    end
    bg.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or
           input.UserInputType == Enum.UserInputType.Touch then close() end
    end)
    task.delay(3.0, close)
end
showWelcome()

-- ============================================================
-- HUD (кликабельный)
-- ============================================================
local hudGui = Instance.new("ScreenGui")
hudGui.Name = "sAs_pop_HUD"
hudGui.ResetOnSpawn = false
hudGui.DisplayOrder = 2000
hudGui.Parent = GUIPARENT

local hud = Instance.new("TextButton", hudGui)
hud.Size = UDim2.new(0, 320, 0, 34)
hud.Position = UDim2.new(0.5, -160, 0, 12)
hud.BackgroundColor3 = Color3.fromRGB(14, 16, 22)
hud.BackgroundTransparency = 0.4
hud.BorderSizePixel = 0
hud.Text = ""
hud.AutoButtonColor = false
hud.Active = true
hud.Visible = Config.hud_visible
Instance.new("UICorner", hud).CornerRadius = UDim.new(0, 17)
local hst = Instance.new("UIStroke", hud)
hst.Color = Color3.fromRGB(255,255,255)
hst.Transparency = 0.85
hst.Thickness = 1

local dot = Instance.new("Frame", hud)
dot.Size = UDim2.new(0, 8, 0, 8)
dot.Position = UDim2.new(0, 14, 0.5, -4)
dot.BackgroundColor3 = Config.aim_color
dot.BorderSizePixel = 0
Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

local logoLbl = Instance.new("TextLabel", hud)
logoLbl.Size = UDim2.new(0, 70, 1, 0)
logoLbl.Position = UDim2.new(0, 28, 0, 0)
logoLbl.BackgroundTransparency = 1
logoLbl.Text = "sAs_pop"
logoLbl.Font = FB
logoLbl.TextSize = 11
logoLbl.TextColor3 = Config.aim_color
logoLbl.TextXAlignment = Enum.TextXAlignment.Left

local function mksep(pos)
    local s = Instance.new("TextLabel", hud)
    s.Size = UDim2.new(0, 10, 1, 0)
    s.Position = UDim2.new(0, pos, 0, 0)
    s.BackgroundTransparency = 1
    s.Text = "|"
    s.TextColor3 = Color3.fromRGB(255,255,255)
    s.TextTransparency = 0.7
    s.Font = FNM
    s.TextSize = 11
end
mksep(100); mksep(180); mksep(250)

local fpsLbl = Instance.new("TextLabel", hud)
fpsLbl.Size = UDim2.new(0, 70, 1, 0)
fpsLbl.Position = UDim2.new(0, 112, 0, 0)
fpsLbl.BackgroundTransparency = 1
fpsLbl.Text = "-- FPS"
fpsLbl.Font = FNM
fpsLbl.TextSize = 11
fpsLbl.TextColor3 = Color3.fromRGB(154, 164, 178)
fpsLbl.TextXAlignment = Enum.TextXAlignment.Left

local pingLbl = Instance.new("TextLabel", hud)
pingLbl.Size = UDim2.new(0, 70, 1, 0)
pingLbl.Position = UDim2.new(0, 192, 0, 0)
pingLbl.BackgroundTransparency = 1
pingLbl.Text = "-- ms"
pingLbl.Font = FNM
pingLbl.TextSize = 11
pingLbl.TextColor3 = Color3.fromRGB(154, 164, 178)
pingLbl.TextXAlignment = Enum.TextXAlignment.Left

local timeLbl = Instance.new("TextLabel", hud)
timeLbl.Size = UDim2.new(0, 60, 1, 0)
timeLbl.Position = UDim2.new(0, 260, 0, 0)
timeLbl.BackgroundTransparency = 1
timeLbl.Text = "--:--:--"
timeLbl.Font = FNM
timeLbl.TextSize = 11
timeLbl.TextColor3 = Color3.fromRGB(245, 247, 250)
timeLbl.TextXAlignment = Enum.TextXAlignment.Left

local fpsFrames = 0
local fpsStart = tick()
RS.RenderStepped:Connect(function()
    fpsFrames = fpsFrames + 1
    local dt = tick() - fpsStart
    if dt >= 0.5 then
        fpsLbl.Text = tostring(math.floor(fpsFrames / dt + 0.5)) .. " FPS"
        fpsFrames = 0
        fpsStart = tick()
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
-- ============================================================
-- 2D ЧАСТИЦЫ (Object Pool)
-- ============================================================
local particleGui = Instance.new("ScreenGui")
particleGui.Name = "sAs_pop_Particles"
particleGui.ResetOnSpawn = false
particleGui.DisplayOrder = 1400
particleGui.IgnoreGuiInset = true
particleGui.Parent = GUIPARENT

local particleLayer = Instance.new("Frame", particleGui)
particleLayer.Size = UDim2.fromScale(1, 1)
particleLayer.BackgroundTransparency = 1
particleLayer.ZIndex = 1

local POOL_SIZE = 120
local pool = {}

for i = 1, POOL_SIZE do
    local f = Instance.new("Frame", particleLayer)
    f.Size = UDim2.new(0, 6, 0, 6)
    f.BackgroundColor3 = Config.fx_color
    f.BackgroundTransparency = 0.3
    f.BorderSizePixel = 0
    f.Visible = false
    f.ZIndex = 1
    local c = Instance.new("UICorner", f)
    c.CornerRadius = UDim.new(1, 0)
    local g = Instance.new("UIGradient", f)
    g.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.new(1,1,1)),
        ColorSequenceKeypoint.new(1, Config.fx_color),
    })
    pool[i] = {
        frame = f, corner = c, gradient = g,
        x = math.random() * 1000, y = math.random() * 700,
        vx = 0, vy = 0, phase = math.random() * math.pi * 2,
        size = 6, active = false,
    }
end

local menuVisible = true

local function particleColor()
    if Config.fx_random then
        return Color3.fromHSV(math.random(), 0.75, 1)
    elseif Config.fx_color_sync then
        return Config.aim_color
    else
        return Config.fx_color
    end
end

local function spawnParticle(p)
    local vp = particleLayer.AbsoluteSize
    local W, H = vp.X, vp.Y
    if W <= 0 or H <= 0 then return end
    p.x = math.random() * W
    if Config.fx_direction == "bottomToTop" then
        p.y = H + math.random() * 40
        p.vx = (math.random() - 0.5) * 20
        p.vy = -(20 + math.random() * 40) * Config.fx_speed
    elseif Config.fx_direction == "topToBottom" then
        p.y = -math.random() * 40
        p.vx = (math.random() - 0.5) * 20
        p.vy = (20 + math.random() * 40) * Config.fx_speed
    elseif Config.fx_direction == "leftToRight" then
        p.x = -math.random() * 40
        p.y = math.random() * H
        p.vx = (20 + math.random() * 40) * Config.fx_speed
        p.vy = (math.random() - 0.5) * 20
    elseif Config.fx_direction == "centerOut" then
        p.x = W / 2
        p.y = H / 2
        local a = math.random() * math.pi * 2
        p.vx = math.cos(a) * 40 * Config.fx_speed
        p.vy = math.sin(a) * 40 * Config.fx_speed
    else
        p.y = math.random() * H
        p.vx = (math.random() - 0.5) * 40 * Config.fx_speed
        p.vy = (math.random() - 0.5) * 40 * Config.fx_speed
    end
    p.phase = math.random() * math.pi * 2
    p.size = math.clamp(Config.fx_size * (0.6 + math.random()), 2, 18)
    p.frame.Size = UDim2.new(0, p.size, 0, p.size)
    local col = particleColor()
    p.frame.BackgroundColor3 = col
    p.gradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.new(1,1,1)),
        ColorSequenceKeypoint.new(1, col),
    })
    p.frame.BackgroundTransparency = math.clamp(1 - (Config.fx_glow / 100), 0.15, 0.9)
    p.active = true
    p.frame.Visible = true
end

local function refreshParticleCount()
    local target = math.clamp(Config.fx_count, 1, POOL_SIZE)
    for i = 1, POOL_SIZE do
        local p = pool[i]
        if i <= target then
            if not p.active then spawnParticle(p) end
        else
            p.active = false
            p.frame.Visible = false
        end
    end
end

local lastParticleUpdate = 0
RS.RenderStepped:Connect(function(dt)
    if not Config.fx_enabled then
        for i = 1, POOL_SIZE do
            if pool[i].frame.Visible then pool[i].frame.Visible = false; pool[i].active = false end
        end
        return
    end
    if Config.fx_show == "menu" and (not menuVisible) then
        for i = 1, POOL_SIZE do
            if pool[i].frame.Visible then pool[i].frame.Visible = false; pool[i].active = false end
        end
        return
    end
    if tick() - lastParticleUpdate < 1/60 then return end
    lastParticleUpdate = tick()

    local target = math.clamp(Config.fx_count, 1, POOL_SIZE)
    local W = particleLayer.AbsoluteSize.X
    local H = particleLayer.AbsoluteSize.Y

    for i = 1, target do
        local p = pool[i]
        if not p.active then spawnParticle(p) end
        local t = tick()
        local sway = Config.fx_turbulence / 100 * 40
        if Config.fx_mode == "sparks" or Config.fx_mode == "matrix" then
            p.x = p.x + p.vx * dt + math.sin(t * 3 + p.phase) * sway * dt
            p.y = p.y + p.vy * dt
        elseif Config.fx_mode == "snow" or Config.fx_mode == "sakura" then
            p.x = p.x + p.vx * dt + math.sin(t * 1.5 + p.phase) * sway * dt
            p.y = p.y + p.vy * dt
        elseif Config.fx_mode == "fireflies" then
            p.x = p.x + math.sin(t * 0.7 + p.phase) * 15 * dt
            p.y = p.y + math.cos(t * 0.5 + p.phase) * 15 * dt
            p.frame.BackgroundTransparency = 0.3 + 0.4 * math.abs(math.sin(t * 2 + p.phase))
        elseif Config.fx_mode == "network" or Config.fx_mode == "stars" then
            p.x = p.x + p.vx * dt
            p.y = p.y + p.vy * dt
        end
        if p.y < -60 or p.y > H + 60 or p.x < -60 or p.x > W + 60 then
            spawnParticle(p)
        end
        p.frame.Position = UDim2.new(0, p.x, 0, p.y)
    end
end)

onChange("fx_enabled", function() refreshParticleCount() end)
onChange("fx_count", function() refreshParticleCount() end)
onChange("fx_size", function() refreshParticleCount() end)
onChange("fx_color", function() refreshParticleCount() end)
onChange("aim_color", function()
    if Config.fx_color_sync then refreshParticleCount() end
end)

-- ============================================================
-- МЕНЮ
-- ============================================================
local menuGui = Instance.new("ScreenGui")
menuGui.Name = "sAs_pop_Menu"
menuGui.ResetOnSpawn = false
menuGui.DisplayOrder = 1500
menuGui.Parent = GUIPARENT

local ThemeObjects = {MainFrames={}, Cards={}, Strokes={}, Corners={}, Texts={}, Accents={}}
local function reg(list, inst) table.insert(list, inst); return inst end

local main = Instance.new("Frame", menuGui)
main.Size = UDim2.new(0, 860, 0, 540)
main.Position = UDim2.new(0.5, -430, 0.5, -270)
main.BackgroundColor3 = Color3.fromRGB(14, 16, 22)
main.BackgroundTransparency = 0.45
main.BorderSizePixel = 0
main.ClipsDescendants = true
reg(ThemeObjects.MainFrames, main)
local mainCorner = reg(ThemeObjects.Corners, Instance.new("UICorner", main))
mainCorner.CornerRadius = UDim.new(0, 16)
local mainSt = reg(ThemeObjects.Strokes, Instance.new("UIStroke", main))
mainSt.Color = Color3.fromRGB(255,255,255); mainSt.Transparency = 0.85; mainSt.Thickness = 1

hud.MouseButton1Click:Connect(function()
    menuVisible = not menuVisible
    main.Visible = menuVisible
    dot.BackgroundColor3 = menuVisible and Config.aim_color or Color3.fromRGB(120,120,130)
end)

-- Sidebar
local sidebar = Instance.new("Frame", main)
sidebar.Size = UDim2.new(0, 180, 1, 0)
sidebar.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
sidebar.BackgroundTransparency = 0.985
sidebar.BorderSizePixel = 0
reg(ThemeObjects.MainFrames, sidebar)
reg(ThemeObjects.Corners, Instance.new("UICorner", sidebar)).CornerRadius = UDim.new(0, 16)

local brand = Instance.new("Frame", sidebar)
brand.Size = UDim2.new(1, -20, 0, 54)
brand.Position = UDim2.new(0, 10, 0, 10)
brand.BackgroundTransparency = 1

local brandDot = Instance.new("Frame", brand)
brandDot.Size = UDim2.new(0, 30, 0, 30)
brandDot.Position = UDim2.new(0, 0, 0.5, -15)
brandDot.BackgroundColor3 = Config.aim_color
brandDot.BorderSizePixel = 0
reg(ThemeObjects.Accents, brandDot)
Instance.new("UICorner", brandDot).CornerRadius = UDim.new(0, 9)

local brandLbl = Instance.new("TextLabel", brand)
brandLbl.Size = UDim2.new(1, -40, 1, 0)
brandLbl.Position = UDim2.new(0, 40, 0, 0)
brandLbl.BackgroundTransparency = 1
brandLbl.Text = "sAs_pop"
brandLbl.Font = FB
brandLbl.TextSize = 14
brandLbl.TextColor3 = Color3.fromRGB(245, 247, 250)
brandLbl.TextXAlignment = Enum.TextXAlignment.Left
reg(ThemeObjects.Texts, brandLbl)

local nav = Instance.new("Frame", sidebar)
nav.Size = UDim2.new(1, -16, 1, -80)
nav.Position = UDim2.new(0, 8, 0, 70)
nav.BackgroundTransparency = 1
local navLayout = Instance.new("UIListLayout", nav)
navLayout.Padding = UDim.new(0, 4)
navLayout.SortOrder = Enum.SortOrder.LayoutOrder

local pagesHolder = Instance.new("Frame", main)
pagesHolder.Size = UDim2.new(1, -180, 1, 0)
pagesHolder.Position = UDim2.new(0, 180, 0, 0)
pagesHolder.BackgroundTransparency = 1

local pages = {}
local tabsList = {"main","visuals","aim","misc","configs","settings"}
local tabsNames = {main="Главная",visuals="Визуал",aim="Аим",misc="Прочее",configs="Конфиги",settings="Настройки"}
local tabBtns = {}
local currentTab = "visuals"

local function switchTab(id)
    currentTab = id
    for tid, p in pairs(pages) do p.Visible = (tid == id) end
    for tid, btn in pairs(tabBtns) do
        local active = (tid == id)
        btn.BackgroundTransparency = active and 0.75 or 1
        btn.TextColor3 = active and Color3.fromRGB(255,255,255) or Color3.fromRGB(154,164,178)
    end
end

for i, id in ipairs(tabsList) do
    local btn = Instance.new("TextButton", nav)
    btn.Size = UDim2.new(1, 0, 0, 36)
    btn.BackgroundTransparency = 1
    btn.BackgroundColor3 = Config.aim_color
    btn.Text = tabsNames[id]
    btn.Font = FNM
    btn.TextSize = 12
    btn.TextColor3 = Color3.fromRGB(154, 164, 178)
    btn.TextXAlignment = Enum.TextXAlignment.Left
    btn.AutoButtonColor = false
    btn.LayoutOrder = i
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)
    btn.MouseButton1Click:Connect(function() switchTab(id) end)
    tabBtns[id] = btn

    local page = Instance.new("ScrollingFrame", pagesHolder)
    page.Size = UDim2.new(1, 0, 1, 0)
    page.BackgroundTransparency = 1
    page.BorderSizePixel = 0
    page.ScrollBarThickness = 2
    page.CanvasSize = UDim2.new(0, 0, 0, 0)
    page.AutomaticCanvasSize = Enum.AutomaticSize.Y
    page.Visible = (id == currentTab)
    local grid = Instance.new("UIGridLayout", page)
    grid.CellSize = UDim2.new(0.49, 0, 0, 0)
    grid.CellPadding = UDim2.new(0.02, 0, 0, 10)
    grid.SortOrder = Enum.SortOrder.LayoutOrder
    grid.HorizontalAlignment = Enum.HorizontalAlignment.Left
    grid.VerticalAlignment = Enum.VerticalAlignment.Top
    page.Padding = Instance.new("UIPadding")
    page.Padding.PaddingLeft = UDim.new(0, 10)
    page.Padding.PaddingRight = UDim.new(0, 10)
    page.Padding.PaddingTop = UDim.new(0, 10)
    page.Padding.PaddingBottom = UDim.new(0, 20)
    pages[id] = page
end
local function makeGroup(page, title)
    local card = Instance.new("Frame", page)
    card.Size = UDim2.new(1, 0, 0, 0)
    card.AutomaticSize = Enum.AutomaticSize.Y
    card.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    card.BackgroundTransparency = 0.955
    card.BorderSizePixel = 0
    reg(ThemeObjects.Cards, card)
    reg(ThemeObjects.Corners, Instance.new("UICorner", card)).CornerRadius = UDim.new(0, 10)
    local st = reg(ThemeObjects.Strokes, Instance.new("UIStroke", card))
    st.Color = Color3.fromRGB(255, 255, 255)
    st.Transparency = 0.92
    st.Thickness = 1

    local titleLbl = Instance.new("TextLabel", card)
    titleLbl.Size = UDim2.new(1, -20, 0, 22)
    titleLbl.Position = UDim2.new(0, 10, 0, 4)
    titleLbl.BackgroundTransparency = 1
    titleLbl.Text = string.upper(title)
    titleLbl.Font = FB
    titleLbl.TextSize = 10
    titleLbl.TextColor3 = Color3.fromRGB(154, 164, 178)
    titleLbl.TextXAlignment = Enum.TextXAlignment.Left

    local body = Instance.new("Frame", card)
    body.Size = UDim2.new(1, -16, 0, 0)
    body.Position = UDim2.new(0, 8, 0, 28)
    body.AutomaticSize = Enum.AutomaticSize.Y
    body.BackgroundTransparency = 1
    local ll = Instance.new("UIListLayout", body)
    ll.Padding = UDim.new(0, 4)
    ll.SortOrder = Enum.SortOrder.LayoutOrder
    return card, body
end

local function makeToggle(parent, key, label)
    local card = Instance.new("Frame", parent)
    card.Size = UDim2.new(1, 0, 0, 30)
    card.BackgroundTransparency = 1
    card.LayoutOrder = #parent:GetChildren()
    local lbl = Instance.new("TextLabel", card)
    lbl.Size = UDim2.new(1, -44, 1, 0)
    lbl.Position = UDim2.new(0, 4, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.Font = FNM
    lbl.TextSize = 12
    lbl.TextColor3 = Color3.fromRGB(245, 247, 250)
    lbl.TextXAlignment = Enum.TextXAlignment.Left

    local sw = Instance.new("Frame", card)
    sw.Size = UDim2.new(0, 32, 0, 16)
    sw.Position = UDim2.new(1, -34, 0.5, -8)
    sw.BackgroundColor3 = Config[key] and Config.aim_color or Color3.fromRGB(90, 90, 105)
    sw.BorderSizePixel = 0
    Instance.new("UICorner", sw).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame", sw)
    knob.Size = UDim2.new(0, 12, 0, 12)
    knob.Position = Config[key] and UDim2.new(1, -14, 0.5, -6) or UDim2.new(0, 2, 0.5, -6)
    knob.BackgroundColor3 = Color3.new(1, 1, 1)
    knob.BorderSizePixel = 0
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local btn = Instance.new("TextButton", card)
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.MouseButton1Click:Connect(function()
        local nv = not Config[key]
        updateConfig(key, nv)
        TS:Create(sw, TweenInfo.new(0.18), {BackgroundColor3 = nv and Config.aim_color or Color3.fromRGB(90,90,105)}):Play()
        TS:Create(knob, TweenInfo.new(0.18), {Position = nv and UDim2.new(1,-14,0.5,-6) or UDim2.new(0,2,0.5,-6)}):Play()
    end)
    return card
end

local function makeSlider(parent, key, label, min, max, step)
    local card = Instance.new("Frame", parent)
    card.Size = UDim2.new(1, 0, 0, 42)
    card.BackgroundTransparency = 1
    card.LayoutOrder = #parent:GetChildren()
    local lbl = Instance.new("TextLabel", card)
    lbl.Size = UDim2.new(1, -46, 0, 18)
    lbl.Position = UDim2.new(0, 4, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.Font = FNM
    lbl.TextSize = 11
    lbl.TextColor3 = Color3.fromRGB(245, 247, 250)
    lbl.TextXAlignment = Enum.TextXAlignment.Left

    local valLbl = Instance.new("TextLabel", card)
    valLbl.Size = UDim2.new(0, 42, 0, 18)
    valLbl.Position = UDim2.new(1, -46, 0, 0)
    valLbl.BackgroundTransparency = 1
    valLbl.Text = tostring(Config[key])
    valLbl.Font = FB
    valLbl.TextSize = 11
    valLbl.TextColor3 = Config.aim_color
    valLbl.TextXAlignment = Enum.TextXAlignment.Right

    local bar = Instance.new("Frame", card)
    bar.Size = UDim2.new(1, -8, 0, 4)
    bar.Position = UDim2.new(0, 4, 0, 28)
    bar.BackgroundColor3 = Color3.fromRGB(60, 60, 75)
    bar.BorderSizePixel = 0
    Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame", bar)
    fill.Size = UDim2.new((Config[key]-min)/(max-min), 0, 1, 0)
    fill.BackgroundColor3 = Config.aim_color
    fill.BorderSizePixel = 0
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    local dragging = false
    local function setFromX(x)
        local alpha = math.clamp((x - bar.AbsolutePosition.X) / bar.AbsoluteSize.X, 0, 1)
        local v = min + alpha * (max - min)
        if step then v = math.floor(v / step + 0.5) * step else v = math.floor(v + 0.5) end
        v = math.clamp(v, min, max)
        fill.Size = UDim2.new((v-min)/(max-min), 0, 1, 0)
        valLbl.Text = tostring(v)
        updateConfig(key, v)
    end
    bar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            setFromX(input.Position.X)
        end
    end)
    UIS.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            setFromX(input.Position.X)
        end
    end)
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
    return card
end

local function makeColorPicker(parent, key, label, colors)
    local card = Instance.new("Frame", parent)
    card.Size = UDim2.new(1, 0, 0, 42)
    card.BackgroundTransparency = 1
    card.LayoutOrder = #parent:GetChildren()
    local lbl = Instance.new("TextLabel", card)
    lbl.Size = UDim2.new(1, 0, 0, 16)
    lbl.Position = UDim2.new(0, 4, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.Font = FNM
    lbl.TextSize = 11
    lbl.TextColor3 = Color3.fromRGB(245, 247, 250)
    lbl.TextXAlignment = Enum.TextXAlignment.Left

    local row = Instance.new("Frame", card)
    row.Size = UDim2.new(1, -8, 0, 20)
    row.Position = UDim2.new(0, 4, 0, 18)
    row.BackgroundTransparency = 1
    local ll = Instance.new("UIListLayout", row)
    ll.FillDirection = Enum.FillDirection.Horizontal
    ll.Padding = UDim.new(0, 6)
    ll.SortOrder = Enum.SortOrder.LayoutOrder

    local buttons = {}
    colors = colors or {
        Color3.fromRGB(124,92,255), Color3.fromRGB(34,211,238),
        Color3.fromRGB(34,197,94), Color3.fromRGB(236,72,153),
        Color3.fromRGB(249,115,22), Color3.fromRGB(239,68,68),
        Color3.fromRGB(59,130,246), Color3.fromRGB(255,255,255),
    }

    local function refreshSelection()
        for _, b in ipairs(buttons) do
            b.stroke.Transparency = (Config[key] == b.color) and 0 or 1
        end
    end

    for _, c in ipairs(colors) do
        local b = Instance.new("TextButton", row)
        b.Size = UDim2.new(0, 18, 0, 18)
        b.BackgroundColor3 = c
        b.BorderSizePixel = 0
        b.Text = ""
        b.AutoButtonColor = false
        local corner = Instance.new("UICorner", b)
        corner.CornerRadius = UDim.new(1, 0)
        local stroke = Instance.new("UIStroke", b)
        stroke.Color = Color3.new(1,1,1)
        stroke.Thickness = 2
        stroke.Transparency = 1
        local entry = {btn = b, color = c, stroke = stroke}
        table.insert(buttons, entry)
        b.MouseButton1Click:Connect(function()
            updateConfig(key, c)
            refreshSelection()
        end)
    end
    refreshSelection()
    return card
end

-- Вкладка Визуал
local pageVisuals = pages.visuals
local gESP, bodyESP = makeGroup(pageVisuals, "ESP")
makeToggle(bodyESP, "p_esp", "ESP игроки")
makeToggle(bodyESP, "esp_show_name", "Имя")
makeToggle(bodyESP, "esp_show_dist", "Дистанция")
makeToggle(bodyESP, "esp_show_hp", "HP-полоса")
makeSlider(bodyESP, "esp_max_dist", "Макс. дистанция", 50, 1000)
makeSlider(bodyESP, "esp_opacity", "Прозрачность", 0.1, 1, 0.05)
makeSlider(bodyESP, "esp_glow_int", "Сила свечения", 0, 100)
makeToggle(bodyESP, "esp_glow", "Свечение")
makeColorPicker(bodyESP, "esp_name_color", "Цвет имени")
makeColorPicker(bodyESP, "esp_hp_color", "Цвет HP")
makeColorPicker(bodyESP, "esp_glow_color", "Цвет свечения")

local gChams, bodyChams = makeGroup(pageVisuals, "CHAMS")
makeToggle(bodyChams, "chams", "Включить Chams")
makeToggle(bodyChams, "chams_players", "Chams игроки")
makeToggle(bodyChams, "chams_monsters", "Chams монстры")
makeSlider(bodyChams, "chams_range", "Дальность", 50, 1000)
makeSlider(bodyChams, "chams_opacity", "Прозрачность", 0, 1, 0.05)
makeToggle(bodyChams, "chams_outline", "Обводка")
makeToggle(bodyChams, "chams_pulse", "Пульсация")
makeSlider(bodyChams, "chams_pulse_speed", "Скорость пульсации", 0.2, 5, 0.1)
makeColorPicker(bodyChams, "chams_color", "Цвет игроков")
makeColorPicker(bodyChams, "chams_monster_color", "Цвет монстров")

local gFX, bodyFX = makeGroup(pageVisuals, "ЧАСТИЦЫ")
makeToggle(bodyFX, "fx_enabled", "Включить частицы")
makeSlider(bodyFX, "fx_count", "Количество", 10, 120)
makeSlider(bodyFX, "fx_size", "Размер", 1, 15)
makeSlider(bodyFX, "fx_glow", "Свечение", 0, 100)
makeSlider(bodyFX, "fx_speed", "Скорость", 0.2, 3, 0.1)
makeSlider(bodyFX, "fx_turbulence", "Турбулентность", 0, 100)
makeColorPicker(bodyFX, "fx_color", "Цвет частиц")

local gScreen, bodyScreen = makeGroup(pageVisuals, "ЭКРАН")
makeToggle(bodyScreen, "vignette", "Виньетка")
makeSlider(bodyScreen, "vignette_intensity", "Интенсивность", 0, 100)
makeToggle(bodyScreen, "ripple", "Touch Ripple")
makeToggle(bodyScreen, "parallax", "3D-параллакс")
makeToggle(bodyScreen, "fullbright", "FullBright")
makeToggle(bodyScreen, "nofog", "Убрать туман")

-- Вкладка Аим
local pageAim = pages.aim
local gAim, bodyAim = makeGroup(pageAim, "AIM")
makeToggle(bodyAim, "aim", "Включить аим")
makeSlider(bodyAim, "aim_fov", "FOV аима", 10, 600)
makeSlider(bodyAim, "aim_smooth", "Плавность", 1, 20)
makeToggle(bodyAim, "aim_circle", "Круг аима")
makeColorPicker(bodyAim, "aim_color", "Цвет")

local gTracker, bodyTracker = makeGroup(pageAim, "AUTO-TRACKER")
makeToggle(bodyTracker, "tracker", "Авто-трекер")
makeSlider(bodyTracker, "tracker_speed", "Скорость", 1, 100)
makeSlider(bodyTracker, "tracker_radius", "Зона захвата", 10, 200)
makeToggle(bodyTracker, "tracker_line", "Линия до цели")
makeColorPicker(bodyTracker, "tracker_line_color", "Цвет линии")

local gTracers, bodyTracers = makeGroup(pageAim, "BULLET TRACERS")
makeToggle(bodyTracers, "tracers", "Трейсеры")
makeToggle(bodyTracers, "tracers_rainbow", "Радужный")
makeSlider(bodyTracers, "tracers_life", "Время жизни", 0.5, 5, 0.1)
makeSlider(bodyTracers, "tracers_width", "Толщина", 1, 6)
makeToggle(bodyTracers, "tracers_hitmarker", "Hitmarker")
makeColorPicker(bodyTracers, "tracers_color", "Цвет трейсера")

-- Вкладка Прочее
local pageMisc = pages.misc
local gMove, bodyMove = makeGroup(pageMisc, "ДВИЖЕНИЕ")
makeToggle(bodyMove, "speedhack", "Спидхак")
makeSlider(bodyMove, "speed", "Скорость", 16, 300)
makeToggle(bodyMove, "noclip", "NoClip")
makeSlider(bodyMove, "fov", "FOV камеры", 60, 140)

-- Вкладка Конфиги
local pageCfg = pages.configs
local gCfg, bodyCfg = makeGroup(pageCfg, "КОНФИГИ")
local cfgInput = Instance.new("TextBox", bodyCfg)
cfgInput.Size = UDim2.new(1, 0, 0, 28)
cfgInput.BackgroundColor3 = Color3.fromRGB(255,255,255)
cfgInput.BackgroundTransparency = 0.94
cfgInput.BorderSizePixel = 0
cfgInput.PlaceholderText = "Название конфига..."
cfgInput.Font = FNM; cfgInput.TextSize = 11
cfgInput.TextColor3 = Color3.fromRGB(245,247,250)
cfgInput.PlaceholderColor3 = Color3.fromRGB(154,164,178)
Instance.new("UICorner", cfgInput).CornerRadius = UDim.new(0, 8)

local function makeBtn(parent, text, callback)
    local b = Instance.new("TextButton", parent)
    b.Size = UDim2.new(1, 0, 0, 28)
    b.BackgroundColor3 = Color3.fromRGB(255,255,255)
    b.BackgroundTransparency = 0.94
    b.BorderSizePixel = 0
    b.Text = text
    b.Font = FNM; b.TextSize = 11
    b.TextColor3 = Color3.fromRGB(245,247,250)
    b.AutoButtonColor = false
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    b.MouseButton1Click:Connect(callback)
    return b
end

makeBtn(bodyCfg, "Сохранить", function()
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
makeBtn(bodyCfg, "Экспорт в буфер", function()
    local data = {}
    for k,v in pairs(Config) do
        if k:sub(1,1) ~= "_" then data[k] = ser(v) end
    end
    pcall(function() setclipboard(HttpService:JSONEncode(data)) end)
end)
makeBtn(bodyCfg, "Импорт из буфера", function()
    local ok, clip = pcall(function() return getclipboard() end)
    if ok and clip and clip ~= "" then
        pcall(function()
            local data = HttpService:JSONDecode(clip)
            for k,v in pairs(data) do
                if Config[k] ~= nil then Config[k] = deser(v) end
            end
        end)
    end
end)

-- Вкладка Настройки
local pageSettings = pages.settings
local gApp, bodyApp = makeGroup(pageSettings, "ВНЕШНИЙ ВИД")
makeSlider(bodyApp, "glass_alpha", "Прозрачность фона", 0.05, 0.85, 0.05)
makeSlider(bodyApp, "corner_radius", "Скругление углов", 0, 24)
makeSlider(bodyApp, "menu_scale", "Масштаб меню", 0.8, 1.2, 0.05)
makeToggle(bodyApp, "hud_visible", "Показывать HUD")

local gTheme, bodyTheme = makeGroup(pageSettings, "ТЕМЫ")
local themes = {"glass", "dark", "light", "midnight"}
local themeNames = {glass="Жидкое стекло", dark="Тёмная", light="Светлая", midnight="Midnight"}

local function ApplyMenuStyle(styleName)
    local presets = {
        glass = {alpha = 0.45, corner = 16, stroke = 0.85},
        dark = {alpha = 0.15, corner = 12, stroke = 0.65},
        light = {alpha = 0.25, corner = 18, stroke = 0.90},
        midnight = {alpha = 0.55, corner = 20, stroke = 0.75},
    }
    local p = presets[styleName] or presets.glass
    for _, f in ipairs(ThemeObjects.MainFrames) do
        TS:Create(f, TweenInfo.new(0.25), {BackgroundTransparency = p.alpha}):Play()
    end
    for _, c in ipairs(ThemeObjects.Cards) do
        TS:Create(c, TweenInfo.new(0.25), {BackgroundTransparency = math.min(1, p.alpha + 0.5)}):Play()
    end
    for _, s in ipairs(ThemeObjects.Strokes) do
        TS:Create(s, TweenInfo.new(0.25), {Transparency = p.stroke}):Play()
    end
    for _, c in ipairs(ThemeObjects.Corners) do
        TS:Create(c, TweenInfo.new(0.25), {CornerRadius = UDim.new(0, p.corner)}):Play()
    end
end

for _, id in ipairs(themes) do
    makeBtn(bodyTheme, themeNames[id], function()
        Config.theme = id
        ApplyMenuStyle(id)
        saveConfig()
    end)
end

local gLang, bodyLang = makeGroup(pageSettings, "ЯЗЫК")
makeBtn(bodyLang, "Русский", function() Config.language = "RU"; saveConfig() end)
makeBtn(bodyLang, "English", function() Config.language = "EN"; saveConfig() end)

switchTab("visuals")

-- ============================================================
-- ЧИТ-ФУНКЦИИ
-- ============================================================
local monsters = {}
local espCache = {}
local chamsCache = {}

local function isAlive(m)
    local h = m:FindFirstChildOfClass("Humanoid")
    return h and h.Health > 0
end

local function isMob(o)
    if not o or not o:IsA("Model") or o == LP.Character or P:GetPlayerFromCharacter(o) then return false end
    if o:FindFirstChildOfClass("Humanoid") then return true end
    local n = string.lower(o.Name)
    return string.find(n, "monster") or string.find(n, "bacteria") or string.find(n, "hound")
end

task.spawn(function()
    while task.wait(1.5) do
        local m = {}
        local function scan(f)
            for _, o in ipairs(f:GetChildren()) do
                if isMob(o) and isAlive(o) then
                    local p = o:FindFirstChild("Head") or o:FindFirstChild("HumanoidRootPart")
                    if p then table.insert(m, {M = o, P = p}) end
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
    gui.Parent = GUIPARENT

    local hpBg = Instance.new("Frame", gui)
    hpBg.BackgroundColor3 = Config.esp_hp_bg
    hpBg.BackgroundTransparency = 0.25
    hpBg.BorderSizePixel = 0
    hpBg.Size = UDim2.new(1, 0, 0, 4)
    Instance.new("UICorner", hpBg).CornerRadius = UDim.new(1, 0)

    local hpFill = Instance.new("Frame", hpBg)
    hpFill.BackgroundColor3 = Config.esp_hp_color
    hpFill.BorderSizePixel = 0
    hpFill.Size = UDim2.new(1, 0, 1, 0)
    Instance.new("UICorner", hpFill).CornerRadius = UDim.new(1, 0)

    local name = Instance.new("TextLabel", gui)
    name.BackgroundTransparency = 1
    name.Size = UDim2.new(1, 0, 0, 14)
    name.Position = UDim2.new(0, 0, 0, 6)
    name.Font = FB
    name.TextSize = 11
    name.TextColor3 = Config.esp_name_color
    name.TextStrokeTransparency = 0.4

    local dist = Instance.new("TextLabel", gui)
    dist.BackgroundTransparency = 1
    dist.Size = UDim2.new(1, 0, 0, 12)
    dist.Position = UDim2.new(0, 0, 0, 20)
    dist.Font = FNM
    dist.TextSize = 10
    dist.TextColor3 = Color3.fromRGB(200, 200, 200)

    espCache[model] = {gui = gui, hpBg = hpBg, hpFill = hpFill, name = name, dist = dist}
end

local function updateESP(d, model, dist)
    local h = model:FindFirstChildOfClass("Humanoid")
    local hp = h and (h.Health / math.max(h.MaxHealth, 1)) or 0
    d.name.Text = model.Name
    d.dist.Text = string.format("[%dm]", math.floor(dist))
    d.hpFill.Size = UDim2.new(math.clamp(hp, 0, 1), 0, 1, 0)
    d.hpFill.BackgroundColor3 = (hp > 0.5) and Color3.fromRGB(0,255,100)
        or (hp > 0.25 and Color3.fromRGB(255,200,0) or Color3.fromRGB(255,50,50))
    local scale = math.clamp(1.6 - (dist / Config.esp_max_dist) * 1.0, 0.4, 1.6)
    d.hpBg.Size = UDim2.new(scale, 0, 0, 4)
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
                        if not espCache[plr.Character] then makeESP(plr.Character, root) end
                        updateESP(espCache[plr.Character], plr.Character, dist)
                    else
                        removeESP(plr.Character)
                    end
                end
            end
        else
            for m in pairs(espCache) do removeESP(m) end
        end
    end
end)

local function makeChams(model, isMonster)
    local hl = Instance.new("Highlight")
    hl.Adornee = model
    hl.FillColor = isMonster and Config.chams_monster_color or Config.chams_color
    hl.OutlineColor = isMonster and Config.chams_monster_outline_color or Config.chams_outline_color
    hl.FillTransparency = Config.chams_opacity
    hl.OutlineTransparency = Config.chams_outline and 0 or 1
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    hl.Parent = GUIPARENT
    chamsCache[model] = hl
end

local function removeChams(model)
    if chamsCache[model] then chamsCache[model]:Destroy(); chamsCache[model] = nil end
end

task.spawn(function()
    while task.wait(0.2) do
        if Config.chams then
            for _, plr in ipairs(P:GetPlayers()) do
                if plr ~= LP and plr.Character and Config.chams_players then
                    if not chamsCache[plr.Character] then makeChams(plr.Character, false) end
                    local hl = chamsCache[plr.Character]
                    hl.FillColor = Config.chams_color
                    hl.OutlineColor = Config.chams_outline_color
                    hl.FillTransparency = Config.chams_opacity
                    hl.OutlineTransparency = Config.chams_outline and 0 or 1
                end
            end
            if Config.chams_monsters then
                for _, d in ipairs(monsters) do
                    if d.M and d.M.Parent then
                        if not chamsCache[d.M] then makeChams(d.M, true) end
                        local hl = chamsCache[d.M]
                        hl.FillColor = Config.chams_monster_color
                        hl.OutlineColor = Config.chams_monster_outline_color
                        hl.FillTransparency = Config.chams_opacity
                        hl.OutlineTransparency = Config.chams_outline and 0 or 1
                    end
                end
            end
        else
            for m in pairs(chamsCache) do removeChams(m) end
        end
    end
end)

local aimCircleGui = Instance.new("ScreenGui")
aimCircleGui.Name = "sAs_pop_AimCircle"
aimCircleGui.ResetOnSpawn = false
aimCircleGui.DisplayOrder = 900
aimCircleGui.IgnoreGuiInset = true
aimCircleGui.Parent = GUIPARENT

local aimCircle = Instance.new("Frame", aimCircleGui)
aimCircle.AnchorPoint = Vector2.new(0.5, 0.5)
aimCircle.Position = UDim2.new(0.5, 0, 0.5, 0)
aimCircle.BackgroundTransparency = 1
aimCircle.BorderSizePixel = 0
aimCircle.Size = UDim2.new(0, Config.aim_fov * 2, 0, Config.aim_fov * 2)
local aimStroke = Instance.new("UIStroke", aimCircle)
aimStroke.Thickness = 2
aimStroke.Transparency = 0.3
aimStroke.Color = Config.aim_color
Instance.new("UICorner", aimCircle).CornerRadius = UDim.new(1, 0)
aimCircle.Visible = false

onChange("aim_fov", function(v) aimCircle.Size = UDim2.new(0, v * 2, 0, v * 2) end)
onChange("aim_color", function(v) aimStroke.Color = v; dot.BackgroundColor3 = v end)
onChange("aim_circle", function(v) aimCircle.Visible = v and Config.aim end)

RS.RenderStepped:Connect(function(dt)
    aimCircle.Visible = Config.aim and Config.aim_circle
    if Config.chams and Config.chams_pulse then
        local pulse = 0.5 + 0.5 * math.sin(tick() * Config.chams_pulse_speed * 2)
        for _, hl in pairs(chamsCache) do
            if hl and hl.Parent then
                hl.OutlineTransparency = Config.chams_outline and (1 - pulse * 0.6) or 1
                hl.FillTransparency = Config.chams_opacity - 0.1 * pulse
            end
        end
    end

    if Config.aim then
        local ctr = Vector2.new(CAM.ViewportSize.X * 0.5, CAM.ViewportSize.Y * 0.5)
        local best, bestD = nil, Config.aim_fov
        for _, plr in ipairs(P:GetPlayers()) do
            if plr ~= LP and plr.Character then
                local head = plr.Character:FindFirstChild("Head")
                if head then
                    local sp, on = CAM:WorldToViewportPoint(head.Position)
                    if on then
                        local md = (Vector2.new(sp.X, sp.Y) - ctr).Magnitude
                        if md < bestD then bestD = md; best = head end
                    end
                end
            end
        end
        for _, d in ipairs(monsters) do
            if d.P and d.P.Parent then
                local sp, on = CAM:WorldToViewportPoint(d.P.Position)
                if on then
                    local md = (Vector2.new(sp.X, sp.Y) - ctr).Magnitude
                    if md < bestD then bestD = md; best = d.P end
                end
            end
        end
        if best then
            local target = CFrame.new(CAM.CFrame.Position, best.Position)
            CAM.CFrame = CAM.CFrame:Lerp(target, math.clamp(dt * (60 / math.max(Config.aim_smooth, 1)), 0, 1))
        end
    end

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

    if math.abs(CAM.FieldOfView - Config.fov) > 0.1 then CAM.FieldOfView = Config.fov end
    if Config.fullbright then
        L.Ambient = Color3.fromRGB(255,255,255); L.Brightness = 2
    else
        L.Ambient = Color3.fromRGB(128,128,128); L.Brightness = 1
    end
end)

local function spawnTracer(fromPos, toPos)
    local p = Instance.new("Part")
    p.Anchored = true; p.CanCollide = false
    p.Material = Enum.Material.Neon
    p.Color = Config.tracers_color
    p.Transparency = 0.2
    local dist = (toPos - fromPos).Magnitude
    p.Size = Vector3.new(Config.tracers_width / 20, Config.tracers_width / 20, dist)
    p.CFrame = CFrame.new(fromPos, toPos) * CFrame.new(0, 0, -dist / 2)
    p.Parent = Workspace
    task.delay(Config.tracers_life, function()
        if p and p.Parent then p:Destroy() end
    end)
end

UIS.InputBegan:Connect(function(input, processed)
    if processed then return end
    if Config.tracers and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
        local char = LP.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if root then
            local target = nil
            local ctr = Vector2.new(CAM.ViewportSize.X * 0.5, CAM.ViewportSize.Y * 0.5)
            local bestD = Config.tracker_radius
            for _, d in ipairs(monsters) do
                if d.P and d.P.Parent then
                    local sp, on = CAM:WorldToViewportPoint(d.P.Position)
                    if on then
                        local md = (Vector2.new(sp.X, sp.Y) - ctr).Magnitude
                        if md < bestD then bestD = md; target = d.P.Position end
                    end
                end
            end
            spawnTracer(root.Position, target or (root.Position + CAM.CFrame.LookVector * 100))
        end
    end
end)
