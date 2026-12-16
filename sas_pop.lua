local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local LP = Players.LocalPlayer
local PARENT = LP:WaitForChild("PlayerGui")

local ACCENT = Color3.fromRGB(157, 78, 221)
local ACCENT2 = Color3.fromRGB(199, 125, 255)
local BG_WIN = Color3.fromRGB(14, 11, 22)
local BG_CARD = Color3.fromRGB(27, 22, 43)
local TEXT = Color3.fromRGB(255, 255, 255)
local TEXT_DIM = Color3.fromRGB(166, 158, 184)
local BORDER = Color3.fromRGB(255, 255, 255)
local FONT = Enum.Font.GothamMedium
local FONT_BOLD = Enum.Font.GothamBold

local lang = "RU"
local LOC = {
    RU = {
        main="Главная", visuals="Визуал", aim="Аим", misc="Разное", configs="Конфиги", settings="Настройки",
        movement="Движение", speedhack="Спидхак", speed="Скорость", noclip="NoClip",
        camera="Камера", fov="FOV", fullbright="FullBright",
        aimfov="FOV аима", aimsmooth="Плавность", aimcircle="Круг аима", aim_enable="Включить аим",
        world="Мир", fog="Туман", boxesp="Box ESP", waypoints="Метки",
        esp="ESP", esp_players="Игроки", esp_monsters="Монстры",
        esp_loot="Лут", esp_sellers="Продавцы", espsize="Размер ESP",
        pcolor="Цвет игроков", mcolor="Цвет монстров",
        chams="Chams", chams_players="Chams игроки", chams_monsters="Chams монстры",
        chams_pcolor="Цвет игроков", chams_mcolor="Цвет монстров", chamstransp="Прозрачность",
        effects="Эффекты", effect_orbit="Orbit Ring", effect_fireflies="Светлячки", effect_color="Цвет эффекта",
        interface="Интерфейс", animations="Анимации", blur="Размытие", gradient="Градиент",
        misc_fov="FOV", misc_smooth="Плавность",
        automation="Автоматизация", autoaim="Авто-аим", autoloot="Авто-лут", autosell="Авто-продажа",
        safety="Безопасность", confirmexit="Подтв. выхода", antiafk="Анти-АФК",
        accent_color="Акцентный цвет", appearance="Внешний вид",
        glassopacity="Прозрачность стекла", blurstrength="Сила размытия", corner="Скругление",
        danger_zone="Опасная зона", reset_all="Сбросить всё",
        reset_desc="Вернуть настройки по умолчанию", reset="Сброс",
        search="Поиск профиля…", load="Загрузить", save="Сохранить",
        profiles={
            {name="Default", desc="Стандартный профиль · 12 настроек"},
            {name="PvP", desc="Аим + ESP · 18 настроек"},
            {name="Farm", desc="Автолут + Speed · 9 настроек"},
            {name="Stealth", desc="Минимум функций · 4 настройки"},
        },
    },
    EN = {
        main="Main", visuals="Visuals", aim="Aim", misc="Misc", configs="Configs", settings="Settings",
        movement="Movement", speedhack="Speedhack", speed="Speed", noclip="NoClip",
        camera="Camera", fov="FOV", fullbright="FullBright",
        aimfov="Aim FOV", aimsmooth="Smoothness", aimcircle="Aim Circle", aim_enable="Enable Aim",
        world="World", fog="Fog", boxesp="Box ESP", waypoints="Waypoints",
        esp="ESP", esp_players="Players", esp_monsters="Monsters",
        esp_loot="Loot", esp_sellers="Sellers", espsize="ESP Size",
        pcolor="Players Color", mcolor="Monsters Color",
        chams="Chams", chams_players="Chams Players", chams_monsters="Chams Monsters",
        chams_pcolor="Players Color", chams_mcolor="Monsters Color", chamstransp="Transparency",
        effects="Effects", effect_orbit="Orbit Ring", effect_fireflies="Fireflies", effect_color="Effect Color",
        interface="Interface", animations="Animations", blur="Blur", gradient="Gradient",
        misc_fov="FOV", misc_smooth="Smoothness",
        automation="Automation", autoaim="Auto Aim", autoloot="Auto Loot", autosell="Auto Sell",
        safety="Safety", confirmexit="Confirm Exit", antiafk="Anti AFK",
        accent_color="Accent Color", appearance="Appearance",
        glassopacity="Glass Opacity", blurstrength="Blur Strength", corner="Corner Radius",
        danger_zone="Danger Zone", reset_all="Reset All Settings",
        reset_desc="Return settings to default", reset="Reset",
        search="Search profile…", load="Load", save="Save",
        profiles={
            {name="Default", desc="Standard profile · 12 settings"},
            {name="PvP", desc="Aim + ESP · 18 settings"},
            {name="Farm", desc="Auto Loot + Speed · 9 settings"},
            {name="Stealth", desc="Minimal features · 4 settings"},
        },
    },
}

