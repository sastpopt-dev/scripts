local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local LP = Players.LocalPlayer
local PARENT = LP:WaitForChild("PlayerGui")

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
_G.state = state

local UI = { onChange = nil }
_G.UI = UI

local function fireChange(key, value)
    if UI.onChange then
        pcall(UI.onChange, key, value)
    end
end

local THEMES = {
    LiquidGlass = {
        name="Liquid Glass",
        bgWin=Color3.fromRGB(20,16,34), transWin=0.5,
        bgCard=Color3.fromRGB(30,24,50), transCard=0.55,
        accent=Color3.fromRGB(157,78,221), accent2=Color3.fromRGB(199,125,255),
        text=Color3.fromRGB(255,255,255), textDim=Color3.fromRGB(190,180,210),
        border=Color3.fromRGB(255,255,255), borderTrans=0.55,
        strokeThick=1.5,
    },
    DarkPurple = {
        name="Dark Purple",
        bgWin=Color3.fromRGB(18,13,29), transWin=0.05,
        bgCard=Color3.fromRGB(27,22,43), transCard=0.25,
        accent=Color3.fromRGB(157,78,221), accent2=Color3.fromRGB(199,125,255),
        text=Color3.fromRGB(255,255,255), textDim=Color3.fromRGB(166,158,184),
        border=Color3.fromRGB(157,78,221), borderTrans=0.7,
        strokeThick=1,
    },
    Dark = {
        name="Dark",
        bgWin=Color3.fromRGB(20,20,24), transWin=0.05,
        bgCard=Color3.fromRGB(32,32,38), transCard=0.2,
        accent=Color3.fromRGB(10,132,255), accent2=Color3.fromRGB(90,180,255),
        text=Color3.fromRGB(255,255,255), textDim=Color3.fromRGB(150,150,160),
        border=Color3.fromRGB(255,255,255), borderTrans=0.85,
        strokeThick=1,
    },
    Light = {
        name="Light",
        bgWin=Color3.fromRGB(242,242,247), transWin=0.05,
        bgCard=Color3.fromRGB(255,255,255), transCard=0.15,
        accent=Color3.fromRGB(157,78,221), accent2=Color3.fromRGB(199,125,255),
        text=Color3.fromRGB(20,20,25), textDim=Color3.fromRGB(110,110,120),
        border=Color3.fromRGB(0,0,0), borderTrans=0.85,
        strokeThick=1,
    },
}

