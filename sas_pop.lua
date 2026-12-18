local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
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

local GUIPARENT = LP:WaitForChild("PlayerGui")
for _, g in ipairs(GUIPARENT:GetChildren()) do
    if g:IsA("ScreenGui") and g.Name:sub(1,6) == "sAs_pop" then g:Destroy() end
end

local hasFS = (typeof(writefile) == "function") and (typeof(readfile) == "function")
local SAVE = "sAs_pop_config.json"

local Config = {
    speedhack=false, speed=22, noclip=false,
    fov=90, fullbright=false, nofog=true,
    aim=false, aim_fov=90, aim_smooth=5, aim_circle=true,
    aim_color=Color3.fromRGB(124,92,255),
    tracers=false, tracers_color=Color3.fromRGB(34,211,238),
    tracers_life=2.0, tracers_width=2,
    p_esp=false, p_dist=500,
    esp_show_name=true, esp_show_dist=true, esp_show_hp=true,
    esp_max_dist=500, esp_name_color=Color3.fromRGB(245,247,250),
    esp_hp_color=Color3.fromRGB(0,255,100), esp_hp_bg=Color3.fromRGB(30,30,30),
    chams=false, chams_players=true, chams_monsters=true, chams_range=500,
    chams_color=Color3.fromRGB(0,150,255),
    chams_outline_color=Color3.fromRGB(0,150,255),
    chams_monster_color=Color3.fromRGB(0,255,120),
    chams_monster_outline_color=Color3.fromRGB(0,255,120),
    chams_opacity=0.35, chams_outline=true, chams_pulse=true, chams_pulse_speed=1.5,
    fx_enabled=false, fx_show="menu", fx_count=40, fx_size=4, fx_glow=60,
    fx_speed=1.0, fx_turbulence=30,
    fx_color_sync=true, fx_color=Color3.fromRGB(124,92,255),
    glass_alpha=0.45, corner=16, theme="glass",
}

local function ser(v) if typeof(v)=="Color3" then return {__c=true,r=v.R,g=v.G,b=v.B} end return v end
local function deser(v) if type(v)=="table" and v.__c then return Color3.new(v.r,v.g,v.b) end return v end
local function saveCfg()
    if not hasFS then return end
    pcall(function()
        local d={}
        for k,v in pairs(Config) do d[k]=ser(v) end
        writefile(SAVE, HttpService:JSONEncode(d))
    end)
end
local function loadCfg()
    if not hasFS then return end
    pcall(function()
        if not isfile(SAVE) then return end
        local d=HttpService:JSONDecode(readfile(SAVE))
        for k,v in pairs(d) do if Config[k]~=nil then Config[k]=deser(v) end end
    end)
end
loadCfg()

local subs = {}
local function onChange(key, fn) table.insert(subs, {k=key, fn=fn}) end
local function setCfg(key, v)
    if Config[key]==nil then return end
    Config[key]=v
    saveCfg()
    for _,s in ipairs(subs) do
        if s.k==key or s.k=="*" then pcall(s.fn, v) end
    end
end
-- SPLASH
do
    local g = Instance.new("ScreenGui")
    g.Name="sAs_pop_Splash"
    g.ResetOnSpawn=false
    g.DisplayOrder=5000
    g.IgnoreGuiInset=true
    g.Parent=GUIPARENT

    local bg = Instance.new("Frame", g)
    bg.Size=UDim2.new(3,0,3,0)
    bg.Position=UDim2.new(-1,0,-1,0)
    bg.BackgroundColor3=Color3.new(0,0,0)
    bg.BorderSizePixel=0
    bg.ZIndex=100

    local t = Instance.new("TextLabel", bg)
    t.AnchorPoint=Vector2.new(0.5,0.5)
    t.Position=UDim2.new(0.5,0,0.5,0)
    t.Size=UDim2.new(0,700,0,80)
    t.BackgroundTransparency=1
    t.Text="SusPop приветствует вас"
    t.Font=FB
    t.TextSize=34
    t.TextColor3=Color3.new(1,1,1)
    t.ZIndex=101

    local s = Instance.new("TextLabel", bg)
    s.AnchorPoint=Vector2.new(0.5,0.5)
    s.Position=UDim2.new(0.5,0,0.5,54)
    s.Size=UDim2.new(0,700,0,30)
    s.BackgroundTransparency=1
    s.Text="Загрузка интерфейса..."
    s.Font=FNM
    s.TextSize=15
    s.TextColor3=Color3.fromRGB(180,180,200)
    s.ZIndex=101

    local closed=false
    local function close()
        if closed then return end
        closed=true
        TS:Create(t,TweenInfo.new(0.4),{TextTransparency=1}):Play()
        TS:Create(s,TweenInfo.new(0.4),{TextTransparency=1}):Play()
        TS:Create(bg,TweenInfo.new(0.4),{BackgroundTransparency=1}):Play()
        task.delay(0.45, function() g:Destroy() end)
    end
    bg.InputBegan:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
            close()
        end
    end)
    task.delay(2.5, close)