local function T(k)
    local t = LOC[lang] or LOC.RU
    return t[k] or LOC.RU[k] or k
end

local state = {
    speedhack=false, speed=22, noclip=false,
    fov=90, fullbright=false,
    aim=false, aimfov=200, aimsmooth=5, aimcircle=false,
    fog=false, boxesp=false, waypoints=false,
    esp_players=true, esp_monsters=true, esp_loot=false, esp_sellers=false,
    espsize=100, pcolor=Color3.fromRGB(0,170,255), mcolor=Color3.fromRGB(0,255,100),
    chams=false, chams_players=true, chams_monsters=true,
    chams_pcolor=Color3.fromRGB(0,150,255), chams_mcolor=Color3.fromRGB(0,255,100), chamstransp=0.5,
    effect_orbit=false, effect_fireflies=false, effect_color=Color3.fromRGB(157,78,221),
    animations=true, blur=true, gradient=true,
    misc_fov=90, misc_smooth=5,
    autoaim=false, autoloot=false, autosell=false,
    confirmexit=true, antiafk=true,
    glassopacity=0.85, blurstrength=40, corner=20,
}

local function new(cls, props, parent)
    local i = Instance.new(cls)
    for k, v in pairs(props or {}) do i[k] = v end
    if parent then i.Parent = parent end
    return i
end

local function corner(i, r)
    return new("UICorner", {CornerRadius=UDim.new(0, r)}, i)
end

local function stroke(i, c, t, tr)
    return new("UIStroke", {
        Color = c or BORDER,
        Thickness = t or 1,
        Transparency = tr or 0.5,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, i)
end

local gui = new("ScreenGui", {
    Name = "sAs_iOS",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 1000,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, PARENT)

local win = new("Frame", {
    Name = "Window",
    Size = UDim2.new(0, 760, 0, 520),
    Position = UDim2.new(0.5, -380, 0.5, -260),
    BackgroundColor3 = BG_WIN,
    BackgroundTransparency = 0.15,
    BorderSizePixel = 0,
    Active = true,
}, gui)
local closeBtn = new("TextButton", {
    Name = "Close",
    Size = UDim2.new(0, 30, 0, 30),
    Position = UDim2.new(1, -42, 0, 12),
    BackgroundColor3 = Color3.fromRGB(255,255,255),
    BackgroundTransparency = 0.94,
    Text = "×",
    TextColor3 = TEXT_DIM,
    Font = FONT_BOLD,
    TextSize = 18,
    AutoButtonColor = false,
    ZIndex = 20,
}, win)
corner(closeBtn, 15)
stroke(closeBtn, BORDER, 1, 0.85)

closeBtn.MouseEnter:Connect(function()
    closeBtn.BackgroundColor3 = Color3.fromRGB(220,60,60)
    closeBtn.BackgroundTransparency = 0.75
    closeBtn.TextColor3 = Color3.fromRGB(255,138,138)
end)

closeBtn.MouseLeave:Connect(function()
    closeBtn.BackgroundColor3 = Color3.fromRGB(255,255,255)
    closeBtn.BackgroundTransparency = 0.94
    closeBtn.TextColor3 = TEXT_DIM
end)

local side = new("Frame", {
    Name = "Side",
    Size = UDim2.new(0, 190, 1, 0),
    BackgroundColor3 = Color3.fromRGB(10, 8, 18),
    BackgroundTransparency = 0.65,
    BorderSizePixel = 0,
}, win)
stroke(side, BORDER, 1, 0.9)

local brand = new("Frame", {
    Size = UDim2.new(1, -24, 0, 60),
    Position = UDim2.new(0, 12, 0, 12),
    BackgroundTransparency = 1,
}, side)

local bdot = new("Frame", {
    Size = UDim2.new(0, 30, 0, 30),
    Position = UDim2.new(0, 0, 0.5, -15),
    BackgroundColor3 = ACCENT,
    BorderSizePixel = 0,
}, brand)
corner(bdot, 10)
new("UIGradient", {
    Rotation = 45,
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, ACCENT),
        ColorSequenceKeypoint.new(1, ACCENT2),
    }),
}, bdot)