local CurrentTheme = "DarkPurple"
local CurrentAccent = nil
local lang = "RU"
local LOC = {
    RU = {
        title="sAs Overlay", main="Главная", visuals="Визуал", aim="Аим",
        misc="Разное", configs="Конфиги", settings="Настройки",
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
        themes="Темы", theme_glass="Liquid Glass", theme_purple="Dark Purple",
        theme_dark="Dark", theme_light="Light",
        language="Язык", ru="Русский", en="English",
        choose_lang="Выберите язык", choose_sub="Choose language",
        preview="ПРЕДПРОСМОТР",
        profiles={
            {name="Default", desc="Стандартный профиль · 12 настроек"},
            {name="PvP", desc="Аим + ESP · 18 настроек"},
            {name="Farm", desc="Автолут + Speed · 9 настроек"},
            {name="Stealth", desc="Минимум функций · 4 настройки"},
        },
    },
    EN = {
        title="sAs Overlay", main="Main", visuals="Visuals", aim="Aim",
        misc="Misc", configs="Configs", settings="Settings",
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
        themes="Themes", theme_glass="Liquid Glass", theme_purple="Dark Purple",
        theme_dark="Dark", theme_light="Light",
        language="Language", ru="Русский", en="English",
        choose_lang="Choose language", choose_sub="Выберите язык",
        preview="LIVE PREVIEW",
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
        Color = c or Color3.fromRGB(255,255,255),
        Thickness = t or 1,
        Transparency = tr or 0.5,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, i)
end
local ThemeObjects = {
    Backgrounds = {},
    Cards = {},
    Texts = {},
    Dims = {},
    Accents = {},
    Strokes = {},
    Tabs = {},
    Toggles = {},
    SliderFills = {},
    ThemeButtons = {},
}

local function regBackground(o) table.insert(ThemeObjects.Backgrounds, o) end
local function regCard(o) table.insert(ThemeObjects.Cards, o) end
local function regText(o) table.insert(ThemeObjects.Texts, o) end
local function regDim(o) table.insert(ThemeObjects.Dims, o) end
local function regAccent(o) table.insert(ThemeObjects.Accents, o) end
local function regStroke(o) table.insert(ThemeObjects.Strokes, o) end

local function UpdateTheme()
    local th = THEMES[CurrentTheme]
    if CurrentAccent then
        th.accent = CurrentAccent
        th.accent2 = Color3.new(
            math.min(1, CurrentAccent.R + 0.16),
            math.min(1, CurrentAccent.G + 0.18),
            math.min(1, CurrentAccent.B + 0.14)
        )
    end

    for _, o in ipairs(ThemeObjects.Backgrounds) do
        if o and o.Parent then
            TweenService:Create(o, TweenInfo.new(0.2), {
                BackgroundColor3 = th.bgWin,
                BackgroundTransparency = th.transWin,
            }):Play()
        end
    end

    for _, o in ipairs(ThemeObjects.Cards) do
        if o and o.Parent then
            TweenService:Create(o, TweenInfo.new(0.2), {
                BackgroundColor3 = th.bgCard,
                BackgroundTransparency = th.transCard,
            }):Play()
        end
    end

    for _, o in ipairs(ThemeObjects.Texts) do
        if o and o.Parent then
            TweenService:Create(o, TweenInfo.new(0.2), {
                TextColor3 = th.text,
            }):Play()
        end
    end

    for _, o in ipairs(ThemeObjects.Dims) do
        if o and o.Parent then
            TweenService:Create(o, TweenInfo.new(0.2), {
                TextColor3 = th.textDim,
            }):Play()
        end
    end

    for _, o in ipairs(ThemeObjects.Accents) do
        if o and o.Parent then
            TweenService:Create(o, TweenInfo.new(0.2), {
                BackgroundColor3 = th.accent,
            }):Play()
        end
    end

    for _, o in ipairs(ThemeObjects.Strokes) do
        if o and o.Parent then
            TweenService:Create(o, TweenInfo.new(0.2), {
                Color = th.border,
                Transparency = th.borderTrans,
                Thickness = th.strokeThick,
            }):Play()
        end
    end

    for id, btn in pairs(ThemeObjects.Tabs) do
        local active = (id == curTab)
        TweenService:Create(btn, TweenInfo.new(0.2), {
            BackgroundColor3 = active and th.accent or Color3.fromRGB(255,255,255),
            BackgroundTransparency = active and 0.75 or 1,
        }):Play()
        local lbl = btn:FindFirstChild("Label")
        local ico = btn:FindFirstChild("Icon")
        if lbl then
            TweenService:Create(lbl, TweenInfo.new(0.2), {
                TextColor3 = active and Color3.fromRGB(255,255,255) or th.textDim,
                TextTransparency = active and 0 or 0.4,
            }):Play()
        end
        if ico then
            TweenService:Create(ico, TweenInfo.new(0.2), {
                TextColor3 = active and Color3.fromRGB(255,255,255) or th.textDim,
                TextTransparency = active and 0 or 0.4,
            }):Play()
        end
    end

    for key, b in pairs(ThemeObjects.ThemeButtons) do
        local active = (key == CurrentTheme)
        TweenService:Create(b, TweenInfo.new(0.2), {
            BackgroundColor3 = active and th.accent or th.bgCard,
            BackgroundTransparency = active and 0.25 or th.transCard,
        }):Play()
        TweenService:Create(b, TweenInfo.new(0.2), {
            TextColor3 = active and Color3.fromRGB(255,255,255) or th.text,
        }):Play()
    end

    for _, fill in ipairs(ThemeObjects.SliderFills) do
        if fill and fill.Parent then
            TweenService:Create(fill, TweenInfo.new(0.2), {
                BackgroundColor3 = th.accent,
            }):Play()
        end
    end

    for _, tg in ipairs(ThemeObjects.Toggles) do
        if tg and tg.Parent then
            local key = tg:GetAttribute("cfgKey")
            if key and state[key] then
                TweenService:Create(tg, TweenInfo.new(0.2), {
                    BackgroundColor3 = th.accent,
                }):Play()
            end
        end
    end
end

local gui = new("ScreenGui", {
    Name="sAs_iOS", ResetOnSpawn=false, IgnoreGuiInset=true,
    DisplayOrder=1000, ZIndexBehavior=Enum.ZIndexBehavior.Sibling,
}, PARENT)

local MainFrame = new("Frame", {
    Name="MainFrame", Size=UDim2.new(0,760,0,520),
    Position=UDim2.new(0.5,-380,0.5,-260),
    BackgroundColor3=THEMES[CurrentTheme].bgWin,
    BackgroundTransparency=THEMES[CurrentTheme].transWin,
    BorderSizePixel=0, Active=true, ClipsDescendants=true,
}, gui)
corner(MainFrame, 20)
local mainStroke = stroke(MainFrame, THEMES[CurrentTheme].border, THEMES[CurrentTheme].strokeThick, THEMES[CurrentTheme].borderTrans)
regBackground(MainFrame)
regStroke(mainStroke)
local TopBar = new("Frame", {
    Name="TopBar", Size=UDim2.new(1,0,0,40),
    Position=UDim2.new(0,0,0,0),
    BackgroundTransparency=1, Active=true,
}, MainFrame)

local CloseButton = new("TextButton", {
    Name="CloseButton", Size=UDim2.new(0,28,0,28),
    AnchorPoint=Vector2.new(1, 0.5),
    Position=UDim2.new(1, -10, 0.5, 0),
    BackgroundColor3=Color3.fromRGB(255,255,255),
    BackgroundTransparency=0.92,
    Text="×", TextColor3=THEMES[CurrentTheme].textDim,
    Font=Enum.Font.GothamBold, TextSize=18,
    AutoButtonColor=false, ZIndex=10,
}, TopBar)
corner(CloseButton, 14)
local closeStroke = stroke(CloseButton, THEMES[CurrentTheme].border, 1, 0.85)
regDim(CloseButton)
regStroke(closeStroke)

CloseButton.MouseEnter:Connect(function()
    CloseButton.BackgroundColor3 = Color3.fromRGB(220,60,60)
    CloseButton.BackgroundTransparency = 0.75
    CloseButton.TextColor3 = Color3.fromRGB(255,138,138)
end)
CloseButton.MouseLeave:Connect(function()
    CloseButton.BackgroundColor3 = Color3.fromRGB(255,255,255)
    CloseButton.BackgroundTransparency = 0.92
    CloseButton.TextColor3 = THEMES[CurrentTheme].textDim
end)

local Sidebar = new("Frame", {
    Name="Sidebar", Size=UDim2.new(0,190,1,0),
    Position=UDim2.new(0,0,0,0),
    BackgroundColor3=THEMES[CurrentTheme].bgCard,
    BackgroundTransparency=THEMES[CurrentTheme].transCard + 0.1,
    BorderSizePixel=0, ClipsDescendants=true,
}, MainFrame)
local sideStroke = stroke(Sidebar, THEMES[CurrentTheme].border, 1, 0.9)
regCard(Sidebar)
regStroke(sideStroke)

local brand = new("Frame", {
    Size=UDim2.new(1,-24,0,60), Position=UDim2.new(0,12,0,48),
    BackgroundTransparency=1,
}, Sidebar)

local bdot = new("Frame", {
    Size=UDim2.new(0,30,0,30), Position=UDim2.new(0,0,0.5,-15),
    BackgroundColor3=THEMES[CurrentTheme].accent, BorderSizePixel=0,
}, brand)
corner(bdot, 10)
regAccent(bdot)
new("UIGradient", {
    Rotation=45,
    Color=ColorSequence.new({
        ColorSequenceKeypoint.new(0, THEMES[CurrentTheme].accent),
        ColorSequenceKeypoint.new(1, THEMES[CurrentTheme].accent2),
    }),
}, bdot)

local brandName = new("TextLabel", {
    Size=UDim2.new(1,-40,0,20), Position=UDim2.new(0,40,0.5,-10),
    BackgroundTransparency=1, Text=T("title"),
    TextColor3=THEMES[CurrentTheme].text,
    Font=Enum.Font.GothamBold, TextSize=15,
    TextXAlignment=Enum.TextXAlignment.Left,
}, brand)
regText(brandName)

local tabs = {
    {id="main", icon="◈"},
    {id="visuals", icon="◉"},
    {id="aim", icon="◎"},
    {id="misc", icon="◌"},
    {id="configs", icon="▤"},
    {id="settings", icon="⚙"},
}
local tabBtns, tabPages = {}, {}
local curTab = "main"

local tabList = new("Frame", {
    Size=UDim2.new(1,-16,1,-210), Position=UDim2.new(0,8,0,116),
    BackgroundTransparency=1,
}, Sidebar)
new("UIListLayout", {
    Padding=UDim.new(0,6), SortOrder=Enum.SortOrder.LayoutOrder,
}, tabList)

local content = new("Frame", {
    Name="ContentArea", Size=UDim2.new(1,-190,1,-40),
    Position=UDim2.new(0,190,0,40),
    BackgroundTransparency=1, ClipsDescendants=true,
}, MainFrame)
local function refreshTabs()
    local th = THEMES[CurrentTheme]
    for id, btn in pairs(tabBtns) do
        local active = (id == curTab)
        TweenService:Create(btn, TweenInfo.new(0.2), {
            BackgroundTransparency = active and 0.75 or 1,
            BackgroundColor3 = active and th.accent or Color3.fromRGB(255,255,255),
        }):Play()
        local lbl = btn:FindFirstChild("Label")
        local ico = btn:FindFirstChild("Icon")
        if lbl then
            TweenService:Create(lbl, TweenInfo.new(0.2), {
                TextColor3 = active and Color3.fromRGB(255,255,255) or th.textDim,
                TextTransparency = active and 0 or 0.4,
            }):Play()
        end
        if ico then
            TweenService:Create(ico, TweenInfo.new(0.2), {
                TextColor3 = active and Color3.fromRGB(255,255,255) or th.textDim,
                TextTransparency = active and 0 or 0.4,
            }):Play()
        end
    end
    for id, pg in pairs(tabPages) do
        pg.Visible = (id == curTab)
    end
end

for i, t in ipairs(tabs) do
    local btn = new("TextButton", {
        Name="Tab_"..t.id, Size=UDim2.new(1,0,0,38),
        BackgroundColor3=Color3.fromRGB(255,255,255), BackgroundTransparency=1,
        Text="", AutoButtonColor=false, LayoutOrder=i,
    }, tabList)
    corner(btn, 10)
    new("TextLabel", {
        Name="Icon", Size=UDim2.new(0,18,0,18), Position=UDim2.new(0,10,0.5,-9),
        BackgroundTransparency=1, Text=t.icon, TextColor3=THEMES[CurrentTheme].textDim,
        TextTransparency=0.4, Font=Enum.Font.GothamMedium, TextSize=16,
    }, btn)
    new("TextLabel", {
        Name="Label", Size=UDim2.new(1,-40,1,0), Position=UDim2.new(0,36,0,0),
        BackgroundTransparency=1, Text=T(t.id),
        TextColor3=THEMES[CurrentTheme].textDim, TextTransparency=0.4,
        Font=Enum.Font.GothamMedium, TextSize=13,
        TextXAlignment=Enum.TextXAlignment.Left,
    }, btn)

    btn.MouseButton1Click:Connect(function()
        curTab = t.id
        refreshTabs()
    end)
    tabBtns[t.id] = btn
    ThemeObjects.Tabs[t.id] = btn

    local page = new("ScrollingFrame", {
        Name="Page_"..t.id,
        Size=UDim2.new(1,-16,1,-16),
        Position=UDim2.new(0,8,0,8),
        BackgroundTransparency=1,
        BorderSizePixel=0,
        AutomaticCanvasSize=Enum.AutomaticSize.Y,
        CanvasSize=UDim2.new(0,0,0,0),
        ScrollingDirection=Enum.ScrollingDirection.Y,
        ScrollBarThickness=3,
        ClipsDescendants=true,
        Visible=(t.id == curTab),
    }, content)
    new("UIListLayout", {
        Padding=UDim.new(0,8),
        SortOrder=Enum.SortOrder.LayoutOrder,
    }, page)
    new("UIPadding", {
        PaddingBottom=UDim.new(0,15),
    }, page)
    tabPages[t.id] = page
end

local function makeCard(parent, title, height, order)
    local th = THEMES[CurrentTheme]
    local card = new("Frame", {
        Size=UDim2.new(1,0,0,height or 60),
        BackgroundColor3=th.bgCard, BackgroundTransparency=th.transCard,
        BorderSizePixel=0, LayoutOrder=order or 1,
        ClipsDescendants=true,
    }, parent)
    corner(card, 14)
    local cs = stroke(card, th.border, 1, 0.9)
    regCard(card)
    regStroke(cs)
    if title then
        local lbl = new("TextLabel", {
            Size=UDim2.new(1,-24,0,20), Position=UDim2.new(0,12,0,6),
            BackgroundTransparency=1, Text=string.upper(title),
            TextColor3=th.textDim, Font=Enum.Font.GothamBold, TextSize=10,
            TextXAlignment=Enum.TextXAlignment.Left,
        }, card)
        regDim(lbl)
    end
    return card
end
local function makeRow(parent, label, y)
    local th = THEMES[CurrentTheme]
    local row = new("Frame", {
        Size=UDim2.new(1,0,0,36), Position=UDim2.new(0,0,0,y),
        BackgroundTransparency=1,
    }, parent)
    local lbl = new("TextLabel", {
        Size=UDim2.new(1,-60,0,36), Position=UDim2.new(0,16,0,0),
        BackgroundTransparency=1, Text=T(label),
        TextColor3=th.text, Font=Enum.Font.GothamMedium, TextSize=13,
        TextXAlignment=Enum.TextXAlignment.Left,
    }, row)
    regText(lbl)
    return row
end

local function makeToggle(parent, y, key, initial, callback)
    state[key] = initial
    local th = THEMES[CurrentTheme]
    local row = makeRow(parent, key, y)
    local tg = new("TextButton", {
        Size=UDim2.new(0,46,0,27), Position=UDim2.new(1,-60,0.5,-13),
        BackgroundColor3=state[key] and th.accent or Color3.fromRGB(120,120,140),
        BackgroundTransparency=0.2, Text="", AutoButtonColor=false,
    }, row)
    corner(tg, 14)
    tg:SetAttribute("cfgKey", key)
    local knob = new("Frame", {
        Size=UDim2.new(0,21,0,21),
        Position=state[key] and UDim2.new(1,-23,0.5,-10.5) or UDim2.new(0,2,0.5,-10.5),
        BackgroundColor3=Color3.fromRGB(255,255,255), BorderSizePixel=0,
    }, tg)
    corner(knob, 11)
    table.insert(ThemeObjects.Toggles, tg)

    tg.MouseButton1Click:Connect(function()
        state[key] = not state[key]
        TweenService:Create(knob, TweenInfo.new(0.2), {
            Position = state[key] and UDim2.new(1,-23,0.5,-10.5) or UDim2.new(0,2,0.5,-10.5),
        }):Play()
        TweenService:Create(tg, TweenInfo.new(0.2), {
            BackgroundColor3 = state[key] and THEMES[CurrentTheme].accent or Color3.fromRGB(120,120,140),
        }):Play()
        fireChange(key, state[key])
        if callback then pcall(callback, state[key]) end
    end)
    return tg, row
end

local function makeSlider(parent, y, key, min, max, step, callback)
    local th = THEMES[CurrentTheme]
    local row = makeRow(parent, key, y)
    local bg = new("Frame", {
        Size=UDim2.new(0,180,0,4), Position=UDim2.new(1,-220,0.5,-2),
        BackgroundColor3=Color3.fromRGB(255,255,255), BackgroundTransparency=0.85,
        BorderSizePixel=0,
    }, row)
    corner(bg, 2)
    local fill = new("Frame", {
        Size=UDim2.new((state[key]-min)/(max-min),0,1,0),
        BackgroundColor3=th.accent, BorderSizePixel=0,
    }, bg)
    corner(fill, 2)
    table.insert(ThemeObjects.SliderFills, fill)
    local knob = new("Frame", {
        Size=UDim2.new(0,16,0,16), AnchorPoint=Vector2.new(0.5,0.5),
        Position=UDim2.new((state[key]-min)/(max-min),0,0.5,0),
        BackgroundColor3=Color3.fromRGB(255,255,255), BorderSizePixel=0,
    }, bg)
    corner(knob, 8)
    local val = new("TextLabel", {
        Size=UDim2.new(0,50,0,20), Position=UDim2.new(1,-50,0.5,-10),
        BackgroundTransparency=1, Text=tostring(state[key]),
        TextColor3=th.accent2, Font=Enum.Font.GothamBold, TextSize=12,
        TextXAlignment=Enum.TextXAlignment.Right,
    }, row)
    regAccent(val)

    local drag = false
    local function upd(x)
        local ax, aw = bg.AbsolutePosition.X, bg.AbsoluteSize.X
        if aw <= 0 then return end
        local rel = math.clamp((x-ax)/aw, 0, 1)
        local v = min + rel*(max-min)
        v = math.floor(v/step + 0.5)*step
        v = math.clamp(v, min, max)
        state[key] = v
        fill.Size = UDim2.new((v-min)/(max-min),0,1,0)
        knob.Position = UDim2.new((v-min)/(max-min),0,0.5,0)
        val.Text = tostring(v)
        fireChange(key, v)
        if callback then pcall(callback, v) end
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
local function makeColor(parent, y, key, callback)
    local row = makeRow(parent, key, y)
    local sw = new("Frame", {
        Size=UDim2.new(0,26,0,26), Position=UDim2.new(1,-42,0.5,-13),
        BackgroundColor3=state[key], BorderSizePixel=0,
    }, row)
    corner(sw, 8)
    stroke(sw, Color3.fromRGB(255,255,255), 1, 0.7)
    local hues = {0,45,90,135,180,225,270,315}
    local idx = 1
    local btn = new("TextButton", {
        Size=UDim2.new(1,0,1,0), BackgroundTransparency=1,
        Text="", AutoButtonColor=false,
    }, row)
    btn.MouseButton1Click:Connect(function()
        idx = (idx % #hues) + 1
        state[key] = Color3.fromHSV(hues[idx]/360, 0.8, 1)
        sw.BackgroundColor3 = state[key]
        fireChange(key, state[key])
        if callback then pcall(callback, state[key]) end
    end)
    return sw, row
end

local mainPage = tabPages["main"]
local mc1 = makeCard(mainPage, T("movement"), 168, 1)
makeToggle(mc1, 26, "speedhack", false)
makeSlider(mc1, 62, "speed", 16, 300, 1)
makeToggle(mc1, 98, "noclip", false)

local mc2 = makeCard(mainPage, T("camera"), 96, 2)
makeSlider(mc2, 26, "fov", 70, 140, 1)
makeToggle(mc2, 62, "fullbright", false)

local mc3 = makeCard(mainPage, T("world"), 132, 3)
makeToggle(mc3, 26, "fog", false)
makeToggle(mc3, 62, "boxesp", false)
makeToggle(mc3, 98, "waypoints", false)

local visPage = tabPages["visuals"]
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
local ac1 = makeCard(aimPage, T("aim"), 168, 1)
makeToggle(ac1, 26, "aim", false)
makeSlider(ac1, 62, "aimfov", 10, 600, 5)
makeSlider(ac1, 98, "aimsmooth", 1, 20, 1)
makeToggle(ac1, 134, "aimcircle", false)
local miscPage = tabPages["misc"]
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

local sb = new("Frame", {
    Size=UDim2.new(1,0,0,36),
    BackgroundColor3=Color3.fromRGB(255,255,255), BackgroundTransparency=0.9,
    BorderSizePixel=0, LayoutOrder=1,
}, cfgPage)
corner(sb, 12)
local sbStroke = stroke(sb, THEMES[CurrentTheme].border, 1, 0.85)
regStroke(sbStroke)

new("TextLabel", {
    Size=UDim2.new(0,24,1,0), Position=UDim2.new(0,10,0,0),
    BackgroundTransparency=1, Text="⌕",
    TextColor3=THEMES[CurrentTheme].textDim, Font=Enum.Font.GothamMedium, TextSize=16,
}, sb)

local searchInput = new("TextBox", {
    Size=UDim2.new(1,-44,1,0), Position=UDim2.new(0,34,0,0),
    BackgroundTransparency=1, Text="", PlaceholderText=T("search"),
    PlaceholderColor3=THEMES[CurrentTheme].textDim,
    TextColor3=THEMES[CurrentTheme].text,
    Font=Enum.Font.GothamMedium, TextSize=13, ClearTextOnFocus=false,
}, sb)

local profileCards = {}
local function rebuildProfiles()
    for _, c in ipairs(profileCards) do
        if c and c.Parent then c:Destroy() end
    end
    profileCards = {}

    for i, p in ipairs(LOC[lang].profiles) do
        local th = THEMES[CurrentTheme]
        local card = new("Frame", {
            Size=UDim2.new(1,0,0,64),
            BackgroundColor3=th.bgCard, BackgroundTransparency=th.transCard,
            BorderSizePixel=0, LayoutOrder=i+1,
            ClipsDescendants=true,
        }, cfgPage)
        corner(card, 14)
        local cStroke = stroke(card, th.border, 1, 0.9)
        regCard(card)
        regStroke(cStroke)

        local nameLbl = new("TextLabel", {
            Size=UDim2.new(1,-180,0,20), Position=UDim2.new(0,16,0,12),
            BackgroundTransparency=1, Text=p.name, TextColor3=th.text,
            Font=Enum.Font.GothamBold, TextSize=14,
            TextXAlignment=Enum.TextXAlignment.Left,
        }, card)
        regText(nameLbl)

        local descLbl = new("TextLabel", {
            Size=UDim2.new(1,-180,0,16), Position=UDim2.new(0,16,0,36),
            BackgroundTransparency=1, Text=p.desc, TextColor3=th.textDim,
            Font=Enum.Font.GothamMedium, TextSize=11,
            TextXAlignment=Enum.TextXAlignment.Left,
        }, card)
        regDim(descLbl)

        local loadBtn = new("TextButton", {
            Size=UDim2.new(0,60,0,30), Position=UDim2.new(1,-140,0.5,-15),
            BackgroundColor3=Color3.fromRGB(255,255,255), BackgroundTransparency=0.92,
            Text=T("load"), TextColor3=th.text,
            Font=Enum.Font.GothamBold, TextSize=12, AutoButtonColor=false,
        }, card)
        corner(loadBtn, 10)
        local loadStroke = stroke(loadBtn, th.border, 1, 0.85)
        regText(loadBtn)
        regStroke(loadStroke)

        local saveBtn = new("TextButton", {
            Size=UDim2.new(0,60,0,30), Position=UDim2.new(1,-72,0.5,-15),
            BackgroundColor3=Color3.fromRGB(255,255,255), BackgroundTransparency=0.92,
            Text=T("save"), TextColor3=th.text,
            Font=Enum.Font.GothamBold, TextSize=12, AutoButtonColor=false,
        }, card)
        corner(saveBtn, 10)
        local saveStroke = stroke(saveBtn, th.border, 1, 0.85)
        regText(saveBtn)
        regStroke(saveStroke)

        loadBtn.MouseButton1Click:Connect(function()
            loadBtn.Text = "✓"
            fireChange("_profileLoaded", p.name)
            task.delay(1.2, function()
                loadBtn.Text = T("load")
            end)
        end)
        saveBtn.MouseButton1Click:Connect(function()
            saveBtn.Text = "✓"
            fireChange("_profileSaved", p.name)
            task.delay(1.2, function()
                saveBtn.Text = T("save")
            end)
        end)

        table.insert(profileCards, card)
    end
end
local setPage = tabPages["settings"]

local themeCard = makeCard(setPage, T("themes"), 132, 1)
local themeBtns = {}
local themeOrder = {"LiquidGlass", "DarkPurple", "Dark", "Light"}
for i, key in ipairs(themeOrder) do
    local th = THEMES[CurrentTheme]
    local b = new("TextButton", {
        Size=UDim2.new(0,150,0,30),
        Position=UDim2.new(0, 16 + ((i-1) % 2) * 160, 0, 32 + math.floor((i-1)/2) * 38),
        BackgroundColor3=th.bgCard, BackgroundTransparency=th.transCard,
        Text=THEMES[key].name, TextColor3=th.text,
        Font=Enum.Font.GothamBold, TextSize=12, AutoButtonColor=false,
    }, themeCard)
    corner(b, 10)
    local bs = stroke(b, th.border, 1, 0.85)
    regStroke(bs)
    regText(b)

    b.MouseButton1Click:Connect(function()
        CurrentTheme = key
        UpdateTheme()
    end)

    themeBtns[key] = b
    ThemeObjects.ThemeButtons[key] = b
end

local accentCard = makeCard(setPage, T("accent_color"), 92, 2)
local accents = {
    Color3.fromRGB(157,78,221), Color3.fromRGB(124,58,237), Color3.fromRGB(177,74,237),
    Color3.fromRGB(217,70,239), Color3.fromRGB(99,102,241), Color3.fromRGB(168,85,247),
}
for i, c in ipairs(accents) do
    local dot = new("TextButton", {
        Size=UDim2.new(0,30,0,30), Position=UDim2.new(0,16+(i-1)*40,0,42),
        BackgroundColor3=c, Text="", AutoButtonColor=false,
    }, accentCard)
    corner(dot, 15)
    stroke(dot, Color3.fromRGB(255,255,255), 1, 0.9)

    dot.MouseButton1Click:Connect(function()
        CurrentAccent = c
        UpdateTheme()
    end)
end

local langCard = makeCard(setPage, T("language"), 92, 3)
local ruBtn = new("TextButton", {
    Size=UDim2.new(0,140,0,34), Position=UDim2.new(0,16,0,42),
    BackgroundColor3=THEMES[CurrentTheme].accent, BackgroundTransparency=0.25,
    Text="Русский", TextColor3=Color3.fromRGB(255,255,255),
    Font=Enum.Font.GothamBold, TextSize=13, AutoButtonColor=false,
}, langCard)
corner(ruBtn, 10)
stroke(ruBtn, THEMES[CurrentTheme].border, 1, 0.85)

local enBtn = new("TextButton", {
    Size=UDim2.new(0,140,0,34), Position=UDim2.new(0,166,0,42),
    BackgroundColor3=Color3.fromRGB(255,255,255), BackgroundTransparency=0.92,
    Text="English", TextColor3=THEMES[CurrentTheme].text,
    Font=Enum.Font.GothamBold, TextSize=13, AutoButtonColor=false,
}, langCard)
corner(enBtn, 10)
stroke(enBtn, THEMES[CurrentTheme].border, 1, 0.85)

local function applyLang()
    for id, btn in pairs(tabBtns) do
        local lbl = btn:FindFirstChild("Label")
        if lbl then lbl.Text = T(id) end
    end
    brandName.Text = T("title")
    searchInput.PlaceholderText = T("search")
    rebuildProfiles()
    refreshTabs()
end

ruBtn.MouseButton1Click:Connect(function()
    lang = "RU"
    ruBtn.BackgroundColor3 = THEMES[CurrentTheme].accent
    ruBtn.BackgroundTransparency = 0.25
    enBtn.BackgroundColor3 = Color3.fromRGB(255,255,255)
    enBtn.BackgroundTransparency = 0.92
    applyLang()
end)

enBtn.MouseButton1Click:Connect(function()
    lang = "EN"
    enBtn.BackgroundColor3 = THEMES[CurrentTheme].accent
    enBtn.BackgroundTransparency = 0.25
    ruBtn.BackgroundColor3 = Color3.fromRGB(255,255,255)
    ruBtn.BackgroundTransparency = 0.92
    applyLang()
end)
local ToggleIcon = new("TextButton", {
    Name="ToggleIcon", Size=UDim2.new(0,44,0,44),
    Position=UDim2.new(0, 20, 0.5, -22),
    BackgroundColor3=THEMES[CurrentTheme].accent,
    BackgroundTransparency=0.1,
    Text="sAs", TextColor3=Color3.fromRGB(255,255,255),
    Font=Enum.Font.GothamBold, TextSize=13,
    AutoButtonColor=false, Visible=false, ZIndex=9999,
}, gui)
corner(ToggleIcon, 22)
local toggleStroke = stroke(ToggleIcon, THEMES[CurrentTheme].border, 1, 0.9)
regStroke(toggleStroke)

local function setMenuVisible(visible)
    MainFrame.Visible = visible
    ToggleIcon.Visible = not visible
end

CloseButton.MouseButton1Click:Connect(function()
    setMenuVisible(false)
end)
ToggleIcon.MouseButton1Click:Connect(function()
    setMenuVisible(true)
end)

UserInputService.InputBegan:Connect(function(inp, gp)
    if gp then return end
    if inp.KeyCode == Enum.KeyCode.Insert or inp.KeyCode == Enum.KeyCode.RightShift then
        setMenuVisible(not MainFrame.Visible)
    end
end)

local draggingIcon = false
local iconStartX, iconStartY, iconStartPos
ToggleIcon.InputBegan:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
        draggingIcon = true
        iconStartX = inp.Position.X
        iconStartY = inp.Position.Y
        iconStartPos = ToggleIcon.Position
    end
end)
UserInputService.InputChanged:Connect(function(inp)
    if draggingIcon and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
        local dx = inp.Position.X - iconStartX
        local dy = inp.Position.Y - iconStartY
        ToggleIcon.Position = UDim2.new(
            iconStartPos.X.Scale, iconStartPos.X.Offset + dx,
            iconStartPos.Y.Scale, iconStartPos.Y.Offset + dy
        )
    end
end)
UserInputService.InputEnded:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
        draggingIcon = false
    end
end)

