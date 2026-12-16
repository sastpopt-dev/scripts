local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local Camera = Workspace.CurrentCamera
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")

local LP = Players.LocalPlayer
local P = Players
local CAM = Camera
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

local CFG = {
    SJ = false, Speed = 22, NoClip = false,
    FOV = 90, FB = false,
    Aim = false, AimFOV = 200, AimSmooth = 5, AimShowCircle = false,
    P_ESP = false, P_Color = Color3.fromRGB(0,170,255), P_HiddenColor = Color3.fromRGB(255, 50, 50), P_Dst = 500,
    M_ESP = false, M_Dst = 500,
    L_ESP = false, L_Dst = 500,
    S_ESP = false, S_Color = Color3.fromRGB(0,255,120), S_Dst = 500,
    ESP_Name = true, ESP_Dist = true, ESP_Size = 100, IgnoreDead = true,
    Chams = false, ChamsPlayers = true, ChamsMonsters = true,
    ChamsRange = 500,
    ChamsVisibleColor = Color3.fromRGB(0, 150, 255),
    ChamsHiddenColor  = Color3.fromRGB(255, 50, 50),
    MonsterVisibleColor = Color3.fromRGB(0, 255, 100),
    MonsterHiddenColor  = Color3.fromRGB(255, 50, 50),
    ChamsTransparency = 0.5, ChamsOutline = true,
    Theme = "Glass",
    MenuColor = Color3.fromRGB(14, 14, 20),
    MenuAccent = Color3.fromRGB(88, 101, 242),
    MenuTextColor = Color3.fromRGB(240, 240, 245),
    MenuSizeX = 680, MenuSizeY = 480,
    ToggleBtnSize = 64, ToggleBtnColor = Color3.fromRGB(14, 14, 20),
    ToggleBtnTextColor = Color3.fromRGB(255, 255, 255),
    ToggleBtnVisible = true,
    MenuBlur = 80, MenuGlow = false, MenuGlowSize = 3,
    MenuShadow = true, MenuCorner = 20,
    MenuGradient = true, MenuAnimations = true,
    MenuBackdropBlur = false, MenuBackdropBlurSize = 15,
    SelectedEffect = "None",
    EffectColor = Color3.fromRGB(0, 170, 255),
    EffectSpeed = 1, EffectTransparency = 0.4,
    EffectSize = 1, EffectAmount = 1,
    EffectOrbitRadius = 5, EffectOrbitGlow = true,
    EffectGlowDistance = 4, EffectRGB = false,
    FogEnabled = false, FogColor = Color3.fromRGB(200, 200, 200),
    FogStart = 30, FogEnd = 150,
    BoxESP = false, Waypoints = false,
    Language = "RU", ConfirmExit = true,
}