new("TextLabel", {
    Size = UDim2.new(1, -40, 0, 18),
    Position = UDim2.new(0, 40, 0.5, -20),
    BackgroundTransparency = 1,
    Text = "sAs Overlay",
    TextColor3 = TEXT,
    Font = FONT_BOLD,
    TextSize = 15,
    TextXAlignment = Enum.TextXAlignment.Left,
}, brand)

new("TextLabel", {
    Size = UDim2.new(1, -40, 0, 14),
    Position = UDim2.new(0, 40, 0.5, 0),
    BackgroundTransparency = 1,
    Text = "CLIENT",
    TextColor3 = TEXT_DIM,
    Font = FONT,
    TextSize = 10,
    TextXAlignment = Enum.TextXAlignment.Left,
}, brand)

local tabs = {
    { id = "main", icon = "◈" },
    { id = "visuals", icon = "◉" },
    { id = "aim", icon = "◎" },
    { id = "misc", icon = "◌" },
    { id = "configs", icon = "▤" },
    { id = "settings", icon = "⚙" },
}

local tabBtns, tabPages = {}, {}
local curTab = "main"

local tabList = new("Frame", {
    Size = UDim2.new(1, -16, 1, -200),
    Position = UDim2.new(0, 8, 0, 92),
    BackgroundTransparency = 1,
}, side)
new("UIListLayout", {
    Padding = UDim.new(0, 6),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, tabList)

local content = new("Frame", {
    Size = UDim2.new(1, -190, 1, 0),
    Position = UDim2.new(0, 190, 0, 0),
    BackgroundTransparency = 1,
}, win)
local function refreshTabs()
    for id, btn in pairs(tabBtns) do
        local active = (id == curTab)
        btn.BackgroundTransparency = active and 0.75 or 1
        btn.BackgroundColor3 = active and ACCENT or Color3.fromRGB(255,255,255)
        local lbl = btn:FindFirstChild("Label")
        local ico = btn:FindFirstChild("Icon")
        if lbl then
            lbl.TextColor3 = active and TEXT or TEXT_DIM
            lbl.TextTransparency = active and 0 or 0.4
        end
        if ico then
            ico.TextColor3 = active and TEXT or TEXT_DIM
            ico.TextTransparency = active and 0 or 0.4
        end
    end
    for id, pg in pairs(tabPages) do
        pg.Visible = (id == curTab)
    end
end

for i, t in ipairs(tabs) do
    local btn = new("TextButton", {
        Name = "Tab_" .. t.id,
        Size = UDim2.new(1, 0, 0, 38),
        BackgroundColor3 = Color3.fromRGB(255,255,255),
        BackgroundTransparency = 1,
        Text = "",
        AutoButtonColor = false,
        LayoutOrder = i,
    }, tabList)
    corner(btn, 10)

    local ico = new("TextLabel", {
        Name = "Icon",
        Size = UDim2.new(0, 18, 0, 18),
        Position = UDim2.new(0, 10, 0.5, -9),
        BackgroundTransparency = 1,
        Text = t.icon,
        TextColor3 = TEXT_DIM,
        TextTransparency = 0.4,
        Font = FONT,
        TextSize = 16,
    }, btn)

    local lbl = new("TextLabel", {
        Name = "Label",
        Size = UDim2.new(1, -40, 1, 0),
        Position = UDim2.new(0, 36, 0, 0),
        BackgroundTransparency = 1,
        Text = T(t.id),
        TextColor3 = TEXT_DIM,
        TextTransparency = 0.4,
        Font = FONT,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, btn)

    btn.MouseButton1Click:Connect(function()
        curTab = t.id
        refreshTabs()
    end)
    tabBtns[t.id] = btn

    local page = new("Frame", {
        Name = "Page_" .. t.id,
        Size = UDim2.new(1, -44, 1, -44),
        Position = UDim2.new(0, 22, 0, 22),
        BackgroundTransparency = 1,
        Visible = (t.id == curTab),
    }, content)
    tabPages[t.id] = page
end

local function makeCard(parent, title, height, order)
    local card = new("Frame", {
        Size = UDim2.new(1, 0, 0, height or 60),
        BackgroundColor3 = BG_CARD,
        BackgroundTransparency = 0.35,
        BorderSizePixel = 0,
        LayoutOrder = order or 1,
    }, parent)
    corner(card, 14)
    stroke(card, BORDER, 1, 0.9)
    if title then
        new("TextLabel", {
            Size = UDim2.new(1, -24, 0, 20),
            Position = UDim2.new(0, 12, 0, 6),
            BackgroundTransparency = 1,
            Text = string.upper(title),
            TextColor3 = TEXT_DIM,
            Font = FONT_BOLD,
            TextSize = 10,
            TextXAlignment = Enum.TextXAlignment.Left,
        }, card)
    end
    return card
end

local function makeRow(parent, label, y)
    local row = new("Frame", {
        Size = UDim2.new(1, 0, 0, 36),
        Position = UDim2.new(0, 0, 0, y),
        BackgroundTransparency = 1,
    }, parent)
    new("TextLabel", {
        Size = UDim2.new(1, -60, 0, 36),
        Position = UDim2.new(0, 16, 0, 0),
        BackgroundTransparency = 1,
        Text = T(label),
        TextColor3 = TEXT,
        Font = FONT,
        TextSize = 13,
        TextXAlignment = Enum.TextXAlignment.Left,
    }, row)
    return row
end
local function makeToggle(parent, y, key, initial)
    state[key] = initial
    local row = makeRow(parent, key, y)
    local tg = new("TextButton", {
        Size = UDim2.new(0, 46, 0, 27),
        Position = UDim2.new(1, -60, 0.5, -13),
        BackgroundColor3 = state[key] and ACCENT or Color3.fromRGB(120,120,140),
        BackgroundTransparency = 0.2,
        Text = "",
        AutoButtonColor = false,
    }, row)
    corner(tg, 14)
    local knob = new("Frame", {
        Size = UDim2.new(0, 21, 0, 21),
        Position = state[key] and UDim2.new(1, -23, 0.5, -10.5) or UDim2.new(0, 2, 0.5, -10.5),
        BackgroundColor3 = Color3.fromRGB(255,255,255),
        BorderSizePixel = 0,
    }, tg)
    corner(knob, 11)
    tg.MouseButton1Click:Connect(function()
        state[key] = not state[key]
        TweenService:Create(knob, TweenInfo.new(0.2), {
            Position = state[key] and UDim2.new(1, -23, 0.5, -10.5) or UDim2.new(0, 2, 0.5, -10.5),
        }):Play()
        TweenService:Create(tg, TweenInfo.new(0.2), {
            BackgroundColor3 = state[key] and ACCENT or Color3.fromRGB(120,120,140),
        }):Play()
    end)
    return tg, row
end

local function makeSlider(parent, y, key, min, max, step)
    local row = makeRow(parent, key, y)
    local bg = new("Frame", {
        Size = UDim2.new(0, 180, 0, 4),
        Position = UDim2.new(1, -220, 0.5, -2),
        BackgroundColor3 = Color3.fromRGB(255,255,255),
        BackgroundTransparency = 0.85,
        BorderSizePixel = 0,
    }, row)
    corner(bg, 2)
    local fill = new("Frame", {
        Size = UDim2.new((state[key] - min) / (max - min), 0, 1, 0),
        BackgroundColor3 = ACCENT,
        BorderSizePixel = 0,
    }, bg)
    corner(fill, 2)
    local knob = new("Frame", {
        Size = UDim2.new(0, 16, 0, 16),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new((state[key] - min) / (max - min), 0, 0.5, 0),
        BackgroundColor3 = Color3.fromRGB(255,255,255),
        BorderSizePixel = 0,
    }, bg)
    corner(knob, 8)
    local val = new("TextLabel", {
        Size = UDim2.new(0, 50, 0, 20),
        Position = UDim2.new(1, -50, 0.5, -10),
        BackgroundTransparency = 1,
        Text = tostring(state[key]),
        TextColor3 = ACCENT2,
        Font = FONT_BOLD,
        TextSize = 12,
        TextXAlignment = Enum.TextXAlignment.Right,
    }, row)
    local drag = false
    local function upd(x)
        local ax, aw = bg.AbsolutePosition.X, bg.AbsoluteSize.X
        local rel = math.clamp((x - ax) / aw, 0, 1)
        local v = min + rel * (max - min)
        v = math.floor(v / step + 0.5) * step
        v = math.clamp(v, min, max)
        state[key] = v
        fill.Size = UDim2.new((v - min) / (max - min), 0, 1, 0)
        knob.Position = UDim2.new((v - min) / (max - min), 0, 0.5, 0)
        val.Text = tostring(v)
    end
    bg.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            drag = true
            upd(inp.Position.X)
        end
    end)
    UserInputService.InputChanged:Connect(function(inp)
        if drag and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
            upd(inp.Position.X)
        end
    end)
    UserInputService.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            drag = false
        end
    end)
    return bg, row