local draggingWin = false
local winStartX, winStartY, winStartPos
TopBar.InputBegan:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
        draggingWin = true
        winStartX = inp.Position.X
        winStartY = inp.Position.Y
        winStartPos = MainFrame.Position
    end
end)
UserInputService.InputChanged:Connect(function(inp)
    if draggingWin and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
        local dx = inp.Position.X - winStartX
        local dy = inp.Position.Y - winStartY
        MainFrame.Position = UDim2.new(
            winStartPos.X.Scale, winStartPos.X.Offset + dx,
            winStartPos.Y.Scale, winStartPos.Y.Offset + dy
        )
    end
end)
UserInputService.InputEnded:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
        draggingWin = false
    end
end)

local langScreen = new("ScreenGui", {
    Name="sAs_Lang", ResetOnSpawn=false, IgnoreGuiInset=true,
    DisplayOrder=2000, ZIndexBehavior=Enum.ZIndexBehavior.Sibling,
}, PARENT)

local langBg = new("Frame", {
    Size=UDim2.new(1,0,1,0),
    BackgroundColor3=Color3.fromRGB(10,8,18),
    BackgroundTransparency=1,
    BorderSizePixel=0,
}, langScreen)
local langBgStroke = stroke(langBg, Color3.fromRGB(255,255,255), 1, 1)