local SAVE_FILE = "sAs_pop_ultimate.json"
local hasFS = (typeof(writefile) == "function") and (typeof(readfile) == "function")
local LOC = {
    RU = {
        title = "sAs_pop", subtitle = "ULTIMATE v7",
        speed = "Скорость", speedhack = "Спидхак", noclip = "NoClip",
        camera = "Камера", light = "Свет", fullbright = "FullBright",
        esp = "ESP", players = "Игроки", monsters = "Монстры", loot = "Лут", sellers = "Продавцы",
        esp_name = "Имя", esp_dist = "Дистанция", esp_size = "Размер ESP",
        players_dist = "Дистанция игроков", monsters_dist = "Дистанция монстров",
        players_vis = "Игроки (Видим)", players_hid = "Игроки (Невидим)",
        chams = "Chams", chams_enable = "Включить Chams", chams_players = "Chams игроки",
        chams_monsters = "Chams монстры", chams_range = "Дальность",
        chams_transp = "Прозрачность", chams_vis_lbl = "Chams (Видим)", chams_hid_lbl = "Chams (Невидим)",
        monster_colors = "Цвета монстров", monster_vis = "Монстры (Видим)", monster_hid = "Монстры (Невидим)",
        aim = "Аим", aim_enable = "Включить аим", aim_fov = "FOV", aim_smooth = "Плавность", aim_circle = "Круг аима",
        effects = "Эффекты", effects_desc = "Один эффект за раз (3D в мире).", effect_section = "Эффект",
        eff_speed = "Скорость", eff_transp = "Прозрачность", eff_color = "Цвет",
        eff_size = "Размер шаров", eff_amount = "Плотность", eff_rgb = "RGB режим",
        eff_radius = "Радиус кольца", eff_glow = "Свечение кольца", eff_glow_dist = "Дальность свечения",
        config = "Конфиг", save = "💾 Сохранить", load = "📂 Загрузить",
        menu = "Меню", menu_color = "Цвет меню", menu_accent = "Акцент", menu_text = "Текст",
        menu_w = "Ширина", menu_h = "Высота",
        language = "Язык", confirm_exit = "Подтверждение выхода",
        confirm_title = "Выход", confirm_text = "Вы уверены, что хотите выйти?",
        yes = "Да", no = "Нет", off = "❌ Выключить все эффекты",
        saved = "Сохранено", loaded = "Загружено", err_fs = "Нет доступа к файлам",
        toggle = "sAs", world = "Мир", boxes = "ESP Ящики", waypoints = "Метки",
        fog_title = "ТУМАН (Настоящий)", fog_enable = "Включить туман", fog_color = "Цвет тумана",
        fog_start = "Начало (метры)", fog_end = "Конец (метры)",
        crates = "ЯЩИКИ", crates_esp = "ESP Ящики", crates_desc = "Подсвечивает все ящики в мире.",
        waypoints_title = "МЕТКИ", waypoints_enable = "Включить метки",
        waypoints_desc = "Ставит метки на карте (База, Лестницы, и т.д.).",
        themes = "Темы", theme_glass = "Стекло", theme_dark = "Тёмная", theme_light = "Светлая",
        visual_effects = "Визуальные эффекты",
        menu_blur = "Прозрачность (Стекло)", menu_glow = "Свечение меню", menu_glow_size = "Размер свечения",
        menu_shadow = "Тень меню", menu_corner = "Закругление углов",
        menu_gradient = "Градиент", menu_animations = "Анимации",
        menu_backdrop_blur = "Размытие фона", menu_backdrop_blur_size = "Сила размытия",
        effect_names = { Fireflies = "Светлячки", Sparks = "Искры", Rain = "Дождь", Snow = "Снег", Orbits = "Кольцо из шаров", GroundGlow = "Свечение" },
        wp_no_noise = "не шуми", wp_stairs = "лестницы", wp_base = "главная база",
        choose_lang = "Выберите язык", choose_lang_sub = "Choose language",
    },
    EN = {
        title = "sAs_pop", subtitle = "ULTIMATE v7",
        speed = "Speed", speedhack = "Speedhack", noclip = "NoClip",
        camera = "Camera", light = "Light", fullbright = "FullBright",
        esp = "ESP", players = "Players", monsters = "Monsters", loot = "Loot", sellers = "Sellers",
        esp_name = "Name", esp_dist = "Distance", esp_size = "ESP Size",
        players_dist = "Players distance", monsters_dist = "Monsters distance",
        players_vis = "Players (Visible)", players_hid = "Players (Hidden)",
        chams = "Chams", chams_enable = "Enable Chams", chams_players = "Chams players",
        chams_monsters = "Chams monsters", chams_range = "Range",
        chams_transp = "Transparency", chams_vis_lbl = "Chams (Visible)", chams_hid_lbl = "Chams (Hidden)",
        monster_colors = "Monster colors", monster_vis = "Monsters (Visible)", monster_hid = "Monsters (Hidden)",
        aim = "Aim", aim_enable = "Enable aim", aim_fov = "FOV", aim_smooth = "Smoothness", aim_circle = "Aim circle",
        effects = "Effects", effects_desc = "One effect at a time (3D in world).", effect_section = "Effect",
        eff_speed = "Speed", eff_transp = "Transparency", eff_color = "Color",
        eff_size = "Orb size", eff_amount = "Density", eff_rgb = "RGB mode",
        eff_radius = "Ring radius", eff_glow = "Ring glow", eff_glow_dist = "Glow distance",
        config = "Config", save = "💾 Save", load = "📂 Load",
        menu = "Menu", menu_color = "Menu color", menu_accent = "Accent", menu_text = "Text",
        menu_w = "Width", menu_h = "Height",
        language = "Language", confirm_exit = "Confirm exit",
        confirm_title = "Exit", confirm_text = "Are you sure you want to exit?",
        yes = "Yes", no = "No", off = "❌ Disable all effects",
        saved = "Saved", loaded = "Loaded", err_fs = "No file access",
        toggle = "sAs", world = "World", boxes = "Box ESP", waypoints = "Waypoints",
        fog_title = "FOG (Real)", fog_enable = "Enable fog", fog_color = "Fog color",
        fog_start = "Start (meters)", fog_end = "End (meters)",
        crates = "CRATES", crates_esp = "Box ESP", crates_desc = "Highlights all crates in the world.",
        waypoints_title = "WAYPOINTS", waypoints_enable = "Enable waypoints",
        waypoints_desc = "Places markers on the map (Base, Stairs, etc.).",
        themes = "Themes", theme_glass = "Glass", theme_dark = "Dark", theme_light = "Light",
        visual_effects = "Visual effects",
        menu_blur = "Transparency (Glass)", menu_glow = "Menu glow", menu_glow_size = "Glow size",
        menu_shadow = "Menu shadow", menu_corner = "Corner radius",
        menu_gradient = "Gradient", menu_animations = "Animations",
        menu_backdrop_blur = "Background blur", menu_backdrop_blur_size = "Blur strength",
        effect_names = { Fireflies = "Fireflies", Sparks = "Sparks", Rain = "Rain", Snow = "Snow", Orbits = "Orbit ring", GroundGlow = "Glow" },
        wp_no_noise = "keep quiet", wp_stairs = "stairs", wp_base = "main base",
        choose_lang = "Choose language", choose_lang_sub = "Выберите язык",
    },
    ABORT = {
        title = "sAs_pop", subtitle = "v7",
        speed = "Скорость", speedhack = "Спидхак", noclip = "NoClip",
        camera = "Камера", light = "Свет", fullbright = "FullBright",
        esp = "ESP", players = "Игроки", monsters = "Монстры", loot = "Лут", sellers = "Продавцы",
        esp_name = "Имя", esp_dist = "Дист.", esp_size = "Разм. ESP",
        players_dist = "Дист. игр.", monsters_dist = "Дист. мон.",
        players_vis = "Игр. (Вид.)", players_hid = "Игр. (Невид.)",
        chams = "Chams", chams_enable = "Chams", chams_players = "Chams игр.",
        chams_monsters = "Chams монстры", chams_range = "Дальн.",
        chams_transp = "Прозр.", chams_vis_lbl = "Chams (Вид.)", chams_hid_lbl = "Chams (Невид.)",
        monster_colors = "Цвета монстров", monster_vis = "Мон. (Вид.)", monster_hid = "Мон. (Невид.)",
        aim = "Аим", aim_enable = "Аим", aim_fov = "FOV", aim_smooth = "Плавн.", aim_circle = "Круг аима",
        effects = "Эффекты", effects_desc = "Один за раз.", effect_section = "Эффект",
        eff_speed = "Скор.", eff_transp = "Прозр.", eff_color = "Цвет",
        eff_size = "Разм.", eff_amount = "Плотн.", eff_rgb = "RGB",
        eff_radius = "Радиус", eff_glow = "Свеч.", eff_glow_dist = "Дальн. свеч.",
        config = "Конфиг", save = "💾 Сохр.", load = "📂 Загр.",
        menu = "Меню", menu_color = "Цвет", menu_accent = "Акцент", menu_text = "Текст",
        menu_w = "Шир.", menu_h = "Выс.",
        language = "Язык", confirm_exit = "Подтв.",
        confirm_title = "Выход", confirm_text = "Вы уверены?",
        yes = "Да", no = "Нет", off = "❌ Выкл.",
        saved = "OK", loaded = "OK", err_fs = "FS err",
        toggle = "sAs", world = "Мир", boxes = "Ящики", waypoints = "Метки",
        fog_title = "ТУМАН", fog_enable = "Туман", fog_color = "Цвет",
        fog_start = "Нач.", fog_end = "Кон.",
        crates = "ЯЩИКИ", crates_esp = "Ящики", crates_desc = "Подсветка ящиков.",
        waypoints_title = "МЕТКИ", waypoints_enable = "Метки", waypoints_desc = "Метки на карте.",
        themes = "Темы", theme_glass = "Стекло", theme_dark = "Тёмная", theme_light = "Светлая",
        visual_effects = "Визуал",
        menu_blur = "Прозр.", menu_glow = "Свеч.", menu_glow_size = "Разм. свеч.",
        menu_shadow = "Тень", menu_corner = "Скругл.",
        menu_gradient = "Град.", menu_animations = "Аним.",
        menu_backdrop_blur = "Размытие", menu_backdrop_blur_size = "Сила",
        effect_names = { Fireflies = "Светлячки", Sparks = "Искры", Rain = "Дождь", Snow = "Снег", Orbits = "Кольцо", GroundGlow = "Свечение" },
        wp_no_noise = "не шуми", wp_stairs = "лестницы", wp_base = "главная база",
        choose_lang = "Язык", choose_lang_sub = "Language",
    },
}