end

-- HUD
local hudGui = Instance.new("ScreenGui")
hudGui.Name="sAs_pop_HUD"
hudGui.ResetOnSpawn=false
hudGui.DisplayOrder=9999
hudGui.Parent=GUIPARENT

local hud = Instance.new("TextButton", hudGui)
hud.Size=UDim2.new(0,500,0,34)
hud.Position=UDim2.new(0.5,-250,0,10)
hud.BackgroundColor3=Color3.fromRGB(14,16,22)
hud.BackgroundTransparency=0.35
hud.BorderSizePixel=0
hud.Text=""
hud.AutoButtonColor=false
hud.Active=true
Instance.new("UICorner", hud).CornerRadius=UDim.new(0,17)

local hst = Instance.new("UIStroke", hud)
hst.Color=Color3.fromRGB(255,255,255)
hst.Transparency=0.85
hst.Thickness=1

local dot = Instance.new("Frame", hud)
dot.Size=UDim2.new(0,8,0,8)
dot.Position=UDim2.new(0,14,0.5,-4)
dot.BackgroundColor3=Config.aim_color
dot.BorderSizePixel=0
Instance.new("UICorner", dot).CornerRadius=UDim.new(1,0)

local function mkLbl(x, w, txt, col, bold)
    local l = Instance.new("TextLabel", hud)
    l.Size=UDim2.new(0,w,1,0)
    l.Position=UDim2.new(0,x,0,0)
    l.BackgroundTransparency=1
    l.Text=txt
    l.Font=bold and FB or FNM
    l.TextSize=11
    l.TextColor3=col or Color3.fromRGB(154,164,178)
    l.TextXAlignment=Enum.TextXAlignment.Left
    return l
end

mkLbl(26, 60, "sAs_pop", Config.aim_color, true)
mkLbl(90, 8, "|", Color3.fromRGB(100,100,100))
local fpsLbl = mkLbl(100, 60, "-- FPS")
mkLbl(164, 8, "|", Color3.fromRGB(100,100,100))
local pingLbl = mkLbl(176, 50, "-- ms")
mkLbl(230, 8, "|", Color3.fromRGB(100,100,100))
local timeLbl = mkLbl(242, 60, "--:--:--", Color3.fromRGB(245,247,250))
mkLbl(306, 8, "|", Color3.fromRGB(100,100,100))
local nickLbl = mkLbl(318, 170, LP.Name, Color3.fromRGB(245,247,250))

local fF, fS = 0, tick()
RS.RenderStepped:Connect(function()
    fF=fF+1
    local dt=tick()-fS
    if dt>=0.5 then
        fpsLbl.Text=math.floor(fF/dt+0.5).." FPS"
        fF=0
        fS=tick()
    end
end)

task.spawn(function()
    while task.wait(1) do
        local d=os.date("*t")
        timeLbl.Text=string.format("%02d:%02d:%02d", d.hour, d.min, d.sec)
    end
end)

