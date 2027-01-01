if not game:IsLoaded()then game.Loaded:Wait()end local a=game:GetService(
'Players')while not a.LocalPlayer do a:GetPropertyChangedSignal('LocalPlayer'):
Wait()end local b=a.LocalPlayer local c=b:WaitForChild('PlayerGui')local d=game:
GetService('ReplicatedStorage')local e=require(d:WaitForChild('Client'):
WaitForChild('General'):WaitForChild('ProfileManager'))local f=os.clock()+45
while true do local g,h=pcall(function()return e:get()end)if g and h and h.Power
~=nil and h.Stats and h.Inventory and h.Equipped then break end if os.clock()>f
then error('SGHub : profil indisponible pour @'..b.Name)end task.wait(0.25)end
do local g={}for h,i in{'Shared.Multipliers.Sources','Shared.Packages.Events',
'Client.UI.InterfaceManager','Client.UI.PotionsHud','Client.UI.ChampionsManager'
,'Client.Zones.EnemiesManager','Shared.Configs.Zones','Shared.Configs.Items',
'Shared.Configs.Quests','Shared.Configs.Enemies','Shared.Configs.Champions',
'Shared.Configs.GachaConfig','Shared.Configs.ProgressionsConfig',
'Shared.Configs.ZoneProgression','Shared.Configs.AutoGamemodesConfig',
'Shared.Configs.Gamemodes.Raid','Shared.Configs.Gamemodes.Dungeon',
'Shared.Configs.Player.RankupConfig','Shared.Configs.Player.LevelConfig',
'Shared.Configs.Player.AutoAttackConfig','Shared.Configs.Player.AbilitiesConfig'
,'Shared.Configs.Player.MerchantConfig',
'Shared.Configs.Player.ChampionsGachaConfig'}do local j=d for k in i:gmatch(
'[^%.]+')do j=j and j:FindFirstChild(k)end if not j then table.insert(g,i:match(
'[^%.]+$'))end end if#g>0 then local h=
'Le jeu a chang\u{e9}, SGHub ne peut pas d\u{e9}marrer. Il manque : '..table.
concat(g,', ')pcall(writefile,'SGHub-health-'..b.UserId..'.txt','v'..game.
PlaceVersion..' '..h)pcall(function()game:GetService('StarterGui'):SetCore(
'SendNotification',{Title='SGHub',Text=h,Duration=30})end)error('SGHub : '..h)
end end local g=require(d.Shared.Configs.Player.RankupConfig)local h=game:
GetService('UserInputService')local i=getgenv()for j,k in{'DPS_CALC',
'DPS_CALCULATOR'}do local l=i[k]if l and l.Unload then pcall(l.Unload,l)end end
local function j(k,l,m)local n=Instance.new(k)for o,p in m do n[o]=p end n.
Parent=l return n end local k=i.PulseInterface or{anon=false,key=Enum.KeyCode.
RightShift,zoom=1}if not i.PulseInterface then local l,m=pcall(function()return
game:GetService('HttpService'):JSONDecode(readfile('Pulse-'..b.UserId..'.json'))
.ui end)if l and type(m)=='table'then for n,o in{'style','tint','fade','curve',
'plain','hud','zoom','orb','chip','cam','hook','hookFor','eco','profile',
'rateBy','hold','leaveStuck','bestPlace','skipped','lateDrink','hudShow',
'gameVersion','giftTo','rushModes','basics','xmasAt'}do k[o]=m[o]end k.zoom=k.
zoom or 1 pcall(function()k.key=Enum.KeyCode[m.key]end)end end i.PulseInterface=
k local l={}l.options={{'Hina','EDB35C','DE3B57','12080D','1C0C14','170910'},{
'\u{c9}clipse','FFAB69','FF709F','100F17','1C1A27','2B2436'},{'Arctique',
'69E5FF','A18AFF','080F20','131D35','1D2D48'},{'Jade','55F3B1','9BDEFF','091516'
,'102524','1A3335'},{'Sakura','FF96CA','C29DFF','180F1F','27172F','382342'},{
'Lunaire','DBC4FF','8F97FF','110F20','1E1934','2C2548'},{'Graphite','F6F7FF',
'ABBCD6','101113','1C1E23','2A2D35'}}k.style=l.options[k.style]and k.style or 1
k.fade=k.fade or 0 l.bindings={}l.fresh=0 function l.palette()local m=l.options[
k.style]local n,o=Color3.fromHex(k.tint or m[2]),Color3.fromHex(m[3])local p,q,r
=Color3.fromHex(m[4]),Color3.fromHex(m[5]),Color3.fromHex(m[6])local s={}local 
function t(u,v)for w in u:gmatch('%S+')do s[w]=v end end t(
'5DF1CD 78FBD2 61E3FF',n)t('BCA6FF 41BCFA B496FF',o)t('0C1020 080B17 19112E',p)
local u=Color3.new(1,1,1)t('070B16',q:Lerp(o,0.17))t('0E1322 10172B',p:Lerp(q,
0.45))t('141A2C 101628 101326 181933 1C2938',q)t('174961',q:Lerp(u,0.09))t(
'SWITCH 34425A 232E45',q:Lerp(u,0.15))t('7586AB',q:Lerp(u,0.4))t(
[[13192B 171E31 182338 1A2336 181F32 192236 171D33 121A2B 1A1F37 171F30]],q)t(
'212B40 29334B 344163 343052 33435C',r)t('1C273F 1F3147',q:Lerp(o,0.07))t(
'20414B 1A3442',q:Lerp(n,0.17))t('153D42',q:Lerp(n,0.09))t('352954',q:Lerp(o,
0.13))t('46536E 354261 405076 496892 2B3858',q:Lerp(u,0.3))t('304259 2C3850',q:
Lerp(o,0.16))t('102A2A 0D1D30',Color3.fromHex('11121A'))t('A6B1C9',Color3.
fromHex(k.style==1 and'AD9CA3'or'BAC0D1'))l.colors=s end l.palette()local 
function m(n)return l.colors[n]or Color3.fromHex(n)end function l.bind(n,o,p)
local q=l.bindings[n]if not q then q={}l.fresh+=1 if l.fresh>1500 then l.fresh=0
for r in l.bindings do if not r:IsDescendantOf(l.gui)then l.bindings[r]=nil end
end end end l.bindings[n]=q q[o]=p n[o]=m(p)return n end function l.apply()l.
palette()for n,o in pairs(l.bindings)do if n.Parent then for p,q in o do if p==
'Gradient'then n.Color=ColorSequence.new(m(q[1]),m(q[2]))else n[p]=m(q)end end
end end end local n=UDim2.fromOffset l.bold=Font.new(
'rbxasset://fonts/families/Montserrat.json',Enum.FontWeight.SemiBold)l.medium=
Font.new('rbxasset://fonts/families/Montserrat.json',Enum.FontWeight.Medium)l.
serif=Font.new('rbxasset://fonts/families/Merriweather.json',Enum.FontWeight.
Bold)local o,p,q,r='5DF1CD','BCA6FF','F4F6FF','A6B1C9'local s=j('ScreenGui',c,{
Name='PulseAP2',ResetOnSpawn=false,DisplayOrder=120,ZIndexBehavior=Enum.
ZIndexBehavior.Sibling})l.gui=s local function t(u,v,w,x,y,z,A)local B=j(A or
'Frame',u,{Position=n(v,w),Size=n(x,y),BackgroundColor3=m(z),BorderSizePixel=0})
j('UICorner',B,{CornerRadius=UDim.new(0,10)})return l.bind(B,'BackgroundColor3',
z)end local u=t(s,200,40,666,554,'0C1020')j('UIStroke',u,{Color=m('46536E')})u:
FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(0,18)local v=j('UIScale'
,u,{})local function w(x,y,z,A,B,C,D,E)local F=j('TextLabel',x,{Position=n(y,z),
Size=n(A,B),BackgroundTransparency=1,Text=C,TextColor3=m(D),TextSize=E,FontFace=
l.bold,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.
AtEnd})if E<=13 then F.FontFace=l.medium end return l.bind(F,'TextColor3',D)end
local function x(y,z,A,B,C,D)local E=t(y,z,A,B,30,'29334B','TextButton')E.Text=C
E.TextColor3=m(q)E.FontFace=l.medium E.TextSize=13 E.TextTruncate=Enum.
TextTruncate.AtEnd E.AutoButtonColor=false local F=j('UIStroke',E,{Name='Line',
Transparency=0.88,ApplyStrokeMode=Enum.ApplyStrokeMode.Border})l.bind(F,'Color',
q)E.MouseEnter:Connect(function()F.Transparency=0.5 end)E.MouseLeave:Connect(
function()F.Transparency=E:GetAttribute('On')and 0.45 or 0.88 end)E.Activated:
Connect(D)return E end local y=0 local z=true local A=d.Shared.Multipliers.
Sources local B=require(A.Champions)local C=require(A.Achievements)local D=
require(d.Shared.Configs.Champions).Directory local function E(F,G)local H=1
local function I(J)H+=(J.mult and J.mult.Power or 0)end F(G,I,I)return H end
local F,G={},{}local function H()local I=e:get()local J=table.clone(I)J.
Inventory=table.clone(I.Inventory)local K=table.clone(I.Inventory.Champions or{}
)J.Inventory.Champions=K J.Equipped=table.clone(I.Equipped)local L=table.clone(I
.Equipped.Champions or{})J.Equipped.Champions=L local M=E(B,I)local N,O=nil,1
local P={}for Q,R in L do if R then table.insert(P,Q)end end for Q,R in K do J.
Equipped.Champions={[Q]=true}local S=E(B,J)if S>O or(S==O and not N)then N,O=R,S
end end J.Equipped.Champions=L if z then y=math.max(y,-#P)if y>0 and not N then
error('Inventaire vide')end for Q=1,y do local R='PulseCopy'..Q K[R]=table.
clone(N)L[R]=true end for Q=1,-y do local R,S=nil,-1 for T,U in L do if U then
local V=table.clone(L)V[T]=nil J.Equipped.Champions=V local W=E(B,J)if W>S then
R,S=T,W end end end L[R]=nil end J.Equipped.Champions=L end local Q=N and((D[N.
Id]and D[N.Id].Name or N.Id)..'  \u{2022}  Niv. '..tostring(N.Level or 1))or
'Aucun perso'local R=E(B,J)/M J.Achievements=table.clone(I.Achievements or{})for
S,T in F do if T then J.Achievements[S]=os.time()end end return{name=Q,score=O,
ratio=R,size=#P,ach=E(C,J)/E(C,I)}end local I=require(d.Shared.Configs.
Achievements)local J,K,L=-2,nil,''local function M(N)local O=tostring(y)..
tostring(z)for P,Q in F do if Q then O=O..P end end if O~=L or N-J>=2 then J,L=N
,O local P,Q=pcall(H)K=P and Q or nil end return K end local N=e:get(
'Stats.PowerGained')local O=os.clock()l.hourMode=1 l.eventTotal=0 l.eventStart=O
l.eventLast=e:get('ChristmasPower')local P,Q,R,S,T,U={},0,0,0,0,0 local V=e:get(
'Stats.DamageDealt')local W,X={},0 local function Y()table.clear(W)X=0 N=e:get(
'Stats.PowerGained')O=os.clock()l.eventTotal=0 l.eventStart=O l.eventLast=e:get(
'ChristmasPower')z=true table.clear(F)table.clear(P)Q,R,S,T,U,y=0,0,0,0,0,0 V=e:
get('Stats.DamageDealt')end local Z={}local function _(aa,ab)table.insert(Z,aa:
Connect(ab))end local aa={Reset=Y}function aa:Unload()if self.farm and self.farm
.spending then pcall(self.farm.spend,false)end if self.farm and self.farm.eco
then self.farm.eco(false)end if self.farm and self.farm.eyeOff then self.farm.
eyeOff()end for ab,ac in Z do ac:Disconnect()end s:Destroy()if i.DPS_CALCULATOR
==aa then i.DPS_CALCULATOR=nil end end i.DPS_CALCULATOR=aa function l.quiet(ab)
ab.BackgroundTransparency=1 ab.Line.Enabled=false return ab end function l.
chevron(ab,ac,ad)local ae=j('Frame',ab,{Name='Chevron',Position=n(ac,ad),Size=n(
9,7),BackgroundTransparency=1})for af,ag in{{0,1,4.5,5.5},{4.5,5.5,9,1}}do local
ah=t(ae,0,0,math.sqrt(4.5^2+4.5^2)+0.6,1.5,r)ah.AnchorPoint=Vector2.new(0.5,0.5)
ah.Position=n(0,0)ah.Position=UDim2.fromOffset((ag[1]+ag[3])/2,(ag[2]+ag[4])/2)
ah.Rotation=math.deg(math.atan2(ag[4]-ag[2],ag[3]-ag[1]))end return ae end
function l.primary(ab)l.bind(ab,'BackgroundColor3',o)l.bind(ab,'TextColor3',
'102A2A')end function l.flip(ab,ac,ad)ad=ad==true local ae=ab:FindFirstChild(
'Switch')if not ae then ab.TextXAlignment=Enum.TextXAlignment.Left j('UIPadding'
,ab,{PaddingLeft=UDim.new(0,9)})ae=t(ab,0,0,32,18,'33435C')ae.Name='Switch'ae.
AnchorPoint=Vector2.new(1,0.5)ae.Position=UDim2.new(1,-7,0.5,0)ae:
FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(1,0)local af=j(
'UIGradient',ae,{Enabled=false})l.bindings[af]={Gradient={o,p}}af.Color=
ColorSequence.new(m(o),m(p))local ag=t(ae,2,2,14,14,r)ag.Name='Knob'ag:
FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(1,0)if ac==''then l.
quiet(ab)end end if ab.Text~=ac then ab.Text=ac end if ae:GetAttribute('On')==ad
then return end ae:SetAttribute('On',ad)ae:FindFirstChildOfClass('UIGradient').
Enabled=ad l.bind(ae,'BackgroundColor3',ad and'FFFFFF'or'SWITCH')l.bind(ae.Knob,
'BackgroundColor3',ad and'0D1D30'or r)game:GetService('TweenService'):Create(ae.
Knob,TweenInfo.new(0.15,Enum.EasingStyle.Quad),{Position=n(ad and 16 or 2,2)}):
Play()end function l.closeSelect()if l.menu then l.menu:Destroy()l.menu=nil end
end function l.select(ab,ac,ad)ab.TextXAlignment=Enum.TextXAlignment.Left j(
'UIPadding',ab,{PaddingLeft=UDim.new(0,11)})local ae=l.chevron(ab,0,0)ae.
AnchorPoint=Vector2.new(1,0.5)ae.Position=UDim2.new(1,-11,0.5,0)ab.Activated:
Connect(function()l.closeSelect()local af=j('TextButton',l.root,{Size=UDim2.
fromScale(1,1),BackgroundTransparency=1,Text='',AutoButtonColor=false,ZIndex=30}
)l.menu=af af.Activated:Connect(l.closeSelect)local ag=l.root.AbsoluteSize.X/812
local ah=(ab.AbsolutePosition-l.root.AbsolutePosition)/ag local ai,aj=ab.
AbsoluteSize.X/ag,ac()local ak=math.min(#aj*30+8,250)local al=ah.Y+ab.
AbsoluteSize.Y/ag+4 if al+ak>606 then al=math.max(8,ah.Y-ak-4)end local am=t(af,
ah.X,al,ai,ak,'10172B')j('UIStroke',am,{Color=m(q),Transparency=0.85})local an=
j('ScrollingFrame',am,{Position=n(4,4),Size=n(ai-8,ak-8),BackgroundTransparency=
1,BorderSizePixel=0,ScrollBarThickness=2,ScrollBarImageColor3=m(r),CanvasSize=n(
0,#aj*30)})for ao,ap in aj do local aq=x(an,0,(ao-1)*30,ai-10,ap[1],function()l.
closeSelect()ad(ap[2])end)l.quiet(aq)aq.TextSize=12 aq.TextXAlignment=Enum.
TextXAlignment.Left j('UIPadding',aq,{PaddingLeft=UDim.new(0,8)})if ap[1]==ab.
Text then l.bind(aq,'TextColor3',o)end aq.MouseEnter:Connect(function()aq.
BackgroundTransparency=0.3 end)aq.MouseLeave:Connect(function()aq.
BackgroundTransparency=1 end)end end)end function l.float(ab,ac,ad,ae,af)local
ag,ah,ai,aj local function ak(al,am)local an=s.AbsoluteSize ab.Position=n(math.
clamp(al,8,math.max(8,an.X-ab.Size.X.Offset-8)),math.clamp(am,0,math.max(0,an.Y-
ab.Size.Y.Offset)))end local al=k[ac]or{ad,ae}ak(al[1],al[2])_(s:
GetPropertyChangedSignal('AbsoluteSize'),function()local am=k[ac]or{ad,ae}ak(am[
1],am[2])end)ab.InputBegan:Connect(function(am)if am.UserInputType==Enum.
UserInputType.MouseButton1 or am.UserInputType==Enum.UserInputType.Touch then ag
,ah,ai,aj=am,am.Position,ab.Position,false end end)_(h.InputChanged,function(am)
if ag and(am==ag or ag.UserInputType==Enum.UserInputType.MouseButton1 and am.
UserInputType==Enum.UserInputType.MouseMovement)then local an=am.Position-ah if
an.Magnitude>5 then aj=true end if aj then ak(ai.X.Offset+an.X,ai.Y.Offset+an.Y)
k[ac]={ab.Position.X.Offset,ab.Position.Y.Offset}end end end)_(h.InputEnded,
function(am)if am~=ag then return end ag=nil if af and not aj then af()end end)
end local ab={'','K','M','B','T','Qa','Qi','Sx','Sp','Oc','No','Dc'}local 
function ac(ad)local ae=1 while ad>=1000 and ae<#ab do ad/=1000 ae+=1 end if ad
>=1000 then return string.format('%.2fe%d',ad/10^math.floor(math.log10(ad)),33+
math.floor(math.log10(ad)))end return(ae==1 and tostring(math.floor(ad))or
string.format('%.2f',ad)..ab[ae])end local ad=d.Shared.Configs local function ae
()local af=e:get()local ag,ah={},{}local function ai(aj,ak,al,am,an)table.
insert(ag,{group=aj,name=ak,info=al,ratio=am,category=an or ak})end local 
function aj(ak,al)local am,an=pcall(al)if not am then table.insert(ah,ak..' '..
tostring(an))ai(3,ak,'Donn\u{e9}es indisponibles')end end local function ak(al,
am)local an=table.clone(al[am]or{})al[am]=an return an end local function al(am,
an,ao,ap,aq,ar)local as=require(A[am])local function at(au)local av=1 local 
function aw(ax)if not aq or ax.id==aq then av+=(ax.mult and ax.mult.Power or 0)
end end as(au,aw,aw)return av end local au=table.clone(af)ap(au)local av=at(au)/
at(af)if av>1.000001 then ai(1,an,ao,av,ar or am)end return av end local 
function am(an,ao)table.sort(ao)if#ao==0 then ai(2,an,'Collection compl\u{e8}te'
)end for ap,aq in ao do ai(2,an,aq)end end for an,ao in A:GetChildren()do if ao:
IsA('ModuleScript')then aj(ao.Name,function()local function ap(aq)local ar=aq.
mult and aq.mult.Power if ar and ar>0 then ai(3,ao.Name..'  \u{b7}  \u{d7}'..(ar
<999 and string.format('%.2f',1+ar)or ac(1+ar)),tostring(aq.sourceName or aq.id
or ao.Name),nil,ao.Name)end end require(ao)(af,ap,ap)end)end end aj(
'Succ\u{e8}s',function()for an,ao in G do if not(af.Achievements or{})[ao.id]
then local ap=I.Directory[ao.id]local aq,ar=pcall(I.GetStatValue,I,ap,af)local
as=aq and type(ar)=='number'and type(ap.Target)=='number'and('  \u{b7}  '..ac(ar
)..' / '..ac(ap.Target))or''local at=string.lower(ao.id..' '..(ap.Category or'')
..' '..(ap.Statistic or''))local au=at:find('raid')and'Succ\u{e8}s de raid'or at
:find('dungeon')and'Succ\u{e8}s de donjon'or'Autres succ\u{e8}s'al(
'Achievements',ao.title,'Succ\u{e8}s +'..ao.value..' %'..as,function(av)ak(av,
'Achievements')[ao.id]=os.time()end,nil,au)end end end)aj('Champions',function()
local an=require(ad.Player.ChampionsConfig)local ao=af.Inventory.Champions or{}
local ap=af.Equipped.Champions or{}local aq,ar={},{}local as,at=nil,-1 for au,av
in ao do aq[av.Id]=true if ap[au]then local aw=table.clone(af)ak(ak(aw,
'Equipped'),'Champions')[au]=nil local ax=E(B,aw)if ax>at then at,as=ax,au end
if(av.Level or 1)<an.MAX_LEVEL then al('Champions',D[av.Id].Name..
' \u{2192} niv. '..an.MAX_LEVEL,'\u{c9}quip\u{e9} \u{b7} niveau '..(av.Level or
1),function(ay)ak(ak(ak(ay,'Inventory'),'Champions'),au).Level=an.MAX_LEVEL end)
end end end local function au(av,aw,ax)local ay=ak(ak(av,'Equipped'),'Champions'
)if as then ay[as]=nil end if not ax then ax='PulseAudit'ak(ak(av,'Inventory'),
'Champions')[ax]={Id=aw,Level=an.MAX_LEVEL,Exp=0}end ay[ax]=true end local av={}
for aw,ax in ao do if not ap[aw]and not av[ax.Id..':'..tostring(ax.Level)]then
av[ax.Id..':'..tostring(ax.Level)]=true al('Champions','\u{c9}quiper '..D[ax.Id]
.Name,'D\u{e9}j\u{e0} poss\u{e9}d\u{e9} \u{b7} niv. '..(ax.Level or 1),function(
ay)au(ay,ax.Id,aw)end)end end for aw,ax in D do if not aq[aw]then local ay=''for
az,aA in require(ad.Champions).Zones do if aA[aw]then ay=az break end end table.
insert(ar,ax.Name..' \u{b7} '..ay)al('Champions',ax.Name..' \u{b7} niv. '..an.
MAX_LEVEL,ay..' \u{b7} '..(as and'remplace le plus faible'or
'\u{e0} \u{e9}quiper'),function(az)au(az,aw)end)end end am(
'Persos hors inventaire',ar)end)local an={CurseGacha='Curse',ChristmasGacha=
'SantasCrew',LineageGacha='Lineage',DoujutsuGacha='Doujutsu'}for ao,ap in
require(ad.GachaConfig).Directory do aj(ao,function()local aq=(af.GachaOwned or{
})[ao]or{}local ar={}for as,at in ap.Items do if not aq[as]then table.insert(ar,
at.Name..' \u{b7} '..tostring(ap.RequireZone or''))end if an[ao]then local au=((
(af.GachaUpgrades or{})[ao]or{})[as]or{}).Level or 1 local av=ap.Progression and
#ap.Progression.Requirements+1 or 1 local function aw(ax)al('Gacha',at.Name..
' \u{b7} niv. '..ax,ap.DisplayName..' \u{b7} '..(not aq[as]and'\u{e0} obtenir'or
ax>au and'\u{e0} am\u{e9}liorer'or'\u{e0} \u{e9}quiper'),function(ay)ak(ay,
'Equipped')[an[ao] ]=as ak(ak(ay,'GachaOwned'),ao)[as]=true ak(ak(ay,
'GachaUpgrades'),ao)[as]={Level=ax,Progress=0}end,'Gacha/'..ao)end if aq[as]and
af.Equipped[an[ao] ]~=as then aw(au)end if not aq[as]or au<av then aw(av)end
elseif ao=='SwordGacha'and af.Swords then local au=0 for av,aw in af.Swords.List
or{}do if aw.Id==as then au=math.max(au,aw.Stars or 0)end end for av,aw in{
'Right','Left'}do if aw=='Right'or af.Swords.Left then al('Swords',at.Name..
' \u{b7} '..au..' \u{2605}','\u{c9}p\u{e9}e \u{b7} '..(aw=='Right'and'droite'or
'gauche'),function(ax)local ay=ak(ax,'Swords')ak(ay,'List').PulseAudit={Id=as,
Stars=au}ay[aw]='PulseAudit'ak(ax,'Equipped')[aw=='Right'and'Sword'or'SwordLeft'
]=as end)end end end end am('Gacha \u{b7} '..ap.DisplayName,ar)end)end aj(
'Progression',function()local ao=require(ad.Player.UpgradesConfig).Upgrades.
Power local ap=af.Upgrades.Power or 0 if ap<#ao.Costs then al('Upgrades',
'Power \u{b7} niv. '..(ap+1),'Donjon \u{b7} co\u{fb}t '..ac(ao.Costs[ap+1]),
function(aq)ak(aq,'Upgrades').Power=ap+1 end)end if af.Rankup.Level<g.MAX_LEVEL
then al('Rankup','Rang '..(af.Rankup.Level+1),'Apr\u{e8}s le prochain rebirth',
function(aq)ak(aq,'Rankup').Level+=1 end)end for aq,ar in require(ad.
ProgressionsConfig).List do local as=af.Progressions.Levels[aq]or 0 if as<ar.
MaxLevel then al('Progressions',ar.DisplayName,'Niv. '..as..' \u{2192} '..(as+1)
,function(at)ak(ak(at,'Progressions'),'Levels')[aq]=as+1 end)end end end)aj(
'Missions secr\u{e8}tes',function()for ao,ap in require(ad.Quests).Directory do
if ap.SecretPowerPercent and not af.Missions.Finished[ao..'_1']then al(
'SecretMissions','Secret \u{b7} '..ap.ZoneRestriction,'Mission +'..ap.
SecretPowerPercent..' %',function(aq)ak(ak(aq,'Missions'),'Finished')[ao..'_1']=
os.time()end)end end end)aj('Niveau',function()local ao=require(ad.Player.
LevelConfig)local ap=ao.GetAvailablePoints(af.LevelUp)if ap>0 or af.LevelUp.
Level<ao.MAX_LEVEL then al('Level','Point en Power',ap>0 and(ap..
' points disponibles')or'Au prochain niveau',function(aq)local ar=ak(aq,
'LevelUp')if ap==0 then ar.Level+=1 end local as=ak(ar,'Points')as.Power=(as.
Power or 0)+1 end)end end)aj('Amis',function()local ao=require(ad.
FriendsBoostConfig)if(af.FriendsBoost or 0)<ao.MAX_FRIENDS then al(
'FriendsBoost','Un ami en ligne','M\u{ea}me serveur \u{b7} '..(af.FriendsBoost
or 0)..'/'..ao.MAX_FRIENDS,function(ap)ap.FriendsBoost=(af.FriendsBoost or 0)+1
end)end end)aj('Artefacts',function()local ao=require(ad.ArtifactsConfig)local
ap=af.Artifacts.Owned.PowerArtifact or 0 if ap<ao.MAX_LEVEL or not af.Artifacts.
Equipped.PowerArtifact then local aq=math.min(ap+1,ao.MAX_LEVEL)al('Artifacts',
'Power Artifact \u{b7} niv. '..aq,'Obtenir ou am\u{e9}liorer puis \u{e9}quiper',
function(ar)local as=ak(ar,'Artifacts')ak(as,'Owned').PowerArtifact=aq ak(as,
'Equipped').PowerArtifact=true end)end end)for ao,ap in{{'Titles','Titles',
'Title','Titres'},{'AurasConfig','Auras','Aura','Auras'},{'AccessoriesConfig',
'Accessories','Accessory','Accessoires'}}do aj(ap[4],function()local aq={}for ar
,as in require(ad[ap[1] ]).Directory do local at=af[ap[2] ].Owned[ar]local au=as
.DisplayName or ar if not at then table.insert(aq,au)end al(ap[3],au,ap[4]..
' \u{b7} '..(at and'poss\u{e9}d\u{e9}'or'\u{e0} obtenir'),function(av)local aw=
ak(av,ap[2])ak(aw,'Owned')[ar]=ap[2]=='Accessories'and{}or true if ap[2]==
'Titles'then ak(av,'Equipped').Title=ar else aw[as.Zone=='christmasvillage'and
ap[2]=='Accessories'and'ChristmasEquipped'or'Equipped']=ar end end)end am(ap[4],
aq)end)end aj('Index',function()local ao=require(ad.IndexConfig)for ap,aq in ao.
Zones do local ar,as=ao.GetZoneChampionsCompletion(af,ap)local at=aq.Boosts.
Champions if ar<as and at and at.Stat=='Power'then al('Index','Index \u{b7} '..
ap,ar..'/'..as..' persos d\u{e9}couverts',function(au)local av=ak(ak(au,'Index')
,'Champions')for aw in require(ad.Champions).Zones[ap]or{}do av[aw]=true end end
)end end local ap,aq=ao.GetAvatarsCompletion(af)if ap<aq then al('Collection',
'Collection avatars',ap..'/'..aq..' hors \u{e9}v\u{e9}nements',function(ar)local
as=ak(ak(ar,'Avatars'),'Owned')for at in ao.Zones do for au in require(ad.
AvatarsConfig).GetZone(at)do as[au]=as[au]or{Level=1,Progress=0}end end end)end
end)aj('Avatars',function()local ao=require(ad.AvatarsConfig)local ap={}for aq,
ar in require(ad.Enemies).Directory do local as,at=pcall(ao.Get,aq)local au=as
and at and at.Zone if as and au and ao.Multipliers[au]and ao.Multipliers[au][ar.
Difficulty]then local av=af.Avatars.Owned[aq]local aw=ar.DisplayName or aq if
not av then table.insert(ap,aw..' \u{b7} '..au)end al('Avatar',aw..
' \u{b7} niv. '..ao.MAX_LEVEL,'Avatar \u{b7} '..(av and'poss\u{e9}d\u{e9}'or
'\u{e0} obtenir'),function(ax)local ay=ak(ax,'Avatars')ak(ay,'Owned')[aq]={Level
=ao.MAX_LEVEL,Progress=0}ay.Equipped=aq end)end end am('Avatars',ap)end)table.
sort(ag,function(ao,ap)if(ao.ratio or 0)~=(ap.ratio or 0)then return(ao.ratio or
0)>(ap.ratio or 0)end return ao.name..ao.info<ap.name..ap.info end)return ag,ah
end local af=require(ad.Gamemodes.Raid)local ag=require(d.Shared.Multipliers)
local ah=require(ad.Player.AutoAttackConfig)local ai=require(ad.Player.
AbilitiesConfig)local aj=af.WAVE_COUNT local ak=require(ad.Player.LevelConfig)
local al=require(d.Client.UI.PotionsHud)local am={}local an={}for ao,ap in
require(ad.Items).Directory do if ap.Stat and ap.Duration and ap.Tier and ao:
match('^Potion')then table.insert(am,ap)end if ap.Stat=='Damage'or ap.Stat==
'Divine'then if ap.Duration and ap.Tier then table.insert(an,ap)end end end
table.sort(am,function(ao,ap)return ao._id<ap._id end)local function ao()local
ap=table.clone(e:get())local aq,ar,as={},{},{}for at,au in am do local av=au._id
local aw=al:GetRemaining(av)or 0 if aw>0 then aq[av]=aw as[av]=al:IsWaiting(av)
ar[av]=al:IsPaused(av)or as[av]or nil end end ap.Potions={Active=aq,Paused=ar}
return ap,as end local function ap(aq)local ar=math.ceil(aq)if ar>=3600 then
return string.format('%02dh %02dm',ar//3600,ar//60%60)end return string.format(
'%02dm %02ds',ar//60,ar%60)end table.sort(an,function(aq,ar)return aq._id<ar._id
end)local function aq(ar,as)local at=table.clone(ar[as]or{})ar[as]=at return at
end local function ar(as,at,au,av)local aw=table.clone(as)aw.zone=av or'Raid'
local ax=at==4 local ay=at>=3 if at>=2 then local az=aq(aw,'LevelUp')local aA=ak
.GetSpentPoints(az)+ak.GetAvailablePoints(az)if ax then az.Level=ak.MAX_LEVEL aA
=az.Level-1 end az.Points={Damage=aA}end if ax then aq(aw,'Gamepasses')[
'2xDamage']=true aw.Gamepasses.AutoAttack=true aq(aw,'AutoAttack').Interval=ah.
MAX_INTERVAL_LEVEL aq(aw,'Upgrades').Damage=#require(ad.Player.UpgradesConfig).
Upgrades.Damage.Costs local az=aq(aq(aw,'Progressions'),'Levels')for aA,aB in
require(ad.ProgressionsConfig).List do az[aA]=aB.MaxLevel end local aA=aq(aw,
'Guild')aA.Level=#require(ad.GuildConfig).Levels aq(aA,'Boosts').Attack=os.time(
)+3600 local aB=aq(aw,'Achievements')for aC,aD in I.Directory do for aE,aF in aD
.Boosts or{}do if aF.Stat=='Damage'or aF.Stat=='Attack'then aB[aC]=os.time()end
end end local aC=aq(aq(aw,'Index'),'Champions')for aD in D do aC[aD]=true end
local aD=aq(aq(aw,'Avatars'),'Owned')for aE in require(ad.IndexConfig).Zones do
for aF in require(ad.AvatarsConfig).GetZone(aE)do aD[aF]={Level=1,Progress=0}end
end end if ay then local az=aq(aw,'Artifacts')local aA=aq(az,'Owned')if ax then
aA.DamageArtifact=require(ad.ArtifactsConfig).MAX_LEVEL end if(aA.DamageArtifact
or 0)>0 then az.Equipped={DamageArtifact=true}end local aB=aq(aq(aw,'Titles'),
'Owned')local aC=aq(aw,'Equipped')local aD=0 for aE,aF in require(ad.Titles).
Directory do if aB[aE]or ax then for aG,aH in aF.Boosts or{}do if(aH.Stat==
'Attack'or aH.Stat=='Damage')and aH.Amount>aD then aD=aH.Amount aB[aE]=true aC.
Title=aE end end end end local aE=aq(aw,'Accessories')local aF=aq(aE,'Owned')
local aG={}for aH,aI in require(ad.AccessoriesConfig).Directory do local aJ=aI.
Zone=='christmasvillage'and'ChristmasEquipped'or'Equipped'local aK=aI.Boosts.
Damage or 0 if(ax or aF[aH])and aK>(aG[aJ]or 0)then aG[aJ]=aK aF[aH]=aF[aH]or{}
aE[aJ]=aH end end local aH=aq(aw,'Abilities')local aI=aq(aH,'Owned')local aJ={}
local aK=ax and ai.MAX_SLOTS or math.max(ai.GetSlotCount(as),#as.Abilities.
Equipped)for aL,aM in ai.Abilities do if ax then aI[aL]={Level=ai.MAX_LEVEL,
Kills=0}end if aI[aL]then local aN=ai.GetStats(aM,aI[aL].Level)table.insert(aJ,{
id=aL,score=aN.Damage/aN.Cooldown})end end table.sort(aJ,function(aL,aM)return
aL.score>aM.score or(aL.score==aM.score and aL.id<aM.id)end)aH.Equipped={}for aL
=1,math.min(aK,#aJ)do aH.Equipped[aL]=aJ[aL].id end end local az=aq(aw,'Potions'
)local aA=aq(az,'Active')local aB=aq(az,'Paused')local aC,aD=nil,0 for aE,aF in
an do local aG=aF._id local aH=(aA[aG]or 0)>0 or(as.Inventory.Items[aG]or 0)>0
if(ax or aH)and aF.Tier>aD then aD=aF.Tier aC=aG end if ay or au then aA[aG]=nil
aB[aG]=nil end end if ay or au then local aE=au or aC if aE and aE~='none'then
aA[aE]=3600 end end return aw end local function as(at,au,av,aw)local ax=ar(at,
au,av,aw)local ay={}local az=ag:GetEntity(ay,ax)local aA,aB=pcall(function()
local aA=ag:GetDamage(az,1)local aB=ah.GetInterval(ax.AutoAttack.Interval)local
aC=(au==4 or ax.Settings.autoAttack)and aA*ah.DAMAGE/aB or 0 local aD,aE=0,{}
local aF={}for aG,aH in ax.Abilities.Equipped do local aI=ai.Abilities[aH]local
aJ=ax.Abilities.Owned[aH]if aI and aJ then local aK=ai.GetStats(aI,aJ.Level)
local aL=ag:GetDamage(az,aK.Damage)*az:GetCachedAttrs().AbilityDamage/100 aD+=aL
/aK.Cooldown local aM=aI.HitMarkers and tonumber(aI.HitMarkers[1])or aI.Release
or 0 table.insert(aF,{name=aI.DisplayName or aH,hit=aL,cd=aK.Cooldown,delay=aM,
level=aJ.Level})table.insert(aE,aI.DisplayName or aH)end end local aG={}for aH,
aI in an do if(ax.Potions.Active[aI._id]or 0)>0 and not ax.Potions.Paused[aI._id
]then table.insert(aG,aI.Stat..' '..aI.Tier)end end return{casts=aF,interval=aB,
hit=aA,dps=aC+aD,auto=aC,ability=aD,skills=table.concat(aE,', '),points=ax.
LevelUp.Points.Damage or 0,pot=#aG>0 and table.concat(aG,' + ')or'Aucune',
artifact=ax.Artifacts.Equipped.DamageArtifact and ax.Artifacts.Owned.
DamageArtifact or 0,title=ax.Equipped.Title or'\u{2014}',accessory=ax.
Accessories.Equipped or'\u{2014}',upgrade=ax.Upgrades.Damage or 0}end)ag:
ReleaseEntity(ay)if not aA then error(aB)end return aB end local at,au=1,1 local
av,aw={},-10 local function ax(ay,az)local aA=e:get('zone')if aA~='Raid'and aA~=
'ChristmasRaid'or not az then table.clear(av)return end if av[1]and az<av[#av][2
]then table.clear(av)end table.insert(av,{ay,az})while#av>1 and av[2][1]<=ay-10
do table.remove(av,1)end end local ay={}local function az(aA,aB,aC)return l.
bind(j('UIStroke',aA,{Color=m(aB),Transparency=aC or 0.6,ApplyStrokeMode=Enum.
ApplyStrokeMode.Border}),'Color',aB)end local function aA(aB,aC,aD,aE)aB.
BackgroundColor3=m('FFFFFF')l.bindings[aB]=nil local aF=j('UIGradient',aB,{Color
=ColorSequence.new(m(aC),m(aD)),Rotation=aE or 35})l.bindings[aF]={Gradient={aC,
aD}}return aF end local function aB(aC,aD,aE,aF,aG,aH,aI)local aJ=t(aC,0,0,math.
sqrt((aF-aD)^2+(aG-aE)^2)+1,aI or 2,aH)aJ.AnchorPoint=Vector2.new(0.5,0.5)aJ.
Position=n((aD+aF)/2,(aE+aG)/2)aJ.Rotation=math.deg(math.atan2(aG-aE,aF-aD))
return aJ end function l.landscape(aC)local aD=t(aC,0,0,478,116,'171D33')aA(aD,
'352954','352954',7)local aE=j('Frame',aD,{Position=n(215,0),Size=n(260,116),
BackgroundTransparency=1,ClipsDescendants=true})l.art=aE l.graph={}for aF=1,87
do local aG=j('Frame',aE,{Position=n((aF-1)*3,114),Size=n(3,3),BorderSizePixel=0
})l.bind(aG,'BackgroundColor3',o)j('UIGradient',aG,{Rotation=90,Transparency=
NumberSequence.new(0.3,1)})local aH=aF>1 and aB(aE,0,0,1,1,o,7)or nil if aH then
aH.BackgroundTransparency=0.86 end l.graph[aF]={col=aG,glow=aH,seg=aF>1 and aB(
aE,0,0,1,1,o,2.2)or nil}end l.graphHalo=t(aE,0,0,18,18,o)l.graphHalo.
BackgroundTransparency=0.75 l.graphHalo:FindFirstChildOfClass('UICorner').
CornerRadius=UDim.new(1,0)l.graphDot=t(aE,0,0,8,8,q)l.graphDot:
FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(1,0)l.graphLabel=w(aE,4,
97,250,17,'',q,12)l.graphLabel.TextXAlignment=Enum.TextXAlignment.Right l.
graphLabel.ZIndex=3 local aF=j('Frame',aE,{Size=n(116,116),BorderSizePixel=0})l.
bind(aF,'BackgroundColor3','352954')j('UIGradient',aF,{Transparency=
NumberSequence.new(0,1)})az(aD,p,0.72)return aD end local function aC(aD,aE,aF,
aG,aH,aI)local aJ,aK=aI and aH or p,aI and aH or o local aL=j('Frame',aD,{Name=
'Icon',Position=n(aE,aF),Size=n(20,20),BackgroundTransparency=1})local function 
aM(aN,aO)for aP=1,#aO-2,2 do aB(aL,aO[aP],aO[aP+1],aO[aP+2],aO[aP+3],aN,1.5)end
end local function aN(aO,aP,aQ,aR,aS,aT)local aU=t(aL,aO,aP,aQ,aR,aT)aU.
BackgroundTransparency=0.91 aU:FindFirstChildOfClass('UICorner').CornerRadius=
UDim.new(0,aS)az(aU,aT,0).Thickness=1.4 end if aG==0 then aM(aH,{0,10,5,10,8,2,
12,17,15,8,20,8})elseif aG==1 then aN(2,3,16,14,4,aH)aM(aJ,{4,11,7,11,9,7,12,13,
14,9,16,9})elseif aG==2 then for aO,aP in{6,14,8}do local aQ=4+(aO-1)*6 aM(aH,{2
,aQ,aP-2,aQ})aM(aH,{aP+2,aQ,18,aQ})t(aL,aP-2.5,aQ-2.5,5,5,aO==2 and aJ or aH)end
elseif aG==3 then for aO,aP in{7,15,11}do t(aL,2+(aO-1)*6,18-aP,4,aP,aO==2 and
aH or aJ)end elseif aG==4 then aM(aH,{10,1,18,4,17,11,15,15,10,19,5,15,3,11,2,4,
10,1})local aO=t(aL,7.5,6.5,5,7,aJ)aO.Rotation=45 aO:FindFirstChildOfClass(
'UICorner').CornerRadius=UDim.new(0,1)elseif aG==5 then aN(3,6,14,12,6,aH)aM(aH,
{7,5,7,2,13,2,13,5})aM(aH,{6,2,14,2})t(aL,5,12,10,4,aJ)t(aL,7,9,2,2,q)elseif aG
==7 then aM(aH,{4,16,16,4})aM(aJ,{3,11,9,17})aM(aJ,{3,17,5,15})elseif aG==8 then
aN(2,2,16,16,8,aH)aM(aJ,{2,10,18,10})aN(6,2,8,16,8,aJ)elseif aG==9 then aN(1,5,
18,11,5,aH)aM(aJ,{4,10,8,10})aM(aJ,{6,8,6,12})t(aL,12,8,2,2,aJ)t(aL,15,11,2,2,aJ
)elseif aG==10 then aN(1,3,18,14,3,aH)aM(aJ,{5,7,8,10,5,13})aM(aH,{10,13,15,13})
elseif aG==11 then aM(aH,{11,2,5,11,9,11,8,18,15,8,11,8,11,2})elseif aG==12 then
aM(aH,{10,1,12,8,19,10,12,12,10,19,8,12,1,10,8,8,10,1})elseif aG==13 then aN(3,2
,14,16,2,aH)aM(aJ,{5,6,15,6})aM(aJ,{5,10,15,10})aM(aJ,{5,14,12,14})elseif aG==14
then aN(4,8,12,10,5,aH)aM(aH,{8,8,8,2,12,2,12,8})aM(aJ,{6,13,14,13})elseif aG==
16 then for aO=0,1 do t(aL,4+aO*8,3,4,4,aO==0 and aH or aJ)aN(2+aO*8,9,7,8,3,aO
==0 and aH or aJ)end elseif aG==17 then aN(5,3,10,12,5,aH)aM(aH,{3,15,17,15})t(
aL,9,16,3,2,aJ)elseif aG==18 then aN(2,2,16,16,8,aH)aM(aJ,{13,7,9,6,7,10,9,14,13
,13})elseif aG==19 then for aO=0,2 do aN(2,2+aO*6,16,4,2,aO==1 and aJ or aH)end
elseif aG==20 then aN(2,2,16,16,8,aH)aN(6,6,8,8,4,aJ)elseif aG==15 then aM(aH,{3
,17,8,11,12,14,18,4})aM(aJ,{12,4,18,4,18,10})else aN(4,4,12,12,6,aH)t(aL,8,8,4,4
,aK)for aO=0,7 do local aP=aO*math.pi/4 aB(aL,10+7*math.cos(aP),10+7*math.sin(aP
),10+9*math.cos(aP),10+9*math.sin(aP),aH,2.6)end end end do local aD,aE=pcall(
function()local aD='SGHub-logo-4.png'if not isfile(aD)then writefile(aD,(
base64decode or crypt.base64decode)(
[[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]]
))end return getcustomasset(aD)end)local aF={}function l.logo(aG)if not aD or
not aE then return end local aH=j('Frame',aG,{Name='Logo',Size=UDim2.fromScale(1
,1),BorderSizePixel=0,ZIndex=3})j('UICorner',aH,{CornerRadius=UDim.new(1,0)})
local aI={disc=aH}for aJ,aK in{'glow','depth','face','rim'}do aI[aK]=j(
'ImageLabel',aH,{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Image=aE,
ImageRectOffset=Vector2.new((aJ-1)*128,0),ImageRectSize=Vector2.new(128,128),
ZIndex=aJ})end aI.rim.ImageTransparency=0.25 aI.faceTint=j('UIGradient',aI.face,
{Rotation=83})aI.depthTint=j('UIGradient',aI.depth,{Rotation=83})table.insert(aF
,aI)end function l.tintLogos()local aG,aH,aI,aJ=m(o),m(p),Color3.new(),Color3.
new(1,1,1)local function aK(aL,aM)return ColorSequence.new({
ColorSequenceKeypoint.new(0,aL),ColorSequenceKeypoint.new(0.36,aL),
ColorSequenceKeypoint.new(0.62,aM),ColorSequenceKeypoint.new(1,aM)})end for aL,
aM in aF do aM.disc.BackgroundColor3=m('0C1020'):Lerp(aH,0.14)aM.glow.
ImageColor3=aH aM.faceTint.Color=aK(aH,aG)aM.depthTint.Color=aK(aH:Lerp(aI,0.55)
,aG:Lerp(aI,0.5))aM.rim.ImageColor3=aG:Lerp(aJ,0.65)end end end local aD=w(u,0,0
,666,69,'',q,17)aD.Active=true local aE=t(aD,17,15,40,40,o)aA(aE,'78FBD2',
'41BCFA',55)aC(aE,10,10,0,'0D1D30')l.logo(aE)local aF=w(aD,68,10,125,30,'SGHub',
q,19)aE:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(1,0)local aG=w(
aD,69,37,110,16,'Anime Power 2',r,11)local aH=t(aD,421,9,226,51,'171E31')local
aI=t(aH,7,5,41,41,'344163','ImageLabel')aI:FindFirstChildOfClass('UICorner').
CornerRadius=UDim.new(1,0)az(aI,o,0.32)local aJ=w(aI,0,0,41,41,'?',q,20)aJ.
TextXAlignment=Enum.TextXAlignment.Center local aK=w(aH,58,4,158,24,'',q,14)
local aL=w(aH,58,26,158,19,'',o,11)local aM=''az(aH,'405076',0.65)aA(aH,'1C273F'
,'171D33',25)local function aN()aK.Text=k.anon and'Joueur priv\u{e9}'or'@'..b.
Name aL.Text=k.anon and'Mode anonyme'or'Connect\u{e9}'aI.Image=k.anon and''or aM
aJ.Visible=k.anon or aM==''aJ.Text=k.anon and'?'or b.Name:sub(1,1):upper()end
aN()task.spawn(function()for aO=1,3 do local aP,aQ,aR=pcall(a.
GetUserThumbnailAsync,a,b.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.
Size150x150)if not s.Parent then return end if aP and aR then aM=aQ aN()break
end task.wait(1)end end)local aO=j('Frame',u,{Position=n(0,70),Size=n(666,487),
BackgroundTransparency=1})local aP=t(aO,12,5,142,459,'13192B')az(aP,'354261',
0.63)w(aP,14,10,120,23,'ESPACE DE JEU',r,11)local aQ=t(u,13,70,354,62,'182338')
aQ.Visible=false aA(aQ,'153D42','352954',5)az(aQ,o,0.65)local aR={}for aS,aT in{
'POWER','POWER / H','DPS'}do local aU=13+(aS-1)*115 local aV=w(aQ,aU,7,107,17,aT
,r,11)if aS==2 then l.miniRate=aV end aR[aS]=w(aQ,aU,24,106,32,'\u{2014}',aS==2
and o or q,18)end local aS,aT local function aU(aV)aO.Visible=not aV aQ.Visible=
aV u.Size=aV and n(380,145)or n(666,554)aD.Size=n(aV and 285 or 666,69)aH.
Visible=not aV aS.Parent=aV and u or aP aT.Parent=aV and u or aP aS.Position=aV
and n(289,20)or n(8,350)aT.Position=aV and n(331,20)or n(75,350)aS.Size=n(aV and
36 or 60,30)aT.Size=n(aV and 36 or 60,30)aS.Text=aV and'+'or'Mini'aT.Text=aV and
'\u{d7}'or'Cacher'if l.layout then l.layout()end end local function aV()local aW
=s.AbsoluteSize local aX,aY,aZ=u.Position,u.AbsoluteSize.X,u.AbsoluteSize.Y if
aX.X.Offset+aY<60 or aX.X.Offset>aW.X-60 or aX.Y.Offset+aZ<60 or aX.Y.Offset>aW.
Y-60 then u.Position=n(math.clamp(aX.X.Offset,0,math.max(0,aW.X-aY)),math.clamp(
aX.Y.Offset,0,math.max(0,aW.Y-aZ)))end end local aW=false local function aX()u.
Visible=not u.Visible if u.Visible then aV()end aW=false end do local aY=t(s,0,0
,44,44,o)aY.Name='Orb'aY.Active=true aY:FindFirstChildOfClass('UICorner').
CornerRadius=UDim.new(1,0)aA(aY,o,p,45)az(aY,q,0.35).Thickness=2 aC(aY,12,12,0,
'0D1D30',true)l.logo(aY)l.float(aY,'orb',12,8,aX)local aZ=t(s,0,0,232,96,
'0C1020')aZ.Name='Hud'aZ.Active=true aZ:FindFirstChildOfClass('UICorner').
CornerRadius=UDim.new(0,14)aA(aZ,'070B16','0C1020',60)aZ.BackgroundTransparency=
0.08 l.bindings[j('UIGradient',az(aZ,'FFFFFF',0.35),{Color=ColorSequence.new(m(o
),m(p)),Rotation=30})]={Gradient={o,p}}local a_={title=w(aZ,14,9,120,16,
'Power / h',r,11),rate=w(aZ,14,24,134,28,'\u{2014}',o,22),dps=w(aZ,140,26,78,24,
'0',q,16),gain=w(aZ,14,74,130,16,'',q,11),time=w(aZ,140,74,78,16,'',r,11)}local
a0=w(aZ,140,9,78,16,'DPS',r,11)for a1,a2 in{a_.dps,a_.time,a0}do a2.
TextXAlignment=Enum.TextXAlignment.Right end a_.levels={}local a1,a2={},nil for
a3=1,42 do local a4=j('Frame',aZ,{Size=n(5,1),BorderSizePixel=0})l.bind(a4,
'BackgroundColor3',o)j('UIGradient',a4,{Rotation=90,Transparency=NumberSequence.
new(0.62,1)})a1[a3]={col=a4,seg=a3>1 and aB(aZ,0,0,1,1,o,1.6)or nil}end function
a_.point(a3,a4)local a5,a6=14+(a3-1)*4.95,71-17*math.clamp(a4,0,1)local a7=a1[a3
]a7.col.Position=n(a5,a6)a7.col.Size=n(a3<42 and 5 or 1,72-a6)if a7.seg then a7.
seg.Position=n(a5-2.5,(a6+a2)/2)a7.seg.Size=n(math.sqrt(4.95^2+(a6-a2)^2)+0.8,
1.6)a7.seg.Rotation=math.deg(math.atan2(a6-a2,4.95))end a2=a6 end a_.dpsTitle=a0
l.hud=a_ l.float(aZ,'chip',66,8)l.chip=aZ end aS=x(u,574,20,36,'\u{2212}',
function()aU(aO.Visible)end)aT=x(u,616,20,36,'\u{d7}',aX)aU(false)local aY=w(aP,
13,421,120,24,'',o,12)w(aP,13,399,123,22,'Afficher / masquer',r,11)local 
function aZ()return k.key==Enum.KeyCode.RightShift and'Maj droite'or k.key==Enum
.KeyCode.LeftShift and'Maj gauche'or k.key.Name end aY.Text=aZ()_(h.InputBegan,
function(a_,a0)if a_.UserInputType~=Enum.UserInputType.Keyboard or h:
GetFocusedTextBox()then return end if aW then aW=false if a_.KeyCode~=Enum.
KeyCode.Escape and a_.KeyCode~=Enum.KeyCode.Unknown then k.key=a_.KeyCode aY.
Text=aZ()end elseif not a0 and a_.KeyCode==k.key then aX()end end)local a_,a0 aD
.InputBegan:Connect(function(a1)if a1.UserInputType==Enum.UserInputType.
MouseButton1 or a1.UserInputType==Enum.UserInputType.Touch then a_=a1 a0=u.
AbsolutePosition-Vector2.new(a1.Position.X,a1.Position.Y)end end)_(h.InputEnded,
function(a1)if a1==a_ then a_=nil end end)_(h.InputChanged,function(a1)if a_ and
(a1==a_ or(a_.UserInputType==Enum.UserInputType.MouseButton1 and a1.
UserInputType==Enum.UserInputType.MouseMovement))then u.Position=n(a0.X+a1.
Position.X,a0.Y+a1.Position.Y)end end)local a1,a2={},{}local a3=1 local function 
a4(a5,a6,a7,a8,a9,ba,bb,bc)local bd=w(a5,a6,a7,a8,a9,ba,bb,bc)bd.TextXAlignment=
Enum.TextXAlignment.Right return bd end local function a5(a6,a7)a7=a7==true l.
bind(a6,'BackgroundColor3',a7 and'20414B'or'212B40')l.bind(a6,'TextColor3',a7
and o or'D3DBEC')if a6:GetAttribute('On')==a7 then return end a6:SetAttribute(
'On',a7)l.bind(a6.Line,'Color',a7 and o or q)a6.Line.Transparency=a7 and 0.45 or
0.88 end local function a6(a7,a8,a9)return j('ScrollingFrame',a7,{Position=n(0,
a8),Size=n(478,a9),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness
=4,ScrollBarImageColor3=m('7586AB'),CanvasSize=n(0,0)})end local function a7(a8,
a9,ba,bb,bc,bd)local be=t(a8,a9,ba,bb,83,'1A2336')aA(be,bd==o and'153D42'or
'352954','171D33',25)az(be,bd,0.72)for bf=0,3 do local bg=aB(be,bb-55+bf*10,74,
bb-27+bf*10,10,bd,3)bg.BackgroundTransparency=0.88 end t(be,13,16,6,6,bd)w(be,26
,8,bb-33,22,bc,r,13)return w(be,13,31,bb-22,43,'\u{2014}',bd,25)end local 
function a8(a9,ba,bb)return w(a9,0,29,478,23,bb,r,12)end local function a9(ba,bb
,bc)w(ba,14,bb,275,34,bc,r,14)return a4(ba,280,bb,180,34,'\u{2014}',q,15)end
local ba=true local bb=j('Frame',aO,{Name='PowerCalculator',Position=n(173,9),
Size=n(478,444),BackgroundTransparency=1})local bc=j('Frame',aP,{Name=
'PowerSections',Position=n(7,94),Size=n(128,192),BackgroundTransparency=1})t(bc,
5,7,2,172,'304259')local bd,be=true,1 local bf,bg local function bh()bc.Visible=
bd bg.Text=bd and'\u{2212}'or'+'bf.BackgroundColor3=m(a3<=5 and'20414B'or
'212B40')a2[6].Position=n(7,294)if l.shortcuts then l.shortcuts.Visible=not bd
end end local function bi(bj)if bj==3 then ba=true end a3=bj if bj<=5 then be=bj
bd=true else bd=false end bb.Visible=bj<=5 aW=false aw=-10 for bk,bl in a1 do bl
.Visible=bk==bj local bm=a2[bk]l.bind(bm,'BackgroundColor3',bk==bj and'1A3442'or
'13192B')l.bind(bm.Caption,'TextColor3',bk==bj and o or r)bm.Marker.Visible=bk==
bj end bh()if l.onPage then l.onPage()end end local function bj()if a3==6 then
bi(be)else bd=not bd bh()end end bf=x(aP,7,36,128,'',bj)bf.Name='PowerTab'bf.
Size=n(128,51)w(bf,10,3,100,21,'Calculateur',q,14)w(bf,10,23,96,23,'POWER',o,15)
bg=w(bf,104,5,22,40,'\u{2212}',o,18)for bk,bl in{'Suivi','Simuler','Bilan',
'Raid','Potions','R\u{e9}glages'}do local bm=bk<=5 a1[bk]=j('Frame',bm and bb or
aO,{Name=bl,Position=bm and n(0,0)or n(173,9),Size=n(478,444),
BackgroundTransparency=1})local bn=x(bm and bc or aP,bm and 12 or 7,bm and(bk-1)
*38 or 294,bm and 116 or 128,'',function()bi(bk)end)bn.Size=n(bm and 116 or 128,
bm and 34 or 40)aC(bn,9,bm and 7 or 10,bk,bm and o or p)local bo=w(bn,36,0,bm
and 79 or 90,bm and 34 or 40,bl,q,bm and 13 or 14)bo.Name='Caption't(bn,0,7,3,bm
and 20 or 26,o).Name='Marker'a2[bk]=bn end local bk=a1[6]local bl=j('Frame',bk,{
Size=n(478,444),BackgroundTransparency=1})local bm=j('Frame',bk,{Size=n(478,444)
,BackgroundTransparency=1,Visible=false})local bn,bo function l.switch(bp)bl.
Visible=bp bm.Visible=not bp aW=false a5(bn,bp)a5(bo,not bp)end bn=x(bk,0,1,226,
'Apparence',function()l.switch(true)end)bo=x(bk,238,1,238,
'Commandes et confidentialit\u{e9}',function()l.switch(false)end)local bp=t(bl,0
,48,478,73,'192236')aA(bp,'352954','153D42',15)local bq=w(bp,16,6,265,34,'',q,22
)w(bp,16,39,270,23,'Aper\u{e7}u en direct   /   SGHub',r,13)for br=1,23 do local
bs=math.floor(9+math.abs(math.sin(br*0.42)*32+math.cos(br*1.14)*9))t(bp,295+br*7
,60-bs,4,bs,br<13 and p or o)end local br={}function l.style()l.apply()l.
tintLogos()u.BackgroundTransparency=k.fade if l.root then l.layout()end aP.
BackgroundTransparency=k.fade*0.6 bq.Text=l.options[k.style][1]..(k.tint and
'  +'or'')for bs,bt in br do bt.Mark.Visible=bs==k.style bt.TextColor3=m(bs==k.
style and q or r)end l.switch(bl.Visible)bh()end for bs,bt in l.options do local
bu=x(bl,((bs-1)%4)*121,135+math.floor((bs-1)/4)*47,115,bt[1],function()k.style=
bs k.tint=nil l.hex:SetAttribute('Editing',false)l.style()end)bu.Size=n(115,39)
bu.Text='   '..bt[1]local bv=j('Frame',bu,{Position=n(12,11),Size=n(17,17),
BorderSizePixel=0,BackgroundColor3=Color3.fromHex(bt[2])})j('UICorner',bv,{
CornerRadius=UDim.new(1,0)})local bw=w(bu,96,5,18,28,'\u{2713}',o,15)bw.Name=
'Mark'br[bs]=bu end w(bl,0,231,300,26,'Couleur d\u{2019}accent',q,15)local bs=t(
bl,260,261,116,32,'29334B','TextBox')l.hex=bs bs.Font=Enum.Font.Code bs.TextSize
=15 bs.TextColor3=m(q)bs.ClearTextOnFocus=false local bt=w(bl,0,298,478,24,
'Choisis une pastille ou saisis un code hexad\u{e9}cimal.',r,12)local function 
bu(bv)local bw=bv:gsub('#',''):gsub('%s',''):upper()if#bw~=6 or not bw:match(
'^%x+$')then bt.Text='Format attendu  #FF9955'return end local bx=Color3.
fromHex(bw)if bx.R*0.3+bx.G*0.58+bx.B*0.12<0.47 then bx=bx:Lerp(Color3.new(1,1,1
),0.43)bt.Text='Teinte \u{e9}claircie pour garder les boutons lisibles.'else bt.
Text='Couleur appliqu\u{e9}e \u{e0} SGHub et au mini HUD.'end bs:SetAttribute(
'Editing',false)k.tint=bx:ToHex()bs.Text='#'..k.tint l.style()end for bv,bw in{
'FF9E61','FC759E','CA99FF','77B9FF','56E9CC','E0F36B'}do local bx=x(bl,(bv-1)*41
,261,33,'',function()bu(bw)end)l.bindings[bx]=nil bx.BackgroundColor3=Color3.
fromHex(bw)end x(bl,383,262,93,'Appliquer',function()bu(bs.Text)end)bs.FocusLost
:Connect(function(bv)if bv then bu(bs.Text)end end)w(bl,0,330,210,29,
'Transparence du fond',q,14)local bv={}for bw,bx in{0,15,30,45}do bv[bw]=x(bl,
201+(bw-1)*70,330,65,bx..'%',function()k.fade=bx/100 l.style()end)end l.
artButton=x(bl,0,368,150,'',function()k.plain=not k.plain l.art.Visible=not k.
plain end)l.lineButton=x(bl,161,368,154,'',function()k.curve=not k.curve X=-1
end)local function bw()l.flip(l.artButton,'Graphique',not k.plain)l.flip(l.
lineButton,'Courbe seule',k.curve)l.flip(l.hudButton,'HUD en jeu',k.hud==true)if
not bs:IsFocused()and not bs:GetAttribute('Editing')then bs.Text='#'..(k.tint or
l.options[k.style][2])end for bx,by in bv do a5(by,math.abs(k.fade-(bx-1)*0.15)<
0.01)end end bs.Focused:Connect(function()bs:SetAttribute('Editing',true)end)x(
bl,325,368,152,'Par d\u{e9}faut',function()k.style=1 k.tint=nil k.fade=0 k.curve
=false k.plain=false l.art.Visible=true bs:SetAttribute('Editing',false)l.style(
)end)l.hudButton=x(bl,325,406,152,'',function()k.hud=k.hud~=true end)w(bl,0,402,
315,38,'Pr\u{e9}f\u{e9}rences gard\u{e9}es pour chaque compte.',r,12)l.switch(
true)local function bx(by,bz,bA)local bB=t(bm,0,by,478,62,'192236')w(bB,13,7,285
,26,bz,q,15)w(bB,13,32,316,27,bA,r,12)return bB end local by=bx(46,
'Afficher ou masquer SGHub','Choisis une touche. \u{c9}chap pour annuler.')local
bz=x(by,321,19,144,'',function()aW=not aW end)local bA=bx(114,'Mode anonyme',
'Masque ton pseudo et ton avatar dans SGHub.')local bB=x(bA,321,19,144,'',
function()k.anon=not k.anon aN()end)local bC=bx(182,'Taille du panneau',
'Ajustement automatique sur les petits \u{e9}crans.')x(bC,316,19,37,'\u{2212}',
function()k.zoom=math.max(0.7,k.zoom-0.1)end)x(bC,428,19,37,'+',function()k.zoom
=math.min(1.3,k.zoom+0.1)end)local bD=w(bC,354,19,73,30,'',q,14)bD.
TextXAlignment=Enum.TextXAlignment.Center l.camNames={fixe='Fixe',douce='Douce',
normale='Normale'}l.camButton=x(bx(250,'Cam\u{e9}ra pendant le farm',
'Fixe : ne bouge pas. Douce : suit lentement.'),321,19,144,'',function()end)l.
select(l.camButton,function()return{{'Fixe','fixe'},{'Douce','douce'},{'Normale'
,'normale'}}end,function(bE)k.cam=bE end)local bE=bx(318,'Position et raccourci'
,'R\u{e9}tablit la taille, la position et Maj droite.')x(bE,321,19,144,
'R\u{e9}initialiser',function()k.zoom=1 k.key=Enum.KeyCode.RightShift aY.Text=
aZ()aW=false u.Position=n(200,40)for bF,bG in l.pins do k.pins[bF].x=nil k.pins[
bF].y=nil bG.place()end end)local bF=x(bm,0,396,200,'Arr\u{ea}ter SGHub',
function()aa:Unload()end)bF.TextColor3=m('FF9AAB')local function bG()bw()bz.Text
=aW and'Appuie sur une touche'or aZ()bz.TextSize=aW and 11 or 13 a5(bz,aW)l.
flip(bB,'',k.anon)l.camButton.Text=l.camNames[k.cam]or'Fixe'bD.Text=math.round(
100*k.zoom)..' %'end local bH,bI,bJ,bK,bL=table.unpack(a1)local bM=l.landscape(
bH)l.art.Visible=not k.plain local bN=w(bM,15,82,450,24,'',q,13)local bO=w(bM,14
,32,325,50,'\u{2014}',q,36)bO.FontFace=l.bold l.hourTitle=w(bM,16,6,226,28,
'POWER / HEURE',o,15)l.hourModeButton=x(bM,241,7,90,'Auto',function()l.hourMode=
l.hourMode%3+1 end)local bP=t(bH,0,131,478,173,'171F30')aA(bP,'1C273F','121A2B',
55)az(bP,'405076',0.55)w(bP,15,9,136,22,'POWER PRINCIPAL',r,12)local bQ=w(bP,14,
30,210,41,'\u{2014}',o,26)w(bP,15,89,206,23,'D\u{c9}G\u{c2}TS / SECONDE',r,12)
local bR=w(bP,14,110,220,43,'0',p,26)t(bP,15,80,178,1,'2C3850')function l.
createPins()k.pins=k.pins or{}l.pins={}for bS,bT in{'Power','Power / h','DPS'}do
local bU=k.pins[bS]or{visible=false}k.pins[bS]=bU local bV=bS==3 and p or o
local bW=t(s,0,0,177,67,'171E31')bW.Name='Pinned'..bS bW.ZIndex=10 bW.Active=
true aA(bW,bS==3 and'352954'or'153D42','171D33',25)bW:FindFirstChildOfClass(
'UICorner').CornerRadius=UDim.new(0,14)az(bW,bV,0.45)local bX=w(bW,17,5,121,22,
bT,bV,12)local bY=w(bW,16,24,155,37,'\u{2014}',q,23)local bZ=w(bW,0,0,139,67,'',
q,10)bZ.Active=true local b_,b0,b1 local function b2(b3,b4)local b5=s.
AbsoluteSize local b6,b7=math.max(0,b5.X-177),math.max(0,b5.Y-67)bU.x=math.
clamp(b3,0,b6)/math.max(1,b6)bU.y=math.clamp(b4,0,b7)/math.max(1,b7)bW.Position=
n(math.clamp(b3,0,b6),math.clamp(b4,0,b7))end local function b3()local b4=s.
AbsoluteSize local b5,b6=math.max(0,b4.X-177),math.max(0,b4.Y-67)bW.Position=n(
bU.x and bU.x*b5 or math.max(0,b5-24),bU.y and bU.y*b6 or math.min(b6,75+(bS-1)*
78))end b3()_(s:GetPropertyChangedSignal('AbsoluteSize'),b3)local b4=x(bS==2 and
bM or bP,bS==2 and 340 or 153,bS==3 and 86 or 6,42,'',function()l.pins[bS].set(
not bU.visible)end)b4.Size=n(42,26)b4.TextSize=11 local function b5(b6)bU.
visible=b6 bW.Visible=b6 b_=nil b4.Text=b6 and'Fix\u{e9}'or'Fixer'a5(b4,b6)if b6
then b3()end end local b6=x(bW,143,5,28,'\u{d7}',function()b5(false)end)b6.Size=
n(28,26)l.quiet(b6)bZ.InputBegan:Connect(function(b7)if b7.UserInputType==Enum.
UserInputType.MouseButton1 or b7.UserInputType==Enum.UserInputType.Touch then b_
=b7 b0=b7.Position b1=bW.AbsolutePosition for b8,b9 in l.pins do b9.card.ZIndex=
10 end bW.ZIndex=11 end end)_(h.InputChanged,function(b7)if b_ and(b7==b_ or(b_.
UserInputType==Enum.UserInputType.MouseButton1 and b7.UserInputType==Enum.
UserInputType.MouseMovement))then local b8=b7.Position-b0 b2(b1.X+b8.X,b1.Y+b8.Y
)end end)_(h.InputEnded,function(b7)if b7==b_ then b_=nil end end)l.pins[bS]={
title=bX,set=b5,card=bW,value=bY,move=b2,place=b3,btn=b4}b5(bU.visible)end end l
.createPins()local bS=a4(bP,206,7,254,26,'',o,12)local bT={}l.lines={}for bU=0,3
do t(bP,211,42+bU*31,249,1,'2C3850')end for bU=1,84 do local bV=j('Frame',bP,{
Position=n(211+(bU-1)*3,132),Size=n(3,3),BorderSizePixel=0})l.bind(bV,
'BackgroundColor3',p)j('UIGradient',bV,{Rotation=90,Transparency=NumberSequence.
new(0.3,1)})local bW=bU>1 and aB(bP,0,0,1,1,p,7)or nil if bW then bW.
BackgroundTransparency=0.86 end bT[bU]={col=bV,glow=bW,seg=bU>1 and aB(bP,0,0,1,
1,p,2.2)or nil}end l.barHalo=t(bP,0,0,16,16,p)l.barHalo.BackgroundTransparency=
0.75 l.barHalo:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(1,0)l.
barDot=t(bP,0,0,7,7,q)l.barDot:FindFirstChildOfClass('UICorner').CornerRadius=
UDim.new(1,0)w(bP,210,140,126,22,'POWER GAGN\u{c9}  /  18 s',r,11)a4(bP,322,140,
137,22,'Maintenant',r,11)local function bU(bV,bW)local bX=t(bH,bV,316,152,59,
'1A2336')w(bX,11,5,135,20,bW,r,12)return w(bX,11,23,136,30,'\u{2014}',q,17)end
local bV=bU(0,'Pic Power/h')local bW=bU(163,'Power gagn\u{e9}')local bX=bU(326,
'Moyenne Power/h')local bY=w(bH,0,382,309,24,'',q,12)local bZ=w(bH,0,407,310,26,
'',r,12)local b_=x(bH,319,390,159,'Nouvelle session',function()Y()table.clear(av
)l.peakRate=0 end)b_.Size=n(159,38)local b0=a8(bI,'Simuler mon Power/h',
'Les changements restent dans SGHub.')local b1=a7(bI,0,59,233,'Mesur\u{e9}',q)
local b2=a7(bI,245,59,233,'Apr\u{e8}s simulation',o)local b3=w(bI,0,149,476,25,
'',o,14)local b4=1 local b5=j('Frame',bI,{Position=n(0,226),Size=n(478,218),
BackgroundTransparency=1})local b6=j('Frame',bI,{Position=n(0,226),Size=n(478,
218),BackgroundTransparency=1,Visible=false})local b7=x(bI,0,184,233,'Persos',
function()b4=1 end)local b8=x(bI,245,184,233,'\u{c0} d\u{e9}bloquer',function()
b4=2 end)local b9=x(b5,0,0,147,'',function()z=not z end)x(b5,161,0,36,'\u{2212}'
,function()y=math.max(-100,y-1)end)local ca=w(b5,202,0,114,30,'',q,14)ca.
TextXAlignment=Enum.TextXAlignment.Center x(b5,321,0,36,'+',function()y=math.
min(100,y+1)end)local cb,cc,cd={},{},-60 x(b5,367,0,111,'Effacer',function()y=0
table.clear(F)table.clear(cc)end)local ce=w(b5,0,37,478,27,'',r,13)local cf=t(b5
,342,35,128,30,'343052','TextBox')cf.FontFace=l.medium cf.Text='10'cf.TextColor3
=m(q)cf.TextSize=15 cf.ClearTextOnFocus=false do local cg={hours=4}aa.afk=cg
local ch=require(A.Boost)function cg.parse(ci)local cj=ci:lower():gsub('%s',''):
gsub(',','.')local ck,cl=cj:match('^(%d+)h(%d+)m?$')local cm=ck and ck+cl/60 or
tonumber((cj:gsub('h$','')))if not cm and cj:match('^[%d%.]+m$')then cm=(
tonumber((cj:gsub('m$','')))or 0)/60 end return cm and cm>0 and cm<=1000 and cm
or nil end function cg.effective(ci)local cj,ck=e:get(),ci*3600 local cl,cm={},{
}local function cn(co)local cp=table.clone(cj)cp.Potions={Active=co,Paused={}}
return E(ch,cp)end local co=aa.merchant and aa.merchant.use for cp,cq in am do
if cq.Stat=='Power'then local cr=al:GetRemaining(cq._id)or 0 if cr>0 and not al:
IsPaused(cq._id)and not al:IsWaiting(cq._id)then table.insert(cl,{id=cq._id,left
=cr})end local cs=co and k.drink[cq._id]and cj.Inventory.Items[cq._id]or 0 if cs
>0 then table.insert(cm,{id=cq._id,left=cs*cq.Duration,tier=cq.Tier})end end end
table.sort(cl,function(cp,cq)return cp.left<cq.left end)table.sort(cm,function(
cp,cq)return cp.tier>cq.tier end)local function cp(cq)local cr={}for cs=cq,#cl
do cr[cl[cs].id]=60 end return cn(cr)end local cq,cr,cs=cp(1),0,0 for ct,cu in
cl do local cv=math.min(cu.left,ck)cs+=(cv-cr)*cp(ct)/cq cr=cv end local ct=#cl>
0 and cl[#cl].left or nil for cu,cv in cm do local cw=math.min(cr+cv.left,ck)cs
+=(cw-cr)*cn({[cv.id]=60})/cq cr=cw ct=(ct or 0)+cv.left end local cu=cn({})/cq
return(cs+(ck-cr)*cu)/3600,ct,cu end w(b5,0,76,112,30,'Si tu pars AFK',q,14)
local ci={}local cj for ck,cl in{1,4,8,12,24}do ci[cl]=x(b5,112+(ck-1)*54,76,49,
cl..' h',function()cg.hours=cl cj.Text=''cg.at=nil end)end cj=t(b5,382,76,96,30,
'0E1322','TextBox')az(cj,q,0.88)cj.FontFace=l.medium cj.TextSize=12 cj.
TextColor3=m(q)cj.PlaceholderColor3=m(r)cj.PlaceholderText='Autre : 6h30'cj.Text
=''cj.ClearTextOnFocus=false cj:GetPropertyChangedSignal('Text'):Connect(
function()local ck=cg.parse(cj.Text)if ck then cg.hours=ck cg.at=nil end end)
local ck=t(b5,0,116,478,104,'141A2C')az(ck,q,0.88)w(ck,14,9,215,18,'Tu gagneras'
,r,12)local cl=w(ck,14,28,215,32,'\u{2014}',o,24)w(ck,246,9,218,18,
'Tu auras \u{e0} ton retour',r,12)local cm=w(ck,246,28,218,32,'\u{2014}',q,24)
local cn=w(ck,14,66,450,32,'',r,11)cn.TextWrapped=true function cg.draw(co,cp,cq
)for cr,cs in ci do a5(cs,cg.hours==cr)end if cg.at and os.clock()-cg.at<0.5
then return end cg.at=os.clock()local cr=e:get(cp and'ChristmasPower'or'Power')
if not co or not cr then cl.Text='Mesure\u{2026}'cm.Text='\u{2014}'cn.Text=
'Il faut quelques secondes de mesure.'return end local cs,ct,cu=cg.hours,nil,1
if not cp then cs,ct,cu=cg.effective(cg.hours)end cl.Text='+'..ac(co*cs)cm.Text=
ac(cr+co*cs)cg.gain=co*cs local cv='Retour vers '..os.date('%H:%M',os.time()+
math.floor(cg.hours*3600))..'  \u{b7}  '..(cq and'avec ta simulation'or
'au rythme mesur\u{e9}')if ct and cu<1 then cv..='  \u{b7}  '..(ct<cg.hours*3600
and string.format('Power Potion finie apr\u{e8}s %s, puis %.0f %% de moins',ap(
ct),(1-cu)*100)or'Power Potion active tout du long')end if not cp and(e:get(
'Rankup.Level')or 1)<g.MAX_LEVEL and e:get('Settings.autoRankup')==true then cv
..='  \u{b7}  Rang auto actif : chaque rang remet ton Power \u{e0} z\u{e9}ro'end
cn.Text=cv end end local cg=w(b6,0,0,477,26,'',q,14)local ch=a6(b6,31,184)local
ci=w(ch,9,0,448,34,'Rien \u{e0} d\u{e9}bloquer, tout est acquis',r,14)local 
function cj()for ck,cl in cb do cl.btn:Destroy()end table.clear(cb)local ck,cl=
pcall(ae)if not ck or type(cl)~='table'then return end for cm,cn in cl do if cn.
group==1 and cn.ratio and not tostring(cn.category):find('Succ\u{e8}s')then
local co=tostring(cn.category)..'|'..cn.name local cp=x(ch,0,0,467,'',function()
cc[co]=not cc[co]end)cp.TextSize=13 table.insert(cb,{key=co,e=cn,btn=cp})end end
table.sort(cb,function(cm,cn)return cm.e.ratio>cn.e.ratio end)end local function 
ck(cl)F[cl]=not F[cl]end for cl,cm in I.Directory do local cn=0 for co,cp in cm.
Boosts or{}do if cp.Stat=='Power'then cn+=tonumber(tostring(cp.Value):match(
'^%+([%d%.]+)%%$'))or 0 end end if cn>0 then local co=x(ch,0,0,467,'',function()
ck(cl)end)co.TextSize=13 table.insert(G,{id=cl,title=cm.Title or cl,value=cn,btn
=co})end end table.sort(G,function(cl,cm)return cl.title<cm.title end)local 
function cl(cm,cn,co)local cp=e:get('Achievements')or{}local cq,cr=0,0 for cs,ct
in G do local cu,cv=ct.btn,ct.id cu.Visible=not cp[cv]if cu.Visible then cu.
Position=n(0,cq*36)cq+=1 if F[cv]then cr+=1 end cu.Text=(F[cv]and'\u{2713}  'or
'+  ')..ct.title..'    \u{b7}    +'..ct.value..' %'a5(cu,F[cv])else F[cv]=nil
end end ci.Visible=cq==0 ch.CanvasSize=n(0,cq*36)if b4==2 and os.clock()-cd>30
then cd=os.clock()cj()end local cs=1 for ct,cu in cb do local cv=cc[cu.key]==
true cu.btn.Position=n(0,cq*36)cq+=1 if cv then cs*=cu.e.ratio cr+=1 end cu.btn.
Text=(cv and'\u{2713}  'or'+  ')..tostring(cu.e.category)..'  \u{b7}  '..cu.e.
name..'    \u{b7}    +'..string.format('%.2f',(cu.e.ratio-1)*100)..' %'a5(cu.btn
,cv)end ci.Visible=cq==0 ch.CanvasSize=n(0,cq*36)cg.Text=
'\u{c0} d\u{e9}bloquer    \u{b7}    '..cr..' sur '..cq..
' s\u{e9}lectionn\u{e9}s'b5.Visible=b4==1 b6.Visible=b4==2 a5(b7,b4==1)a5(b8,b4
==2)b8.Text='\u{c0} d\u{e9}bloquer  \u{b7}  '..cq local ct=M(cm)b0.Text=z and
'Le bouton + ajoute une copie de ton meilleur perso.'or
'Indique le pourcentage \u{e0} ajouter par personnage.'b9.Text=z and
'Mode automatique'or'Mode manuel'cf.Visible=not z ca.Text=string.format(
'%+d perso%s',y,math.abs(y)>1 and's'or'')ce.Text=z and(ct and(
'Meilleur perso  \u{b7}  '..ct.name..'    |    '..ct.size..' \u{2192} '..(ct.
size+y)..' \u{e9}quip\u{e9}s')or'Aucun perso disponible. Passe en manuel.')or
'Bonus en % par personnage'local cu=tonumber((cf.Text:gsub(',','.')))local cv=z
and ct and ct.ratio or(not z and cu and cu>=0 and cu<1e9 and math.max(0,1+y*cu/
100))local cw=(ct and ct.ach or 1)*cs local cx=cv and cv*cw b1.Text=cn and ac(cn
)or'Mesure\u{2026}'aa.afk.draw(cn and cn*(cx or 1),co,cx and math.abs(cx-1)>1e-6
)b2.Text=cx and(cn and ac(cn*cx)or'Mesure\u{2026}')or'\u{2014}'b3.Text=cx and
string.format(
'Gain total  %+.2f %%     \u{b7}     \u{c9}quipe  %+.2f %%     \u{b7}     D\u{e9}blocages  %+.2f %%'
,(cx-1)*100,(cv-1)*100,(cw-1)*100)or
'V\u{e9}rifie le bonus ou la s\u{e9}lection.'end local cm=a8(bJ,
'Bilan du compte','')local cn=a6(bJ,106,333)local co,cp,cq,cr=1,nil,{},{}local
cs={Avatar='Avatars',Collection='Avatars',Gacha='Gachas',Swords='Gachas',
Champions='Personnages',Index='Personnages',['Persos hors inventaire']=
'Personnages',Upgrades='Am\u{e9}liorations de donjon',Achievements='Succ\u{e8}s'
,Title='Titres',Accessory='Accessoires',Aura='Auras',Artifacts='Artefacts',
SecretMissions='Missions secr\u{e8}tes',Rankup='Progression',Level='Progression'
,Progressions='Progression',Guild='Guilde et amis',FriendsBoost='Guilde et amis'
,Boost='Boosts et potions',PlusBoost='Boosts et potions',Mount='Montures'}local
ct={{},{},{}}local function cu(cv,cw)local cx,cy={},{}for cz,cA in cv do if cA.
group==cw then local cB=cs[cA.category]or cA.category if cB:match(
'^Gacha \u{b7}')then cB='Gachas'end if not cy[cB]then cy[cB]={name=cB,items={},
missing=0}table.insert(cx,cy[cB])end local cC=cy[cB]table.insert(cC.items,cA)if
cA.info~='Collection compl\u{e8}te'then cC.missing+=1 end end end table.sort(cx,
function(cz,cA)local cB,cC=cz.items[1].ratio or 0,cA.items[1].ratio or 0 if cB~=
cC then return cB>cC end if cw==2 and(cz.missing==0)~=(cA.missing==0)then return
cz.missing>0 end return cz.name<cA.name end)return cx end local function cv(cw)
cp,cq=ae()cn:ClearAllChildren()cn.CanvasPosition=Vector2.zero local cx=co local
cy=cu(cp,cx)for cz,cA in cr do a5(cA,cx==cz)end local cz=ct[cx]if not cz.
initialized and#cy>0 then cz.initialized=true if cx==1 then cz[cy[1].name]=true
end end local function cA()local cB=0 for cC,cD in cy do local cE=cz[cD.name]cD.
button.Position=n(0,cB)cD.arrow.Text=cE and'\u{2212}'or'+'cD.button.
BackgroundColor3=m(cE and'20414B'or'212B40')cB+=45 for cF,cG in cD.cards do cG.
Visible=cE==true if cE then cG.Position=n(9,cB)cB+=61 end end end cn.CanvasSize=
n(0,cB)end for cB,cC in cy do cC.cards={}local cD=x(cn,0,0,467,'',function()cz[
cC.name]=not cz[cC.name]cA()end)cC.button=cD cD.Size=n(467,39)cC.arrow=w(cD,12,0
,22,39,'',o,17)w(cD,36,0,250,39,cC.name,q,14)local cE=cx==1 and string.format(
'%d  \u{b7}  max +%.2f %%',#cC.items,(cC.items[1].ratio-1)*100)or cx==2 and(cC.
missing==0 and'Complet'or cC.missing..' \u{e0} obtenir')or(#cC.items..' bonus')
a4(cD,279,0,174,39,cE,o,13)for cF,cG in cC.items do local cH=t(cn,9,0,458,55,
'181F32')table.insert(cC.cards,cH)local cI=cG.ratio and 302 or 431 local cJ,cK=
cG.name,cG.info if cx==2 and cK~='Collection compl\u{e8}te'then cJ,cK=cK,cJ end
w(cH,12,4,cI,22,cJ,q,14)local cL=w(cH,12,26,cI,26,cK,r,12)cL.TextWrapped=true if
cG.ratio then a4(cH,315,4,130,22,string.format('+%.2f %%',(cG.ratio-1)*100),o,14
)a4(cH,315,26,130,21,cw and('+'..ac(cw*(cG.ratio-1))..'/h')or'Mesure\u{2026}',p,
12)end end end cA()if#cy==0 then w(cn,0,8,460,32,
'Aucun \u{e9}l\u{e9}ment d\u{e9}tect\u{e9}',r,14)end cm.Text=#cq>0 and
'Bilan partiel \u{b7} certaines donn\u{e9}es sont indisponibles'or({
'Ouvre une cat\u{e9}gorie pour comparer les gains de Power/h.',
'Ouvre une collection pour voir les objets manquants.',
'Bonus de Power actifs, regroup\u{e9}s par origine.'})[cx]ba=false end for cw,cx
in{'Priorit\u{e9}s','Collections','Bonus actifs'}do cr[cw]=x(bJ,(cw-1)*158,62,
151,cx,function()co=cw ba=true end)end x(bJ,362,24,116,'Actualiser',function()cp
=nil ba=true end)local cw,cx,cy local cz=1 do local cA=a8(bK,
'Frooze  \u{b7}  Vague '..aj,'')local cB={}local cC local function cD(cE)au=cE
aw=-10 cC.CanvasPosition=Vector2.zero end for cE,cF in{'Actuel',
'D\u{e9}g\u{e2}ts','Optimis\u{e9}','Max th\u{e9}orique'}do cB[cE]=x(bK,(cE-1)*
121,60,114,cF,function()cD(cE)end)end local cE=w(bK,0,95,478,34,'',r,13)cE.
TextWrapped=true local cF=1 local cG={}w(bK,0,126,69,30,'Potion',r,14)for cH,cI
in{'Auto','Sans','I +50%','II +100%','III +200%'}do cG[cH]=x(bK,69+(cH-1)*82,126
,78,cI,function()cF=cH aw=-10 cC.CanvasPosition=Vector2.zero end)cG[cH].TextSize
=12 end local cH=t(bK,0,166,478,84,'1C2938')aA(cH,'1F3147','1A1F37',22)az(cH,
'496892',0.6)local cI=w(cH,13,6,320,28,'',o,17)local cJ=a4(cH,330,6,132,28,'',o,
17)local cK=t(cH,14,39,448,6,'34425A')local cL=t(cK,0,0,1,6,o)local cM=w(cH,14,
49,450,28,'',q,13)cC=a6(bK,259,182)cC.ScrollBarThickness=6 local cN=a4(bK,311,24
,121,30,'',q,13)x(bK,276,24,34,'\u{2212}',function()at=math.max(1,at-1)aw=-10
end)x(bK,441,24,34,'+',function()at=math.min(99,at+1)aw=-10 end)local cO=a8(bL,
'Mes potions','')local cP=a6(bL,106,334)local cQ={}for cR,cS in{
'Effets en cours','Dans le sac','Tester les d\u{e9}g\u{e2}ts'}do cQ[cR]=x(bL,(cR
-1)*161,60,154,cS,function()cz=cR cP.CanvasPosition=Vector2.zero aw=-10 end)end
function cw(cR)local cS=0 local cT=cR.CanvasPosition cR:ClearAllChildren()local 
function cU(cV,cW,cX,cY)local cZ=cY and 56 or 38 local c_=t(cR,0,cS,467,cZ,
'1A2336')w(c_,12,cY and 3 or 4,276,30,cV,q,14)a4(c_,274,cY and 3 or 4,180,30,cW,
cX or o,14)if cY then w(c_,12,29,442,22,cY,r,12)end cS+=cZ+5 end local function 
cV()if cS==0 then cU('Aucune potion dans cette liste','',r)end cR.CanvasSize=n(0
,cS)cR.CanvasPosition=cT end return cU,cV end function cx(cR,cS)local cT,cU=cw(
cP)for cV,cW in cQ do a5(cW,cV==cz)end cO.Text=({
'Temps et \u{e9}tats du panneau Potions du jeu.',
'Quantit\u{e9}s disponibles avant utilisation.',
'Mode optimis\u{e9} \u{b7} chaque potion est test\u{e9}e s\u{e9}par\u{e9}ment.'}
)[cz]if cz==3 then local cV=as(cR,3,'none')cT('Sans potion',ac(cV.dps)..' DPS',q
,'D\u{e9}g\u{e2}ts par coup  \u{b7}  '..ac(cV.hit))end for cV,cW in(cz==3 and an
or am)do local cX=cW._id local cY=cR.Inventory.Items[cX]or 0 local cZ=cR.Potions
.Active[cX]or 0 local c_=cR.Potions.Paused[cX]if cz==1 and cZ>0 then local c0=cS
[cX]and'En attente'or c_ and'En pause'or'Active'cT(cW.DisplayName,ap(cZ),c_ and
'F4C579'or o,c0..'    \u{b7}    '..(cW.Short or''))elseif cz==2 and cY>0 then
cT(cW.DisplayName,'\u{d7} '..cY,p,cW.Short or'')elseif cz==3 then local c0=as(cR
,3,cX)cT(cW.DisplayName,ac(c0.dps)..' DPS',o,'Coup  '..ac(c0.hit)..
'     \u{b7}     '..((cZ>0 or cY>0)and'Disponible'or'\u{c0} obtenir'))end end
cU()end local function cR(cS,cT)local cU=math.floor(cT/cS.interval+1e-6)local cV
=cS.auto*cS.interval*cU local cW={}for cX,cY in cS.casts do local cZ=math.max(0,
math.ceil((cT-cY.delay)/cY.cd-1e-8))cV+=cY.hit*cZ table.insert(cW,cZ)end return
cV,cW end function l.raidCrew()local cS,cT=b.Character and b.Character.Parent,0
if cS then for cU,cV in a:GetPlayers()do if cV.Character and cV.Character.Parent
==cS then cT+=1 end end end return math.max(1,cT)end function l.waveHealth(cS,cT
,cU)return cS.GetWaveEnemyHealth(cT)*(cS.ENEMIES_PER_WAVE+cS.
GetBossHealthMultiplier(cT))*cS.GetPartyHealthMultiplier(cU)end function l.
lastWave(cS,cT,cU)for cV=1,cS.WAVE_COUNT do if l.waveHealth(cS,cV,cU)>cT then
return cV-1 end end return cS.WAVE_COUNT end function l.raidReach(cS,cT,cU)local
cV=e:get('zone')local cW=require(ad.Gamemodes[cV])local cX=av[1]and av[#av][1]-
av[1][1]>=9.8 and(av[#av][2]-av[1][2])/(av[#av][1]-av[1][1])or 0 local cY=cR(as(
cS,cT,cU,cV),cW.WAVE_DURATION)if cT==1 then cY=math.max(cY,cX*cW.WAVE_DURATION)
end local cZ=l.raidCrew()return l.lastWave(cW,cY,cZ),cZ,cW,cY end function l.
raidWave(cS,cT,cU)local cV=require(ad.Gamemodes[cT])local cW=cR(as(cS,1,nil,cT),
cV.WAVE_DURATION)return l.lastWave(cV,cW,cU),cW end function cy(cS)local cT,cU=
cw(cC)local cV=e:get('zone')local cW=cV=='Raid'or cV=='ChristmasRaid'local cX=cW
and l.raidCrew()or at if cV=='Raid'then at=cX end for cY,cZ in cB do a5(cZ,cY==
au)end cN.Text=at==1 and'Solo'or at..' joueurs'cA.Text='Record '..(cS.Gamemodes.
Raid.BestWave or 0)..'    \u{b7}    '..af.WAVE_DURATION..
' s    \u{b7}    Power '..ac(cS.Power)local cY=af.GetWaveEnemyHealth(aj)*af.
GetBossHealthMultiplier(aj)*af.GetPartyHealthMultiplier(at)local cZ=cY/af.
WAVE_DURATION for c_,c0 in cG do a5(c0,cF==c_)end local c_=cF-2 local c0=cF==2
and'none'or c_>0 and('PotionDamage'..c_)or nil local c1=as(cS,au,c0)local c2=
false for c3,c4 in an do if c4.Tier==c_ and((cS.Potions.Active[c4._id]or 0)>0 or
(cS.Inventory.Items[c4._id]or 0)>0)then c2=true end end local c3,c4=cR(c1,af.
WAVE_DURATION)local c5=c3/cY local c6=c3/af.WAVE_DURATION local c7=c_>0 and(c2
and'Disponible'or'\u{c0} obtenir')or(cF==2 and'D\u{e9}sactiv\u{e9}e'or'Auto')cE.
Text=({'\u{c9}quipement actuel','Points en d\u{e9}g\u{e2}ts',
'Meilleurs objets disponibles','Bonus au maximum'})[au]..'   \u{b7}   '..c7..
'   \u{b7}   '..c1.pot local function c8()if c6<=0 then return'\u{2014}'end
local c9,da=0,86400 if cR(c1,da)<cY then return'> 24 h'end for db=1,24 do local
dc=(c9+da)/2 if cR(c1,dc)>=cY then da=dc else c9=dc end end return string.
format('%.1f s',da)end local c9=c5>=1 and o or'F4C579'local da local function db
(dc,dd,de,df,dg,dh)local di=de>0 and dd*df/de local dj=di and di<=dd cT(dc,not
di and'\u{2014}'or dj and'Tu en as assez'or ac(di-dd)..' '..dg,dj and o or
'FF9AAB',di and'Tu as '..ac(dd)..'  \u{b7}  il faut '..ac(di)..(dh or''))end if
at>1 then cI.Text='Ta part du DPS requis'elseif c5>=1 then cI.Text=
'Boss solo plausible'else local dc=cR(as(cS,2,c0),af.WAVE_DURATION)/cY if au~=2
and dc>=1 then cI.Text='Passe tes points en d\u{e9}g\u{e2}ts'da=string.format(
'En plein d\u{e9}g\u{e2}ts tu ferais %.0f %% du boss. Mets tes points en d\u{e9}g\u{e2}ts.'
,100*dc)else cI.Text='Power insuffisant'c9='FF9AAB'da=c5>0 and'Il te manque '..
ac(cS.Power/c5-cS.Power)..' Power pour tuer le boss seul.'or
"Aucun d\u{e9}g\u{e2}t calcul\u{e9} : \u{e9}quipe un ultime ou allume l'auto-attaque."
end end cJ.Text=string.format('%.2f %%',100*c5)cJ.TextColor3=m(c9)cI.TextColor3=
m(c9)cL.Size=n(math.clamp(448*c5,0,448),6)cL.BackgroundColor3=m(c9)cM.Text=da or
(ac(c6)..' DPS estim\u{e9}s    /    '..ac(cZ)..' requis pour le boss seul')local
dc=av[1]and av[#av][1]-av[1][1]>=9.8 and(av[#av][2]-av[1][2])/(av[#av][1]-av[1][
1])or 0 if not cW then local dd=l.lastWave(af,c3,at)if dd+1<aj then db(
'Power manquant \u{b7} vague '..dd+1,cS.Power,c3,l.waveHealth(af,dd+1,at),
'Power',"  \u{b7}  seul, tu t'arr\u{ea}tes vers la "..dd)end end db(
'Power manquant \u{b7} boss '..aj,cS.Power,c3,cY,'Power',at>1 and
'  \u{b7}  si tu tapes seul')local dd=l.waveHealth(af,aj,at)db(
'Power manquant \u{b7} vague '..aj..' enti\u{e8}re',cS.Power,c3,dd,'Power',
'  \u{b7}  boss + '..af.ENEMIES_PER_WAVE..' mobs'..(at>1 and', seul'or''))if at>
1 then db('Pareil, si les '..at..' tapent comme toi',cS.Power,c3*at,dd,'Power',
'  \u{b7}  chacun')end if cW then local de,df,dg,dh=l.raidReach(cS,au,c0)if de<
dg.WAVE_COUNT then local di=cV=='ChristmasRaid'db('Power manquant \u{b7} vague '
..de+1,di and cS.ChristmasPower or cS.Power,dh,l.waveHealth(dg,de+1,cX),di and
'Power No\u{eb}l'or'Power','  \u{b7}  seul, dans ce raid')end cT(
'Vague max dans ce raid','\u{2248} '..de..' / '..dg.WAVE_COUNT,o,(cV=='Raid'and
'Frooze'or'No\u{eb}l')..'  \u{b7}  '..cX..(cX>1 and
' joueurs dedans  \u{b7}  si tu tapes seul'or' joueur dedans'))if cX>1 then cT(
'Si les autres tapent comme toi','\u{2248} '..l.lastWave(dg,dh*cX,cX)..' / '..dg
.WAVE_COUNT,o,"Leur Power n'est pas visible : la vraie limite d\u{e9}pend d'eux"
)end if de<dg.WAVE_COUNT then cT('Pour passer la vague '..de+1,ac(l.waveHealth(
dg,de+1,cX)/dg.WAVE_DURATION)..' DPS',q,'Tu fais environ '..ac(dh/dg.
WAVE_DURATION)..' DPS')end end for de,df in c1.casts do cT('Ultime \u{b7} '..df.
name,ac(df.hit)..' / lancer',p,string.format(
'Niv. %d   \u{b7}   Recharge %.2g s   \u{b7}   %d impacts en %d s',df.level,df.
cd,c4[de],af.WAVE_DURATION))end cT('Temps estim\u{e9} seul',c8(),q)cT(
'D\u{e9}g\u{e2}ts sur '..af.WAVE_DURATION..' s',ac(c3),o,'Boss seul  \u{b7}  '..
ac(cY)..' PV')cT('Coup de base',ac(c1.hit),p)if at>1 then cT(
'DPS \u{e0} fournir par les alli\u{e9}s',ac(math.max(0,cZ-c6)),q)end cT(
'Potion de d\u{e9}g\u{e2}ts',c1.pot,o,'Points en d\u{e9}g\u{e2}ts  '..c1.points
..'    \u{b7}    Artefact niv. '..c1.artifact..'    \u{b7}    Donjon niv. '..c1.
upgrade)cT('DPS auto',ac(c1.auto))cT('DPS moyen des comp\u{e9}tences',ac(c1.
ability),o,c1.skills)cT('Titre et accessoire','',q,c1.title..'   /   '..c1.
accessory)local de='Hors raid'if av[1]then de=dc>0 and ac(dc)or'Mesure\u{2026}'
end cT('DPS r\u{e9}el sur 10 s',de,q,
'Toutes cibles. Estimation hors clics et d\u{e9}placements.')cT(
'Hypoth\u{e8}ses','',q,
'Sorts pr\u{ea}ts au d\u{e9}part, un impact par lancer. Bonus constants.')cU()
end end l.style()function l.workspace()local cA,cB='61E3FF','B496FF'local 
function cC(cD)az(cD,q,0.9)return cD end local cD=t(u,0,0,812,614,'080B17')cD.
Name='Observatoire'cD.Visible=false cD:FindFirstChildOfClass('UICorner').
CornerRadius=UDim.new(0,12)aA(cD,'070B16','19112E',38).Offset=Vector2.new(-0.28,
-0.1)l.bindings[j('UIGradient',az(cD,'FFFFFF',0.45),{Color=ColorSequence.new(m(o
),m(p)),Rotation=60})]={Gradient={o,p}}l.root=cD local cE=j('Frame',cD,{Size=n(
200,614),BackgroundTransparency=1})t(cD,200,0,1,614,q).BackgroundTransparency=
0.92 t(cD,200,64,612,1,q).BackgroundTransparency=0.9 local cF=j('Frame',cD,{
Position=n(226,80),Size=n(478,444),BackgroundTransparency=1})j('UIScale',cF,{
Scale=1.17})for cG=1,6 do a1[cG].Parent=cF a1[cG].Position=n(0,0)end local cG={
'Suivi','Simuler','Bilan','Raid','Mes potions','Pr\u{e9}f\u{e9}rences','Combat',
'Mondes et gachas','Modes de jeu','Console','Automatisation','Invocation',
'Archive','Marchand','Auto Progress','Comptes','Alertes','Thune','Profils',
'Objectifs','\u{c9}tat du jeu','Et si ?','Raids pass\u{e9}s','HUD'}local cH={}
for cI=7,24 do cH[cI]=j('Frame',cF,{Size=n(478,444),BackgroundTransparency=1,
Visible=false})end for cI,cJ in{a1[2],a1[3],a1[4],a1[5]}do cJ.Position=n(0,-24)
end for cI,cJ in cH do if cI~=7 then cJ.Position=n(0,-24)end end local cI={}
local cJ=cI[b.UserId]==true local cK=w(cD,0,0,812,64,'',q,13)cK.Active=true cK.
InputBegan:Connect(function(cL)if cL.UserInputType==Enum.UserInputType.Touch or
cL.UserInputType==Enum.UserInputType.MouseButton1 then a_=cL a0=u.
AbsolutePosition-Vector2.new(cL.Position.X,cL.Position.Y)end end)local cL=w(cD,
226,14,270,36,'',q,22)cL.FontFace=l.serif l.quiet(x(cD,732,17,32,'\u{2013}',
function()aU(true)end)).TextSize=18 l.quiet(x(cD,770,17,32,'\u{d7}',aX)).
TextSize=20 local cM=t(cD,508,16,212,33,'0E1322','TextBox')az(cM,q,0.88)cM.
PlaceholderText='Rechercher'cM.Text=''cM.TextColor3=m(q)cM.PlaceholderColor3=m(r
)cM.TextSize=12 cM.FontFace=l.medium cM.ClearTextOnFocus=false cM.TextXAlignment
=Enum.TextXAlignment.Left cM.ClipsDescendants=true j('UIPadding',cM,{PaddingLeft
=UDim.new(0,34)})local cN=j('Frame',cD,{Position=n(520,26),Size=n(14,14),
BackgroundTransparency=1})local cO=t(cN,0,0,9,9,r)cO.BackgroundTransparency=1 cO
:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(1,0)az(cO,r,0).
Thickness=1.5 aB(cN,9,9,12,12,r,1.6)local cP=cC(t(cD,360,54,360,200,'10172B'))cP
.ZIndex=20 cP.Visible=false local cQ=t(cE,14,14,38,38,o)cQ:
FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(1,0)aA(cQ,o,p,45)aC(cQ,9
,9,0,'0D1D30',true)l.logo(cQ)local cR=w(cE,61,12,130,24,'SGHub',q,18)local cS=j(
'UIGradient',cR,{})w(cE,61,34,130,17,'Anime Power 2',r,11)local cT=t(cE,10,520,
180,84,'0E1322')az(cT,q,0.9)local cU=t(cT,10,9,40,40,'0E1322','ImageLabel')cU:
FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(1,0)az(cU,o,0.2)local cV
=w(cT,60,8,114,20,'',q,12)local cW=w(cT,60,28,114,18,'',o,11)local cX=w(cT,11,57
,100,18,'',r,11)local cY=a4(cT,108,57,62,18,'',r,11)local cZ,c_={},{true,true,
true}local c0,c1 local function c2(c3,c4)if not c_[c3]then return end table.
insert(cZ,{c3,os.date('%H:%M:%S'),c4})if#cZ>80 then table.remove(cZ,1)end if a3
==10 and c1 then c1()end end l.event=c2 local c3=j('Frame',aP,{Position=n(7,96),
Size=n(128,194),BackgroundTransparency=1,Visible=false})l.shortcuts=c3 for c4,c5
in{7,8,9,11,10}do local c6=x(c3,0,(c4-1)*39,128,cG[c5],function()bi(c5)end)c6.
TextSize=12 end local c4={}local c5=j('ScrollingFrame',cE,{Position=n(0,68),Size
=n(200,444),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=2,
ScrollBarImageColor3=m('7586AB'),CanvasSize=n(0,0)})local c6={{title=
'Auto Progress',ids={15},glyph=15},{title='Farm',ids={7,19,9,12,11,18},glyph=7},
{title='Power',ids={1,20,2,22,4,23,16},glyph=0},{title='Potions',ids={5,14},
glyph=5},{title='Bilan',ids={3},glyph=3},{title='Mondes',ids={8},glyph=8},{title
='R\u{e9}glages',ids=cJ and{6,24,17,21,10,13}or{6,24,17,21,10},glyph=6}}local 
function c7()local c8=4 for c9,da in c6 do da.head.Position=n(10,c8)c8+=38 if da
.arrow then da.arrow.Rotation=da.open and 180 or 0 for db,dc in da.ids do c4[dc]
.Visible=da.open==true if da.open then c4[dc].Position=n(24,c8)c8+=34 end end
end end c5.CanvasSize=n(0,c8+4)end local function c8(c9)for da,db in c6 do db.
open=db==c9 end c7()end local function c9(da,db,dc,dd,de)local df=l.quiet(x(c5,
10,0,da,'',de))df.Name=dd df.Size=n(da,db)aC(df,11,(db-20)/2,dc,o,true)w(df,41,0
,da-45,db,dd,r,13).Name='Cap'return df end for da,db in c6 do db.has={}for dc,dd
in db.ids do db.has[dd]=true end db.head=c9(180,34,db.glyph,db.title,function()
if db.open then c8(nil)l.layout()elseif db.has[a3]then c8(db)l.layout()else bi(
db.last or db.ids[1])end end)if#db.ids>1 then db.arrow=l.chevron(db.head,160,14)
for dc,dd in db.ids do c4[dd]=c9(166,31,dd,cG[dd],function()bi(dd)end)end end
end c7()function l.layout()local da=not aQ.Visible cD.Visible=da aD.Visible=not
da aO.Visible=false if da then u.Size=n(812,614)end u.BackgroundTransparency=da
and 1 or k.fade u:FindFirstChildOfClass('UIStroke').Enabled=not da cD.
BackgroundTransparency=0.03+k.fade local function db(dc,dd)dc.BackgroundColor3=
m('174961')dc.BackgroundTransparency=dd and 0 or 1 l.bind(dc.Cap,'TextColor3',dd
and q or r)end for dc,dd in c4 do db(dd,a3==dc)end for dc,dd in cH do dd.Visible
=dc==a3 end for dc,dd in c6 do db(dd.head,dd.has[a3]and not(dd.open and dd.arrow
))end cL.Text=cG[a3]local dc=k.style==1 and not k.tint and Color3.fromHex(
'9CC4FF')or m(o)local dd=Color3.new(1,1,1)cS.Color=ColorSequence.new({
ColorSequenceKeypoint.new(0,dd),ColorSequenceKeypoint.new(0.19,dd),
ColorSequenceKeypoint.new(0.2,dc),ColorSequenceKeypoint.new(1,dc)})cP.Visible=
false l.closeSelect()end function l.onPage()for da,db in c6 do if db.has[a3]then
db.last=a3 c8(db)end end l.layout()c2(1,'Ouverture \u{b7} '..cG[a3])if a3==6
then l.switch(false)end end local da=cH[10]a8(da,'Console',
'Historique local de SGHub \u{b7} 80 \u{e9}v\u{e9}nements maximum')local db={
'Navigation','Actions','Diagnostic'}local dc={cA,'6CE5AF',cB}c0=a6(da,100,286)c1
=function()c0:ClearAllChildren()for dd,de in cZ do local df=(dd-1)*32 local dg=
t(c0,0,df,467,29,'101628')w(dg,7,0,66,29,de[2],r,11).Font=Enum.Font.Code w(dg,79
,0,92,29,db[de[1] ],dc[de[1] ],12)w(dg,172,0,290,29,de[3],q,12)end c0.CanvasSize
=n(0,#cZ*32)c0.CanvasPosition=Vector2.new(0,math.max(0,#cZ*32-286))end for dd,de
in db do local df df=x(da,(dd-1)*159,58,152,'',function()c_[dd]=not c_[dd]l.
flip(df,de,c_[dd])end)l.flip(df,de,true)end local dd dd=x(da,0,401,224,
'Copier le journal',function()local de={}for df,dg in cZ do table.insert(de,
table.concat({dg[2],db[dg[1] ],dg[3]},'  '))end local df=pcall(setclipboard,
table.concat(de,'\n'))dd.Text=df and'Copi\u{e9}'or'Copie indisponible'task.
delay(1.5,function()if dd.Parent then dd.Text='Copier le journal'end end)end)x(
da,235,401,231,'Effacer',function()table.clear(cZ)c1()end)local de=x(bm,236,394,
230,'Ouvrir la console',function()bi(10)end)for df,dg in bm:GetChildren()do if
dg:IsA('Frame')then cC(dg)end end local df=cH[8]local dg=a8(df,
'Mondes et gachas',"Clique sur un gacha pour l'ouvrir directement.")local dh=a6(
df,59,381)local di={}local dj=require(ad.GachaConfig).Directory for dk,dl in
require(ad.Zones).Directory do local dm={key=dk,c=dl}for dn,dp in dj do if dp.
RequireZone==dk then dm.id=dn dm.g=dp end end table.insert(di,dm)end table.sort(
di,function(dk,dl)local dm,dn=dk.c.Order or 99,dl.c.Order or 99 return dm==dn
and dk.key<dl.key or dm<dn end)local dk=false local function dl(dm,dn)if dk then
return end dk=true local dp,dq=pcall(function()local dp=require(d.Client.UI.
InterfaceManager)local dq=dp:getDisplayingUi()if dq and dq~='Teleport'then dg.
Text='Ferme le menu du jeu d\u{e9}j\u{e0} ouvert puis r\u{e9}essaie.'return end
if not dq then dp:openUi('Teleport')end task.wait(0.38)local dr=dp:getUi(
'Teleport')local ds for dt=1,25 do task.wait(0.05)local du=dr.List.Scroll:
FindFirstChild(dm.key)if du and du:FindFirstChild('Systems')then ds=dn and du.
Systems:FindFirstChild(dn)if not dn or ds then dr.List.Scroll.CanvasPosition=
Vector2.new(0,math.max(0,dr.List.Scroll.CanvasPosition.Y+du.AbsolutePosition.Y-
dr.List.Scroll.AbsolutePosition.Y))break end end end if dn and ds and ds.Active
and ds.Visible and dr.Visible and type(firesignal)=='function'then firesignal(ds
.Activated)task.wait(0.25)end if dp:getDisplayingUi()or dr.Visible then c2(2,dm.
c.DisplayName..' \u{b7} '..tostring(dp:getDisplayingUi()or'Carte'))u.Visible=
false else dg.Text=
'Menu indisponible ici. V\u{e9}rifie la zone et les pr\u{e9}requis.'end end)dk=
false if not dp then dg.Text='Ouverture indisponible. Utilise la carte du jeu.'
c2(3,'Menu indisponible \u{b7} '..dm.c.DisplayName)end end local function dm(dn,
dp,dq)local dr=pcall(function()require(d.Client.UI.InterfaceManager):openUi(dn,
nil,dp)end)if dr then c2(2,dq)u.Visible=false else dg.Text=
'Ouverture impossible ici. Essaie depuis la carte.'end end x(df,378,24,100,
'Shop',function()dm('Shop',nil,'Shop')end)local dn={}for dp,dq in di do local dr
=cC(t(dh,1,2+(dp-1)*160,465,150,'101326'))dr.ClipsDescendants=true local ds=t(dr
,0,0,465,150,'181933','ImageLabel')ds.Image=dq.c.Icon or''ds.ScaleType=Enum.
ScaleType.Crop ds.ImageTransparency=0.15 local dt=t(dr,0,0,465,150,'080B17')j(
'UIGradient',dt,{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,
0.08),NumberSequenceKeypoint.new(0.62,0.5),NumberSequenceKeypoint.new(1,0.92)})}
)local du for dv,dw in dq.c.Spawners or{}do if d.Assets.Enemies:FindFirstChild(
tostring(dw.EnemyId))and(not du or(dw.MaxHealth or 0)>(du.MaxHealth or 0))then
du=dw end end local dv=du and d.Assets.Enemies:FindFirstChild(du.EnemyId)local
dw,dx=pcall(function()return dv and dv:Clone()end)if dw and dx then local dy=j(
'ViewportFrame',dr,{Position=n(292,0),Size=n(173,150),BackgroundTransparency=1,
Ambient=m('CDD5FF'),LightColor=m('FFF1DA'),LightDirection=Vector3.new(-1,-1,-1)}
)for dz,dA in dx:GetDescendants()do if dA:IsA('LuaSourceContainer')or dA:IsA(
'Sound')or dA:IsA('ParticleEmitter')or dA:IsA('BillboardGui')or dA:IsA('Trail')
or dA:IsA('Beam')then dA:Destroy()elseif dA:IsA('BasePart')then dA.Anchored=true
end end dx:PivotTo(CFrame.new())dx.Parent=dy local dz,dA=dx:GetBoundingBox()
local dB=j('Camera',dy,{FieldOfView=30})dy.CurrentCamera=dB local dC=dA.
Magnitude*1.9 dB.CFrame=CFrame.lookAt(dz.Position+Vector3.new(0,dA.Y*0.08,-dC),
dz.Position)table.insert(dn,dx)end local dy=w(dr,16,10,276,28,dq.c.DisplayName,q
,20)dy.FontFace=l.serif dq.here=a4(dr,300,30,152,18,'\u{25cf}  TU ES ICI',o,11)
local dz=w(dr,16,38,270,38,dq.c.Description or'',r,11)dz.TextWrapped=true dz.
TextYAlignment=Enum.TextYAlignment.Top dq.desc=dz dq.owned=a4(dr,300,8,152,22,''
,cB,13)dq.status=a4(dr,300,124,152,20,'',q,11)if dq.g then dq.tile=x(dr,16,80,
276,dq.g.DisplayName,function()dm(dq.g.Ui or'Gacha',{GachaType=dq.id},dq.c.
DisplayName..' \u{b7} '..dq.g.DisplayName)end)l.primary(dq.tile)x(dr,16,116,132,
'Persos',function()dm(dq.key=='christmasvillage'and'ChampionsSummonChristmas'or
'ChampionsSummon',{Zone=dq.key},dq.c.DisplayName..' \u{b7} Persos')end)else x(dr
,16,80,276,'Am\u{e9}liorations du donjon',function()dm('Upgrades',nil,dq.c.
DisplayName..' \u{b7} Am\u{e9}liorations')end)end x(dr,160,116,132,'Carte',
function()dl(dq)end)end dh.CanvasSize=n(0,#di*160)_(game:GetService('RunService'
).RenderStepped,function()if not(cD.Visible and df.Visible)then return end local
dp=os.clock()for dq,dr in dn do dr:PivotTo(CFrame.new(0,0.15*math.sin(dp*1.8+dq)
,0)*CFrame.Angles(0,dp*0.6+dq,0))end end)local dp=cH[7]local dq={broken={},on=
false,quests=false,ach=false,picked={},sets={},claimed=0,zones={},zi=nil,target=
nil}aa.farm=dq local dr=require(d.Shared.Packages.Events)local ds=require(d.
Client.Zones.EnemiesManager)local dt=require(ad.Enemies)dt=dt.Directory or dt
for du,dv in require(ad.Zones).Directory do local dw,dx={},{}for dy,dz in dv.
Spawners or{}do local dA=tostring(dz.EnemyId)if not dx[dA]then dx[dA]=true table
.insert(dw,{id=dA,hp=dz.MaxHealth or 0})end end table.sort(dw,function(dy,dz)
return dy.hp<dz.hp end)table.insert(dq.zones,{key=du,name=dv.DisplayName or du,
order=dv.Order or 99,icon=dv.Icon,mobs=dw})end table.sort(dq.zones,function(du,
dv)return du.order==dv.order and du.key<dv.key or du.order<dv.order end)local du
=cC(t(dp,0,0,478,118,'101326'))du.ClipsDescendants=true local dv=t(du,0,0,478,
118,'181933','ImageLabel')dv.ScaleType=Enum.ScaleType.Crop dv.ImageTransparency=
0.15 local dw=t(du,0,0,478,118,'080B17')j('UIGradient',dw,{Transparency=
NumberSequence.new({NumberSequenceKeypoint.new(0,0.1),NumberSequenceKeypoint.
new(0.7,0.55),NumberSequenceKeypoint.new(1,0.88)})})local dx=w(du,16,10,330,30,
'',q,22)dx.FontFace=l.serif local dy=w(du,16,42,330,18,'',o,11)local function dz
(dA)dq.zi=((dq.zi or 1)-1+dA)%#dq.zones+1 end x(du,16,78,36,'\u{2039}',function(
)dz(-1)end)x(du,58,78,36,'\u{203a}',function()dz(1)end)local dA=x(du,102,78,120,
'Aller',function()local dA=dq.zones[dq.zi or 1]if dA then pcall(dr.Fire,dr,
'zones/teleport',dA.key)end end)l.primary(dA)l.pins[3].btn.Parent=du l.pins[3].
btn.Position=n(426,8)local dB={}for dC,dD in{{key='on',title='Farm'},{key=
'quests',title='Qu\u{ea}tes'},{key='ach',title='Succ\u{e8}s'},{key='bpq',title=
'Qu\u{ea}tes BP'}}do local dE=x(dp,(dC-1)*121,128,113,'',function()if dD.setting
then pcall(dr.Fire,dr,'settings/set',dD.setting,e:get('Settings.'..dD.setting)~=
true)else dq[dD.key]=not dq[dD.key]if not dq.on then dq.target=nil dq.spot=nil
end end end)dE.TextSize=12 dB[dC]={key=dD.key,title=dD.title,setting=dD.setting,
btn=dE}end local dC=w(dp,0,168,380,24,'',q,14)x(dp,398,166,80,'Tous',function()
table.clear(dq.picked)end)local dD=a6(dp,198,208)local dE=w(dp,0,412,478,26,'',r
,12)local dF=require(ad.BattlepassConfig)local dG={}for dH,dI in require(ad.
Zones).Directory do for dJ,dK in dI.Spawners or{}do if dK.EnemyId then dG[
tostring(dK.EnemyId)]=dH end end end local dH={SwordFragment='holykingdom',
IslandKills='christmasvillage',IslandSnowballs='christmasvillage'}local dI=
require(ad.ZoneProgression)local function dJ(dK)local dL,dM=pcall(function()
return dI:IsUnlocked(dK,e:get('Missions.Finished')or{})end)return dL and dM and
not dq.mustWait(dK)end dq.oldWorlds={shinobivillage=true,holykingdom=true,
dragonplanet=true,sorceryacademy=true,frozencity=true}local dK={at=-99,done={}}
function dq.mustWait(dL)if not k.giftTo or dq.oldWorlds[dL]then return false end
local dM=false for dN,dO in dq.chain or{}do dM=dM or dO.zone==dL end if not dM
then return false end if os.clock()-dK.at>10 then dK.at=os.clock()local dN=a:
FindFirstChild(k.giftTo)local dO,dP=pcall(function()return game:GetService(
'HttpService'):JSONDecode(readfile('SGHub-live-'..dN.UserId..'.json'))end)for dQ
,dR in dO and dP.done or{}do dK.done[dR]=true end end if dK.done[dL]then return
false end if dq.waitSaid~=dL then dq.waitSaid=dL dq.say(
"Nouveau monde : j'attends que "..k.giftTo.." l'ait fini")end return true end
function dq.worldsDone()local dL,dM={},e:get('Missions.Finished')or{}for dN,dO
in dq.chain do local dP=true for dQ=1,dO.finalStage do dP=dP and dM[dO.lineId..
'_'..dQ]~=nil end if dP then dL[#dL+1]=dO.zone end end return dL end local 
function dL()local dM=(e:get('Battlepass')or{})[dF.SeasonId]if not dM then
return nil end for dN,dO in{{'Daily',dM.Day},{'Weekly',dM.Week}}do local dP,dQ=
pcall(dF.GetQuests,dO[1],dO[2])local dR=dM[dO[1]..'Done']or{}if dP then for dS,
dT in dQ or{}do local dU=dT.Goals and dT.Goals[1]if dU and not dR[dT.Id]then
local dV=tostring(dU.Key)local dW=dG[dV]or dH[dV]if dW and dJ(dW)then return{
zone=dW,enemy=dG[dV]and dV or nil,label=dV}end end end end end return nil end
local dM=require(ad.Quests).Directory local dN=require(ad.Zones).Directory dq.
chain=dI:GetChain()table.sort(dq.chain,function(dO,dP)return dO.order<dP.order
end)local dO={key='DailyQuest_1',tried=-1800}function dq.dailyOpen()local dP,dQ=
(e:get('Missions.OnGoing')or{})[dO.key],(e:get('Missions.Finished')or{})[dO.key]
return not dP and(not dQ or os.time()//86400>dQ//86400)end function dq.dailyTrip
()local dP=dM.DailyQuest if not dP or not dN[dP.ZoneRestriction]then return nil
end local dQ=(e:get('Missions.OnGoing')or{})[dO.key]if not(dQ and dQ.Completed
or dq.dailyOpen())then dO.there=nil return nil end if os.clock()-dO.tried<1800
then return nil end if e:get('zone')==dP.ZoneRestriction then dO.there=dO.there
or os.clock()if os.clock()-dO.there>30 then dO.tried=os.clock()dO.there=nil
return nil end end return{zone=dP.ZoneRestriction,have=dQ and 1 or 0,need=1,name
='Qu\u{ea}te du jour',what=dQ and'Je r\u{e9}cup\u{e8}re les 100 diamants'or
'Je vais la prendre',done=dQ~=nil}end local function dP()local dQ=e:get(
'Missions.Finished')or{}local dR=e:get('Missions.OnGoing')or{}local function dS(
dT,dU,dV,dW,dX,dY)local dZ=dM[dT].Quests[dU]return{zone=dV,diff=dW~='any'and dW
or nil,have=dX or 0,need=dY,stage=dU,line=dT,name=dZ.Name,what=(dZ.Description
or''):match('^Defeat [%d,]+ (.-)%.$')or dW,done=(dR[dT..'_'..dU]or{}).Completed
==true}end local function dT(dU,dV)for dW,dX in dM do if dX.Category==dU and dX.
ZoneRestriction==dV and not dQ[dW..'_1']then local dY,dZ=dX.Quests[1],dR[dW..
'_1']or{}if not dZ.Completed then if dY.Objective.Type=='Slayer'then local d_=
dS(dW,1,dV,dY.Objective.Target,dZ.Progress,dY.Objective.Goal)d_.what=d_.diff and
d_.what or"N'importe quel ennemi"return d_ end for d_,d0 in dY.Objectives or{}do
local d1=(dZ.ObjectiveProgress or{})[d0.Id]or 0 if d0.MinDifficulty and d1<d0.
Goal then local d2=dS(dW,1,dV,d0.MinDifficulty,d1,d0.Goal)d2.what=(d0.Label or''
):match('^Defeat [%d,]+ (.+)$')or d0.MinDifficulty return d2 end end end end end
end local dU=dq.dailyTrip()if dU then return dU end local dV=dq.huntGoal()if dV
then return dV end if dq.needTeam()then return dq.teamGoal()end for dW,dX in dq.
chain do if dJ(dX.zone)then for dY=1,dX.finalStage do if not dQ[dX.lineId..'_'..
dY]then local dZ=dM[dX.lineId].Quests[dY].Objective local d_=dS(dX.lineId,dY,dX.
zone,dZ.Target,(dR[dX.lineId..'_'..dY]or{}).Progress,dZ.Goal)d_.of=dX.finalStage
return not d_.done and dq.detour(d_)or d_ end end end end for dW,dX in dq.chain
do local dY=dJ(dX.zone)and(dT('Trainer',dX.zone)or dT('SideQuests',dX.zone))if
dY then return dY end end for dW,dX in dq.chain do local dY=dJ(dX.zone)and dT(
'Secret',dX.zone)if dY then return dY end end if dq.noSpend then return nil end
local dW=dq.collection()for dX,dY in dq.chain do for dZ,d_ in dW do if d_.zone==
dY.zone then return{zone=dY.zone,have=d_.have,need=d_.need,name=d_.name,what=
"N'importe quel ennemi, pour gagner pi\u{e8}ces et jetons",tokens=true}end end
end return nil end local dQ=require(ad.GachaConfig).Directory local dR=require(
ad.ProgressionsConfig)function dq.collection()local dS,dT=e:get(),{}for dU,dV in
dR.List do local dW=(dS.Progressions.Levels or{})[dU]or 0 if dW<dV.MaxLevel and
dR.IsUnlocked(dU,dS)==true then table.insert(dT,{kind='progress',id=dU,zone=dV.
Zone,name=dV.DisplayName,have=dW,need=dV.MaxLevel,cost=dR.GetCost(dU,dW),bag=dS.
Inventory.Items[dV.Token]or 0})end end for dU,dV in dQ do local dW,dX=0,0 for dY
in dV.Items do dX+=1 if((dS.GachaOwned or{})[dU]or{})[dY]then dW+=1 end end if
dW<dX and dJ(dV.RequireZone)then table.insert(dT,{kind='gacha',id=dU,zone=dV.
RequireZone,name='Gacha '..dV.DisplayName,have=dW,need=dX,cost=dV.Cost.Amount,
bag=dS.Inventory.Items[dV.Cost.SubType]or 0})end end table.sort(dT,function(dU,
dV)return dU.id<dV.id end)return dT end dq.journal={}function dq.say(dS)table.
insert(dq.journal,os.date('%H:%M')..'   '..dS)if#dq.journal>40 then table.
remove(dq.journal,1)end end local dS=require(ad.Player.ChampionsGachaConfig)
local function dT()local dU for dV,dW in dq.chain do if dS.Zones[dW.zone]and dJ(
dW.zone)then dU=dW.zone end end return dU end local dU='christmasvillage'local 
function dV(dW)for dX,dY in(dS.Zones[dW]or{}).Champions or{}do if dY.Rarity.Name
=='Legendary'then return dY.Drop.Multiplier end end return 0 end local function 
dW()local dX,dY=dT(),dS.Zones[dU]if dY and dN[dU]and(e:get(dY.Cost.Type)or 0)>=
dY.Cost.Amount then local dZ=dX and dS.Zones[dX].Cost if not dZ or dV(dU)>dV(dX)
or(e:get(dZ.Type)or 0)<dZ.Amount then return dU end end return dX end local dX
local dY={at=-9}local function dZ(d_)return d_=='Legendary'or d_=='Mythic'or d_
=='Secret'end local function d_()dY.champs,dY.crew=false,false local d0=dQ.
ChristmasGacha if not dS.Zones[dU]or not dN[dU]or not dq.summon or dq.noSpend or
dJ('dragonplanet')then return false end dX=dX or os.clock()local d1=e:get('zone'
)if d1==dU or d1=='ChristmasRaid'then dq.sawXmas=true k.xmasAt=k.xmasAt or os.
time()end if not dq.sawXmas and os.clock()-dX>60 then return false end if k.
xmasAt and os.time()-k.xmasAt>1800 then return false end local d2,d3={},0 for d4
,d5 in dS.Zones[dU].Champions do if dZ(d5.Rarity.Name)then d2[d5.Drop.Id]=true
end end for d4,d5 in e:get('Inventory.Champions')or{}do if d2[d5.Id]then d3+=1
end end local d4={}local d5,d6=pcall(function()return ag:GetChampionsEquipLimit(
ag:GetEntity(d4,e:get()))end)ag:ReleaseEntity(d4)dY.have,dY.slots=d3,d5 and
tonumber(d6)or 1 dY.champs=d3<dY.slots dY.crew=d0~=nil for d7,d8 in d0 and d0.
Items or{}do if dZ(d8.Rarity.Name)and((e:get('GachaOwned')or{}).ChristmasGacha
or{})[d7]then dY.crew=false end end return dY.champs or dY.crew end function dq.
needTeam()if os.clock()-dY.at>1 then dY.at=os.clock()dY.now=d_()end return dY.
now end local function d0(d1)local d2=as(e:get(),1,nil,d1)local d3,d4=math.max(
d2.dps,d2.hit*2),nil for d5,d6 in dN[d1].Spawners do local d7=dt[d6.EnemyId]
local d8=d7 and(d6.MaxHealth or d7.MaxHealth)if d8 and d7.Difficulty~='Boss'and(
not d4 or(d8<=d3*6 and d8>d4.hp)or(d4.hp>d3*6 and d8<d4.hp))then d4={hp=d8,diff=
d7.Difficulty,name=d7.DisplayName}end end return d4,d3 end local d1={}function
dq.detour(d2)if dq.noSpend or not d2.diff then return nil end local d3=d2.line..
d2.stage if d1.key~=d3 then d1={key=d3,at=-99}end if os.clock()-d1.at>10 then d1
.at=os.clock()local d4,d5=d0(d2.zone)local d6 for d7,d8 in dN[d2.zone].Spawners
do local d9=dt[d8.EnemyId]if d9 and d9.Difficulty==d2.diff then d6=math.max(d6
or 0,d8.MaxHealth or d9.MaxHealth or 0)end end d1.left=d6 and d5>0 and(d2.need-
d2.have)*d6/d5 or 0 local d7=d1.goal and d1.goal.zone d1.goal=nil local d8=dJ(dq
.chain[#dq.chain].zone)and 1 or 6 if d1.left>(d1.on and 1200 or 1800)*d8 then
for d9=#dq.chain,1,-1 do local ea=dq.chain[d9].zone for eb,ec in not d1.goal and
dJ(ea)and dq.collection()or{}do if ec.zone==ea and ec.bag<ec.cost*(d7==ea and
300 or 100)then local ed=ea==d2.zone and d4 or d0(ea)d1.goal=ed and{zone=ea,diff
=ed.diff,have=ec.have,need=ec.need,name=ec.name,what=ed.name..' ('..ed.diff..
'), pour gagner pi\u{e8}ces et jetons',tokens=true}break end end end if not d1.
goal and d4 then d1.goal={zone=d2.zone,diff=d4.diff,have=d2.have,need=d2.need,
name=d2.name..' (plus tard)',what=d4.name..' ('..d4.diff..
'), pour gagner des pi\u{e8}ces',tokens=true}end end local d9=d1.goal~=nil if d9
~=(d1.on or false)then dq.say(d9 and d2.name..' : trop long ('..math.ceil(d1.
left/60).." min), je gagne en force d'abord"or d2.name..
" : assez fort, j'y retourne")end d1.on=d9 end return d1.goal end local d2={at=-
99}local d3=ad:FindFirstChild('HunterRankConfig')and require(ad.HunterRankConfig
)local d4={Hard=true,['Ultra Hard']=true,Insane=true,Boss=true}function dq.
huntTask(d5)local d6=dq.hunter and d3 and e:get('HunterRank.Missions')or{}local
d7=d6[tostring(d5)]or d6[d5]return d7 and(d7.Progress or 0)<(d7.Goal or 0)and d7
or nil end function dq.huntGoal()if os.clock()-d2.at<1 then return d2.goal end
d2.at=os.clock()local d5=dq.huntTask(1)if not d5 then d2.goal=nil d2.key=nil
return nil end local d6=d5.Id..d5.Goal if d2.key~=d6 then local d7,d8 for d9=#dq
.chain,1,-1 do local ea=dq.chain[d9].zone if dJ(ea)then local eb,ec=d0(ea)local
ed d7,d8=ea,{}for ee,ef in dN[ea].Spawners do local eg=dt[ef.EnemyId]local eh=eg
and(ef.MaxHealth or eg.MaxHealth)if eh and(d5.Id=='Kills'or d5.Id=='Bosses'and
eg.Difficulty=='Boss'or d5.Id=='HardKills'and d4[eg.Difficulty])then if eh<=ec*2
then d8[eg.Difficulty]=true end if not ed or eh<ed.hp then ed={hp=eh,diff=eg.
Difficulty}end end end if next(d8)then break end if ed then d8[ed.diff]=true end
end end if not d7 then return nil end d2.key=d6 d2.zone=d7 d2.diffs=d8 end local
d7=d5.Id=='Bosses'and'boss'or d5.Id=='HardKills'and'ennemis Hard ou plus'or
'ennemis'd2.goal={zone=d2.zone,diff=d5.Id,diffs=d2.diffs,have=d5.Progress or 0,
need=d5.Goal,name='Rang de chasseur',what=d5.Goal..' '..d7}return d2.goal end
task.spawn(function()local d5,d6=nil,-999 while s.Parent do task.wait(3)if dq.
hunter and d3 then local d7,d8=pcall(function()local d7=require(d.Client.UI.
InterfaceManager)if not d3.IsStarted(e:get())and dJ(d3.ZONE)and dN[e:get('zone')
]and os.clock()-d6>60 and not d7:getDisplayingUi()then d6=os.clock()d7:openUi(
'Teleport')task.wait(2)d7:closeUi('Teleport')end local d8=e:get(
'HunterRank.Level')or 0 if d5 and d8>d5 then dq.say('Rang de chasseur : niveau '
..d8..' / '..d3.MAX_LEVEL)end d5=d8 end)if not d7 then l.event(3,'Chasseur : '..
tostring(d8))end end end end)function dq.teamGoal()local d5=d0(dU)return{zone=dU
,diff=d5.diff,have=dY.have,need=dY.slots,name=dY.champs and
'\u{c9}quipe l\u{e9}gendaire de No\u{eb}l'or"Gacha Santa's Crew l\u{e9}gendaire"
,what=d5.name..' ('..d5.diff..')',tokens=true}end local d5={}local function d6(
d7)local d8=c:FindFirstChild('Summon')local d9=d8 and d8:FindFirstChild(d7)
return d9 and d9:FindFirstChild('Button'),d9 end local function d7()if d5.kind==
'champion'then local d8=d6('Stop')if d8 then firesignal(d8.Activated)end elseif
d5.id then pcall(dr.Fire,dr,'spins/stop',d5.id)end d5={}end local d8 local 
function d9()if d8 and os.clock()-d8<120 or not firesignal or dq.broken.swords
then return end local ea=require(d.Client.UI.InterfaceManager)if ea:
getDisplayingUi()then return end d8=os.clock()task.spawn(function()local eb,ec=
pcall(function()local eb=c.Main.Container.Inventory ea:openUi('Inventory')task.
wait(1)firesignal(eb.Tabs.Scroll.Swords.Button.Activated)task.wait(0.6)
firesignal(eb.Swords.Toolbar.FuseAll.Button.Activated)task.wait(2)end)pcall(
function()ea:closeUi('Inventory')end)pcall(dr.Fire,dr,'swords/equipBest')dq.say(
eb and
'\u{c9}p\u{e9}es fusionn\u{e9}es, meilleure \u{e9}p\u{e9}e \u{e9}quip\u{e9}e'or
'Fusion des \u{e9}p\u{e9}es impossible : '..tostring(ec))end)end function dq.
spend(ea)if not ea then d7()dq.rolling=nil return end local eb,ec=d6(
'HiddenSpinToggle')if d5.id and eb and ec.Visible and eb:FindFirstChild('Title')
and eb.Title.Text=='Hide'and os.clock()-(d5.hideAt or 0)>1.5 then d5.hideAt=os.
clock()firesignal(eb.Activated)end local ed,ee,ef if not dq.noSpend then for eg,
eh in dq.collection()do local ei=eh.kind=='gacha'and dQ[eh.id]local ej=ei and ei
.Inventory and ei.Visual and e:get(tostring(ei.Visual.SkinName)..'.List')local
ek=0 if type(ej)=='table'then for el in ej do ek+=1 end end local el=ek>0 and ek
>=(ei.Inventory.Capacity or math.huge)if ei and ei.Inventory then if el and not
dq.bagFull then dq.say("Sac d'\u{e9}p\u{e9}es plein ("..ek..')')end if el then
d9()end dq.bagFull=el end if eh.bag>=eh.cost and not el then if eh.kind==
'progress'then pcall(dr.Fire,dr,'progressions/upgrade',eh.id)else if eh.id==
'ChristmasGacha'then ef=eh end eh.ease=dq.ease and dq.ease(eh.id)or eh.have if
not ed or eh.ease<ed.ease then ed=eh end end end end end local eg=dq.summon and
dW()local eh=dq.summon and(dq.huntTask(3)or{}).Id=='Summon'if eh then eg=dq.
chain[1].zone end if eg then local ei=dS.Zones[eg].Cost local ej=e:get(ei.Type)
or 0 if ej>=ei.Amount then ee={kind='champion',id=eg,name='Persos '..((dN[eg]or{
}).DisplayName or eg),bag=ej}end end local ei=ed or ee if ed and ee then local
ej=d5.kind=='champion'and ee or ed ei=(not d5.since or os.clock()-d5.since<600)
and ej or(ej==ed and ee or ed)end if eh and ee then ei=ee elseif not dq.prog
then ei=nil end if dq.needTeam()then local ej=d5.id=='ChristmasGacha'if ef and
dY.crew and(not dY.champs or ej or ef.bag>=ef.cost*10)then ei=ef elseif ee and
ee.id==dU and dY.champs then ei=ee end end dq.rolling=ei and ei.name if not ei
then if d5.id then d7()end return end if d5.id~=ei.id then d7()d5={id=ei.id,kind
=ei.kind,since=os.clock(),ready=os.clock()+2}for ej in dQ do pcall(dr.Fire,dr,
'spins/stop',ej)end return end if os.clock()<d5.ready then return end if ei.bag<
(d5.bag or 0)then d5.moved=os.clock()end d5.bag=ei.bag if not d5.at or os.clock(
)-math.max(d5.at,d5.moved or 0)>6 then d5.at=os.clock()if ei.kind=='champion'
then pcall(dr.Fire,dr,'champions/spin','auto',ei.id)else pcall(dr.Fire,dr,
'gacha/spin',ei.id,'auto')end end end local ea=0 function dq.team()if os.clock()
-ea<6 then return end ea=os.clock()if e:get('Settings.showGachaDrops')~=false
then pcall(dr.Fire,dr,'settings/set','showGachaDrops',false)end pcall(require(d.
Client.UI.ChampionsManager).EquipBest)if dq.fuse then pcall(dq.fuse,dW())end end
function dq.firstTime()if dq.started then return end dq.started=true dq.noSpend=
false dq.summon=true dq.progEquip=true for eb,ec in am do if ec.Stat=='Power'
then k.drink[ec._id]=true end end if aa.merchant then aa.merchant.use=true end
local eb=(e:get('AutoGamemodes')or{}).Mode or{}for ec,ed in require(ad.
AutoGamemodesConfig):GetOrdered(nil)do if(ed.Id=='Raid'or ed.Id=='ChristmasRaid'
or ed.Id=='Dungeon:1')and(eb[ed.Id]or'')==''and dJ(ed.ReferenceZone)then pcall(
dr.Fire,dr,'autoGamemodes/setMode',ed.Id,'join')end end end local eb function dq
.watch()local ec=e:get()local ed={zone=ec.zone,rank=ec.Rankup.Level,on={},done={
},items={},levels={},team={},potions=0}for ee in ec.Missions.OnGoing or{}do ed.
on[ee]=true end for ee in ec.Missions.Finished or{}do ed.done[ee]=true end for
ee,ef in ec.GachaOwned or{}do for eg,eh in ef do if eh and dQ[ee]then ed.items[
ee..'/'..eg]=dQ[ee].DisplayName..' : '..((dQ[ee].Items[eg]or{}).Name or eg)end
end end for ee,ef in ec.Progressions.Levels or{}do ed.levels[ee]=ef end for ee,
ef in ec.Equipped.Champions or{}do local eg=ef and ec.Inventory.Champions[ee]if
eg then ed.team[eg.Id]=true end end for ee,ef in am do if ef.Stat=='Power'then
ed.potions+=ec.Inventory.Items[ef._id]or 0 end end local ee=eb eb=ed if not ee
then return end local function ef(eg)local eh,ei=eg:match('^(.*)_(%d+)$')local
ej=eh and dM[eh]and dM[eh].Quests[tonumber(ei)]return ej and ej.Name or eg end
if ed.zone~=ee.zone then dq.say(dN[ed.zone]and'Arriv\u{e9} \u{e0} '..dN[ed.zone]
.DisplayName or'Entr\u{e9} dans un raid ou un donjon')end for eg in ed.done do
if not ee.done[eg]then dq.say('Qu\u{ea}te finie : '..ef(eg))end end for eg in ed
.on do if not ee.on[eg]then dq.say('Qu\u{ea}te prise : '..ef(eg))end end for eg,
eh in ed.items do if not ee.items[eg]then dq.say('Nouveau dans '..eh)end end for
eg,eh in ed.levels do local ei=ee.levels[eg]or 0 if eh//10>ei//10 then dq.say(dR
.List[eg].DisplayName..' niveau '..eh)end end for eg in ed.team do if not ee.
team[eg]then dq.say('Perso \u{e9}quip\u{e9} : '..((D[eg]or{}).Name or eg))end
end if ed.rank>ee.rank then dq.say('Rang '..ed.rank..' atteint')end if ed.
potions<ee.potions then dq.say('Power Potion bue')end end local ec={}function dq
.takeQuests()local ed,ee,ef=e:get('zone'),e:get('Missions.Finished')or{},e:get(
'Missions.OnGoing')or{}for eg,eh in dM do if eh.ZoneRestriction==ed then for ei,
ej in eh.Quests do local ek=eg..'_'..ei local el=not ef[ek]and(not ee[ek]or ek==
'DailyQuest_1'and dq.dailyOpen())and os.clock()-(ec[ek]or-99)>10 for em,en in ej
.Requirements or{}do el=el and ee[en]~=nil end if el then ec[ek]=os.clock()
pcall(dr.Fire,dr,'missions/start',eg,tostring(ei))end end end end end local 
function ed(ee)local ef=dq.prog and dq.progGoal or not dq.prog and dq.huntNow if
ef and ef.diffs then return ef.diffs[ee._config.Difficulty]==true end if dq.prog
then local eg=dq.progGoal return eg~=nil and(not eg.diff or ee._config.
Difficulty==eg.diff)end if dq.bpq and dq.bpTarget and dq.bpTarget.enemy then
return ee._config._id==dq.bpTarget.enemy end return next(dq.picked)==nil or dq.
picked[ee._config._id]end function dq.ground(ee)local ef=RaycastParams.new()ef.
FilterType=Enum.RaycastFilterType.Exclude ef.RespectCanCollide=true local eg={}
if b.Character then eg[#eg+1]=b.Character end local eh=workspace:FindFirstChild(
'Enemies')or workspace:FindFirstChild('Mobs')if eh then eg[#eg+1]=eh end ef.
FilterDescendantsInstances=eg local ei=workspace:Raycast(ee+Vector3.new(0,6,0),
Vector3.new(0,-40,0),ef)or workspace:Raycast(ee+Vector3.new(0,60,0),Vector3.new(
0,-600,0),ef)if ei then local ej=b.Character and b.Character:
FindFirstChildOfClass('Humanoid')local ek=ej and ej.RootPart local el=ek and ej.
RigType==Enum.HumanoidRigType.R15 and ej.HipHeight+ek.Size.Y/2 or 3 return
Vector3.new(ee.X,ei.Position.Y+el,ee.Z)end if os.clock()-(dq.streamAt or 0)>3
then dq.streamAt=os.clock()task.spawn(function()pcall(b.RequestStreamAroundAsync
,b,ee,5)end)end return nil end function dq.land(ee,ef,eg)if not dq.pin and(ee.
Position-ef).Magnitude>3000 then return false end if eg and Vector2.new(eg.X-ef.
X,eg.Z-ef.Z).Magnitude<2 then ef=Vector3.new(eg.X,ef.Y,eg.Z+4)end local eh=dq.
ground(ef)if not eh then return false end local ei=eg and CFrame.lookAt(eh,
Vector3.new(eg.X,eh.Y,eg.Z))or CFrame.new(eh)*ee.CFrame.Rotation dq.pin=ei
return true end local function ee(ef)local eg=dq.sets[ef.key]if eg then return
eg end eg={}for eh,ei in ef.mobs do local ej=dt[ei.id]or{}local ek=x(dD,((eh-1)%
3)*157,((eh-1)//3)*130,150,'',function()dq.picked[ei.id]=not dq.picked[ei.id]or
nil end)ek.Size=n(150,122)local el=j('ViewportFrame',ek,{Position=n(0,0),Size=n(
150,80),BackgroundTransparency=1,Ambient=m('CDD5FF'),LightColor=m('FFF1DA'),
LightDirection=Vector3.new(-1,-1,-1)})local em=d.Assets.Enemies:FindFirstChild(
ei.id)local en,eo=pcall(function()return em and em:Clone()end)if en and eo then
for ep,eq in eo:GetDescendants()do if eq:IsA('LuaSourceContainer')or eq:IsA(
'Sound')or eq:IsA('ParticleEmitter')or eq:IsA('BillboardGui')or eq:IsA('Trail')
or eq:IsA('Beam')then eq:Destroy()elseif eq:IsA('BasePart')then eq.Anchored=true
end end eo:PivotTo(CFrame.new())eo.Parent=el local ep,eq=eo:GetBoundingBox()
local er=j('Camera',el,{FieldOfView=30})el.CurrentCamera=er er.CFrame=CFrame.
lookAt(ep.Position+Vector3.new(0,eq.Y*0.08,-eq.Magnitude*1.9),ep.Position)end
local ep=w(ek,8,80,136,20,ej.DisplayName or ei.id,q,12)ep.FontFace=l.bold ep.
TextXAlignment=Enum.TextXAlignment.Center local eq=w(ek,8,99,136,18,'',r,11)eq.
TextXAlignment=Enum.TextXAlignment.Center table.insert(eg,{id=ei.id,diff=ej.
Difficulty or'',card=ek,info=eq,model=en and eo or nil})end dq.sets[ef.key]=eg
return eg end function dq.draw(ef)if not dq.zi then for eg,eh in dq.zones do if
eh.key==ef.zone then dq.zi=eg end end end local eg=dq.zones[dq.zi or 1]if not eg
then return end dv.Image=eg.icon or''dx.Text=eg.name dy.Text=eg.key==ef.zone and
'\u{25cf}  TU ES ICI'or"Clique sur Aller pour t'y rendre"for eh,ei in dB do
local ej=ei.setting and((ef.Settings or{})[ei.setting]==true)or(not ei.setting
and dq[ei.key]==true)l.flip(ei.btn,ei.title,ej)end local eh,ei={},{}if eg.key==
ef.zone then for ej,ek in ds.GetAllEnemies()do local el=ek._config._id ei[el]=(
ei[el]or 0)+1 if ek._alive then eh[el]=(eh[el]or 0)+1 end end end for ej,ek in
dq.sets do for el,em in ek do em.card.Visible=ej==eg.key end end local ej,ek=ee(
eg),0 for el,em in ej do local en=dq.picked[em.id]==true if en then ek+=1 end em
.card.Visible=true em.info.Text=(ei[em.id]and((eh[em.id]or 0)..' / '..ei[em.id]
..' en vie  \u{b7}  ')or'')..em.diff a5(em.card,en)end dD.CanvasSize=n(0,math.
ceil(#ej/3)*130)dC.Text=dq.bpq and('Qu\u{ea}te BP  \u{b7}  '..(dq.bpTarget and(
tostring(dq.bpTarget.label)..' @ '..dq.bpTarget.zone)or
'rien \u{e0} farmer (zone verrouill\u{e9}e, raid/donjon, ou d\u{e9}j\u{e0} fait)'
))or'Ennemis    \u{b7}    '..(ek==0 and'tous cibl\u{e9}s'or ek..' choisis')dE.
Text='DPS '..bR.Text..'    \u{b7}    Pic '..ac(S)..
'    \u{b7}    Qu\u{ea}tes valid\u{e9}es '..dq.claimed..(dq.target and(
'    \u{b7}    '..(dq.inCircle or 0)..' dans le cercle  \u{b7}  '..tostring(dq.
target._config.DisplayName)..((l.dpsNow or 0)>0 and string.format(
' \u{2248} %.1f s',(dq.target._health or 0)/l.dpsNow)or''))or'')end _(game:
GetService('RunService').RenderStepped,function()if not(cD.Visible and dp.
Visible)then return end local ef=dq.zones[dq.zi or 1]local eg=ef and dq.sets[ef.
key]if not eg then return end local eh=os.clock()for ei,ej in eg do if ej.model
then ej.model:PivotTo(CFrame.Angles(0,eh*0.6+ei,0))end end end)do local ef=j(
'Part',nil,{Name='SGHubEye',Anchored=true,CanCollide=false,CanQuery=false,
CanTouch=false,Transparency=1,Size=Vector3.one})local eg,eh function dq.byHand()
return os.clock()-(dq.walkedAt or-100)<15 end function dq.eyeOff()local ei=
workspace.CurrentCamera if ei and ei.CameraSubject==ef then ei.CameraSubject=b.
Character and b.Character:FindFirstChildOfClass('Humanoid')end ef.Parent=nil end
_(game:GetService('RunService').Heartbeat,function(ei)local ej=workspace.
CurrentCamera local ek=b.Character and b.Character:FindFirstChildOfClass(
'Humanoid')local el=ek and ek.RootPart if dq.pin then dq.pinAt=os.clock()end
local em=dq.byHand()or os.clock()-(dq.pinAt or-100)>5 if not ej or not el or em
or not(dq.on or dq.bpq or dq.prog or dq.hunter)or not dN[e:get('zone')]or k.cam
=='normale'then if ef.Parent then dq.eyeOff()end return end local en,eo=k.cam or
'fixe',e:get('zone')if ef.Parent and ej.CameraSubject~=ef then ef.Parent=nil
return end if not ef.Parent and ej.CameraSubject~=ek then return end local ep=el
.Position+Vector3.new(0,1.5,0)if not ef.Parent or eg~=en or eh~=eo then if en==
'fixe'then local eq,er=Vector3.zero,{}for es,et in ds.GetAllEnemies()do if et.
_root and not et._destroyed and(et._root.Position-el.Position).Magnitude<3000
then table.insert(er,et._root.Position)eq+=et._root.Position end end if#er==0
then return end table.sort(er,function(es,et)return(es-eq/#er).Magnitude<(et-eq/
#er).Magnitude end)ep=er[1]+Vector3.new(0,3,0)end ef.Position=ep ef.Parent=
workspace ej.CameraSubject=ef eg=en eh=eo elseif en=='douce'then ef.Position=(ep
-ef.Position).Magnitude>500 and ep or ef.Position:Lerp(ep,1-math.exp(-ei/1.5))
end end)end local ef,eg,eh,ei=0,0,0,0 local ej=0 _(game:GetService('RunService')
.Heartbeat,function(ek)ef+=ek eg+=ek eh+=ek local el=e:get('zone')local em=b.
Character and b.Character:FindFirstChildOfClass('Humanoid')if em and em.
MoveDirection.Magnitude>0 then dq.walkedAt=os.clock()end if dq.byHand()then dq.
pin=nil dq.spot=nil dq.target=nil end if not(dq.on or dq.bpq or dq.prog or dq.
hunter)or el~=dq.zone or not dN[el]then dq.pin=nil end if not dq.pin then dq.
held=nil end if dq.pin then local en=b.Character and b.Character:FindFirstChild(
'HumanoidRootPart')local eo=en and en.Position-dq.pin.Position or Vector3.zero
local ep=math.abs(eo.Y)<6 and Vector2.new(eo.X,eo.Z).Magnitude or eo.Magnitude
local eq=os.clock()if dq.held~=dq.pin then dq.held=dq.pin dq.heldAt=eq dq.
settledAt=nil dq.heldFrom=en and en.Position end if en and ep<=1.5 then dq.
settledAt=dq.settledAt or eq end local er=dq.settledAt and eq-dq.settledAt>1 if
en and ep>60 and en.Position.Y>-300 and(er or eq-dq.heldAt>4 or dq.heldFrom and(
en.Position-dq.heldFrom).Magnitude>60)then dq.pin=nil dq.spot=nil dq.target=nil
dq.zoneAt=eq+3 elseif en and ep>1.5 then en.AssemblyLinearVelocity=Vector3.zero
en.CFrame=dq.pin end end if dq.bpq and eg>=2 then dq.bpTarget=dL()end local en=
not dq.prog and dq.hunter and dq.huntGoal()or nil if en~=dq.huntNow then if not
en or not dq.huntNow or en.diff~=dq.huntNow.diff then dq.spot=nil dq.target=nil
end if en and not dq.huntHome and dN[e:get('zone')]then dq.huntHome=e:get('zone'
)end dq.huntNow=en end if dq.prog or not dq.hunter or not en and dq.huntHome==e:
get('zone')then dq.huntHome=nil end ej+=ek if ej>=0.5 then ej=0 local eo=(dq.
prog or dq.summon and(dq.huntTask(3)or{}).Id=='Summon')and not dq.broken.gacha
and not(dq.noSpend and not dq.summon)if eo or dq.spending then dq.spending=eo
pcall(dq.spend,eo)end if dq.prog then pcall(dq.watch)if dq.progEquip and dN[e:
get('zone')]then dq.team()end end end if dq.prog and eg>=2 then if dN[e:get(
'zone')]then dq.takeQuests()end local eo,ep=dq.progGoal,dP()if not eo or not ep
or eo.zone~=ep.zone or eo.diff~=ep.diff then dq.spot=nil dq.target=nil end dq.
progGoal=ep end if(dq.on or dq.bpq or dq.prog or dq.hunter)and not dq.byHand()
and not dq.broken.farm and dN[e:get('zone')]and ef>=0.25 then ef=0 local eo=e:
get('zone')if eo~=dq.zone then dq.zone=eo dq.spot=nil dq.target=nil dq.pin=nil
dq.zoneAt=os.clock()end if os.clock()-(dq.zoneAt or 0)<2 then return end local
ep=dq.prog and dq.progGoal or not dq.prog and(dq.huntNow or dq.huntHome and{zone
=dq.huntHome}or dq.bpq and dq.bpTarget)if ep and ep.zone~=eo then if os.clock()-
(dq.tpAt or 0)>3 then dq.tpAt=os.clock()pcall(dr.Fire,dr,'zones/teleport',ep.
zone)end return end local eq=b.Character and b.Character:FindFirstChild(
'HumanoidRootPart')if eq and not dq.pin and eq.Position.Y<workspace.
FallenPartsDestroyHeight+300 then if os.clock()-(dq.tpAt or 0)>3 then dq.tpAt=os
.clock()pcall(dr.Fire,dr,'zones/teleport',eo)end return end dq.noBody=eq and 0
or(dq.noBody or 0)+0.25 if dq.noBody>25 then dq.noBody=-60 dq.say(
'Corps perdu : je rejoins le serveur')pcall(function()game:GetService(
'TeleportService'):TeleportToPlaceInstance(game.PlaceId,game.JobId,b)end)end if
eq then local er=require(ad.Player.AutoAttackConfig)local es=(er.GetStat(
'Radius',e:get('AutoAttack.Radius')or 1)or 12)*(er.HasGamepass(e:get())and er.
GAMEPASS_RADIUS_MULTIPLIER or 1)*0.85 local et={}for eu,ev in ds.GetAllEnemies()
do if ev._alive and not ev._destroyed and ev._root and ev._root.Position.Y>-500
and ed(ev)then table.insert(et,ev)end end dq.prey=#et>0 if dq.on and not dq.prog
and not dq.bpq and not dq.huntNow then local eu={}for ev,ew in et do if ew.
_config.Difficulty=='Boss'then eu[#eu+1]=ew end end if#eu>0 then et=eu end end
local function eu(ev)local ew,ex=0,nil for ey,ez in et do local eA=ez._root.
Position-ev if Vector2.new(eA.X,eA.Z).Magnitude<=es then ew+=1 if not ex or(ez.
_health or 0)<(ex._health or 0)then ex=ez end end end return ew,ex end local ev,
ew=0,nil if dq.spot then ev,ew=eu(dq.spot)end if ev==0 then local ex if dq.
quests then ex={}for ey,ez in e:get('Missions.OnGoing')or{}do if not ez.
Completed and type(ez.ObjectiveProgress)=='table'then for eA in ez.
ObjectiveProgress do ex[eA]=true end end end if next(ex)==nil then ex=nil end
end local ey for ez,eA in et do local eB,eC,eD,eE=Vector3.zero,0,0,0 for eF,eG
in et do local eH=eG._root.Position-eA._root.Position if Vector2.new(eH.X,eH.Z).
Magnitude<=es*1.6 then eE+=1 eB+=eG._root.Position eC+=eG._health or 0 if ex and
ex[eG._config.Difficulty]then eD+=1 end end end local eF={spot=eB/eE,match=eD,hp
=eC}eF.n=eE+eD*0.5-(eF.spot-(dq.pin or eq).Position).Magnitude/60 if not ey or
eF.n>ey.n or(eF.n==ey.n and(eF.match>ey.match or(eF.match==ey.match and eF.hp<ey
.hp)))then ey=eF end end dq.spot=ey and ey.spot or nil if dq.spot then ev,ew=eu(
dq.spot)if ew and not dq.land(eq,dq.spot,ew._root.Position)then dq.spot=nil ew=
nil end end elseif not dq.pin then if not dq.land(eq,dq.spot)then ew=nil end end
if not dq.spot then dq.pin=nil end dq.target=ew dq.inCircle=ev if ew then ei=ei%
2+1 pcall(dr.Fire,dr,'combat/m1',ei)end end end if(dq.quests or dq.bpq or dq.
prog)and eg>=2 then eg=0 for eo,ep in e:get('Missions.OnGoing')or{}do local eq,
er=tostring(eo):match('^(.*)_(%d+)$')if ep.Completed and eq then if pcall(dr.
Fire,dr,'missions/claim',eq,er,true)then dq.claimed+=1 end end end end if dq.ach
and eh>=10 then eh=0 pcall(dr.Fire,dr,'achievement/claimAll')end end)do local ek
=cH[15]a8(ek,'Auto Progress',
"Qu\u{ea}tes, mondes, gachas et progressions, dans l'ordre et tout seul.")local
el=require(d.Client.UI.ChampionsManager)local em=t(ek,0,58,478,58,'141A2C')az(em
,q,0.88)w(em,16,8,330,22,'Auto Progress',q,16)local en=w(em,16,31,350,18,'',r,11
)local eo=x(em,366,14,100,'',function()dq.prog=not dq.prog if dq.prog then dq.
firstTime()end dq.say(dq.prog and'Auto Progress allum\u{e9}'or
'Auto Progress \u{e9}teint')dq.spot=nil dq.target=nil dq.progGoal=dq.prog and
dP()or nil end)local ep=t(ek,0,124,478,86,'141A2C')aA(ep,'352954','141A2C',20)
az(ep,q,0.88)local eq=w(ep,16,8,330,24,'',q,15)local er=a4(ep,346,8,116,24,'',o,
15)local es=w(ep,16,33,446,18,'',r,12)local et=t(ep,16,58,446,7,'34425A')local
eu=t(et,0,0,0,7,o)aA(eu,o,p,0)local ev=w(ep,16,67,446,16,'',r,10)local ew={}for
ex,ey in dq.chain do local ez=t(ek,(ex-1)%2*244,218+(ex-1)//2*36,234,34,'141A2C'
)local eA={}for eB=1,ey.finalStage do eA[eB]=t(ez,12+(eB-1)*35,27,31,4,'34425A')
end ew[ex]={w=ey,dots=eA,name=w(ez,12,2,140,22,(dN[ey.zone]or{}).DisplayName or
ey.zone,q,12),state=a4(ez,146,2,76,22,'',r,11)}end local ex=222+math.ceil(#dq.
chain/2)*36 local ey=x(ek,0,ex,90,'',function()pcall(dr.Fire,dr,'settings/set',
'autoRankup',e:get('Settings.autoRankup')~=true)end)local ez=x(ek,97,ex,90,'',
function()dq.progEquip=not dq.progEquip if dq.progEquip then pcall(el.EquipBest)
end end)local eA=x(ek,194,ex,90,'',function()dq.noSpend=not dq.noSpend end)local
eB=x(ek,291,ex,90,'',function()dq.summon=not dq.summon end)local eC=x(ek,388,ex,
90,'',function()dq.hunter=not dq.hunter dq.spot=nil dq.target=nil end)for eD,eE
in{ey,ez,eA,eB,eC}do eE.TextSize=10 end local eD=w(ek,0,ex+33,478,16,'',r,11)
local eE=math.clamp((466-ex-54-28)//17,1,5)local eF=t(ek,0,ex+54,478,28+eE*17,
'0E1322')az(eF,q,0.88)w(eF,14,6,300,18,"Ce qu'il fait",o,12)local eG={}for eH=1,
eE do eG[eH]=w(eF,14,8+eH*17,450,17,'',eH==1 and q or r,11)end function l.
drawProg(eH)local eI=dq.progGoal or dP()l.flip(eo,'',dq.prog)l.flip(ey,'Rangs',(
eH.Settings or{}).autoRankup)l.flip(ez,'\u{c9}quiper',dq.progEquip)l.flip(eB,
'Invoquer',dq.summon)l.flip(eC,'Chasseur',dq.hunter)l.flip(eA,'Gachas',not dq.
noSpend)local eJ={}for eK,eL in dq.collection()do table.insert(eJ,eL.name..' '..
eL.have..'/'..eL.need)end eD.Text=#eJ>0 and'Reste :   '..table.concat(eJ,
'   \u{b7}   ')or'Gachas et progressions d\u{e9}bloqu\u{e9}s : tout est complet'
local eK if not dq.prog then eK="\u{c9}teint : un clic et il s'occupe de tout"
elseif not dN[eH.zone]then eK=
"Raid ou donjon en cours : le jeu s'en occupe, je reprends apr\u{e8}s"elseif not
eI then eK='Tout est fini'elseif eI.zone~=eH.zone then eK='En route vers '..((dN
[eI.zone]or{}).DisplayName or eI.zone)elseif dq.target then eK="J'attaque "..
tostring(dq.target._config.DisplayName)else eK=
"J'attends que la cible r\u{e9}apparaisse"end if dq.prog and dq.rolling and dN[
eH.zone]then eK..='   \u{b7}   Tirages : '..dq.rolling end en.Text=eK for eL,eM
in eG do eM.Text=dq.journal[#dq.journal+1-eL]or(eL==1 and"Rien pour l'instant"or
'')end eq.Text=eI and((dN[eI.zone]or{}).DisplayName or eI.zone)..'  \u{b7}  '..(
eI.of and'Mission '..eI.stage..' / '..eI.of or eI.name)or'Tout est fini'es.Text=
eI and'\u{c0} tuer : '..eI.what or'Plus rien \u{e0} faire ici sur ce compte.'er.
Text=eI and math.min(eI.have,eI.need)..' / '..eI.need or''eu.Size=n(eI and 446*
math.clamp(eI.have/eI.need,0,1)or 446,7)local eL=dq.prog and eI and tostring(eI.
line)..tostring(eI.stage)..tostring(eI.diff)..tostring(eI.name)if eL~=dq.paceKey
then dq.paceKey=eL dq.paceAt=os.clock()dq.paceFrom=eI and eI.have or 0 end local
eM=eI and eI.have-dq.paceFrom or 0 ev.Text=not eL and''or eM>0 and
'Encore environ '..ap((os.clock()-dq.paceAt)/eM*(eI.need-eI.have))..
' \u{e0} ce rythme'or'Je mesure le rythme\u{2026}'local eN=(eH.Missions or{}).
Finished or{}for eO,eP in ew do local eQ=0 for eR,eS in eP.dots do local eT=eN[
eP.w.lineId..'_'..eR]~=nil if eT then eQ+=1 end l.bind(eS,'BackgroundColor3',eT
and o or'34425A')end local eR=dJ(eP.w.zone)eP.state.Text=eQ==#eP.dots and
'Termin\u{e9}'or eR and eQ..' / '..#eP.dots or'Verrouill\u{e9}'l.bind(eP.state,
'TextColor3',eQ==#eP.dots and o or r)l.bind(eP.name,'TextColor3',eR and q or r)
end end end local ek=cH[9]a8(ek,'Modes de jeu',
[[Raids et donjons. Classe-les, l'auto rejoint le premier disponible.]])local el
=require(d.Shared.Packages.Events)local em=require(ad.AutoGamemodesConfig)local
en=a6(ek,152,292)do local eo=t(ek,0,62,467,46,'141A2C')az(eo,'2B3858',0.5)w(eo,
16,5,330,22,"Tuer les mobs \u{e0} l'int\u{e9}rieur",q,15)w(eo,16,26,330,18,
'Va de mob en mob et tape, dans les raids et donjons',r,11)local ep=x(eo,349,8,
104,'',function()dq.modes=not dq.modes end)function l.drawModes()l.flip(ep,'',dq
.modes)end local eq=require(ad.Player.AutoAttackConfig)local er,es,et,eu,ev=0,0,
0,nil,nil _(game:GetService('RunService').Heartbeat,function(ew)local ex=e:get(
'zone')local ey=b.Character and b.Character:FindFirstChild('HumanoidRootPart')if
not dq.modes or dq.broken.farm or dN[ex]or not ey then eu=nil ev=ex return end
local ez,eA=os.clock(),ey.Position if ev~=ex or not eu or(eA-eu).Magnitude>40
then et=ez+0.5 end ev=ex eu=eA er+=ew if er<0.25 or ez<et then return end er=0
local eB=(eq.GetStat('Radius',e:get('AutoAttack.Radius')or 1)or 12)*0.85 local
eC,eD for eE,eF in ds.GetAllEnemies()do if eF._alive and not eF._destroyed and
eF._root then local eG=(eF._root.Position-eA).Magnitude if not eD or eG<eD then
eC,eD=eF,eG end end end if not eC or eD>700 then dq.modeWhy=eC and'loin '..math.
floor(eD)or'aucun mob'return end if eD>eB then local eE=eC._root.Position local
eF=dq.ground(eE+Vector3.new(0,0,4))if not eF or math.abs(eF.Y-eE.Y)>20 then dq.
modeWhy=eF and'hauteur '..math.floor(eF.Y-eE.Y)or'sol pas charg\u{e9}'return end
ey.CFrame=CFrame.lookAt(eF,Vector3.new(eE.X,eF.Y,eE.Z))eu=eF end dq.modeWhy=
'tape'es=es%2+1 pcall(dr.Fire,dr,'combat/m1',es)end)end function dq.raidClock()
local eo=e:get('zone')if eo~='Raid'and eo~='ChristmasRaid'then return end local
ep,eq,er=pcall(function()local ep=c.Main.Hud.GamemodeViewer if not ep.Visible
then return end return tonumber(ep.Simple.Wave.Text.Value.Text:match('^(%d+)')),
tonumber(ep.Simple.Timer.Text.Value.Text:match('^(%d+)s$'))end)if ep then return
eq,er end end do for eo,ep in{{'leaveStuck','Sortir si bloqu\u{e9}'},{
'bestPlace','Meilleur lieu'},{'lateDrink','Potions \u{e0} la fin'}}do local eq=
x(ek,(eo-1)*157,112,150,'',function()k[ep[1] ]=not k[ep[1] ]end)eq.TextSize=12
local er=l.drawModes function l.drawModes()er()l.flip(eq,ep[2],k[ep[1] ])end end
local eo,ep,eq,er=0,0,nil,-100 task.spawn(function()while s.Parent do task.wait(
1)local es,et=dq.raidClock()if es and et and k.leaveStuck and not k.hold and not
dq.broken.raid then local eu=0 for ev,ew in ds.GetAllEnemies()do if ew._alive
and not ew._destroyed then eu+=ew._health or 0 end end local ev=os.clock()if es
~=eq then eq=es eo=ev ep=eu end if eu>ep then ep=eu eo=ev end if et<=30 and ev-
eo>=15 and eu>0 and eu>(ep-eu)/(ev-eo)*et*1.3 and ev-er>30 and firesignal then
er=ev dq.say('Vague '..es..' impossible, je sors du raid')pcall(function()local
ew=c.Main.Confirmation if ew.Visible then return end firesignal(c.Main.Hud.
GamemodeViewer.Simple.Leave.Button.Activated)for ex=1,20 do task.wait(0.1)if ew.
Visible and ew.Popup.Title.Text:match('^Leave')then task.wait(0.3)firesignal(ew.
Popup.Buttons.Confirm.Button.Activated)return end end end)end else eq=nil end
end end)end en.AutomaticCanvasSize=Enum.AutomaticSize.Y local eo={}local ep={[''
]=r,join=o,start='78FF9A'}local eq={['']='Ignor\u{e9}',join='Auto rejoindre',
start='Auto lancer'}local function er()return e:get('AutoGamemodes')or{}end
local function es()for et,eu in eo do eu.card:Destroy()end table.clear(eo)local
et=e:get('Missions.Finished')or{}for eu,ev in em:GetOrdered(nil)do local ew=ev.
ReferenceZone and not require(ad.ZoneProgression):IsUnlocked(ev.ReferenceZone,et
)local ex=t(en,0,0,467,86,'141A2C')az(ex,'2B3858',0.5)local ey=t(ex,12,12,62,62,
'0E1322','ImageLabel')ey.Image=ev.Icon or''ey:FindFirstChildOfClass('UICorner').
CornerRadius=UDim.new(0,10)local ez=w(ex,84,10,40,26,'',o,15)ez.FontFace=l.bold
w(ex,118,10,250,26,ev.Title,q,16)local eA=a4(ex,300,10,155,26,'',r,12)local eB=
t(ex,118,44,230,6,'232E45')local eC=t(eB,0,0,1,6,o)local eD=x(ex,118,54,124,'',
function()end)if not ew then l.select(eD,function()local eE={}for eF,eG in ev.
Modes do table.insert(eE,{eq[eG]or eG,eG})end return eE end,function(eE)pcall(el
.Fire,el,'autoGamemodes/setMode',ev.Id,eE)end)end eD.TextSize=12 local eE if ev.
MaxProgress then eE=t(ex,250,54,102,30,'0E1322','TextBox')eE.PlaceholderText=
'Quitter \u{e0} '..tostring(ev.ProgressField)eE.FontFace=l.medium eE.
TextXAlignment=Enum.TextXAlignment.Left eE.Text=''eE.TextColor3=m(q)eE.
PlaceholderColor3=m(r)eE.TextSize=12 eE.ClearTextOnFocus=false j('UIPadding',eE,
{PaddingLeft=UDim.new(0,8)})eE.FocusLost:Connect(function()pcall(el.Fire,el,
'autoGamemodes/setLeave',ev.Id,tonumber(eE.Text)or 0)end)end local eF=x(ex,398,
48,30,'\u{25b2}',function()pcall(el.Fire,el,'autoGamemodes/move',ev.Id,-1)end)
local eG=x(ex,434,48,30,'\u{25bc}',function()pcall(el.Fire,el,
'autoGamemodes/move',ev.Id,1)end)eF.TextSize=12 eG.TextSize=12 if ew then ex.
BackgroundTransparency=0.5 ey.ImageTransparency=0.6 eA.Text='Verrouill\u{e9}'end
eo[ev.Id]={cfg=ev,card=ex,icon=ey,rank=ez,prog=eA,fill=eC,track=eB,modeBtn=eD,
leave=eE,locked=ew}end end es()function l.drawGames(et)l.drawModes()local eu=er(
)local ev,ew=eu.Order,{}local ex=0 for ey,ez in em:GetOrdered(ev)do if eo[ez.Id]
then ex+=1 ew[ez.Id]=ex end end for ey,ez in eo do ez.card.LayoutOrder=ew[ey]or
99 ez.rank.Text='#'..(ew[ey]or'-')if not ez.locked then local eA=(eu.Mode or{})[
ez.cfg.Id]or''ez.modeBtn.Text=eq[eA]or eA a5(ez.modeBtn,eA~='')ez.modeBtn.
TextColor3=m(ep[eA]or q)local eB=0 if ez.cfg.Id=='Raid'then eB=et.Gamemodes.Raid
.BestWave or 0 elseif ez.cfg.Id=='ChristmasRaid'then eB=(et.Gamemodes.
ChristmasRaid or{}).BestWave or 0 else eB=(et.Gamemodes.Dungeon.Phases or{})[ez.
cfg.Title:match('^(%a+)')]or 0 end local eC=ez.cfg.MaxProgress or 50 ez.prog.
Text=(ez.cfg.ProgressField or'Record')..'  '..eB..' / '..eC ez.fill.Size=n(math.
clamp(230*eB/eC,2,230),6)if ez.leave and not ez.leave:IsFocused()then local eD=(
eu.Leave or{})[ez.cfg.Id]ez.leave.Text=typeof(eD)=='number'and tostring(eD)or''
end end end end j('UIListLayout',en,{Padding=UDim.new(0,8),SortOrder=Enum.
SortOrder.LayoutOrder})j('UIPadding',en,{PaddingBottom=UDim.new(0,8)})do local
et=cH[11]a8(et,'Automatisation',
'R\u{e9}clame et \u{e9}quipe tout seul. R\u{e9}glages du jeu, partag\u{e9}s avec son menu.'
)local eu=require(d.Shared.Packages.Events)local ev={}for ew,ex in{{'autoRankup'
,'Mont\u{e9}e de rang','Rang up d\u{e8}s que le Power suffit'},{
'autoDailyRewards','R\u{e9}compenses quotidiennes',
'R\u{e9}clame la r\u{e9}compense du jour'},{'autoPlaytimeRewards',
'R\u{e9}compenses de temps','R\u{e9}clame les paliers de temps de jeu'},{
'autoAchievements','Succ\u{e8}s','R\u{e9}clame les succ\u{e8}s termin\u{e9}s'},{
'autoBattlepass','Battlepass','R\u{e9}clame les paliers du battlepass'},{
'autoClaimChests','Coffres','Ouvre les coffres pr\u{ea}ts'}}do local ey=t(et,0,
58+(ew-1)*52,478,46,'141A2C')az(ey,'2B3858',0.5)w(ey,16,5,320,22,ex[2],q,15)w(ey
,16,26,330,18,ex[3],r,11)local ez=x(ey,360,8,104,'',function()pcall(eu.Fire,eu,
'settings/set',ex[1],e:get('Settings.'..ex[1])~=true)end)ev[ew]={key=ex[1],btn=
ez}end local ew=t(et,0,370,478,46,'141A2C')az(ew,'2B3858',0.5)w(ew,16,5,320,22,
'Prestige',q,15)local ex=w(ew,16,26,330,18,'',r,11)local ey=x(ew,360,8,104,'',
function()dq.prestige=not dq.prestige end)local ez=require(ad.Player.LevelConfig
)function dq.doPrestige()local eA=require(d.Client.UI.InterfaceManager)local eB=
c.Main.Confirmation if not firesignal or eA:getDisplayingUi()or eB.Visible then
return false end local function eC()return e:get('LevelUp.Prestige')or 0 end
local eD=eC()eA:openUi('Prestige')task.wait(1.5)local eE,eF=pcall(function()
firesignal(c.Main.Container.Prestige.Prestige.Button.Activated)for eE=1,40 do
task.wait(0.1)if eC()>eD then break end if eB.Visible then task.wait(0.3)local
eF=false for eG,eH in eB:GetDescendants()do if eH:IsA('TextLabel')and eH.Text:
lower():find('prestige')then eF=true end end firesignal(eB.Popup.Buttons[eF and
'Confirm'or'Cancel'].Button.Activated)task.wait(2)break end end end)pcall(
function()eA:closeUi('Prestige')end)if not eE then error(eF,0)end return eC()>eD
end task.spawn(function()while s.Parent do task.wait(10)local eA=dq.prestige and
e:get('LevelUp')if eA and(eA.Prestige or 0)<ez.MAX_PRESTIGE and eA.Level>=ez.
MAX_LEVEL+(eA.Prestige or 0)*ez.LEVELS_PER_PRESTIGE then local eB,eC=pcall(dq.
doPrestige)if eB and eC then dq.say('Prestige '..e:get('LevelUp.Prestige')..
' fait !')l.event(1,'Prestige fait')else l.event(3,
'Prestige pas pass\u{e9}, je r\u{e9}essaie'..(eB and''or' : '..tostring(eC)))
task.wait(50)end end end end)x(et,0,424,234,
'\u{c9}quiper les meilleures \u{e9}p\u{e9}es',function()pcall(eu.Fire,eu,
'swords/equipBest')end)x(et,244,424,234,'Rang up maintenant',function()pcall(eu.
Fire,eu,'rankup/power')end)function l.drawAuto(eA)local eB=eA.LevelUp or{}local
eC=eB.Prestige or 0 l.flip(ey,'',dq.prestige)ex.Text=eC>=ez.MAX_PRESTIGE and
'Prestige maximum atteint'or'D\u{e8}s le niveau '..ez.MAX_LEVEL+eC*ez.
LEVELS_PER_PRESTIGE..' (tu es '..tostring(eB.Level)..') : repart au niveau 1'for
eD,eE in ev do local eF=(eA.Settings or{})[eE.key]==true l.flip(eE.btn,'',eF)end
end end do local et=cH[12]a8(et,'Invocation',
'Invoque et auto-fuse tes champions par zone.')local eu=require(d.Shared.
Packages.Events)local ev=require(ad.Player.ChampionsGachaConfig)local ew=
require(d.Client.UI.ChampionsManager)local ex=require(ad.Player.ChampionsConfig)
local ey=ex.AUTO_FUSE_TARGET_LIMIT or 3 local ez=require(ad.Zones).Directory
local eA={}for eB,eC in ev.Zones do local eD=ez[eB]table.insert(eA,{key=eB,name=
eD and eD.DisplayName or eB,order=eD and eD.Order or 50,cost=eC.Cost,champs=eC.
Champions})end table.sort(eA,function(eB,eC)return eB.order==eC.order and eB.key
<eC.key or eB.order<eC.order end)local eB={zi=1,cards={},track={},auto=false,
clock=0}local function eC()local eD=eA[eB.zi]pcall(eu.Fire,eu,'champions/spin',
'single',eD.key)end local eD=x(et,0,50,344,'',function()end)l.select(eD,function
()local eE={}for eF,eG in eA do eE[eF]={eG.name,eF}end return eE end,function(eE
)eB.zi=eE eB.auto=false end)x(et,352,50,126,'Menu du jeu',function()local eE=eA[
eB.zi]local eF=pcall(function()require(d.Client.UI.InterfaceManager):openUi(eE.
key=='christmasvillage'and'ChampionsSummonChristmas'or'ChampionsSummon',nil,{
Zone=eE.key})end)if eF then u.Visible=false end end)local eE=x(et,0,86,234,
'Invoquer \u{d7} 1',function()eC()end)l.primary(eE)local eF=x(et,244,86,234,'',
function()eB.auto=not eB.auto end)local eG={Mythic=true,Secret=true}local 
function eH(eI)local eJ=e:get()local eK=eJ.ChampionAutoActions or{}local eL for
eM,eN in eJ.Equipped.Champions or{}do local eO=eN and eJ.Inventory.Champions[eM]
if eO then eL=math.min(eL or math.huge,ex.GetEffectiveMultiplier(eJ,eO))end end
local function eM(eN)if not eL then return true end local eO,eP=pcall(ex.
GetEffectiveMultiplier,eJ,{Id=eN,Level=1,Exp=0})return eO and eP>eL end for eN,
eO in eA do for eP,eQ in eO.champs do local eR=eQ.Drop if eR then local eS=(eG[
eQ.Rarity and eQ.Rarity.Name]or eM(eR.Id))and'Lock'or'Fuse'if eK[eR.Id]~=eS then
pcall(eu.Fire,eu,'champions/setAutoAction',eR.Id,eS)end end end end local eN=eI
and{key=eI}or eA[eB.zi]local eO={}for eP,eQ in eJ.Inventory.Champions or{}do if
ex.CanReceiveAutoFuse(eQ,eN.key)then table.insert(eO,{guid=eP,mult=ex.
GetEffectiveMultiplier(eJ,eQ)})end end table.sort(eO,function(eP,eQ)return eP.
mult>eQ.mult end)local eP={}for eQ=1,ey do eP[eQ]=eO[eQ]and eO[eQ].guid or false
end pcall(eu.Fire,eu,'champions/setAutoFuseTargets',eP,eN.key)end dq.fuse=eH
local eI=x(et,0,120,234,'',function()eB.autoEquip=not eB.autoEquip if eB.
autoEquip then pcall(ew.EquipBest)end end)local eJ=x(et,244,120,234,'',function(
)eB.autoFuse=not eB.autoFuse if eB.autoFuse then pcall(eH)end end)_(game:
GetService('RunService').Heartbeat,function(eK)eB.eqClock=(eB.eqClock or 0)+eK
if eB.eqClock<3 then return end eB.eqClock=0 if eB.autoEquip then pcall(ew.
EquipBest)end if eB.autoFuse then pcall(eH)end end)_(game:GetService(
'RunService').Heartbeat,function(eK)if not(eB.auto and cD.Visible and et.Visible
)then return end eB.clock+=eK if eB.clock<0.4 then return end eB.clock=0 local
eL=eA[eB.zi]local eM=eL.cost and eL.cost.Amount or 0 local eN=eL.cost and eL.
cost.Type if eN and(e:get(eN)or 0)>=eM then eC()end end)local eK=x(et,0,154,478,
'',function()pcall(eu.Fire,eu,'settings/set','showGachaDrops',e:get(
'Settings.showGachaDrops')==false)end)local eL=w(et,0,190,478,20,'',cA,12)local
eM=a6(et,212,262)local eN={'','Fuse','Lock','Sell'}local eO={Fuse=o,Lock=
'7FC4FF',Sell='F4C579'}local eP={Fuse='Fuse',Lock='Garder',Sell='Vendre'}local
eQ function l.drawSummon(eR)local eS=eA[eB.zi]eD.Text=eS.name local eT=eS.cost
and eS.cost.Amount or 0 local eU=eS.cost and eS.cost.Type local eV=eU and(eR[eU]
or 0)or 0 local eW=eT>0 and math.floor(eV/eT)or 0 local eX=os.clock()local eY=eB
.track[eU]local eZ if eY and eV>=eY.have then local e_=eX-eY.t0 if e_>=5 then eZ
=(eV-eY.have)/e_*3600 end else eB.track[eU]={have=eV,t0=eX}end local e_=eB.auto
and eT>0 and eV<eT l.flip(eF,e_ and'Auto  \u{b7}  attend la monnaie'or
'Invocation auto',eB.auto)local e0=(eR.Settings or{}).showGachaDrops==false l.
flip(eK,"Masquer l'animation d'invocation",e0)l.flip(eI,
'\u{c9}quiper les meilleurs',eB.autoEquip)l.flip(eJ,'Fusion auto',eB.autoFuse)
local e1=eZ and eT>0 and eZ/eT or nil eL.Text=ac(eV)..' '..tostring(eU)..
'    \u{b7}    '..ac(eT)..' / invocation    \u{b7}    '..eW..' restantes'..(e1
and('    \u{b7}    '..math.floor(e1)..' / h')or'')if eQ~=eS.key then eQ=eS.key
for e2,e3 in eM:GetChildren()do if e3:IsA('GuiObject')then e3:Destroy()end end
eB.cards={}local e2=0 for e3,e4 in eS.champs do local e5=e4.Drop if e5 then e2+=
1 local e6='A5ABBE'local e7=e4.Rarity if e7 and typeof(e7.CustomColorSequence)==
'ColorSequence'then local e8=e7.CustomColorSequence.Keypoints local e9=e8[math.
ceil(#e8/2)].Value e6=string.format('%02X%02X%02X',e9.R*255,e9.G*255,e9.B*255)
end local e8=t(eM,2+((e2-1)%3)*156,2+((e2-1)//3)*132,148,124,'141A2C')az(e8,e6,
0.2).Thickness=1.6 local e9=t(e8,50,22,48,48,e6,'ImageLabel')e9.
BackgroundTransparency=0.82 e9.Image=e5.Icon or''local fa=w(e8,4,5,140,14,string
.upper(tostring(e7 and e7.Name or'')),e6,10)fa.TextXAlignment=Enum.
TextXAlignment.Center fa.FontFace=l.bold local fb=w(e8,4,72,140,18,e5.Name or e5
.Id,e6,12)fb.TextXAlignment=Enum.TextXAlignment.Center local fc=x(e8,10,92,128,
'',function()local fc=(e:get('ChampionAutoActions')or{})[e5.Id]or''local fd=
table.find(eN,fc)or 1 pcall(eu.Fire,eu,'champions/setAutoAction',e5.Id,eN[fd%#eN
+1])end)fc.TextSize=12 fc.Size=n(128,25)eB.cards[e2]={id=e5.Id,btn=fc}end end eM
.CanvasSize=n(0,math.ceil(e2/3)*132)end local e2=eR.ChampionAutoActions or{}for
e3,e4 in eB.cards do local e5=e2[e4.id]or''e4.btn.Text=e5==''and'Toucher : Fuse'
or eP[e5]e4.btn.BackgroundColor3=m(eO[e5]or'232E45')e4.btn.
BackgroundTransparency=e5==''and 0.4 or 0.84 e4.btn.TextColor3=m(eO[e5]or r)end
end end do local et=cH[14]a8(et,'Marchand',
"Coche ce que SGHub ach\u{e8}te \u{e0} chaque stock, et ce qu'il boit pour toi."
)local eu=require(ad.Player.MerchantConfig)local ev=require(ad.Items).Directory
local ew=require(d.Client.UI.InterfaceManager)local ex=game:GetService(
'HttpService')local ey='Pulse-'..b.UserId..'.json'local ez,eA=pcall(function()
return ex:JSONDecode(readfile(ey))end)if not ez or type(eA)~='table'then eA={}
end k.merch=type(eA.merch)=='table'and eA.merch or k.merch or{}k.drink=type(eA.
drink)=='table'and eA.drink or k.drink or{}dq.prog=eA.prog==true dq.progEquip=eA
.equip==true dq.noSpend=eA.noSpend==true dq.summon=eA.summon==true dq.started=eA
.started==true dq.modes=eA.modes==true dq.hunter=eA.hunter==true dq.prestige=eA.
prestige==true if type(eA.farm)=='table'then for eB,eC in{'on','quests','ach',
'bpq'}do dq[eC]=eA.farm[eC]==true end if type(eA.farm.picked)=='table'then for
eB,eC in eA.farm.picked do if type(eB)=='string'and eC==true then dq.picked[eB]=
true end end end end local eB={on=eA.on==true,use=eA.use==true,status='',tried={
},cells={},drinks={},nextUse=0}aa.merchant=eB local function eC(eD,eE)return(eE.
CurrencyIsItem and eD.Inventory.Items[eE.Currency]or not eE.CurrencyIsItem and
eD[eE.Currency])or 0 end local function eD(eE,eF)local eG=eu.GetRestockId(eF,
workspace:GetServerTimeNow())local eH=eE.Merchant or{}local eI=(eH.Restocks or{}
)[eF]==eG and(eH.Bought or{})[eF]or{}local eJ={}for eK,eL in eu.GetStock(eF,eG)
do if eL.Stock then eJ[eL.Item]={slot=eK,cost=eL.Cost,amount=eL.Amount,left=eL.
Stock-(eI[eK]or eI[tostring(eK)]or 0)}end end return eJ,eG end local function eE
(eF,eG)local eH=os.clock()while os.clock()-eH<eF do if eG()then return true end
task.wait(0.1)end return false end local function eF(eG)firesignal(eG.Activated)
end local function eG(eH)return(eH:gsub('\u{a0}',' '):gsub('%s+',' '):gsub('^ ',
''):gsub(' $',''))end local eH local function eI()local eJ=c.Main local eK,eL=eJ
.Container.AmountSelector,eJ.Confirmation if not eK.Visible and not eL.Visible
then eH=nil return false end eH=eH or os.clock()if os.clock()-eH>15 then if eL.
Visible then eF(eL.Popup.Buttons.Cancel.Button)end if eK.Visible then eF(eK.
Buttons.Close.Button)end eH=nil end return true end local function eJ(eK)return
k.giftTo~=nil and eK.GiftingUser.Visible and eK.GiftingUser.Text:lower():find(
'(@'..k.giftTo:lower()..')',1,true)~=nil end local function eK(eL)if eJ(eL)then
return true end local eM=eL.GiftSelection if eL.GiftingUser.Visible then eF(eL.
Gift.Button)if not eE(2,function()return not eL.GiftingUser.Visible end)then
return false end end if not eM.Visible then eF(eL.Gift.Button)end local eN if
eE(4,function()eN=k.giftTo and eM.Gift.List.Scroll:FindFirstChild(k.giftTo:
lower())return eM.Visible and eN end)then eF(eN.Button)end local eO=eE(3,
function()return eJ(eL)end)if eM.Visible then eF(eM.Close)end return eO end
local function eL(eM,eN,eO,eP,eQ)local eR=c.Main.Container local eS,eT=eR.
Merchant,eR.AmountSelector if not eS.Visible then ew:openUi('Merchant')if not
eE(4,function()return eS.Visible end)then return false end task.wait(0.6)end eF(
eS.Tabs[eM].Button)local eU if not eE(3,function()eU=eS.Area.List:
FindFirstChild(tostring(eO.slot))return eS.Header.Title.Text==eu.Shops[eM].Title
and eU and eG(eU.Button.Group.Title.Text)==eG(ev[eN].DisplayName)end)then return
false end local eV=c.Main.Confirmation local eW=eG(ev[eN].DisplayName)local eX=
eC(e:get(),eu.Shops[eM])local function eY()local eZ=eD(e:get(),eM)[eN]return eZ
and eZ.left<eO.left or eQ and eC(e:get(),eu.Shops[eM])<=eX-eO.cost end local 
function eZ()if eQ then return eJ(eS)end return eB.on and not eS.GiftingUser.
Visible end if eQ and not eK(eS)then eB.status='Cadeau : '..tostring(k.giftTo)..
' introuvable dans la liste'return false end if not eZ()then return false end
eF(eU.Button)if not eE(3,function()return eT.Visible or eV.Visible or eY()end)
then return false end if eT.Visible then task.wait(0.3)eF(eT.Quick.Max.Button)
task.wait(0.3)local e_=eG(eT.Title.Text)local e0=e_==eW or e_==eW..' x'..eO.
amount if not eZ()or not e0 or eu.GetRestockId(eM,workspace:GetServerTimeNow())
~=eP then eF(eT.Buttons.Close.Button)return false end eF(eT.Buttons.Confirm.
Button)end if eu.Shops[eM].ConfirmPurchase and not eY()then if not eE(3,function
()return eV.Visible end)then return false end task.wait(0.3)local e_=eV:
FindFirstChild('Description',true)e_=e_ and{Text=eG(e_.Text)}if eQ then l.event(
3,'Cadeau : '..(e_ and e_.Text or'?'))end local e0=eQ and a:FindFirstChild(k.
giftTo)local e1=e_ and(eQ and e_.Text:match('^Gift ')and e_.Text:find(eW,1,true)
and e0 and(e_.Text:find(' to '..eG(e0.DisplayName)..' for ',1,true)or e_.Text:
find(' to '..e0.Name..' for ',1,true))or e_.Text:match('^Buy ')and(e_.Text:find(
' '..eW..' for ',1,true)or e_.Text:find(' '..eW..' x'..eO.amount..' for ',1,true
)))if not eZ()or not e1 then eF(eV.Popup.Buttons.Cancel.Button)return false end
eF(eV.Popup.Buttons.Confirm.Button)end return eE(5,eY)end local function eM()
local eN=c.Main.Container.Merchant local eO,eP,eQ=eN.Visible,false,false for eR,
eS in eB.on and eu.ORDER or{}do if eS=='BlackMarket'and k.giftTo then continue
end local eT=eu.IsUnlocked(eS,e:get('Missions.Finished')or{})if not eT and next(
k.merch[eS])then eQ=true end for eU in eT and k.merch[eS]or{}do local eV=e:get()
local eW,eX=eD(eV,eS)local eY=eW[eU]local eZ=eS..eU..eX if eB.on and eY and eY.
left>0 and not eB.tried[eZ]then if eC(eV,eu.Shops[eS])<eY.cost then eP=true else
local e_=ev[eU].DisplayName eB.status='Achat : '..e_ local e0,e1=pcall(eL,eS,eU,
eY,eX)if e0 and e1 then local e2=eD(e:get(),eS)[eU]eB.status='Achet\u{e9} : '..
e_..' \u{d7} '..(eY.left-(e2 and e2.left or 0))*eY.amount l.event(3,eB.status)
else eB.tried[eZ]=true eB.status='Achat rat\u{e9} : '..e_..
', je r\u{e9}essaie au prochain stock'l.event(3,eB.status)local e2=c.Main.
Container.AmountSelector if e2.Visible then eF(e2.Buttons.Close.Button)end local
e3=c.Main.Confirmation if e3.Visible then eF(e3.Popup.Buttons.Cancel.Button)end
end task.wait(0.5)end end end end local eR,eS='BlackMarket','PotionPower2'if k.
giftTo and not eu.IsUnlocked(eR,e:get('Missions.Finished')or{})then eQ=true
elseif k.giftTo then local eT,eU=eD(e:get(),eR)local eV,eW=eT[eS],'gift'..eU if
eV and eV.left>0 and not eB.tried[eW]then if not a:FindFirstChild(k.giftTo)then
eB.status=k.giftTo.." n'est pas dans ce serveur"elseif eC(e:get(),eu.Shops[eR])<
eV.cost then eP=true else local eX,eY=ev[eS].DisplayName,eV.left eB.status=
'Cadeau pour '..k.giftTo..'\u{2026}'local eZ,e_=pcall(eL,eR,eS,eV,eU,true)if eZ
and e_ then local e0=eD(e:get(),eR)[eS]eB.status='Offert \u{e0} '..k.giftTo..
' : '..eX..' \u{d7} '..math.max(1,eY-(e0 and e0.left or 0))dq.say(eB.status)else
eB.tried[eW]=true if not eB.status:find('introuvable')then eB.status=
'Cadeau rat\u{e9}, je r\u{e9}essaie au prochain stock'end local e0,e1=c.Main.
Container.AmountSelector,c.Main.Confirmation if e1.Visible then eF(e1.Popup.
Buttons.Cancel.Button)end if e0.Visible then eF(e0.Buttons.Close.Button)end end
l.event(3,eB.status)task.wait(0.5)if eN.GiftingUser.Visible then eF(eN.Gift.
Button)end end end end if not eO and eN.Visible then eF(eN.Close)end if eP and
not eB.status:find('adeau')and not eB.status:find('Offert')then eB.status=
"Pas assez de monnaie, j'attends"elseif eQ and eB.status==''then eB.status=
'Black Market verrouill\u{e9} (mission \u{e0} finir)'end end local function eN(
eO)local eP,eQ=c.Main.Container.Inventory,c.Main.Container.AmountSelector local
eR=c.Popups.ItemPopup local eS=eG(ev[eO].DisplayName)local eT=e:get().Inventory.
Items[eO]or 0 if not eP.Visible then ew:openUi('Inventory')if not eE(4,function(
)return eP.Visible end)then return false end task.wait(0.6)end eF(eP.Tabs.Scroll
.Consumables.Button)local eU if not eE(3,function()eU=eP.List.Scroll:
FindFirstChild(eO)return eU~=nil end)then return false end task.wait(0.3)eF(eU.
Button)if not eE(3,function()if not eR.Visible then return false end for eV,eW
in eR:GetDescendants()do if eW:IsA('TextLabel')and eW.Name=='Title'and eG(eW.
Text)==eS then return true end end return false end)then return false end eF(eR.
Action.Button)local function eV()return(e:get().Inventory.Items[eO]or 0)<eT end
if not eE(3,function()return eQ.Visible or eV()end)then return false end if eQ.
Visible then task.wait(0.3)if not eB.use or eG(eQ.Title.Text)~=eS or eQ.Amount.
Text~='1x'then eF(eQ.Buttons.Close.Button)return false end eF(eQ.Buttons.Confirm
.Button)end return eE(5,eV)end local function eO()if os.clock()<eB.nextUse then
return end local eP,eQ=dq.raidClock()local eR=eQ and eQ<=40 local eS,eT={},{}for
eU,eV in am do if(al:GetRemaining(eV._id)or 0)>3 or al:IsWaiting(eV._id)then eT[
eV.Stat]=true end local eW=k.lateDrink and(eV.Stat=='Damage'or eV.Stat=='Divine'
)and not eR if not eW and k.drink[eV._id]and(e:get().Inventory.Items[eV._id]or 0
)>0 and(not eS[eV.Stat]or eV.Tier>eS[eV.Stat].Tier)then eS[eV.Stat]=eV end end
local eU=c.Main.Container.Inventory local eV=eU.Visible for eW,eX in eS do if eB
.use and not eT[eW]then local eY,eZ=pcall(eN,eX._id)local e_=eY and eZ eB.status
=(e_ and'Bue : 'or'Pas pu boire : ')..eX.DisplayName l.event(3,eB.status)if not
e_ then eB.nextUse=os.clock()+60 local e0,e1=c.Main.Container.AmountSelector,c.
Popups.ItemPopup if e0.Visible then eF(e0.Buttons.Close.Button)end if e1.Visible
then eF(e1.Close.Button)end end task.wait(0.5)end end if not eV and eU.Visible
then eF(eU.Close)end end local function eP(eQ)if not firesignal then eB.status=
"Ton ex\u{e9}cuteur n'a pas firesignal, impossible"return end eB[eQ]=not eB[eQ]
eB.status=''eB.nextUse=0 table.clear(eB.tried)end local eQ=x(et,0,58,150,'',
function()eP('on')end)local eR=x(et,158,58,150,'',function()eP('use')end)local 
function eS(eT)table.clear(k.drink)for eU,eV in eB.pools do table.clear(k.merch[
eU])for eW in eV do if eT and ev[eW].Stat==eT then k.merch[eU][eW]=true k.drink[
eW]=true end end end end x(et,316,58,86,'Que Power',function()eS('Power')end)x(
et,410,58,68,'Aucune',function()eS()end)local eT=w(et,0,94,478,22,'',cA,12)eB.
pools={}local eU={}for eV,eW in eu.Shops do k.merch[eV]=k.merch[eV]or{}local eX=
{}local function eY(eZ)for e_,e0 in eZ do if type(e0)=='table'then eY(e0)end for
e1,e2 in{e_,e0}do if type(e2)=='string'and e2:match('^Potion')and ev[e2]and ev[
e2].Stat then eX[e2]=true eU[e2]=true end end end end eY(eW.Pools)eB.pools[eV]=
eX end local eV={}for eW in eU do table.insert(eV,eW)end table.sort(eV,function(
eW,eX)local eY,eZ=ev[eW].Stat=='Power',ev[eX].Stat=='Power'if eY~=eZ then return
eY end return eW<eX end)local eW=x(et,0,116,152,'',function()end)eW.Size=n(152,
24)eW.TextSize=11 l.select(eW,function()local eX={{'Offrir \u{e0} : personne',
nil}}for eY,eZ in a:GetPlayers()do if eZ~=b then table.insert(eX,{
'Offrir \u{e0} : '..eZ.Name,eZ.Name})end end return eX end,function(eX)k.giftTo=
eX table.clear(eB.tried)end)local eX={}for eY,eZ in eu.ORDER do eX[eZ]=w(et,160+
(eY-1)*102,118,100,22,'',r,11)end w(et,364,118,100,22,'Boire',r,11)local eY=a6(
et,144,298)eY.CanvasSize=n(0,#eV*48)for eZ,e_ in eV do local e0=t(eY,0,(eZ-1)*48
,468,42,'141A2C')az(e0,'2B3858',0.5)w(e0,12,3,144,20,ev[e_].DisplayName,q,14)w(
e0,12,22,144,17,ev[e_].Short or'',r,11)for e1,e2 in eu.ORDER do if eB.pools[e2][
e_]then local e3=x(e0,160+(e1-1)*102,6,98,'',function()k.merch[e2][e_]=not k.
merch[e2][e_]or nil end)e3.TextSize=11 table.insert(eB.cells,{b=e3,shop=e2,id=e_
})end end local e1=x(e0,364,6,98,'',function()k.drink[e_]=not k.drink[e_]or nil
end)e1.TextSize=11 table.insert(eB.drinks,{b=e1,id=e_})end function l.
drawMerchant(eZ)l.flip(eQ,'Achat auto',eB.on)l.flip(eR,'Boire auto',eB.use)eW.
Text='Offrir \u{e0} : '..(k.giftTo or'personne')for e_,e0 in eB.drinks do local
e1=al:GetRemaining(e0.id)or 0 e0.b.Text=(k.drink[e0.id]and'\u{2713} 'or'')..(e1>
0 and ap(e1)or ac(eZ.Inventory.Items[e0.id]or 0)..' en sac')a5(e0.b,k.drink[e0.
id]==true)end local e_=workspace:GetServerTimeNow()eT.Text=
'Nouveau stock : Gold '..ap(math.ceil(eu.GetTimeLeft('Merchant',e_)))..
' \u{b7} Diamants '..ap(math.ceil(eu.GetTimeLeft('BlackMarket',e_)))..(eB.status
~=''and'   \u{b7}   '..eB.status or'')local e0={}for e1,e2 in eu.ORDER do e0[e2]
=eD(eZ,e2)local e3=eu.Shops[e2]eX[e2].Text=ac(eC(eZ,e3))..' '..(e3.CurrencyName
=='Gold Bars'and'Gold'or'Diamants')end for e1,e2 in eB.cells do local e3=k.merch
[e2.shop][e2.id]==true local e4=e0[e2.shop][e2.id]e2.b.Text=(e3 and'\u{2713} 'or
'')..(e4 and(e4.left>0 and e4.left..' \u{e0} '..ac(e4.cost)or'\u{c9}puis\u{e9}')
or'Pas en stock')a5(e2.b,e3)end end local eZ task.spawn(function()while s.Parent
do local e_=ex:JSONEncode({ui={style=k.style,tint=k.tint,fade=k.fade,curve=k.
curve,plain=k.plain,hud=k.hud,zoom=k.zoom,orb=k.orb,chip=k.chip,cam=k.cam,hook=k
.hook,hookFor=k.hookFor,eco=k.eco,profile=k.profile,rateBy=k.rateBy,hold=k.hold,
leaveStuck=k.leaveStuck,bestPlace=k.bestPlace,skipped=k.skipped,lateDrink=k.
lateDrink,hudShow=k.hudShow,gameVersion=k.gameVersion,giftTo=k.giftTo,rushModes=
k.rushModes,basics=k.basics,xmasAt=k.xmasAt,key=k.key.Name},farm={on=dq.on==true
,quests=dq.quests==true,ach=dq.ach==true,bpq=dq.bpq==true,picked=dq.picked},
modes=dq.modes==true,hunter=dq.hunter==true,prestige=dq.prestige==true,prog=dq.
prog==true,equip=dq.progEquip==true,noSpend=dq.noSpend==true,summon=dq.summon==
true,started=dq.started==true,on=eB.on,use=eB.use,merch=k.merch,drink=k.drink})
if e_~=eZ then eZ=e_ pcall(writefile,ey,e_)end local e0=k.giftTo and not k.hold
and firesignal if(eB.on or eB.use or e0)and not dq.broken.shop and not eI()then
local e1,e2=pcall(function()if eB.on or e0 then eM()end if eB.use then eO()end
end)if not e1 then eB.status='Erreur, je r\u{e9}essaie'l.event(3,'Marchand : '..
tostring(e2))end end task.wait(5)end end)end do local et=game:GetService(
'HttpService')local eu=require(ad.Gamemodes.Dungeon)local ev={'facile','moyen',
'difficile'}local ew=request or http_request dq.alert=nil k.hookFor=type(k.
hookFor)=='table'and k.hookFor or{stuck=true,rare=true,world=true}local ex={}
function dq.tell(ey,ez)if k.hook and ew and(ey=='test'or k.hookFor[ey])and#ex<10
then table.insert(ex,(k.anon and''or'**'..b.Name..'** : ')..ez)end end local ey=
''task.spawn(function()while s.Parent do local ez=ex[1]if ez and k.hook then
table.remove(ex,1)local eA,eB=pcall(ew,{Url=k.hook,Method='POST',Headers={[
'Content-Type']='application/json'},Body=et:JSONEncode({username='SGHub',content
=ez,allowed_mentions={parse={}}})})local eC=eA and type(eB)=='table'and eB.
StatusCode or 0 ey=eC>=200 and eC<300 and'Dernier message envoy\u{e9} \u{e0} '..
os.date('%H:%M')or'Discord a refus\u{e9} le message ('..tostring(eC)..
'), v\u{e9}rifie le lien'end task.wait(3)end end)local ez=w(l.chip,14,92,204,16,
'',r,11)l.chip.Size=n(232,114)local function eA()local eB=math.floor(workspace:
GetServerTimeNow())%3600 local eC,eD for eE,eF in eu.PHASES do for eG,eH in eF.
START_TIMES do local eI=(eH*60-eB)%3600 if 3600-eI<eu.JOIN_TIME then return
'Donjon '..(ev[eE]or eF.Name)..' ouvert'end if not eC or eI<eC then eC,eD=eI,ev[
eE]or eF.Name end end end return eC and string.format('Donjon %s dans %02d:%02d'
,eD,eC//60,eC%60)or''end local eB=x(l.chip,14,112,204,'',function()dq.pause(not
k.hold)end)eB.Size=n(204,24)eB.TextSize=12 l.chip.Size=n(232,144)local eC={'on',
'prog','bpq','quests','ach','modes','hunter'}function dq.pause(eD)if eD==(k.hold
~=nil)then return end local eE=aa.merchant if eD then local eF={farm={},gm={},
buy=eE.on,use=eE.use}for eG,eH in eC do eF.farm[eH]=dq[eH]==true dq[eH]=false
end for eG,eH in(e:get('AutoGamemodes')or{}).Mode or{}do if eH~=''then eF.gm[eG]
=eH end end eE.on=false eE.use=false k.hold=eF dq.pin=nil dq.spot=nil dq.target=
nil dq.eyeOff()else local eF=k.hold k.hold=nil for eG,eH in eC do if eF.farm[eH]
then dq[eH]=true end end eE.on=eE.on or eF.buy eE.use=eE.use or eF.use dq.
progGoal=dq.prog and dP()or nil end local eF=eD and k.hold.gm or nil dq.gmQueue=
dq.gmQueue or{}if eD then for eG in eF do dq.gmQueue[eG]=''end else for eG,eH in
dq.heldModes or{}do dq.gmQueue[eG]=eH end end dq.heldModes=eF dq.fresh=true dq.
say(eD and'Pause : tout est arr\u{ea}t\u{e9}'or'Reprise')end dq.heldModes=k.hold
and k.hold.gm task.spawn(function()local eD while s.Parent do task.wait(2)if dq.
prog and not eD then u.Visible=false end eD=dq.prog end end)local eD={
'autoRankup','autoAttack','autoClick','autoAbilities','autoStatsOnEquipBest',
'autoEquipAccessory','autoEquipAvatar','autoAchievements','autoDailyRewards',
'autoPlaytimeRewards','autoBattlepass','autoClaimChests','autoDailyQuest'}
function dq.basics()if not dq.prog or k.basics then return end for eE=1,3 do
local eF=0 for eG,eH in eD do if(e:get('Settings')or{})[eH]==false then eF+=1
pcall(dr.Fire,dr,'settings/set',eH,true)task.wait(0.4)end end if eF==0 then
break end task.wait(1)end local eE=require(d.Client.UI.InterfaceManager)if
firesignal and next(e:get('LevelUp.Auto')or{})==nil then if eE:getDisplayingUi()
then return end local eF=c.Main.Container.Stats eE:openUi('Stats')task.wait(1.2)
local eG=eF.List:FindFirstChild('Power')if eG then firesignal(eG.Controls.Auto.
Button.Activated)task.wait(1)end pcall(function()eE:closeUi('Stats')end)end dq.
say('R\u{e9}glages auto du jeu allum\u{e9}s')k.basics=true end task.spawn(
function()while s.Parent do task.wait(5)local eE,eF=pcall(dq.basics)if not eE
then l.event(3,'R\u{e9}glages auto : '..tostring(eF))end end end)function dq.
inbox()local eE=require(d.Client.UI.InterfaceManager)if not firesignal or eE:
getDisplayingUi()then return false end local eF=c.Main.Container.Inbox local 
function eG()local eH=0 for eI,eJ in eF.box.List.Scroll:GetChildren()do local eK
=eJ:FindFirstChild('Button')if eK and eJ.Visible and eK:FindFirstChild('Status')
and eK.Status.Text~='Claimed'then eH+=1 end end return eH end local eH=e:get(
'Diamond')or 0 eE:openUi('Inbox')task.wait(1.5)local eI,eJ=pcall(function()local
eI=eG()if eI==0 then return end firesignal(eF.box.Buttons.Claim.Button.Activated
)task.wait(3)if eG()<eI then dq.say(
'Bo\u{ee}te de r\u{e9}ception r\u{e9}cup\u{e9}r\u{e9}e : +'..math.max(0,(e:get(
'Diamond')or 0)-eH)..' diamants')end end)pcall(function()eE:closeUi('Inbox')end)
if not eI then error(eJ,0)end return true end task.spawn(function()local eE
while s.Parent do if not eE or dq.prog and os.clock()-eE>1800 then local eF,eG=
pcall(dq.inbox)if not eF then l.event(3,'Bo\u{ee}te de r\u{e9}ception : '..
tostring(eG))end if not eF or eG then eE=os.clock()end end task.wait(5)end end)
function dq.rush()local eE=(e:get('Missions.Finished')or{}).
BlackMarketSorceryAcademy_1 dq.gmQueue=dq.gmQueue or{}if dq.prog and k.giftTo
and not eE then local eF=(e:get('AutoGamemodes')or{}).Mode or{}if not k.
rushModes then k.rushModes={}for eG,eH in require(ad.AutoGamemodesConfig):
GetOrdered(nil)do k.rushModes[eH.Id]=eF[eH.Id]or''end dq.say(
'Direction la qu\u{ea}te du marchand : raids en pause')end local eG=(e:get(
'Missions.OnGoing')or{}).BlackMarketSorceryAcademy_1 for eH,eI in require(ad.
AutoGamemodesConfig):GetOrdered(nil)do local eJ=eG and eI.Id:match('^Dungeon')
and dJ(eI.ReferenceZone)and'join'or eI.Id=='ChristmasRaid'and dq.needTeam()and
'join'or''if(eF[eI.Id]or'')~=eJ then dq.gmQueue[eI.Id]=eJ end end elseif k.
rushModes and not k.hold then for eF,eG in k.rushModes do dq.gmQueue[eF]=eG end
k.rushModes=nil dq.say(eE and'Black Market ouvert : raids remis'or'Raids remis')
end end task.spawn(function()while s.Parent do task.wait(5)local eE,eF=pcall(dq.
rush)if not eE then l.event(3,'Qu\u{ea}te du marchand : '..tostring(eF))end end
end)task.spawn(function()while s.Parent do task.wait(0.4)for eE,eF in dq.gmQueue
or{}do if(((e:get('AutoGamemodes')or{}).Mode or{})[eE]or'')==eF then dq.gmQueue[
eE]=nil else pcall(dr.Fire,dr,'autoGamemodes/setMode',eE,eF)task.wait(0.6)end
end end end)_(h.InputBegan,function(eE,eF)if not eF and eE.KeyCode==Enum.KeyCode
.F6 and not h:GetFocusedTextBox()then dq.pause(not k.hold)end end)local eE,eF=-
100,nil local function eG()local eH=dq.raidClock()if not eH then eF=nil eE=-100
return end if os.clock()-eE>5 then eE=os.clock()local eI,eJ,eK=pcall(function()
return l.raidReach(ao(),1)end)eF=eI and(eK>1 and'seul max \u{2248} '..eJ..
' \u{b7} '..eK..' j'or'max \u{2248} '..eJ)or nil end return'Vague '..eH..(eF and
' \u{b7} '..eF or'')end local eH local function eI(eJ)local eK=s:FindFirstChild(
'AskMobs')local eL for eM,eN in dq.zones do if eN.key==eJ then eL=eN.mobs end
end local eM=eL and#eL>0 and dq.on and not dq.prog and not dq.bpq and next(dq.
picked)~=nil if eM then for eN,eO in eL do if dq.picked[eO.id]then eM=false end
end end if not eM then eH=nil if eK then eK:Destroy()end return end if eH==eJ or
os.clock()-(dq.zoneAt or 0)<5 then return end eH=eJ if eK then eK:Destroy()end
local eN=t(s,0,0,330,92,'0C1020')eN.Name='AskMobs'eN.ZIndex=50 eN.AnchorPoint=
Vector2.new(0.5,0)eN.Position=UDim2.new(0.5,0,0,70)az(eN,o,0.4)w(eN,16,10,260,22
,'Aucun mob coch\u{e9} dans ce monde',q,14)x(eN,290,8,30,'\u{d7}',function()eN:
Destroy()end)l.primary(x(eN,16,48,298,"Cocher tous ceux d'ici",function()for eO,
eP in eL do dq.picked[eP.id]=true end dq.spot=nil eN:Destroy()end))end local eJ=
{coins=0,power=0,since=os.clock()}local eK,eL,eM,eN,eO={},os.clock(),nil,0,nil
local eP=os.clock()local function eQ(eR)local eS={}for eT,eU in eR.GachaOwned or
{}do for eV,eW in eU do if eW and dQ[eT]then eS[eT..'/'..eV]=dQ[eT].DisplayName
..' : '..((dQ[eT].Items[eV]or{}).Name or eV)end end end return eS end local 
function eR(eS)local eT=0 for eU in eS or{}do eT+=1 end return eT end local 
function eS()local eT,eU=0,nil for eV,eW in dq.chain do if dJ(eW.zone)then eT+=1
eU=(dN[eW.zone]or{}).DisplayName or eW.zone end end return eT,eU end local 
function eT(eU)local eV={'Power gagn\u{e9} : +'..ac(eJ.power-eO.power),
'Coins gagn\u{e9}s : +'..ac(eJ.coins-eO.coins),'Qu\u{ea}tes finies : '..math.
max(0,eR(eU.Missions.Finished)-eO.quests),'Rang : '..eO.rank..' \u{2192} '..eU.
Rankup.Level}local eW={}for eX,eY in eQ(eU)do if not eO.items[eX]then table.
insert(eW,eY)end end table.insert(eV,#eW>0 and'Nouveaux objets : '..table.
concat(eW,', ')or'Aucun nouvel objet de gacha')if eO.alerts>0 then table.insert(
eV,'Blocages vus : '..eO.alerts)end local eX=s:FindFirstChild('Welcome')if eX
then eX:Destroy()end local eY=t(s,0,0,330,196,'0C1020')eY.Name='Welcome'eY.
ZIndex=50 eY.AnchorPoint=Vector2.new(0.5,0)eY.Position=UDim2.new(0.5,0,0,70)az(
eY,o,0.4)local eZ=os.clock()-eO.at w(eY,16,10,260,24,string.format(
'Bilan AFK \u{b7} %d h %02d',eZ//3600,eZ//60%60),q,16).FontFace=l.bold local e_=
w(eY,16,40,298,146,table.concat(eV,'\n'),r,13)e_.TextWrapped=true e_.
TextYAlignment=Enum.TextYAlignment.Top x(eY,290,8,30,'\u{d7}',function()eY:
Destroy()end)end local function eU()local eV=os.clock()if eO then local eW,eX=
pcall(eT,e:get())if not eW then l.event(3,'Bilan AFK : '..tostring(eX))end eO=
nil end eP=eV end _(h.InputBegan,eU)_(h.InputChanged,function(eV)if eV.
UserInputType==Enum.UserInputType.MouseMovement and eV.Delta.Magnitude>0 then
eU()end end)local eV,eW local function eX(eY)if eY and not eW then eW={}eV=
getfpscap and getfpscap()or 60 if setfpscap then setfpscap(15)end for eZ,e_ in
workspace:GetDescendants()do if(e_:IsA('ParticleEmitter')or e_:IsA('Trail')or e_
:IsA('Beam'))and e_.Enabled then e_.Enabled=false table.insert(eW,e_)end end
elseif not eY and eW then if setfpscap then setfpscap(eV)end for eZ,e_ in eW do
pcall(function()e_.Enabled=true end)end eW=nil end end dq.eco=eX _(h.
WindowFocusReleased,function()if k.eco then eX(true)end end)_(h.WindowFocused,
function()eX(false)eU()end)local function eY()local eZ,e_=e:get(),os.clock()
local e0=tostring(eZ.zone)local e1=dN[e0]~=nil local e2=dq.on or dq.bpq or dq.
prog or dq.hunter local e3=eZ.Stats.PowerGained or 0 if eK.coins then eJ.coins+=
math.max(0,(eZ.Coins or 0)-eK.coins)eJ.power+=math.max(0,e3-eK.gained)end local
e4=dq.byHand()or dq.prey==false and not dq.prog and not dq.bpq if e4 or not e2
or not e1 or e0~=eK.zone or eZ.Stats.DamageDealt~=eK.damage or eZ.Stats.
EnemiesDefeated~=eK.kills then eL=e_ end local e5=b.Character and b.Character:
FindFirstChild('HumanoidRootPart')eN=e5 and 0 or eN+1 local e6=dq.alert dq.alert
=eN>8 and'Corps perdu'or e_-eL>120 and'Bloqu\u{e9} : aucun d\u{e9}g\u{e2}t'or
nil if dq.alert and not e6 then if eO then eO.alerts+=1 end eM=nil l.event(3,dq.
alert)dq.say(dq.alert)dq.tell('stuck',dq.alert..' ('..((dN[e0]or{}).DisplayName
or e0)..')')end if dq.alert and e5 and e_-(eM or 0)>60 then eM=e_ dq.pin=nil dq.
spot=nil dq.target=nil pcall(dr.Fire,dr,'zones/teleport',e0)elseif eN==45 and
not e1 and(e2 or dq.modes)then pcall(function()game:GetService('TeleportService'
):TeleportToPlaceInstance(game.PlaceId,game.JobId,b)end)end local e7,e8,e9=eQ(eZ
),eS()if eK.items then for fa,fb in e7 do if not eK.items[fa]then dq.tell('rare'
,'nouvel objet, '..fb)end end if e8>eK.worlds then dq.tell('world',
'nouveau monde d\u{e9}bloqu\u{e9}, '..tostring(e9))end end eK={coins=eZ.Coins or
0,gained=e3,zone=e0,damage=eZ.Stats.DamageDealt,kills=eZ.Stats.EnemiesDefeated,
items=e7,worlds=e8}if not eO and e_-eP>600 then eO={at=eP,power=eJ.power,coins=
eJ.coins,quests=eR(eZ.Missions.Finished),rank=eZ.Rankup.Level,items=e7,alerts=0}
end local fa,fb=pcall(eG)ez.Text=dq.alert or fa and fb or dq.gone or eA()eB.Text
=k.hold and'Reprendre  (F6)'or'Pause  (F6)'a5(eB,k.hold~=nil)pcall(eI,e0)l.bind(
ez,'TextColor3',(dq.alert or dq.gone)and'FF7A90'or r)local fc=math.max(1,e_-eJ.
since)eJ.coinsH=eJ.coins*3600/fc eJ.powerH=eJ.power*3600/fc end task.spawn(
function()local eZ,e_=0,nil while s.Parent do local e0,e1=pcall(eY)if not e0 and
e1~=e_ then e_=e1 l.event(3,'Suivi : '..tostring(e1))end if eZ%10==0 or dq.fresh
then dq.fresh=nil pcall(function()local e2=e:get()writefile('SGHub-live-'..b.
UserId..'.json',et:JSONEncode({id=tostring(b.UserId),name=b.Name,at=os.time(),
done=dq.worldsDone(),zone=(dN[e2.zone]or{}).DisplayName or tostring(e2.zone),
rank=e2.Rankup.Level,power=e2.Power,powerH=eJ.powerH,coinsH=eJ.coinsH,alert=dq.
alert,mode=dq.prog and'Auto Progress'or(dq.on or dq.bpq)and'Combat'or k.hold and
'En pause'or'Farm \u{e9}teint'}))end)end eZ+=1 task.wait(1)end eX(false)end)do k
.hudShow=type(k.hudShow)=='table'and k.hudShow or{dps=true,info=true,foot=true,
pause=true}local eZ=l.hud local e_=w(l.chip,14,92,204,16,'',r,11)function l.
hudLayout()local e0,e1=k.hudShow,74 eZ.dps.Visible=e0.dps==true eZ.dpsTitle.
Visible=e0.dps==true eZ.gain.Visible=e0.info==true eZ.time.Visible=e0.info==true
if e0.info then e1+=18 end ez.Visible=e0.foot==true ez.Position=n(14,e1)if e0.
foot then e1+=18 end e_.Visible=e0.roll==true e_.Position=n(14,e1)if e0.roll
then e1+=18 end eB.Visible=e0.pause==true eB.Position=n(14,e1+2)if e0.pause then
e1+=28 end l.chip.Size=n(232,e1+6)end l.hudLayout()local e0=cH[24]a8(e0,'HUD',
'Coche ce que tu veux voir dans la petite carte du jeu.')local e1={}for e2,e3 in
{{'dps','DPS','Tes d\u{e9}g\u{e2}ts par seconde'},{'info','Gain et temps',
'Power gagn\u{e9} et dur\u{e9}e de la session'},{'foot','Raid et donjon',
[[La vague et ton max en raid, sinon le prochain donjon. Les alertes aussi]]},{
'roll','Gacha','Le gacha en cours'},{'pause','Bouton Pause',
'La touche F6 marche m\u{ea}me sans le bouton'}}do local e4=t(e0,0,62+(e2-1)*56,
478,50,'141A2C')az(e4,'2B3858',0.5)w(e4,16,5,330,22,e3[2],q,14)w(e4,16,27,345,18
,e3[3],r,11)e1[e3[1] ]=x(e4,364,10,98,'',function()k.hudShow[e3[1] ]=not k.
hudShow[e3[1] ]l.hudLayout()end)end function l.drawHud()for e2,e3 in e1 do l.
flip(e3,'',k.hudShow[e2]==true)end end function l.hudRoll()e_.Text=dq.rolling
and'Tirages : '..dq.rolling or'Aucun tirage en cours'end end do local function 
eZ(e_)local e0=c for e1 in e_:gmatch('[^%.]+')do e0=e0 and e0:FindFirstChild(e1)
end return assert(e0,e_:match('[^%.]+$')..' introuvable')end local function e_(
e0,e1)assert(type(e0)=='table'and type(e0[e1])=='function',e1..' introuvable')
end local e0={{'farm','Auto farm','Mobs, attaque, t\u{e9}l\u{e9}portation',
function()e_(ds,'GetAllEnemies')e_(dr,'Fire')e_(require(ad.Player.
AutoAttackConfig),'GetStat')for e0,e1 in ds.GetAllEnemies()do assert(e1._config
and e1._config._id and e1._config.Difficulty,'fiche des mobs chang\u{e9}e')
assert(e1._health~=nil or not e1._alive,'vie des mobs chang\u{e9}e')break end
end},{'quest','Qu\u{ea}tes et mondes','Auto Progress',function()assert(#dq.chain
>0,'liste des mondes vide')dP()end},{'gacha','Gachas','Tirages automatiques',
function()assert(next(dQ),'liste des gachas vide')for e0,e1 in dQ do assert(e1.
Items and e1.Cost and e1.Cost.SubType and e1.Cost.Amount,
'prix des gachas chang\u{e9}')end dq.collection()end},{'swords',
'Fusion des \u{e9}p\u{e9}es',"Boutons de l'inventaire",function()eZ(
'Main.Container.Inventory.Tabs.Scroll.Swords.Button')eZ(
'Main.Container.Inventory.Swords.Toolbar.FuseAll.Button')end},{'shop',
'Marchand et potions','Achats et potions bues',function()e_(require(ad.Player.
MerchantConfig),'IsUnlocked')for e0,e1 in{'Main.Container.Merchant.Close',
'Main.Container.Inventory.Tabs.Scroll.Consumables.Button',
'Main.Container.Inventory.List.Scroll',
'Main.Container.AmountSelector.Buttons.Confirm.Button',
'Main.Confirmation.Popup.Buttons.Confirm.Button',
'Popups.ItemPopup.Action.Button'}do eZ(e1)end end},{'raid','Raids',
'Vague, temps, bouton Leave',function()for e0,e1 in{'Wave.Text.Value',
'Timer.Text.Value','Leave.Button'}do eZ('Main.Hud.GamemodeViewer.Simple.'..e1)
end assert(l.waveHealth(require(ad.Gamemodes.Raid),1,1)>0,
'vie des vagues chang\u{e9}e')end},{'auto','Auto raids et donjons',
'Ordre et choix des modes',function()assert(#require(ad.AutoGamemodesConfig):
GetOrdered(nil)>0,'liste des modes vide')end},{'calc',
'Calculs de d\u{e9}g\u{e2}ts','Pages Raid et Et si ?',function()assert(as(ao(),1
).hit>0,'calcul vide')end}}local e1,e2={},nil local function e3()for e4,e5 in e0
do local e6,e7=pcall(e5[4])if not e6 then task.wait(3)e6,e7=pcall(e5[4])end
local e8=not e6 if e8 and not dq.broken[e5[1] ]then dq.say(
'Cass\u{e9} par le jeu : '..e5[2])dq.tell('stuck',
'ne marche plus depuis la mise \u{e0} jour du jeu : '..e5[2])elseif not e8 and
dq.broken[e5[1] ]then dq.say('Remarche : '..e5[2])end dq.broken[e5[1] ]=e8 or
nil e1[e5[1] ]=e8 and tostring(e7):gsub('^.-:%d+: ','')or nil end e2=os.clock()
local e4={}for e5,e6 in e0 do if e1[e6[1] ]then table.insert(e4,e6[2]..' ('..e1[
e6[1] ]..')')end end pcall(writefile,'SGHub-health-'..b.UserId..'.txt','v'..game
.PlaceVersion..' '..(#e4==0 and'tout marche'or'cass\u{e9} : '..table.concat(e4,
', ')))end dq.checkGame=e3 dq.tests=e0 local e4=cH[21]a8(e4,'\u{c9}tat du jeu',
"Apr\u{e8}s une mise \u{e0} jour, ce qui est cass\u{e9} s'\u{e9}teint tout seul."
)local e5={}for e6,e7 in e0 do local e8=t(e4,0,62+(e6-1)*40,478,36,'141A2C')az(
e8,'2B3858',0.5)w(e8,14,7,170,22,e7[2],q,13)e5[e6]={info=w(e8,186,7,205,22,'',r,
11),ok=a4(e8,392,7,72,22,'',o,13)}end local e6=w(e4,0,390,340,40,'',r,11)e6.
TextWrapped=true local e7=false x(e4,350,394,128,'Rev\u{e9}rifier',function()if
e7 then return end e7=true task.spawn(function()pcall(e3)e7=false end)end)
function l.drawHealth()for e8,e9 in e0 do local fa=e1[e9[1] ]e5[e8].info.Text=fa
or e9[3]e5[e8].ok.Text=not e2 and'...'or fa and'Cass\u{e9}'or'OK'l.bind(e5[e8].
ok,'TextColor3',fa and'FF7A90'or'6CE5AF')end e6.Text='Version du jeu : '..game.
PlaceVersion..(e2 and'  \u{b7}  v\u{e9}rifi\u{e9} il y a '..math.floor((os.
clock()-e2)/60)..' min'or'')..
'\nCe test v\u{e9}rifie que les pi\u{e8}ces existent, pas chaque effet en jeu.'
end task.spawn(function()task.wait(12)local e8=k.gameVersion if e8 and e8~=game.
PlaceVersion then dq.say('Le jeu a \u{e9}t\u{e9} mis \u{e0} jour (version '..
game.PlaceVersion..')')end k.gameVersion=game.PlaceVersion while s.Parent do
pcall(e3)task.wait(600)end end)end do local eZ=cH[22]a8(eZ,'Et si ?',
[[Choisis, et vois ce que tu gagnerais. Rien ne change dans le jeu.]])local e_={
}local e0,e1=require(ad.ArtifactsConfig),require(ad.Titles).Directory local e2=
require(ad.Player.LevelConfig)local function e3(e4,e5)local e6=table.clone(e4[e5
]or{})e4[e5]=e6 return e6 end local function e4(e5,e6)local e7=table.clone(e5)if
e6.potion then local e8,e9=e3(e3(e7,'Potions'),'Active'),e3(e7.Potions,'Paused')
for fa,fb in am do if fb.Stat==e6.potion.Stat then e8[fb._id]=nil e9[fb._id]=nil
end end e8[e6.potion._id]=3600 end if e6.title then e3(e3(e7,'Titles'),'Owned')[
e6.title]=true e3(e7,'Equipped').Title=e6.title end if e6.artifact then local e8
=e3(e7,'Artifacts')e3(e8,'Owned')[e6.artifact.id]=e6.artifact.level e8.Equipped=
{[e6.artifact.id]=true}end if e6.points then e3(e7,'LevelUp').Points=e6.points
end return e7 end local function e5(e6)local e7=1 for e8,e9 in A:GetChildren()do
if e9:IsA('ModuleScript')then local fa,fb=pcall(function()return E(require(e9),
e6)end)if fa then e7*=fb end end end return e7 end local function e6()local e7=e
:get('zone')if e7=='Raid'or e7=='ChristmasRaid'then return e7,l.raidCrew()end
return'Raid',1 end function l.whatIf(e7,e8)local e9,fa=e6()local fb=e4(e7,e8)
local fc,fd=l.raidWave(e7,e9,fa)local fe,ff=l.raidWave(fb,e9,fa)return e5(fb)/
e5(e7),fd>0 and ff/fd or 1,fc,fe end local function e7(e8)return(e8>=1 and'+'or
'\u{2212}')..string.format('%.0f %%',math.abs(e8-1)*100)end local e8={}local 
function e9(fa,fb,fc,fd)e8[fb]=x(eZ,(fa-1)*161,62,156,fc,function()end)e8[fb].
TextSize=12 e8[fb].TextTruncate=Enum.TextTruncate.AtEnd l.select(e8[fb],function
()local fe=fd()table.insert(fe,1,{fc})return fe end,function(fe)e_[fb]=fe and fe
.value or nil e8[fb].Text=fe and fe.name or fc l.whatAt=nil end)end e9(1,
'potion','Potion',function()local fa={}for fb,fc in am do if fc.Stat=='Power'or
fc.Stat=='Damage'or fc.Stat=='Divine'then table.insert(fa,{fc.DisplayName,{name=
fc.DisplayName,value=fc}})end end return fa end)e9(2,'title','Titre',function()
local fa,fb={},e:get('Titles.Owned')or{}for fc,fd in e1 do local fe=fd.
DisplayName or fc table.insert(fa,{(fb[fc]and'\u{2713} 'or'')..fe,{name=fe,value
=fc}})end table.sort(fa,function(fc,fd)return fc[1]>fd[1]end)return fa end)e9(3,
'artifact','Artefact',function()local fa,fb={},e:get('Artifacts.Owned')or{}for
fc,fd in e0.Artifacts do local fe=math.max(1,fb[fc]or 0)for ff,fg in fe<e0.
MAX_LEVEL and{fe,e0.MAX_LEVEL}or{fe}do local fh=(fd.DisplayName or fc):gsub(
' Artifact','')..' niv. '..fg table.insert(fa,{fh,{name=fh,value={id=fc,level=fg
}}})end end table.sort(fa,function(fc,fd)return fc[1]<fd[1]end)return fa end)
local fa=t(eZ,0,104,478,76,'141A2C')az(fa,o,0.6)local fb={}for fc,fd in{
'Power / h','D\u{e9}g\u{e2}ts','Vague max'}do w(fa,16+(fc-1)*154,9,140,18,fd,r,
12)fb[fc]=w(fa,16+(fc-1)*154,30,146,32,'\u{2014}',o,fc==3 and 17 or 22)end local
fc=w(eZ,0,192,478,24,'',q,14)local fd={}for fe,ff in{'Tout en Power',
'Moiti\u{e9} Power, moiti\u{e9} D\u{e9}g\u{e2}ts','Tout en D\u{e9}g\u{e2}ts'}do
local fg=t(eZ,0,222+(fe-1)*48,478,42,'141A2C')az(fg,'2B3858',0.5)w(fg,14,10,190,
22,ff,q,13)fd[fe]=a4(fg,206,10,258,22,'',o,12)end local fe=w(eZ,0,372,478,60,'',
r,11)fe.TextWrapped=true function l.drawWhat()if l.whatAt and os.clock()-l.
whatAt<4 then return end l.whatAt=os.clock()local ff=ao()local fg,fh,fi,fj=l.
whatIf(ff,e_)local fk=next(e_)~=nil fb[1].Text=fk and e7(fg)or'\u{2014}'fb[2].
Text=fk and e7(fh)or'\u{2014}'fb[3].Text=fk and fi..' \u{2192} '..fj or
'\u{2248} '..fi local fl=ff.LevelUp local fm=e2.GetSpentPoints(fl)+e2.
GetAvailablePoints(fl)local fn=fl.Points or{}fc.Text='Tes '..fm..
' points de stats   \u{b7}   Power '..(fn.Power or 0)..', D\u{e9}g\u{e2}ts '..(
fn.Damage or 0)for fo,fp in{{Power=fm},{Power=fm-fm//2,Damage=fm//2},{Damage=fm}
}do local fq,fr,fs,ft=l.whatIf(ff,{points=fp})fd[fo].Text='Power '..e7(fq)..
'  \u{b7}  D\u{e9}g\u{e2}ts '..e7(fr)..'  \u{b7}  vague '..ft end local fo,fp=
e6()fe.Text='Vague max '..(fo=='Raid'and'dans Frooze'or'au raid de No\u{eb}l')..
', '..(fp>1 and fp..' joueurs dedans, si tu tapes seul'or'seul')..
[[. C'est une estimation.
Pour changer tes points, il faut Reset dans le menu Stats du jeu (]]
..(fl.ResetsUsed or 0)..' d\u{e9}j\u{e0} faits). Regarde le prix avant.'end end
do local eZ='SGHub-raids-'..b.UserId..'.json'local e_={}pcall(function()local e0
=et:JSONDecode(readfile(eZ))if type(e0)=='table'then e_=e0 end end)local e0
function l.trackRaid()local e1=e:get('zone')local e2=dq.raidClock()if e0 and e1
~=e0.z then if e0.w>e0.from or os.time()-e0.at>20 then table.insert(e_,1,{z=e0.z
,w=e0.w,s=os.time()-e0.at,p=math.max(0,eJ.power-e0.p),c=math.max(0,eJ.coins-e0.c
),n=e0.n,at=e0.at})while#e_>40 do table.remove(e_)end pcall(writefile,eZ,et:
JSONEncode(e_))end e0=nil l.raidsDrawn=nil end if e2 then e0=e0 or{z=e1,w=e2,
from=e2,at=os.time(),p=eJ.power,c=eJ.coins,n=1}e0.w=math.max(e0.w,e2)e0.n=math.
max(e0.n,l.raidCrew())end end local e1=cH[23]a8(e1,'Raids pass\u{e9}s',
'Les 40 derniers raids de ce compte, le plus r\u{e9}cent en haut.')local e2=w(e1
,0,62,478,24,'',q,13)local e3=a6(e1,94,350)function l.drawRaids(e4)local e5=e4.
Gamemodes or{}e2.Text='Record   \u{b7}   Frooze '..((e5.Raid or{}).BestWave or 0
)..'   \u{b7}   No\u{eb}l '..((e5.ChristmasRaid or{}).BestWave or 0)if l.
raidsDrawn then return end l.raidsDrawn=true e3:ClearAllChildren()if#e_==0 then
w(e3,0,8,460,40,[[Rien pour l'instant : le prochain raid fini s'affichera ici.]]
,r,13)end for e6,e7 in e_ do local e8=t(e3,0,(e6-1)*50,467,45,'141A2C')w(e8,14,3
,250,22,(e7.z=='Raid'and'Frooze'or'No\u{eb}l')..'   \u{b7}   vague '..e7.w,q,14)
w(e8,14,23,300,18,os.date('%d/%m %H:%M',e7.at)..'   \u{b7}   '..math.floor(e7.s/
60)..' min '..e7.s%60 ..' s   \u{b7}   '..e7.n..(e7.n>1 and' joueurs'or' joueur'
),r,11)a4(e8,270,3,184,22,'+'..ac(e7.p)..' Power',o,13)a4(e8,300,23,154,18,'+'..
ac(e7.c)..' Coins',r,11)end e3.CanvasSize=n(0,#e_*50)end end task.spawn(function
()while s.Parent do task.wait(1)local eZ,e_=pcall(function()l.trackRaid()l.
hudRoll()if not cD.Visible or not u.Visible then return end if a3==21 then l.
drawHealth()elseif a3==22 then l.drawWhat()elseif a3==23 then l.drawRaids(e:get(
))elseif a3==24 then l.drawHud()end end)if not eZ and e_~=l.pageErr then l.
pageErr=e_ l.event(3,'Page : '..tostring(e_))end end end)local eZ=cH[16]a8(eZ,
'Comptes','Tous tes comptes ouverts avec SGHub sur ce PC.')local e_=a6(eZ,100,
344)local e0={}local function e1()local e2={}for e3,e4 in listfiles('')do if e4:
find('SGHub%-live%-%d+%.json$')then local e5,e6=pcall(function()return et:
JSONDecode(readfile(e4))end)if e5 and type(e6)=='table'and e6.name and os.time()
-(e6.at or 0)<86400 then table.insert(e2,e6)end end end table.sort(e2,function(
e3,e4)return e3.name<e4.name end)return e2 end local e2={}function dq.siblings()
local e3,e4={},nil local e5=e1()for e6,e7 in e5 do if e7.id and os.time()-e7.at
<=45 and(not e4 or e7.id<e4)then e4=e7.id end end for e6,e7 in e5 do if e7.id
and e7.id~=tostring(b.UserId)then local e8=os.time()-e7.at if e8<=45 then e2[e7.
id]='open'elseif e2[e7.id]then if e2[e7.id]=='open'then e2[e7.id]='closed'l.
event(3,'Compte ferm\u{e9} : '..e7.name)if e4==tostring(b.UserId)then dq.tell(
'stuck',(k.anon and'un autre compte'or e7.name)..
' est ferm\u{e9} ou a plant\u{e9}')end end if e8<1800 then table.insert(e3,k.
anon and'Un compte'or e7.name)end end end end dq.gone=#e3>0 and table.concat(e3,
', ')..' : ferm\u{e9}'or nil end for e3,e4 in{{'combat','Tous : Combat'},{'prog'
,'Tous : Auto Progress'},{'stop','Tout couper'}}do x(eZ,(e3-1)*161,58,156,e4[2],
function()for e5,e6 in e1()do if e6.id and os.time()-e6.at<40 then dq.order(e6.
id,e4[1])end end for e5,e6 in e0 do e6.sent=os.clock()e6.from=os.time()e6.want=(
{combat='Combat',prog='Auto Progress',stop='Farm \u{e9}teint'})[e4[1] ]end end).
TextSize=12 end local function e3()local e4=e1()for e5,e6 in e4 do local e7=e0[
e5]if not e7 then local e8=t(e_,0,(e5-1)*130,467,122,'141A2C')az(e8,'2B3858',0.5
)e7={card=e8,name=w(e8,16,8,240,24,'',q,16),state=a4(e8,240,8,211,24,'',r,12),
where=w(e8,16,32,435,20,'',r,12),power=w(e8,16,56,220,22,'',o,14),coins=a4(e8,
230,56,221,22,'',q,13)}e7.name.FontFace=l.bold e7.btns={}for e9,fa in{{'combat',
'Combat','Combat'},{'prog','Auto Progress','Auto Progress'},{'stop','Couper',
'Farm \u{e9}teint'}}do e7.btns[e9]=x(e8,16+(e9-1)*147,84,141,fa[2],function()if
e7.id then e7.sent=os.clock()e7.want=fa[3]e7.from=os.time()dq.order(e7.id,fa[1])
end end)e7.btns[e9].TextSize=12 end e0[e5]=e7 end local e8=os.time()-e6.at<40 e7
.card.Visible=true e7.id=e8 and e6.id or nil for e9,fa in e7.btns do fa.Visible=
e8 and e6.id~=nil end e7.name.Text=k.anon and'Compte '..e5 or'@'..e6.name e7.
state.Text=not e8 and'Ferm\u{e9}'or e7.sent and os.clock()-e7.sent<15 and(e6.
mode==e7.want and e6.at>=e7.from and'Fait  \u{b7}  '..e6.mode or os.clock()-e7.
sent<8 and'Ordre envoy\u{e9}'or'Pas de r\u{e9}ponse')or e6.alert or e6.mode for
e9,fa in{'Combat','Auto Progress','Farm \u{e9}teint'}do a5(e7.btns[e9],e8 and e6
.mode==fa)end l.bind(e7.state,'TextColor3',not e8 and r or e6.alert and'FF7A90'
or'6CE5AF')e7.where.Text=e6.zone..'   \u{b7}   Rang '..e6.rank e7.power.Text=ac(
e6.power)..' Power  \u{b7}  '..ac(e6.powerH or 0)..' / h'e7.coins.Text=ac(e6.
coinsH or 0)..' Coins / h'end for e5=#e4+1,#e0 do e0[e5].card.Visible=false end
e_.CanvasSize=n(0,#e4*130)end local e4=cH[17]a8(e4,'Alertes',
'Messages Discord et mode \u{e9}conomie.')local e5=t(e4,0,62,478,104,'141A2C')
az(e5,'2B3858',0.5)w(e5,16,8,300,22,'Webhook Discord',q,15)local e6=w(e5,16,78,
446,18,'',r,11)local e7=t(e5,16,36,270,34,'0E1322','TextBox')e7.PlaceholderText=
'Colle ton lien ici'e7.Text=''e7.ClearTextOnFocus=true e7.TextSize=12 e7.
FontFace=l.medium e7.TextColor3=m(q)e7.PlaceholderColor3=m(r)e7.TextXAlignment=
Enum.TextXAlignment.Left e7.ClipsDescendants=true j('UIPadding',e7,{PaddingLeft=
UDim.new(0,10)})e7.FocusLost:Connect(function()local e8=e7.Text:gsub('%s','')e7.
Text=''if e8==''then return end if e8:match(
'^https://discord%.com/api/webhooks/%d+/[%w_%-]+$')or e8:match(
'^https://discordapp%.com/api/webhooks/%d+/[%w_%-]+$')then k.hook=e8 ey=
'Lien enregistr\u{e9}. Appuie sur Tester.'else ey=
"Ce n'est pas un lien de webhook Discord"end end)x(e5,294,37,80,'Tester',
function()if k.hook then ey='Envoi...'dq.tell('test',
'SGHub est bien reli\u{e9}.')else ey="Colle d'abord ton lien"end end)x(e5,382,37
,80,'Retirer',function()k.hook=nil table.clear(ex)ey='Lien retir\u{e9}'end)local
e8={}for e9,fa in{{'stuck','Blocage ou corps perdu',
'Pr\u{e9}vient si le compte ne fait plus de d\u{e9}g\u{e2}ts'},{'rare',
'Nouvel objet de gacha','Pr\u{e9}vient quand un objet manquant tombe'},{'world',
'Nouveau monde','Pr\u{e9}vient quand un monde se d\u{e9}bloque'},{'eco',
'Mode \u{e9}conomie',
'15 images/s et sans particules quand la fen\u{ea}tre est derri\u{e8}re'}}do
local fb=t(e4,0,176+(e9-1)*56,478,50,'141A2C')az(fb,'2B3858',0.5)w(fb,16,6,330,
22,fa[2],q,15)w(fb,16,27,340,18,fa[3],r,11)e8[fa[1] ]=x(fb,360,10,104,'',
function()if fa[1]=='eco'then k.eco=not k.eco if not k.eco then eX(false)end
else k.hookFor[fa[1] ]=not k.hookFor[fa[1] ]end end)end local e9=cH[18]a8(e9,
'Thune',
"Ce qui te rapporte le plus de Coins, et ce qu'il reste \u{e0} r\u{e9}gler.")
local fa=t(e9,0,62,478,74,'141A2C')az(fa,'2B3858',0.5)w(fa,16,10,200,18,
'Coins par heure',r,12)local fb=w(fa,16,30,300,34,'',o,24)local fc=a4(fa,250,38,
212,20,'',r,11)local fd={}for fe,ff in am do if ff.Stat=='Coins'then table.
insert(fd,ff)end end local fe={}for ff=1,4 do local fg=t(e9,0,146+(ff-1)*62,478,
56,'141A2C')az(fg,'2B3858',0.5)fe[ff]={title=w(fg,16,7,320,22,'',q,14),info=w(fg
,16,29,330,20,'',r,11),ok=a4(fg,350,17,112,22,'',r,13),card=fg}end local ff=x(fe
[4].card,360,13,104,'',function()local ff=not dq.coinPots dq.coinPots=ff for fg,
fh in fd do k.drink[fh._id]=ff or nil end if ff and aa.merchant then aa.merchant
.use=true end end)local fg='SGHub-days-'..b.UserId..'.json'local fh={days={},
places={}}pcall(function()local fi=et:JSONDecode(readfile(fg))if type(fi.days)==
'table'and type(fi.places)=='table'then fh=fi end end)local fi={world=
'Monde (farm)',Raid='Raid de Frooze',ChristmasRaid='Raid de No\u{eb}l',[
'Dungeon:1']='Donjon facile',['Dungeon:2']='Donjon moyen',['Dungeon:3']=
'Donjon difficile'}local fj={}local fk={at=os.clock(),from=(e:get('GachaStats')
or{}).TotalSpins or 0}local fl={power=0,coins=0,at=os.clock()}local function fm(
fn)local fo=os.clock()local fp,fq,fr=fo-fl.at,eJ.power-fl.power,eJ.coins-fl.
coins fl={power=eJ.power,coins=eJ.coins,at=fo}local fs=tostring(fn.zone)local ft
=fi[fs]and fs or dN[fs]and(dq.on or dq.bpq or dq.prog or dq.hunter)and'world'or
nil if ft then local fu=fh.places[ft]or{s=0,p=0,c=0}fu.s+=fp fu.p+=fq fu.c+=fr
if fu.s>7200 then fu.s/=2 fu.p/=2 fu.c/=2 end fh.places[ft]=fu end local fu=os.
date('%Y-%m-%d')local fv=fh.days[fu]or{p=0,c=0}fv.p+=fq fv.c+=fr fh.days[fu]=fv
for fw in fh.days do if fw<os.date('%Y-%m-%d',os.time()-6*86400)then fh.days[fw]
=nil end end end local function fn()if k.hold or dq.broken.auto then return end
k.skipped=type(k.skipped)=='table'and k.skipped or{}dq.gmQueue=dq.gmQueue or{}
for fo,fp in k.skipped do if not k.bestPlace or os.time()-fp.at>7200 then k.
skipped[fo]=nil dq.gmQueue[fo]=fp.mode if k.bestPlace then fh.places[fo]=nil end
end end local fo,fp=fh.places.world,k.rateBy or'p'if not k.bestPlace or not fo
or fo.s<600 then return end local fq=(e:get('AutoGamemodes')or{}).Mode or{}for
fr,fs in fh.places do local ft=fq[fr]or''if fr~='world'and fi[fr]and not k.
skipped[fr]and not dq.gmQueue[fr]and ft~=''and fs.s>=300 and fs[fp]/fs.s<0.8*fo[
fp]/fo.s then k.skipped[fr]={mode=ft,at=os.time()}dq.gmQueue[fr]=''dq.say(fi[fr]
..' rapporte moins que le monde : saut\u{e9} 2 h')end end end local fo=
'SGHub-cmd-'..b.UserId..'.json'local function fp(fq)dq.pause(false)dq.on=fq==
'combat'dq.prog=fq=='prog'if fq=='stop'then dq.bpq=false dq.hunter=false end if
dq.prog then dq.firstTime()end dq.spot=nil dq.target=nil dq.pin=nil dq.progGoal=
dq.prog and dP()or nil dq.fresh=true local fr=dN[e:get('zone')]if fq=='combat'
and fr and next(fr.Spawners or{})==nil then local fs for ft,fu in dq.chain do if
dJ(fu.zone)then fs=fu.zone end end if fs then pcall(dr.Fire,dr,'zones/teleport',
fs)end end dq.say(fq=='stop'and'Farm coup\u{e9}'or fq=='prog'and
'Auto Progress allum\u{e9}'or'Combat allum\u{e9}')end local function fq()if not
isfile(fo)then return end local fr,fs=pcall(function()return et:JSONDecode(
readfile(fo))end)pcall(delfile,fo)if fr and type(fs)=='table'and os.time()-(
tonumber(fs.at)or 0)<60 and(fs.mode=='combat'or fs.mode=='prog'or fs.mode==
'stop')then fp(fs.mode)end end function dq.order(fr,fs)if tostring(fr)==
tostring(b.UserId)then fp(fs)else pcall(writefile,'SGHub-cmd-'..fr..'.json',et:
JSONEncode({mode=fs,at=os.time()}))end end task.spawn(function()local fr=0 while
s.Parent do task.wait(1)fr+=1 local fs,ft=pcall(function()fm(e:get())fq()end)if
not fs and fr%60==1 then l.event(3,'Mesures : '..tostring(ft))end if fr%10==5
then pcall(dq.siblings)end if fr%10==3 then pcall(fn)end if fr%30==0 then pcall(
function()writefile(fg,et:JSONEncode(fh))end)end end end)local fr=cH[19]a8(fr,
'Profils','Un clic r\u{e8}gle tout. En dessous, ce qui te rapporte le plus.')
local function fs(ft,fu)for fv,fw in am do if fw.Stat==ft then k.drink[fw._id]=
fu or nil end end end local ft={{'power','Power','Farm et potions Power',
function()fs('Power',true)fs('Coins',false)k.eco=false eX(false)end},{'coins',
'Thune','Meilleur monde, potions Coins',function()fs('Coins',true)fs('Power',
false)k.eco=false eX(false)dq.prog=false dq.on=true dq.bpq=false table.clear(dq.
picked)local ft for fu,fv in dq.chain do if dJ(fv.zone)then ft=fv.zone end end
local fu=e:get('zone')if ft and fu~=ft and dN[fu]then dq.pin=nil pcall(dr.Fire,
dr,'zones/teleport',ft)end end},{'night','AFK nuit',
'Power, raids, \u{e9}conomie',function()fs('Power',true)fs('Coins',false)dq.
modes=true k.eco=true end}}local fu={}for fv,fw in ft do local fx=x(fr,(fv-1)*
161,62,156,'',function()dq.pause(false)fw[4]()if not dq.prog then dq.on=true end
if aa.merchant then aa.merchant.use=true end k.profile=fw[1]dq.say('Profil '..fw
[2])end)fx.Size=n(156,56)w(fx,14,8,130,22,fw[2],q,15).FontFace=l.bold w(fx,14,30
,138,18,fw[3],r,10)fu[fw[1] ]=fx end w(fr,0,132,260,26,
'Gain par heure, mesur\u{e9} sur ce compte',q,14)local fv=x(fr,350,130,128,'',
function()end)l.select(fv,function()return{{'Power','p'},{'Coins','c'}}end,
function(fw)k.rateBy=fw end)local fw={}for fx=1,6 do local fy=t(fr,0,166+(fx-1)*
39,478,35,'141A2C')az(fy,'2B3858',0.5)fw[fx]={card=fy,name=w(fy,14,6,230,23,'',q
,13),rate=a4(fy,236,6,228,23,'',o,13)}end local function fx()local fy,fz=k.
rateBy or'p',{}for fA,fB in fh.places do if fi[fA]and fB.s>=60 then table.
insert(fz,{id=fA,rate=fB[fy]*3600/fB.s,s=fB.s})end end table.sort(fz,function(fA
,fB)return fA.rate>fB.rate end)return fz end local fy=w(fr,0,408,290,30,'',r,11)
fy.TextWrapped=true local fz=false x(fr,300,408,178,'Appliquer cet ordre',
function()if fz then return end fz=true task.spawn(function()for fA=1,20 do
local fB,fC={},{}for fD,fE in fx()do fC[fE.id]=fD end local fD={}for fE,fF in
require(ad.AutoGamemodesConfig):GetOrdered((e:get('AutoGamemodes')or{}).Order)do
table.insert(fD,fF.Id)end local fE for fF=2,#fD do if fC[fD[fF] ]and(not fC[fD[
fF-1] ]or fC[fD[fF] ]<fC[fD[fF-1] ])then fE=fD[fF]break end end if not fE or not
s.Parent then break end pcall(dr.Fire,dr,'autoGamemodes/move',fE,-1)task.wait(
0.7)end fz=false end)end)local fA=cH[20]a8(fA,'Objectifs',
'Combien de temps il reste, \u{e0} ta vitesse actuelle.')local fB={}for fC=1,2
do local fD=t(fA,0,62+(fC-1)*56,478,50,'141A2C')az(fD,'2B3858',0.5)fB[fC]={title
=w(fD,14,5,300,22,'',q,14),info=w(fD,14,26,300,18,'',r,11),eta=a4(fD,300,13,164,
24,'',o,15)}end w(fA,0,178,478,22,'Objets de gacha manquants',q,14)local fC=a6(
fA,204,118)local fD={}local fE=t(fA,0,332,478,112,'141A2C')az(fE,'2B3858',0.5)w(
fE,14,6,300,20,'Power gagn\u{e9}, 7 derniers jours',r,11)local fF={}for fG=1,7
do local fH=14+(fG-1)*65 fF[fG]={bar=t(fE,fH+10,80,40,2,o),value=w(fE,fH,24,60,
14,'',r,9),day=w(fE,fH,92,60,14,'',r,10)}fF[fG].value.TextXAlignment=Enum.
TextXAlignment.Center fF[fG].day.TextXAlignment=Enum.TextXAlignment.Center l.
bind(fF[fG].bar,'BackgroundColor3',o)end local function fG(fH)if fH~=fH or fH>=
8640000 then return'tr\u{e8}s long'end if fH>=86400 then return string.format(
'%d j %d h',fH//86400,fH//3600%24)end if fH>=3600 then return string.format(
'%d h %02d',fH//3600,fH//60%60)end return math.max(1,math.ceil(fH/60))..' min'
end local function fH(fI,fJ)local fK,fL,fM=0,0,nil for fN,fO in fI.Items do
local fP=fO.WeightOverride or(fO.Rarity or{}).Weight or 0 fK+=fP if fN==fJ then
fL=fP fM=(fO.Rarity or{})._id end end if fL<=0 or fK<=0 then return nil end
local fN,fO=fL/fK,nil for fP,fQ in fI.Pity or{}do if fQ.GuaranteedRarity==fM
then fO=fQ.Threshold end end return fO and(1-(1-fN)^fO)/fN or 1/fN,fO,fM end
function dq.ease(fI)local fJ,fK,fL=dQ[fI],(e:get('GachaOwned')or{})[fI]or{},math
.huge for fM in fJ.Items do if not fK[fM]then fL=math.min(fL,(fH(fJ,fM))or math.
huge)end end return fL end local function fI(fJ)local fK,fL=fB[1],fJ.Rankup.
Level if fL>=g.MAX_LEVEL then fK.title.Text='Rang maximum atteint'fK.info.Text=
''fK.eta.Text=''else local fM=g.GetRankupCost(fL)fK.title.Text='Rang '..(fL+1)fK
.info.Text=type(fM)=='number'and ac(math.min(fJ.Power,fM))..' / '..ac(fM)..
' Power'or''fK.eta.Text=type(fM)~='number'and''or fJ.Power>=fM and'Pr\u{ea}t'or(
eJ.powerH or 0)>0 and fG((fM-fJ.Power)/eJ.powerH*3600)or'Mesure...'end local fM,
fN=fB[2],dP()if not fN or not fN.need then fM.title.Text=
'Toutes les missions sont finies'fM.info.Text=''fM.eta.Text=''else local fO=
tostring(fN.line)..tostring(fN.stage)..tostring(fN.zone)if fj.key~=fO or fN.have
<fj.from then fj={key=fO,from=fN.have,at=os.clock()}end local fP=(fN.have-fj.
from)/math.max(1,os.clock()-fj.at)fM.title.Text=tostring(fN.name or'Mission')fM.
info.Text=((dN[fN.zone]or{}).DisplayName or fN.zone)..'   \u{b7}   '..ac(fN.have
)..' / '..ac(fN.need)..(fN.of and'   \u{b7}   mission '..fN.stage..' sur '..fN.
of or'')fM.eta.Text=fP>0 and fG((fN.need-fN.have)/fP)or'Mesure...'end local fO=(
fJ.GachaStats or{}).TotalSpins or 0 local fP=(fO-fk.from)*3600/math.max(1,os.
clock()-fk.at)local fQ={}for fR,fS in dQ do if dJ(fS.RequireZone)then for fT,fU
in fS.Items do if not((fJ.GachaOwned or{})[fR]or{})[fT]then local fV,fW,fX=fH(fS
,fT)if fV then table.insert(fQ,{name=fU.Name or fT,from=fS.DisplayName,n=fV,cap=
fW,rarity=fX,left=(fJ.Inventory.Items[fS.Cost.SubType]or 0)//fS.Cost.Amount})end
end end end end table.sort(fQ,function(fR,fS)return fR.n<fS.n end)for fR,fS in
fQ do local fT=fD[fR]if not fT then local fU=t(fC,0,(fR-1)*42,467,38,'141A2C')fT
={card=fU,name=w(fU,14,2,260,19,'',q,12),info=w(fU,14,19,300,16,'',r,10),eta=a4(
fU,300,8,153,22,'',o,13)}fD[fR]=fT end fT.card.Visible=true fT.name.Text=fS.name
..'   \u{b7}   '..fS.from..'   \u{b7}   '..tostring(fS.rarity)fT.info.Text=
'environ '..ac(math.ceil(fS.n))..' tirages'..(fS.cap and', garanti \u{e0} '..ac(
fS.cap)or'')..'   \u{b7}   de quoi en faire '..ac(fS.left)fT.eta.Text=fP>30 and
'~ '..fG(fS.n/fP*3600)or'auto \u{e9}teint'end for fR=#fQ+1,#fD do fD[fR].card.
Visible=false end fC.CanvasSize=n(0,#fQ*42)local fR=0 for fS=1,7 do fR=math.max(
fR,(fh.days[os.date('%Y-%m-%d',os.time()-(7-fS)*86400)]or{}).p or 0)end for fS,
fT in fF do local fU=os.time()-(7-fS)*86400 local fV=(fh.days[os.date('%Y-%m-%d'
,fU)]or{}).p or 0 local fW=fR>0 and math.max(2,46*fV/fR)or 2 fT.bar.Size=n(40,fW
)fT.bar.Position=n(14+(fS-1)*65+10,88-fW)fT.value.Text=fV>0 and ac(fV)or''fT.day
.Text=os.date('%d/%m',fU)end end local fJ=false local fK fK=x(e4,0,404,478,
'Mettre \u{e0} jour SGHub',function()if fJ then return end fJ=true fK.Text=
'T\u{e9}l\u{e9}chargement...'task.spawn(function()local fL,fM=pcall(function()if
cJ and isfile('Pulse.luau')then return readfile('Pulse.luau')end return game:
HttpGet(
[[https://raw.githubusercontent.com/SpeedyGodsHub/SGHub/main/SGHub.luau]])end)
local fN=fL and type(fM)=='string'and#fM>50000 and loadstring(fM,'SGHub')if not
fN then fJ=false fK.Text='\u{c9}chec, r\u{e9}essaie plus tard'return end fK.Text
='Mise \u{e0} jour...'task.wait(6)fN()end)end)function l.drawMore(fL)if a3==20
then fI(fL)return end for fM,fN in fu do a5(fN,k.profile==fM)end fv.Text=k.
rateBy=='c'and'Coins'or'Power'local fM=fx()for fN,fO in fw do local fP=fM[fN]fO.
card.Visible=fP~=nil if fP then fO.name.Text=fN..'.  '..fi[fP.id]fO.rate.Text=
ac(fP.rate)..' / h   \u{b7}   '..fG(fP.s)end end fy.Text=fz and
"Je change l'ordre..."or#fM==0 and'Mesure en cours, il faut 1 min par endroit.'
or"Change l'ordre des raids et donjons dans Modes de jeu."end function l.
drawExtra(fL)if a3==16 then e3()elseif a3==17 then e6.Text=ey~=''and ey or k.
hook and'Lien enregistr\u{e9}'or"Aucun lien : rien n'est envoy\u{e9}"for fM,fN
in e8 do l.flip(fN,'',fM=='eco'and k.eco==true or fM~='eco'and k.hookFor[fM]==
true)end else local fM=os.clock()-eJ.since fb.Text=fM<30 and'Mesure...'or ac(eJ.
coinsH or 0)fc.Text='mesur\u{e9} sur '..fM//60 ..' min'local function fN(fO,fP,
fQ,fR)fe[fO].title.Text=fP fe[fO].info.Text=fQ fe[fO].ok.Text=fR and'OK'or
'\u{c0} faire'l.bind(fe[fO].ok,'TextColor3',fR and'6CE5AF'or'FFC46B')end local
fO for fP,fQ in dq.chain do if dJ(fQ.zone)then fO=fQ.zone end end fN(1,
'Meilleur monde : '..((dN[fO]or{}).DisplayName or tostring(fO)),
'Le dernier monde d\u{e9}bloqu\u{e9}, dans Farm > Combat',fL.zone==fO)local fP=(
(fL.LevelUp or{}).Points or{})local fQ=0 for fR,fS in fP do fQ+=fS end fN(2,
'Points dans Coins : '..(fP.Coins or 0)..' / '..fQ,
'\u{c0} faire dans le jeu, menu Stats. Regarde le prix de Reset avant.',fQ>0 and
(fP.Coins or 0)>=fQ*0.9)local fR=fL.Artifacts or{}fN(3,'Artefact Coins',
'\u{c0} \u{e9}quiper dans le jeu, menu Artifacts',((fR.Equipped or{}).
CoinsArtifact)==true)local fS,fT=0,false for fU,fV in fd do fS+=fL.Inventory.
Items[fV._id]or 0 fT=fT or k.drink[fV._id]==true end dq.coinPots=fT fN(4,
'Boire les potions Coins','Tu en as '..fS,fT)fe[4].ok.Text=''l.flip(ff,'',fT)end
end end if cJ then local et=cH[13]a8(et,'Archive',
'Toutes les donn\u{e9}es du jeu \u{2014} visible seulement par toi.')local eu=
a6(et,96,348)j('UIListLayout',eu,{Padding=UDim.new(0,4),SortOrder=Enum.SortOrder
.LayoutOrder})eu.AutomaticCanvasSize=Enum.AutomaticSize.Y local ev=0 local 
function ew()for ex,ey in eu:GetChildren()do if ey:IsA('GuiObject')then ey:
Destroy()end end ev=0 end local function ex(ey)ev+=1 local ez=w(eu,0,0,478,28,ey
,o,15)ez.LayoutOrder=ev ez.FontFace=l.serif ez.Size=n(478,28)end local function 
ey(ez,eA,eB)ev+=1 local eC=t(eu,0,0,478,24,'141A2C')eC.LayoutOrder=ev eC.Size=n(
478,24)w(eC,10,0,300,24,ez,q,12)if eA then a4(eC,250,0,218,24,eA,eB or cA,12)end
return eC end local ez for eA,eB in d:GetDescendants()do if eB:IsA(
'ModuleScript')and eB.Name=='StringUtils'then local eC,eD=pcall(require,eB)if eC
then ez=eD break end end end local function eA(eB)if ez then local eC,eD=pcall(
function()return ez:abbreviate(eB)end)if eC then return eD end end return ac(eB)
end local eB={mode=1,room=nil}local eC={}for eD,eE in require(ad.Zones).
Directory do for eF,eG in eE.Spawners or{}do if eG.EnemyId then eC[tostring(eG.
EnemyId)]=eD end end end local eD={{'Ennemis',function()local eD={}for eE,eF in
require(ad.Enemies).Directory do local eG=eC[eE]or'autre'eD[eG]=eD[eG]or{}table.
insert(eD[eG],{id=eE,e=eF})end for eE,eF in eD do ex('Ennemis \u{b7} '..eE)table
.sort(eF,function(eG,eH)return(eG.e.MaxHealth or 0)<(eH.e.MaxHealth or 0)end)for
eG,eH in eF do ey((eH.e.DisplayName or eH.id)..'  \u{b7}  '..tostring(eH.e.
Difficulty or''),eA(eH.e.MaxHealth or 0)..' PV')end end end},{'Champions',
function()for eD,eE in require(ad.Player.ChampionsGachaConfig).Zones do ex(
'Champions \u{b7} '..eD)for eF,eG in eE.Champions or{}do local eH=eG.Drop if eH
then ey((eH.Name or eH.Id)..'  \u{b7}  '..tostring(eG.Rarity and eG.Rarity.Name)
,'x'..tostring(eH.Multiplier))end end end end},{'Raids & Donjons',function()
local eD=require(ad:FindFirstChild('Dungeon',true))local eE={{n='Frooze',m=
require(ad:FindFirstChild('Raid',true)),kind='wave'},{n='No\u{eb}l',m=require(ad
:FindFirstChild('ChristmasRaid',true)),kind='wave'},{n='Easy',m=eD,phase=eD.
PHASES[1],kind='room'},{n='Medium',m=eD,phase=eD.PHASES[2],kind='room'},{n=
'Hard',m=eD,phase=eD.PHASES[3],kind='room'}}local function eF()ew()local eG=eE[
eB.mode]local eH=eG.kind=='wave'and eG.m.WAVE_COUNT or eG.m.ROOM_AMOUNT if not
eB.room or eB.room>eH then eB.room=eH end ev+=1 local eI=t(eu,0,0,478,32,
'0E1322')eI.LayoutOrder=ev eI.Size=n(478,32)eI.BackgroundTransparency=1 for eJ,
eK in eE do local eL=x(eI,(eJ-1)*96,0,92,eK.n,function()eB.mode=eJ eB.room=nil
eF()end)eL.TextSize=12 a5(eL,eJ==eB.mode)end ev+=1 local eJ=t(eu,0,0,478,34,
'141A2C')eJ.LayoutOrder=ev eJ.Size=n(478,34)w(eJ,12,0,160,34,(eG.kind=='wave'and
'Vague'or'Room')..'  '..eB.room..' / '..eH,q,14)local function eK(eL)eB.room=
math.clamp(eB.room+eL,1,eH)eF()end x(eJ,250,3,34,'\u{2212}',function()eK(-1)end)
x(eJ,288,3,46,'-10',function()eK(-10)end)x(eJ,338,3,46,'+10',function()eK(10)end
)x(eJ,388,3,34,'+',function()eK(1)end)x(eJ,426,3,46,'Max',function()eB.room=eH
eF()end)ex((eG.kind=='wave'and'Vague 'or'Room ')..eB.room..
'  \u{b7}  Mob et Boss par joueurs')for eL=1,12 do ev+=1 local eM=t(eu,0,0,478,
24,'141A2C')eM.LayoutOrder=ev eM.Size=n(478,24)w(eM,10,0,66,24,eL..' j',q,12)
local eN,eO,eP=pcall(function()local eN=eG.kind=='wave'and eG.m.
GetWaveEnemyHealth(eB.room)or eG.m.GetRoomEnemyHealth(eG.phase,eB.room)local eO=
eG.m.GetPartyHealthMultiplier(eL)return eN*eO,eN*eG.m.GetBossHealthMultiplier(eB
.room)*eO end)if eN then w(eM,80,0,190,24,'Mob  '..eA(eO),r,12)a4(eM,285,0,183,
24,'Boss  '..eA(eP),o,12)else a4(eM,80,0,388,24,'\u{2014}',r,12)end end end eF()
end},{'Titres',function()ex('Titres')for eD,eE in(require(ad.Titles).Directory
or{})do ey(type(eE)=='table'and(eE.DisplayName or eD)or tostring(eE),tostring(eD
),p)end end},{'Notations',function()ex(
'Notations  \u{b7}  du plus petit au plus grand')local eD={'mille','million',
'milliard','billion','billiard','trillion','trilliard','quadrillion',
'quadrilliard','quintillion','quintilliard'}for eE=1,102 do local eF=eA(10^(3*eE
)):match('^[%d%.,]+%s*(%a%w*)$')if not eF then break end local eG=ab[eE+1]ey(eF
..(eD[eE]and'  \u{b7}  '..eD[eE]or'')..(eG and eG~=eF and'  \u{b7}  '..eG..
' dans SGHub'or''),'1 et '..(3*eE)..' z\u{e9}ros')end end}}local eE={}for eF,eG
in eD do eE[eF]=x(et,(eF-1)*96,56,92,eG[1],function()for eH,eI in eE do a5(eI,eH
==eF)end ew()eG[2]()eu.CanvasPosition=Vector2.zero end)eE[eF].TextSize=12 end
a5(eE[1],true)eD[1][2]()end local function et(eu)if a3==8 then for ev,ew in di
do ew.here.Visible=eu.zone==ew.key if ew.g then local ex,ey=0,0 for ez in ew.g.
Items do ey+=1 if((eu.GachaOwned or{})[ew.id]or{})[ez]then ex+=1 end end ew.
owned.Text=ex..' / '..ey ew.tile.Text=ew.g.DisplayName..'    \u{b7}    '..ex..
' / '..ey..' obtenus    \u{203a}'local ez=ew.g.Cost local eA=eu.Inventory.Items[
ez.SubType]or 0 local eB=require(ad.Items).Directory[ez.SubType]ew.status.Text=
ac(eA)..' '..(eB and eB.DisplayName or ez.SubType)..'   \u{b7}   '..ez.Amount..
' par tirage'else ew.status.Text='Voir les syst\u{e8}mes de la zone'end end
elseif a3>=19 then l.drawMore(eu)elseif a3>=16 then l.drawExtra(eu)elseif a3==7
then dq.draw(eu)elseif a3==9 then l.drawGames(eu)elseif a3==11 then l.drawAuto(
eu)elseif a3==12 then l.drawSummon(eu)elseif a3==14 then l.drawMerchant(eu)
elseif a3==15 then l.drawProg(eu)end end local eu={}local function ev()cP:
ClearAllChildren()local ew=cM.Text:lower()local ex=0 local function ey(ez,eA)if
ex>=7 or not ez:lower():find(ew,1,true)then return end x(cP,8,7+ex*34,344,ez,
function()cM.Text=''cP.Visible=false eA()end)ex+=1 end if ew~=''then for ez,eA
in cG do ey(eA,function()bi(ez)end)end for ez,eA in di do ey(eA.c.DisplayName..(
eA.g and'  \u{b7}  '..eA.g.DisplayName or''),function()bi(8)dh.CanvasPosition=
Vector2.new(0,(ez-1)*141)end)end ey('Apparence et th\u{e8}mes',function()bi(6)l.
switch(true)end)ey('R\u{e9}glages  \u{b7}  Mode anonyme et raccourci',function()
bi(6)end)end if ex==0 and ew~=''then w(cP,12,4,330,35,'Aucun r\u{e9}sultat',r,14
)ex=1 end cP.Size=n(360,13+ex*34)cP.Visible=ex>0 end cM:
GetPropertyChangedSignal('Text'):Connect(ev)local ew=-3 function l.tick(ex,ey)if
not cD.Visible then return end cV.Text=k.anon and'Joueur priv\u{e9}'or'@'..b.
Name cU.Image=k.anon and''or aM if ex-ew>=0.8 then ew=ex local ez=e:get()cX.Text
=tostring(ez.zone)cY.Text=string.format('%02d:%02d:%02d',ey//3600,ey//60%60,ey%
60)cW.Text=bQ.Text..' Power'et(ez)end end local ex=l.onPage l.onPage=function()
ew=-3 cM.Text=''ex()cV.Text=k.anon and'Joueur priv\u{e9}'or'@'..b.Name cU.Image=
k.anon and''or aM end local function ey(ez)if ez:IsA('TextButton')and not ez:
IsDescendantOf(da)and not ez:IsDescendantOf(cE)and not ez:IsDescendantOf(cP)then
ez.Activated:Connect(function()if ez.Text~=''then c2(2,ez.Text:sub(1,40))end end
)end end for ez,eA in s:GetDescendants()do ey(eA)end _(s.DescendantAdded,ey)c2(3
,'Interface charg\u{e9}e')end l.workspace()l.style()local cA=false bi(1)local 
function cB()if b_.BackgroundColor3~=m(o)then l.primary(b_)end local cC=s.
AbsoluteSize v.Scale=math.max(0.1,math.min(cC.X/(u.Size.X.Offset+6),cC.Y/(u.Size
.Y.Offset+6),k.zoom))local cD=u.Position local cE,cF=u.AbsoluteSize.X,u.
AbsoluteSize.Y u.Position=n(math.clamp(cD.X.Offset,-cE,cC.X),math.clamp(cD.Y.
Offset,-cF,cC.Y))local cG=os.clock()local cH=e:get('Stats.DamageDealt')if cH and
V and cH>V then local cI=cH-V if R==0 then T=cG end U=cG R+=1 Q+=cI table.
insert(P,{cG,cI})end V=cH ax(cG,cH)while P[1]and cG-P[1][1]>=1 do table.remove(P
,1)end local cI=0 for cJ,cK in P do cI+=cK[2]end S=math.max(S,cI)bR.Text=ac(cI)l
.dpsNow=cI local cJ=e:get('Power')bQ.Text=cJ and ac(cJ)or'\u{2014}'local cK=e:
get('Stats.PowerGained')if not cK or not N or cK<N then N=cK O=cG end local cL=
cG-O local cM=cK and N and cL>=5 and(cK-N)*3600/cL if cM and not cA then ba=true
end cA=not not cM if cG-X>=0.5 then X=cG local cN=e:get('zone')local cO=l.
hourMode==3 or(l.hourMode==1 and(cN=='ChristmasRaid'or cN=='christmasvillage'))
local cP=(cO and e:get('ChristmasPower')or cK)or 0 local cQ=l.barLast and cP-l.
barLast or 0 if l.barEv~=cO then cQ=0 table.clear(W)end l.barLast,l.barEv=cP,cO
table.insert(W,math.max(0,cQ))if#W>36 then table.remove(W,1)end end do local cN,
cO=os.clock(),#W local cP,cQ,cR={},-math.huge,math.huge for cS=1,84 do local cT,
cU=0,0 if cO>0 then local cV=math.floor(1+(cO-1)*(cS-1)/83+0.5)for cW=math.max(1
,cV-4),math.min(cO,cV+4)do cT+=W[cW]cU+=1 end end cP[cS]=cU>0 and cT/cU or 0 cQ=
math.max(cQ,cP[cS])cR=math.min(cR,cP[cS])end local cS=cQ-cR<=math.abs(cQ)*0.01
local cT=cS and 0.25 or 0.06 local cU for cV,cW in bT do local cX=cS and 0.5 or(
cP[cV]-cR)/(cQ-cR)local cY=0.5+0.3*math.sin(cV/10-cN*0.5)+0.1*math.sin(cV/5+cN*
0.7)local cZ=130-80*(cX*(1-cT)+cY*cT)cW.col.Position=n(211+(cV-1)*3,cZ)cW.col.
Size=n(3,135-cZ)cW.col.Visible=not k.curve if cW.seg then local c_=211+(cV-1)*3
for c0,c1 in{cW.seg,cW.glow}do c1.Position=n(c_,(cZ+cU)/2)c1.Size=n(math.sqrt(9+
(cZ-cU)^2)+1,c1.Size.Y.Offset)c1.Rotation=math.deg(math.atan2(cZ-cU,3))end end l
.hud.levels[cV]=(130-cZ)/80 cU=cZ end if k.hud==true then for cV=1,42 do local
cW,cX=0,0 for cY=math.max(1,2*cV-10),math.min(84,2*cV+10)do cW+=l.hud.levels[cY]
cX+=1 end l.hud.point(cV,cW/cX)end end local cV=16+4*math.sin(cN*3)l.barHalo.
Size=n(cV,cV)l.barHalo.Position=n(461-cV/2,cU-cV/2)l.barDot.Position=n(458,cU-
3.5)end local cN=e:get('ChristmasPower')local cO=e:get('zone')local cP=cO==
'ChristmasRaid'or cO=='christmasvillage'if cN and l.eventLast then l.eventTotal
+=math.max(0,cN-l.eventLast)end l.eventLast=cN if cP~=l.inEvent then l.inEvent=
cP l.eventTotal=0 l.eventStart=cG end local cQ=l.hourMode==3 or(l.hourMode==1
and cP)local cR=cQ and(cG-l.eventStart)or cL local cS=cQ and l.eventTotal or(cK
and N and cK-N or 0)local cT=cM if cQ then cT=cN and cR>=5 and cS*3600/cR or nil
end if cG-(l.graphAt or 0)>=2 then local cU=l.graphHist or{}l.graphHist=cU local
cV,cW=l.graphGain,l.graphAt if l.graphMode~=cQ or(cV and cS<cV)then table.clear(
cU)cV=nil end if cV and cG>cW then table.insert(cU,(cS-cV)*3600/(cG-cW))if#cU>87
then table.remove(cU,1)end end l.graphAt,l.graphGain,l.graphMode=cG,cS,cQ local
cX,cY=0,math.huge for cZ,c_ in cU do cX=math.max(cX,c_)cY=math.min(cY,c_)end l.
graphLabel.Text=#cU>1 and('Haut '..ac(cX)..'  \u{b7}  Bas '..ac(cY)..' /h')or
'Courbe Power/h\u{2026}'end if l.graphHist and l.art.Visible then local cU,cV=l.
graphHist,os.clock()local cW,cX,cY=#cU,-math.huge,math.huge for cZ,c_ in cU do
cX=math.max(cX,c_)cY=math.min(cY,c_)end local cZ=cW<2 or cX-cY<=math.abs(cX)*
0.01 local c_=cZ and 0.35 or 0.12 local c0 for c1,c2 in l.graph do local c3,c4=
c1-87+cW,0.5 if not cZ and c3>=1 then local c5,c6=0,0 for c7=math.max(1,c3-3),
math.min(cW,c3+3)do c5+=cU[c7]c6+=1 end c4=(c5/c6-cY)/(cX-cY)end local c5=0.5+
0.3*math.sin(c1/9+cV*0.4)+0.1*math.sin(c1/4-cV*0.6)local c6=104-78*(c4*(1-c_)+c5
*c_)c2.col.Position=n((c1-1)*3,c6)c2.col.Size=n(3,117-c6)if c2.seg then local c7
=(c1-1)*3+1.5 for c8,c9 in{c2.seg,c2.glow}do c9.Position=n(c7-1.5,(c6+c0)/2)c9.
Size=n(math.sqrt(9+(c6-c0)^2)+1,c9.Size.Y.Offset)c9.Rotation=math.deg(math.
atan2(c6-c0,3))end end c0=c6 end local c1=18+4*math.sin(cV*3)l.graphHalo.Size=n(
c1,c1)l.graphHalo.Position=n(259-c1/2,c0-c1/2)l.graphDot.Position=n(255,c0-4)end
l.hourTitle.Text=cQ and'POWER NO\u{cb}L / HEURE'or'POWER / HEURE'l.
hourModeButton.Text=({'Auto','Principal','No\u{eb}l'})[l.hourMode]l.pins[2].
title.Text=cQ and'No\u{eb}l / h'or'Power / h'l.miniRate.Text=l.pins[2].title.
Text bN.Text=string.format('+%s en %02d:%02d:%02d',ac(cS),cR//3600,cR//60%60,cR%
60)bS.Text=(l.dpsNow or 0)>0 and'En combat'or'En attente de d\u{e9}g\u{e2}ts'l.
peakRate=math.max(l.peakRate or 0,cT or 0)bO.Text=cT and(ac(cT)..' /h')or(cR<5
and('Mesure '..math.ceil(5-cR)..' s')or'Indisponible')bV.Text=l.peakRate>0 and
ac(l.peakRate)or'\u{2014}'bW.Text=ac(cS)bX.Text=cT and ac(cT)or'Mesure\u{2026}'
bY.Text='Multiplicateur de rang  \u{d7}'..ac(g.GetPowerMultiplier(e:get(
'Rankup.Level')or 1))bZ.Text=cM and'Moyenne depuis le d\u{e9}but de la session'
or'Calcul du Power/h apr\u{e8}s 5 secondes'if cP then bZ.Text=cQ and(
'Power de No\u{eb}l  \u{b7}  '..ac(cN or 0))or
'Zone de No\u{eb}l \u{b7} Power principal hors \u{e9}v\u{e9}nement'end aR[1].
Text=bQ.Text aR[2].Text=cT and ac(cT)or'Mesure\u{2026}'aR[3].Text=bR.Text for cU
,cV in l.pins do cV.value.Text=aR[cU].Text end l.chip.Visible=k.hud==true local
cU=l.hud cU.title.Text=cQ and'No\u{eb}l / h'or'Power / h'cU.rate.Text=aR[2].Text
cU.dps.Text=bR.Text cU.gain.Text='+'..ac(cS)..' gagn\u{e9}'cU.time.Text=string.
format('%02d:%02d:%02d',cR//3600,cR//60%60,cR%60)if not u.Visible or aQ.Visible
then return end l.tick(cG,cL)if a3==6 then bG()end if a3==2 then cl(cG,cT,cQ)
elseif a3==3 and ba then cv(cT)elseif(a3==4 or a3==5)and cG-aw>=2 then aw=cG
local cV,cW=ao()if a3==4 then cy(cV)else cx(cV,cW)end end end cB()local cC=0 _(
game:GetService('RunService').Heartbeat,function(cD)cC+=cD if cC>=0.1 then cC=0
cB()end end)return aa