local function T(key)
    local lang = LOC[CFG.Language] or LOC.RU
    local v = lang[key]
    if v == nil then v = LOC.RU[key] end
    if v == nil then v = key end
    return v
end

local function TEffect(name)
    local lang = LOC[CFG.Language] or LOC.RU
    local tbl = lang.effect_names or LOC.RU.effect_names
    return tbl[name] or name
end
local function Notify(text, color)
    local gui = Instance.new("ScreenGui")
    gui.Name = "sAs_pop_Notify"
    gui.ResetOnSpawn = false
    gui.DisplayOrder = 5000
    gui.Parent = GUIPARENT
    local lbl = Instance.new("TextLabel", gui)
    lbl.Size = UDim2.new(0, 320, 0, 44)
    lbl.Position = UDim2.new(0.5, -160, 0, -60)
    lbl.BackgroundColor3 = color or Color3.fromRGB(88, 101, 242)
    lbl.TextColor3 = Color3.new(1,1,1)
    lbl.Text = text
    lbl.Font = FNM
    lbl.TextSize = 14
    lbl.TextWrapped = true
    Instance.new("UICorner", lbl).CornerRadius = UDim.new(0, 10)
    local stroke = Instance.new("UIStroke", lbl)
    stroke.Color = Color3.new(1,1,1)
    stroke.Transparency = 0.8
    TS:Create(lbl, TweenInfo.new(0.4, Enum.EasingStyle.Back), { Position = UDim2.new(0.5, -160, 0, 20) }):Play()
    task.delay(2.2, function()
        local t = TS:Create(lbl, TweenInfo.new(0.4, Enum.EasingStyle.Quad), { Position = UDim2.new(0.5, -160, 0, -60), BackgroundTransparency = 1 })
        t:Play()
        t.Completed:Connect(function() gui:Destroy() end)
    end)