task.spawn(function()
    while task.wait(2) do
        local t0=tick()
        RS.Heartbeat:Wait()
        pingLbl.Text=math.floor((tick()-t0)*1000).." ms"
    end
end)
-- 2D PARTICLES
local pGui = Instance.new("ScreenGui")
pGui.Name="sAs_pop_Particles"
pGui.ResetOnSpawn=false
pGui.DisplayOrder=100
pGui.IgnoreGuiInset=true
pGui.Parent=GUIPARENT

local pLayer = Instance.new("Frame", pGui)
pLayer.Size=UDim2.fromScale(1,1)
pLayer.BackgroundTransparency=1

local POOL = 80
local pool = {}
for i=1,POOL do
    local f=Instance.new("Frame", pLayer)
    f.Size=UDim2.new(0,4,0,4)
    f.BackgroundColor3=Config.fx_color
    f.BorderSizePixel=0
    f.Visible=false
    Instance.new("UICorner", f).CornerRadius=UDim.new(1,0)
    pool[i]={f=f, x=0, y=0, vx=0, vy=0, phase=math.random()*6, active=false}
end

local menuVisible = true

local function spawnP(p)
    local W=pLayer.AbsoluteSize.X
    local H=pLayer.AbsoluteSize.Y
    if W<=0 or H<=0 then return end
    p.x=math.random()*W
    p.y=H+math.random()*30
    p.vx=(math.random()-0.5)*20
    p.vy=-(20+math.random()*40)*Config.fx_speed
    p.phase=math.random()*6
    local sz=math.clamp(Config.fx_size*(0.7+math.random()*0.6), 2, 14)
    p.f.Size=UDim2.new(0,sz,0,sz)
    p.f.BackgroundColor3=Config.fx_color_sync and Config.aim_color or Config.fx_color
    p.f.BackgroundTransparency=math.clamp(1-Config.fx_glow/100, 0.15, 0.85)
    p.f.Visible=true
    p.active=true
end

RS.RenderStepped:Connect(function(dt)
    if not Config.fx_enabled or (Config.fx_show=="menu" and not menuVisible) then
        for i=1,POOL do
            if pool[i].f.Visible then
                pool[i].f.Visible=false
                pool[i].active=false
            end
        end
        return
    end
    local target=math.clamp(Config.fx_count, 1, POOL)
    local W=pLayer.AbsoluteSize.X
    local H=pLayer.AbsoluteSize.Y
    for i=1,target do
        local p=pool[i]
        if not p.active then spawnP(p) end
        local t=tick()
        local sw=Config.fx_turbulence/100*35
        p.x=p.x+p.vx*dt+math.sin(t*2.5+p.phase)*sw*dt
        p.y=p.y+p.vy*dt
        if p.y<-50 or p.x<-50 or p.x>W+50 then spawnP(p) end
        p.f.Position=UDim2.new(0,p.x,0,p.y)
    end
end)

-- MENU
local menuGui = Instance.new("ScreenGui")
menuGui.Name="sAs_pop_Menu"
menuGui.ResetOnSpawn=false
menuGui.DisplayOrder=1500
menuGui.Parent=GUIPARENT

local Theme = {Mains={}, Cards={}, Strokes={}, Corners={}}
local function reg(l, i) table.insert(l, i); return i end

local main = Instance.new("Frame", menuGui)
main.Size=UDim2.new(0,880,0,540)
main.Position=UDim2.new(0.5,-440,0.5,-270)
main.BackgroundColor3=Color3.fromRGB(14,16,22)
main.BackgroundTransparency=0.45
main.BorderSizePixel=0
main.ClipsDescendants=true
reg(Theme.Mains, main)
local mC = reg(Theme.Corners, Instance.new("UICorner", main))
mC.CornerRadius=UDim.new(0,16)
local mS = reg(Theme.Strokes, Instance.new("UIStroke", main))
mS.Color=Color3.fromRGB(255,255,255)
mS.Transparency=0.85
mS.Thickness=1

local function toggleMenu()
    menuVisible=not menuVisible
    main.Visible=menuVisible
    dot.BackgroundColor3=menuVisible and Config.aim_color or Color3.fromRGB(120,120,130)
end
hud.MouseButton1Click:Connect(toggleMenu)

