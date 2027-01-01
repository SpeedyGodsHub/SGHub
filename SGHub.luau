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
'POWER','POWER / H','DPS','Coins / h'}do local aU=12+(aS-1)*86 local aV=w(aQ,aU,
7,84,17,aT,r,11)if aS==2 then l.miniRate=aV end aR[aS]=w(aQ,aU,24,84,32,
'\u{2014}',aS%2==0 and o or q,16)end local aS,aT local function aU(aV)aO.Visible
=not aV aQ.Visible=aV u.Size=aV and n(380,145)or n(666,554)aD.Size=n(aV and 285
or 666,69)aH.Visible=not aV aS.Parent=aV and u or aP aT.Parent=aV and u or aP aS
.Position=aV and n(289,20)or n(8,350)aT.Position=aV and n(331,20)or n(75,350)aS.
Size=n(aV and 36 or 60,30)aT.Size=n(aV and 36 or 60,30)aS.Text=aV and'+'or'Mini'
aT.Text=aV and'\u{d7}'or'Cacher'if l.layout then l.layout()end end local 
function aV()local aW=s.AbsoluteSize local aX,aY,aZ=u.Position,u.AbsoluteSize.X,
u.AbsoluteSize.Y if aX.X.Offset+aY<60 or aX.X.Offset>aW.X-60 or aX.Y.Offset+aZ<
60 or aX.Y.Offset>aW.Y-60 then u.Position=n(math.clamp(aX.X.Offset,0,math.max(0,
aW.X-aY)),math.clamp(aX.Y.Offset,0,math.max(0,aW.Y-aZ)))end end local aW=false
local function aX()u.Visible=not u.Visible if u.Visible then aV()end aW=false
end do local aY=t(s,0,0,44,44,o)aY.Name='Orb'aY.Active=true aY:
FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(1,0)aA(aY,o,p,45)az(aY,q
,0.35).Thickness=2 aC(aY,12,12,0,'0D1D30',true)l.logo(aY)l.float(aY,'orb',12,8,
aX)local aZ=t(s,0,0,232,96,'0C1020')aZ.Name='Hud'aZ.Active=true aZ:
FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(0,14)aA(aZ,'070B16',
'0C1020',60)aZ.BackgroundTransparency=0.08 l.bindings[j('UIGradient',az(aZ,
'FFFFFF',0.35),{Color=ColorSequence.new(m(o),m(p)),Rotation=30})]={Gradient={o,p
}}local a_={title=w(aZ,14,9,120,16,'Power / h',r,11),rate=w(aZ,14,24,134,28,
'\u{2014}',o,22),dps=w(aZ,140,26,78,24,'0',q,16),gain=w(aZ,14,74,130,16,'',q,11)
,time=w(aZ,140,74,78,16,'',r,11)}local a0=w(aZ,140,9,78,16,'DPS',r,11)for a1,a2
in{a_.dps,a_.time,a0}do a2.TextXAlignment=Enum.TextXAlignment.Right end a_.
levels={}local a1,a2={},nil for a3=1,42 do local a4=j('Frame',aZ,{Size=n(5,1),
BorderSizePixel=0})l.bind(a4,'BackgroundColor3',o)j('UIGradient',a4,{Rotation=90
,Transparency=NumberSequence.new(0.62,1)})a1[a3]={col=a4,seg=a3>1 and aB(aZ,0,0,
1,1,o,1.6)or nil}end function a_.point(a3,a4)local a5,a6=14+(a3-1)*4.95,71-17*
math.clamp(a4,0,1)local a7=a1[a3]a7.col.Position=n(a5,a6)a7.col.Size=n(a3<42 and
5 or 1,72-a6)if a7.seg then a7.seg.Position=n(a5-2.5,(a6+a2)/2)a7.seg.Size=n(
math.sqrt(4.95^2+(a6-a2)^2)+0.8,1.6)a7.seg.Rotation=math.deg(math.atan2(a6-a2,
4.95))end a2=a6 end a_.dpsTitle=a0 l.hud=a_ l.float(aZ,'chip',66,8)l.chip=aZ end
aS=x(u,574,20,36,'\u{2212}',function()aU(aO.Visible)end)aT=x(u,616,20,36,
'\u{d7}',aX)aU(false)local aY=w(aP,13,421,120,24,'',o,12)w(aP,13,399,123,22,
'Afficher / masquer',r,11)local function aZ()return k.key==Enum.KeyCode.
RightShift and'Maj droite'or k.key==Enum.KeyCode.LeftShift and'Maj gauche'or k.
key.Name end aY.Text=aZ()_(h.InputBegan,function(a_,a0)if a_.UserInputType~=Enum
.UserInputType.Keyboard or h:GetFocusedTextBox()then return end if aW then aW=
false if a_.KeyCode~=Enum.KeyCode.Escape and a_.KeyCode~=Enum.KeyCode.Unknown
then k.key=a_.KeyCode aY.Text=aZ()end elseif not a0 and a_.KeyCode==k.key then
aX()end end)local a_,a0 aD.InputBegan:Connect(function(a1)if a1.UserInputType==
Enum.UserInputType.MouseButton1 or a1.UserInputType==Enum.UserInputType.Touch
then a_=a1 a0=u.AbsolutePosition-Vector2.new(a1.Position.X,a1.Position.Y)end end
)_(h.InputEnded,function(a1)if a1==a_ then a_=nil end end)_(h.InputChanged,
function(a1)if a_ and(a1==a_ or(a_.UserInputType==Enum.UserInputType.
MouseButton1 and a1.UserInputType==Enum.UserInputType.MouseMovement))then u.
Position=n(a0.X+a1.Position.X,a0.Y+a1.Position.Y)end end)local a1,a2={},{}local
a3=1 local function a4(a5,a6,a7,a8,a9,ba,bb,bc)local bd=w(a5,a6,a7,a8,a9,ba,bb,
bc)bd.TextXAlignment=Enum.TextXAlignment.Right return bd end local function a5(
a6,a7)a7=a7==true l.bind(a6,'BackgroundColor3',a7 and'20414B'or'212B40')l.bind(
a6,'TextColor3',a7 and o or'D3DBEC')if a6:GetAttribute('On')==a7 then return end
a6:SetAttribute('On',a7)l.bind(a6.Line,'Color',a7 and o or q)a6.Line.
Transparency=a7 and 0.45 or 0.88 end local function a6(a7,a8,a9)return j(
'ScrollingFrame',a7,{Position=n(0,a8),Size=n(478,a9),BackgroundTransparency=1,
BorderSizePixel=0,ScrollBarThickness=4,ScrollBarImageColor3=m('7586AB'),
CanvasSize=n(0,0)})end local function a7(a8,a9,ba,bb,bc,bd)local be=t(a8,a9,ba,
bb,83,'1A2336')aA(be,bd==o and'153D42'or'352954','171D33',25)az(be,bd,0.72)for
bf=0,3 do local bg=aB(be,bb-55+bf*10,74,bb-27+bf*10,10,bd,3)bg.
BackgroundTransparency=0.88 end t(be,13,16,6,6,bd)w(be,26,8,bb-33,22,bc,r,13)
return w(be,13,31,bb-22,43,'\u{2014}',bd,25)end local function a8(a9,ba,bb)
return w(a9,0,29,478,23,bb,r,12)end local function a9(ba,bb,bc)w(ba,14,bb,275,34
,bc,r,14)return a4(ba,280,bb,180,34,'\u{2014}',q,15)end local ba=true local bb=
j('Frame',aO,{Name='PowerCalculator',Position=n(173,9),Size=n(478,444),
BackgroundTransparency=1})local bc=j('Frame',aP,{Name='PowerSections',Position=
n(7,94),Size=n(128,192),BackgroundTransparency=1})t(bc,5,7,2,172,'304259')local
bd,be=true,1 local bf,bg local function bh()bc.Visible=bd bg.Text=bd and
'\u{2212}'or'+'bf.BackgroundColor3=m(a3<=5 and'20414B'or'212B40')a2[6].Position=
n(7,294)if l.shortcuts then l.shortcuts.Visible=not bd end end local function bi
(bj)if bj==3 then ba=true end a3=bj if bj<=5 then be=bj bd=true else bd=false
end bb.Visible=bj<=5 aW=false aw=-10 for bk,bl in a1 do bl.Visible=bk==bj local
bm=a2[bk]l.bind(bm,'BackgroundColor3',bk==bj and'1A3442'or'13192B')l.bind(bm.
Caption,'TextColor3',bk==bj and o or r)bm.Marker.Visible=bk==bj end bh()if l.
onPage then l.onPage()end end local function bj()if a3==6 then bi(be)else bd=not
bd bh()end end bf=x(aP,7,36,128,'',bj)bf.Name='PowerTab'bf.Size=n(128,51)w(bf,10
,3,100,21,'Calculateur',q,14)w(bf,10,23,96,23,'POWER',o,15)bg=w(bf,104,5,22,40,
'\u{2212}',o,18)for bk,bl in{'Suivi','Simuler','Bilan','Raid','Potions',
'R\u{e9}glages'}do local bm=bk<=5 a1[bk]=j('Frame',bm and bb or aO,{Name=bl,
Position=bm and n(0,0)or n(173,9),Size=n(478,444),BackgroundTransparency=1})
local bn=x(bm and bc or aP,bm and 12 or 7,bm and(bk-1)*38 or 294,bm and 116 or
128,'',function()bi(bk)end)bn.Size=n(bm and 116 or 128,bm and 34 or 40)aC(bn,9,
bm and 7 or 10,bk,bm and o or p)local bo=w(bn,36,0,bm and 79 or 90,bm and 34 or
40,bl,q,bm and 13 or 14)bo.Name='Caption't(bn,0,7,3,bm and 20 or 26,o).Name=
'Marker'a2[bk]=bn end local bk=a1[6]local bl=j('Frame',bk,{Size=n(478,444),
BackgroundTransparency=1})local bm=j('Frame',bk,{Size=n(478,444),
BackgroundTransparency=1,Visible=false})local bn,bo function l.switch(bp)bl.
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
'Archive','Marchand','Auto Progress','Comptes','Alertes','Coins','Profils',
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
junkSwords(ea,eb)local ec,ed=eb.Inventory.GetStarMultiplier,nil local function 
ee(ef,eg)return eb.Items[ef].Multipliers[1].Amount*ec(eg)end for ef,eg in{
'Right','Left'}do local eh=ea[eg]and ea.List[ea[eg] ]if eh then ed=math.min(ed
or math.huge,ee(eh.Id,eh.Stars or 1))end end local ef,eg={},{}if not ed then
return ef,eg end for eh in eb.Items do if ee(eh,#eb.Inventory.Fuse+1)<ed then ef
[eh]=true end end for eh,ei in ea.List do if ef[ei.Id]and not ei.Locked and eh~=
ea.Right and eh~=ea.Left then table.insert(eg,eh)end end return ef,eg end local
ea=0 local function eb(ec)if not dq.prog or os.clock()-ea<30 then return end ea=
os.clock()local ed=e:get('Swords')if not ed or not ed.List then return end local
ee,ef=dq.junkSwords(ed,ec)local eg=e:get('GachaOwned.SwordGacha')or{}for eh in
ee do if eg[eh]and not(ed.AutoDelete or{})[eh]then dr:Fire(
'swords/setAutoDelete',eh,true)end end if#ef>0 then dr:Fire('swords/delete',ef)
dq.say(#ef..' \u{e9}p\u{e9}es trop faibles supprim\u{e9}es')end end function dq.
spend(ec)if not ec then d7()dq.rolling=nil return end local ed,ee=d6(
'HiddenSpinToggle')if d5.id and ed and ee.Visible and ed:FindFirstChild('Title')
and ed.Title.Text=='Hide'and os.clock()-(d5.hideAt or 0)>1.5 then d5.hideAt=os.
clock()firesignal(ed.Activated)end local ef,eg,eh local ei,ej=pcall(eb,dQ.
SwordGacha)if not ei then l.event(3,'Tri des \u{e9}p\u{e9}es : '..tostring(ej))
end if not dq.noSpend then for ek,el in dq.collection()do local em=el.kind==
'gacha'and dQ[el.id]local en=em and em.Inventory and em.Visual and e:get(
tostring(em.Visual.SkinName)..'.List')local eo=0 if type(en)=='table'then for ep
in en do eo+=1 end end local ep=eo>0 and eo>=(em.Inventory.Capacity or math.huge
)if em and em.Inventory then if ep and not dq.bagFull then dq.say(
"Sac d'\u{e9}p\u{e9}es plein ("..eo..')')end if ep then d9()end dq.bagFull=ep
end if el.bag>=el.cost and not ep then if el.kind=='progress'then pcall(dr.Fire,
dr,'progressions/upgrade',el.id)else if el.id=='ChristmasGacha'then eh=el end el
.ease=dq.ease and dq.ease(el.id)or el.have if not ef or el.ease<ef.ease then ef=
el end end end end end local ek=dq.summon and dW()local el=dq.summon and(dq.
huntTask(3)or{}).Id=='Summon'if el then ek=dq.chain[1].zone end if ek then local
em=dS.Zones[ek].Cost local en=e:get(em.Type)or 0 if en>=em.Amount then eg={kind=
'champion',id=ek,name='Persos '..((dN[ek]or{}).DisplayName or ek),bag=en}end end
local em=ef or eg if ef and eg then local en=d5.kind=='champion'and eg or ef em=
(not d5.since or os.clock()-d5.since<600)and en or(en==ef and eg or ef)end if el
and eg then em=eg elseif not dq.prog then em=nil end if dq.needTeam()then local
en=d5.id=='ChristmasGacha'if eh and dY.crew and(not dY.champs or en or eh.bag>=
eh.cost*10)then em=eh elseif eg and eg.id==dU and dY.champs then em=eg end end
dq.rolling=em and em.name if not em then if d5.id then d7()end return end if d5.
id~=em.id then d7()d5={id=em.id,kind=em.kind,since=os.clock(),ready=os.clock()+2
}for en in dQ do pcall(dr.Fire,dr,'spins/stop',en)end return end if os.clock()<
d5.ready then return end if em.bag<(d5.bag or 0)then d5.moved=os.clock()end d5.
bag=em.bag if not d5.at or os.clock()-math.max(d5.at,d5.moved or 0)>6 then d5.at
=os.clock()if em.kind=='champion'then pcall(dr.Fire,dr,'champions/spin','auto',
em.id)else pcall(dr.Fire,dr,'gacha/spin',em.id,'auto')end end end local ec=0
function dq.team()if os.clock()-ec<6 then return end ec=os.clock()if e:get(
'Settings.showGachaDrops')~=false then pcall(dr.Fire,dr,'settings/set',
'showGachaDrops',false)end pcall(require(d.Client.UI.ChampionsManager).EquipBest
)if dq.fuse then pcall(dq.fuse,dW())end end function dq.firstTime()if dq.started
then return end dq.started=true dq.noSpend=false dq.summon=true dq.progEquip=
true for ed,ee in am do if ee.Stat=='Power'then k.drink[ee._id]=true end end if
aa.merchant then aa.merchant.use=true end local ed=(e:get('AutoGamemodes')or{}).
Mode or{}for ee,ef in require(ad.AutoGamemodesConfig):GetOrdered(nil)do if(ef.Id
=='Raid'or ef.Id=='ChristmasRaid'or ef.Id=='Dungeon:1')and(ed[ef.Id]or'')==''and
dJ(ef.ReferenceZone)then pcall(dr.Fire,dr,'autoGamemodes/setMode',ef.Id,'join')
end end end local ed function dq.watch()local ee=e:get()local ef={zone=ee.zone,
rank=ee.Rankup.Level,on={},done={},items={},levels={},team={},potions=0}for eg
in ee.Missions.OnGoing or{}do ef.on[eg]=true end for eg in ee.Missions.Finished
or{}do ef.done[eg]=true end for eg,eh in ee.GachaOwned or{}do for ei,ej in eh do
if ej and dQ[eg]then ef.items[eg..'/'..ei]=dQ[eg].DisplayName..' : '..((dQ[eg].
Items[ei]or{}).Name or ei)end end end for eg,eh in ee.Progressions.Levels or{}do
ef.levels[eg]=eh end for eg,eh in ee.Equipped.Champions or{}do local ei=eh and
ee.Inventory.Champions[eg]if ei then ef.team[ei.Id]=true end end for eg,eh in am
do if eh.Stat=='Power'then ef.potions+=ee.Inventory.Items[eh._id]or 0 end end
local eg=ed ed=ef if not eg then return end local function eh(ei)local ej,ek=ei:
match('^(.*)_(%d+)$')local el=ej and dM[ej]and dM[ej].Quests[tonumber(ek)]return
el and el.Name or ei end if ef.zone~=eg.zone then dq.say(dN[ef.zone]and
'Arriv\u{e9} \u{e0} '..dN[ef.zone].DisplayName or
'Entr\u{e9} dans un raid ou un donjon')end for ei in ef.done do if not eg.done[
ei]then dq.say('Qu\u{ea}te finie : '..eh(ei))end end for ei in ef.on do if not
eg.on[ei]then dq.say('Qu\u{ea}te prise : '..eh(ei))end end for ei,ej in ef.items
do if not eg.items[ei]then dq.say('Nouveau dans '..ej)end end for ei,ej in ef.
levels do local ek=eg.levels[ei]or 0 if ej//10>ek//10 then dq.say(dR.List[ei].
DisplayName..' niveau '..ej)end end for ei in ef.team do if not eg.team[ei]then
dq.say('Perso \u{e9}quip\u{e9} : '..((D[ei]or{}).Name or ei))end end if ef.rank>
eg.rank then dq.say('Rang '..ef.rank..' atteint')end if ef.potions<eg.potions
then dq.say('Power Potion bue')end end local ee={}function dq.takeQuests()local
ef,eg,eh=e:get('zone'),e:get('Missions.Finished')or{},e:get('Missions.OnGoing')
or{}for ei,ej in dM do if ej.ZoneRestriction==ef then for ek,el in ej.Quests do
local em=ei..'_'..ek local en=not eh[em]and(not eg[em]or em=='DailyQuest_1'and
dq.dailyOpen())and os.clock()-(ee[em]or-99)>10 for eo,ep in el.Requirements or{}
do en=en and eg[ep]~=nil end if en then ee[em]=os.clock()pcall(dr.Fire,dr,
'missions/start',ei,tostring(ek))end end end end end local function ef(eg)local
eh=dq.prog and dq.progGoal or not dq.prog and dq.huntNow if eh and eh.diffs then
return eh.diffs[eg._config.Difficulty]==true end if dq.prog then local ei=dq.
progGoal return ei~=nil and(not ei.diff or eg._config.Difficulty==ei.diff)end if
dq.bpq and dq.bpTarget and dq.bpTarget.enemy then return eg._config._id==dq.
bpTarget.enemy end return next(dq.picked)==nil or dq.picked[eg._config._id]end
function dq.ground(eg)local eh=RaycastParams.new()eh.FilterType=Enum.
RaycastFilterType.Exclude eh.RespectCanCollide=true local ei={}if b.Character
then ei[#ei+1]=b.Character end local ej=workspace:FindFirstChild('Enemies')or
workspace:FindFirstChild('Mobs')if ej then ei[#ei+1]=ej end eh.
FilterDescendantsInstances=ei local ek=workspace:Raycast(eg+Vector3.new(0,6,0),
Vector3.new(0,-40,0),eh)or workspace:Raycast(eg+Vector3.new(0,60,0),Vector3.new(
0,-600,0),eh)if ek then local el=b.Character and b.Character:
FindFirstChildOfClass('Humanoid')local em=el and el.RootPart local en=em and el.
RigType==Enum.HumanoidRigType.R15 and el.HipHeight+em.Size.Y/2 or 3 return
Vector3.new(eg.X,ek.Position.Y+en,eg.Z)end if os.clock()-(dq.streamAt or 0)>3
then dq.streamAt=os.clock()task.spawn(function()pcall(b.RequestStreamAroundAsync
,b,eg,5)end)end return nil end function dq.land(eg,eh,ei)if not dq.pin and(eg.
Position-eh).Magnitude>3000 then return false end if ei and Vector2.new(ei.X-eh.
X,ei.Z-eh.Z).Magnitude<2 then eh=Vector3.new(ei.X,eh.Y,ei.Z+4)end local ej=dq.
ground(eh)if not ej then return false end local ek=ei and CFrame.lookAt(ej,
Vector3.new(ei.X,ej.Y,ei.Z))or CFrame.new(ej)*eg.CFrame.Rotation dq.pin=ek
return true end local function eg(eh)local ei=dq.sets[eh.key]if ei then return
ei end ei={}for ej,ek in eh.mobs do local el=dt[ek.id]or{}local em=x(dD,((ej-1)%
3)*157,((ej-1)//3)*130,150,'',function()dq.picked[ek.id]=not dq.picked[ek.id]or
nil end)em.Size=n(150,122)local en=j('ViewportFrame',em,{Position=n(0,0),Size=n(
150,80),BackgroundTransparency=1,Ambient=m('CDD5FF'),LightColor=m('FFF1DA'),
LightDirection=Vector3.new(-1,-1,-1)})local eo=d.Assets.Enemies:FindFirstChild(
ek.id)local ep,eq=pcall(function()return eo and eo:Clone()end)if ep and eq then
for er,es in eq:GetDescendants()do if es:IsA('LuaSourceContainer')or es:IsA(
'Sound')or es:IsA('ParticleEmitter')or es:IsA('BillboardGui')or es:IsA('Trail')
or es:IsA('Beam')then es:Destroy()elseif es:IsA('BasePart')then es.Anchored=true
end end eq:PivotTo(CFrame.new())eq.Parent=en local er,es=eq:GetBoundingBox()
local et=j('Camera',en,{FieldOfView=30})en.CurrentCamera=et et.CFrame=CFrame.
lookAt(er.Position+Vector3.new(0,es.Y*0.08,-es.Magnitude*1.9),er.Position)end
local er=w(em,8,80,136,20,el.DisplayName or ek.id,q,12)er.FontFace=l.bold er.
TextXAlignment=Enum.TextXAlignment.Center local es=w(em,8,99,136,18,'',r,11)es.
TextXAlignment=Enum.TextXAlignment.Center table.insert(ei,{id=ek.id,diff=el.
Difficulty or'',card=em,info=es,model=ep and eq or nil})end dq.sets[eh.key]=ei
return ei end function dq.draw(eh)if not dq.zi then for ei,ej in dq.zones do if
ej.key==eh.zone then dq.zi=ei end end end local ei=dq.zones[dq.zi or 1]if not ei
then return end dv.Image=ei.icon or''dx.Text=ei.name dy.Text=ei.key==eh.zone and
'\u{25cf}  TU ES ICI'or"Clique sur Aller pour t'y rendre"for ej,ek in dB do
local el=ek.setting and((eh.Settings or{})[ek.setting]==true)or(not ek.setting
and dq[ek.key]==true)l.flip(ek.btn,ek.title,el)end local ej,ek={},{}if ei.key==
eh.zone then for el,em in ds.GetAllEnemies()do local en=em._config._id ek[en]=(
ek[en]or 0)+1 if em._alive then ej[en]=(ej[en]or 0)+1 end end end for el,em in
dq.sets do for en,eo in em do eo.card.Visible=el==ei.key end end local el,em=eg(
ei),0 for en,eo in el do local ep=dq.picked[eo.id]==true if ep then em+=1 end eo
.card.Visible=true eo.info.Text=(ek[eo.id]and((ej[eo.id]or 0)..' / '..ek[eo.id]
..' en vie  \u{b7}  ')or'')..eo.diff a5(eo.card,ep)end dD.CanvasSize=n(0,math.
ceil(#el/3)*130)dC.Text=dq.bpq and('Qu\u{ea}te BP  \u{b7}  '..(dq.bpTarget and(
tostring(dq.bpTarget.label)..' @ '..dq.bpTarget.zone)or
'rien \u{e0} farmer (zone verrouill\u{e9}e, raid/donjon, ou d\u{e9}j\u{e0} fait)'
))or'Ennemis    \u{b7}    '..(em==0 and'tous cibl\u{e9}s'or em..' choisis')dE.
Text='DPS '..bR.Text..'    \u{b7}    Pic '..ac(S)..
'    \u{b7}    Qu\u{ea}tes valid\u{e9}es '..dq.claimed..(dq.target and(
'    \u{b7}    '..(dq.inCircle or 0)..' dans le cercle  \u{b7}  '..tostring(dq.
target._config.DisplayName)..((l.dpsNow or 0)>0 and string.format(
' \u{2248} %.1f s',(dq.target._health or 0)/l.dpsNow)or''))or'')end _(game:
GetService('RunService').RenderStepped,function()if not(cD.Visible and dp.
Visible)then return end local eh=dq.zones[dq.zi or 1]local ei=eh and dq.sets[eh.
key]if not ei then return end local ej=os.clock()for ek,el in ei do if el.model
then el.model:PivotTo(CFrame.Angles(0,ej*0.6+ek,0))end end end)do local eh=j(
'Part',nil,{Name='SGHubEye',Anchored=true,CanCollide=false,CanQuery=false,
CanTouch=false,Transparency=1,Size=Vector3.one})local ei,ej function dq.byHand()
return os.clock()-(dq.walkedAt or-100)<15 end function dq.eyeOff()local ek=
workspace.CurrentCamera if ek and ek.CameraSubject==eh then ek.CameraSubject=b.
Character and b.Character:FindFirstChildOfClass('Humanoid')end eh.Parent=nil end
_(game:GetService('RunService').Heartbeat,function(ek)local el=workspace.
CurrentCamera local em=b.Character and b.Character:FindFirstChildOfClass(
'Humanoid')local en=em and em.RootPart if dq.pin then dq.pinAt=os.clock()end
local eo=dq.byHand()or os.clock()-(dq.pinAt or-100)>5 if not el or not en or eo
or not(dq.on or dq.bpq or dq.prog or dq.hunter)or not dN[e:get('zone')]or k.cam
=='normale'then if eh.Parent then dq.eyeOff()end return end local ep,eq=k.cam or
'fixe',e:get('zone')if eh.Parent and el.CameraSubject~=eh then eh.Parent=nil
return end if not eh.Parent and el.CameraSubject~=em then return end local er=en
.Position+Vector3.new(0,1.5,0)if not eh.Parent or ei~=ep or ej~=eq then if ep==
'fixe'then local es,et=Vector3.zero,{}for eu,ev in ds.GetAllEnemies()do if ev.
_root and not ev._destroyed and(ev._root.Position-en.Position).Magnitude<3000
then table.insert(et,ev._root.Position)es+=ev._root.Position end end if#et==0
then return end table.sort(et,function(eu,ev)return(eu-es/#et).Magnitude<(ev-es/
#et).Magnitude end)er=et[1]+Vector3.new(0,3,0)end eh.Position=er eh.Parent=
workspace el.CameraSubject=eh ei=ep ej=eq elseif ep=='douce'then eh.Position=(er
-eh.Position).Magnitude>500 and er or eh.Position:Lerp(er,1-math.exp(-ek/1.5))
end end)end local eh,ei,ej,ek=0,0,0,0 local el=0 _(game:GetService('RunService')
.Heartbeat,function(em)eh+=em ei+=em ej+=em local en=e:get('zone')local eo=b.
Character and b.Character:FindFirstChildOfClass('Humanoid')if eo and eo.
MoveDirection.Magnitude>0 then dq.walkedAt=os.clock()end if dq.byHand()then dq.
pin=nil dq.spot=nil dq.target=nil end if not(dq.on or dq.bpq or dq.prog or dq.
hunter)or en~=dq.zone or not dN[en]then dq.pin=nil end if not dq.pin then dq.
held=nil end if dq.pin then local ep=b.Character and b.Character:FindFirstChild(
'HumanoidRootPart')local eq=ep and ep.Position-dq.pin.Position or Vector3.zero
local er=math.abs(eq.Y)<6 and Vector2.new(eq.X,eq.Z).Magnitude or eq.Magnitude
local es=os.clock()if dq.held~=dq.pin then dq.held=dq.pin dq.heldAt=es dq.
settledAt=nil dq.heldFrom=ep and ep.Position end if ep and er<=1.5 then dq.
settledAt=dq.settledAt or es end local et=dq.settledAt and es-dq.settledAt>1 if
ep and er>60 and ep.Position.Y>-300 and(et or es-dq.heldAt>4 or dq.heldFrom and(
ep.Position-dq.heldFrom).Magnitude>60)then dq.pin=nil dq.spot=nil dq.target=nil
dq.zoneAt=es+3 elseif ep and er>1.5 then ep.AssemblyLinearVelocity=Vector3.zero
ep.CFrame=dq.pin end end if dq.bpq and ei>=2 then dq.bpTarget=dL()end local ep=
not dq.prog and dq.hunter and dq.huntGoal()or nil if ep~=dq.huntNow then if not
ep or not dq.huntNow or ep.diff~=dq.huntNow.diff then dq.spot=nil dq.target=nil
end if ep and not dq.huntHome and dN[e:get('zone')]then dq.huntHome=e:get('zone'
)end dq.huntNow=ep end if dq.prog or not dq.hunter or not ep and dq.huntHome==e:
get('zone')then dq.huntHome=nil end el+=em if el>=0.5 then el=0 local eq=(dq.
prog or dq.summon and(dq.huntTask(3)or{}).Id=='Summon')and not dq.broken.gacha
and not(dq.noSpend and not dq.summon)if eq or dq.spending then dq.spending=eq
pcall(dq.spend,eq)end if dq.prog then pcall(dq.watch)if dq.progEquip and dN[e:
get('zone')]then dq.team()end end end if dq.prog and ei>=2 then if dN[e:get(
'zone')]then dq.takeQuests()end local eq,er=dq.progGoal,dP()if not eq or not er
or eq.zone~=er.zone or eq.diff~=er.diff then dq.spot=nil dq.target=nil end dq.
progGoal=er end if(dq.on or dq.bpq or dq.prog or dq.hunter)and not dq.byHand()
and not dq.broken.farm and dN[e:get('zone')]and eh>=0.25 then eh=0 local eq=e:
get('zone')if eq~=dq.zone then dq.zone=eq dq.spot=nil dq.target=nil dq.pin=nil
dq.zoneAt=os.clock()end if os.clock()-(dq.zoneAt or 0)<2 then return end local
er=dq.prog and dq.progGoal or not dq.prog and(dq.huntNow or dq.huntHome and{zone
=dq.huntHome}or dq.bpq and dq.bpTarget)if er and er.zone~=eq then if os.clock()-
(dq.tpAt or 0)>3 then dq.tpAt=os.clock()pcall(dr.Fire,dr,'zones/teleport',er.
zone)end return end local es=b.Character and b.Character:FindFirstChild(
'HumanoidRootPart')if es and not dq.pin and es.Position.Y<workspace.
FallenPartsDestroyHeight+300 then if os.clock()-(dq.tpAt or 0)>3 then dq.tpAt=os
.clock()pcall(dr.Fire,dr,'zones/teleport',eq)end return end dq.noBody=es and 0
or(dq.noBody or 0)+0.25 if dq.noBody>25 then dq.noBody=-60 dq.say(
'Corps perdu : je rejoins le serveur')pcall(function()game:GetService(
'TeleportService'):TeleportToPlaceInstance(game.PlaceId,game.JobId,b)end)end if
es then local et=require(ad.Player.AutoAttackConfig)local eu=(et.GetStat(
'Radius',e:get('AutoAttack.Radius')or 1)or 12)*(et.HasGamepass(e:get())and et.
GAMEPASS_RADIUS_MULTIPLIER or 1)*0.85 local ev={}for ew,ex in ds.GetAllEnemies()
do if ex._alive and not ex._destroyed and ex._root and ex._root.Position.Y>-500
and ef(ex)then table.insert(ev,ex)end end dq.prey=#ev>0 if dq.on and not dq.prog
and not dq.bpq and not dq.huntNow then local ew={}for ex,ey in ev do if ey.
_config.Difficulty=='Boss'then ew[#ew+1]=ey end end if#ew>0 then ev=ew end end
local function ew(ex)local ey,ez=0,nil for eA,eB in ev do local eC=eB._root.
Position-ex if Vector2.new(eC.X,eC.Z).Magnitude<=eu then ey+=1 if not ez or(eB.
_health or 0)<(ez._health or 0)then ez=eB end end end return ey,ez end local ex,
ey=0,nil if dq.spot then ex,ey=ew(dq.spot)end if ex==0 then local ez if dq.
quests then ez={}for eA,eB in e:get('Missions.OnGoing')or{}do if not eB.
Completed and type(eB.ObjectiveProgress)=='table'then for eC in eB.
ObjectiveProgress do ez[eC]=true end end end if next(ez)==nil then ez=nil end
end local eA for eB,eC in ev do local eD,eE,eF,eG=Vector3.zero,0,0,0 for eH,eI
in ev do local eJ=eI._root.Position-eC._root.Position if Vector2.new(eJ.X,eJ.Z).
Magnitude<=eu*1.6 then eG+=1 eD+=eI._root.Position eE+=eI._health or 0 if ez and
ez[eI._config.Difficulty]then eF+=1 end end end local eH={spot=eD/eG,match=eF,hp
=eE}eH.n=eG+eF*0.5-(eH.spot-(dq.pin or es).Position).Magnitude/60 if not eA or
eH.n>eA.n or(eH.n==eA.n and(eH.match>eA.match or(eH.match==eA.match and eH.hp<eA
.hp)))then eA=eH end end dq.spot=eA and eA.spot or nil if dq.spot then ex,ey=ew(
dq.spot)if ey and not dq.land(es,dq.spot,ey._root.Position)then dq.spot=nil ey=
nil end end elseif not dq.pin then if not dq.land(es,dq.spot)then ey=nil end end
if not dq.spot then dq.pin=nil end dq.target=ey dq.inCircle=ex if ey then ek=ek%
2+1 pcall(dr.Fire,dr,'combat/m1',ek)end end end if(dq.quests or dq.bpq or dq.
prog)and ei>=2 then ei=0 for eq,er in e:get('Missions.OnGoing')or{}do local es,
et=tostring(eq):match('^(.*)_(%d+)$')if er.Completed and es then if pcall(dr.
Fire,dr,'missions/claim',es,et,true)then dq.claimed+=1 end end end end if dq.ach
and ej>=10 then ej=0 pcall(dr.Fire,dr,'achievement/claimAll')end end)do local em
=cH[15]a8(em,'Auto Progress',
"Qu\u{ea}tes, mondes, gachas et progressions, dans l'ordre et tout seul.")local
en=require(d.Client.UI.ChampionsManager)local eo=t(em,0,58,478,58,'141A2C')az(eo
,q,0.88)w(eo,16,8,330,22,'Auto Progress',q,16)local ep=w(eo,16,31,350,18,'',r,11
)local eq=x(eo,366,14,100,'',function()dq.prog=not dq.prog if dq.prog then dq.
firstTime()end dq.say(dq.prog and'Auto Progress allum\u{e9}'or
'Auto Progress \u{e9}teint')dq.spot=nil dq.target=nil dq.progGoal=dq.prog and
dP()or nil end)local er=t(em,0,124,478,86,'141A2C')aA(er,'352954','141A2C',20)
az(er,q,0.88)local es=w(er,16,8,330,24,'',q,15)local et=a4(er,346,8,116,24,'',o,
15)local eu=w(er,16,33,446,18,'',r,12)local ev=t(er,16,58,446,7,'34425A')local
ew=t(ev,0,0,0,7,o)aA(ew,o,p,0)local ex=w(er,16,67,446,16,'',r,10)local ey={}for
ez,eA in dq.chain do local eB=t(em,(ez-1)%2*244,218+(ez-1)//2*36,234,34,'141A2C'
)local eC={}for eD=1,eA.finalStage do eC[eD]=t(eB,12+(eD-1)*35,27,31,4,'34425A')
end ey[ez]={w=eA,dots=eC,name=w(eB,12,2,140,22,(dN[eA.zone]or{}).DisplayName or
eA.zone,q,12),state=a4(eB,146,2,76,22,'',r,11)}end local ez=222+math.ceil(#dq.
chain/2)*36 local eA=x(em,0,ez,90,'',function()pcall(dr.Fire,dr,'settings/set',
'autoRankup',e:get('Settings.autoRankup')~=true)end)local eB=x(em,97,ez,90,'',
function()dq.progEquip=not dq.progEquip if dq.progEquip then pcall(en.EquipBest)
end end)local eC=x(em,194,ez,90,'',function()dq.noSpend=not dq.noSpend end)local
eD=x(em,291,ez,90,'',function()dq.summon=not dq.summon end)local eE=x(em,388,ez,
90,'',function()dq.hunter=not dq.hunter dq.spot=nil dq.target=nil end)for eF,eG
in{eA,eB,eC,eD,eE}do eG.TextSize=10 end local eF=w(em,0,ez+33,478,16,'',r,11)
local eG=math.clamp((466-ez-54-28)//17,1,5)local eH=t(em,0,ez+54,478,28+eG*17,
'0E1322')az(eH,q,0.88)w(eH,14,6,300,18,"Ce qu'il fait",o,12)local eI={}for eJ=1,
eG do eI[eJ]=w(eH,14,8+eJ*17,450,17,'',eJ==1 and q or r,11)end function l.
drawProg(eJ)local eK=dq.progGoal or dP()l.flip(eq,'',dq.prog)l.flip(eA,'Rangs',(
eJ.Settings or{}).autoRankup)l.flip(eB,'\u{c9}quiper',dq.progEquip)l.flip(eD,
'Invoquer',dq.summon)l.flip(eE,'Chasseur',dq.hunter)l.flip(eC,'Gachas',not dq.
noSpend)local eL={}for eM,eN in dq.collection()do table.insert(eL,eN.name..' '..
eN.have..'/'..eN.need)end eF.Text=#eL>0 and'Reste :   '..table.concat(eL,
'   \u{b7}   ')or'Gachas et progressions d\u{e9}bloqu\u{e9}s : tout est complet'
local eM if not dq.prog then eM="\u{c9}teint : un clic et il s'occupe de tout"
elseif not dN[eJ.zone]then eM=
"Raid ou donjon en cours : le jeu s'en occupe, je reprends apr\u{e8}s"elseif not
eK then eM='Tout est fini'elseif eK.zone~=eJ.zone then eM='En route vers '..((dN
[eK.zone]or{}).DisplayName or eK.zone)elseif dq.target then eM="J'attaque "..
tostring(dq.target._config.DisplayName)else eM=
"J'attends que la cible r\u{e9}apparaisse"end if dq.prog and dq.rolling and dN[
eJ.zone]then eM..='   \u{b7}   Tirages : '..dq.rolling end ep.Text=eM for eN,eO
in eI do eO.Text=dq.journal[#dq.journal+1-eN]or(eN==1 and"Rien pour l'instant"or
'')end es.Text=eK and((dN[eK.zone]or{}).DisplayName or eK.zone)..'  \u{b7}  '..(
eK.of and'Mission '..eK.stage..' / '..eK.of or eK.name)or'Tout est fini'eu.Text=
eK and'\u{c0} tuer : '..eK.what or'Plus rien \u{e0} faire ici sur ce compte.'et.
Text=eK and math.min(eK.have,eK.need)..' / '..eK.need or''ew.Size=n(eK and 446*
math.clamp(eK.have/eK.need,0,1)or 446,7)local eN=dq.prog and eK and tostring(eK.
line)..tostring(eK.stage)..tostring(eK.diff)..tostring(eK.name)if eN~=dq.paceKey
then dq.paceKey=eN dq.paceAt=os.clock()dq.paceFrom=eK and eK.have or 0 end local
eO=eK and eK.have-dq.paceFrom or 0 ex.Text=not eN and''or eO>0 and
'Encore environ '..ap((os.clock()-dq.paceAt)/eO*(eK.need-eK.have))..
' \u{e0} ce rythme'or'Je mesure le rythme\u{2026}'local eP=(eJ.Missions or{}).
Finished or{}for eQ,eR in ey do local eS=0 for eT,eU in eR.dots do local eV=eP[
eR.w.lineId..'_'..eT]~=nil if eV then eS+=1 end l.bind(eU,'BackgroundColor3',eV
and o or'34425A')end local eT=dJ(eR.w.zone)eR.state.Text=eS==#eR.dots and
'Termin\u{e9}'or eT and eS..' / '..#eR.dots or'Verrouill\u{e9}'l.bind(eR.state,
'TextColor3',eS==#eR.dots and o or r)l.bind(eR.name,'TextColor3',eT and q or r)
end end end local em=cH[9]a8(em,'Modes de jeu',
[[Raids et donjons. Classe-les, l'auto rejoint le premier disponible.]])local en
=require(d.Shared.Packages.Events)local eo=require(ad.AutoGamemodesConfig)local
ep=a6(em,152,292)do local eq=t(em,0,62,467,46,'141A2C')az(eq,'2B3858',0.5)w(eq,
16,5,330,22,"Tuer les mobs \u{e0} l'int\u{e9}rieur",q,15)w(eq,16,26,330,18,
'Va de mob en mob et tape, dans les raids et donjons',r,11)local er=x(eq,349,8,
104,'',function()dq.modes=not dq.modes end)function l.drawModes()l.flip(er,'',dq
.modes)end local es=require(ad.Player.AutoAttackConfig)local et,eu,ev,ew,ex=0,0,
0,nil,nil _(game:GetService('RunService').Heartbeat,function(ey)local ez=e:get(
'zone')local eA=b.Character and b.Character:FindFirstChild('HumanoidRootPart')if
not dq.modes or dq.broken.farm or dN[ez]or not eA then ew=nil ex=ez return end
local eB,eC=os.clock(),eA.Position if ex~=ez or not ew or(eC-ew).Magnitude>40
then ev=eB+0.5 end ex=ez ew=eC et+=ey if et<0.25 or eB<ev then return end et=0
local eD=(es.GetStat('Radius',e:get('AutoAttack.Radius')or 1)or 12)*0.85 local
eE,eF for eG,eH in ds.GetAllEnemies()do if eH._alive and not eH._destroyed and
eH._root then local eI=(eH._root.Position-eC).Magnitude if not eF or eI<eF then
eE,eF=eH,eI end end end if not eE or eF>700 then dq.modeWhy=eE and'loin '..math.
floor(eF)or'aucun mob'return end if eF>eD then local eG=eE._root.Position local
eH=dq.ground(eG+Vector3.new(0,0,4))if not eH or math.abs(eH.Y-eG.Y)>20 then dq.
modeWhy=eH and'hauteur '..math.floor(eH.Y-eG.Y)or'sol pas charg\u{e9}'return end
eA.CFrame=CFrame.lookAt(eH,Vector3.new(eG.X,eH.Y,eG.Z))ew=eH end dq.modeWhy=
'tape'eu=eu%2+1 pcall(dr.Fire,dr,'combat/m1',eu)end)end function dq.raidClock()
local eq=e:get('zone')if eq~='Raid'and eq~='ChristmasRaid'then return end local
er,es,et=pcall(function()local er=c.Main.Hud.GamemodeViewer if not er.Visible
then return end return tonumber(er.Simple.Wave.Text.Value.Text:match('^(%d+)')),
tonumber(er.Simple.Timer.Text.Value.Text:match('^(%d+)s$'))end)if er then return
es,et end end do for eq,er in{{'leaveStuck','Sortir si bloqu\u{e9}'},{
'bestPlace','Meilleur lieu'},{'lateDrink','Potions \u{e0} la fin'}}do local es=
x(em,(eq-1)*157,112,150,'',function()k[er[1] ]=not k[er[1] ]end)es.TextSize=12
local et=l.drawModes function l.drawModes()et()l.flip(es,er[2],k[er[1] ])end end
local eq,er,es,et=0,0,nil,-100 task.spawn(function()while s.Parent do task.wait(
1)local eu,ev=dq.raidClock()if eu and ev and k.leaveStuck and not k.hold and not
dq.broken.raid then local ew=0 for ex,ey in ds.GetAllEnemies()do if ey._alive
and not ey._destroyed then ew+=ey._health or 0 end end local ex=os.clock()if eu
~=es then es=eu eq=ex er=ew end if ew>er then er=ew eq=ex end if ev<=30 and ex-
eq>=15 and ew>0 and ew>(er-ew)/(ex-eq)*ev*1.3 and ex-et>30 and firesignal then
et=ex dq.say('Vague '..eu..' impossible, je sors du raid')pcall(function()local
ey=c.Main.Confirmation if ey.Visible then return end firesignal(c.Main.Hud.
GamemodeViewer.Simple.Leave.Button.Activated)for ez=1,20 do task.wait(0.1)if ey.
Visible and ey.Popup.Title.Text:match('^Leave')then task.wait(0.3)firesignal(ey.
Popup.Buttons.Confirm.Button.Activated)return end end end)end else es=nil end
end end)end ep.AutomaticCanvasSize=Enum.AutomaticSize.Y local eq={}local er={[''
]=r,join=o,start='78FF9A'}local es={['']='Ignor\u{e9}',join='Auto rejoindre',
start='Auto lancer'}local function et()return e:get('AutoGamemodes')or{}end
local function eu()for ev,ew in eq do ew.card:Destroy()end table.clear(eq)local
ev=e:get('Missions.Finished')or{}for ew,ex in eo:GetOrdered(nil)do local ey=ex.
ReferenceZone and not require(ad.ZoneProgression):IsUnlocked(ex.ReferenceZone,ev
)local ez=t(ep,0,0,467,86,'141A2C')az(ez,'2B3858',0.5)local eA=t(ez,12,12,62,62,
'0E1322','ImageLabel')eA.Image=ex.Icon or''eA:FindFirstChildOfClass('UICorner').
CornerRadius=UDim.new(0,10)local eB=w(ez,84,10,40,26,'',o,15)eB.FontFace=l.bold
w(ez,118,10,250,26,ex.Title,q,16)local eC=a4(ez,300,10,155,26,'',r,12)local eD=
t(ez,118,44,230,6,'232E45')local eE=t(eD,0,0,1,6,o)local eF=x(ez,118,54,124,'',
function()end)if not ey then l.select(eF,function()local eG={}for eH,eI in ex.
Modes do table.insert(eG,{es[eI]or eI,eI})end return eG end,function(eG)pcall(en
.Fire,en,'autoGamemodes/setMode',ex.Id,eG)end)end eF.TextSize=12 local eG if ex.
MaxProgress then eG=t(ez,250,54,102,30,'0E1322','TextBox')eG.PlaceholderText=
'Quitter \u{e0} '..tostring(ex.ProgressField)eG.FontFace=l.medium eG.
TextXAlignment=Enum.TextXAlignment.Left eG.Text=''eG.TextColor3=m(q)eG.
PlaceholderColor3=m(r)eG.TextSize=12 eG.ClearTextOnFocus=false j('UIPadding',eG,
{PaddingLeft=UDim.new(0,8)})eG.FocusLost:Connect(function()pcall(en.Fire,en,
'autoGamemodes/setLeave',ex.Id,tonumber(eG.Text)or 0)end)end local eH=x(ez,398,
48,30,'\u{25b2}',function()pcall(en.Fire,en,'autoGamemodes/move',ex.Id,-1)end)
local eI=x(ez,434,48,30,'\u{25bc}',function()pcall(en.Fire,en,
'autoGamemodes/move',ex.Id,1)end)eH.TextSize=12 eI.TextSize=12 if ey then ez.
BackgroundTransparency=0.5 eA.ImageTransparency=0.6 eC.Text='Verrouill\u{e9}'end
eq[ex.Id]={cfg=ex,card=ez,icon=eA,rank=eB,prog=eC,fill=eE,track=eD,modeBtn=eF,
leave=eG,locked=ey}end end eu()function l.drawGames(ev)l.drawModes()local ew=et(
)local ex,ey=ew.Order,{}local ez=0 for eA,eB in eo:GetOrdered(ex)do if eq[eB.Id]
then ez+=1 ey[eB.Id]=ez end end for eA,eB in eq do eB.card.LayoutOrder=ey[eA]or
99 eB.rank.Text='#'..(ey[eA]or'-')if not eB.locked then local eC=(ew.Mode or{})[
eB.cfg.Id]or''eB.modeBtn.Text=es[eC]or eC a5(eB.modeBtn,eC~='')eB.modeBtn.
TextColor3=m(er[eC]or q)local eD=0 if eB.cfg.Id=='Raid'then eD=ev.Gamemodes.Raid
.BestWave or 0 elseif eB.cfg.Id=='ChristmasRaid'then eD=(ev.Gamemodes.
ChristmasRaid or{}).BestWave or 0 else eD=(ev.Gamemodes.Dungeon.Phases or{})[eB.
cfg.Title:match('^(%a+)')]or 0 end local eE=eB.cfg.MaxProgress or 50 eB.prog.
Text=(eB.cfg.ProgressField or'Record')..'  '..eD..' / '..eE eB.fill.Size=n(math.
clamp(230*eD/eE,2,230),6)if eB.leave and not eB.leave:IsFocused()then local eF=(
ew.Leave or{})[eB.cfg.Id]eB.leave.Text=typeof(eF)=='number'and tostring(eF)or''
end end end end j('UIListLayout',ep,{Padding=UDim.new(0,8),SortOrder=Enum.
SortOrder.LayoutOrder})j('UIPadding',ep,{PaddingBottom=UDim.new(0,8)})do local
ev=cH[11]a8(ev,'Automatisation',
'R\u{e9}clame et \u{e9}quipe tout seul. R\u{e9}glages du jeu, partag\u{e9}s avec son menu.'
)local ew=require(d.Shared.Packages.Events)local ex={}for ey,ez in{{'autoRankup'
,'Mont\u{e9}e de rang','Rang up d\u{e8}s que le Power suffit'},{
'autoDailyRewards','R\u{e9}compenses quotidiennes',
'R\u{e9}clame la r\u{e9}compense du jour'},{'autoPlaytimeRewards',
'R\u{e9}compenses de temps','R\u{e9}clame les paliers de temps de jeu'},{
'autoAchievements','Succ\u{e8}s','R\u{e9}clame les succ\u{e8}s termin\u{e9}s'},{
'autoBattlepass','Battlepass','R\u{e9}clame les paliers du battlepass'},{
'autoClaimChests','Coffres','Ouvre les coffres pr\u{ea}ts'}}do local eA=t(ev,0,
58+(ey-1)*52,478,46,'141A2C')az(eA,'2B3858',0.5)w(eA,16,5,320,22,ez[2],q,15)w(eA
,16,26,330,18,ez[3],r,11)local eB=x(eA,360,8,104,'',function()pcall(ew.Fire,ew,
'settings/set',ez[1],e:get('Settings.'..ez[1])~=true)end)ex[ey]={key=ez[1],btn=
eB}end local ey=t(ev,0,370,478,46,'141A2C')az(ey,'2B3858',0.5)w(ey,16,5,320,22,
'Prestige',q,15)local ez=w(ey,16,26,330,18,'',r,11)local eA=x(ey,360,8,104,'',
function()dq.prestige=not dq.prestige end)local eB=require(ad.Player.LevelConfig
)function dq.doPrestige()local eC=require(d.Client.UI.InterfaceManager)local eD=
c.Main.Confirmation if not firesignal or eC:getDisplayingUi()or eD.Visible then
return false end local function eE()return e:get('LevelUp.Prestige')or 0 end
local eF=eE()eC:openUi('Prestige')task.wait(1.5)local eG,eH=pcall(function()
firesignal(c.Main.Container.Prestige.Prestige.Button.Activated)for eG=1,40 do
task.wait(0.1)if eE()>eF then break end if eD.Visible then task.wait(0.3)local
eH=false for eI,eJ in eD:GetDescendants()do if eJ:IsA('TextLabel')and eJ.Text:
lower():find('prestige')then eH=true end end firesignal(eD.Popup.Buttons[eH and
'Confirm'or'Cancel'].Button.Activated)task.wait(2)break end end end)pcall(
function()eC:closeUi('Prestige')end)if not eG then error(eH,0)end return eE()>eF
end task.spawn(function()while s.Parent do task.wait(10)local eC=dq.prestige and
e:get('LevelUp')if eC and(eC.Prestige or 0)<eB.MAX_PRESTIGE and eC.Level>=eB.
MAX_LEVEL+(eC.Prestige or 0)*eB.LEVELS_PER_PRESTIGE then local eD,eE=pcall(dq.
doPrestige)if eD and eE then dq.say('Prestige '..e:get('LevelUp.Prestige')..
' fait !')l.event(1,'Prestige fait')else l.event(3,
'Prestige pas pass\u{e9}, je r\u{e9}essaie'..(eD and''or' : '..tostring(eE)))
task.wait(50)end end end end)x(ev,0,424,234,
'\u{c9}quiper les meilleures \u{e9}p\u{e9}es',function()pcall(ew.Fire,ew,
'swords/equipBest')end)x(ev,244,424,234,'Rang up maintenant',function()pcall(ew.
Fire,ew,'rankup/power')end)function l.drawAuto(eC)local eD=eC.LevelUp or{}local
eE=eD.Prestige or 0 l.flip(eA,'',dq.prestige)ez.Text=eE>=eB.MAX_PRESTIGE and
'Prestige maximum atteint'or'D\u{e8}s le niveau '..eB.MAX_LEVEL+eE*eB.
LEVELS_PER_PRESTIGE..' (tu es '..tostring(eD.Level)..') : repart au niveau 1'for
eF,eG in ex do local eH=(eC.Settings or{})[eG.key]==true l.flip(eG.btn,'',eH)end
end end do local ev=cH[12]a8(ev,'Invocation',
'Invoque et auto-fuse tes champions par zone.')local ew=require(d.Shared.
Packages.Events)local ex=require(ad.Player.ChampionsGachaConfig)local ey=
require(d.Client.UI.ChampionsManager)local ez=require(ad.Player.ChampionsConfig)
local eA=ez.AUTO_FUSE_TARGET_LIMIT or 3 local eB=require(ad.Zones).Directory
local eC={}for eD,eE in ex.Zones do local eF=eB[eD]table.insert(eC,{key=eD,name=
eF and eF.DisplayName or eD,order=eF and eF.Order or 50,cost=eE.Cost,champs=eE.
Champions})end table.sort(eC,function(eD,eE)return eD.order==eE.order and eD.key
<eE.key or eD.order<eE.order end)local eD={zi=1,cards={},track={},auto=false,
clock=0}local function eE()local eF=eC[eD.zi]pcall(ew.Fire,ew,'champions/spin',
'single',eF.key)end local eF=x(ev,0,50,344,'',function()end)l.select(eF,function
()local eG={}for eH,eI in eC do eG[eH]={eI.name,eH}end return eG end,function(eG
)eD.zi=eG eD.auto=false end)x(ev,352,50,126,'Menu du jeu',function()local eG=eC[
eD.zi]local eH=pcall(function()require(d.Client.UI.InterfaceManager):openUi(eG.
key=='christmasvillage'and'ChampionsSummonChristmas'or'ChampionsSummon',nil,{
Zone=eG.key})end)if eH then u.Visible=false end end)local eG=x(ev,0,86,234,
'Invoquer \u{d7} 1',function()eE()end)l.primary(eG)local eH=x(ev,244,86,234,'',
function()eD.auto=not eD.auto end)local eI={Mythic=true,Secret=true}local 
function eJ(eK)local eL=e:get()local eM=eL.ChampionAutoActions or{}local eN for
eO,eP in eL.Equipped.Champions or{}do local eQ=eP and eL.Inventory.Champions[eO]
if eQ then eN=math.min(eN or math.huge,ez.GetEffectiveMultiplier(eL,eQ))end end
local function eO(eP)if not eN then return true end local eQ,eR=pcall(ez.
GetEffectiveMultiplier,eL,{Id=eP,Level=1,Exp=0})return eQ and eR>eN end for eP,
eQ in eC do for eR,eS in eQ.champs do local eT=eS.Drop if eT then local eU=(eI[
eS.Rarity and eS.Rarity.Name]or eO(eT.Id))and'Lock'or'Fuse'if eM[eT.Id]~=eU then
pcall(ew.Fire,ew,'champions/setAutoAction',eT.Id,eU)end end end end local eP=eK
and{key=eK}or eC[eD.zi]local eQ={}for eR,eS in eL.Inventory.Champions or{}do if
ez.CanReceiveAutoFuse(eS,eP.key)then table.insert(eQ,{guid=eR,mult=ez.
GetEffectiveMultiplier(eL,eS)})end end table.sort(eQ,function(eR,eS)return eR.
mult>eS.mult end)local eR={}for eS=1,eA do eR[eS]=eQ[eS]and eQ[eS].guid or false
end pcall(ew.Fire,ew,'champions/setAutoFuseTargets',eR,eP.key)end dq.fuse=eJ
local eK=x(ev,0,120,234,'',function()eD.autoEquip=not eD.autoEquip if eD.
autoEquip then pcall(ey.EquipBest)end end)local eL=x(ev,244,120,234,'',function(
)eD.autoFuse=not eD.autoFuse if eD.autoFuse then pcall(eJ)end end)_(game:
GetService('RunService').Heartbeat,function(eM)eD.eqClock=(eD.eqClock or 0)+eM
if eD.eqClock<3 then return end eD.eqClock=0 if eD.autoEquip then pcall(ey.
EquipBest)end if eD.autoFuse then pcall(eJ)end end)_(game:GetService(
'RunService').Heartbeat,function(eM)if not(eD.auto and cD.Visible and ev.Visible
)then return end eD.clock+=eM if eD.clock<0.4 then return end eD.clock=0 local
eN=eC[eD.zi]local eO=eN.cost and eN.cost.Amount or 0 local eP=eN.cost and eN.
cost.Type if eP and(e:get(eP)or 0)>=eO then eE()end end)local eM=x(ev,0,154,478,
'',function()pcall(ew.Fire,ew,'settings/set','showGachaDrops',e:get(
'Settings.showGachaDrops')==false)end)local eN=w(ev,0,190,478,20,'',cA,12)local
eO=a6(ev,212,262)local eP={'','Fuse','Lock','Sell'}local eQ={Fuse=o,Lock=
'7FC4FF',Sell='F4C579'}local eR={Fuse='Fuse',Lock='Garder',Sell='Vendre'}local
eS function l.drawSummon(eT)local eU=eC[eD.zi]eF.Text=eU.name local eV=eU.cost
and eU.cost.Amount or 0 local eW=eU.cost and eU.cost.Type local eX=eW and(eT[eW]
or 0)or 0 local eY=eV>0 and math.floor(eX/eV)or 0 local eZ=os.clock()local e_=eD
.track[eW]local e0 if e_ and eX>=e_.have then local e1=eZ-e_.t0 if e1>=5 then e0
=(eX-e_.have)/e1*3600 end else eD.track[eW]={have=eX,t0=eZ}end local e1=eD.auto
and eV>0 and eX<eV l.flip(eH,e1 and'Auto  \u{b7}  attend la monnaie'or
'Invocation auto',eD.auto)local e2=(eT.Settings or{}).showGachaDrops==false l.
flip(eM,"Masquer l'animation d'invocation",e2)l.flip(eK,
'\u{c9}quiper les meilleurs',eD.autoEquip)l.flip(eL,'Fusion auto',eD.autoFuse)
local e3=e0 and eV>0 and e0/eV or nil eN.Text=ac(eX)..' '..tostring(eW)..
'    \u{b7}    '..ac(eV)..' / invocation    \u{b7}    '..eY..' restantes'..(e3
and('    \u{b7}    '..math.floor(e3)..' / h')or'')if eS~=eU.key then eS=eU.key
for e4,e5 in eO:GetChildren()do if e5:IsA('GuiObject')then e5:Destroy()end end
eD.cards={}local e4=0 for e5,e6 in eU.champs do local e7=e6.Drop if e7 then e4+=
1 local e8='A5ABBE'local e9=e6.Rarity if e9 and typeof(e9.CustomColorSequence)==
'ColorSequence'then local fa=e9.CustomColorSequence.Keypoints local fb=fa[math.
ceil(#fa/2)].Value e8=string.format('%02X%02X%02X',fb.R*255,fb.G*255,fb.B*255)
end local fa=t(eO,2+((e4-1)%3)*156,2+((e4-1)//3)*132,148,124,'141A2C')az(fa,e8,
0.2).Thickness=1.6 local fb=t(fa,50,22,48,48,e8,'ImageLabel')fb.
BackgroundTransparency=0.82 fb.Image=e7.Icon or''local fc=w(fa,4,5,140,14,string
.upper(tostring(e9 and e9.Name or'')),e8,10)fc.TextXAlignment=Enum.
TextXAlignment.Center fc.FontFace=l.bold local fd=w(fa,4,72,140,18,e7.Name or e7
.Id,e8,12)fd.TextXAlignment=Enum.TextXAlignment.Center local fe=x(fa,10,92,128,
'',function()local fe=(e:get('ChampionAutoActions')or{})[e7.Id]or''local ff=
table.find(eP,fe)or 1 pcall(ew.Fire,ew,'champions/setAutoAction',e7.Id,eP[ff%#eP
+1])end)fe.TextSize=12 fe.Size=n(128,25)eD.cards[e4]={id=e7.Id,btn=fe}end end eO
.CanvasSize=n(0,math.ceil(e4/3)*132)end local e4=eT.ChampionAutoActions or{}for
e5,e6 in eD.cards do local e7=e4[e6.id]or''e6.btn.Text=e7==''and'Toucher : Fuse'
or eR[e7]e6.btn.BackgroundColor3=m(eQ[e7]or'232E45')e6.btn.
BackgroundTransparency=e7==''and 0.4 or 0.84 e6.btn.TextColor3=m(eQ[e7]or r)end
end end do local ev=cH[14]a8(ev,'Marchand',
"Coche ce que SGHub ach\u{e8}te \u{e0} chaque stock, et ce qu'il boit pour toi."
)local ew=require(ad.Player.MerchantConfig)local ex=require(ad.Items).Directory
local ey=require(d.Client.UI.InterfaceManager)local ez=game:GetService(
'HttpService')local eA='Pulse-'..b.UserId..'.json'local eB,eC=pcall(function()
return ez:JSONDecode(readfile(eA))end)if not eB or type(eC)~='table'then eC={}
end k.merch=type(eC.merch)=='table'and eC.merch or k.merch or{}k.drink=type(eC.
drink)=='table'and eC.drink or k.drink or{}dq.prog=eC.prog==true dq.progEquip=eC
.equip==true dq.noSpend=eC.noSpend==true dq.summon=eC.summon==true dq.started=eC
.started==true dq.modes=eC.modes==true dq.hunter=eC.hunter==true dq.prestige=eC.
prestige==true if type(eC.farm)=='table'then for eD,eE in{'on','quests','ach',
'bpq'}do dq[eE]=eC.farm[eE]==true end if type(eC.farm.picked)=='table'then for
eD,eE in eC.farm.picked do if type(eD)=='string'and eE==true then dq.picked[eD]=
true end end end end local eD={on=eC.on==true,use=eC.use==true,status='',tried={
},cells={},drinks={},nextUse=0}aa.merchant=eD local function eE(eF,eG)return(eG.
CurrencyIsItem and eF.Inventory.Items[eG.Currency]or not eG.CurrencyIsItem and
eF[eG.Currency])or 0 end local function eF(eG,eH)local eI=ew.GetRestockId(eH,
workspace:GetServerTimeNow())local eJ=eG.Merchant or{}local eK=(eJ.Restocks or{}
)[eH]==eI and(eJ.Bought or{})[eH]or{}local eL={}for eM,eN in ew.GetStock(eH,eI)
do if eN.Stock then eL[eN.Item]={slot=eM,cost=eN.Cost,amount=eN.Amount,left=eN.
Stock-(eK[eM]or eK[tostring(eM)]or 0)}end end return eL,eI end local function eG
(eH,eI)local eJ=os.clock()while os.clock()-eJ<eH do if eI()then return true end
task.wait(0.1)end return false end local function eH(eI)firesignal(eI.Activated)
end local function eI(eJ)return(eJ:gsub('\u{a0}',' '):gsub('%s+',' '):gsub('^ ',
''):gsub(' $',''))end local eJ local function eK()local eL=c.Main for eM,eN in{
'Inventory','Merchant','AmountSelector'}do if not eL.Container:FindFirstChild(eN
)then return true end end local eM,eN=eL.Container.AmountSelector,eL.
Confirmation if not eM.Visible and not eN.Visible then eJ=nil return false end
eJ=eJ or os.clock()if os.clock()-eJ>15 then if eN.Visible then eH(eN.Popup.
Buttons.Cancel.Button)end if eM.Visible then eH(eM.Buttons.Close.Button)end eJ=
nil end return true end local function eL(eM)return k.giftTo~=nil and eM.
GiftingUser.Visible and eM.GiftingUser.Text:lower():find('(@'..k.giftTo:lower()
..')',1,true)~=nil end local function eM(eN)if eL(eN)then return true end local
eO=eN.GiftSelection if eN.GiftingUser.Visible then eH(eN.Gift.Button)if not eG(2
,function()return not eN.GiftingUser.Visible end)then return false end end if
not eO.Visible then eH(eN.Gift.Button)end local eP if eG(4,function()eP=k.giftTo
and eO.Gift.List.Scroll:FindFirstChild(k.giftTo:lower())return eO.Visible and eP
end)then eH(eP.Button)end local eQ=eG(3,function()return eL(eN)end)if eO.Visible
then eH(eO.Close)end return eQ end local function eN(eO,eP,eQ,eR,eS)local eT=c.
Main.Container local eU,eV=eT.Merchant,eT.AmountSelector if not eU.Visible then
ey:openUi('Merchant')if not eG(4,function()return eU.Visible end)then return
false end task.wait(0.6)end eH(eU.Tabs[eO].Button)local eW if not eG(3,function(
)eW=eU.Area.List:FindFirstChild(tostring(eQ.slot))return eU.Header.Title.Text==
ew.Shops[eO].Title and eW and eI(eW.Button.Group.Title.Text)==eI(ex[eP].
DisplayName)end)then return false end local eX=c.Main.Confirmation local eY=eI(
ex[eP].DisplayName)local eZ=eE(e:get(),ew.Shops[eO])local function e_()local e0=
eF(e:get(),eO)[eP]return e0 and e0.left<eQ.left or eS and eE(e:get(),ew.Shops[eO
])<=eZ-eQ.cost end local function e0()if eS then return eL(eU)end return eD.on
and not eU.GiftingUser.Visible end if eS and not eM(eU)then eD.status=
'Cadeau : '..tostring(k.giftTo)..' introuvable dans la liste'return false end if
not e0()then return false end eH(eW.Button)if not eG(3,function()return eV.
Visible or eX.Visible or e_()end)then return false end if eV.Visible then task.
wait(0.3)eH(eV.Quick.Max.Button)task.wait(0.3)local e1=eI(eV.Title.Text)local e2
=e1==eY or e1==eY..' x'..eQ.amount if not e0()or not e2 or ew.GetRestockId(eO,
workspace:GetServerTimeNow())~=eR then eH(eV.Buttons.Close.Button)return false
end eH(eV.Buttons.Confirm.Button)end if ew.Shops[eO].ConfirmPurchase and not e_(
)then if not eG(3,function()return eX.Visible end)then return false end task.
wait(0.3)local e1=eX:FindFirstChild('Description',true)e1=e1 and{Text=eI(e1.Text
)}if eS then l.event(3,'Cadeau : '..(e1 and e1.Text or'?'))end local e2=eS and a
:FindFirstChild(k.giftTo)local e3=e1 and(eS and e1.Text:match('^Gift ')and e1.
Text:find(eY,1,true)and e2 and(e1.Text:find(' to '..eI(e2.DisplayName)..' for ',
1,true)or e1.Text:find(' to '..e2.Name..' for ',1,true))or e1.Text:match('^Buy '
)and(e1.Text:find(' '..eY..' for ',1,true)or e1.Text:find(' '..eY..' x'..eQ.
amount..' for ',1,true)))if not e0()or not e3 then eH(eX.Popup.Buttons.Cancel.
Button)return false end eH(eX.Popup.Buttons.Confirm.Button)end return eG(5,e_)
end local function eO()local eP=c.Main.Container.Merchant local eQ,eR,eS=eP.
Visible,false,false for eT,eU in eD.on and ew.ORDER or{}do if eU=='BlackMarket'
and k.giftTo then continue end local eV=ew.IsUnlocked(eU,e:get(
'Missions.Finished')or{})if not eV and next(k.merch[eU])then eS=true end for eW
in eV and k.merch[eU]or{}do local eX=e:get()local eY,eZ=eF(eX,eU)local e_=eY[eW]
local e0=eU..eW..eZ if eD.on and e_ and e_.left>0 and not eD.tried[e0]then if
eE(eX,ew.Shops[eU])<e_.cost then eR=true else local e1=ex[eW].DisplayName eD.
status='Achat : '..e1 local e2,e3=pcall(eN,eU,eW,e_,eZ)if e2 and e3 then local
e4=eF(e:get(),eU)[eW]eD.status='Achet\u{e9} : '..e1..' \u{d7} '..(e_.left-(e4
and e4.left or 0))*e_.amount l.event(3,eD.status)else eD.tried[e0]=true eD.
status='Achat rat\u{e9} : '..e1..', je r\u{e9}essaie au prochain stock'l.event(3
,eD.status)local e4=c.Main.Container.AmountSelector if e4.Visible then eH(e4.
Buttons.Close.Button)end local e5=c.Main.Confirmation if e5.Visible then eH(e5.
Popup.Buttons.Cancel.Button)end end task.wait(0.5)end end end end local eT,eU=
'BlackMarket','PotionPower2'if k.giftTo and not ew.IsUnlocked(eT,e:get(
'Missions.Finished')or{})then eS=true elseif k.giftTo then local eV,eW=eF(e:get(
),eT)local eX,eY=eV[eU],'gift'..eW if eX and eX.left>0 and(eD.tried[eY]or 0)<3
then if not a:FindFirstChild(k.giftTo)then eD.status=k.giftTo..
" n'est pas dans ce serveur"elseif eE(e:get(),ew.Shops[eT])<eX.cost then eR=true
else local eZ,e_=ex[eU].DisplayName,eX.left eD.status='Cadeau pour '..k.giftTo..
'\u{2026}'local e0,e1=pcall(eN,eT,eU,eX,eW,true)if e0 and e1 then local e2=eF(e:
get(),eT)[eU]eD.status='Offert \u{e0} '..k.giftTo..' : '..eZ..' \u{d7} '..math.
max(1,e_-(e2 and e2.left or 0))dq.say(eD.status)else eD.tried[eY]=(eD.tried[eY]
or 0)+1 if not e0 then eD.lastError=os.date('%H:%M:%S ')..'cadeau : '..tostring(
e1)end if not eD.status:find('introuvable')then eD.status=
'Cadeau rat\u{e9}, je r\u{e9}essaie'end local e2,e3=c.Main.Container.
AmountSelector,c.Main.Confirmation if e3.Visible then eH(e3.Popup.Buttons.Cancel
.Button)end if e2.Visible then eH(e2.Buttons.Close.Button)end end l.event(3,eD.
status)task.wait(0.5)if eP.GiftingUser.Visible then eH(eP.Gift.Button)end end
end end if not eQ and eP.Visible then eH(eP.Close)end if eR and not eD.status:
find('adeau')and not eD.status:find('Offert')then eD.status=
"Pas assez de monnaie, j'attends"elseif eS and eD.status==''then eD.status=
'Black Market verrouill\u{e9} (mission \u{e0} finir)'end end local function eP(
eQ)local eR,eS=c.Main.Container.Inventory,c.Main.Container.AmountSelector local
eT=c.Popups.ItemPopup local eU=eI(ex[eQ].DisplayName)local eV=e:get().Inventory.
Items[eQ]or 0 if not eR.Visible then ey:openUi('Inventory')if not eG(4,function(
)return eR.Visible end)then return false end task.wait(0.6)end eH(eR.Tabs.Scroll
.Consumables.Button)local eW if not eG(3,function()eW=eR.List.Scroll:
FindFirstChild(eQ)return eW~=nil end)then return false end task.wait(0.3)eH(eW.
Button)if not eG(3,function()if not eT.Visible then return false end for eX,eY
in eT:GetDescendants()do if eY:IsA('TextLabel')and eY.Name=='Title'and eI(eY.
Text)==eU then return true end end return false end)then return false end eH(eT.
Action.Button)local function eX()return(e:get().Inventory.Items[eQ]or 0)<eV end
if not eG(3,function()return eS.Visible or eX()end)then return false end if eS.
Visible then task.wait(0.3)if not eD.use or eI(eS.Title.Text)~=eU or eS.Amount.
Text~='1x'then eH(eS.Buttons.Close.Button)return false end eH(eS.Buttons.Confirm
.Button)end return eG(5,eX)end local function eQ()if os.clock()<eD.nextUse then
return end local eR,eS=dq.raidClock()local eT=eS and eS<=40 local eU,eV={},{}for
eW,eX in am do if(al:GetRemaining(eX._id)or 0)>3 or al:IsWaiting(eX._id)then eV[
eX.Stat]=true end local eY=k.lateDrink and(eX.Stat=='Damage'or eX.Stat=='Divine'
)and not eT if not eY and k.drink[eX._id]and(e:get().Inventory.Items[eX._id]or 0
)>0 and(not eU[eX.Stat]or eX.Tier>eU[eX.Stat].Tier)then eU[eX.Stat]=eX end end
local eW=c.Main.Container.Inventory local eX=eW.Visible for eY,eZ in eU do if eD
.use and not eV[eY]then local e_,e0=pcall(eP,eZ._id)local e1=e_ and e0 eD.status
=(e1 and'Bue : 'or'Pas pu boire : ')..eZ.DisplayName l.event(3,eD.status)if not
e1 then eD.nextUse=os.clock()+60 local e2,e3=c.Main.Container.AmountSelector,c.
Popups.ItemPopup if e2.Visible then eH(e2.Buttons.Close.Button)end if e3.Visible
then eH(e3.Close.Button)end end task.wait(0.5)end end if not eX and eW.Visible
then eH(eW.Close)end end local function eR(eS)if not firesignal then eD.status=
"Ton ex\u{e9}cuteur n'a pas firesignal, impossible"return end eD[eS]=not eD[eS]
eD.status=''eD.nextUse=0 table.clear(eD.tried)end local eS=x(ev,0,58,150,'',
function()eR('on')end)local eT=x(ev,158,58,150,'',function()eR('use')end)local 
function eU(eV)table.clear(k.drink)for eW,eX in eD.pools do table.clear(k.merch[
eW])for eY in eX do if eV and ex[eY].Stat==eV then k.merch[eW][eY]=true k.drink[
eY]=true end end end end x(ev,316,58,86,'Que Power',function()eU('Power')end)x(
ev,410,58,68,'Aucune',function()eU()end)local eV=w(ev,0,94,478,22,'',cA,12)eD.
pools={}local eW={}for eX,eY in ew.Shops do k.merch[eX]=k.merch[eX]or{}local eZ=
{}local function e_(e0)for e1,e2 in e0 do if type(e2)=='table'then e_(e2)end for
e3,e4 in{e1,e2}do if type(e4)=='string'and e4:match('^Potion')and ex[e4]and ex[
e4].Stat then eZ[e4]=true eW[e4]=true end end end end e_(eY.Pools)eD.pools[eX]=
eZ end local eX={}for eY in eW do table.insert(eX,eY)end table.sort(eX,function(
eY,eZ)local e_,e0=ex[eY].Stat=='Power',ex[eZ].Stat=='Power'if e_~=e0 then return
e_ end return eY<eZ end)local eY=x(ev,0,116,152,'',function()end)eY.Size=n(152,
24)eY.TextSize=11 l.select(eY,function()local eZ={{'Offrir \u{e0} : personne',
nil}}for e_,e0 in a:GetPlayers()do if e0~=b then table.insert(eZ,{
'Offrir \u{e0} : '..e0.Name,e0.Name})end end return eZ end,function(eZ)k.giftTo=
eZ table.clear(eD.tried)end)local eZ={}for e_,e0 in ew.ORDER do eZ[e0]=w(ev,160+
(e_-1)*102,118,100,22,'',r,11)end w(ev,364,118,100,22,'Boire',r,11)local e_=a6(
ev,144,298)e_.CanvasSize=n(0,#eX*48)for e0,e1 in eX do local e2=t(e_,0,(e0-1)*48
,468,42,'141A2C')az(e2,'2B3858',0.5)w(e2,12,3,144,20,ex[e1].DisplayName,q,14)w(
e2,12,22,144,17,ex[e1].Short or'',r,11)for e3,e4 in ew.ORDER do if eD.pools[e4][
e1]then local e5=x(e2,160+(e3-1)*102,6,98,'',function()k.merch[e4][e1]=not k.
merch[e4][e1]or nil end)e5.TextSize=11 table.insert(eD.cells,{b=e5,shop=e4,id=e1
})end end local e3=x(e2,364,6,98,'',function()k.drink[e1]=not k.drink[e1]or nil
end)e3.TextSize=11 table.insert(eD.drinks,{b=e3,id=e1})end function l.
drawMerchant(e0)l.flip(eS,'Achat auto',eD.on)l.flip(eT,'Boire auto',eD.use)eY.
Text='Offrir \u{e0} : '..(k.giftTo or'personne')for e1,e2 in eD.drinks do local
e3=al:GetRemaining(e2.id)or 0 e2.b.Text=(k.drink[e2.id]and'\u{2713} 'or'')..(e3>
0 and ap(e3)or ac(e0.Inventory.Items[e2.id]or 0)..' en sac')a5(e2.b,k.drink[e2.
id]==true)end local e1=workspace:GetServerTimeNow()eV.Text=
'Nouveau stock : Gold '..ap(math.ceil(ew.GetTimeLeft('Merchant',e1)))..
' \u{b7} Diamants '..ap(math.ceil(ew.GetTimeLeft('BlackMarket',e1)))..(eD.status
~=''and'   \u{b7}   '..eD.status or'')local e2={}for e3,e4 in ew.ORDER do e2[e4]
=eF(e0,e4)local e5=ew.Shops[e4]eZ[e4].Text=ac(eE(e0,e5))..' '..(e5.CurrencyName
=='Gold Bars'and'Gold'or'Diamants')end for e3,e4 in eD.cells do local e5=k.merch
[e4.shop][e4.id]==true local e6=e2[e4.shop][e4.id]e4.b.Text=(e5 and'\u{2713} 'or
'')..(e6 and(e6.left>0 and e6.left..' \u{e0} '..ac(e6.cost)or'\u{c9}puis\u{e9}')
or'Pas en stock')a5(e4.b,e5)end end local e0 task.spawn(function()while s.Parent
do local e1=ez:JSONEncode({ui={style=k.style,tint=k.tint,fade=k.fade,curve=k.
curve,plain=k.plain,hud=k.hud,zoom=k.zoom,orb=k.orb,chip=k.chip,cam=k.cam,hook=k
.hook,hookFor=k.hookFor,eco=k.eco,profile=k.profile,rateBy=k.rateBy,hold=k.hold,
leaveStuck=k.leaveStuck,bestPlace=k.bestPlace,skipped=k.skipped,lateDrink=k.
lateDrink,hudShow=k.hudShow,gameVersion=k.gameVersion,giftTo=k.giftTo,rushModes=
k.rushModes,basics=k.basics,xmasAt=k.xmasAt,key=k.key.Name},farm={on=dq.on==true
,quests=dq.quests==true,ach=dq.ach==true,bpq=dq.bpq==true,picked=dq.picked},
modes=dq.modes==true,hunter=dq.hunter==true,prestige=dq.prestige==true,prog=dq.
prog==true,equip=dq.progEquip==true,noSpend=dq.noSpend==true,summon=dq.summon==
true,started=dq.started==true,on=eD.on,use=eD.use,merch=k.merch,drink=k.drink})
if e1~=e0 then e0=e1 pcall(writefile,eA,e1)end local e2=k.giftTo and not k.hold
and firesignal if(eD.on or eD.use or e2)and not dq.broken.shop and not eK()then
local e3,e4=pcall(function()if eD.on or e2 then eO()end if eD.use then eQ()end
end)if not e3 then eD.status='Erreur, je r\u{e9}essaie'eD.lastError=os.date(
'%H:%M:%S ')..tostring(e4)l.event(3,'Marchand : '..tostring(e4))end end task.
wait(5)end end)end do local ev=game:GetService('HttpService')local ew=require(ad
.Gamemodes.Dungeon)local ex={'facile','moyen','difficile'}local ey=request or
http_request dq.alert=nil k.hookFor=type(k.hookFor)=='table'and k.hookFor or{
stuck=true,rare=true,world=true}local ez={}function dq.tell(eA,eB)if k.hook and
ey and(eA=='test'or k.hookFor[eA])and#ez<10 then table.insert(ez,(k.anon and''or
'**'..b.Name..'** : ')..eB)end end local eA=''task.spawn(function()while s.
Parent do local eB=ez[1]if eB and k.hook then table.remove(ez,1)local eC,eD=
pcall(ey,{Url=k.hook,Method='POST',Headers={['Content-Type']='application/json'}
,Body=ev:JSONEncode({username='SGHub',content=eB,allowed_mentions={parse={}}})})
local eE=eC and type(eD)=='table'and eD.StatusCode or 0 eA=eE>=200 and eE<300
and'Dernier message envoy\u{e9} \u{e0} '..os.date('%H:%M')or
'Discord a refus\u{e9} le message ('..tostring(eE)..'), v\u{e9}rifie le lien'end
task.wait(3)end end)local eB=w(l.chip,14,92,204,16,'',r,11)l.chip.Size=n(232,114
)local function eC()local eD=math.floor(workspace:GetServerTimeNow())%3600 local
eE,eF for eG,eH in ew.PHASES do for eI,eJ in eH.START_TIMES do local eK=(eJ*60-
eD)%3600 if 3600-eK<ew.JOIN_TIME then return'Donjon '..(ex[eG]or eH.Name)..
' ouvert'end if not eE or eK<eE then eE,eF=eK,ex[eG]or eH.Name end end end
return eE and string.format('Donjon %s dans %02d:%02d',eF,eE//60,eE%60)or''end
local eD=x(l.chip,14,112,204,'',function()dq.pause(not k.hold)end)eD.Size=n(204,
24)eD.TextSize=12 l.chip.Size=n(232,144)local eE={'on','prog','bpq','quests',
'ach','modes','hunter'}function dq.pause(eF)if eF==(k.hold~=nil)then return end
local eG=aa.merchant if eF then local eH={farm={},gm={},buy=eG.on,use=eG.use}for
eI,eJ in eE do eH.farm[eJ]=dq[eJ]==true dq[eJ]=false end for eI,eJ in(e:get(
'AutoGamemodes')or{}).Mode or{}do if eJ~=''then eH.gm[eI]=eJ end end eG.on=false
eG.use=false k.hold=eH dq.pin=nil dq.spot=nil dq.target=nil dq.eyeOff()else
local eH=k.hold k.hold=nil for eI,eJ in eE do if eH.farm[eJ]then dq[eJ]=true end
end eG.on=eG.on or eH.buy eG.use=eG.use or eH.use dq.progGoal=dq.prog and dP()or
nil end local eH=eF and k.hold.gm or nil dq.gmQueue=dq.gmQueue or{}if eF then
for eI in eH do dq.gmQueue[eI]=''end else for eI,eJ in dq.heldModes or{}do dq.
gmQueue[eI]=eJ end end dq.heldModes=eH dq.fresh=true dq.say(eF and
'Pause : tout est arr\u{ea}t\u{e9}'or'Reprise')end dq.heldModes=k.hold and k.
hold.gm task.spawn(function()local eF while s.Parent do task.wait(2)if dq.prog
and not eF then u.Visible=false end eF=dq.prog end end)local eF={'autoRankup',
'autoAttack','autoClick','autoAbilities','autoStatsOnEquipBest',
'autoEquipAccessory','autoEquipAvatar','autoAchievements','autoDailyRewards',
'autoPlaytimeRewards','autoBattlepass','autoClaimChests','autoDailyQuest'}
function dq.basics()if not dq.prog or k.basics then return end for eG=1,3 do
local eH=0 for eI,eJ in eF do if(e:get('Settings')or{})[eJ]==false then eH+=1
pcall(dr.Fire,dr,'settings/set',eJ,true)task.wait(0.4)end end if eH==0 then
break end task.wait(1)end local eG=require(d.Client.UI.InterfaceManager)if
firesignal and next(e:get('LevelUp.Auto')or{})==nil then if eG:getDisplayingUi()
then return end local eH=c.Main.Container.Stats eG:openUi('Stats')task.wait(1.2)
local eI=eH.List:FindFirstChild('Power')if eI then firesignal(eI.Controls.Auto.
Button.Activated)task.wait(1)end pcall(function()eG:closeUi('Stats')end)end dq.
say('R\u{e9}glages auto du jeu allum\u{e9}s')k.basics=true end task.spawn(
function()while s.Parent do task.wait(5)local eG,eH=pcall(dq.basics)if not eG
then l.event(3,'R\u{e9}glages auto : '..tostring(eH))end end end)function dq.
inbox()local eG=require(d.Client.UI.InterfaceManager)if not firesignal or eG:
getDisplayingUi()then return false end local eH=c.Main.Container.Inbox local 
function eI()local eJ=0 for eK,eL in eH.box.List.Scroll:GetChildren()do local eM
=eL:FindFirstChild('Button')if eM and eL.Visible and eM:FindFirstChild('Status')
and eM.Status.Text~='Claimed'then eJ+=1 end end return eJ end local eJ=e:get(
'Diamond')or 0 eG:openUi('Inbox')task.wait(1.5)local eK,eL=pcall(function()local
eK=eI()if eK==0 then return end firesignal(eH.box.Buttons.Claim.Button.Activated
)task.wait(3)if eI()<eK then dq.say(
'Bo\u{ee}te de r\u{e9}ception r\u{e9}cup\u{e9}r\u{e9}e : +'..math.max(0,(e:get(
'Diamond')or 0)-eJ)..' diamants')end end)pcall(function()eG:closeUi('Inbox')end)
if not eK then error(eL,0)end return true end task.spawn(function()local eG
while s.Parent do if not eG or dq.prog and os.clock()-eG>1800 then local eH,eI=
pcall(dq.inbox)if not eH then l.event(3,'Bo\u{ee}te de r\u{e9}ception : '..
tostring(eI))end if not eH or eI then eG=os.clock()end end task.wait(5)end end)
function dq.rush()local eG=(e:get('Missions.Finished')or{}).
BlackMarketSorceryAcademy_1 dq.gmQueue=dq.gmQueue or{}if dq.prog and k.giftTo
and not eG then local eH=(e:get('AutoGamemodes')or{}).Mode or{}if not k.
rushModes then k.rushModes={}for eI,eJ in require(ad.AutoGamemodesConfig):
GetOrdered(nil)do k.rushModes[eJ.Id]=eH[eJ.Id]or''end dq.say(
'Direction la qu\u{ea}te du marchand : raids en pause')end local eI=(e:get(
'Missions.OnGoing')or{}).BlackMarketSorceryAcademy_1 for eJ,eK in require(ad.
AutoGamemodesConfig):GetOrdered(nil)do local eL=eI and eK.Id:match('^Dungeon')
and dJ(eK.ReferenceZone)and'join'or eK.Id=='ChristmasRaid'and dq.needTeam()and
'join'or''if(eH[eK.Id]or'')~=eL then dq.gmQueue[eK.Id]=eL end end elseif k.
rushModes and not k.hold then for eH,eI in k.rushModes do dq.gmQueue[eH]=eI end
k.rushModes=nil dq.say(eG and'Black Market ouvert : raids remis'or'Raids remis')
end end task.spawn(function()while s.Parent do task.wait(5)local eG,eH=pcall(dq.
rush)if not eG then l.event(3,'Qu\u{ea}te du marchand : '..tostring(eH))end end
end)task.spawn(function()while s.Parent do task.wait(0.4)for eG,eH in dq.gmQueue
or{}do if(((e:get('AutoGamemodes')or{}).Mode or{})[eG]or'')==eH then dq.gmQueue[
eG]=nil else pcall(dr.Fire,dr,'autoGamemodes/setMode',eG,eH)task.wait(0.6)end
end end end)_(h.InputBegan,function(eG,eH)if not eH and eG.KeyCode==Enum.KeyCode
.F6 and not h:GetFocusedTextBox()then dq.pause(not k.hold)end end)local eG,eH=-
100,nil local function eI()local eJ=dq.raidClock()if not eJ then eH=nil eG=-100
return end if os.clock()-eG>5 then eG=os.clock()local eK,eL,eM=pcall(function()
return l.raidReach(ao(),1)end)eH=eK and(eM>1 and'seul max \u{2248} '..eL..
' \u{b7} '..eM..' j'or'max \u{2248} '..eL)or nil end return'Vague '..eJ..(eH and
' \u{b7} '..eH or'')end local eJ local function eK(eL)local eM=s:FindFirstChild(
'AskMobs')local eN for eO,eP in dq.zones do if eP.key==eL then eN=eP.mobs end
end local eO=eN and#eN>0 and dq.on and not dq.prog and not dq.bpq and next(dq.
picked)~=nil if eO then for eP,eQ in eN do if dq.picked[eQ.id]then eO=false end
end end if not eO then eJ=nil if eM then eM:Destroy()end return end if eJ==eL or
os.clock()-(dq.zoneAt or 0)<5 then return end eJ=eL if eM then eM:Destroy()end
local eP=t(s,0,0,330,92,'0C1020')eP.Name='AskMobs'eP.ZIndex=50 eP.AnchorPoint=
Vector2.new(0.5,0)eP.Position=UDim2.new(0.5,0,0,70)az(eP,o,0.4)w(eP,16,10,260,22
,'Aucun mob coch\u{e9} dans ce monde',q,14)x(eP,290,8,30,'\u{d7}',function()eP:
Destroy()end)l.primary(x(eP,16,48,298,"Cocher tous ceux d'ici",function()for eQ,
eR in eN do dq.picked[eR.id]=true end dq.spot=nil eP:Destroy()end))end local eL=
{coins=0,power=0,since=os.clock()}local eM,eN,eO,eP,eQ={},os.clock(),nil,0,nil
local eR=os.clock()local function eS(eT)local eU={}for eV,eW in eT.GachaOwned or
{}do for eX,eY in eW do if eY and dQ[eV]then eU[eV..'/'..eX]=dQ[eV].DisplayName
..' : '..((dQ[eV].Items[eX]or{}).Name or eX)end end end return eU end local 
function eT(eU)local eV=0 for eW in eU or{}do eV+=1 end return eV end local 
function eU()local eV,eW=0,nil for eX,eY in dq.chain do if dJ(eY.zone)then eV+=1
eW=(dN[eY.zone]or{}).DisplayName or eY.zone end end return eV,eW end local 
function eV(eW)local eX={'Power gagn\u{e9} : +'..ac(eL.power-eQ.power),
'Coins gagn\u{e9}s : +'..ac(eL.coins-eQ.coins),'Qu\u{ea}tes finies : '..math.
max(0,eT(eW.Missions.Finished)-eQ.quests),'Rang : '..eQ.rank..' \u{2192} '..eW.
Rankup.Level}local eY={}for eZ,e_ in eS(eW)do if not eQ.items[eZ]then table.
insert(eY,e_)end end table.insert(eX,#eY>0 and'Nouveaux objets : '..table.
concat(eY,', ')or'Aucun nouvel objet de gacha')if eQ.alerts>0 then table.insert(
eX,'Blocages vus : '..eQ.alerts)end local eZ=s:FindFirstChild('Welcome')if eZ
then eZ:Destroy()end local e_=t(s,0,0,330,196,'0C1020')e_.Name='Welcome'e_.
ZIndex=50 e_.AnchorPoint=Vector2.new(0.5,0)e_.Position=UDim2.new(0.5,0,0,70)az(
e_,o,0.4)local e0=os.clock()-eQ.at w(e_,16,10,260,24,string.format(
'Bilan AFK \u{b7} %d h %02d',e0//3600,e0//60%60),q,16).FontFace=l.bold local e1=
w(e_,16,40,298,146,table.concat(eX,'\n'),r,13)e1.TextWrapped=true e1.
TextYAlignment=Enum.TextYAlignment.Top x(e_,290,8,30,'\u{d7}',function()e_:
Destroy()end)end local function eW()local eX=os.clock()if eQ then local eY,eZ=
pcall(eV,e:get())if not eY then l.event(3,'Bilan AFK : '..tostring(eZ))end eQ=
nil end eR=eX end _(h.InputBegan,eW)_(h.InputChanged,function(eX)if eX.
UserInputType==Enum.UserInputType.MouseMovement and eX.Delta.Magnitude>0 then
eW()end end)local eX,eY local function eZ(e_)if e_ and not eY then eY={}eX=
getfpscap and getfpscap()or 60 if setfpscap then setfpscap(15)end for e0,e1 in
workspace:GetDescendants()do if(e1:IsA('ParticleEmitter')or e1:IsA('Trail')or e1
:IsA('Beam'))and e1.Enabled then e1.Enabled=false table.insert(eY,e1)end end
elseif not e_ and eY then if setfpscap then setfpscap(eX)end for e0,e1 in eY do
pcall(function()e1.Enabled=true end)end eY=nil end end dq.eco=eZ _(h.
WindowFocusReleased,function()if k.eco then eZ(true)end end)_(h.WindowFocused,
function()eZ(false)eW()end)local function e_()local e0,e1=e:get(),os.clock()
local e2=tostring(e0.zone)local e3=dN[e2]~=nil local e4=dq.on or dq.bpq or dq.
prog or dq.hunter local e5=e0.Stats.PowerGained or 0 if eM.coins then eL.coins+=
math.max(0,(e0.Coins or 0)-eM.coins)eL.power+=math.max(0,e5-eM.gained)end local
e6=dq.byHand()or dq.prey==false and not dq.prog and not dq.bpq if e6 or not e4
or not e3 or e2~=eM.zone or e0.Stats.DamageDealt~=eM.damage or e0.Stats.
EnemiesDefeated~=eM.kills then eN=e1 end local e7=b.Character and b.Character:
FindFirstChild('HumanoidRootPart')eP=e7 and 0 or eP+1 local e8=dq.alert dq.alert
=eP>8 and'Corps perdu'or e1-eN>120 and'Bloqu\u{e9} : aucun d\u{e9}g\u{e2}t'or
nil if dq.alert and not e8 then if eQ then eQ.alerts+=1 end eO=nil l.event(3,dq.
alert)dq.say(dq.alert)dq.tell('stuck',dq.alert..' ('..((dN[e2]or{}).DisplayName
or e2)..')')end if dq.alert and e7 and e1-(eO or 0)>60 then eO=e1 dq.pin=nil dq.
spot=nil dq.target=nil pcall(dr.Fire,dr,'zones/teleport',e2)elseif eP==45 and
not e3 and(e4 or dq.modes)then pcall(function()game:GetService('TeleportService'
):TeleportToPlaceInstance(game.PlaceId,game.JobId,b)end)end local e9,fa,fb=eS(e0
),eU()if eM.items then for fc,fd in e9 do if not eM.items[fc]then dq.tell('rare'
,'nouvel objet, '..fd)end end if fa>eM.worlds then dq.tell('world',
'nouveau monde d\u{e9}bloqu\u{e9}, '..tostring(fb))end end eM={coins=e0.Coins or
0,gained=e5,zone=e2,damage=e0.Stats.DamageDealt,kills=e0.Stats.EnemiesDefeated,
items=e9,worlds=fa}if not eQ and e1-eR>600 then eQ={at=eR,power=eL.power,coins=
eL.coins,quests=eT(e0.Missions.Finished),rank=e0.Rankup.Level,items=e9,alerts=0}
end local fc,fd=pcall(eI)eB.Text=dq.alert or fc and fd or dq.gone or eC()eD.Text
=k.hold and'Reprendre  (F6)'or'Pause  (F6)'a5(eD,k.hold~=nil)pcall(eK,e2)l.bind(
eB,'TextColor3',(dq.alert or dq.gone)and'FF7A90'or r)local fe=math.max(1,e1-eL.
since)eL.powerH=eL.power*3600/fe local ff=eL.coinLog or{}eL.coinLog=ff table.
insert(ff,{e1,eL.coins})while#ff>2 and e1-ff[2][1]>=60 do table.remove(ff,1)end
eL.coinsH=e1-ff[1][1]>=5 and(eL.coins-ff[1][2])*3600/(e1-ff[1][1])or nil aR[4].
Text=eL.coinsH and ac(eL.coinsH)or'Mesure\u{2026}'end task.spawn(function()local
e0,e1=0,nil while s.Parent do local e2,e3=pcall(e_)if not e2 and e3~=e1 then e1=
e3 l.event(3,'Suivi : '..tostring(e3))end if e0%10==0 or dq.fresh then dq.fresh=
nil pcall(function()local e4=e:get()writefile('SGHub-live-'..b.UserId..'.json',
ev:JSONEncode({id=tostring(b.UserId),name=b.Name,at=os.time(),done=dq.
worldsDone(),zone=(dN[e4.zone]or{}).DisplayName or tostring(e4.zone),rank=e4.
Rankup.Level,power=e4.Power,powerH=eL.powerH,coinsH=eL.coinsH,alert=dq.alert,
mode=dq.prog and'Auto Progress'or(dq.on or dq.bpq)and'Combat'or k.hold and
'En pause'or'Farm \u{e9}teint'}))end)end e0+=1 task.wait(1)end eZ(false)end)do k
.hudShow=type(k.hudShow)=='table'and k.hudShow or{dps=true,info=true,foot=true,
pause=true}local e0=l.hud if k.hudShow.coins==nil then k.hudShow.coins=true end
local e1=w(l.chip,14,92,204,16,'',r,11)local e2=w(l.chip,14,92,204,32,'',q,11)
function l.hudLayout()local e3,e4=k.hudShow,74 e0.dps.Visible=e3.dps==true e0.
dpsTitle.Visible=e3.dps==true e0.gain.Visible=e3.info==true e0.time.Visible=e3.
info==true if e3.info then e4+=18 end e2.Visible=e3.coins==true e2.Position=n(14
,e4)if e3.coins then e4+=34 end eB.Visible=e3.foot==true eB.Position=n(14,e4)if
e3.foot then e4+=18 end e1.Visible=e3.roll==true e1.Position=n(14,e4)if e3.roll
then e4+=18 end eD.Visible=e3.pause==true eD.Position=n(14,e4+2)if e3.pause then
e4+=28 end l.chip.Size=n(232,e4+6)end l.hudLayout()local e3=cH[24]a8(e3,'HUD',
'Coche ce que tu veux voir dans la petite carte du jeu.')local e4={}for e5,e6 in
{{'dps','DPS','Tes d\u{e9}g\u{e2}ts par seconde'},{'info','Gain et temps',
'Power gagn\u{e9} et dur\u{e9}e de la session'},{'coins','Coins',
'Coins par heure, par seconde et total gagn\u{e9}'},{'foot','Raid et donjon',
[[La vague et ton max en raid, sinon le prochain donjon. Les alertes aussi]]},{
'roll','Gacha','Le gacha en cours'},{'pause','Bouton Pause',
'La touche F6 marche m\u{ea}me sans le bouton'}}do local e7=t(e3,0,62+(e5-1)*56,
478,50,'141A2C')az(e7,'2B3858',0.5)w(e7,16,5,330,22,e6[2],q,14)w(e7,16,27,345,18
,e6[3],r,11)e4[e6[1] ]=x(e7,364,10,98,'',function()k.hudShow[e6[1] ]=not k.
hudShow[e6[1] ]l.hudLayout()end)end function l.drawHud()for e5,e6 in e4 do l.
flip(e6,'',k.hudShow[e5]==true)end end function l.hudRoll()e2.Text=eL.coinsH and
'Coins  '..ac(eL.coinsH)..' / h  \u{b7}  +'..ac(eL.coinsH/3600)..' / s\n+'..ac(
eL.coins)..' gagn\u{e9}'or'Coins  Mesure...'e1.Text=dq.rolling and'Tirages : '..
dq.rolling or'Aucun tirage en cours'end end do local function e0(e1)local e2=c
for e3 in e1:gmatch('[^%.]+')do e2=e2 and e2:FindFirstChild(e3)end return
assert(e2,e1:match('[^%.]+$')..' introuvable')end local function e1(e2,e3)
assert(type(e2)=='table'and type(e2[e3])=='function',e3..' introuvable')end
local e2={{'farm','Auto farm','Mobs, attaque, t\u{e9}l\u{e9}portation',function(
)e1(ds,'GetAllEnemies')e1(dr,'Fire')e1(require(ad.Player.AutoAttackConfig),
'GetStat')for e2,e3 in ds.GetAllEnemies()do assert(e3._config and e3._config._id
and e3._config.Difficulty,'fiche des mobs chang\u{e9}e')assert(e3._health~=nil
or not e3._alive,'vie des mobs chang\u{e9}e')break end end},{'quest',
'Qu\u{ea}tes et mondes','Auto Progress',function()assert(#dq.chain>0,
'liste des mondes vide')dP()end},{'gacha','Gachas','Tirages automatiques',
function()assert(next(dQ),'liste des gachas vide')for e2,e3 in dQ do assert(e3.
Items and e3.Cost and e3.Cost.SubType and e3.Cost.Amount,
'prix des gachas chang\u{e9}')end dq.collection()end},{'swords',
'Fusion des \u{e9}p\u{e9}es',"Boutons de l'inventaire",function()e0(
'Main.Container.Inventory.Tabs.Scroll.Swords.Button')e0(
'Main.Container.Inventory.Swords.Toolbar.FuseAll.Button')end},{'shop',
'Marchand et potions','Achats et potions bues',function()e1(require(ad.Player.
MerchantConfig),'IsUnlocked')for e2,e3 in{'Main.Container.Merchant.Close',
'Main.Container.Inventory.Tabs.Scroll.Consumables.Button',
'Main.Container.Inventory.List.Scroll',
'Main.Container.AmountSelector.Buttons.Confirm.Button',
'Main.Confirmation.Popup.Buttons.Confirm.Button',
'Popups.ItemPopup.Action.Button'}do e0(e3)end end},{'raid','Raids',
'Vague, temps, bouton Leave',function()for e2,e3 in{'Wave.Text.Value',
'Timer.Text.Value','Leave.Button'}do e0('Main.Hud.GamemodeViewer.Simple.'..e3)
end assert(l.waveHealth(require(ad.Gamemodes.Raid),1,1)>0,
'vie des vagues chang\u{e9}e')end},{'auto','Auto raids et donjons',
'Ordre et choix des modes',function()assert(#require(ad.AutoGamemodesConfig):
GetOrdered(nil)>0,'liste des modes vide')end},{'calc',
'Calculs de d\u{e9}g\u{e2}ts','Pages Raid et Et si ?',function()assert(as(ao(),1
).hit>0,'calcul vide')end}}local e3,e4={},nil local function e5()for e6,e7 in e2
do local e8,e9=pcall(e7[4])if not e8 then task.wait(3)e8,e9=pcall(e7[4])end
local fa=not e8 if fa and not dq.broken[e7[1] ]then dq.say(
'Cass\u{e9} par le jeu : '..e7[2])dq.tell('stuck',
'ne marche plus depuis la mise \u{e0} jour du jeu : '..e7[2])elseif not fa and
dq.broken[e7[1] ]then dq.say('Remarche : '..e7[2])end dq.broken[e7[1] ]=fa or
nil e3[e7[1] ]=fa and tostring(e9):gsub('^.-:%d+: ','')or nil end e4=os.clock()
local e6={}for e7,e8 in e2 do if e3[e8[1] ]then table.insert(e6,e8[2]..' ('..e3[
e8[1] ]..')')end end pcall(writefile,'SGHub-health-'..b.UserId..'.txt','v'..game
.PlaceVersion..' '..(#e6==0 and'tout marche'or'cass\u{e9} : '..table.concat(e6,
', ')))end dq.checkGame=e5 dq.tests=e2 local e6=cH[21]a8(e6,'\u{c9}tat du jeu',
"Apr\u{e8}s une mise \u{e0} jour, ce qui est cass\u{e9} s'\u{e9}teint tout seul."
)local e7={}for e8,e9 in e2 do local fa=t(e6,0,62+(e8-1)*40,478,36,'141A2C')az(
fa,'2B3858',0.5)w(fa,14,7,170,22,e9[2],q,13)e7[e8]={info=w(fa,186,7,205,22,'',r,
11),ok=a4(fa,392,7,72,22,'',o,13)}end local e8=w(e6,0,390,340,40,'',r,11)e8.
TextWrapped=true local e9=false x(e6,350,394,128,'Rev\u{e9}rifier',function()if
e9 then return end e9=true task.spawn(function()pcall(e5)e9=false end)end)
function l.drawHealth()for fa,fb in e2 do local fc=e3[fb[1] ]e7[fa].info.Text=fc
or fb[3]e7[fa].ok.Text=not e4 and'...'or fc and'Cass\u{e9}'or'OK'l.bind(e7[fa].
ok,'TextColor3',fc and'FF7A90'or'6CE5AF')end e8.Text='Version du jeu : '..game.
PlaceVersion..(e4 and'  \u{b7}  v\u{e9}rifi\u{e9} il y a '..math.floor((os.
clock()-e4)/60)..' min'or'')..
'\nCe test v\u{e9}rifie que les pi\u{e8}ces existent, pas chaque effet en jeu.'
end task.spawn(function()task.wait(12)local fa=k.gameVersion if fa and fa~=game.
PlaceVersion then dq.say('Le jeu a \u{e9}t\u{e9} mis \u{e0} jour (version '..
game.PlaceVersion..')')end k.gameVersion=game.PlaceVersion while s.Parent do
pcall(e5)task.wait(600)end end)end do local e0=cH[22]a8(e0,'Et si ?',
[[Choisis, et vois ce que tu gagnerais. Rien ne change dans le jeu.]])local e1={
}local e2,e3=require(ad.ArtifactsConfig),require(ad.Titles).Directory local e4=
require(ad.Player.LevelConfig)local function e5(e6,e7)local e8=table.clone(e6[e7
]or{})e6[e7]=e8 return e8 end local function e6(e7,e8)local e9=table.clone(e7)if
e8.potion then local fa,fb=e5(e5(e9,'Potions'),'Active'),e5(e9.Potions,'Paused')
for fc,fd in am do if fd.Stat==e8.potion.Stat then fa[fd._id]=nil fb[fd._id]=nil
end end fa[e8.potion._id]=3600 end if e8.title then e5(e5(e9,'Titles'),'Owned')[
e8.title]=true e5(e9,'Equipped').Title=e8.title end if e8.artifact then local fa
=e5(e9,'Artifacts')e5(fa,'Owned')[e8.artifact.id]=e8.artifact.level fa.Equipped=
{[e8.artifact.id]=true}end if e8.points then e5(e9,'LevelUp').Points=e8.points
end return e9 end local function e7(e8)local e9=1 for fa,fb in A:GetChildren()do
if fb:IsA('ModuleScript')then local fc,fd=pcall(function()return E(require(fb),
e8)end)if fc then e9*=fd end end end return e9 end local function e8()local e9=e
:get('zone')if e9=='Raid'or e9=='ChristmasRaid'then return e9,l.raidCrew()end
return'Raid',1 end function l.whatIf(e9,fa)local fb,fc=e8()local fd=e6(e9,fa)
local fe,ff=l.raidWave(e9,fb,fc)local fg,fh=l.raidWave(fd,fb,fc)return e7(fd)/
e7(e9),ff>0 and fh/ff or 1,fe,fg end local function e9(fa)return(fa>=1 and'+'or
'\u{2212}')..string.format('%.0f %%',math.abs(fa-1)*100)end local fa={}local 
function fb(fc,fd,fe,ff)fa[fd]=x(e0,(fc-1)*161,62,156,fe,function()end)fa[fd].
TextSize=12 fa[fd].TextTruncate=Enum.TextTruncate.AtEnd l.select(fa[fd],function
()local fg=ff()table.insert(fg,1,{fe})return fg end,function(fg)e1[fd]=fg and fg
.value or nil fa[fd].Text=fg and fg.name or fe l.whatAt=nil end)end fb(1,
'potion','Potion',function()local fc={}for fd,fe in am do if fe.Stat=='Power'or
fe.Stat=='Damage'or fe.Stat=='Divine'then table.insert(fc,{fe.DisplayName,{name=
fe.DisplayName,value=fe}})end end return fc end)fb(2,'title','Titre',function()
local fc,fd={},e:get('Titles.Owned')or{}for fe,ff in e3 do local fg=ff.
DisplayName or fe table.insert(fc,{(fd[fe]and'\u{2713} 'or'')..fg,{name=fg,value
=fe}})end table.sort(fc,function(fe,ff)return fe[1]>ff[1]end)return fc end)fb(3,
'artifact','Artefact',function()local fc,fd={},e:get('Artifacts.Owned')or{}for
fe,ff in e2.Artifacts do local fg=math.max(1,fd[fe]or 0)for fh,fi in fg<e2.
MAX_LEVEL and{fg,e2.MAX_LEVEL}or{fg}do local fj=(ff.DisplayName or fe):gsub(
' Artifact','')..' niv. '..fi table.insert(fc,{fj,{name=fj,value={id=fe,level=fi
}}})end end table.sort(fc,function(fe,ff)return fe[1]<ff[1]end)return fc end)
local fc=t(e0,0,104,478,76,'141A2C')az(fc,o,0.6)local fd={}for fe,ff in{
'Power / h','D\u{e9}g\u{e2}ts','Vague max'}do w(fc,16+(fe-1)*154,9,140,18,ff,r,
12)fd[fe]=w(fc,16+(fe-1)*154,30,146,32,'\u{2014}',o,fe==3 and 17 or 22)end local
fe=w(e0,0,192,478,24,'',q,14)local ff={}for fg,fh in{'Tout en Power',
'Moiti\u{e9} Power, moiti\u{e9} D\u{e9}g\u{e2}ts','Tout en D\u{e9}g\u{e2}ts'}do
local fi=t(e0,0,222+(fg-1)*48,478,42,'141A2C')az(fi,'2B3858',0.5)w(fi,14,10,190,
22,fh,q,13)ff[fg]=a4(fi,206,10,258,22,'',o,12)end local fg=w(e0,0,372,478,60,'',
r,11)fg.TextWrapped=true function l.drawWhat()if l.whatAt and os.clock()-l.
whatAt<4 then return end l.whatAt=os.clock()local fh=ao()local fi,fj,fk,fl=l.
whatIf(fh,e1)local fm=next(e1)~=nil fd[1].Text=fm and e9(fi)or'\u{2014}'fd[2].
Text=fm and e9(fj)or'\u{2014}'fd[3].Text=fm and fk..' \u{2192} '..fl or
'\u{2248} '..fk local fn=fh.LevelUp local fo=e4.GetSpentPoints(fn)+e4.
GetAvailablePoints(fn)local fp=fn.Points or{}fe.Text='Tes '..fo..
' points de stats   \u{b7}   Power '..(fp.Power or 0)..', D\u{e9}g\u{e2}ts '..(
fp.Damage or 0)for fq,fr in{{Power=fo},{Power=fo-fo//2,Damage=fo//2},{Damage=fo}
}do local fs,ft,fu,fv=l.whatIf(fh,{points=fr})ff[fq].Text='Power '..e9(fs)..
'  \u{b7}  D\u{e9}g\u{e2}ts '..e9(ft)..'  \u{b7}  vague '..fv end local fq,fr=
e8()fg.Text='Vague max '..(fq=='Raid'and'dans Frooze'or'au raid de No\u{eb}l')..
', '..(fr>1 and fr..' joueurs dedans, si tu tapes seul'or'seul')..
[[. C'est une estimation.
Pour changer tes points, il faut Reset dans le menu Stats du jeu (]]
..(fn.ResetsUsed or 0)..' d\u{e9}j\u{e0} faits). Regarde le prix avant.'end end
do local e0='SGHub-raids-'..b.UserId..'.json'local e1={}pcall(function()local e2
=ev:JSONDecode(readfile(e0))if type(e2)=='table'then e1=e2 end end)local e2
function l.trackRaid()local e3=e:get('zone')local e4=dq.raidClock()if e2 and e3
~=e2.z then if e2.w>e2.from or os.time()-e2.at>20 then table.insert(e1,1,{z=e2.z
,w=e2.w,s=os.time()-e2.at,p=math.max(0,eL.power-e2.p),c=math.max(0,eL.coins-e2.c
),n=e2.n,at=e2.at})while#e1>40 do table.remove(e1)end pcall(writefile,e0,ev:
JSONEncode(e1))end e2=nil l.raidsDrawn=nil end if e4 then e2=e2 or{z=e3,w=e4,
from=e4,at=os.time(),p=eL.power,c=eL.coins,n=1}e2.w=math.max(e2.w,e4)e2.n=math.
max(e2.n,l.raidCrew())end end local e3=cH[23]a8(e3,'Raids pass\u{e9}s',
'Les 40 derniers raids de ce compte, le plus r\u{e9}cent en haut.')local e4=w(e3
,0,62,478,24,'',q,13)local e5=a6(e3,94,350)function l.drawRaids(e6)local e7=e6.
Gamemodes or{}e4.Text='Record   \u{b7}   Frooze '..((e7.Raid or{}).BestWave or 0
)..'   \u{b7}   No\u{eb}l '..((e7.ChristmasRaid or{}).BestWave or 0)if l.
raidsDrawn then return end l.raidsDrawn=true e5:ClearAllChildren()if#e1==0 then
w(e5,0,8,460,40,[[Rien pour l'instant : le prochain raid fini s'affichera ici.]]
,r,13)end for e8,e9 in e1 do local fa=t(e5,0,(e8-1)*50,467,45,'141A2C')w(fa,14,3
,250,22,(e9.z=='Raid'and'Frooze'or'No\u{eb}l')..'   \u{b7}   vague '..e9.w,q,14)
w(fa,14,23,300,18,os.date('%d/%m %H:%M',e9.at)..'   \u{b7}   '..math.floor(e9.s/
60)..' min '..e9.s%60 ..' s   \u{b7}   '..e9.n..(e9.n>1 and' joueurs'or' joueur'
),r,11)a4(fa,270,3,184,22,'+'..ac(e9.p)..' Power',o,13)a4(fa,300,23,154,18,'+'..
ac(e9.c)..' Coins',r,11)end e5.CanvasSize=n(0,#e1*50)end end task.spawn(function
()while s.Parent do task.wait(1)local e0,e1=pcall(function()l.trackRaid()l.
hudRoll()if not cD.Visible or not u.Visible then return end if a3==21 then l.
drawHealth()elseif a3==22 then l.drawWhat()elseif a3==23 then l.drawRaids(e:get(
))elseif a3==24 then l.drawHud()end end)if not e0 and e1~=l.pageErr then l.
pageErr=e1 l.event(3,'Page : '..tostring(e1))end end end)local e0=cH[16]a8(e0,
'Comptes','Tous tes comptes ouverts avec SGHub sur ce PC.')local e1=a6(e0,100,
344)local e2={}local function e3()local e4={}for e5,e6 in listfiles('')do if e6:
find('SGHub%-live%-%d+%.json$')then local e7,e8=pcall(function()return ev:
JSONDecode(readfile(e6))end)if e7 and type(e8)=='table'and e8.name and os.time()
-(e8.at or 0)<86400 then table.insert(e4,e8)end end end table.sort(e4,function(
e5,e6)return e5.name<e6.name end)return e4 end local e4={}function dq.siblings()
local e5,e6={},nil local e7=e3()for e8,e9 in e7 do if e9.id and os.time()-e9.at
<=45 and(not e6 or e9.id<e6)then e6=e9.id end end for e8,e9 in e7 do if e9.id
and e9.id~=tostring(b.UserId)then local fa=os.time()-e9.at if fa<=45 then e4[e9.
id]='open'elseif e4[e9.id]then if e4[e9.id]=='open'then e4[e9.id]='closed'l.
event(3,'Compte ferm\u{e9} : '..e9.name)if e6==tostring(b.UserId)then dq.tell(
'stuck',(k.anon and'un autre compte'or e9.name)..
' est ferm\u{e9} ou a plant\u{e9}')end end if fa<1800 then table.insert(e5,k.
anon and'Un compte'or e9.name)end end end end dq.gone=#e5>0 and table.concat(e5,
', ')..' : ferm\u{e9}'or nil end for e5,e6 in{{'combat','Tous : Combat'},{'prog'
,'Tous : Auto Progress'},{'stop','Tout couper'}}do x(e0,(e5-1)*161,58,156,e6[2],
function()for e7,e8 in e3()do if e8.id and os.time()-e8.at<40 then dq.order(e8.
id,e6[1])end end for e7,e8 in e2 do e8.sent=os.clock()e8.from=os.time()e8.want=(
{combat='Combat',prog='Auto Progress',stop='Farm \u{e9}teint'})[e6[1] ]end end).
TextSize=12 end local function e5()local e6=e3()for e7,e8 in e6 do local e9=e2[
e7]if not e9 then local fa=t(e1,0,(e7-1)*130,467,122,'141A2C')az(fa,'2B3858',0.5
)e9={card=fa,name=w(fa,16,8,240,24,'',q,16),state=a4(fa,240,8,211,24,'',r,12),
where=w(fa,16,32,435,20,'',r,12),power=w(fa,16,56,220,22,'',o,14),coins=a4(fa,
230,56,221,22,'',q,13)}e9.name.FontFace=l.bold e9.btns={}for fb,fc in{{'combat',
'Combat','Combat'},{'prog','Auto Progress','Auto Progress'},{'stop','Couper',
'Farm \u{e9}teint'}}do e9.btns[fb]=x(fa,16+(fb-1)*147,84,141,fc[2],function()if
e9.id then e9.sent=os.clock()e9.want=fc[3]e9.from=os.time()dq.order(e9.id,fc[1])
end end)e9.btns[fb].TextSize=12 end e2[e7]=e9 end local fa=os.time()-e8.at<40 e9
.card.Visible=true e9.id=fa and e8.id or nil for fb,fc in e9.btns do fc.Visible=
fa and e8.id~=nil end e9.name.Text=k.anon and'Compte '..e7 or'@'..e8.name e9.
state.Text=not fa and'Ferm\u{e9}'or e9.sent and os.clock()-e9.sent<15 and(e8.
mode==e9.want and e8.at>=e9.from and'Fait  \u{b7}  '..e8.mode or os.clock()-e9.
sent<8 and'Ordre envoy\u{e9}'or'Pas de r\u{e9}ponse')or e8.alert or e8.mode for
fb,fc in{'Combat','Auto Progress','Farm \u{e9}teint'}do a5(e9.btns[fb],fa and e8
.mode==fc)end l.bind(e9.state,'TextColor3',not fa and r or e8.alert and'FF7A90'
or'6CE5AF')e9.where.Text=e8.zone..'   \u{b7}   Rang '..e8.rank e9.power.Text=ac(
e8.power)..' Power  \u{b7}  '..ac(e8.powerH or 0)..' / h'e9.coins.Text=ac(e8.
coinsH or 0)..' Coins / h'end for e7=#e6+1,#e2 do e2[e7].card.Visible=false end
e1.CanvasSize=n(0,#e6*130)end local e6=cH[17]a8(e6,'Alertes',
'Messages Discord et mode \u{e9}conomie.')local e7=t(e6,0,62,478,104,'141A2C')
az(e7,'2B3858',0.5)w(e7,16,8,300,22,'Webhook Discord',q,15)local e8=w(e7,16,78,
446,18,'',r,11)local e9=t(e7,16,36,270,34,'0E1322','TextBox')e9.PlaceholderText=
'Colle ton lien ici'e9.Text=''e9.ClearTextOnFocus=true e9.TextSize=12 e9.
FontFace=l.medium e9.TextColor3=m(q)e9.PlaceholderColor3=m(r)e9.TextXAlignment=
Enum.TextXAlignment.Left e9.ClipsDescendants=true j('UIPadding',e9,{PaddingLeft=
UDim.new(0,10)})e9.FocusLost:Connect(function()local fa=e9.Text:gsub('%s','')e9.
Text=''if fa==''then return end if fa:match(
'^https://discord%.com/api/webhooks/%d+/[%w_%-]+$')or fa:match(
'^https://discordapp%.com/api/webhooks/%d+/[%w_%-]+$')then k.hook=fa eA=
'Lien enregistr\u{e9}. Appuie sur Tester.'else eA=
"Ce n'est pas un lien de webhook Discord"end end)x(e7,294,37,80,'Tester',
function()if k.hook then eA='Envoi...'dq.tell('test',
'SGHub est bien reli\u{e9}.')else eA="Colle d'abord ton lien"end end)x(e7,382,37
,80,'Retirer',function()k.hook=nil table.clear(ez)eA='Lien retir\u{e9}'end)local
fa={}for fb,fc in{{'stuck','Blocage ou corps perdu',
'Pr\u{e9}vient si le compte ne fait plus de d\u{e9}g\u{e2}ts'},{'rare',
'Nouvel objet de gacha','Pr\u{e9}vient quand un objet manquant tombe'},{'world',
'Nouveau monde','Pr\u{e9}vient quand un monde se d\u{e9}bloque'},{'eco',
'Mode \u{e9}conomie',
'15 images/s et sans particules quand la fen\u{ea}tre est derri\u{e8}re'}}do
local fd=t(e6,0,176+(fb-1)*56,478,50,'141A2C')az(fd,'2B3858',0.5)w(fd,16,6,330,
22,fc[2],q,15)w(fd,16,27,340,18,fc[3],r,11)fa[fc[1] ]=x(fd,360,10,104,'',
function()if fc[1]=='eco'then k.eco=not k.eco if not k.eco then eZ(false)end
else k.hookFor[fc[1] ]=not k.hookFor[fc[1] ]end end)end local fb=cH[18]a8(fb,
'Coins',
"Ce qui te rapporte le plus de Coins, et ce qu'il reste \u{e0} r\u{e9}gler.")
local fc=t(fb,0,62,478,74,'141A2C')az(fc,'2B3858',0.5)w(fc,16,10,200,18,
'Coins par heure, derni\u{e8}re minute',r,12)local fd=w(fc,16,30,300,34,'',o,24)
local fe=a4(fc,250,10,212,24,'',q,16)local ff=a4(fc,250,38,212,20,'',r,11)local
fg={}for fh,fi in am do if fi.Stat=='Coins'then table.insert(fg,fi)end end local
fh={}for fi=1,4 do local fj=t(fb,0,146+(fi-1)*62,478,56,'141A2C')az(fj,'2B3858',
0.5)fh[fi]={title=w(fj,16,7,320,22,'',q,14),info=w(fj,16,29,330,20,'',r,11),ok=
a4(fj,350,17,112,22,'',r,13),card=fj}end local fi=x(fh[4].card,360,13,104,'',
function()local fi=not dq.coinPots dq.coinPots=fi for fj,fk in fg do k.drink[fk.
_id]=fi or nil end if fi and aa.merchant then aa.merchant.use=true end end)local
fj='SGHub-days-'..b.UserId..'.json'local fk={days={},places={}}pcall(function()
local fl=ev:JSONDecode(readfile(fj))if type(fl.days)=='table'and type(fl.places)
=='table'then fk=fl end end)local fl={world='Monde (farm)',Raid='Raid de Frooze'
,ChristmasRaid='Raid de No\u{eb}l',['Dungeon:1']='Donjon facile',['Dungeon:2']=
'Donjon moyen',['Dungeon:3']='Donjon difficile'}local fm={}local fn={at=os.
clock(),from=(e:get('GachaStats')or{}).TotalSpins or 0}local fo={power=0,coins=0
,at=os.clock()}local function fp(fq)local fr=os.clock()local fs,ft,fu=fr-fo.at,
eL.power-fo.power,eL.coins-fo.coins fo={power=eL.power,coins=eL.coins,at=fr}
local fv=tostring(fq.zone)local fw=fl[fv]and fv or dN[fv]and(dq.on or dq.bpq or
dq.prog or dq.hunter)and'world'or nil if fw then local fx=fk.places[fw]or{s=0,p=
0,c=0}fx.s+=fs fx.p+=ft fx.c+=fu if fx.s>7200 then fx.s/=2 fx.p/=2 fx.c/=2 end
fk.places[fw]=fx end local fx=os.date('%Y-%m-%d')local fy=fk.days[fx]or{p=0,c=0}
fy.p+=ft fy.c+=fu fk.days[fx]=fy for fz in fk.days do if fz<os.date('%Y-%m-%d',
os.time()-6*86400)then fk.days[fz]=nil end end end local function fq()if k.hold
or dq.broken.auto then return end k.skipped=type(k.skipped)=='table'and k.
skipped or{}dq.gmQueue=dq.gmQueue or{}for fr,fs in k.skipped do if not k.
bestPlace or os.time()-fs.at>7200 then k.skipped[fr]=nil dq.gmQueue[fr]=fs.mode
if k.bestPlace then fk.places[fr]=nil end end end local fr,fs=fk.places.world,k.
rateBy or'p'if not k.bestPlace or not fr or fr.s<600 then return end local ft=(e
:get('AutoGamemodes')or{}).Mode or{}for fu,fv in fk.places do local fw=ft[fu]or
''if fu~='world'and fl[fu]and not k.skipped[fu]and not dq.gmQueue[fu]and fw~=''
and fv.s>=300 and fv[fs]/fv.s<0.8*fr[fs]/fr.s then k.skipped[fu]={mode=fw,at=os.
time()}dq.gmQueue[fu]=''dq.say(fl[fu]..
' rapporte moins que le monde : saut\u{e9} 2 h')end end end local fr=
'SGHub-cmd-'..b.UserId..'.json'local function fs(ft)dq.pause(false)dq.on=ft==
'combat'dq.prog=ft=='prog'if ft=='stop'then dq.bpq=false dq.hunter=false end if
dq.prog then dq.firstTime()end dq.spot=nil dq.target=nil dq.pin=nil dq.progGoal=
dq.prog and dP()or nil dq.fresh=true local fu=dN[e:get('zone')]if ft=='combat'
and fu and next(fu.Spawners or{})==nil then local fv for fw,fx in dq.chain do if
dJ(fx.zone)then fv=fx.zone end end if fv then pcall(dr.Fire,dr,'zones/teleport',
fv)end end dq.say(ft=='stop'and'Farm coup\u{e9}'or ft=='prog'and
'Auto Progress allum\u{e9}'or'Combat allum\u{e9}')end local function ft()if not
isfile(fr)then return end local fu,fv=pcall(function()return ev:JSONDecode(
readfile(fr))end)pcall(delfile,fr)if fu and type(fv)=='table'and os.time()-(
tonumber(fv.at)or 0)<60 and(fv.mode=='combat'or fv.mode=='prog'or fv.mode==
'stop')then fs(fv.mode)end end function dq.order(fu,fv)if tostring(fu)==
tostring(b.UserId)then fs(fv)else pcall(writefile,'SGHub-cmd-'..fu..'.json',ev:
JSONEncode({mode=fv,at=os.time()}))end end task.spawn(function()local fu=0 while
s.Parent do task.wait(1)fu+=1 local fv,fw=pcall(function()fp(e:get())ft()end)if
not fv and fu%60==1 then l.event(3,'Mesures : '..tostring(fw))end if fu%10==5
then pcall(dq.siblings)end if fu%10==3 then pcall(fq)end if fu%30==0 then pcall(
function()writefile(fj,ev:JSONEncode(fk))end)end end end)local fu=cH[19]a8(fu,
'Profils','Un clic r\u{e8}gle tout. En dessous, ce qui te rapporte le plus.')
local function fv(fw,fx)for fy,fz in am do if fz.Stat==fw then k.drink[fz._id]=
fx or nil end end end local fw={{'power','Power','Farm et potions Power',
function()fv('Power',true)fv('Coins',false)k.eco=false eZ(false)end},{'coins',
'Coins','Meilleur monde, potions Coins',function()fv('Coins',true)fv('Power',
false)k.eco=false eZ(false)dq.prog=false dq.on=true dq.bpq=false table.clear(dq.
picked)local fw for fx,fy in dq.chain do if dJ(fy.zone)then fw=fy.zone end end
local fx=e:get('zone')if fw and fx~=fw and dN[fx]then dq.pin=nil pcall(dr.Fire,
dr,'zones/teleport',fw)end end},{'night','AFK nuit',
'Power, raids, \u{e9}conomie',function()fv('Power',true)fv('Coins',false)dq.
modes=true k.eco=true end}}local fx={}for fy,fz in fw do local fA=x(fu,(fy-1)*
161,62,156,'',function()dq.pause(false)fz[4]()if not dq.prog then dq.on=true end
if aa.merchant then aa.merchant.use=true end k.profile=fz[1]dq.say('Profil '..fz
[2])end)fA.Size=n(156,56)w(fA,14,8,130,22,fz[2],q,15).FontFace=l.bold w(fA,14,30
,138,18,fz[3],r,10)fx[fz[1] ]=fA end w(fu,0,132,260,26,
'Gain par heure, mesur\u{e9} sur ce compte',q,14)local fy=x(fu,350,130,128,'',
function()end)l.select(fy,function()return{{'Power','p'},{'Coins','c'}}end,
function(fz)k.rateBy=fz end)local fz={}for fA=1,6 do local fB=t(fu,0,166+(fA-1)*
39,478,35,'141A2C')az(fB,'2B3858',0.5)fz[fA]={card=fB,name=w(fB,14,6,230,23,'',q
,13),rate=a4(fB,236,6,228,23,'',o,13)}end local function fA()local fB,fC=k.
rateBy or'p',{}for fD,fE in fk.places do if fl[fD]and fE.s>=60 then table.
insert(fC,{id=fD,rate=fE[fB]*3600/fE.s,s=fE.s})end end table.sort(fC,function(fD
,fE)return fD.rate>fE.rate end)return fC end local fB=w(fu,0,408,290,30,'',r,11)
fB.TextWrapped=true local fC=false x(fu,300,408,178,'Appliquer cet ordre',
function()if fC then return end fC=true task.spawn(function()for fD=1,20 do
local fE,fF={},{}for fG,fH in fA()do fF[fH.id]=fG end local fG={}for fH,fI in
require(ad.AutoGamemodesConfig):GetOrdered((e:get('AutoGamemodes')or{}).Order)do
table.insert(fG,fI.Id)end local fH for fI=2,#fG do if fF[fG[fI] ]and(not fF[fG[
fI-1] ]or fF[fG[fI] ]<fF[fG[fI-1] ])then fH=fG[fI]break end end if not fH or not
s.Parent then break end pcall(dr.Fire,dr,'autoGamemodes/move',fH,-1)task.wait(
0.7)end fC=false end)end)local fD=cH[20]a8(fD,'Objectifs',
'Combien de temps il reste, \u{e0} ta vitesse actuelle.')local fE={}for fF=1,2
do local fG=t(fD,0,62+(fF-1)*56,478,50,'141A2C')az(fG,'2B3858',0.5)fE[fF]={title
=w(fG,14,5,300,22,'',q,14),info=w(fG,14,26,300,18,'',r,11),eta=a4(fG,300,13,164,
24,'',o,15)}end w(fD,0,178,478,22,'Objets de gacha manquants',q,14)local fF=a6(
fD,204,118)local fG={}local fH=t(fD,0,332,478,112,'141A2C')az(fH,'2B3858',0.5)w(
fH,14,6,300,20,'Power gagn\u{e9}, 7 derniers jours',r,11)local fI={}for fJ=1,7
do local fK=14+(fJ-1)*65 fI[fJ]={bar=t(fH,fK+10,80,40,2,o),value=w(fH,fK,24,60,
14,'',r,9),day=w(fH,fK,92,60,14,'',r,10)}fI[fJ].value.TextXAlignment=Enum.
TextXAlignment.Center fI[fJ].day.TextXAlignment=Enum.TextXAlignment.Center l.
bind(fI[fJ].bar,'BackgroundColor3',o)end local function fJ(fK)if fK~=fK or fK>=
8640000 then return'tr\u{e8}s long'end if fK>=86400 then return string.format(
'%d j %d h',fK//86400,fK//3600%24)end if fK>=3600 then return string.format(
'%d h %02d',fK//3600,fK//60%60)end return math.max(1,math.ceil(fK/60))..' min'
end local function fK(fL,fM)local fN,fO,fP=0,0,nil for fQ,fR in fL.Items do
local fS=fR.WeightOverride or(fR.Rarity or{}).Weight or 0 fN+=fS if fQ==fM then
fO=fS fP=(fR.Rarity or{})._id end end if fO<=0 or fN<=0 then return nil end
local fQ,fR=fO/fN,nil for fS,fT in fL.Pity or{}do if fT.GuaranteedRarity==fP
then fR=fT.Threshold end end return fR and(1-(1-fQ)^fR)/fQ or 1/fQ,fR,fP end
function dq.ease(fL)local fM,fN,fO=dQ[fL],(e:get('GachaOwned')or{})[fL]or{},math
.huge for fP in fM.Items do if not fN[fP]then fO=math.min(fO,(fK(fM,fP))or math.
huge)end end return fO end local function fL(fM)local fN,fO=fE[1],fM.Rankup.
Level if fO>=g.MAX_LEVEL then fN.title.Text='Rang maximum atteint'fN.info.Text=
''fN.eta.Text=''else local fP=g.GetRankupCost(fO)fN.title.Text='Rang '..(fO+1)fN
.info.Text=type(fP)=='number'and ac(math.min(fM.Power,fP))..' / '..ac(fP)..
' Power'or''fN.eta.Text=type(fP)~='number'and''or fM.Power>=fP and'Pr\u{ea}t'or(
eL.powerH or 0)>0 and fJ((fP-fM.Power)/eL.powerH*3600)or'Mesure...'end local fP,
fQ=fE[2],dP()if not fQ or not fQ.need then fP.title.Text=
'Toutes les missions sont finies'fP.info.Text=''fP.eta.Text=''else local fR=
tostring(fQ.line)..tostring(fQ.stage)..tostring(fQ.zone)if fm.key~=fR or fQ.have
<fm.from then fm={key=fR,from=fQ.have,at=os.clock()}end local fS=(fQ.have-fm.
from)/math.max(1,os.clock()-fm.at)fP.title.Text=tostring(fQ.name or'Mission')fP.
info.Text=((dN[fQ.zone]or{}).DisplayName or fQ.zone)..'   \u{b7}   '..ac(fQ.have
)..' / '..ac(fQ.need)..(fQ.of and'   \u{b7}   mission '..fQ.stage..' sur '..fQ.
of or'')fP.eta.Text=fS>0 and fJ((fQ.need-fQ.have)/fS)or'Mesure...'end local fR=(
fM.GachaStats or{}).TotalSpins or 0 local fS=(fR-fn.from)*3600/math.max(1,os.
clock()-fn.at)local fT={}for fU,fV in dQ do if dJ(fV.RequireZone)then for fW,fX
in fV.Items do if not((fM.GachaOwned or{})[fU]or{})[fW]then local fY,fZ,f_=fK(fV
,fW)if fY then table.insert(fT,{name=fX.Name or fW,from=fV.DisplayName,n=fY,cap=
fZ,rarity=f_,left=(fM.Inventory.Items[fV.Cost.SubType]or 0)//fV.Cost.Amount})end
end end end end table.sort(fT,function(fU,fV)return fU.n<fV.n end)for fU,fV in
fT do local fW=fG[fU]if not fW then local fX=t(fF,0,(fU-1)*42,467,38,'141A2C')fW
={card=fX,name=w(fX,14,2,260,19,'',q,12),info=w(fX,14,19,300,16,'',r,10),eta=a4(
fX,300,8,153,22,'',o,13)}fG[fU]=fW end fW.card.Visible=true fW.name.Text=fV.name
..'   \u{b7}   '..fV.from..'   \u{b7}   '..tostring(fV.rarity)fW.info.Text=
'environ '..ac(math.ceil(fV.n))..' tirages'..(fV.cap and', garanti \u{e0} '..ac(
fV.cap)or'')..'   \u{b7}   de quoi en faire '..ac(fV.left)fW.eta.Text=fS>30 and
'~ '..fJ(fV.n/fS*3600)or'auto \u{e9}teint'end for fU=#fT+1,#fG do fG[fU].card.
Visible=false end fF.CanvasSize=n(0,#fT*42)local fU=0 for fV=1,7 do fU=math.max(
fU,(fk.days[os.date('%Y-%m-%d',os.time()-(7-fV)*86400)]or{}).p or 0)end for fV,
fW in fI do local fX=os.time()-(7-fV)*86400 local fY=(fk.days[os.date('%Y-%m-%d'
,fX)]or{}).p or 0 local fZ=fU>0 and math.max(2,46*fY/fU)or 2 fW.bar.Size=n(40,fZ
)fW.bar.Position=n(14+(fV-1)*65+10,88-fZ)fW.value.Text=fY>0 and ac(fY)or''fW.day
.Text=os.date('%d/%m',fX)end end local fM=false local fN fN=x(e6,0,404,478,
'Mettre \u{e0} jour SGHub',function()if fM then return end fM=true fN.Text=
'T\u{e9}l\u{e9}chargement...'task.spawn(function()local fO,fP=pcall(function()if
cJ and isfile('Pulse.luau')then return readfile('Pulse.luau')end return game:
HttpGet(
[[https://raw.githubusercontent.com/SpeedyGodsHub/SGHub/main/SGHub.luau]])end)
local fQ=fO and type(fP)=='string'and#fP>50000 and loadstring(fP,'SGHub')if not
fQ then fM=false fN.Text='\u{c9}chec, r\u{e9}essaie plus tard'return end fN.Text
='Mise \u{e0} jour...'task.wait(6)fQ()end)end)function l.drawMore(fO)if a3==20
then fL(fO)return end for fP,fQ in fx do a5(fQ,k.profile==fP)end fy.Text=k.
rateBy=='c'and'Coins'or'Power'local fP=fA()for fQ,fR in fz do local fS=fP[fQ]fR.
card.Visible=fS~=nil if fS then fR.name.Text=fQ..'.  '..fl[fS.id]fR.rate.Text=
ac(fS.rate)..' / h   \u{b7}   '..fJ(fS.s)end end fB.Text=fC and
"Je change l'ordre..."or#fP==0 and'Mesure en cours, il faut 1 min par endroit.'
or"Change l'ordre des raids et donjons dans Modes de jeu."end function l.
drawExtra(fO)if a3==16 then e5()elseif a3==17 then e8.Text=eA~=''and eA or k.
hook and'Lien enregistr\u{e9}'or"Aucun lien : rien n'est envoy\u{e9}"for fP,fQ
in fa do l.flip(fQ,'',fP=='eco'and k.eco==true or fP~='eco'and k.hookFor[fP]==
true)end else local fP=os.clock()-eL.since fd.Text=eL.coinsH and ac(eL.coinsH)or
'Mesure...'fe.Text=eL.coinsH and'+'..ac(eL.coinsH/3600)..' / s'or''ff.Text=
string.format('+%s en %02d:%02d:%02d',ac(eL.coins),fP//3600,fP//60%60,fP%60)
local function fQ(fR,fS,fT,fU)fh[fR].title.Text=fS fh[fR].info.Text=fT fh[fR].ok
.Text=fU and'OK'or'\u{c0} faire'l.bind(fh[fR].ok,'TextColor3',fU and'6CE5AF'or
'FFC46B')end local fR for fS,fT in dq.chain do if dJ(fT.zone)then fR=fT.zone end
end fQ(1,'Meilleur monde : '..((dN[fR]or{}).DisplayName or tostring(fR)),
'Le dernier monde d\u{e9}bloqu\u{e9}, dans Farm > Combat',fO.zone==fR)local fS=(
(fO.LevelUp or{}).Points or{})local fT=0 for fU,fV in fS do fT+=fV end fQ(2,
'Points dans Coins : '..(fS.Coins or 0)..' / '..fT,
'\u{c0} faire dans le jeu, menu Stats. Regarde le prix de Reset avant.',fT>0 and
(fS.Coins or 0)>=fT*0.9)local fU=fO.Artifacts or{}fQ(3,'Artefact Coins',
'\u{c0} \u{e9}quiper dans le jeu, menu Artifacts',((fU.Equipped or{}).
CoinsArtifact)==true)local fV,fW=0,false for fX,fY in fg do fV+=fO.Inventory.
Items[fY._id]or 0 fW=fW or k.drink[fY._id]==true end dq.coinPots=fW fQ(4,
'Boire les potions Coins','Tu en as '..fV,fW)fh[4].ok.Text=''l.flip(fi,'',fW)end
end end if cJ then local ev=cH[13]a8(ev,'Archive',
'Toutes les donn\u{e9}es du jeu \u{2014} visible seulement par toi.')local ew=
a6(ev,96,348)j('UIListLayout',ew,{Padding=UDim.new(0,4),SortOrder=Enum.SortOrder
.LayoutOrder})ew.AutomaticCanvasSize=Enum.AutomaticSize.Y local ex=0 local 
function ey()for ez,eA in ew:GetChildren()do if eA:IsA('GuiObject')then eA:
Destroy()end end ex=0 end local function ez(eA)ex+=1 local eB=w(ew,0,0,478,28,eA
,o,15)eB.LayoutOrder=ex eB.FontFace=l.serif eB.Size=n(478,28)end local function 
eA(eB,eC,eD)ex+=1 local eE=t(ew,0,0,478,24,'141A2C')eE.LayoutOrder=ex eE.Size=n(
478,24)w(eE,10,0,300,24,eB,q,12)if eC then a4(eE,250,0,218,24,eC,eD or cA,12)end
return eE end local eB for eC,eD in d:GetDescendants()do if eD:IsA(
'ModuleScript')and eD.Name=='StringUtils'then local eE,eF=pcall(require,eD)if eE
then eB=eF break end end end local function eC(eD)if eB then local eE,eF=pcall(
function()return eB:abbreviate(eD)end)if eE then return eF end end return ac(eD)
end local eD={mode=1,room=nil}local eE={}for eF,eG in require(ad.Zones).
Directory do for eH,eI in eG.Spawners or{}do if eI.EnemyId then eE[tostring(eI.
EnemyId)]=eF end end end local eF={{'Ennemis',function()local eF={}for eG,eH in
require(ad.Enemies).Directory do local eI=eE[eG]or'autre'eF[eI]=eF[eI]or{}table.
insert(eF[eI],{id=eG,e=eH})end for eG,eH in eF do ez('Ennemis \u{b7} '..eG)table
.sort(eH,function(eI,eJ)return(eI.e.MaxHealth or 0)<(eJ.e.MaxHealth or 0)end)for
eI,eJ in eH do eA((eJ.e.DisplayName or eJ.id)..'  \u{b7}  '..tostring(eJ.e.
Difficulty or''),eC(eJ.e.MaxHealth or 0)..' PV')end end end},{'Champions',
function()for eF,eG in require(ad.Player.ChampionsGachaConfig).Zones do ez(
'Champions \u{b7} '..eF)for eH,eI in eG.Champions or{}do local eJ=eI.Drop if eJ
then eA((eJ.Name or eJ.Id)..'  \u{b7}  '..tostring(eI.Rarity and eI.Rarity.Name)
,'x'..tostring(eJ.Multiplier))end end end end},{'Raids',function()local eF=
require(ad:FindFirstChild('Dungeon',true))local eG={{n='Frooze',m=require(ad:
FindFirstChild('Raid',true)),kind='wave'},{n='No\u{eb}l',m=require(ad:
FindFirstChild('ChristmasRaid',true)),kind='wave'},{n='Shadow',m=require(ad.
Gamemodes.ShadowRaid),kind='wave'},{n='Easy',m=eF,phase=eF.PHASES[1],kind='room'
},{n='Medium',m=eF,phase=eF.PHASES[2],kind='room'},{n='Hard',m=eF,phase=eF.
PHASES[3],kind='room'}}local function eH()ey()local eI=eG[eD.mode]local eJ=eI.
kind=='wave'and eI.m.WAVE_COUNT or eI.m.ROOM_AMOUNT if not eD.room or eD.room>eJ
then eD.room=eJ end ex+=1 local eK=t(ew,0,0,478,32,'0E1322')eK.LayoutOrder=ex eK
.Size=n(478,32)eK.BackgroundTransparency=1 for eL,eM in eG do local eN=x(eK,(eL-
1)*80,0,77,eM.n,function()eD.mode=eL eD.room=nil eH()end)eN.TextSize=12 a5(eN,eL
==eD.mode)end ex+=1 local eL=t(ew,0,0,478,34,'141A2C')eL.LayoutOrder=ex eL.Size=
n(478,34)w(eL,12,0,160,34,(eI.kind=='wave'and'Vague'or'Room')..'  '..eD.room..
' / '..eJ,q,14)local function eM(eN)eD.room=math.clamp(eD.room+eN,1,eJ)eH()end
x(eL,250,3,34,'\u{2212}',function()eM(-1)end)x(eL,288,3,46,'-10',function()eM(-
10)end)x(eL,338,3,46,'+10',function()eM(10)end)x(eL,388,3,34,'+',function()eM(1)
end)x(eL,426,3,46,'Max',function()eD.room=eJ eH()end)ez((eI.kind=='wave'and
'Vague 'or'Room ')..eD.room.."  \u{b7}  DPS moyen de toute l'\u{e9}quipe")local
eN=eI.kind=='wave'or eI.m.IsBossRoom(eD.room)local eO=eI.kind=='wave'and eI.m.
ENEMIES_PER_WAVE or eN and eI.m.BOSS_ADDS or eI.m.ENEMIES_PER_ROOM local eP=eI.
kind=='wave'and eI.m.WAVE_DURATION or eI.m.GetRoomDuration(eD.room)for eQ=1,12
do ex+=1 local eR=t(ew,0,0,478,24,'141A2C')eR.LayoutOrder=ex eR.Size=n(478,24)w(
eR,10,0,66,24,eQ..' j',q,12)local eS,eT,eU=pcall(function()local eS=eI.kind==
'wave'and eI.m.GetWaveEnemyHealth(eD.room)or eI.m.GetRoomEnemyHealth(eI.phase,eD
.room)local eT=eI.m.GetPartyHealthMultiplier(eQ)return eS*eT,eS*eI.m.
GetBossHealthMultiplier(eD.room)*eT end)if eS then w(eR,52,0,130,24,'Mob  '..eC(
eT),r,12)w(eR,184,0,136,24,eN and'Boss  '..eC(eU)or'Pas de boss',r,12)a4(eR,318,
0,150,24,'DPS  '..eC((eT*eO+(eN and eU or 0))/eP),o,12)else a4(eR,80,0,388,24,
'\u{2014}',r,12)end end end eH()end},{'Update 1',function()local function eF(eG)
return string.format('+%g %%',eG*100)end ez('Classes')local eG,eH={},0 for eI,eJ
in require(ad.GachaConfig.ClassGacha).Items do local eK=eJ.WeightOverride or eJ.
Rarity.Weight eH+=eK table.insert(eG,{c=eJ,w=eK})end table.sort(eG,function(eI,
eJ)return eI.c.Rarity.Order<eJ.c.Rarity.Order end)for eI,eJ in eG do eA(eJ.c.
Name..'  \u{b7}  '..eJ.c.Rarity.Name..'  \u{b7}  '..string.format('%.3g %%',eJ.w
/eH*100),'x'..eJ.c.Multipliers[1].Amount..' '..eJ.c.Multipliers[1].Type)end ez(
'Prestige')local eI=require(ad.Player.LevelConfig)for eJ=0,eI.MAX_PRESTIGE do
eA('Prestige '..eJ..'  \u{b7}  niveau max '..eI.GetMaxLevel(eJ),eI.
GetPointsPerLevel(eJ)..' pts / niveau')end ez('Rang de chasseur')local eJ=
require(ad.HunterRankConfig)for eK,eL in eJ.Ranks do eA('Rang '..eL.Letter..
'  \u{b7}  d\u{e8}s le niveau '..eL.FromLevel,eF(eL.FromLevel*eJ.POWER_PER_LEVEL
)..' Power')end eA('Niveau max  \u{b7}  '..eJ.MAX_LEVEL,eF(eJ.MAX_LEVEL*eJ.
POWER_PER_LEVEL)..' Power')ez('Ombres')local eK=require(ad.ShadowsConfig)eG={}
for eL,eM in eK.Shadows do table.insert(eG,eM)end table.sort(eG,function(eL,eM)
return eL.Power<eM.Power end)for eL,eM in eG do eA(eM.FullName,'x'..string.
format('%.4g',eM.Power))end ez(
'Notes des ombres  \u{b7}  bonus de d\u{e9}g\u{e2}ts')for eL,eM in eK.CLASSES do
eA('Note '..eM.Letter,eF(eM.Damage))end end},{'Titres',function()ez('Titres')for
eF,eG in(require(ad.Titles).Directory or{})do eA(type(eG)=='table'and(eG.
DisplayName or eF)or tostring(eG),tostring(eF),p)end end},{'Notations',function(
)ez('Notations  \u{b7}  du plus petit au plus grand')local eF={'mille','million'
,'milliard','billion','billiard','trillion','trilliard','quadrillion',
'quadrilliard','quintillion','quintilliard'}for eG=1,102 do local eH=eC(10^(3*eG
)):match('^[%d%.,]+%s*(%a%w*)$')if not eH then break end local eI=ab[eG+1]eA(eH
..(eF[eG]and'  \u{b7}  '..eF[eG]or'')..(eI and eI~=eH and'  \u{b7}  '..eI..
' dans SGHub'or''),'1 et '..(3*eG)..' z\u{e9}ros')end end}}local eG={}for eH,eI
in eF do eG[eH]=x(ev,(eH-1)*80,56,77,eI[1],function()for eJ,eK in eG do a5(eK,eJ
==eH)end ey()eI[2]()ew.CanvasPosition=Vector2.zero end)eG[eH].TextSize=12 end
a5(eG[1],true)eF[1][2]()end local function ev(ew)if a3==8 then for ex,ey in di
do ey.here.Visible=ew.zone==ey.key if ey.g then local ez,eA=0,0 for eB in ey.g.
Items do eA+=1 if((ew.GachaOwned or{})[ey.id]or{})[eB]then ez+=1 end end ey.
owned.Text=ez..' / '..eA ey.tile.Text=ey.g.DisplayName..'    \u{b7}    '..ez..
' / '..eA..' obtenus    \u{203a}'local eB=ey.g.Cost local eC=ew.Inventory.Items[
eB.SubType]or 0 local eD=require(ad.Items).Directory[eB.SubType]ey.status.Text=
ac(eC)..' '..(eD and eD.DisplayName or eB.SubType)..'   \u{b7}   '..eB.Amount..
' par tirage'else ey.status.Text='Voir les syst\u{e8}mes de la zone'end end
elseif a3>=19 then l.drawMore(ew)elseif a3>=16 then l.drawExtra(ew)elseif a3==7
then dq.draw(ew)elseif a3==9 then l.drawGames(ew)elseif a3==11 then l.drawAuto(
ew)elseif a3==12 then l.drawSummon(ew)elseif a3==14 then l.drawMerchant(ew)
elseif a3==15 then l.drawProg(ew)end end local ew={}local function ex()cP:
ClearAllChildren()local ey=cM.Text:lower()local ez=0 local function eA(eB,eC)if
ez>=7 or not eB:lower():find(ey,1,true)then return end x(cP,8,7+ez*34,344,eB,
function()cM.Text=''cP.Visible=false eC()end)ez+=1 end if ey~=''then for eB,eC
in cG do eA(eC,function()bi(eB)end)end for eB,eC in di do eA(eC.c.DisplayName..(
eC.g and'  \u{b7}  '..eC.g.DisplayName or''),function()bi(8)dh.CanvasPosition=
Vector2.new(0,(eB-1)*141)end)end eA('Apparence et th\u{e8}mes',function()bi(6)l.
switch(true)end)eA('R\u{e9}glages  \u{b7}  Mode anonyme et raccourci',function()
bi(6)end)end if ez==0 and ey~=''then w(cP,12,4,330,35,'Aucun r\u{e9}sultat',r,14
)ez=1 end cP.Size=n(360,13+ez*34)cP.Visible=ez>0 end cM:
GetPropertyChangedSignal('Text'):Connect(ex)local ey=-3 function l.tick(ez,eA)if
not cD.Visible then return end cV.Text=k.anon and'Joueur priv\u{e9}'or'@'..b.
Name cU.Image=k.anon and''or aM if ez-ey>=0.8 then ey=ez local eB=e:get()cX.Text
=tostring(eB.zone)cY.Text=string.format('%02d:%02d:%02d',eA//3600,eA//60%60,eA%
60)cW.Text=bQ.Text..' Power'ev(eB)end end local ez=l.onPage l.onPage=function()
ey=-3 cM.Text=''ez()cV.Text=k.anon and'Joueur priv\u{e9}'or'@'..b.Name cU.Image=
k.anon and''or aM end local function eA(eB)if eB:IsA('TextButton')and not eB:
IsDescendantOf(da)and not eB:IsDescendantOf(cE)and not eB:IsDescendantOf(cP)then
eB.Activated:Connect(function()if eB.Text~=''then c2(2,eB.Text:sub(1,40))end end
)end end for eB,eC in s:GetDescendants()do eA(eC)end _(s.DescendantAdded,eA)c2(3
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