end

local function SaveCFG(silent)
    if not hasFS then return end
    pcall(function()
        local data = {}
        for k, v in pairs(CFG) do
            if typeof(v) == "Color3" then data[k] = {__c = true, r = v.R, g = v.G, b = v.B}
            elseif typeof(v) == "boolean" or typeof(v) == "number" or typeof(v) == "string" then data[k] = v end
        end
        writefile(SAVE_FILE, HttpService:JSONEncode(data))
    end)
end

local function LoadCFG()
    if not hasFS then return end
    pcall(function()
        if not isfile(SAVE_FILE) then return end
        local data = HttpService:JSONDecode(readfile(SAVE_FILE))
        for k, v in pairs(data) do
            if type(v) == "table" and v.__c then CFG[k] = Color3.new(v.r, v.g, v.b)
            elseif CFG[k] ~= nil and type(v) == type(CFG[k]) then CFG[k] = v end
        end
    end)
end
LoadCFG()

local Monsters, Loot, Sellers = {}, {}, {}
local ActiveESP = {}
local ActiveChams = {}
local OriginalLighting = { Ambient = L.Ambient, Brightness = L.Brightness }

local function IsAliveMob(m)
    if not CFG.IgnoreDead then return true end
    local h = m:FindFirstChildOfClass("Humanoid")
    if h and h.Health <= 0 then return false end
    return true
end
local function IsMob(o)
    if not o or not o:IsA("Model") or o == LP.Character or P:GetPlayerFromCharacter(o) then return false end
    local n = string.lower(o.Name)
    if o:FindFirstChildOfClass("Humanoid") then return true end
    if string.find(n,"monster") or string.find(n,"bacteria") or string.find(n,"hound") then return true end
    return false
end
local function IsLoot(o)
    if not o or not o:IsA("BasePart") then return false end
    local n = string.lower(o.Name)
    if string.find(n,"gold") or string.find(n,"item") or string.find(n,"key") then return true end
    return false
end
local function IsSeller(o)
    if not o or not o:IsA("Model") then return false end
    local n = string.lower(o.Name)
    for _, kw in ipairs({"seller","shop","trader","vendor","merchant","npc","armory","armoury","store","market","buy","cashier"}) do
        if string.find(n, kw) then return true end
    end
    return false
end
task.spawn(function()
    while task.wait(1.5) do
        local m, l, s = {}, {}, {}
        local function Scan(f)
            for _, o in ipairs(f:GetChildren()) do
                if IsMob(o) then
                    if IsAliveMob(o) then
                        local p = o:FindFirstChild("Head") or o:FindFirstChild("HumanoidRootPart") or o:FindFirstChildOfClass("BasePart")
                        if p then table.insert(m, {M = o, P = p}) end
                    end
                elseif IsLoot(o) then table.insert(l, o)
                elseif IsSeller(o) then table.insert(s, o)
                elseif o:IsA("Folder") or o:IsA("Model") then
                    if o ~= LP.Character then Scan(o) end
                end
            end
        end
        Scan(workspace)
        Monsters, Loot, Sellers = m, l, s
    end
end)

local function GetMonsterColor(model, visible)
    if visible == nil then visible = true end
    return visible and CFG.MonsterVisibleColor or CFG.MonsterHiddenColor
end

local function ClosestMob()
    local best, bestD = nil, CFG.AimFOV
    local ctr = Vector2.new(CAM.ViewportSize.X*0.5, CAM.ViewportSize.Y*0.5)
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude
    local exclude = {LP.Character}
    for _, d in ipairs(Monsters) do if d.M then table.insert(exclude, d.M) end end
    for _, p in ipairs(P:GetPlayers()) do if p.Character then table.insert(exclude, p.Character) end end
    rp.FilterDescendantsInstances = exclude
    for _, d in ipairs(Monsters) do
        if d.P and d.P.Parent and IsAliveMob(d.M) then
            local sp, on = CAM:WorldToViewportPoint(d.P.Position)
            if on then
                local md = (Vector2.new(sp.X, sp.Y) - ctr).Magnitude
                if md < bestD then
                    local hit = workspace:Raycast(CAM.CFrame.Position, d.P.Position - CAM.CFrame.Position, rp)
                    if not hit then bestD = md; best = d.P end
                end
            end
        end
    end
    return best