local closeBtn = Instance.new("TextButton", main)
closeBtn.Size=UDim2.new(0,26,0,26)
closeBtn.Position=UDim2.new(1,-34,0,8)
closeBtn.BackgroundColor3=Color3.fromRGB(40,40,50)
closeBtn.BackgroundTransparency=0.4
closeBtn.BorderSizePixel=0
closeBtn.Text="×"
closeBtn.Font=FB
closeBtn.TextSize=16
closeBtn.TextColor3=Color3.fromRGB(255,255,255)
closeBtn.AutoButtonColor=false
Instance.new("UICorner", closeBtn).CornerRadius=UDim.new(1,0)
closeBtn.MouseButton1Click:Connect(function()
    main.Visible=false
    menuVisible=false
    dot.BackgroundColor3=Color3.fromRGB(120,120,130)
end)
local sidebar = Instance.new("Frame", main)
sidebar.Size=UDim2.new(0,160,1,0)
sidebar.BackgroundColor3=Color3.fromRGB(255,255,255)
sidebar.BackgroundTransparency=0.985
sidebar.BorderSizePixel=0
reg(Theme.Mains, sidebar)
reg(Theme.Corners, Instance.new("UICorner", sidebar)).CornerRadius=UDim.new(0,16)

local bDot = Instance.new("Frame", sidebar)
bDot.Size=UDim2.new(0,26,0,26)
bDot.Position=UDim2.new(0,14,0,16)
bDot.BackgroundColor3=Config.aim_color
bDot.BorderSizePixel=0
Instance.new("UICorner", bDot).CornerRadius=UDim.new(0,8)

local bLbl = Instance.new("TextLabel", sidebar)
bLbl.Size=UDim2.new(1,-50,0,26)
bLbl.Position=UDim2.new(0,46,0,16)
bLbl.BackgroundTransparency=1
bLbl.Text="sAs_pop"
bLbl.Font=FB
bLbl.TextSize=13
bLbl.TextColor3=Color3.fromRGB(245,247,250)
bLbl.TextXAlignment=Enum.TextXAlignment.Left

local nav = Instance.new("Frame", sidebar)
nav.Size=UDim2.new(1,-16,1,-70)
nav.Position=UDim2.new(0,8,0,56)
nav.BackgroundTransparency=1
local navL = Instance.new("UIListLayout", nav)
navL.Padding=UDim.new(0,4)
navL.SortOrder=Enum.SortOrder.LayoutOrder

local pagesHolder = Instance.new("Frame", main)
pagesHolder.Size=UDim2.new(1,-160,1,0)
pagesHolder.Position=UDim2.new(0,160,0,0)
pagesHolder.BackgroundTransparency=1

local tabsOrder = {"main","visuals","aim","misc","configs","settings"}
local tabsNames = {main="Главная",visuals="Визуал",aim="Аим",misc="Прочее",configs="Конфиги",settings="Настройки"}
local pages = {}
local tabBtns = {}

local function switchTab(id)
    for tid,p in pairs(pages) do p.sf.Visible=(tid==id) end
    for tid,b in pairs(tabBtns) do
        b.BackgroundTransparency=(tid==id) and 0.72 or 1
        b.TextColor3=(tid==id) and Color3.fromRGB(255,255,255) or Color3.fromRGB(154,164,178)
    end
end