new("TextLabel", {
    Size=UDim2.new(1,0,0,60), Position=UDim2.new(0,0,0.22,0),
    BackgroundTransparency=1, Text="Выберите язык / Choose language",
    TextColor3=Color3.fromRGB(255,255,255), Font=Enum.Font.GothamBold, TextSize=28,
}, langScreen)
new("TextLabel", {
    Size=UDim2.new(1,0,0,30), Position=UDim2.new(0,0,0.22,60),
    BackgroundTransparency=1, Text="sAs Overlay",
    TextColor3=Color3.fromRGB(166,158,184), Font=Enum.Font.GothamMedium, TextSize=15,
}, langScreen)

local function makeLangBtn(text, code, xOff)
    local b = new("TextButton", {
        Size=UDim2.new(0,220,0,70), Position=UDim2.new(0.5,xOff,0.5,-35),
        BackgroundColor3=THEMES[CurrentTheme].accent,
        Text=text, TextColor3=Color3.fromRGB(255,255,255),
        Font=Enum.Font.GothamBold, TextSize=20, AutoButtonColor=false,
    }, langScreen)
    corner(b, 16)
    stroke(b, Color3.fromRGB(255,255,255), 1, 0.85)

    b.MouseButton1Click:Connect(function()
        lang = code
        applyLang()
        local tween = TweenService:Create(b, TweenInfo.new(0.25), {
            BackgroundTransparency = 1,
            TextTransparency = 1,
        })
        tween:Play()
        tween.Completed:Connect(function()
            langScreen:Destroy()
            MainFrame.Visible = true
            ToggleIcon.Visible = false
        end)
    end)
    return b
end
makeLangBtn("Русский", "RU", -240)
makeLangBtn("English", "EN", 20)

MainFrame.Visible = false
ToggleIcon.Visible = false

rebuildProfiles()
refreshTabs()
UpdateTheme()