end

local lastAimCheck = 0
local currentAimTarget = nil

RS.RenderStepped:Connect(function(dt)
    if CFG.Aim then
        lastAimCheck = lastAimCheck + dt
        if lastAimCheck > 0.06 then
            lastAimCheck = 0
            currentAimTarget = ClosestMob()
        end
        if currentAimTarget then
            local target = CFrame.new(CAM.CFrame.Position, currentAimTarget.Position)
            local a = math.clamp(dt * (60 / math.max(CFG.AimSmooth, 1)), 0, 1)
            CAM.CFrame = CAM.CFrame:Lerp(target, a)
        end
    end

    local char = LP.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        local rootPart = char:FindFirstChild("HumanoidRootPart")
        if hum then hum.WalkSpeed = CFG.SJ and CFG.Speed or 16 end
        if rootPart then
            local isCurrentlyNoClip = CFG.NoClip
            local wasNoClip = char:GetAttribute("sAs_LastNoClip")
            if isCurrentlyNoClip then
                for _, p in ipairs(char:GetDescendants()) do
                    if p:IsA("BasePart") then p.CanCollide = false end
                end
            else
                if wasNoClip == true then
                    rootPart.CFrame = rootPart.CFrame + Vector3.new(0, 3, 0)
                    task.spawn(function()
                        task.wait(0.1)
                        for _, p in ipairs(char:GetDescendants()) do
                            if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" and p.Name ~= "RightHand" and p.Name ~= "LeftHand" and p.Name ~= "RightUpperArm" and p.Name ~= "LeftUpperArm" and p.Name ~= "RightLowerArm" and p.Name ~= "LeftLowerArm" and not p:FindFirstChild("Weapon") then
                                p.CanCollide = true
                            end
                        end
                    end)
                end
            end
            char:SetAttribute("sAs_LastNoClip", isCurrentlyNoClip)
        end
    end

    if math.abs(CAM.FieldOfView - CFG.FOV) > 0.1 then CAM.FieldOfView = CFG.FOV end

    if CFG.FB then
        L.Ambient = Color3.fromRGB(255,255,255); L.Brightness = 2
    else
        if L.Ambient ~= OriginalLighting.Ambient then L.Ambient = OriginalLighting.Ambient end
        if L.Brightness ~= OriginalLighting.Brightness then L.Brightness = OriginalLighting.Brightness end
    end
end)

RS.Heartbeat:Connect(function()
    if CFG.FogEnabled then
        L.FogColor = CFG.FogColor; L.FogStart = CFG.FogStart; L.FogEnd = CFG.FogEnd
    else
        L.FogStart = 0; L.FogEnd = 100000
    end
end)
local function RemoveESP(o)
    local d = ActiveESP[o]
    if d then
        if d.B then pcall(function() d.B:Destroy() end) end
        ActiveESP[o] = nil
    end
end

local function RefreshESP(o, clr, name, key, maxD)
    if not CFG[key] then RemoveESP(o) return end
    if not o or not o.Parent then RemoveESP(o) return end
    local root = o:FindFirstChild("HumanoidRootPart") or o:FindFirstChild("Head") or o:FindFirstChildOfClass("BasePart")
    if not root then RemoveESP(o) return end
    local lpR = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
    if not lpR then return end
    local d = (root.Position - lpR.Position).Magnitude
    if d > CFG[maxD] then RemoveESP(o) return end

    local x = ActiveESP[o]
    if not x then
        x = {}
        local b = Instance.new("BillboardGui")
        b.AlwaysOnTop = true; b.StudsOffset = Vector3.new(0, 2.5, 0)
        b.Size = UDim2.new(0, 200 * (CFG.ESP_Size / 100), 0, 34 * (CFG.ESP_Size / 100))
        b.Adornee = root; b.Parent = GUIPARENT
        local frame = Instance.new("Frame", b)
        frame.Size = UDim2.new(1, 0, 1, 0); frame.BackgroundColor3 = Color3.new(0, 0, 0); frame.BackgroundTransparency = 0.4
        Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 6)
        local stroke = Instance.new("UIStroke", frame)
        stroke.Color = clr; stroke.Thickness = 1.5
        local t = Instance.new("TextLabel", frame)
        t.Size = UDim2.new(1, 0, 1, 0); t.BackgroundTransparency = 1; t.TextColor3 = clr; t.Font = FNM
        t.TextSize = math.floor(12 * (CFG.ESP_Size / 100)); t.TextStrokeTransparency = 0.5
        x.B = b; x.T = t; x.S = stroke; ActiveESP[o] = x
    else
        x.B.Size = UDim2.new(0, 200 * (CFG.ESP_Size / 100), 0, 34 * (CFG.ESP_Size / 100))
        if x.T then x.T.TextSize = math.floor(12 * (CFG.ESP_Size / 100)) end
    end

    if x.T then
        x.T.TextColor3 = clr
        if x.S then x.S.Color = clr end
        local parts = {}
        if CFG.ESP_Name then table.insert(parts, name) end
        if CFG.ESP_Dist then table.insert(parts, "["..math.floor(d).."m]") end
        x.T.Text = table.concat(parts, " ")
    end