for i,id in ipairs(tabsOrder) do
    local btn = Instance.new("TextButton", nav)
    btn.Size=UDim2.new(1,0,0,32)
    btn.BackgroundTransparency=1
    btn.BackgroundColor3=Config.aim_color
    btn.Text="  "..tabsNames[id]
    btn.Font=FNM
    btn.TextSize=12
    btn.TextColor3=Color3.fromRGB(154,164,178)
    btn.TextXAlignment=Enum.TextXAlignment.Left
    btn.AutoButtonColor=false
    btn.LayoutOrder=i
    Instance.new("UICorner", btn).CornerRadius=UDim.new(0,8)
    btn.MouseButton1Click:Connect(function() switchTab(id) end)
    tabBtns[id]=btn

    local sf = Instance.new("ScrollingFrame", pagesHolder)
    sf.Size=UDim2.new(1,0,1,0)
    sf.BackgroundTransparency=1
    sf.BorderSizePixel=0
    sf.ScrollBarThickness=2
    sf.ScrollBarImageColor3=Config.aim_color
    sf.CanvasSize=UDim2.new(0,0,0,0)
    sf.AutomaticCanvasSize=Enum.AutomaticSize.Y
    sf.Visible=(id=="visuals")
    local pad = Instance.new("UIPadding", sf)
    pad.PaddingLeft=UDim.new(0,10)
    pad.PaddingRight=UDim.new(0,10)
    pad.PaddingTop=UDim.new(0,10)
    pad.PaddingBottom=UDim.new(0,20)

    local left = Instance.new("Frame", sf)
    left.Size=UDim2.new(0.49,0,0,0)
    left.Position=UDim2.new(0,0,0,0)
    left.BackgroundTransparency=1
    left.AutomaticSize=Enum.AutomaticSize.Y
    local ll = Instance.new("UIListLayout", left)
    ll.Padding=UDim.new(0,8)
    ll.SortOrder=Enum.SortOrder.LayoutOrder

    local right = Instance.new("Frame", sf)
    right.Size=UDim2.new(0.49,0,0,0)
    right.Position=UDim2.new(0.51,0,0,0)
    right.BackgroundTransparency=1
    right.AutomaticSize=Enum.AutomaticSize.Y
    local rl = Instance.new("UIListLayout", right)
    rl.Padding=UDim.new(0,8)
    rl.SortOrder=Enum.SortOrder.LayoutOrder

    pages[id]={sf=sf, left=left, right=right}
end
local function makeGroup(page, side, title)
    local col = side=="L" and page.left or page.right
    local g = Instance.new("Frame", col)
    g.Size=UDim2.new(1,0,0,0)
    g.AutomaticSize=Enum.AutomaticSize.Y
    g.BackgroundColor3=Color3.fromRGB(255,255,255)
    g.BackgroundTransparency=0.955
    g.BorderSizePixel=0
    g.LayoutOrder=#col:GetChildren()
    reg(Theme.Cards, g)
    reg(Theme.Corners, Instance.new("UICorner", g)).CornerRadius=UDim.new(0,10)
    local st = reg(Theme.Strokes, Instance.new("UIStroke", g))
    st.Color=Color3.fromRGB(255,255,255)
    st.Transparency=0.92
    st.Thickness=1
    local pad = Instance.new("UIPadding", g)
    pad.PaddingLeft=UDim.new(0,8)
    pad.PaddingRight=UDim.new(0,8)
    pad.PaddingTop=UDim.new(0,6)
    pad.PaddingBottom=UDim.new(0,8)
    local gl = Instance.new("UIListLayout", g)
    gl.Padding=UDim.new(0,4)
    gl.SortOrder=Enum.SortOrder.LayoutOrder

    local t = Instance.new("TextLabel", g)
    t.Size=UDim2.new(1,0,0,20)
    t.BackgroundTransparency=1
    t.Text=string.upper(title)
    t.Font=FB
    t.TextSize=10
    t.TextColor3=Color3.fromRGB(154,164,178)
    t.TextXAlignment=Enum.TextXAlignment.Left
    return g
end

