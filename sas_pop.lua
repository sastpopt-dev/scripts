local P=game:GetService("Players");local RS=game:GetService("RunService");local L=game:GetService("Lighting")
local W=game:GetService("Workspace");local CAM=W.CurrentCamera;local TS=game:GetService("TweenService")
local UIS=game:GetService("UserInputService");local CG=game:GetService("CoreGui");local HS=game:GetService("HttpService")
local LP=P.LocalPlayer;local FB=Enum.Font.GothamBold;local FNM=Enum.Font.GothamMedium
local function GP() local ok,c=pcall(function() return CG end) if ok and c then return c end return LP:WaitForChild("PlayerGui") end
local GPAR=GP()
local CFG={SJ=false,Speed=22,NoClip=false,FOV=90,FB=false,Aim=false,AimFOV=200,AimSmooth=5,AimShowCircle=false,
P_ESP=false,P_Color=Color3.fromRGB(0,170,255),P_HiddenColor=Color3.fromRGB(255,50,50),P_Dst=500,M_ESP=false,M_Dst=500,
L_ESP=false,L_Dst=500,S_ESP=false,S_Color=Color3.fromRGB(0,255,120),S_Dst=500,ESP_Name=true,ESP_Dist=true,ESP_Size=100,
IgnoreDead=true,Chams=false,ChamsPlayers=true,ChamsMonsters=true,ChamsRange=500,ChamsVisibleColor=Color3.fromRGB(0,150,255),
ChamsHiddenColor=Color3.fromRGB(255,50,50),MonsterVisibleColor=Color3.fromRGB(0,255,100),MonsterHiddenColor=Color3.fromRGB(255,50,50),
ChamsTransparency=0.5,ChamsOutline=true,Theme="Glass",MenuColor=Color3.fromRGB(14,14,20),MenuAccent=Color3.fromRGB(88,101,242),
MenuTextColor=Color3.fromRGB(240,240,245),MenuSizeX=680,MenuSizeY=480,ToggleBtnSize=64,ToggleBtnColor=Color3.fromRGB(14,14,20),
ToggleBtnTextColor=Color3.fromRGB(255,255,255),ToggleBtnVisible=true,MenuBlur=80,MenuGlow=false,MenuGlowSize=3,MenuShadow=true,
MenuCorner=20,MenuGradient=true,MenuAnimations=true,MenuBackdropBlur=false,MenuBackdropBlurSize=15,SelectedEffect="None",
EffectColor=Color3.fromRGB(0,170,255),EffectSpeed=1,EffectTransparency=0.4,EffectSize=1,EffectAmount=1,EffectOrbitRadius=5,
EffectOrbitGlow=true,EffectGlowDistance=4,EffectRGB=false,FogEnabled=false,FogColor=Color3.fromRGB(200,200,200),FogStart=30,
FogEnd=150,BoxESP=false,Waypoints=false,Language="RU",ConfirmExit=true}
local SF="sAs_pop_ultimate.json"
local HF=(typeof(writefile)=="function") and (typeof(readfile)=="function")
local LOC={RU={title="sAs_pop",subtitle="ULTIMATE v7",speed="Скорость",speedhack="Спидхак",noclip="NoClip",camera="Камера",
light="Свет",fullbright="FullBright",esp="ESP",players="Игроки",monsters="Монстры",loot="Лут",sellers="Продавцы",
esp_name="Имя",esp_dist="Дистанция",esp_size="Размер ESP",players_dist="Дист. игроков",monsters_dist="Дист. монстров",
players_vis="Игроки (Вид.)",players_hid="Игроки (Невид.)",chams="Chams",chams_enable="Включить Chams",chams_players="Chams игроки",
chams_monsters="Chams монстры",chams_range="Дальность",chams_transp="Прозрачность",chams_vis_lbl="Chams (Вид.)",
chams_hid_lbl="Chams (Невид.)",monster_colors="Цвета монстров",monster_vis="Монстры (Вид.)",monster_hid="Монстры (Невид.)",
aim="Аим",aim_enable="Включить аим",aim_fov="FOV",aim_smooth="Плавность",aim_circle="Круг аима",effects="Эффекты",
effects_desc="Один эффект за раз (3D).",effect_section="Эффект",eff_speed="Скорость",eff_transp="Прозрачность",eff_color="Цвет",
eff_size="Размер шаров",eff_amount="Плотность",eff_rgb="RGB режим",eff_radius="Радиус кольца",eff_glow="Свечение кольца",
eff_glow_dist="Дальность свечения",config="Конфиг",save="💾 Сохранить",load="📂 Загрузить",menu="Меню",menu_color="Цвет меню",
menu_accent="Акцент",menu_text="Текст",menu_w="Ширина",menu_h="Высота",language="Язык",confirm_exit="Подтв. выхода",
confirm_title="Выход",confirm_text="Вы уверены, что хотите выйти?",yes="Да",no="Нет",off="❌ Выкл. все эффекты",
saved="Сохранено",loaded="Загружено",err_fs="Нет доступа к файлам",toggle="sAs",world="Мир",boxes="ESP Ящики",
waypoints="Метки",fog_title="ТУМАН",fog_enable="Включить туман",fog_color="Цвет тумана",fog_start="Начало (м)",
fog_end="Конец (м)",crates="ЯЩИКИ",crates_esp="ESP Ящики",crates_desc="Подсветка ящиков.",waypoints_title="МЕТКИ",
waypoints_enable="Включить метки",waypoints_desc="Метки на карте.",themes="Темы",theme_glass="Стекло",theme_dark="Тёмная",
theme_light="Светлая",visual_effects="Визуал",menu_blur="Прозрачность (Стекло)",menu_glow="Свечение меню",
menu_glow_size="Размер свечения",menu_shadow="Тень меню",menu_corner="Закругление",menu_gradient="Градиент",
menu_animations="Анимации",menu_backdrop_blur="Размытие фона",menu_backdrop_blur_size="Сила размытия",
effect_names={Fireflies="Светлячки",Sparks="Искры",Rain="Дождь",Snow="Снег",Orbits="Кольцо",GroundGlow="Свечение"},
wp_no_noise="не шуми",wp_stairs="лестницы",wp_base="главная база",choose_lang="Выберите язык",choose_lang_sub="Choose language"},
EN={title="sAs_pop",subtitle="ULTIMATE v7",speed="Speed",speedhack="Speedhack",noclip="NoClip",camera="Camera",light="Light",
fullbright="FullBright",esp="ESP",players="Players",monsters="Monsters",loot="Loot",sellers="Sellers",esp_name="Name",
esp_dist="Distance",esp_size="ESP Size",players_dist="Players dist",monsters_dist="Monsters dist",players_vis="Players (Vis)",
players_hid="Players (Hid)",chams="Chams",chams_enable="Enable Chams",chams_players="Chams players",chams_monsters="Chams monsters",
chams_range="Range",chams_transp="Transparency",chams_vis_lbl="Chams (Vis)",chams_hid_lbl="Chams (Hid)",monster_colors="Monster colors",
monster_vis="Monsters (Vis)",monster_hid="Monsters (Hid)",aim="Aim",aim_enable="Enable aim",aim_fov="FOV",aim_smooth="Smoothness",
aim_circle="Aim circle",effects="Effects",effects_desc="One effect at a time.",effect_section="Effect",eff_speed="Speed",
eff_transp="Transparency",eff_color="Color",eff_size="Orb size",eff_amount="Density",eff_rgb="RGB mode",eff_radius="Ring radius",
eff_glow="Ring glow",eff_glow_dist="Glow dist",config="Config",save="💾 Save",load="📂 Load",menu="Menu",menu_color="Menu color",
menu_accent="Accent",menu_text="Text",menu_w="Width",menu_h="Height",language="Language",confirm_exit="Confirm exit",
confirm_title="Exit",confirm_text="Are you sure?",yes="Yes",no="No",off="❌ Disable effects",saved="Saved",loaded="Loaded",
err_fs="No file access",toggle="sAs",world="World",boxes="Box ESP",waypoints="Waypoints",fog_title="FOG",fog_enable="Enable fog",
fog_color="Fog color",fog_start="Start (m)",fog_end="End (m)",crates="CRATES",crates_esp="Box ESP",crates_desc="Highlights crates.",
waypoints_title="WAYPOINTS",waypoints_enable="Enable waypoints",waypoints_desc="Markers on map.",themes="Themes",
theme_glass="Glass",theme_dark="Dark",theme_light="Light",visual_effects="Visual effects",menu_blur="Transparency (Glass)",
menu_glow="Menu glow",menu_glow_size="Glow size",menu_shadow="Shadow",menu_corner="Corner radius",menu_gradient="Gradient",
menu_animations="Animations",menu_backdrop_blur="Background blur",menu_backdrop_blur_size="Blur strength",
effect_names={Fireflies="Fireflies",Sparks="Sparks",Rain="Rain",Snow="Snow",Orbits="Orbits",GroundGlow="Glow"},
wp_no_noise="keep quiet",wp_stairs="stairs",wp_base="main base",choose_lang="Choose language",choose_lang_sub="Выберите язык"},
ABORT={title="sAs_pop",subtitle="v7",speed="Скор",speedhack="Спид",noclip="NC",camera="Кам",light="Свет",fullbright="FB",
esp="ESP",players="Игр",monsters="Мон",loot="Лут",sellers="Прод",esp_name="Имя",esp_dist="Дист",esp_size="Разм",
players_dist="Д.игр",monsters_dist="Д.мон",players_vis="И(В)",players_hid="И(Н)",chams="Ch",chams_enable="Ch",chams_players="ChP",
chams_monsters="ChM",chams_range="Дал",chams_transp="Пр",chams_vis_lbl="Ch(V)",chams_hid_lbl="Ch(H)",monster_colors="Цв.мон",
monster_vis="М(В)",monster_hid="М(Н)",aim="Аим",aim_enable="Аим",aim_fov="FOV",aim_smooth="Пл",aim_circle="Кр",
effects="Эфф",effects_desc="1 за раз",effect_section="Эфф",eff_speed="Ск",eff_transp="Пр",eff_color="Цв",eff_size="Р",
eff_amount="Пл",eff_rgb="RGB",eff_radius="Рд",eff_glow="Св",eff_glow_dist="Дс",config="CFG",save="💾",load="📂",menu="Мен",
menu_color="Цв",menu_accent="Ак",menu_text="Тк",menu_w="Ш",menu_h="В",language="Яз",confirm_exit="Подтв",confirm_title="Выход",
confirm_text="Вы уверены?",yes="Да",no="Нет",off="❌",saved="OK",loaded="OK",err_fs="FS",toggle="sAs",world="Мир",boxes="Ящ",
waypoints="Мет",fog_title="Тум",fog_enable="Тум",fog_color="Цв",fog_start="Н",fog_end="К",crates="ЯЩ",crates_esp="Ящ",
crates_desc="Ящики",waypoints_title="МЕТ",waypoints_enable="Мет",waypoints_desc="Метки",themes="Темы",theme_glass="Ст",
theme_dark="Тм",theme_light="Св",visual_effects="Виз",menu_blur="Пр",menu_glow="Св",menu_glow_size="Рс",menu_shadow="Тн",
menu_corner="Ск",menu_gradient="Гр",menu_animations="Ан",menu_backdrop_blur="Рз",menu_backdrop_blur_size="Сл",
effect_names={Fireflies="Св",Sparks="Ис",Rain="До",Snow="Сн",Orbits="Кл",GroundGlow="Св"},
wp_no_noise="не шуми",wp_stairs="лестницы",wp_base="база",choose_lang="Язык",choose_lang_sub="Language"}}
local function T(k) local l=LOC[CFG.Language] or LOC.RU local v=l[k] if v==nil then v=LOC.RU[k] end return v or k end
local function TE(n) local l=LOC[CFG.Language] or LOC.RU local t=l.effect_names or LOC.RU.effect_names return t[n] or n end
local function Notify(t,c) local g=Instance.new("ScreenGui") g.ResetOnSpawn=false g.DisplayOrder=5000 g.Parent=GPAR
local l=Instance.new("TextLabel",g) l.Size=UDim2.new(0,320,0,44) l.Position=UDim2.new(0.5,-160,0,-60)
l.BackgroundColor3=c or Color3.fromRGB(88,101,242) l.TextColor3=Color3.new(1,1,1) l.Text=t l.Font=FNM l.TextSize=14 l.TextWrapped=true
Instance.new("UICorner",l).CornerRadius=UDim.new(0,10)
TS:Create(l,TweenInfo.new(0.4,Enum.EasingStyle.Back),{Position=UDim2.new(0.5,-160,0,20)}):Play()
task.delay(2.2,function() local tw=TS:Create(l,TweenInfo.new(0.4,Enum.EasingStyle.Quad),{Position=UDim2.new(0.5,-160,0,-60),BackgroundTransparency=1})
tw:Play() tw.Completed:Connect(function() g:Destroy() end) end) end
local function SCFG() if not HF then return end pcall(function() local d={}
for k,v in pairs(CFG) do if typeof(v)=="Color3" then d[k]={__c=true,r=v.R,g=v.G,b=v.B}
elseif typeof(v)=="boolean" or typeof(v)=="number" or typeof(v)=="string" then d[k]=v end end
writefile(SF,HS:JSONEncode(d)) end) end
local function LCFG() if not HF then return end pcall(function() if not isfile(SF) then return end
local d=HS:JSONDecode(readfile(SF)) for k,v in pairs(d) do if type(v)=="table" and v.__c then CFG[k]=Color3.new(v.r,v.g,v.b)
elseif CFG[k]~=nil and type(v)==type(CFG[k]) then CFG[k]=v end end end) end
LCFG()
local Monsters,Loot,Sellers={},{},{}
local ActiveESP={};local ActiveChams={}
local OL={A=L.Ambient,B=L.Brightness}
local function Alive(m) if not CFG.IgnoreDead then return true end
local h=m:FindFirstChildOfClass("Humanoid") if h and h.Health<=0 then return false end return true end
local function IsMob(o) if not o or not o:IsA("Model") or o==LP.Character or P:GetPlayerFromCharacter(o) then return false end
local n=string.lower(o.Name) if o:FindFirstChildOfClass("Humanoid") then return true end
if string.find(n,"monster") or string.find(n,"bacteria") or string.find(n,"hound") then return true end return false end
local function IsLoot(o) if not o or not o:IsA("BasePart") then return false end
local n=string.lower(o.Name) return string.find(n,"gold") or string.find(n,"item") or string.find(n,"key") and true end
local function IsSeller(o) if not o or not o:IsA("Model") then return false end
local n=string.lower(o.Name) for _,kw in ipairs({"seller","shop","trader","vendor","merchant","npc","armory","armoury","store","market","buy","cashier"}) do
if string.find(n,kw) then return true end end return false end
task.spawn(function() while task.wait(1.5) do local m,l,s={},{},{}
local function Scan(f) for _,o in ipairs(f:GetChildren()) do
if IsMob(o) then if Alive(o) then local p=o:FindFirstChild("Head") or o:FindFirstChild("HumanoidRootPart") or o:FindFirstChildOfClass("BasePart")
if p then table.insert(m,{M=o,P=p}) end end
elseif IsLoot(o) then table.insert(l,o)
elseif IsSeller(o) then table.insert(s,o)
elseif (o:IsA("Folder") or o:IsA("Model")) and o~=LP.Character then Scan(o) end end end
Scan(W) Monsters,Loot,Sellers=m,l,s end end)
local function MColor(m,v) if v==nil then v=true end return v and CFG.MonsterVisibleColor or CFG.MonsterHiddenColor end
local function Closest()
local best,bd=nil,CFG.AimFOV local ctr=Vector2.new(CAM.ViewportSize.X*0.5,CAM.ViewportSize.Y*0.5)
local rp=RaycastParams.new() rp.FilterType=Enum.RaycastFilterType.Exclude local ex={LP.Character}
for _,d in ipairs(Monsters) do if d.M then table.insert(ex,d.M) end end
for _,p in ipairs(P:GetPlayers()) do if p.Character then table.insert(ex,p.Character) end end rp.FilterDescendantsInstances=ex
for _,d in ipairs(Monsters) do if d.P and d.P.Parent and Alive(d.M) then
local sp,on=CAM:WorldToViewportPoint(d.P.Position) if on then
local md=(Vector2.new(sp.X,sp.Y)-ctr).Magnitude if md<bd then
local hit=W:Raycast(CAM.CFrame.Position,d.P.Position-CAM.CFrame.Position,rp)
if not hit then bd=md;best=d.P end end end end end return best end
local lac,cat=0,nil
RS.RenderStepped:Connect(function(dt)
if CFG.Aim then lac=lac+dt if lac>0.06 then lac=0 cat=Closest() end
if cat then local tf=CFrame.new(CAM.CFrame.Position,cat.Position)
local a=math.clamp(dt*(60/math.max(CFG.AimSmooth,1)),0,1) CAM.CFrame=CAM.CFrame:Lerp(tf,a) end end
local ch=LP.Character if ch then
local hum=ch:FindFirstChildOfClass("Humanoid") local root=ch:FindFirstChild("HumanoidRootPart")
if hum then hum.WalkSpeed=CFG.SJ and CFG.Speed or 16 end
if root then local cur=CFG.NoClip local was=ch:GetAttribute("sAs_LastNoClip")
if cur then for _,p in ipairs(ch:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide=false end end
elseif was==true then root.CFrame=root.CFrame+Vector3.new(0,3,0)
task.spawn(function() task.wait(0.1) for _,p in ipairs(ch:GetDescendants()) do
if p:IsA("BasePart") and p.Name~="HumanoidRootPart" and not p:FindFirstChild("Weapon") then p.CanCollide=true end end end) end
ch:SetAttribute("sAs_LastNoClip",cur) end end
if math.abs(CAM.FieldOfView-CFG.FOV)>0.1 then CAM.FieldOfView=CFG.FOV end
if CFG.FB then L.Ambient=Color3.fromRGB(255,255,255);L.Brightness=2
else if L.Ambient~=OL.A then L.Ambient=OL.A end if L.Brightness~=OL.B then L.Brightness=OL.B end end
end)
RS.Heartbeat:Connect(function() if CFG.FogEnabled then L.FogColor=CFG.FogColor;L.FogStart=CFG.FogStart;L.FogEnd=CFG.FogEnd
else L.FogStart=0;L.FogEnd=100000 end end)
local function RemoveESP(o) local d=ActiveESP[o] if d then if d.B then pcall(function() d.B:Destroy() end) end ActiveESP[o]=nil end end
local function RefreshESP(o,clr,name,key,maxD)
if not CFG[key] then RemoveESP(o) return end
if not o or not o.Parent then RemoveESP(o) return end
local root=o:FindFirstChild("HumanoidRootPart") or o:FindFirstChild("Head") or o:FindFirstChildOfClass("BasePart")
if not root then RemoveESP(o) return end
local lpR=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") if not lpR then return end
local d=(root.Position-lpR.Position).Magnitude if d>CFG[maxD] then RemoveESP(o) return end
local x=ActiveESP[o]
if not x then x={} local b=Instance.new("BillboardGui") b.AlwaysOnTop=true b.StudsOffset=Vector3.new(0,2.5,0)
b.Size=UDim2.new(0,200*(CFG.ESP_Size/100),0,34*(CFG.ESP_Size/100)) b.Adornee=root b.Parent=GPAR
local f=Instance.new("Frame",b) f.Size=UDim2.new(1,0,1,0) f.BackgroundColor3=Color3.new(0,0,0) f.BackgroundTransparency=0.4
Instance.new("UICorner",f).CornerRadius=UDim.new(0,6)
local s=Instance.new("UIStroke",f) s.Color=clr s.Thickness=1.5
local t=Instance.new("TextLabel",f) t.Size=UDim2.new(1,0,1,0) t.BackgroundTransparency=1 t.TextColor3=clr t.Font=FNM
t.TextSize=math.floor(12*(CFG.ESP_Size/100)) t.TextStrokeTransparency=0.5
x.B=b;x.T=t;x.S=s;ActiveESP[o]=x
else x.B.Size=UDim2.new(0,200*(CFG.ESP_Size/100),0,34*(CFG.ESP_Size/100))
if x.T then x.T.TextSize=math.floor(12*(CFG.ESP_Size/100)) end end
if x.T then x.T.TextColor3=clr if x.S then x.S.Color=clr end
local p={} if CFG.ESP_Name then table.insert(p,name) end
if CFG.ESP_Dist then table.insert(p,"["..math.floor(d).."m]") end x.T.Text=table.concat(p," ") end end
local function Vis(m)
local lc=LP.Character if not lc then return false end local lr=lc:FindFirstChild("HumanoidRootPart") if not lr then return false end
local tg=m:FindFirstChild("Head") or m:FindFirstChild("HumanoidRootPart") if not tg then return false end
local rp=RaycastParams.new() rp.FilterType=Enum.RaycastFilterType.Exclude local ex={lc,m}
for _,d in ipairs(Monsters) do if d.M and d.M~=m then table.insert(ex,d.M) end end
for _,p in ipairs(P:GetPlayers()) do if p.Character and p.Character~=m then table.insert(ex,p.Character) end end
rp.FilterDescendantsInstances=ex local h=W:Raycast(lr.Position,tg.Position-lr.Position,rp)
if not h then return true end return h.Instance.Transparency>0.5 end
task.spawn(function() while task.wait(0.2) do
if CFG.P_ESP then for _,p in ipairs(P:GetPlayers()) do if p~=LP and p.Character then
local v=Vis(p.Character) RefreshESP(p.Character,v and CFG.P_Color or CFG.P_HiddenColor,p.Name,"P_ESP","P_Dst") end end end
if CFG.M_ESP then for _,d in ipairs(Monsters) do if d.M and d.M.Parent and Alive(d.M) then
local v=Vis(d.M) RefreshESP(d.M,MColor(d.M,v),d.M.Name,"M_ESP","M_Dst") end end end
if CFG.L_ESP then for _,o in ipairs(Loot) do if o and o.Parent then RefreshESP(o,Color3.fromRGB(255,220,0),o.Name,"L_ESP","L_Dst") end end end
if CFG.S_ESP then for _,o in ipairs(Sellers) do if o and o.Parent then RefreshESP(o,CFG.S_Color,o.Name,"S_ESP","S_Dst") end end end
for ob in pairs(ActiveESP) do if ob.Parent==nil then RemoveESP(ob) end end end end)
local function RChams(m) local d=ActiveChams[m] if d then for _,h in ipairs(d.H) do if h and h.Parent then pcall(function() h:Destroy() end) end end ActiveChams[m]=nil end end
local function AChams(m,v,ism)
if not m or not m.Parent then RChams(m) return end
local lc=LP.Character local lr=lc and lc:FindFirstChild("HumanoidRootPart") if not lr then RChams(m) return end
local root=m:FindFirstChild("HumanoidRootPart") or m:FindFirstChild("Head") or m:FindFirstChildOfClass("BasePart")
if not root then RChams(m) return end
if (root.Position-lr.Position).Magnitude>CFG.ChamsRange then RChams(m) return end
local clr=ism and CFG.ChamsMonsters and MColor(m,v) or (v and CFG.ChamsVisibleColor or CFG.ChamsHiddenColor)
local d=ActiveChams[m]
if not d then d={H={}} local h=Instance.new("Highlight") h.Adornee=m h.Parent=GPAR h.FillColor=clr
h.FillTransparency=CFG.ChamsTransparency h.OutlineColor=CFG.ChamsOutline and clr or Color3.new(0,0,0)
h.OutlineTransparency=CFG.ChamsOutline and 0 or 1 h.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
table.insert(d.H,h) ActiveChams[m]=d end
for _,h in ipairs(d.H) do if h and h.Parent then h.FillColor=clr h.FillTransparency=CFG.ChamsTransparency
h.OutlineColor=CFG.ChamsOutline and clr or Color3.new(0,0,0) h.OutlineTransparency=CFG.ChamsOutline and 0 or 1 end end end
task.spawn(function() while task.wait(0.2) do
if not CFG.Chams then for m in pairs(ActiveChams) do RChams(m) end
else if CFG.ChamsPlayers then for _,p in ipairs(P:GetPlayers()) do if p~=LP and p.Character then AChams(p.Character,Vis(p.Character),false) end end end
if CFG.ChamsMonsters then for _,d in ipairs(Monsters) do if d.M and d.M.Parent and Alive(d.M) then AChams(d.M,Vis(d.M),true) end end end
for m in pairs(ActiveChams) do if not m.Parent then RChams(m) end end end end end)
local ACG,ACS=nil,nil
local function UAC() if not CFG.AimShowCircle then if ACG then pcall(function() ACG:Destroy() end) ACG=nil;ACS=nil end return end
if not ACG then ACG=Instance.new("ScreenGui") ACG.Name="sAs_pop_Aim";ACG.ResetOnSpawn=false ACG.IgnoreGuiInset=true
ACG.DisplayOrder=900 ACG.Parent=GPAR
local f=Instance.new("Frame",ACG) f.Name="F";f.AnchorPoint=Vector2.new(0.5,0.5);f.Position=UDim2.new(0.5,0,0.5,0)
f.BackgroundTransparency=1;f.BorderSizePixel=0
ACS=Instance.new("UIStroke",f) ACS.Thickness=2;ACS.Transparency=0.3
Instance.new("UICorner",f).CornerRadius=UDim.new(1,0) end
local f=ACG:FindFirstChild("F") if f then f.Size=UDim2.new(0,CFG.AimFOV*2,0,CFG.AimFOV*2)
if ACS then ACS.Color=CFG.MenuAccent end end end
task.spawn(function() while task.wait(0.1) do UAC() end end)
local EF,ER,ET,EP=nil,false,nil,{}
local function CEP() if EF then pcall(function() EF:Destroy() end) EF=nil end EP={} end
local function SCE() ER=false if ET then pcall(function() task.cancel(ET) end) ET=nil end CEP() end
local function MB(n,s,c,tr,par) local p=Instance.new("Part") p.Name=n;p.Shape=Enum.PartType.Ball
p.Size=Vector3.new(s,s,s);p.Color=c;p.Material=Enum.Material.Neon p.Transparency=tr;p.CanCollide=false;p.Anchored=true
p.CastShadow=false;p.Locked=true;p.Parent=par return p end
local function SEB(n)
SCE() if not n or n=="None" then return end
local ch=LP.Character local hr=ch and ch:FindFirstChild("HumanoidRootPart") if not hr then return end
EF=Instance.new("Folder") EF.Name="sAs_pop_FX";EF.Parent=W
local clr=CFG.EffectColor;local sp=math.max(CFG.EffectSpeed,0.1);local tr=CFG.EffectTransparency;local ps=CFG.EffectSize;ER=true
if n=="Fireflies" then
for i=1,math.floor(15*CFG.EffectAmount) do local p=MB("F",ps,clr,tr,EF)
table.insert(EP,{p=p,a=math.random()*math.pi*2,h=math.random(2,8),r=math.random(3,15),s=math.random(5,10)/10}) end
ET=task.spawn(function() while ER and EF and EF.Parent do
local t=tick()*sp if CFG.EffectRGB then clr=Color3.fromHSV((t/10)%1,1,1) end
for _,d in ipairs(EP) do if d.p and d.p.Parent then d.p.Color=clr
local a=d.a+t*d.s d.p.Position=hr.Position+Vector3.new(math.cos(a)*d.r,d.h+math.sin(t*2+d.a)*1,math.sin(a)*d.r) end end
task.wait(0.03) end end)
elseif n=="Orbits" then
for i=1,math.floor(24*CFG.EffectAmount) do local p=MB("O",ps,clr,tr,EF)
table.insert(EP,{p=p,a=(i/math.floor(24*CFG.EffectAmount))*math.pi*2}) end
ET=task.spawn(function() local cs=0 while ER and EF and EF.Parent do
local t=tick()*sp if CFG.EffectRGB then cs=cs+0.5*sp clr=Color3.fromHSV((cs/360)%1,1,1) end
for i,d in ipairs(EP) do if d.p and d.p.Parent then local a=d.a+t
d.p.Position=hr.Position+Vector3.new(math.cos(a)*CFG.EffectOrbitRadius,math.sin(t*2+i)*1.5,math.sin(a)*CFG.EffectOrbitRadius)
d.p.Color=clr
if CFG.EffectOrbitGlow then local li=d.p:FindFirstChildOfClass("PointLight") or Instance.new("PointLight",d.p)
li.Color=clr;li.Range=CFG.EffectGlowDistance;li.Brightness=2 end end end
task.wait(0.03) end end) end end
local function RFX() SEB(CFG.SelectedEffect) end
local function GBC(c) local bc=c.Color for _,ch in pairs(c:GetChildren()) do if ch:IsA("BasePart") then
local cl=ch.Color local r,g,b=math.floor(cl.R*255),math.floor(cl.G*255),math.floor(cl.B*255)
if r>150 or g>150 or b>150 then return cl end end end return bc end
local function CBE(c) if c:FindFirstChild("ESP_Highlight") then return end
local cl=GBC(c) local h=Instance.new("Highlight") h.Name="ESP_Highlight";h.Adornee=c;h.FillTransparency=1
h.OutlineColor=cl;h.OutlineTransparency=0;h.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop;h.Parent=c
local bb=Instance.new("BillboardGui") bb.Name="ESP_Text";bb.Size=UDim2.new(0,60,0,30);bb.StudsOffset=Vector3.new(0,-2.5,0)
bb.AlwaysOnTop=true;bb.Parent=c
local l=Instance.new("TextLabel") l.Size=UDim2.new(1,0,1,0);l.BackgroundTransparency=1;l.TextColor3=cl
l.Font=Enum.Font.SourceSansBold;l.Text="Box";l.TextStrokeColor3=Color3.new(0,0,0);l.TextStrokeTransparency=0;l.TextSize=18;l.Parent=bb end
local function RBE(c) for _,n in ipairs({"ESP_Highlight","ESP_Text"}) do local x=c:FindFirstChild(n) if x then x:Destroy() end end end
task.spawn(function() while task.wait(2) do
if CFG.BoxESP then for _,o in ipairs(W:GetDescendants()) do if o.Name=="Body" and o:IsA("BasePart") then task.spawn(CBE,o) end end
else for _,o in ipairs(W:GetDescendants()) do if o.Name=="ESP_Highlight" or o.Name=="ESP_Text" then o:Destroy() end end end end end)
W.DescendantAdded:Connect(function(o) if o.Name=="Body" and o:IsA("BasePart") and CFG.BoxESP then task.wait(0.1);CBE(o) end end)
local WF=nil
local WL={{pos=Vector3.new(-731,18,679),tk="wp_no_noise"},{pos=Vector3.new(-1134,20,462),tk="wp_stairs"},{pos=Vector3.new(-829,10,-110),tk="wp_base"}}
local function TWP()
if CFG.Waypoints then if not WF then WF=Instance.new("Folder");WF.Name="sAs_WP";WF.Parent=W
for _,wp in ipairs(WL) do local m=Instance.new("Part") m.Shape=Enum.PartType.Ball;m.Size=Vector3.new(2,2,2)
m.Position=wp.pos;m.Anchored=true;m.CanCollide=false;m.Material=Enum.Material.Neon;m.Color=CFG.MenuAccent;m.Transparency=0;m.Parent=WF
local bb=Instance.new("BillboardGui") bb.Size=UDim2.new(0,100,0,40);bb.StudsOffset=Vector3.new(0,2.5,0);bb.AlwaysOnTop=true;bb.Parent=m
local l=Instance.new("TextLabel") l.Size=UDim2.new(1,0,1,0);l.BackgroundTransparency=1;l.TextColor3=CFG.MenuAccent
l.Text=T(wp.tk);l.Font=Enum.Font.SourceSansBold;l.TextSize=14;l.TextStrokeColor3=Color3.new(0,0,0);l.TextStrokeTransparency=0;l.Parent=bb end end
else if WF then WF:Destroy();WF=nil end end end
local MG=Instance.new("ScreenGui") MG.Name="sAs_pop_Menu";MG.ResetOnSpawn=false;MG.IgnoreGuiInset=true
MG.ZIndexBehavior=Enum.ZIndexBehavior.Sibling;MG.DisplayOrder=1000;MG.Parent=GPAR
local BB=Instance.new("BlurEffect") BB.Size=0;BB.Parent=L
local M=Instance.new("Frame",MG) M.Name="Main";M.Size=UDim2.new(0,CFG.MenuSizeX,0,CFG.MenuSizeY)
M.Position=UDim2.new(0.5,-CFG.MenuSizeX/2,0.5,-CFG.MenuSizeY/2);M.BackgroundColor3=CFG.MenuColor;M.BorderSizePixel=0
M.Active=true;M.Draggable=true;M.ClipsDescendants=false;M.Visible=false;M.ZIndex=2
Instance.new("UICorner",M).CornerRadius=UDim.new(0,CFG.MenuCorner)
local MS=Instance.new("UIStroke",M) MS.Thickness=1.5;MS.Transparency=0.5
local MSh=Instance.new("Frame",M) MSh.Name="MSh";MSh.Size=UDim2.new(1,12,1,12);MSh.Position=UDim2.new(0,-6,0,6)
MSh.BackgroundColor3=Color3.new(0,0,0);MSh.BackgroundTransparency=0.65;MSh.BorderSizePixel=0;MSh.ZIndex=1
Instance.new("UICorner",MSh).CornerRadius=UDim.new(0,CFG.MenuCorner)
local MGd=Instance.new("UIGradient",M) MGd.Rotation=135
MGd.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(255,255,255)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(240,240,250)),ColorSequenceKeypoint.new(1,Color3.fromRGB(220,220,240))})
MGd.Enabled=CFG.MenuGradient
local CR=Instance.new("Frame",M) CR.Name="CR";CR.Size=UDim2.new(1,0,1,0);CR.BackgroundTransparency=1;CR.ZIndex=2;CR.ClipsDescendants=true
Instance.new("UICorner",CR).CornerRadius=UDim.new(0,CFG.MenuCorner)
local SB=Instance.new("Frame",CR) SB.Size=UDim2.new(0,170,1,0);SB.BackgroundColor3=Color3.fromRGB(0,0,0)
SB.BackgroundTransparency=0.4;SB.BorderSizePixel=0;SB.ClipsDescendants=true;SB.ZIndex=2
Instance.new("UICorner",SB).CornerRadius=UDim.new(0,CFG.MenuCorner)
local LF=Instance.new("Frame",SB) LF.Size=UDim2.new(1,-24,0,60);LF.Position=UDim2.new(0,12,0,12);LF.BackgroundTransparency=1
local LD=Instance.new("Frame",LF) LD.Size=UDim2.new(0,36,0,36);LD.Position=UDim2.new(0,0,0.5,-18);LD.BorderSizePixel=0
Instance.new("UICorner",LD).CornerRadius=UDim.new(0,10)
local LDG=Instance.new("UIGradient",LD) LDG.Rotation=45
local LL=Instance.new("TextLabel",LF) LL.Size=UDim2.new(1,-46,0,18);LL.Position=UDim2.new(0,46,0.5,-20)
LL.BackgroundTransparency=1;LL.Text=T("title");LL.Font=FB;LL.TextSize=14;LL.TextXAlignment=Enum.TextXAlignment.Left
local LS=Instance.new("TextLabel",LF) LS.Size=UDim2.new(1,-46,0,14);LS.Position=UDim2.new(0,46,0.5,0)
LS.BackgroundTransparency=1;LS.Text=T("subtitle");LS.Font=FNM;LS.TextSize=11;LS.TextXAlignment=Enum.TextXAlignment.Left
local SS=Instance.new("Frame",SB) SS.Size=UDim2.new(1,-24,0,1);SS.Position=UDim2.new(0,12,0,82);SS.BackgroundTransparency=0.85;SS.BorderSizePixel=0
local TL=Instance.new("Frame",SB) TL.Size=UDim2.new(1,-16,1,-180);TL.Position=UDim2.new(0,8,0,92);TL.BackgroundTransparency=1
local TLL=Instance.new("UIListLayout",TL) TLL.Padding=UDim.new(0,6);TLL.SortOrder=Enum.SortOrder.LayoutOrder
local CB=Instance.new("TextButton",SB) CB.Size=UDim2.new(1,-24,0,36);CB.Position=UDim2.new(0,12,1,-48);CB.BackgroundTransparency=0.7
CB.Text="×  "..T("confirm_title");CB.Font=FNM;CB.TextSize=13;CB.AutoButtonColor=false
Instance.new("UICorner",CB).CornerRadius=UDim.new(0,10)
CB.MouseEnter:Connect(function() TS:Create(CB,TweenInfo.new(0.15),{BackgroundTransparency=0.3}):Play() end)
CB.MouseLeave:Connect(function() TS:Create(CB,TweenInfo.new(0.15),{BackgroundTransparency=0.7}):Play() end)
local BD=Instance.new("Frame",CR) BD.Size=UDim2.new(1,-170,1,0);BD.Position=UDim2.new(0,170,0,0);BD.BackgroundTransparency=1;BD.ZIndex=2
local CH=Instance.new("Frame",BD) CH.Size=UDim2.new(1,-24,1,-24);CH.Position=UDim2.new(0,12,0,12);CH.BackgroundTransparency=1
local Pages,Tabs,TabLabels,CT={},{},{},{};CT="speed"
local ACP={};local LUI={};local EB={};local TB={};local LB={}
local AMC,RTC,RLB,RMT,REB,RTB
local function RegL(inst,key,tr) table.insert(LUI,{inst=inst,key=key,transform=tr}) end
local function MkTab(id,label,icon)
local btn=Instance.new("TextButton",TL) btn.Size=UDim2.new(1,0,0,38);btn.BackgroundColor3=CFG.MenuAccent;btn.BackgroundTransparency=1
btn.Text="";btn.AutoButtonColor=false;Instance.new("UICorner",btn).CornerRadius=UDim.new(0,10)
local ic=Instance.new("TextLabel",btn) ic.Size=UDim2.new(0,24,0,24);ic.Position=UDim2.new(0,10,0.5,-12)
ic.BackgroundTransparency=1;ic.Text=icon or "•";ic.Font=FNM;ic.TextSize=16;ic.TextTransparency=0.4
local l=Instance.new("TextLabel",btn) l.Size=UDim2.new(1,-44,1,0);l.Position=UDim2.new(0,40,0,0);l.BackgroundTransparency=1
l.Text=label;l.Font=FNM;l.TextSize=13;l.TextXAlignment=Enum.TextXAlignment.Left;l.TextTransparency=0.4
btn.MouseEnter:Connect(function() if CT~=id then TS:Create(btn,TweenInfo.new(0.15),{BackgroundTransparency=0.85}):Play() end end)
btn.MouseLeave:Connect(function() if CT~=id then TS:Create(btn,TweenInfo.new(0.15),{BackgroundTransparency=1}):Play() end end)
btn.MouseButton1Click:Connect(function() CT=id;RTC()
for pid,pg in pairs(Pages) do if pid==id then pg.Visible=true;pg.Position=UDim2.new(0,10,0,0)
TS:Create(pg,TweenInfo.new(0.2,Enum.EasingStyle.Quad),{Position=UDim2.new(0,0,0,0)}):Play()
else pg.Visible=false end end end)
Tabs[id]=btn;TabLabels[id]={ic=ic,l=l}
local pg=Instance.new("ScrollingFrame",CH) pg.Name=id;pg.Size=UDim2.new(1,0,1,0);pg.BackgroundTransparency=1;pg.BorderSizePixel=0
pg.ScrollBarThickness=2;pg.ScrollBarImageColor3=CFG.MenuAccent;pg.CanvasSize=UDim2.new(0,0,0,0)
pg.AutomaticCanvasSize=Enum.AutomaticSize.Y;pg.Visible=(id==CT)
local lay=Instance.new("UIListLayout",pg) lay.Padding=UDim.new(0,8);lay.SortOrder=Enum.SortOrder.LayoutOrder
Pages[id]=pg;return pg end
RTC=function() local il=CFG.Theme=="Glass" or CFG.Theme=="Light"
local tc=il and Color3.fromRGB(20,20,20) or Color3.fromRGB(240,240,245)
for tid,tb in pairs(Tabs) do local d=TabLabels[tid]
if tid==CT then tb.BackgroundTransparency=0.2;tb.BackgroundColor3=CFG.MenuAccent
if d then d.ic.TextColor3=Color3.new(1,1,1);d.ic.TextTransparency=0;d.l.TextColor3=Color3.new(1,1,1);d.l.TextTransparency=0 end
else tb.BackgroundTransparency=1
if d then d.ic.TextColor3=tc;d.ic.TextTransparency=0.4;d.l.TextColor3=tc;d.l.TextTransparency=0.4 end end end end
local function Sect(par,k) local h=Instance.new("Frame",par) h.Size=UDim2.new(1,0,0,26);h.BackgroundTransparency=1
local l=Instance.new("TextLabel",h) l.Size=UDim2.new(1,0,1,0);l.BackgroundTransparency=1
l.Text=T(k):upper();l.TextColor3=CFG.MenuAccent;l.Font=FB;l.TextSize=11;l.TextXAlignment=Enum.TextXAlignment.Left
RegL(l,k,function(s) return s:upper() end) return h end
local function Desc(par,k) local il=CFG.Theme=="Glass" or CFG.Theme=="Light"
local tc=il and Color3.fromRGB(100,100,100) or CFG.MenuTextColor
local d=Instance.new("TextLabel",par) d.Size=UDim2.new(1,0,0,18);d.BackgroundTransparency=1
d.Text=T(k);d.TextColor3=tc;d.TextTransparency=0.2;d.Font=FNM;d.TextSize=11;d.TextXAlignment=Enum.TextXAlignment.Left
RegL(d,k) return d end
local function Check(par,k,lk) local il=CFG.Theme=="Glass" or CFG.Theme=="Light"
local tc=il and Color3.fromRGB(20,20,20) or CFG.MenuTextColor
local bt=il and 0.9 or 0.95
local btn=Instance.new("TextButton",par) btn.Size=UDim2.new(1,0,0,38)
btn.BackgroundColor3=il and Color3.fromRGB(255,255,255) or CFG.MenuTextColor;btn.BackgroundTransparency=bt
btn.Text="";btn.AutoButtonColor=false;Instance.new("UICorner",btn).CornerRadius=UDim.new(0,8)
local t=Instance.new("TextLabel",btn) t.Size=UDim2.new(1,-60,1,0);t.Position=UDim2.new(0,12,0,0)
t.BackgroundTransparency=1;t.Text=T(lk);t.TextColor3=tc;t.Font=FNM;t.TextSize=13;t.TextXAlignment=Enum.TextXAlignment.Left
RegL(t,lk)
local tg=Instance.new("Frame",btn) tg.Size=UDim2.new(0,34,0,18);tg.Position=UDim2.new(1,-46,0.5,-9)
tg.BackgroundColor3=CFG[k] and CFG.MenuAccent or Color3.fromRGB(150,150,160);tg.BorderSizePixel=0
Instance.new("UICorner",tg).CornerRadius=UDim.new(1,0)
local kn=Instance.new("Frame",tg) kn.Size=UDim2.new(0,14,0,14)
kn.Position=CFG[k] and UDim2.new(1,-16,0.5,-7) or UDim2.new(0,2,0.5,-7)
kn.BackgroundColor3=Color3.new(1,1,1);kn.BorderSizePixel=0;Instance.new("UICorner",kn).CornerRadius=UDim.new(1,0)
btn.MouseEnter:Connect(function() TS:Create(btn,TweenInfo.new(0.15),{BackgroundTransparency=bt-0.05}):Play() end)
btn.MouseLeave:Connect(function() TS:Create(btn,TweenInfo.new(0.15),{BackgroundTransparency=bt}):Play() end)
btn.MouseButton1Click:Connect(function() CFG[k]=not CFG[k]
local tp=CFG[k] and UDim2.new(1,-16,0.5,-7) or UDim2.new(0,2,0.5,-7)
local tc2=CFG[k] and CFG.MenuAccent or Color3.fromRGB(150,150,160)
TS:Create(kn,TweenInfo.new(0.2,Enum.EasingStyle.Quad),{Position=tp}):Play()
TS:Create(tg,TweenInfo.new(0.2),{BackgroundColor3=tc2}):Play()
SCFG() if k=="BoxESP" or k=="Waypoints" then TWP() end
if k=="MenuShadow" or k=="MenuGradient" or k=="MenuGlow" then AMC() end end) end
local ToggleBtn
local function Slider(par,k,lk,mn,mx,st)
st=st or 1
local il=CFG.Theme=="Glass" or CFG.Theme=="Light"
local tc=il and Color3.fromRGB(20,20,20) or CFG.MenuTextColor
local bt=il and 0.9 or 0.95
local fr=Instance.new("Frame",par) fr.Size=UDim2.new(1,0,0,54)
fr.BackgroundColor3=il and Color3.fromRGB(255,255,255) or CFG.MenuTextColor;fr.BackgroundTransparency=bt
fr.BorderSizePixel=0;Instance.new("UICorner",fr).CornerRadius=UDim.new(0,8)
local l=Instance.new("TextLabel",fr) l.Size=UDim2.new(1,-80,0,20);l.Position=UDim2.new(0,12,0,4)
l.BackgroundTransparency=1;l.Text=T(lk);l.TextColor3=tc;l.Font=FNM;l.TextSize=12;l.TextXAlignment=Enum.TextXAlignment.Left
RegL(l,lk)
local v=Instance.new("TextLabel",fr) v.Size=UDim2.new(0,60,0,20);v.Position=UDim2.new(1,-72,0,4)
v.BackgroundTransparency=1;v.Text=tostring(CFG[k]);v.TextColor3=CFG.MenuAccent;v.Font=FB;v.TextSize=12;v.TextXAlignment=Enum.TextXAlignment.Right
local bg=Instance.new("Frame",fr) bg.Size=UDim2.new(1,-24,0,4);bg.Position=UDim2.new(0,12,1,-16)
bg.BackgroundColor3=il and Color3.fromRGB(220,220,230) or Color3.fromRGB(30,30,40);bg.BorderSizePixel=0
Instance.new("UICorner",bg).CornerRadius=UDim.new(1,0)
local fl=Instance.new("Frame",bg) fl.Size=UDim2.new((CFG[k]-mn)/(mx-mn),0,1,0)
fl.BackgroundColor3=CFG.MenuAccent;fl.BorderSizePixel=0;Instance.new("UICorner",fl).CornerRadius=UDim.new(1,0)
local kn=Instance.new("Frame",bg) kn.Size=UDim2.new(0,12,0,12)
kn.Position=UDim2.new((CFG[k]-mn)/(mx-mn),-6,0.5,-6)
kn.BackgroundColor3=Color3.new(1,1,1);kn.BorderSizePixel=0;Instance.new("UICorner",kn).CornerRadius=UDim.new(1,0)
local dr=false
local function SFX(x) local rel=math.clamp((x-bg.AbsolutePosition.X)/bg.AbsoluteSize.X,0,1)
local val=mn+rel*(mx-mn);val=math.floor(val/st+0.5)*st;val=math.clamp(val,mn,mx)
CFG[k]=val;fl.Size=UDim2.new((val-mn)/(mx-mn),0,1,0);kn.Position=UDim2.new((val-mn)/(mx-mn),-6,0.5,-6)
v.Text=tostring(val) if k:find("Effect") then RFX() end if k:find("Menu") then AMC() end end
bg.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then dr=true;SFX(i.Position.X) end end)
UIS.InputChanged:Connect(function(i) if dr and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then SFX(i.Position.X) end end)
UIS.InputEnded:Connect(function(i) if dr and (i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch) then dr=false;SCFG() end end) end
local function CPick(par,k,lk)
local il=CFG.Theme=="Glass" or CFG.Theme=="Light"
local tc=il and Color3.fromRGB(20,20,20) or CFG.MenuTextColor
local bt=il and 0.9 or 0.95
local fr=Instance.new("Frame",par) fr.Size=UDim2.new(1,0,0,38)
fr.BackgroundColor3=il and Color3.fromRGB(255,255,255) or CFG.MenuTextColor;fr.BackgroundTransparency=bt
fr.BorderSizePixel=0;Instance.new("UICorner",fr).CornerRadius=UDim.new(0,8)
local t=Instance.new("TextLabel",fr) t.Size=UDim2.new(1,-64,1,0);t.Position=UDim2.new(0,12,0,0)
t.BackgroundTransparency=1;t.Text=T(lk);t.TextColor3=tc;t.Font=FNM;t.TextSize=12;t.TextXAlignment=Enum.TextXAlignment.Left
RegL(t,lk)
local sw=Instance.new("Frame",fr) sw.Size=UDim2.new(0,44,0,22);sw.Position=UDim2.new(1,-56,0.5,-11)
sw.BackgroundColor3=CFG[k];sw.BorderSizePixel=0;Instance.new("UICorner",sw).CornerRadius=UDim.new(0,5)
local ss=Instance.new("UIStroke",sw) ss.Color=Color3.new(1,1,1);ss.Transparency=0.5
local btn=Instance.new("TextButton",fr) btn.Size=UDim2.new(1,0,1,0);btn.BackgroundTransparency=1;btn.Text=""
local hue=0
btn.MouseButton1Click:Connect(function() hue=(hue+45)%360;CFG[k]=Color3.fromHSV(hue/360,0.8,1);sw.BackgroundColor3=CFG[k]
if k=="EffectColor" then RFX() end
if k=="MenuColor" or k=="MenuAccent" or k=="MenuTextColor" then AMC() end SCFG() end)
table.insert(ACP,{key=k,preview=sw}) end
local PS=MkTab("speed",T("speed"),"⚡") local PE=MkTab("esp",T("esp"),"👁")
local PC=MkTab("chams",T("chams"),"🎨") local PF=MkTab("effect",T("effects"),"✨")
local PW=MkTab("world",T("world"),"🌍") local PM=MkTab("menu",T("menu"),"⚙")
Sect(PS,"speed") Check(PS,"SJ","speedhack") Slider(PS,"Speed","speed",16,300) Check(PS,"NoClip","noclip")
Sect(PS,"camera") Slider(PS,"FOV","aim_fov",70,140) Sect(PS,"light") Check(PS,"FB","fullbright")
Sect(PS,"aim") Check(PS,"Aim","aim_enable") Slider(PS,"AimFOV","aim_fov",10,600)
Slider(PS,"AimSmooth","aim_smooth",1,20) Check(PS,"AimShowCircle","aim_circle")
Sect(PE,"esp") Check(PE,"P_ESP","players") Check(PE,"M_ESP","monsters") Check(PE,"L_ESP","loot") Check(PE,"S_ESP","sellers")
Check(PE,"ESP_Name","esp_name") Check(PE,"ESP_Dist","esp_dist")
Slider(PE,"P_Dst","players_dist",50,2000) Slider(PE,"M_Dst","monsters_dist",50,2000)
Slider(PE,"ESP_Size","esp_size",10,300,10) CPick(PE,"P_Color","players_vis") CPick(PE,"P_HiddenColor","players_hid")
Sect(PC,"chams") Check(PC,"Chams","chams_enable") Check(PC,"ChamsPlayers","chams_players") Check(PC,"ChamsMonsters","chams_monsters")
Slider(PC,"ChamsRange","chams_range",50,1000) Slider(PC,"ChamsTransparency","chams_transp",0,1,0.05)
CPick(PC,"ChamsVisibleColor","chams_vis_lbl") CPick(PC,"ChamsHiddenColor","chams_hid_lbl")
Sect(PC,"monster_colors") CPick(PC,"MonsterVisibleColor","monster_vis") CPick(PC,"MonsterHiddenColor","monster_hid")
Sect(PF,"effects") Desc(PF,"effects_desc")
local EN={"None","Fireflies","Sparks","Rain","Snow","Orbits","GroundGlow"}
REB=function() local il=CFG.Theme=="Glass" or CFG.Theme=="Light"
for n,b in pairs(EB) do
if n==CFG.SelectedEffect then b.BackgroundColor3=CFG.MenuAccent;b.BackgroundTransparency=0.2;b.TextColor3=Color3.new(1,1,1)
else b.BackgroundColor3=il and Color3.fromRGB(255,255,255) or CFG.MenuTextColor;b.BackgroundTransparency=il and 0.9 or 0.95
b.TextColor3=il and Color3.fromRGB(20,20,20) or CFG.MenuTextColor end end end
for _,n in ipairs(EN) do local il=CFG.Theme=="Glass" or CFG.Theme=="Light"
local b=Instance.new("TextButton",PF) b.Size=UDim2.new(1,0,0,34)
b.BackgroundColor3=il and Color3.fromRGB(255,255,255) or CFG.MenuTextColor;b.BackgroundTransparency=il and 0.9 or 0.95
b.Text=(n=="None") and T("off") or (n.."  ·  "..TE(n))
b.TextColor3=il and Color3.fromRGB(20,20,20) or CFG.MenuTextColor;b.Font=FNM;b.TextSize=12;b.TextXAlignment=Enum.TextXAlignment.Left
b.AutoButtonColor=false;b.TextTruncate=Enum.TextTruncate.AtEnd;Instance.new("UICorner",b).CornerRadius=UDim.new(0,8)
local pd=Instance.new("UIPadding",b) pd.PaddingLeft=UDim.new(0,12)
b.MouseButton1Click:Connect(function() CFG.SelectedEffect=n;REB();RFX();SCFG() end) EB[n]=b end
REB()
Sect(PF,"effect_section") Slider(PF,"EffectSpeed","eff_speed",0.1,5,0.1)
Slider(PF,"EffectTransparency","eff_transp",0,1,0.05) CPick(PF,"EffectColor","eff_color")
Slider(PF,"EffectSize","eff_size",0.1,5,0.1) Slider(PF,"EffectAmount","eff_amount",0.5,3,0.5)
Check(PF,"EffectRGB","eff_rgb") Slider(PF,"EffectOrbitRadius","eff_radius",1,15,0.5)
Check(PF,"EffectOrbitGlow","eff_glow") Slider(PF,"EffectGlowDistance","eff_glow_dist",1,20,1)
Sect(PF,"fog_title") Check(PF,"FogEnabled","fog_enable") CPick(PF,"FogColor","fog_color")
Slider(PF,"FogStart","fog_start",5,100,1) Slider(PF,"FogEnd","fog_end",50,500,10)
Sect(PW,"crates") Check(PW,"BoxESP","crates_esp") Desc(PW,"crates_desc")
Sect(PW,"waypoints_title") Check(PW,"Waypoints","waypoints_enable") Desc(PW,"waypoints_desc")
Sect(PM,"themes")
local TR=Instance.new("Frame",PM) TR.Size=UDim2.new(1,0,0,36);TR.BackgroundTransparency=1
local TLL=Instance.new("UIListLayout",TR) TLL.FillDirection=Enum.FillDirection.Horizontal;TLL.Padding=UDim.new(0,6)
RTB=function() for c,b in pairs(TB) do
if c==CFG.Theme then b.BackgroundColor3=CFG.MenuAccent;b.BackgroundTransparency=0.2;b.TextColor3=Color3.new(1,1,1)
else local il=CFG.Theme=="Glass" or CFG.Theme=="Light"
b.BackgroundColor3=il and Color3.fromRGB(255,255,255) or CFG.MenuTextColor;b.BackgroundTransparency=il and 0.9 or 0.95
b.TextColor3=il and Color3.fromRGB(20,20,20) or CFG.MenuTextColor end end end
for _,th in ipairs({"Glass","Dark","Light"}) do
local b=Instance.new("TextButton",TR) b.Size=UDim2.new(0,100,1,0)
b.Text=(th=="Glass") and T("theme_glass") or (th=="Dark" and T("theme_dark") or T("theme_light"))
b.Font=FNM;b.TextSize=12;b.AutoButtonColor=false;Instance.new("UICorner",b).CornerRadius=UDim.new(0,8)
b.MouseButton1Click:Connect(function() CFG.Theme=th;AMC();RTB();REB();SCFG() end) TB[th]=b end
RTB()
Sect(PM,"visual_effects") Slider(PM,"MenuBlur","menu_blur",0,100,5) Check(PM,"MenuGlow","menu_glow")
Slider(PM,"MenuGlowSize","menu_glow_size",1,10,1) Check(PM,"MenuShadow","menu_shadow")
Slider(PM,"MenuCorner","menu_corner",0,40,2) Check(PM,"MenuGradient","menu_gradient")
Check(PM,"MenuAnimations","menu_animations") Check(PM,"MenuBackdropBlur","menu_backdrop_blur")
Slider(PM,"MenuBackdropBlurSize","menu_backdrop_blur_size",0,30,1)
Sect(PM,"language")
local LR=Instance.new("Frame",PM) LR.Size=UDim2.new(1,0,0,36);LR.BackgroundTransparency=1
local LRL=Instance.new("UIListLayout",LR) LRL.FillDirection=Enum.FillDirection.Horizontal;LRL.Padding=UDim.new(0,6)
for _,cd in ipairs({"RU","EN"}) do
local b=Instance.new("TextButton",LR) b.Size=UDim2.new(0,100,1,0)
b.Text=cd;b.Font=FNM;b.TextSize=13;b.AutoButtonColor=false;Instance.new("UICorner",b).CornerRadius=UDim.new(0,8)
b.MouseButton1Click:Connect(function() CFG.Language=cd;RLB();RMT();SCFG() end) LB[cd]=b end
Sect(PM,"menu") Slider(PM,"MenuSizeX","menu_w",400,1000,10) Slider(PM,"MenuSizeY","menu_h",250,800,10)
Sect(PM,"config")
local sbtn=Instance.new("TextButton",PM) sbtn.Size=UDim2.new(1,0,0,36);sbtn.BackgroundColor3=CFG.MenuAccent;sbtn.BackgroundTransparency=0.2
sbtn.Text=T("save");sbtn.TextColor3=Color3.new(1,1,1);sbtn.Font=FNM;sbtn.TextSize=13;sbtn.AutoButtonColor=false
Instance.new("UICorner",sbtn).CornerRadius=UDim.new(0,8);sbtn.MouseButton1Click:Connect(function() SCFG() end) RegL(sbtn,"save")
local lbtn=Instance.new("TextButton",PM) lbtn.Size=UDim2.new(1,0,0,36);lbtn.Text=T("load");lbtn.Font=FNM;lbtn.TextSize=13
lbtn.AutoButtonColor=false;Instance.new("UICorner",lbtn).CornerRadius=UDim.new(0,8)
lbtn.MouseButton1Click:Connect(function() LCFG();AMC();RFX();RLB();REB();RMT();Notify(T("loaded"),CFG.MenuAccent) end) RegL(lbtn,"load")
Check(PM,"ConfirmExit","confirm_exit")
RLB=function() for c,b in pairs(LB) do if c==CFG.Language then b.BackgroundColor3=CFG.MenuAccent;b.BackgroundTransparency=0.2;b.TextColor3=Color3.new(1,1,1)
else b.BackgroundColor3=Color3.fromRGB(40,40,50);b.BackgroundTransparency=0.5;b.TextColor3=CFG.MenuTextColor end end end
RLB()
RMT=function() for _,e in ipairs(LUI) do local tx=T(e.key) if e.transform then tx=e.transform(tx) end e.inst.Text=tx end
for tid,d in pairs(TabLabels) do if d.l then d.l.Text=T(tid) end end
for n,b in pairs(EB) do if n=="None" then b.Text=T("off") else b.Text=n.."  ·  "..TE(n) end end
for th,b in pairs(TB) do if th=="Glass" then b.Text=T("theme_glass") elseif th=="Dark" then b.Text=T("theme_dark")
elseif th=="Light" then b.Text=T("theme_light") end end
CB.Text="×  "..T("confirm_title");LL.Text=T("title");LS.Text=T("subtitle");ToggleBtn.Text=T("toggle")
if CFG.Waypoints and WF then WF:Destroy();WF=nil;TWP() end end
AMC=function()
local mt=0.5+(CFG.MenuBlur/100)*0.4
if CFG.Theme=="Glass" then
M.BackgroundColor3=Color3.fromRGB(255,255,255);M.BackgroundTransparency=mt
MS.Color=Color3.fromRGB(255,255,255);MS.Transparency=0.3
SB.BackgroundColor3=Color3.fromRGB(255,255,255);SB.BackgroundTransparency=mt+0.05
LL.TextColor3=Color3.fromRGB(20,20,20);LS.TextColor3=CFG.MenuAccent;LD.BackgroundColor3=CFG.MenuAccent
SS.BackgroundColor3=Color3.fromRGB(0,0,0);CB.TextColor3=Color3.fromRGB(220,60,60);CB.BackgroundColor3=Color3.fromRGB(255,255,255)
elseif CFG.Theme=="Light" then
M.BackgroundColor3=Color3.fromRGB(240,240,245);M.BackgroundTransparency=0
MS.Color=Color3.fromRGB(200,200,200);MS.Transparency=0
SB.BackgroundColor3=Color3.fromRGB(220,220,225);SB.BackgroundTransparency=0
LL.TextColor3=Color3.fromRGB(20,20,20);LS.TextColor3=CFG.MenuAccent;LD.BackgroundColor3=CFG.MenuAccent
SS.BackgroundColor3=Color3.fromRGB(0,0,0);CB.TextColor3=Color3.fromRGB(255,255,255);CB.BackgroundColor3=Color3.fromRGB(220,60,60)
else
M.BackgroundColor3=Color3.fromRGB(14,14,20);M.BackgroundTransparency=0.05
MS.Color=CFG.MenuAccent;MS.Transparency=0.5
SB.BackgroundColor3=Color3.fromRGB(0,0,0);SB.BackgroundTransparency=0.4
LL.TextColor3=Color3.fromRGB(240,240,245);LS.TextColor3=CFG.MenuAccent;LD.BackgroundColor3=CFG.MenuAccent
SS.BackgroundColor3=Color3.fromRGB(240,240,245);CB.TextColor3=Color3.fromRGB(255,130,130);CB.BackgroundColor3=Color3.fromRGB(220,60,60)
end
if CFG.MenuGlow then MS.Color=CFG.MenuAccent;MS.Thickness=CFG.MenuGlowSize;MS.Transparency=0.2 else MS.Thickness=1.5 end
MSh.Visible=CFG.MenuShadow;MGd.Enabled=CFG.MenuGradient
local co=UDim.new(0,CFG.MenuCorner)
for _,ob in ipairs({M,MSh,CR,SB}) do local c=ob:FindFirstChildOfClass("UICorner") if c then c.CornerRadius=co end end
LDG.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,CFG.MenuAccent),ColorSequenceKeypoint.new(1,CFG.MenuAccent:Lerp(Color3.new(1,1,1),0.4))})
if RTC then RTC() end
for _,it in ipairs(ACP) do it.preview.BackgroundColor3=CFG[it.key] end end
ToggleBtn=Instance.new("TextButton",MG)
ToggleBtn.Name="ToggleBtn";ToggleBtn.Size=UDim2.new(0,CFG.ToggleBtnSize,0,CFG.ToggleBtnSize)
ToggleBtn.Position=UDim2.new(1,-100,0.5,-CFG.ToggleBtnSize/2);ToggleBtn.Text=T("toggle");ToggleBtn.Font=FB;ToggleBtn.TextSize=14
ToggleBtn.AutoButtonColor=false;ToggleBtn.Visible=false;ToggleBtn.Active=true;ToggleBtn.ZIndex=100
ToggleBtn.BackgroundColor3=CFG.ToggleBtnColor;ToggleBtn.TextColor3=CFG.ToggleBtnTextColor
Instance.new("UICorner",ToggleBtn).CornerRadius=UDim.new(0,12)
local TS2=Instance.new("UIStroke",ToggleBtn) TS2.Thickness=2;TS2.Color=CFG.MenuAccent
local dtg=false;local dst=nil;local sp=nil
ToggleBtn.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then
dtg=true;dst=i.Position;sp=ToggleBtn.Position
i.Changed:Connect(function() if i.UserInputState==Enum.UserInputState.End then dtg=false end end) end end)
UIS.InputChanged:Connect(function(i) if dtg and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then
local d=i.Position-dst ToggleBtn.Position=UDim2.new(sp.X.Scale,sp.X.Offset+d.X,sp.Y.Scale,sp.Y.Offset+d.Y) end end)
local cks=nil
ToggleBtn.MouseButton1Down:Connect(function() cks=tick() end)
ToggleBtn.MouseButton1Click:Connect(function() if cks and (tick()-cks)<0.2 then MG.Enabled=true;M.Visible=not M.Visible end end)
local CG2=Instance.new("ScreenGui") CG2.Name="sAs_pop_Confirm";CG2.ResetOnSpawn=false;CG2.IgnoreGuiInset=true
CG2.DisplayOrder=2000;CG2.Parent=GPAR;CG2.Enabled=false
local OV=Instance.new("Frame",CG2) OV.Size=UDim2.new(1,0,1,0);OV.BackgroundColor3=Color3.new(0,0,0);OV.BackgroundTransparency=0.5;OV.BorderSizePixel=0
local DL=Instance.new("Frame",CG2) DL.Size=UDim2.new(0,360,0,180);DL.Position=UDim2.new(0.5,-180,0.5,-90)
DL.BackgroundColor3=CFG.MenuColor;DL.BorderSizePixel=0;Instance.new("UICorner",DL).CornerRadius=UDim.new(0,14)
local DS=Instance.new("UIStroke",DL) DS.Color=CFG.MenuAccent;DS.Thickness=2
local DT=Instance.new("TextLabel",DL) DT.Size=UDim2.new(1,-30,0,40);DT.Position=UDim2.new(0,15,0,15)
DT.BackgroundTransparency=1;DT.Text=T("confirm_title");DT.TextColor3=CFG.MenuTextColor;DT.Font=FB;DT.TextSize=18;DT.TextXAlignment=Enum.TextXAlignment.Left
local DX=Instance.new("TextLabel",DL) DX.Size=UDim2.new(1,-30,0,40);DX.Position=UDim2.new(0,15,0,55)
DX.BackgroundTransparency=1;DX.Text=T("confirm_text");DX.TextColor3=CFG.MenuTextColor;DX.TextTransparency=0.2;DX.Font=FNM;DX.TextSize=14;DX.TextWrapped=true;DX.TextXAlignment=Enum.TextXAlignment.Left
local YB=Instance.new("TextButton",DL) YB.Size=UDim2.new(0,140,0,40);YB.Position=UDim2.new(0,15,1,-55)
YB.BackgroundColor3=Color3.fromRGB(220,60,60);YB.Text=T("yes");YB.TextColor3=Color3.new(1,1,1);YB.Font=FB;YB.TextSize=14;YB.AutoButtonColor=false
Instance.new("UICorner",YB).CornerRadius=UDim.new(0,8)
local NB=Instance.new("TextButton",DL) NB.Size=UDim2.new(0,140,0,40);NB.Position=UDim2.new(1,-155,1,-55)
NB.BackgroundColor3=CFG.MenuColor:Lerp(Color3.new(1,1,1),0.12);NB.Text=T("no");NB.TextColor3=CFG.MenuTextColor;NB.Font=FB;NB.TextSize=14;NB.AutoButtonColor=false
Instance.new("UICorner",NB).CornerRadius=UDim.new(0,8)
local function ShowC() if not CFG.ConfirmExit then M.Visible=false;return end
DT.Text=T("confirm_title");DX.Text=T("confirm_text");YB.Text=T("yes");NB.Text=T("no")
DL.BackgroundColor3=CFG.MenuColor;DS.Color=CFG.MenuAccent;DL.BackgroundTransparency=1;DL.Size=UDim2.new(0,300,0,150)
CG2.Enabled=true
TS:Create(DL,TweenInfo.new(0.3,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{BackgroundTransparency=0,Size=UDim2.new(0,360,0,180)}):Play() end
CB.MouseButton1Click:Connect(ShowC)
YB.MouseButton1Click:Connect(function() local tw=TS:Create(DL,TweenInfo.new(0.25,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{BackgroundTransparency=1,Size=UDim2.new(0,300,0,150)})
tw:Play();tw.Completed:Connect(function() CG2.Enabled=false;M.Visible=false end) end)
NB.MouseButton1Click:Connect(function() local tw=TS:Create(DL,TweenInfo.new(0.25,Enum.EasingStyle.Quad,Enum.EasingDirection.In),{BackgroundTransparency=1,Size=UDim2.new(0,300,0,150)})
tw:Play();tw.Completed:Connect(function() CG2.Enabled=false end) end)
task.spawn(function() while task.wait(0.1) do
if M.Visible then local ns=UDim2.new(0,CFG.MenuSizeX,0,CFG.MenuSizeY)
if M.Size~=ns then M.Size=ns end
if CFG.MenuBackdropBlur then BB.Size=CFG.MenuBackdropBlurSize else BB.Size=0 end
else BB.Size=0 end end end)
local SG=Instance.new("ScreenGui") SG.Name="sAs_pop_Lang";SG.ResetOnSpawn=false;SG.IgnoreGuiInset=true;SG.DisplayOrder=9999;SG.Parent=GPAR
local SBg=Instance.new("Frame",SG) SBg.Size=UDim2.new(1,0,1,0);SBg.BackgroundColor3=Color3.fromRGB(10,10,18);SBg.BackgroundTransparency=0;SBg.BorderSizePixel=0
local SGd=Instance.new("UIGradient",SBg) SGd.Rotation=135
SGd.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(20,20,35)),ColorSequenceKeypoint.new(0.5,Color3.fromRGB(40,30,70)),ColorSequenceKeypoint.new(1,Color3.fromRGB(15,15,25))})
local ST=Instance.new("TextLabel",SG) ST.Size=UDim2.new(1,0,0,60);ST.Position=UDim2.new(0,0,0.22,0)
ST.BackgroundTransparency=1;ST.Text="Выберите язык / Choose language";ST.TextColor3=Color3.new(0,0,0);ST.Font=FB;ST.TextSize=28;ST.TextStrokeTransparency=1
local S2=Instance.new("TextLabel",SG) S2.Size=UDim2.new(1,0,0,30);S2.Position=UDim2.new(0,0,0.22,60)
S2.BackgroundTransparency=1;S2.Text="sAs_pop ULTIMATE v7";S2.TextColor3=Color3.new(0,0,0);S2.Font=FNM;S2.TextSize=15;S2.TextStrokeTransparency=1
local function MLB(tx,cd,px)
local b=Instance.new("TextButton",SG) b.Size=UDim2.new(0,220,0,70);b.Position=UDim2.new(0.5,px,0.5,-35)
b.BackgroundColor3=Color3.fromRGB(88,101,242);b.Text=tx;b.TextColor3=Color3.new(0,0,0);b.Font=FB;b.TextSize=20;b.AutoButtonColor=false;b.TextStrokeTransparency=1
Instance.new("UICorner",b).CornerRadius=UDim.new(0,16)
b.MouseEnter:Connect(function() TS:Create(b,TweenInfo.new(0.15),{Size=UDim2.new(0,232,0,78)}):Play() end)
b.MouseLeave:Connect(function() TS:Create(b,TweenInfo.new(0.15),{Size=UDim2.new(0,220,0,70)}):Play() end)
b.MouseButton1Click:Connect(function() CFG.Language=cd;SCFG();RLB();RMT()
SBg.BackgroundTransparency=1;ST.TextTransparency=1;S2.TextTransparency=1
for _,ch in ipairs(SG:GetChildren()) do if ch:IsA("TextButton") then ch.BackgroundTransparency=1;ch.TextTransparency=1 end end
task.wait(0.45);SG:Destroy();M.Visible=true;MG.Enabled=true;ToggleBtn.Visible=true end) return b end
MLB("Русский","RU",-240) MLB("English","EN",20)
AMC();RFX();if CFG.BoxESP or CFG.Waypoints then TWP() end