end

local function IsVisible(model)
    local lpChar = LP.Character
    if not lpChar then return false end
    local lpRoot = lpChar:FindFirstChild("HumanoidRootPart")
    if not lpRoot then return false end
    local target = model:FindFirstChild("Head") or model:FindFirstChild("HumanoidRootPart")
    if not target then return false end
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude
    local exclude = {lpChar, model}
    for _, d in ipairs(Monsters) do
        if d.M and d.M ~= model then table.insert(exclude, d.M) end
    end
    for _, p in ipairs(P:GetPlayers()) do
        if p.Character and p.Character ~= model then table.insert(exclude, p.Character) end
    end
    rp.FilterDescendantsInstances = exclude
    local hit = workspace:Raycast(lpRoot.Position, target.Position - lpRoot.Position, rp)
    if not hit then return true end
    if hit.Instance.Transparency > 0.5 then return true end
    return false
end

task.spawn(function()
    while task.wait(0.2) do
        if CFG.P_ESP then
            for _, p in ipairs(P:GetPlayers()) do
                if p ~= LP and p.Character then
                    local vis = IsVisible(p.Character)
                    local textColor = vis and CFG.P_Color or CFG.P_HiddenColor
                    RefreshESP(p.Character, textColor, p.Name, "P_ESP", "P_Dst")
                end
            end
        end
        if CFG.M_ESP then
            for _, d in ipairs(Monsters) do
                if d.M and d.M.Parent and IsAliveMob(d.M) then
                    local vis = IsVisible(d.M)
                    local textColor = GetMonsterColor(d.M, vis)
                    RefreshESP(d.M, textColor, d.M.Name, "M_ESP", "M_Dst")
                end
            end
        end
        if CFG.L_ESP then
            for _, o in ipairs(Loot) do
                if o and o.Parent then RefreshESP(o, Color3.fromRGB(255,220,0), o.Name, "L_ESP", "L_Dst") end
            end
        end
        if CFG.S_ESP then
            for _, o in ipairs(Sellers) do
                if o and o.Parent then RefreshESP(o, CFG.S_Color, o.Name, "S_ESP", "S_Dst") end
            end
        end
        for obj in pairs(ActiveESP) do
            if obj.Parent == nil then RemoveESP(obj) end
        end
    end
end)
local function RemoveChams(model)
    local data = ActiveChams[model]
    if data then
        for _, hl in ipairs(data.Highlights) do
            if hl and hl.Parent then pcall(function() hl:Destroy() end) end
        end
        ActiveChams[model] = nil
    end
end

local function ApplyChams(model, visible, isMonster)
    if not model or not model.Parent then RemoveChams(model) return end
    local lpChar = LP.Character
    local lpRoot = lpChar and lpChar:FindFirstChild("HumanoidRootPart")
    if not lpRoot then RemoveChams(model) return end
    local root = model:FindFirstChild("HumanoidRootPart") or model:FindFirstChild("Head") or model:FindFirstChildOfClass("BasePart")
    if not root then RemoveChams(model) return end
    local dist = (root.Position - lpRoot.Position).Magnitude
    if dist > CFG.ChamsRange then RemoveChams(model) return end

    local clr
    if isMonster and CFG.ChamsMonsters then clr = GetMonsterColor(model, visible)
    else clr = visible and CFG.ChamsVisibleColor or CFG.ChamsHiddenColor end

    local data = ActiveChams[model]
    if not data then
        data = {Highlights = {}}
        local hl = Instance.new("Highlight")
        hl.Adornee = model; hl.Parent = GUIPARENT; hl.FillColor = clr
        hl.FillTransparency = CFG.ChamsTransparency
        hl.OutlineColor = CFG.ChamsOutline and clr or Color3.new(0,0,0)
        hl.OutlineTransparency = CFG.ChamsOutline and 0 or 1
        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        table.insert(data.Highlights, hl); ActiveChams[model] = data
    end
    for _, hl in ipairs(data.Highlights) do
        if hl and hl.Parent then
            hl.FillColor = clr; hl.FillTransparency = CFG.ChamsTransparency
            hl.OutlineColor = CFG.ChamsOutline and clr or Color3.new(0,0,0)
            hl.OutlineTransparency = CFG.ChamsOutline and 0 or 1
        end
    end
end