local function makeToggle(parent, key, label)
    local r = Instance.new("Frame", parent)
    r.Size=UDim2.new(1,0,0,28)
    r.BackgroundTransparency=1
    local l = Instance.new("TextLabel", r)
    l.Size=UDim2.new(1,-40,1,0)
    l.Position=UDim2.new(0,2,0,0)
    l.BackgroundTransparency=1
    l.Text=label
    l.Font=FNM
    l.TextSize=11
    l.TextColor3=Color3.fromRGB(245,247,250)
    l.TextXAlignment=Enum.TextXAlignment.Left

    local sw = Instance.new("Frame", r)
    sw.Size=UDim2.new(0,30,0,15)
    sw.Position=UDim2.new(1,-32,0.5,-8)
    sw.BackgroundColor3=Config[key] and Config.aim_color or Color3.fromRGB(80,80,95)
    sw.BorderSizePixel=0
    Instance.new("UICorner", sw).CornerRadius=UDim.new(1,0)

    local kn = Instance.new("Frame", sw)
    kn.Size=UDim2.new(0,11,0,11)
    kn.Position=Config[key] and UDim2.new(1,-13,0.5,-5.5) or UDim2.new(0,2,0.5,-5.5)
    kn.BackgroundColor3=Color3.new(1,1,1)
    kn.BorderSizePixel=0
    Instance.new("UICorner", kn).CornerRadius=UDim.new(1,0)

    local b = Instance.new("TextButton", r)
    b.Size=UDim2.new(1,0,1,0)
    b.BackgroundTransparency=1
    b.Text=""
    b.MouseButton1Click:Connect(function()
        local nv = not Config[key]
        setCfg(key, nv)
        TS:Create(sw,TweenInfo.new(0.15),{BackgroundColor3=nv and Config.aim_color or Color3.fromRGB(80,80,95)}):Play()
        TS:Create(kn,TweenInfo.new(0.15),{Position=nv and UDim2.new(1,-13,0.5,-5.5) or UDim2.new(0,2,0.5,-5.5)}):Play()
    end)
end

local function makeSlider(parent, key, label, min, max, step)
    local r = Instance.new("Frame", parent)
    r.Size=UDim2.new(1,0,0,38)
    r.BackgroundTransparency=1
    local l = Instance.new("TextLabel", r)
    l.Size=UDim2.new(1,-42,0,16)
    l.Position=UDim2.new(0,2,0,0)
    l.BackgroundTransparency=1
    l.Text=label
    l.Font=FNM
    l.TextSize=10
    l.TextColor3=Color3.fromRGB(245,247,250)
    l.TextXAlignment=Enum.TextXAlignment.Left

    local vL = Instance.new("TextLabel", r)
    vL.Size=UDim2.new(0,40,0,16)
    vL.Position=UDim2.new(1,-42,0,0)
    vL.BackgroundTransparency=1
    vL.Text=tostring(Config[key])
    vL.Font=FB
    vL.TextSize=10
    vL.TextColor3=Config.aim_color
    vL.TextXAlignment=Enum.TextXAlignment.Right

    local bar = Instance.new("Frame", r)
    bar.Size=UDim2.new(1,-4,0,4)
    bar.Position=UDim2.new(0,2,0,26)
    bar.BackgroundColor3=Color3.fromRGB(55,55,70)
    bar.BorderSizePixel=0
    Instance.new("UICorner", bar).CornerRadius=UDim.new(1,0)

    local fill = Instance.new("Frame", bar)
    fill.Size=UDim2.new((Config[key]-min)/(max-min),0,1,0)
    fill.BackgroundColor3=Config.aim_color
    fill.BorderSizePixel=0
    Instance.new("UICorner", fill).CornerRadius=UDim.new(1,0)

    local drag=false
    local function setX(x)
        local alpha=math.clamp((x-bar.AbsolutePosition.X)/bar.AbsoluteSize.X, 0, 1)
        local v=min+alpha*(max-min)
        if step then v=math.floor(v/step+0.5)*step else v=math.floor(v+0.5) end
        v=math.clamp(v, min, max)
        fill.Size=UDim2.new((v-min)/(max-min),0,1,0)
        vL.Text=tostring(v)
        setCfg(key, v)
    end
    bar.InputBegan:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
            drag=true
            setX(i.Position.X)
        end
    end)
    UIS.InputChanged:Connect(function(i)
        if drag and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then
            setX(i.Position.X)
        end
    end)
    UIS.InputEnded:Connect(function(i)
        if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
            drag=false
        end
    end)