end
local visPage = tabPages["visuals"]
new("UIListLayout", {
    Padding = UDim.new(0, 8),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, visPage)

local vc1 = makeCard(visPage, T("esp"), 236, 1)
makeToggle(vc1, 26, "esp_players", true)
makeToggle(vc1, 62, "esp_monsters", true)
makeToggle(vc1, 98, "esp_loot", false)
makeToggle(vc1, 134, "esp_sellers", false)
makeSlider(vc1, 170, "espsize", 10, 300, 10)
makeColor(vc1, 200, "pcolor")

local vc2 = makeCard(visPage, T("chams"), 200, 2)
makeToggle(vc2, 26, "chams", false)
makeToggle(vc2, 62, "chams_players", true)
makeToggle(vc2, 98, "chams_monsters", true)
makeColor(vc2, 134, "chams_pcolor")
makeSlider(vc2, 170, "chamstransp", 0, 1, 0.05)

local vc3 = makeCard(visPage, T("effects"), 168, 3)
makeToggle(vc3, 26, "effect_orbit", false)
makeToggle(vc3, 62, "effect_fireflies", false)
makeColor(vc3, 98, "effect_color")

local aimPage = tabPages["aim"]
new("UIListLayout", {
    Padding = UDim.new(0, 8),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, aimPage)

local ac1 = makeCard(aimPage, T("aim"), 168, 1)
makeToggle(ac1, 26, "aim", false)
makeSlider(ac1, 62, "aimfov", 10, 600, 5)
makeSlider(ac1, 98, "aimsmooth", 1, 20, 1)
makeToggle(ac1, 134, "aimcircle", false)
local miscPage = tabPages["misc"]
new("UIListLayout", {
    Padding = UDim.new(0, 8),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, miscPage)

local mm1 = makeCard(miscPage, T("interface"), 132, 1)
makeToggle(mm1, 26, "animations", true)
makeToggle(mm1, 62, "blur", true)
makeToggle(mm1, 98, "gradient", true)

local mm2 = makeCard(miscPage, T("camera"), 96, 2)
makeSlider(mm2, 26, "misc_fov", 70, 140, 1)
makeSlider(mm2, 62, "misc_smooth", 1, 20, 1)

local mm3 = makeCard(miscPage, T("automation"), 132, 3)
makeToggle(mm3, 26, "autoaim", false)
makeToggle(mm3, 62, "autoloot", false)
makeToggle(mm3, 98, "autosell", false)

local mm4 = makeCard(miscPage, T("safety"), 132, 4)
makeToggle(mm4, 26, "confirmexit", true)
makeToggle(mm4, 62, "antiafk", true)
local cfgPage = tabPages["configs"]
new("UIListLayout", {
    Padding = UDim.new(0, 8),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, cfgPage)

local sb = new("Frame", {
    Size = UDim2.new(1, 0, 0, 36),
    BackgroundColor3 = Color3.fromRGB(255,255,255),
    BackgroundTransparency = 0.9,
    BorderSizePixel = 0,
    LayoutOrder = 1,
}, cfgPage)
corner(sb, 12)
stroke(sb, BORDER, 1, 0.85)
new("TextLabel", {
    Size = UDim2.new(0, 24, 1, 0),
    Position = UDim2.new(0, 10, 0, 0),
    BackgroundTransparency = 1,
    Text = "⌕",
    TextColor3 = TEXT_DIM,
    Font = FONT,
    TextSize = 16,
}, sb)
local searchInput = new("TextBox", {
    Size = UDim2.new(1, -44, 1, 0),
    Position = UDim2.new(0, 34, 0, 0),
    BackgroundTransparency = 1,
    Text = "",
    PlaceholderText = T("search"),
    PlaceholderColor3 = TEXT_DIM,
    TextColor3 = TEXT,
    Font = FONT,
    TextSize = 13,
    ClearTextOnFocus = false,
}, sb)

local profileCards = {}
local function rebuildProfiles()
    for _, c in ipairs(profileCards) do
        if c and c.Parent then c:Destroy() end
    end
    profileCards = {}
    for i, p in ipairs(LOC[lang].profiles) do
        local card = new("Frame", {
            Size = UDim2.new(1, 0, 0, 64),
            BackgroundColor3 = BG_CARD,
            BackgroundTransparency = 0.35,
            BorderSizePixel = 0,
            LayoutOrder = i + 1,
        }, cfgPage)
        corner(card, 14)
        stroke(card, BORDER, 1, 0.9)
        new("TextLabel", {
            Size = UDim2.new(1, -180, 0, 20),
            Position = UDim2.new(0, 16, 0, 12),
            BackgroundTransparency = 1,
            Text = p.name,
            TextColor3 = TEXT,
            Font = FONT_BOLD,
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Left,
        }, card)
        new("TextLabel", {
            Size = UDim2.new(1, -180, 0, 16),
            Position = UDim2.new(0, 16, 0, 36),
            BackgroundTransparency = 1,
            Text = p.desc,
            TextColor3 = TEXT_DIM,
            Font = FONT,
            TextSize = 11,
            TextXAlignment = Enum.TextXAlignment.Left,
        }, card)
        local lb = new("TextButton", {
            Size = UDim2.new(0, 60, 0, 30),
            Position = UDim2.new(1, -140, 0.5, -15),
            BackgroundColor3 = Color3.fromRGB(255,255,255),
            BackgroundTransparency = 0.92,
            Text = T("load"),
            TextColor3 = TEXT,
            Font = FONT_BOLD,
            TextSize = 12,
            AutoButtonColor = false,
        }, card)
        corner(lb, 10)
        stroke(lb, BORDER, 1, 0.85)
        local sbb = new("TextButton", {
            Size = UDim2.new(0, 60, 0, 30),
            Position = UDim2.new(1, -72, 0.5, -15),
            BackgroundColor3 = Color3.fromRGB(255,255,255),
            BackgroundTransparency = 0.92,
            Text = T("save"),
            TextColor3 = TEXT,
            Font = FONT_BOLD,
            TextSize = 12,
            AutoButtonColor = false,
        }, card)
        corner(sbb, 10)
        stroke(sbb, BORDER, 1, 0.85)
        table.insert(profileCards, card)
    end
end

local setPage = tabPages["settings"]
new("UIListLayout", {
    Padding = UDim.new(0, 8),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, setPage)

local sc1 = makeCard(setPage, T("accent_color"), 92, 1)
local accents = {
    Color3.fromRGB(157,78,221),
    Color3.fromRGB(124,58,237),
    Color3.fromRGB(177,74,237),
    Color3.fromRGB(217,70,239),
    Color3.fromRGB(99,102,241),
    Color3.fromRGB(168,85,247),
}
for i, c in ipairs(accents) do
    local dot = new("TextButton", {
        Size = UDim2.new(0, 30, 0, 30),
        Position = UDim2.new(0, 16 + (i - 1) * 40, 0, 42),
        BackgroundColor3 = c,
        Text = "",
        AutoButtonColor = false,
    }, sc1)
    corner(dot, 15)
    stroke(dot, BORDER, 1, 0.9)
    dot.MouseButton1Click:Connect(function()
        ACCENT = c
        ACCENT2 = Color3.new(
            math.min(1, c.R + 0.16),
            math.min(1, c.G + 0.18),
            math.min(1, c.B + 0.14)
        )
        refreshTabs()
    end)
end

local sc2 = makeCard(setPage, T("appearance"), 168, 2)
makeSlider(sc2, 26, "glassopacity", 0.5, 1, 0.05)
makeSlider(sc2, 62, "blurstrength", 0, 60, 2)
makeSlider(sc2, 98, "corner", 0, 30, 2)

local sc3 = makeCard(setPage, T("danger_zone"), 96, 3)
new("TextLabel", {
    Size = UDim2.new(1, -140, 0, 18),
    Position = UDim2.new(0, 16, 0, 28),
    BackgroundTransparency = 1,
    Text = T("reset_all"),
    TextColor3 = TEXT,
    Font = FONT,
    TextSize = 13,
    TextXAlignment = Enum.TextXAlignment.Left,
}, sc3)
new("TextLabel", {
    Size = UDim2.new(1, -140, 0, 14),
    Position = UDim2.new(0, 16, 0, 48),
    BackgroundTransparency = 1,
    Text = T("reset_desc"),
    TextColor3 = TEXT_DIM,
    Font = FONT,
    TextSize = 11,
    TextXAlignment = Enum.TextXAlignment.Left,
}, sc3)
local resetBtn = new("TextButton", {
    Size = UDim2.new(0, 72, 0, 30),
    Position = UDim2.new(1, -86, 0.5, -15),
    BackgroundColor3 = Color3.fromRGB(220,60,60),
    BackgroundTransparency = 0.75,
    Text = T("reset"),
    TextColor3 = Color3.fromRGB(255,138,138),
    Font = FONT_BOLD,
    TextSize = 12,
    AutoButtonColor = false,
}, sc3)
corner(resetBtn, 10)
stroke(resetBtn, Color3.fromRGB(220,60,60), 1, 0.6)

local langCard = makeCard(setPage, "Language", 92, 4)
local ruBtn = new("TextButton", {
    Size = UDim2.new(0, 140, 0, 34),
    Position = UDim2.new(0, 16, 0, 42),
    BackgroundColor3 = ACCENT,
    BackgroundTransparency = 0.25,
    Text = "Русский",
    TextColor3 = TEXT,
    Font = FONT_BOLD,
    TextSize = 13,
    AutoButtonColor = false,
}, langCard)
corner(ruBtn, 10)
stroke(ruBtn, BORDER, 1, 0.85)
local enBtn = new("TextButton", {
    Size = UDim2.new(0, 140, 0, 34),
    Position = UDim2.new(0, 166, 0, 42),
    BackgroundColor3 = Color3.fromRGB(255,255,255),
    BackgroundTransparency = 0.92,
    Text = "English",
    TextColor3 = TEXT,
    Font = FONT_BOLD,
    TextSize = 13,
    AutoButtonColor = false,
}, langCard)
corner(enBtn, 10)
stroke(enBtn, BORDER, 1, 0.85)

local function applyLang()
    for id, btn in pairs(tabBtns) do
        local lbl = btn:FindFirstChild("Label")
        if lbl then lbl.Text = T(id) end
    end
    refreshTabs()
    rebuildProfiles()
end

ruBtn.MouseButton1Click:Connect(function()
    lang = "RU"
    ruBtn.BackgroundColor3 = ACCENT
    ruBtn.BackgroundTransparency = 0.25
    enBtn.BackgroundColor3 = Color3.fromRGB(255,255,255)
    enBtn.BackgroundTransparency = 0.92
    applyLang()
end)

enBtn.MouseButton1Click:Connect(function()
    lang = "EN"
    enBtn.BackgroundColor3 = ACCENT
    enBtn.BackgroundTransparency = 0.25
    ruBtn.BackgroundColor3 = Color3.fromRGB(255,255,255)
    ruBtn.BackgroundTransparency = 0.92
    applyLang()
end)

local langScreen = new("ScreenGui", {
    Name = "sAs_Lang",
    ResetOnSpawn = false,
    IgnoreGuiInset = true,
    DisplayOrder = 2000,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, PARENT)

local langBg = new("Frame", {
    Size = UDim2.new(1, 0, 1, 0),
    BackgroundColor3 = Color3.fromRGB(10, 8, 18),
    BorderSizePixel = 0,
}, langScreen)
new("UIGradient", {
    Rotation = 135,
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 20, 35)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(40, 30, 70)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 15, 25)),
    }),
}, langBg)

new("TextLabel", {
    Size = UDim2.new(1, 0, 0, 60),
    Position = UDim2.new(0, 0, 0.22, 0),
    BackgroundTransparency = 1,
    Text = "Выберите язык / Choose language",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Font = FONT_BOLD,
    TextSize = 28,
}, langScreen)

new("TextLabel", {
    Size = UDim2.new(1, 0, 0, 30),
    Position = UDim2.new(0, 0, 0.22, 60),
    BackgroundTransparency = 1,
    Text = "sAs Overlay",
    TextColor3 = TEXT_DIM,
    Font = FONT,
    TextSize = 15,
}, langScreen)

local function makeLangBtn(text, code, xOff)
    local b = new("TextButton", {
        Size = UDim2.new(0, 220, 0, 70),
        Position = UDim2.new(0.5, xOff, 0.5, -35),
        BackgroundColor3 = ACCENT,
        Text = text,
        TextColor3 = Color3.fromRGB(255, 255, 255),
        Font = FONT_BOLD,
        TextSize = 20,
        AutoButtonColor = false,
    }, langScreen)
    corner(b, 16)
    stroke(b, BORDER, 1, 0.85)
    b.MouseButton1Click:Connect(function()
        lang = code
        langScreen:Destroy()
        win.Visible = true
        applyLang()
    end)
    return b
end

makeLangBtn("Русский", "RU", -240)
makeLangBtn("English", "EN", 20)

win.Visible = false

local hidden = false
local fab

local function toggleMenu(force)
    hidden = (type(force) == "boolean") and force or (not hidden)
    win.Visible = not hidden
    if fab then
        fab.Visible = hidden
    end
end

fab = new("TextButton", {
    Name = "FAB",
    Size = UDim2.new(0, 48, 0, 48),
    Position = UDim2.new(0, 22, 1, -70),
    BackgroundColor3 = ACCENT,
    Text = "◐",
    TextColor3 = Color3.fromRGB(255, 255, 255),
    Font = FONT_BOLD,
    TextSize = 20,
    AutoButtonColor = false,
    Visible = false,
    ZIndex = 9999,
}, gui)
corner(fab, 24)
stroke(fab, BORDER, 1, 0.9)

closeBtn.MouseButton1Click:Connect(function() toggleMenu(true) end)
fab.MouseButton1Click:Connect(function() toggleMenu(false) end)

UserInputService.InputBegan:Connect(function(inp, gp)
    if gp then return end
    if inp.KeyCode == Enum.KeyCode.Insert or inp.KeyCode == Enum.KeyCode.RightShift then
        toggleMenu()
    end
end)

local draggingFab = false
local fabStartX, fabStartY, fabStartPos
fab.InputBegan:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
        draggingFab = true
        fabStartX = inp.Position.X
        fabStartY = inp.Position.Y
        fabStartPos = fab.Position
    end
end)
UserInputService.InputChanged:Connect(function(inp)
    if draggingFab and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
        local dx = inp.Position.X - fabStartX
        local dy = inp.Position.Y - fabStartY
        fab.Position = UDim2.new(fabStartPos.X.Scale, fabStartPos.X.Offset + dx, fabStartPos.Y.Scale, fabStartPos.Y.Offset + dy)
    end
end)
UserInputService.InputEnded:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
        draggingFab = false
    end
end)

rebuildProfiles()
refreshTabs()
corner(win, 20)
stroke(win, BORDER, 1, 0.9)