task.spawn(function()
    while task.wait(0.2) do
        if not CFG.Chams then
            for model in pairs(ActiveChams) do RemoveChams(model) end
        else
            if CFG.ChamsPlayers then
                for _, p in ipairs(P:GetPlayers()) do
                    if p ~= LP and p.Character then ApplyChams(p.Character, IsVisible(p.Character), false) end
                end
            end
            if CFG.ChamsMonsters then
                for _, d in ipairs(Monsters) do
                    if d.M and d.M.Parent and IsAliveMob(d.M) then ApplyChams(d.M, IsVisible(d.M), true) end
                end
            end
            for model in pairs(ActiveChams) do
                if not model.Parent then RemoveChams(model) end
            end
        end
    end
end)
local AimCircleGui = nil
local AimCircleStroke = nil
local function UpdateAimCircle()
    if not CFG.AimShowCircle then
        if AimCircleGui then pcall(function() AimCircleGui:Destroy() end) AimCircleGui = nil AimCircleStroke = nil end
        return
    end
    if not AimCircleGui then
        AimCircleGui = Instance.new("ScreenGui")
        AimCircleGui.Name = "sAs_pop_AimCircle"; AimCircleGui.ResetOnSpawn = false
        AimCircleGui.IgnoreGuiInset = true; AimCircleGui.DisplayOrder = 900; AimCircleGui.Parent = GUIPARENT
        local frame = Instance.new("Frame", AimCircleGui)
        frame.Name = "Frame"; frame.AnchorPoint = Vector2.new(0.5, 0.5)
        frame.Position = UDim2.new(0.5, 0, 0.5, 0); frame.BackgroundTransparency = 1; frame.BorderSizePixel = 0
        AimCircleStroke = Instance.new("UIStroke", frame); AimCircleStroke.Thickness = 2; AimCircleStroke.Transparency = 0.3
        local corner = Instance.new("UICorner", frame); corner.CornerRadius = UDim.new(1, 0)
    end
    local frame = AimCircleGui:FindFirstChild("Frame")
    if frame then
        frame.Size = UDim2.new(0, CFG.AimFOV * 2, 0, CFG.AimFOV * 2)
        if AimCircleStroke then AimCircleStroke.Color = CFG.MenuAccent end
    end
end
task.spawn(function() while task.wait(0.1) do UpdateAimCircle() end end)

local EffectFolder = nil
local EffectRunning = false
local EffectTask = nil
local EffectParts = {}

local function ClearEffectParts()
    if EffectFolder then pcall(function() EffectFolder:Destroy() end) EffectFolder = nil end
    EffectParts = {}
end
local function StopCurrentEffect()
    EffectRunning = false
    if EffectTask then pcall(function() task.cancel(EffectTask) end) EffectTask = nil end
    ClearEffectParts()
end
local function MakeBall(name, size, clr, transparency, parent)
    local p = Instance.new("Part")
    p.Name = name; p.Shape = Enum.PartType.Ball
    p.Size = Vector3.new(size, size, size); p.Color = clr; p.Material = Enum.Material.Neon
    p.Transparency = transparency; p.CanCollide = false; p.Anchored = true
    p.CastShadow = false; p.Locked = true; p.Parent = parent
    return p
end

local function StartEffectByName(name)
    StopCurrentEffect()
    if not name or name == "None" then return end
    local char = LP.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    EffectFolder = Instance.new("Folder"); EffectFolder.Name = "sAs_pop_EffectWorld"; EffectFolder.Parent = workspace
    local clr = CFG.EffectColor; local speed = math.max(CFG.EffectSpeed, 0.1)
    local trans = CFG.EffectTransparency; local pSize = CFG.EffectSize; EffectRunning = true

    if name == "Fireflies" then
        for i = 1, math.floor(15 * CFG.EffectAmount) do
            local p = MakeBall("Firefly", pSize, clr, trans, EffectFolder)
            table.insert(EffectParts, {part = p, angle = math.random() * math.pi * 2, height = math.random(2, 8), radius = math.random(3, 15), speed = math.random(5, 10)/10})
        end
        EffectTask = task.spawn(function()
            while EffectRunning and EffectFolder and EffectFolder.Parent do
                local t = tick() * speed
                if CFG.EffectRGB then clr = Color3.fromHSV((t/10)%1, 1, 1) end
                for _, data in ipairs(EffectParts) do
                    if data.part and data.part.Parent then
                        data.part.Color = clr
                        local a = data.angle + t * data.speed
                        data.part.Position = hrp.Position + Vector3.new(math.cos(a) * data.radius, data.height + math.sin(t * 2 + data.angle) * 1, math.sin(a) * data.radius)
                    end
                end
                task.wait(0.03)
            end
        end)
    elseif name == "Orbits" then
        for i = 1, math.floor(24 * CFG.EffectAmount) do
            local p = MakeBall("OrbitPoint", pSize, clr, trans, EffectFolder)
            table.insert(EffectParts, {part = p, angle = (i / math.floor(24 * CFG.EffectAmount)) * math.pi * 2})
        end
        EffectTask = task.spawn(function()
            local colorStep = 0
            while EffectRunning and EffectFolder and EffectFolder.Parent do
                local t = tick() * speed
                if CFG.EffectRGB then colorStep = colorStep + 0.5 * speed; clr = Color3.fromHSV((colorStep / 360) % 1, 1, 1) end
                for i, data in ipairs(EffectParts) do
                    if data.part and data.part.Parent then
                        local angle = data.angle + t
                        data.part.Position = hrp.Position + Vector3.new(math.cos(angle) * CFG.EffectOrbitRadius, math.sin(t * 2 + i) * 1.5, math.sin(angle) * CFG.EffectOrbitRadius)
                        data.part.Color = clr
                        if CFG.EffectOrbitGlow then
                            local light = data.part:FindFirstChildOfClass("PointLight") or Instance.new("PointLight", data.part)
                            light.Color = clr; light.Range = CFG.EffectGlowDistance; light.Brightness = 2
                        end
                    end
                end
                task.wait(0.03)
            end
        end)
    end