end
local function makeColor(parent, key, label)
    local r = Instance.new("Frame", parent)
    r.Size=UDim2.new(1,0,0,38)
    r.BackgroundTransparency=1
    local l = Instance.new("TextLabel", r)
    l.Size=UDim2.new(1,0,0,14)
    l.Position=UDim2.new(0,2,0,0)
    l.BackgroundTransparency=1
    l.Text=label
    l.Font=FNM
    l.TextSize=10
    l.TextColor3=Color3.fromRGB(245,247,250)
    l.TextXAlignment=Enum.TextXAlignment.Left

    local row = Instance.new("Frame", r)
    row.Size=UDim2.new(1,-4,0,18)
    row.Position=UDim2.new(0,2,0,16)
    row.BackgroundTransparency=1
    local rl = Instance.new("UIListLayout", row)
    rl.FillDirection=Enum.FillDirection.Horizontal
    rl.Padding=UDim.new(0,5)
    rl.SortOrder=Enum.SortOrder.LayoutOrder

    local colors = {
        Color3.fromRGB(124,92,255), Color3.fromRGB(34,211,238),
        Color3.fromRGB(34,197,94), Color3.fromRGB(236,72,153),
        Color3.fromRGB(249,115,22), Color3.fromRGB(239,68,68),
        Color3.fromRGB(59,130,246), Color3.fromRGB(255,255,255),
    }
    local btns={}
    local function refresh()
        for _,b in ipairs(btns) do
            b.st.Transparency=(Config[key]==b.c) and 0 or 1
        end
    end
    for _,c in ipairs(colors) do
        local b = Instance.new("TextButton", row)
        b.Size=UDim2.new(0,16,0,16)
        b.BackgroundColor3=c
        b.BorderSizePixel=0
        b.Text=""
        b.AutoButtonColor=false
        Instance.new("UICorner", b).CornerRadius=UDim.new(1,0)
        local st = Instance.new("UIStroke", b)
        st.Color=Color3.new(1,1,1)
        st.Thickness=2
        st.Transparency=1
        table.insert(btns, {b=b, c=c, st=st})
        b.MouseButton1Click:Connect(function()
            setCfg(key, c)
            refresh()
        end)
    end
    refresh()
end

local function makeBtn(parent, txt, cb)
    local b = Instance.new("TextButton", parent)
    b.Size=UDim2.new(1,0,0,26)
    b.BackgroundColor3=Color3.fromRGB(255,255,255)
    b.BackgroundTransparency=0.94
    b.BorderSizePixel=0
    b.Text=txt
    b.Font=FNM
    b.TextSize=11
    b.TextColor3=Color3.fromRGB(245,247,250)
    b.AutoButtonColor=false
    Instance.new("UICorner", b).CornerRadius=UDim.new(0,6)
    b.MouseButton1Click:Connect(cb)
    return b
end

local pv = pages.visuals
local g1 = makeGroup(pv, "L", "ESP")
makeToggle(g1, "p_esp", "ESP игроки")
makeToggle(g1, "esp_show_name", "Имя")
makeToggle(g1, "esp_show_dist", "Дистанция")
makeToggle(g1, "esp_show_hp", "HP-полоса")
makeSlider(g1, "esp_max_dist", "Макс. дистанция", 50, 1000)
makeColor(g1, "esp_name_color", "Цвет имени")
makeColor(g1, "esp_hp_color", "Цвет HP")

local g2 = makeGroup(pv, "R", "CHAMS")
makeToggle(g2, "chams", "Включить Chams")
makeToggle(g2, "chams_players", "Chams игроки")
makeToggle(g2, "chams_monsters", "Chams монстры")
makeSlider(g2, "chams_range", "Дальность", 50, 1000)
makeSlider(g2, "chams_opacity", "Прозрачность", 0, 1, 0.05)
makeToggle(g2, "chams_pulse", "Пульсация")
makeColor(g2, "chams_color", "Цвет игроков")
makeColor(g2, "chams_monster_color", "Цвет монстров")

local g3 = makeGroup(pv, "L", "ЧАСТИЦЫ")
makeToggle(g3, "fx_enabled", "Включить частицы")
makeSlider(g3, "fx_count", "Количество", 10, 80)
makeSlider(g3, "fx_size", "Размер", 1, 14)
makeSlider(g3, "fx_speed", "Скорость", 0.2, 3, 0.1)
makeSlider(g3, "fx_turbulence", "Турбулентность", 0, 100)
makeColor(g3, "fx_color", "Цвет частиц")