end

local function RefreshEffects() StartEffectByName(CFG.SelectedEffect) end
-- Box ESP + Waypoints
local function getBoxColor(crate)
    local bestColor = crate.Color
    for _, child in pairs(crate:GetChildren()) do
        if child:IsA("BasePart") then
            local c = child.Color
            local r, g, b = math.floor(c.R * 255), math.floor(c.G * 255), math.floor(c.B * 255)
            if r > 150 or g > 150 or b > 150 then return c end
        end
    end
    return bestColor
end

local function createBoxESP(crate)
    if crate:FindFirstChild("ESP_Highlight") then return end
    local currentColor = getBoxColor(crate)
    local hl = Instance.new("Highlight")
    hl.Name = "ESP_Highlight"; hl.Adornee = crate; hl.FillTransparency = 1
    hl.OutlineColor = currentColor; hl.OutlineTransparency = 0
    hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop; hl.Parent = crate
    local bb = Instance.new("BillboardGui")
    bb.Name = "ESP_Text"; bb.Size = UDim2.new(0, 60, 0, 30); bb.StudsOffset = Vector3.new(0, -2.5, 0)
    bb.AlwaysOnTop = true; bb.Parent = crate
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, 0, 1, 0); lbl.BackgroundTransparency = 1; lbl.TextColor3 = currentColor
    lbl.Font = Enum.Font.SourceSansBold; lbl.Text = "Box"; lbl.TextStrokeColor3 = Color3.new(0,0,0)
    lbl.TextStrokeTransparency = 0; lbl.TextSize = 18; lbl.Parent = bb
end

task.spawn(function()
    while task.wait(2) do
        if CFG.BoxESP then
            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj.Name == "Body" and obj:IsA("BasePart") then task.spawn(createBoxESP, obj) end
            end
        else
            for _, obj in ipairs(workspace:GetDescendants()) do
                if obj.Name == "ESP_Highlight" or obj.Name == "ESP_Text" then obj:Destroy() end
            end
        end
    end
end)

workspace.DescendantAdded:Connect(function(obj)
    if obj.Name == "Body" and obj:IsA("BasePart") and CFG.BoxESP then
        task.wait(0.1)
        createBoxESP(obj)
    end
end)

local waypointFolder = nil
local waypointsList = {
    { pos = Vector3.new(-731, 18, 679), textKey = "wp_no_noise" },
    { pos = Vector3.new(-1134, 20, 462), textKey = "wp_stairs" },
    { pos = Vector3.new(-829, 10, -110), textKey = "wp_base" }
}

local function toggleWaypoints()
    if CFG.Waypoints then
        if not waypointFolder then
            waypointFolder = Instance.new("Folder"); waypointFolder.Name = "sAs_Waypoints"; waypointFolder.Parent = workspace
            for _, wp in ipairs(waypointsList) do
                local marker = Instance.new("Part")
                marker.Shape = Enum.PartType.Ball; marker.Size = Vector3.new(2, 2, 2)
                marker.Position = wp.pos; marker.Anchored = true; marker.CanCollide = false
                marker.Material = Enum.Material.Neon; marker.Color = CFG.MenuAccent; marker.Transparency = 0
                marker.Parent = waypointFolder
                local bb = Instance.new("BillboardGui")
                bb.Size = UDim2.new(0, 100, 0, 40); bb.StudsOffset = Vector3.new(0, 2.5, 0)
                bb.AlwaysOnTop = true; bb.Parent = marker
                local lbl = Instance.new("TextLabel")
                lbl.Size = UDim2.new(1, 0, 1, 0); lbl.BackgroundTransparency = 1; lbl.TextColor3 = CFG.MenuAccent
                lbl.Text = T(wp.textKey); lbl.Font = Enum.Font.SourceSansBold; lbl.TextSize = 14
                lbl.TextStrokeColor3 = Color3.new(0,0,0); lbl.TextStrokeTransparency = 0; lbl.Parent = bb
            end
        end
    else
        if waypointFolder then waypointFolder:Destroy(); waypointFolder = nil end
    end
end