local g4 = makeGroup(pv, "R", "ЭКРАН")
makeToggle(g4, "fullbright", "FullBright")
makeToggle(g4, "nofog", "Убрать туман")

local pa = pages.aim
local ga1 = makeGroup(pa, "L", "AIM")
makeToggle(ga1, "aim", "Включить аим")
makeSlider(ga1, "aim_fov", "FOV аима", 10, 600)
makeSlider(ga1, "aim_smooth", "Плавность", 1, 20)
makeToggle(ga1, "aim_circle", "Круг аима")
makeColor(ga1, "aim_color", "Цвет")

local ga2 = makeGroup(pa, "R", "TRACERS")
makeToggle(ga2, "tracers", "Трейсеры")
makeSlider(ga2, "tracers_life", "Время жизни", 0.5, 5, 0.1)
makeSlider(ga2, "tracers_width", "Толщина", 1, 6)
makeColor(ga2, "tracers_color", "Цвет трейсера")

local pm = pages.misc
local gm1 = makeGroup(pm, "L", "ДВИЖЕНИЕ")
makeToggle(gm1, "speedhack", "Спидхак")
makeSlider(gm1, "speed", "Скорость", 16, 300)
makeToggle(gm1, "noclip", "NoClip")
makeSlider(gm1, "fov", "FOV камеры", 60, 140)

local pc = pages.configs
local gc1 = makeGroup(pc, "L", "КОНФИГИ")
local cfIn = Instance.new("TextBox", gc1)
cfIn.Size=UDim2.new(1,0,0,26)
cfIn.BackgroundColor3=Color3.fromRGB(255,255,255)
cfIn.BackgroundTransparency=0.94
cfIn.BorderSizePixel=0
cfIn.PlaceholderText="Название конфига..."
cfIn.Font=FNM
cfIn.TextSize=11
cfIn.TextColor3=Color3.fromRGB(245,247,250)
Instance.new("UICorner", cfIn).CornerRadius=UDim.new(0,6)

makeBtn(gc1, "Сохранить", function()
    if cfIn.Text=="" then return end
    if hasFS then
        local d={}
        for k,v in pairs(Config) do d[k]=ser(v) end
        pcall(function()
            writefile("sAs_pop_cfg_"..cfIn.Text..".json", HttpService:JSONEncode(d))
        end)
    end
end)
makeBtn(gc1, "Экспорт в буфер", function()
    local d={}
    for k,v in pairs(Config) do d[k]=ser(v) end
    pcall(function() setclipboard(HttpService:JSONEncode(d)) end)
end)
makeBtn(gc1, "Импорт из буфера", function()
    local ok, cl = pcall(function() return getclipboard() end)
    if ok and cl and cl~="" then
        pcall(function()
            local d=HttpService:JSONDecode(cl)
            for k,v in pairs(d) do
                if Config[k]~=nil then Config[k]=deser(v) end
            end
            saveCfg()
        end)
    end
end)

local ps = pages.settings
local gs1 = makeGroup(ps, "L", "ТЕМЫ")
local function applyStyle(id)
    local a, c = 0.45, 16
    if id=="dark" then a,c=0.15,12
    elseif id=="light" then a,c=0.25,18
    elseif id=="midnight" then a,c=0.55,20 end
    for _,f in ipairs(Theme.Mains) do
        TS:Create(f,TweenInfo.new(0.25),{BackgroundTransparency=a}):Play()
    end
    for _,s in ipairs(Theme.Strokes) do
        TS:Create(s,TweenInfo.new(0.25),{Transparency=0.85}):Play()
    end
    for _,c2 in ipairs(Theme.Corners) do
        TS:Create(c2,TweenInfo.new(0.25),{CornerRadius=UDim.new(0,c)}):Play()
    end
end
makeBtn(gs1, "Жидкое стекло", function() applyStyle("glass") end)
makeBtn(gs1, "Тёмная", function() applyStyle("dark") end)
makeBtn(gs1, "Светлая", function() applyStyle("light") end)
makeBtn(gs1, "Midnight", function() applyStyle("midnight") end)

switchTab("visuals")
