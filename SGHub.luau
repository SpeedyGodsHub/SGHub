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
end local ab={'','K','M','B','T','Qa','Qi','Sx','Sp','Oc','No','Dc','UD','DD',
'TD','QdD','QnD','SxD','SpD','OcD','NvD','VgN','UvG','DVg','TVg','qtV','QnV',
'SeV','SPG','OVG','NVG','TGN'}local function ac(ad)local ae=1 while ad>=1000 and
ae<#ab do ad/=1000 ae+=1 end if ad>=1000 then return string.format('%.2fe%d',ad/
10^math.floor(math.log10(ad)),33+math.floor(math.log10(ad)))end return(ae==1 and
tostring(math.floor(ad))or string.format('%.2f',ad)..ab[ae])end local ad=d.
Shared.Configs local function ae()local af=e:get()local ag,ah={},{}local 
function ai(aj,ak,al,am,an)table.insert(ag,{group=aj,name=ak,info=al,ratio=am,
category=an or ak})end local function aj(ak,al)local am,an=pcall(al)if not am
then table.insert(ah,ak..' '..tostring(an))ai(3,ak,'Donn\u{e9}es indisponibles')
end end local function ak(al,am)local an=table.clone(al[am]or{})al[am]=an return
an end local function al(am,an,ao,ap,aq,ar)local as=require(A[am])local function 
at(au)local av=1 local function aw(ax)if not aq or ax.id==aq then av+=(ax.mult
and ax.mult.Power or 0)end end as(au,aw,aw)return av end local au=table.clone(af
)ap(au)local av=at(au)/at(af)if av>1.000001 then ai(1,an,ao,av,ar or am)end
return av end local function am(an,ao)table.sort(ao)if#ao==0 then ai(2,an,
'Collection compl\u{e8}te')end for ap,aq in ao do ai(2,an,aq)end end for an,ao
in A:GetChildren()do if ao:IsA('ModuleScript')then aj(ao.Name,function()local 
function ap(aq)local ar=aq.mult and aq.mult.Power if ar and ar>0 then ai(3,ao.
Name..'  \u{b7}  \u{d7}'..(ar<999 and string.format('%.2f',1+ar)or ac(1+ar)),
tostring(aq.sourceName or aq.id or ao.Name),nil,ao.Name)end end require(ao)(af,
ap,ap)end)end end aj('Succ\u{e8}s',function()for an,ao in G do if not(af.
Achievements or{})[ao.id]then local ap=I.Directory[ao.id]local aq,ar=pcall(I.
GetStatValue,I,ap,af)local as=aq and type(ar)=='number'and type(ap.Target)==
'number'and('  \u{b7}  '..ac(ar)..' / '..ac(ap.Target))or''local at=string.
lower(ao.id..' '..(ap.Category or'')..' '..(ap.Statistic or''))local au=at:find(
'raid')and'Succ\u{e8}s de raid'or at:find('dungeon')and'Succ\u{e8}s de donjon'or
'Autres succ\u{e8}s'al('Achievements',ao.title,'Succ\u{e8}s +'..ao.value..' %'..
as,function(av)ak(av,'Achievements')[ao.id]=os.time()end,nil,au)end end end)aj(
'Champions',function()local an=require(ad.Player.ChampionsConfig)local ao=af.
Inventory.Champions or{}local ap=af.Equipped.Champions or{}local aq,ar={},{}
local as,at=nil,-1 for au,av in ao do aq[av.Id]=true if ap[au]then local aw=
table.clone(af)ak(ak(aw,'Equipped'),'Champions')[au]=nil local ax=E(B,aw)if ax>
at then at,as=ax,au end if(av.Level or 1)<an.MAX_LEVEL then al('Champions',D[av.
Id].Name..' \u{2192} niv. '..an.MAX_LEVEL,'\u{c9}quip\u{e9} \u{b7} niveau '..(av
.Level or 1),function(ay)ak(ak(ak(ay,'Inventory'),'Champions'),au).Level=an.
MAX_LEVEL end)end end end local function au(av,aw,ax)local ay=ak(ak(av,
'Equipped'),'Champions')if as then ay[as]=nil end if not ax then ax='PulseAudit'
ak(ak(av,'Inventory'),'Champions')[ax]={Id=aw,Level=an.MAX_LEVEL,Exp=0}end ay[ax
]=true end local av={}for aw,ax in ao do if not ap[aw]and not av[ax.Id..':'..
tostring(ax.Level)]then av[ax.Id..':'..tostring(ax.Level)]=true al('Champions',
'\u{c9}quiper '..D[ax.Id].Name,'D\u{e9}j\u{e0} poss\u{e9}d\u{e9} \u{b7} niv. '..
(ax.Level or 1),function(ay)au(ay,ax.Id,aw)end)end end for aw,ax in D do if not
aq[aw]then local ay=''for az,aA in require(ad.Champions).Zones do if aA[aw]then
ay=az break end end table.insert(ar,ax.Name..' \u{b7} '..ay)al('Champions',ax.
Name..' \u{b7} niv. '..an.MAX_LEVEL,ay..' \u{b7} '..(as and
'remplace le plus faible'or'\u{e0} \u{e9}quiper'),function(az)au(az,aw)end)end
end am('Persos hors inventaire',ar)end)local an={CurseGacha='Curse',
ChristmasGacha='SantasCrew',LineageGacha='Lineage',DoujutsuGacha='Doujutsu'}for
ao,ap in require(ad.GachaConfig).Directory do aj(ao,function()local aq=(af.
GachaOwned or{})[ao]or{}local ar={}for as,at in ap.Items do if not aq[as]then
table.insert(ar,at.Name..' \u{b7} '..tostring(ap.RequireZone or''))end if an[ao]
then local au=(((af.GachaUpgrades or{})[ao]or{})[as]or{}).Level or 1 local av=ap
.Progression and#ap.Progression.Requirements+1 or 1 local function aw(ax)al(
'Gacha',at.Name..' \u{b7} niv. '..ax,ap.DisplayName..' \u{b7} '..(not aq[as]and
'\u{e0} obtenir'or ax>au and'\u{e0} am\u{e9}liorer'or'\u{e0} \u{e9}quiper'),
function(ay)ak(ay,'Equipped')[an[ao] ]=as ak(ak(ay,'GachaOwned'),ao)[as]=true
ak(ak(ay,'GachaUpgrades'),ao)[as]={Level=ax,Progress=0}end,'Gacha/'..ao)end if
aq[as]and af.Equipped[an[ao] ]~=as then aw(au)end if not aq[as]or au<av then aw(
av)end elseif ao=='SwordGacha'and af.Swords then local au=0 for av,aw in af.
Swords.List or{}do if aw.Id==as then au=math.max(au,aw.Stars or 0)end end for av
,aw in{'Right','Left'}do if aw=='Right'or af.Swords.Left then al('Swords',at.
Name..' \u{b7} '..au..' \u{2605}','\u{c9}p\u{e9}e \u{b7} '..(aw=='Right'and
'droite'or'gauche'),function(ax)local ay=ak(ax,'Swords')ak(ay,'List').PulseAudit
={Id=as,Stars=au}ay[aw]='PulseAudit'ak(ax,'Equipped')[aw=='Right'and'Sword'or
'SwordLeft']=as end)end end end end am('Gacha \u{b7} '..ap.DisplayName,ar)end)
end aj('Progression',function()local ao=require(ad.Player.UpgradesConfig).
Upgrades.Power local ap=af.Upgrades.Power or 0 if ap<#ao.Costs then al(
'Upgrades','Power \u{b7} niv. '..(ap+1),'Donjon \u{b7} co\u{fb}t '..ac(ao.Costs[
ap+1]),function(aq)ak(aq,'Upgrades').Power=ap+1 end)end if af.Rankup.Level<g.
MAX_LEVEL then al('Rankup','Rang '..(af.Rankup.Level+1),
'Apr\u{e8}s le prochain rebirth',function(aq)ak(aq,'Rankup').Level+=1 end)end
for aq,ar in require(ad.ProgressionsConfig).List do local as=af.Progressions.
Levels[aq]or 0 if as<ar.MaxLevel then al('Progressions',ar.DisplayName,'Niv. '..
as..' \u{2192} '..(as+1),function(at)ak(ak(at,'Progressions'),'Levels')[aq]=as+1
end)end end end)aj('Missions secr\u{e8}tes',function()for ao,ap in require(ad.
Quests).Directory do if ap.SecretPowerPercent and not af.Missions.Finished[ao..
'_1']then al('SecretMissions','Secret \u{b7} '..ap.ZoneRestriction,'Mission +'..
ap.SecretPowerPercent..' %',function(aq)ak(ak(aq,'Missions'),'Finished')[ao..
'_1']=os.time()end)end end end)aj('Niveau',function()local ao=require(ad.Player.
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
[[iVBORw0KGgoAAAANSUhEUgAAAgAAAACACAQAAADXXhmAAAAACXBIWXMAAAAAAAAAAQCEeRdzAAAQAElEQVR4nO19C3Ac533f7w4ASYAPLEnwTuLrlqIk2rIkLm3H48SyeYzSNE3tMdiknbZJKqpJR5lxZ0S2TT0dpwE4no7b6biA0jTtTNMh1NRNNbULyHbqxrWLgyJFctyIR49sMnoQe3yDLyz4AAEQwGX+37ffft/u3d7t3gsPfr+dAw7A7t7e4v7/7//8/RPQ0NDQ0NDQ0NDQ0NDQ0NDQ0NDQ0NDQ0NDQ0NDQ0NDQ0NDQ0NDQ0NBYuWhb2ks312FhZuXePQ2NFY7k0l6/9YjREaocEiv83mpoaNSO0f0nnjR9Foq1Tt/P2u+nhsYKQ9/28UN928VFHzWL/8IKtRc0NDRWHcy24SfHP5XdQG/MSPY+tOreoIaGRmVkN4x/avgpvzOgoaHxAKFvx/jP9u14gN6whoaGCrNt+KnxZ7gzoKGh8QAiu2H809oZ0M6AdgYeYPTtHH+2b+cDfAM0NB5smG3DT49/Orvxwb4LGhqrCEbSjJXhz24c/8zw0zozoDMDOjOwKpBdP/lzfY8Ysd5L367xn/M7AwayyKIv0ZcYTYwmhhPxzqehobFkMJInnhg/1Ls5zgVY7eP7h9N9iYHEaOJkokhbUtnaRpNaBWgVoFVAJbSg4cZs7+0ZvBJlz2zXgOXMPv8j+37ImdiWSRiwQA/v6hMlX13kFw8tOA14DxoaqxMtUABGcvhpc+PzJ3N3oux9NN335ODZl8YdReD5dzNc4IMPgSKKQwvPzzfnfWlorHy0qOW2d9PAgfyNY6fthUp78XU9kzy6z07jlOlEFHjxjFqbxXNCEUUsonhsdrDiq2poPLhoWc+9gRd3H31s8PTxS6V/s5DFwQSF8DwR7oSFWbyD+6ECr373b6r4L2IBCwem88UH91+soRGOlpJuHGkfeNLZMJTHXRL6PBN4JvTBtZw/UngCNs5VFfgEkspX8Y5c4cc85u25A/d0JEBHAnQkoKUKgIfq9ie4kHur+0ZYuInTWPR2lMKfVEx5LtiPIYV3cLuCuCe9h6oAaPWfZ9sc7mN+cPpYSGBRQ+NBRqLxAu/F6P1BO/WVduFRnMFln/iroqyKexeexBz+EotlxF39SR7JxX8B9zHHtllSAofu5h4wN8BcY+42zfxP8mWcrgcB2S0wcTNn44FCtgeZgyYy2QzMbAbbDuzNzzRJAagx+ipJOdW052jDE1iPU5hmv02WbH51sA2P4SIu+0Rf/a7+hkDiT2v/LGbYNos5e3bPLFY1rC5jt5XpNi3TyJgZ08TDdDfs1w/8vHMPqx5Gwkq5H333gQ1A/28c/y9YxTASVtow92eUd70ewDWnkLedgrPuyAub1zgVF7726FdXNSn3SbxVNiknvXf+M11QEaexAR/HJN5FEUm0KZtfqOnrHM7AxGP4ANOKmggqDq4s6Nxc/Ns8VTCPhNnWlzwu3Y5VAGujYTKBzxhM6LGt7H/tmdHfPfCPsOpgJK3t9NE3Muz9Z5BBOcbIq1hVMJLWDiOz36R3bGQsE7uxFkVctm37nPOj/m9N2fmCU8hPu7Wyn8Xfqiz+kRTAEWQSvapJH7a2v432kqSc6ttL/5wuahGz+CF2IIsPcA3t3kaqgBRCcHWfxD08ifs4zxRGqRIQ4k9nXoP1sJFwHQE6VwKJo+0vzTkr3KQ9yA07emQQsWrS+o3hs4e/ghUOs93cZWYyGdM0+Ud/FyJ0j4ytcAVgdrB3bZrMpjMz2IV2LOCibduF/A9GXikUSPTtuZAzpDFR7RUqKoBevJjIli+1KZ+Ua68Qoxd7FkV+nj2uw8GHsQ/vYh4dbBMqoHR1T+IyDHwC1zBZ4gjswQ1Ms9eg6H8XNuEKFnGfnc1VDQb6kscWV7ZJWxt6v9z3zvFvYUXBXEsRDC7w7KO/oyYK+6oCsLxgrTMy5m56w967TuA+zpFBP/L/nAIT+It21NK2VK6qAgyNAfTiBDXTyDVcpuDiJOX8gT0Cif8CW5tJAdCZ29GNpzCNS2j3VEA5G4B/b0ManbgQOLeBe+DlPnzVn8E93MVttt3FXdxj2YCFzcu2MFgxaU0ya0NM2lpx+/AzIz/CMoa1nt6169BkDBMNIYA90JVf9vEPq+fzf9vaw10ZpAHcQ4EZ8rZTOGU7hfxlp8Zla3QAPYd+rSYLYCBxVIp3+eh8lKSc/6uan59nOXqhABZxBrvwM7iCaXSgDe1l4gDiWQLTmMGGgG1xHx1Y4/n/YEpA7K+gNzG0THIB2W57znY/nCe/Zn0ymklbMzYOf3PPT9nXsGxgtst1bPK7xgH0NOFV7iw38c9ugojb7Dh2NM/sk+deOPpPcn+GwuAPURizUai+akdGGlUzQGUVwHCiF4rQqQa5ELoezONO1aScX4i5+c/z8/eZCiDN1sZEdx2mYWMv1jPTnSuAoOpRFVCpRcJBycIiu2LV4hAbnsMQlgbZza4Hzw16E0b+O4c+S7rdWmf9/RZcQWb0fx34Wef+EkcwuEOTgTnynw9/kf/FSBiH4gSjV5IDkN3qxW24G0ftqQ4K+evWs8aX+D7W9tzIoV9vxssb6ZF8tX3K3PgBEn9hbpMoca+cm+VCMLfgaVzEB1ismJRTFYean6cMPakArgDWYC062XYT8/gQZjBZVuCF0IuvnZgJ1P5LFSAKgcnN4NtS/etNHrbDpuAFWH9j+CuHvkj/ptZcmvnMiy8c/72WRzDcsGUwgsFXP4K1uUniD+faEiTlMvtF3IbetUjKFZz3+79PMXrYuVtAdt/oGU89pZ33mnM9VmokfhCwF0eF+JPgk1cuIvRCDdBf7+Ik9uGv4wNcrSD0qvivxRN4G0Um/LOuZbGABFMA69CJLqYC2nAVW/Ah3MQsE+XSAmEp8HPszKpoc5En50I4GXzjagAo5tAsZLexD7wU+Aghu+w/P/He83/A/L7WYKpZL2MkrYdZBMP14SNEMKSh27T3L5VMk5NyGe9dU1LuCsXoWVKO+fEiKafCSOFe7i7/jZkaer1JF5iauhpTARg4IVbcdjcktwZrQuLzF3AHT2AfzmKmQmGOLNH9ABuRxU285gk1BfrasBbr2NaJdViLDsziKgv0TSkfWFE/4Bd4V6w9Q59HF4SFwa0M7mq4VkCh2PAVbo9r0nfVcp4j/2HsTKYbLUL1j0NUmO3mTgrRuyHLiEk5FQVPOI1Us95vo10AkyflWErOfdc8KVewbTcpR1tYUk7B/jQ8hgwz1ZxqBSOJnuoqMKAAjpCTQuJJok7Cv9bd1pSNz5NQb8dP4zouM2egNBYgTXken7+GW1jrrtMksAlFzaxxX4de4yaATdiNG7jnE3VV5FXRl71/JPhe/R/mXEvAVQFD9VVcUQEG/9dn0IlGYM3AcP4P0CLUviKypBzPR7OcNHbWO1fa9j70+5umAORr1IrsXvMR712b2I4kS8oVHDuXG6GcXMG+EDkppyLlKBaQVIaNhNWDZHXVElAAnxfrPzf+17rrMm1rAvF5IeJ3MY5d2I1LmPLlAfw+vGjPsTGruBPkbAg3gysY/jd+xB3cxRZswjU3WuAZ8r5NrO7c/J93XYx7uMdUAFkDdDRtiO8A9P2d7LMk9My4awqMnuxvoVWI/UEb/oLxDKsyfKjhbWMTzXcB7DoF6+hnB76Fe24W/juOfarg2LUn5VSYKaGMzQ4Y9SuqskhHuQM+BWBSzx4X3SQTSArOdTHvnBTAGtcCCKbnEriOGWSwiMuYK0kTCp+dEnRkwFN6Tob2RBGwUAn8FYTBv4AJdKAHd3DTtRhUgQ8+hAK4zxTAtGsDiIQjVx4x0f9VNH8GQcu4jeOnAXu/gA835VKK9nXx1GyeC1CnYHU/ar9x4NPVimlrgZkW18befVMsADMFJ4xcL1QBeGJJKzGZ5OvQhfXocr1zbp6XS8ot4iK2YB9u4boXvJPlwrz0t+hTB+K2CneCKwBxRuHRL2AWU9iAFK7grhfXL/+g4+4yFaA0AbkxAKa1awgBNu/D2XrcrMFYbdbqfENei9mM16BiGnvsnfpOYqXsK80Qf/pc2afdZ2ks2jcac1Krk9zTborLkKv6iHOu+jE+BeBy6AoXgCsAYQOQAhAWQLDWnz9u4x5SeIz5+eJMIjknjXQRl+d1gNISCHbzu2QezIS/jUvowRZcwJynAkqVACmQOy4HwKwn/qQAXKdhLOY/M2uw4qLVgtjrjNmOLS1YmxuhZKdh56iIxoZNxTT5q40QXKNJ4TlSerkx/sxK4UZlorwq1ZOm1w5msjvJ74Q9+DYKr74VUwH0yQgA98wpQUdbp08ByMKboF9YxBV0Ig0DE5j1BexEVx73yWVsXoSSVFWyDjNM/Hk0n8fz53EDa7AdDgs3cjdAOgRCJXAngMcB+JFi/WfXYj/I638NIUCzbH9ho6/FqsUCuAM7Rzl1Enj63pyMfzr//5tyXjLP3TvQHaFhR8DaQIKuCHyPeydI4H/IVJ+d81yraPApALfjT1gAIj4vMgEdrpGuruyqOc+/38VZGNiBKVxVynBEAdCsIOhgoTnuHPgjBkAH5txo/qy7iYTeJWzFLpzDHfecXLUE8wBS0cgKAIa4CqBVJTqtgRJ3jop0K64lUhrwVkDgG2Q0V4YVoZmmRqQL4sypfOhrmOvNvS7DAwn9HmaP3XIF/k1X4ClfVgcUBcASgNIolypAbnz95xAC6Cu1db9P4DpSyOAKJl0R5AY9j8+L9BwlDtsUFUCgfSfdbD735CmaT8eRWC9iCgVksBFnMedLBMpKgEWfi6EqqthoXoJqSRD7w1zT2txAF8B+fegbrD7ezk0uxR0zvHW6sbDWYpOI/GdTTshrWJtOkj3tuAL/p67qa/CdaC+z/suwnOzSl0VAUtRksa0wxEWqjrbb6MR2dOI87nkePV/TSaxpfSao4q92C3IzfgbTmHZVxn2vf/AdrMejmMSFgHDLn9Tqg0A7UCysKgsgfKUJQ3eq+ddidSJ0zOvQK60qXQ5B+lRzSnToc+UVAocpZiODzsNbRpqs+spVYcsEnYzOy6Sf9OlFUy8XTLXunj+7i2vMZL+OC0x8RY6eVnTuACQDQivqBciT53tSOm/aO4KriyTm8Ta242nYrPZAzTjQ0TxISS1FC0pwMYGigXjNwE2JTy8ZwlaaCmiWArjvjEdyAJa0mSe7AZ01uE1VOBqpmsr6CObzwnRP5UQ+IAAzhZvNFn+fAjDpS7Cp198JKKL5IkIvKu5FAE4Kv3h2BxewE4/DxoQvOEeReS7+/mIhnjCULgAV9Ey78fyiW6PIlcAEJrEXu3GWCL+UyATZD9xV4Y7HAnbgMq8ndJZNEGxJEFucrEYpgFlWTEN0VfYpO1BMU0HJnqpDARhJc0NeZKNqQ7o+FWSupZpJRu4h6ggTrKyo4NiDvy7uQDY0zpAJtQ2qskqwmAF2Hnshfy6GAsiIyD5P8vnbfzmkeMp4PjfNRZmOagGI7SfYgD3oxru46wXnKPGhRhwEaZjMGPAcAM/mk8tAWrAczQAAEABJREFUN4wUEmcQ4C7JeWzAfjisrlrtN6T01RlXASziMxiLnwBgWE0WwK1Xz6BVQdAZysIrAl8hm36wgpKJs/6abeZOtzGHyDVM7Mr9+0P/FPUghbncVMwsvBuyc0lZKWRXoODl0Ene65+/VnInwrMAqeoVgkYba0di75hVrFJPBqMMc65Zv2BEoJQp34gp6T2SMFgFn1QBQjz5Si7bbfxCr9btF3EDN9iYj8t4z9tTqhtV8agWhmjp4TmAoleixDsHuBIAxpHGx3ERd1zDn1cDXmYdB3RtwNfh8gGbMfVAE2vUWoWrg191xmummYiqAKZ5Bp4y8Uzg42ThK93jq1XakUjO3CUWO4Of5Xoj+AerhACtLpeUlcfoOZvPddb6aw+9iQIL2VUxOo0EUmMhKUwrXVrIK5qwCF470jwu2LZt518b+UNiDOPdCdm9o78UxX7xBwH9FBtcDdxSGltlPp+b8jyaT965LLZVH+Io2i7hCjL4JM7ggs/VUBOAYm/VylCpQwR5CO9MeAjzmEYbZnCJ3YiLzE6gI0ngiy4hKHcZEjUpgJVvAaSM4rH/WevR2XDhvJF7yyu7qS8LH36P5/MBD9hc89yvumx5JnZULaGuN4KQDldA4183P4NtjI+3YBecs4M5l4/XbfGNCsaFMBG1DGm4v/e30UbEuNSdkBsdYerWvli2kCii/eJPA3KoJb5+Dx0lxTYkoMFae1nkK8/Hxfo9rMcj2I4f4xZ24ZZL26VShpTWDHIznpv/XPx5YbKwAXh34iQ68WHcwlWmnOj1FhgxuDxvLbmAlW8B4MhXTp0e/HaNB4e+/9zXDr3YmCusoGRK7AhzZ38Mlv+pOhWAEeqdW+vMX+r/B2NvVuDjDQ8DMmbjse8NvcZ2SSE8OJvO/8D/C/OZod97+av5i1HakQ5GrGIMugD+OT1SBfhXZ79w8hyABK8V8JN5cNWRxDTySOETuAQbJtZgoiQJqLoBkjqUMxQI7qAuVphEV7/Wi1SQxu9GijEGFzHvtRUpPQnxRoRaa9GyTv0ocD5wbpo/Ffuwtr7/6mSHaiMETTUqpej6xy65tYnEMxEsgIn6FHL8tKcfVqh3TpmLsf9dvRjJJTpldCGsiZpGtczhHLbb02AKwEiF8xaWliFZqZGTufOIhogVhkEXoFQF+CPsIgmoEm3xfYNH+/sBBRsgnfMqrmEPtmMcBh5nST6/ChA5Ba+El/2dlyXx7gTenShKk8WVFlkJ8RpF/GVokZ05XhagiUQVNWHwX2Om/w/jH2psHng1/4l8bDO9UidEtZSitckwrd0ex2/GL7rOnytXF25llAjwwXguWb0pvJQT5jE+hAUvjacga3DeQ+9dU6nuXVbDWKAw4ClyEq44xWJeXNv+CmJaphMhAsOPPDpaDKTUBQiKb5BZVxV6Xscnau7KHymOJnEmn5x+O8fmAZH3/i52YS9uBawMWdUnzswdgCBFiWD95+qHqxiRBkziCVzDKV/nYTwstwjAVTxW26GGeeKPDv1NJ+5otBgZ+myPS/kphpZ4/mTVToDwV5mo7z9Sbw7fSOUURaXi4DbunmQl7yGn/CTex0ku8IOvs8q9Qlk7QYq9SgxSpQzJSGJbdKvGiljFGOYClDoAfI1Vy4ToWMrLB8U/GaIA5r38PFcbfA8iAn0EnbitXIU/lShahv2ViXwT/EQiBUgcAmLlfwqXcUr2KVQlSA3ewqZXATjvjfy3I31RuXXGJl78VK2vZD174kuHf6dxScCpZO9Pcy4896MfjxBN/Rino1sZsWyyqXydsyCtdCilZhqbi6ddVqgJxuB/pv9PXAZA9XNcFkYC28TEIjMdJtLZjVjnvwPWVlb9EhXpUPulvAJwJwCp0wCEb+1XAqJPgNJy/DsXUTV5WC6AyBUAH9dFnr18jUVcwWbsxKzb5FMq/pI1oNx8Akk6LsjM+TFf91f+xC0D6m66BWA8Zp6OQa11tS6npKORnRADI3VcibI2E29d2F6lTkuswqT6qwhTYQb3qfzQV21GCOacqzx7txysrYz6NtAVWAL69PlfPx2H59hI5QIhxDh1AOVcAFkgJBp4iNVXjQOUZg6kAiCxp486zyCQKhBHcfGdY51+23GdGfHBzQ81RiBIQtVrhFcRqEYqlqULkI3j00/Uc0U18AG2gK2X8dY1xQWol2bLbMfWsHs28vbI23WcWo38p+0w0pIUZolAXLmiVByrxkqN1JAFCPfiE1iPWVYSxKvxOAuQiP6HjwkTIUBSALTWy+CcWNflfrcwjS3owkVfQZGE7PXbiJ1s+Cd/7dKPkBpH8J7nGpegahyiMw3ezU2P1nNF8dkAWtELWOEdla6/cSygevkATXIAm9IKZKZxW9gN5rbcRNQypEy83sSIVKOeAjioZu1Vw1qIGSUrpEvA7QCV2Cs4M1AtK+KEXcTZ4+f+CR6zyKYMPIwkbpWoAJFHoMqDKbTjvqdCKL0oKgv9Dco+NoAVHgSkD2MdCsDrP18GnRDyo1mp1rJ0/Y3Vnlx3DgDF5oxSUwVZcgOWIF0SA0lHt2qIy8musw7Av4qTYPGVVnzlEXp/0U9QqLk/zveSDUXlX4ewnjUAn0cHHsG73lQAfwciFfrcxizWKrEBMQ1Iir9oUpbJS0zFVQXLqhWI+c11qKQaTOLmsfV615KJVwgc3JvyPWGvUafwWumaOBSjIKVYJ6lCyHUaJUQhlnscdT2YmQyr/8+NHX+53NFmD0u3x1EA7jwA1S+Xgskh6/f5ihu2uopj5ErPW3RLa/FKVQCBKEHuogddcLAF3/O1CfEaRDmZQKX+UPkHVY4CV1HFzQJkl5UFkL+a7a6LoTC+C9CKgR3p6CrLbMcmjFOknQreKQRn3Bi+1SwXoLtJZCB0X4VystZhU9h1WiW2gZGyPjY+alL9PyXQz+fPmR/GVHkFwCjBr8VSAIwOpDTiLyC790tNc/lVgLsKIoKv9uvzfdXovrpNuyO+SWWcwwJ2457rash2ZG4FUADST/hVKvxqY1ItWF6FQBPYXMfhxfjMs01TAIv5GxFeYzJIae0sbO50fFXvWdbB3qxOgHyzCEE91cJiGqG9gM5Z/y9ybzi38udxbuwczvGuwtE/CYsgmEQ1Ol9fFoAgTG813u7v9/NP65FHJ5HGOlwuEXu/8ii1MsTvSeCncRKb8DG8hymXmYDv+zgbHxoUajEStFwAkCFmHWBieSkAeyJnj3y591/WePj1Gphnm2UBXZe17BUCjSXi55Dy96MSl0C9hcCpRpKB+JC2f1S5opBgpofe9P/meMlYq2y6fi4B1QVQ12sEWnN54U6pkIngnKy3EyHCq26tAGcREn8tpyz8SkCEIDkv8U1cw26y6FgGgdOSnmN/ewbXvU4Cqa5UbkAZBGSPeC6AtaV1AzuigAziw79z8knrcIvIQJrXCTERiQ8wwge4UmlwDfxHLeEDJONerNsHt6GUHyDOxMDwa/QmD8VxAfwrsYi6U1MtxeclI1DQyFbFTFQKtDGBbXdDgX7bQe4bdAJEQZEcTUaThC6ik9F+XHNJSskhaMcV5h7IcaUi3xB0AFZPITCAw782+pr50fgHxzdnm9cJoV5LeGlPJB++Ri6BSEjnP0BToNT4V2rYqZDGszYyevBdsqKwZI90VPtFdQGEXy5WUNH5Tys4r7f3NwKpQ7qEmMmSXZGiEzH8UpEsFX1Re8DHknDaMGo3JgsgjY/iEmZZBwD1AVxxW4LFPCF+deKKPoq34KgRgriUQMuNC8BN4829dGzgO/EnES8jPkDftVQoNy57xW67DRvCbmWMR0OPnqtGxVEN2VSYfx2BlCuz3yxcG/puyJ4pj+oslBLc7MBmaQNlu2HS6Hm3yWgPiwZNwc59I6yMKPpIE1cBeNGUYgnvD2+ulQm9IPOfmm0XnD3kEshmoSA1iAwB+l0A8Yyv/iT+1APIKwOpDoHTfpDZL8eWy8IiGQykLa+UFbPXi6sAMssqCQi8+Ft9/YwGI9kiSvD4FsACLrDx2BSgL5z4o9Ai30idAFw0slukwFOjUWS3pH7/PR3tHIGR4RlGyrWI+dx3yysAqxMbnKqU4BQcfe6X+/4he9dEpwdMOuOMTXDMJWGpTPaRzgdCiNEUgNqNz8Wf/GDi2JNrbHnmPw4u/rxMWBQK8eRhaeSAUK4cSJj/vNdADPbitsEkurAVM4F5wjw86Lcz5gKWSXwsMwvA+oUWU4KnI1F9UoOr7RAzzTn7ggw0GokTof2AcmUl3t2wvXp/5egvwwynDG+6AkiNTURgNshgBxLuyPACGxlOCvDCiYGwd8ZsHukCEJtlOXTgSu8v5m3n/f7vT9mMX7Fqk1Ft9ourABw4ooNTmv9i/Zf9deVDgKr4kznORZ/Dn98vFX+eMFT7DahNWIQPyZYQHyrBUlxEl+tkiJnCot5Aqi8/n0BNFsAq4AOszwUoVQBuZztj/nM72ytSXdVVCGw+Xs87rpcPMEtcCNwG2USmNyf18JgNpkHMf4WRP2YjwwtlRoannLAIQlpSnRnpkRCilpydIErR2hHXBfAi5Grknxfc8P56IchKYU1JPF/U7KnlxPK3qvh3YqsrkQpfj1tpIBwH+u6nBJEdgTzMKEjLZXZCFX2/fbLiYwB1IrZAZFOYJF5fzmob2tleX3iuFaVGtSEFDPy+9ZDLbDDl9vi/5d6JqiU2Znroz8KpuoTitFKhDcf1Il3efqmWBlTDaDwEyDv4+CrL/y4QFH11yLeIzgtFoFoNJJjTrPu/tGlI2gtU40frv2pfiOYh/hDPwngExbSCWl2Aespulh3CosXheP6Ldh2k2pVyCPKjGZPhJwbqTQI6d3L/w7k48sdE9YlCHHJwxha829wZqnLVtTlVL29hebCa0RqyAAJyJSUxEsa/rBD0M/+p5cNimqDg7ZeKgxD0yGW/gKoExPBxf7dBKd2YpBDjG1dYYhMqwLMBTsVUBMe/lP1ry4sTsC7E/qDVUgdvrXen15rWJyrsdrUFDcd1ugD5S4f+Xsx3nfHowUn5OWPERVUGhlcFEI/hJxZKuQSqKYBscIfSdJ1KsOmP2svkXZubpKP4PD0rpROTbkCQOlS8EqHNNzhM5gzUfWTpkbBYxBwBSSYui4Vj8gECuXePHR74fpkqxRWJelfEivloOa56a7xraSLrYrOq+AAa0r3HNw+Ash23+fTiwR+4IzxDh3RbngXAGH6aM3swhZnc7VgKIOAhqwY9D7apbbz+TfD/yAoAMU3YbwGoQUM1RFjKNxiMKJRLJcrfc3ox3igcHCfu2QBODaOBBke7v9D/+1gNCGWejQeWj85AjquuxU3yeuEbOHqsBNHJM6uDEZyqam6LFxWwB99wBT76kO40m4vBn9XNW1gelahGQxUAsXQrxrwUZn+2XaXwUCnAVIXR7lMbUlBlk26wQUf81V8zqBYO+x9+ZUJnVKcJ8nFic4oNgKGaZoONvWJ/1vxFrHzU+Ie442gAAAnwSURBVDHLbg5k4StSfUZEpCqAelED/5EP1t7Pf44RnJruu+YBUXvwNVfgay4zMlIjJ2th+ImF0PqCCjGAHI7ISDvPxBMDL43gUFfzIOWnOkRMDQPKCL0UU3WYOAl7MHzH+w3kql4q6v5NliSJYaWkAPg04Vl3ZImbDYg9FtQ4+T1jnzITaUUj/jpjGSfHYDKW2wZDLfFtogtQpwIY+FfWz+R/6JztH51i5Td1jhlVICP/tQz/jIZSLoEICoCtkGooj4t/p0vALRRA6fqvWgFB6k65toshH/45wmKsOIkv9RuIjAGnGi8n7tKKkCPJ1VmCs2ya8D3mCJAb4B4VNwRo7jM+hlWD+Ouh8TCebs6Vqk0+sRh+4r1KnXQg5vbBf3d8EM1A2ov8q8QgDUR2c3avE18BvFrsF114fASXfwSHP62nsgWXBgTF78TazSPy/gi98NzFDMCwdiO/qlCVhrAc6Pyyb4FsAL6JmYJs/Y/LB1hpZu0KxDJqBYrWC1gj3NGc+ffr5fIxY3jRsc7bhh6xOlsxKL4qwZtOwCcUsOrJoX8cWwHkKQoQNP9p6/QUQGnrTvmHGrbjAsrj8iI6zwWTzkei3+7VGoj1PyjsUtT936X9IMnC1ECgN7V4JDYl+HIrBK4P8Vea/S2gAyPe3TpPdoWPIM8XXE7+mKM5KyAVn0MxClSqrtoajo2k9bCR2e/WJVqmN52A7sTp/u+4d+JO1PMpdQC54hFRic9TeWIKD1cASTaWkyTJXw8goYb21MAf985nlYHi910OASo15pzBvOsgUXaNV5/5n0sXgDcuqyNLuQWwCzcwdTx+MdAyawWqDzWsNKkWKIC493gRF6nRiDcbsaaj5oTQYK2B0RzznO6rd+aU7YYDK8FsN3dQdyEJOxP43axPht2J/Nsjw2w6QSH+dIIyCuDlBaYA/Mk8kdGn9bkL3bjjGwOqEoLJhz9CT2sziaWMzxO9OI/4c0eA/i7ajUuFv9JP6l7S0RBWBr3Kz+Mvjv15/AzA8uIDrBvxGYGb9/4VQswqe7pjsEnU6WNuXwiShDULRqqJlOCOeBeSGKRkgrCZkc1GO1lL3Hm6C/nXR77G7sT5xt0JnwVgL5pCBchyXlnMc4uRdSNU2P3BO+G9i3WZhJ/i8zOYc1t9uYiS4c5LhvytPHywh1/U/U5AMCogqv+46c/9//+UR02xnFWlAGqgBG+aBSCpukpeY4a32LDuQjLsL0UZg90UpLGYDy3laRQlOHcBrC7WXcgMehJ6NkGY+ixtpzDyf1mzkR1tIHht8JUCD93vl4zAfo4dSRVSPinnJwdRhVUk6ER4btZt8aUIAG2S0qM0XVgq7P6HGir0OwbunnkcqqkXYLlNBq4PNZizzavSl5Tgm/Bj6iykx5iNQt5rkllqWCmVt7ChUAN/6f5/0/8fmbM5DZvuwlC+ep9lUxXAy/f7ec2/FPxggq58jD4sQq/yCpENIJJznOuHLA0+L3g9trrzgErPo5YPleciKH9VRRQHcTx2BUCza9SWBPEZAZuhAG5R9ZxzUfx4/BvHv4Flie4G5gCym5Fh1ZM8bLc3923xl5F/m59CoXLhcIsVgF0cundkgys+oiFY0IEiYlIuGKGX8XlSAvSdG+fC2eD8v3exExO46RP3cuxD0tko/937i41jxTomWK4mFyCUebbJFtANEaN3m2jrJOlqIdK1N+lkt7nVk+6DUZrc5I3Vg2MovPynYs/DfVgGCHQDvnT3yFYfHxDRgcn4fJSknN8MFz65iP7z4hwxUVBGGO7gKtLYiXHcK7u2l6MjD7ISuH9zkMex2MPAg9larA5cdwq512owKFM1J+UKeXuKZ+Mbl5RrMbLbohbSGEnrIcPczxJyvqQcRTJO9/8faid27OhJuSVXAPnF3O1sp1tXz9kABeGW9M+rJeX8z2SKTsbm6Vz+6YEkumfRhj24j3GvEbi6wHtfSezpMRZ7CGgpzK2t6gLM/3frczXTXlXOjHNhrEkIibcuYlKOpeVYZLppSbklQDrMBaCxXEpSLoMMS8pdorvQiKRc61HCB3DcyW5m4k8isOBm6kWBTrSkXNA9UGk6+M+yxTfY3PsONuBxXMSNKgLPvtvuNlXkwt8wtMwBGMmNvNL/dXTUeLg/M27b5xojhGW5eufdpBy9FH1tWVJuCZDK/URJymUyLCFHaTk3KXeBCfwbI19jd6KBSblloAByCyOTvR1MMLdikq3/BH+kvVJSLhi0k66A2JuLtDomVBXuSUxiBz6E9zATJvCFIv/eLLSQD/Dq8W+a/+zISxH3lplxXgpzvknjK0kBzDCiS2ZPLHFSruXIps1ns0/5knIFx3aTcoX8Rf+AspWNMoxAxyZ7N6KIHfgVDGLa19ITLSlXGrhTA3tcAZRCrSE8h4t4DHP5s0ZipOjgFOvnb57ALx0lONFjPf+71gHrSNk/L1Fm3P7xoYeWT1Ku9XBO292YGvmmY58659itTMq1HmV93b4N/T3oQDemA+NAool7cAZQ8KdSuL/jhjwX+DysTQOPmO0jt4+/X8Ncu7pgbjj5urG/Fa90aG/uLGB0jn7Letbl3V2WmXGNB0oBGDjZY65TagB5KVC8pFz5AmEm4CJMVyhmEmPuR7x86K5vV//DzuLgpeOXWvsPyJrDbxoPNf1lLu95xGaOjtlj7o7FK6Oh0RCERLuzbaOGjwm41qQcB1vRbbxcDBP0cJjtJx7Pdtv3nn8/19JkypFPnhjFugafdOVmxjVWKULTXSfWHlnr/eAX9epJOfZdJOamivUyK/RuGnjUXDsyeey9uM5A3+Mvv2/X6DcPPHe0ZCBzHZnxxraramg0VwEYOLnWFIx+WNKkHLuaF3f3P+wUBy8e90pJo8BM1ir+hOEv9/52TUm51ZcZ11ilqFDwYiVOtgei80uSlBMw20/sY87Ae61yBozE6KvW50L/PM8nwnmlMKs5M66xSlGx4u1IYiBhlI3RtzIpp6K323UG3m1NZsDqGn7DtNwfKDNOhvwDmBnXWK2oUvLai/0JnpRbLp0czBnYzpwBwa/eVFi7Pv93WZOmrZNyOimnsSxgdox+pPip8Y9mQ6vorVqLazU0NFYCervHP1781PATJvUqBjD8q8VvW6uln09Do4koIz4rA2dmX740k/zNniM71mEsMLbh4TXrOl55zWlOnbyGhsZSotew1ojXNztGnyq+UMkZ0NDQWNWwNhjJE/uGP2J6jU29O0Z/01glc301NDQiINs1sFfsdvSJI95zDQ0NDQ0NDQ0NDY0VhKOPUh/A8FPSv9fQ0HjAMPBouWy/hoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhoaGhsaqxV8B9bjwM773algAAAAASUVORK5CYII=]]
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
btn.Position=n(426,8)function dq.stopped(dB)if dB=='on'or dB=='prog'then dq.
hunterCut=dB=='prog'and dq.hunter or nil dq.on=false dq.prog=false dq.bpq=false
dq.hunter=false end dq.pin=nil dq.spot=nil dq.target=nil dq.huntNow=nil dq.
huntHome=nil dq.bpTarget=nil if not dq.prog then dq.progGoal=nil end dq.say((({
on='Farm',prog='Auto Progress',bpq='Qu\u{ea}tes BP',hunter='Chasseur'})[dB])..
' \u{e9}teint'..(dq.prog and' (Auto Progress continue)'or dq.on and
' (Farm continue)'or dq.hunter and' (Chasseur continue)'or''))end local dB={}for
dC,dD in{{key='on',title='Farm'},{key='quests',title='Qu\u{ea}tes'},{key='ach',
title='Succ\u{e8}s'},{key='bpq',title='Qu\u{ea}tes BP'}}do local dE=x(dp,(dC-1)*
121,128,113,'',function()if dD.setting then pcall(dr.Fire,dr,'settings/set',dD.
setting,e:get('Settings.'..dD.setting)~=true)else dq[dD.key]=not dq[dD.key]if
not dq[dD.key]and(dD.key=='on'or dD.key=='bpq')then dq.stopped(dD.key)end end
end)dE.TextSize=12 dB[dC]={key=dD.key,title=dD.title,setting=dD.setting,btn=dE}
end local dC=w(dp,0,168,380,24,'',q,14)x(dp,398,166,80,'Tous',function()table.
clear(dq.picked)end)local dD=a6(dp,198,208)local dE=w(dp,0,412,478,26,'',r,12)
local dF=require(ad.BattlepassConfig)local dG={}for dH,dI in require(ad.Zones).
Directory do for dJ,dK in dI.Spawners or{}do if dK.EnemyId then dG[tostring(dK.
EnemyId)]=dH end end end local dH={SwordFragment='holykingdom',IslandKills=
'christmasvillage',IslandSnowballs='christmasvillage'}local dI=require(ad.
ZoneProgression)local function dJ(dK)local dL,dM=pcall(function()return dI:
IsUnlocked(dK,e:get('Missions.Finished')or{})end)return dL and dM and not dq.
mustWait(dK)end dq.oldWorlds={shinobivillage=true,holykingdom=true,dragonplanet=
true,sorceryacademy=true,frozencity=true}local dK={at=-99,done={}}function dq.
mustWait(dL)if not k.giftTo or dq.oldWorlds[dL]then return false end local dM=
false for dN,dO in dq.chain or{}do dM=dM or dO.zone==dL end if not dM then
return false end if os.clock()-dK.at>10 then dK.at=os.clock()local dN=a:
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
'Je vais la prendre',done=dQ~=nil}end local dP={at=-99,ids={},key=''}function dq
.taken(dQ)if os.clock()-dP.at>10 then dP.at=os.clock()local dR,dS,dT={},{},game:
GetService('HttpService')pcall(function()for dU,dV in listfiles('')do local dW=
tostring(dV):match('SGHub%-live%-(%d+)%.json$')if dW and dW~=tostring(b.UserId)
and a:GetPlayerByUserId(tonumber(dW))then pcall(function()if os.time()-(dT:
JSONDecode(readfile('SGHub-live-'..dW..'.json')).at or 0)>600 then return end
local dX=dT:JSONDecode(readfile('Pulse-'..dW..'.json'))if dX.farm.on and not dX.
prog then for dY,dZ in dX.farm.picked do if dZ and not dR[dY]then dR[dY]=true
table.insert(dS,dY)end end end end)end end end)table.sort(dS)dP.ids=dR dP.key=
table.concat(dS,',')end return dq.prog and dP.ids[dQ]==true end function dq.
takenKind(dQ,dR)for dS,dT in dR and dN[dQ].Spawners or{}do if dq.taken(dT.
EnemyId)and dt[dT.EnemyId]and dt[dT.EnemyId].Difficulty==dR then return true end
end return false end local function dQ()local dR=e:get('Missions.Finished')or{}
local dS=e:get('Missions.OnGoing')or{}local function dT(dU,dV,dW,dX,dY,dZ)local
d_=dM[dU].Quests[dV]return{zone=dW,diff=dX~='any'and dX or nil,have=dY or 0,need
=dZ,stage=dV,line=dU,name=d_.Name,what=(d_.Description or''):match(
'^Defeat [%d,]+ (.-)%.$')or dX,done=(dS[dU..'_'..dV]or{}).Completed==true}end
local function dU(dV,dW)for dX,dY in dM do if dY.Category==dV and dY.
ZoneRestriction==dW and not dR[dX..'_1']then local dZ,d_=dY.Quests[1],dS[dX..
'_1']or{}if not d_.Completed then if dZ.Objective.Type=='Slayer'then local d0=
dT(dX,1,dW,dZ.Objective.Target,d_.Progress,dZ.Objective.Goal)d0.what=d0.diff and
d0.what or"N'importe quel ennemi"return not dq.takenKind(dW,d0.diff)and d0 or
nil end for d0,d1 in dZ.Objectives or{}do local d2=(d_.ObjectiveProgress or{})[
d1.Id]or 0 if d1.MinDifficulty and d2<d1.Goal and not dq.takenKind(dW,d1.
MinDifficulty)then local d3=dT(dX,1,dW,d1.MinDifficulty,d2,d1.Goal)d3.what=(d1.
Label or''):match('^Defeat [%d,]+ (.+)$')or d1.MinDifficulty return d3 end end
end end end end local dV=dq.dailyTrip()if dV then return dV end local dW=dq.
passGoal()if dW then return dW end local dX=dq.huntGoal()if dX then return dX
end if dq.needTeam()then return dq.teamGoal()end for dY,dZ in dq.chain do if dJ(
dZ.zone)then for d_=1,dZ.finalStage do if not dR[dZ.lineId..'_'..d_]then local
d0=dM[dZ.lineId].Quests[d_].Objective local d1=dT(dZ.lineId,d_,dZ.zone,d0.Target
,(dS[dZ.lineId..'_'..d_]or{}).Progress,d0.Goal)d1.of=dZ.finalStage return not d1
.done and dq.detour(d1)or d1 end end end end for dY,dZ in dq.chain do local d_=
dJ(dZ.zone)and(dU('Trainer',dZ.zone)or dU('SideQuests',dZ.zone))if d_ then
return d_ end end for dY,dZ in dq.chain do local d_=dJ(dZ.zone)and dU('Secret',
dZ.zone)if d_ then return d_ end end if dq.noSpend then return nil end local dY=
dq.collection()for dZ,d_ in dq.chain do for d0,d1 in dY do if d1.zone==d_.zone
then return{zone=d_.zone,have=d1.have,need=d1.need,name=d1.name,what=
"N'importe quel ennemi, pour gagner pi\u{e8}ces et jetons",tokens=true}end end
end return nil end local dR=require(ad.GachaConfig).Directory local dS=require(
ad.ProgressionsConfig)function dq.collection()local dT,dU=e:get(),{}for dV,dW in
dS.List do local dX=(dT.Progressions.Levels or{})[dV]or 0 if dX<dW.MaxLevel and
dS.IsUnlocked(dV,dT)==true then table.insert(dU,{kind='progress',id=dV,zone=dW.
Zone,name=dW.DisplayName,have=dX,need=dW.MaxLevel,cost=dS.GetCost(dV,dX),bag=dT.
Inventory.Items[dW.Token]or 0})end end for dV,dW in dR do local dX,dY=0,0 for dZ
in dW.Items do dY+=1 if((dT.GachaOwned or{})[dV]or{})[dZ]then dX+=1 end end if
dX<dY and dJ(dW.RequireZone)then table.insert(dU,{kind='gacha',id=dV,zone=dW.
RequireZone,name='Gacha '..dW.DisplayName,have=dX,need=dY,cost=dW.Cost.Amount,
bag=dT.Inventory.Items[dW.Cost.SubType]or 0})end end table.sort(dU,function(dV,
dW)return dV.id<dW.id end)return dU end dq.journal={}function dq.say(dT)table.
insert(dq.journal,os.date('%H:%M')..'   '..dT)if#dq.journal>40 then table.
remove(dq.journal,1)end end local dT=require(ad.Player.ChampionsGachaConfig)
local function dU()local dV for dW,dX in dq.chain do if dT.Zones[dX.zone]and dJ(
dX.zone)then dV=dX.zone end end return dV end local dV='christmasvillage'local 
function dW(dX)for dY,dZ in(dT.Zones[dX]or{}).Champions or{}do if dZ.Rarity.Name
=='Legendary'then return dZ.Drop.Multiplier end end return 0 end local function 
dX()local dY,dZ=dU(),dT.Zones[dV]if dZ and dN[dV]and(e:get(dZ.Cost.Type)or 0)>=
dZ.Cost.Amount then local d_=dY and dT.Zones[dY].Cost if not d_ or dW(dV)>dW(dY)
or(e:get(d_.Type)or 0)<d_.Amount then return dV end end return dY end local dY
local dZ={at=-9}local function d_(d0)return d0=='Legendary'or d0=='Mythic'or d0
=='Secret'end local function d0()dZ.champs,dZ.crew=false,false local d1=dR.
ChristmasGacha if not dT.Zones[dV]or not dN[dV]or not dq.summon or dq.noSpend or
dJ('dragonplanet')then return false end dY=dY or os.clock()local d2=e:get('zone'
)if d2==dV or d2=='ChristmasRaid'then dq.sawXmas=true k.xmasAt=k.xmasAt or os.
time()end if not dq.sawXmas and os.clock()-dY>60 then return false end if k.
xmasAt and os.time()-k.xmasAt>1800 then return false end local d3,d4={},0 for d5
,d6 in dT.Zones[dV].Champions do if d_(d6.Rarity.Name)then d3[d6.Drop.Id]=true
end end for d5,d6 in e:get('Inventory.Champions')or{}do if d3[d6.Id]then d4+=1
end end local d5={}local d6,d7=pcall(function()return ag:GetChampionsEquipLimit(
ag:GetEntity(d5,e:get()))end)ag:ReleaseEntity(d5)dZ.have,dZ.slots=d4,d6 and
tonumber(d7)or 1 dZ.champs=d4<dZ.slots dZ.crew=d1~=nil for d8,d9 in d1 and d1.
Items or{}do if d_(d9.Rarity.Name)and((e:get('GachaOwned')or{}).ChristmasGacha
or{})[d8]then dZ.crew=false end end return dZ.champs or dZ.crew end function dq.
needTeam()if os.clock()-dZ.at>1 then dZ.at=os.clock()dZ.now=d0()end return dZ.
now end local function d1(d2)local d3=as(e:get(),1,nil,d2)local d4,d5=math.max(
d3.dps,d3.hit*2),nil for d6,d7 in dN[d2].Spawners do local d8=dt[d7.EnemyId]
local d9=d8 and(d7.MaxHealth or d8.MaxHealth)if d9 and d8.Difficulty~='Boss'and
not dq.taken(d7.EnemyId)and(not d5 or(d9<=d4*6 and d9>d5.hp)or(d5.hp>d4*6 and d9
<d5.hp))then d5={hp=d9,diff=d8.Difficulty,name=d8.DisplayName}end end return d5,
d4 end local d2={}function dq.detour(d3)local d4=dq.takenKind(d3.zone,d3.diff)if
dq.noSpend and not d4 or not d3.diff then return nil end local d5=d3.line..d3.
stage..tostring(d4)if d2.key~=d5 then d2={key=d5,at=-99}end if os.clock()-d2.at>
10 then d2.at=os.clock()local d6,d7=d1(d3.zone)local d8 for d9,ea in dN[d3.zone]
.Spawners do local eb=dt[ea.EnemyId]if eb and eb.Difficulty==d3.diff then d8=
math.max(d8 or 0,ea.MaxHealth or eb.MaxHealth or 0)end end d2.left=d4 and math.
huge or d8 and d7>0 and(d3.need-d3.have)*d8/d7 or 0 local d9=d2.goal and d2.goal
.zone d2.goal=nil local ea=dJ(dq.chain[#dq.chain].zone)and 1 or 6 if d2.left>(d2
.on and 1200 or 1800)*ea then for eb=#dq.chain,1,-1 do local ec=dq.chain[eb].
zone for ed,ee in not d2.goal and dJ(ec)and dq.collection()or{}do if ee.zone==ec
and ee.bag<ee.cost*(d9==ec and 300 or 100)then local ef=ec==d3.zone and d6 or
d1(ec)d2.goal=ef and{zone=ec,diff=ef.diff,have=ee.have,need=ee.need,name=ee.name
,what=ef.name..' ('..ef.diff..'), pour gagner pi\u{e8}ces et jetons',tokens=true
}break end end end if not d2.goal and d6 then d2.goal={zone=d3.zone,diff=d6.diff
,have=d3.have,need=d3.need,name=d3.name..' (plus tard)',what=d6.name..' ('..d6.
diff..'), pour gagner des pi\u{e8}ces',tokens=true}end end local eb=d2.goal~=nil
if eb~=(d2.on or false)then dq.say(d4 and d3.name..
' : je laisse ces mobs \u{e0} ton autre compte'or eb and d3.name..
' : trop long ('..math.ceil(d2.left/60).." min), je gagne en force d'abord"or d3
.name.." : assez fort, j'y retourne")end d2.on=eb end return d2.goal end local
d3={at=-99}local d4=ad:FindFirstChild('HunterRankConfig')and require(ad.
HunterRankConfig)local d5={Hard=true,['Ultra Hard']=true,Insane=true,Boss=true}
function dq.huntTask(d6)local d7=dq.hunter and d4 and e:get(
'HunterRank.Missions')or{}local d8=d7[tostring(d6)]or d7[d6]return d8 and(d8.
Progress or 0)<(d8.Goal or 0)and d8 or nil end function dq.huntGoal()if os.
clock()-d3.at<1 then return d3.goal end d3.at=os.clock()local d6=dq.huntTask(1)
if not d6 then d3.goal=nil d3.key=nil return nil end dq.taken()local d7=d6.Id..
d6.Goal..(dq.prog and dP.key or'')if d3.key~=d7 then local d8,d9 for ea=#dq.
chain,1,-1 do local eb=dq.chain[ea].zone if dJ(eb)then local ec,ed=d1(eb)local
ee d8,d9=eb,{}for ef,eg in dN[eb].Spawners do local eh=dt[eg.EnemyId]local ei=eh
and(eg.MaxHealth or eh.MaxHealth)if ei and not dq.taken(eg.EnemyId)and(d6.Id==
'Kills'or d6.Id=='Bosses'and eh.Difficulty=='Boss'or d6.Id=='HardKills'and d5[eh
.Difficulty])then if ei<=ed*2 then d9[eh.Difficulty]=true end if not ee or ei<ee
.hp then ee={hp=ei,diff=eh.Difficulty}end end end if next(d9)then break end if
ee then d9[ee.diff]=true end end end if not d8 then return nil end d3.key=d7 d3.
zone=d8 d3.diffs=d9 end local d8=d6.Id=='Bosses'and'boss'or d6.Id=='HardKills'
and'ennemis Hard ou plus'or'ennemis'd3.goal={zone=d3.zone,diff=d6.Id,diffs=d3.
diffs,have=d6.Progress or 0,need=d6.Goal,name='Rang de chasseur',what=d6.Goal..
' '..d8}return d3.goal end task.spawn(function()local d6,d7=nil,-999 while s.
Parent do task.wait(3)if dq.hunter and d4 then local d8,d9=pcall(function()local
d8=require(d.Client.UI.InterfaceManager)if not d4.IsStarted(e:get())and dJ(d4.
ZONE)and dN[e:get('zone')]and os.clock()-d7>60 and not d8:getDisplayingUi()then
d7=os.clock()d8:openUi('Teleport')task.wait(2)d8:closeUi('Teleport')end local d9
=e:get('HunterRank.Level')or 0 if d6 and d9>d6 then dq.say(
'Rang de chasseur : niveau '..d9..' / '..d4.MAX_LEVEL)end d6=d9 end)if not d8
then l.event(3,'Chasseur : '..tostring(d9))end end end end)local d6={at=-99}
function dq.passGoal()if os.clock()-d6.at<2 then return d6.goal end d6.at=os.
clock()d6.goal=nil local d7=(e:get('Battlepass')or{})[dF.SeasonId]local d8=
workspace:GetServerTimeNow()//86400 if not d7 or d6.skip==d8 or not dN[dV]or not
dJ(dq.chain[#dq.chain].zone)then return nil end local d9,ea=pcall(dF.IsOpen)
local eb,ec=pcall(dF.GetQuests,'Daily',d8)if not(d9 and ea and eb)then return
nil end local ed,ee=d7.Day==d8 and d7.Daily or{},d7.Day==d8 and d7.DailyDone or{
}local ef,eg for eh,ei in ec or{}do local ej=ei.Goals and ei.Goals[1]if ej and
not ee[ei.Id]then local ek={have=ed[ej.Key]or 0,need=ej.Target,enemy=dt[ej.Key]}
if ej.Key=='IslandKills'then eg=ek elseif dG[ej.Key]==dV and ek.enemy and ek.
enemy.Difficulty~='Boss'then ef=ek end end end local eh=ef or eg if not eh then
return nil end local ei=e:get('zone')local ej=(ef and ef.have or 0)+(eg and eg.
have or 0)if ei==dV then d6.seen=true end if d6.mark~=ej or d6.day~=d8 or not dN
[ei]then d6.mark=ej d6.day=d8 d6.since=os.clock()end if os.clock()-d6.since>(d6.
seen and 600 or 60)then d6.skip=d8 dq.say(
"Battle Pass : rien n'avance au village de No\u{eb}l, je r\u{e9}essaie demain")
return nil end local ek,el=d1(dV)local em={}for en,eo in dN[dV].Spawners do
local ep=dt[eo.EnemyId]if ep and(ep.Difficulty=='Boss'or not ef)and(eo.MaxHealth
or ep.MaxHealth)<=el*(ep.Difficulty=='Boss'and 20 or 2)then em[ep.Difficulty]=
true end end em[ef and ef.enemy.Difficulty or'Easy']=true d6.goal={zone=dV,diff=
ef and'pass1'or'pass2',diffs=em,bossFirst=true,have=eh.have,need=eh.need,name=
'Battle Pass',what=eh.need..' '..(ef and ef.enemy.DisplayName or'ennemis')..
' au village de No\u{eb}l, pour les diamants'}return d6.goal end function dq.
teamGoal()local d7=d1(dV)or{diff='Easy',name='Ennemi'}return{zone=dV,diff=d7.
diff,have=dZ.have,need=dZ.slots,name=dZ.champs and
'\u{c9}quipe l\u{e9}gendaire de No\u{eb}l'or"Gacha Santa's Crew l\u{e9}gendaire"
,what=d7.name..' ('..d7.diff..')',tokens=true}end local d7={}local function d8(
d9)local ea=c:FindFirstChild('Summon')local eb=ea and ea:FindFirstChild(d9)
return eb and eb:FindFirstChild('Button'),eb end local function d9()if d7.kind==
'champion'then local ea=d8('Stop')if ea then firesignal(ea.Activated)end elseif
d7.id then pcall(dr.Fire,dr,'spins/stop',d7.id)end d7={}end local ea local 
function eb()if ea and os.clock()-ea<120 or not firesignal or dq.broken.swords
then return end local ec=require(d.Client.UI.InterfaceManager)if ec:
getDisplayingUi()then return end ea=os.clock()task.spawn(function()local ed,ee=
pcall(function()local ed=c.Main.Container.Inventory ec:openUi('Inventory')task.
wait(1)firesignal(ed.Tabs.Scroll.Swords.Button.Activated)task.wait(0.6)
firesignal(ed.Swords.Toolbar.FuseAll.Button.Activated)task.wait(2)end)pcall(
function()ec:closeUi('Inventory')end)pcall(dr.Fire,dr,'swords/equipBest')dq.say(
ed and
'\u{c9}p\u{e9}es fusionn\u{e9}es, meilleure \u{e9}p\u{e9}e \u{e9}quip\u{e9}e'or
'Fusion des \u{e9}p\u{e9}es impossible : '..tostring(ee))end)end function dq.
junkSwords(ec,ed)local ee,ef=ed.Inventory.GetStarMultiplier,nil local function 
eg(eh,ei)return ed.Items[eh].Multipliers[1].Amount*ee(ei)end for eh,ei in{
'Right','Left'}do local ej=ec[ei]and ec.List[ec[ei] ]if ej then ef=math.min(ef
or math.huge,eg(ej.Id,ej.Stars or 1))end end local eh,ei={},{}if not ef then
return eh,ei end for ej in ed.Items do if eg(ej,#ed.Inventory.Fuse+1)<ef then eh
[ej]=true end end for ej,ek in ec.List do if eh[ek.Id]and not ek.Locked and ej~=
ec.Right and ej~=ec.Left then table.insert(ei,ej)end end return eh,ei end local
ec=0 local function ed(ee)if not dq.prog or os.clock()-ec<30 then return end ec=
os.clock()local ef=e:get('Swords')if not ef or not ef.List then return end local
eg,eh=dq.junkSwords(ef,ee)local ei=e:get('GachaOwned.SwordGacha')or{}for ej in
eg do if ei[ej]and not(ef.AutoDelete or{})[ej]then dr:Fire(
'swords/setAutoDelete',ej,true)end end if#eh>0 then dr:Fire('swords/delete',eh)
dq.say(#eh..' \u{e9}p\u{e9}es trop faibles supprim\u{e9}es')end end function dq.
spend(ee)if not ee then d9()dq.rolling=nil return end local ef,eg=d8(
'HiddenSpinToggle')if d7.id and ef and eg.Visible and ef:FindFirstChild('Title')
and ef.Title.Text=='Hide'and os.clock()-(d7.hideAt or 0)>1.5 then d7.hideAt=os.
clock()firesignal(ef.Activated)end local eh,ei,ej local ek,el=pcall(ed,dR.
SwordGacha)if not ek then l.event(3,'Tri des \u{e9}p\u{e9}es : '..tostring(el))
end if not dq.noSpend then for em,en in dq.collection()do local eo=en.kind==
'gacha'and dR[en.id]local ep=eo and eo.Inventory and eo.Visual and e:get(
tostring(eo.Visual.SkinName)..'.List')local eq=0 if type(ep)=='table'then for er
in ep do eq+=1 end end local er=eq>0 and eq>=(eo.Inventory.Capacity or math.huge
)if eo and eo.Inventory then if er and not dq.bagFull then dq.say(
"Sac d'\u{e9}p\u{e9}es plein ("..eq..')')end if er then eb()end dq.bagFull=er
end if en.bag>=en.cost and not er then if en.kind=='progress'then pcall(dr.Fire,
dr,'progressions/upgrade',en.id)else if en.id=='ChristmasGacha'then ej=en end en
.ease=dq.ease and dq.ease(en.id)or en.have if not eh or en.ease<eh.ease then eh=
en end end end end end local em=dq.summon and dX()local en=dq.summon and(dq.
huntTask(3)or{}).Id=='Summon'if en then em=dq.chain[1].zone end if em then local
eo=dT.Zones[em].Cost local ep=e:get(eo.Type)or 0 if ep>=eo.Amount then ei={kind=
'champion',id=em,name='Persos '..((dN[em]or{}).DisplayName or em),bag=ep}end end
local eo=eh or ei if eh and ei then local ep=d7.kind=='champion'and ei or eh eo=
(not d7.since or os.clock()-d7.since<600)and ep or(ep==eh and ei or eh)end if en
and ei then eo=ei elseif not dq.prog then eo=nil end if dq.needTeam()then local
ep=d7.id=='ChristmasGacha'if ej and dZ.crew and(not dZ.champs or ep or ej.bag>=
ej.cost*10)then eo=ej elseif ei and ei.id==dV and dZ.champs then eo=ei end end
dq.rolling=eo and eo.name if not eo then if d7.id then d9()end return end if d7.
id~=eo.id then d9()d7={id=eo.id,kind=eo.kind,since=os.clock(),ready=os.clock()+2
}for ep in dR do pcall(dr.Fire,dr,'spins/stop',ep)end return end if os.clock()<
d7.ready then return end if eo.bag<(d7.bag or 0)then d7.moved=os.clock()end d7.
bag=eo.bag if not d7.at or os.clock()-math.max(d7.at,d7.moved or 0)>6 then d7.at
=os.clock()if eo.kind=='champion'then pcall(dr.Fire,dr,'champions/spin','auto',
eo.id)else pcall(dr.Fire,dr,'gacha/spin',eo.id,'auto')end end end local ee=0
function dq.team()if os.clock()-ee<6 then return end ee=os.clock()if e:get(
'Settings.showGachaDrops')~=false then pcall(dr.Fire,dr,'settings/set',
'showGachaDrops',false)end pcall(require(d.Client.UI.ChampionsManager).EquipBest
)if dq.fuse then pcall(dq.fuse,dX())end end function dq.firstTime()if dq.started
then return end dq.started=true dq.noSpend=false dq.summon=true dq.progEquip=
true for ef,eg in am do if eg.Stat=='Power'then k.drink[eg._id]=true end end if
aa.merchant then aa.merchant.use=true end local ef=(e:get('AutoGamemodes')or{}).
Mode or{}for eg,eh in require(ad.AutoGamemodesConfig):GetOrdered(nil)do if(eh.Id
=='Raid'or eh.Id=='ChristmasRaid'or eh.Id=='Dungeon:1')and(ef[eh.Id]or'')==''and
dJ(eh.ReferenceZone)then pcall(dr.Fire,dr,'autoGamemodes/setMode',eh.Id,'join')
end end end local ef function dq.watch()local eg=e:get()local eh={zone=eg.zone,
rank=eg.Rankup.Level,on={},done={},items={},levels={},team={},potions=0}for ei
in eg.Missions.OnGoing or{}do eh.on[ei]=true end for ei in eg.Missions.Finished
or{}do eh.done[ei]=true end for ei,ej in eg.GachaOwned or{}do for ek,el in ej do
if el and dR[ei]then eh.items[ei..'/'..ek]=dR[ei].DisplayName..' : '..((dR[ei].
Items[ek]or{}).Name or ek)end end end for ei,ej in eg.Progressions.Levels or{}do
eh.levels[ei]=ej end for ei,ej in eg.Equipped.Champions or{}do local ek=ej and
eg.Inventory.Champions[ei]if ek then eh.team[ek.Id]=true end end for ei,ej in am
do if ej.Stat=='Power'then eh.potions+=eg.Inventory.Items[ej._id]or 0 end end
local ei=ef ef=eh if not ei then return end local function ej(ek)local el,em=ek:
match('^(.*)_(%d+)$')local en=el and dM[el]and dM[el].Quests[tonumber(em)]return
en and en.Name or ek end if eh.zone~=ei.zone then dq.say(dN[eh.zone]and
'Arriv\u{e9} \u{e0} '..dN[eh.zone].DisplayName or
'Entr\u{e9} dans un raid ou un donjon')end for ek in eh.done do if not ei.done[
ek]then dq.say('Qu\u{ea}te finie : '..ej(ek))end end for ek in eh.on do if not
ei.on[ek]then dq.say('Qu\u{ea}te prise : '..ej(ek))end end for ek,el in eh.items
do if not ei.items[ek]then dq.say('Nouveau dans '..el)end end for ek,el in eh.
levels do local em=ei.levels[ek]or 0 if el//10>em//10 then dq.say(dS.List[ek].
DisplayName..' niveau '..el)end end for ek in eh.team do if not ei.team[ek]then
dq.say('Perso \u{e9}quip\u{e9} : '..((D[ek]or{}).Name or ek))end end if eh.rank>
ei.rank then dq.say('Rang '..eh.rank..' atteint')end if eh.potions<ei.potions
then dq.say('Power Potion bue')end end local eg={}function dq.takeQuests()local
eh,ei,ej=e:get('zone'),e:get('Missions.Finished')or{},e:get('Missions.OnGoing')
or{}for ek,el in dM do if el.ZoneRestriction==eh then for em,en in el.Quests do
local eo=ek..'_'..em local ep=not ej[eo]and(not ei[eo]or eo=='DailyQuest_1'and
dq.dailyOpen())and os.clock()-(eg[eo]or-99)>10 for eq,er in en.Requirements or{}
do ep=ep and ei[er]~=nil end if ep then eg[eo]=os.clock()pcall(dr.Fire,dr,
'missions/start',ek,tostring(em))end end end end end local eh local function ei(
ej)if ej~='dungeonlobby'then eh=nil return false end eh=eh or os.clock()if not
dq.prog and os.clock()-eh<180 then return true end local ek=require(ad.Gamemodes
.Dungeon)local el=math.floor(workspace:GetServerTimeNow())%3600 for em,en in ek.
PHASES do for eo,ep in en.START_TIMES do local eq=(ep*60-el)%3600 if eq<120 or
3600-eq<ek.JOIN_TIME+15 then return true end end end return false end local 
function ej(ek)if dq.taken(ek._config._id)then return false end local el=dq.prog
and dq.progGoal or not dq.prog and dq.huntNow if el and el.diffs then return el.
diffs[ek._config.Difficulty]==true end if dq.prog then local em=dq.progGoal
return em~=nil and(not em.diff or ek._config.Difficulty==em.diff)end if dq.bpq
and dq.bpTarget and dq.bpTarget.enemy then return ek._config._id==dq.bpTarget.
enemy end return next(dq.picked)==nil or dq.picked[ek._config._id]end function
dq.ground(ek)local el=RaycastParams.new()el.FilterType=Enum.RaycastFilterType.
Exclude el.RespectCanCollide=true local em={}if b.Character then em[#em+1]=b.
Character end local en=workspace:FindFirstChild('Enemies')or workspace:
FindFirstChild('Mobs')if en then em[#em+1]=en end el.FilterDescendantsInstances=
em local eo=workspace:Raycast(ek+Vector3.new(0,6,0),Vector3.new(0,-40,0),el)or
workspace:Raycast(ek+Vector3.new(0,60,0),Vector3.new(0,-600,0),el)if eo then
local ep=b.Character and b.Character:FindFirstChildOfClass('Humanoid')local eq=
ep and ep.RootPart local er=eq and ep.RigType==Enum.HumanoidRigType.R15 and ep.
HipHeight+eq.Size.Y/2 or 3 return Vector3.new(ek.X,eo.Position.Y+er,ek.Z)end if
os.clock()-(dq.streamAt or 0)>3 then dq.streamAt=os.clock()task.spawn(function()
pcall(b.RequestStreamAroundAsync,b,ek,5)end)end return nil end function dq.land(
ek,el,em)if not dq.pin and(ek.Position-el).Magnitude>3000 then return false end
if em and Vector2.new(em.X-el.X,em.Z-el.Z).Magnitude<2 then el=Vector3.new(em.X,
el.Y,em.Z+4)end local en=dq.ground(el)if not en then return false end local eo=
em and CFrame.lookAt(en,Vector3.new(em.X,en.Y,em.Z))or CFrame.new(en)*ek.CFrame.
Rotation dq.pin=eo return true end local function ek(el)local em=dq.sets[el.key]
if em then return em end em={}for en,eo in el.mobs do local ep=dt[eo.id]or{}
local eq=x(dD,((en-1)%3)*157,((en-1)//3)*130,150,'',function()dq.picked[eo.id]=
not dq.picked[eo.id]or nil end)eq.Size=n(150,122)local er=j('ViewportFrame',eq,{
Position=n(0,0),Size=n(150,80),BackgroundTransparency=1,Ambient=m('CDD5FF'),
LightColor=m('FFF1DA'),LightDirection=Vector3.new(-1,-1,-1)})local es=d.Assets.
Enemies:FindFirstChild(eo.id)local et,eu=pcall(function()return es and es:Clone(
)end)if et and eu then for ev,ew in eu:GetDescendants()do if ew:IsA(
'LuaSourceContainer')or ew:IsA('Sound')or ew:IsA('ParticleEmitter')or ew:IsA(
'BillboardGui')or ew:IsA('Trail')or ew:IsA('Beam')then ew:Destroy()elseif ew:
IsA('BasePart')then ew.Anchored=true end end eu:PivotTo(CFrame.new())eu.Parent=
er local ev,ew=eu:GetBoundingBox()local ex=j('Camera',er,{FieldOfView=30})er.
CurrentCamera=ex ex.CFrame=CFrame.lookAt(ev.Position+Vector3.new(0,ew.Y*0.08,-ew
.Magnitude*1.9),ev.Position)end local ev=w(eq,8,80,136,20,ep.DisplayName or eo.
id,q,12)ev.FontFace=l.bold ev.TextXAlignment=Enum.TextXAlignment.Center local ew
=w(eq,8,99,136,18,'',r,11)ew.TextXAlignment=Enum.TextXAlignment.Center table.
insert(em,{id=eo.id,diff=ep.Difficulty or'',card=eq,info=ew,model=et and eu or
nil})end dq.sets[el.key]=em return em end function dq.draw(el)if not dq.zi then
for em,en in dq.zones do if en.key==el.zone then dq.zi=em end end end local em=
dq.zones[dq.zi or 1]if not em then return end dv.Image=em.icon or''dx.Text=em.
name dy.Text=em.key==el.zone and'\u{25cf}  TU ES ICI'or
"Clique sur Aller pour t'y rendre"for en,eo in dB do local ep=eo.setting and((el
.Settings or{})[eo.setting]==true)or(not eo.setting and dq[eo.key]==true)l.flip(
eo.btn,eo.title,ep)end local en,eo={},{}if em.key==el.zone then for ep,eq in ds.
GetAllEnemies()do local er=eq._config._id eo[er]=(eo[er]or 0)+1 if eq._alive
then en[er]=(en[er]or 0)+1 end end end for ep,eq in dq.sets do for er,es in eq
do es.card.Visible=ep==em.key end end local ep,eq=ek(em),0 for er,es in ep do
local et=dq.picked[es.id]==true if et then eq+=1 end es.card.Visible=true es.
info.Text=(eo[es.id]and((en[es.id]or 0)..' / '..eo[es.id]..' en vie  \u{b7}  ')
or'')..es.diff a5(es.card,et)end dD.CanvasSize=n(0,math.ceil(#ep/3)*130)dC.Text=
dq.bpq and('Qu\u{ea}te BP  \u{b7}  '..(dq.bpTarget and(tostring(dq.bpTarget.
label)..' @ '..dq.bpTarget.zone)or
'rien \u{e0} farmer (zone verrouill\u{e9}e, raid/donjon, ou d\u{e9}j\u{e0} fait)'
))or'Ennemis    \u{b7}    '..(eq==0 and'tous cibl\u{e9}s'or eq..' choisis')dE.
Text='DPS '..bR.Text..'    \u{b7}    Pic '..ac(S)..
'    \u{b7}    Qu\u{ea}tes valid\u{e9}es '..dq.claimed..(dq.target and(
'    \u{b7}    '..(dq.inCircle or 0)..' dans le cercle  \u{b7}  '..tostring(dq.
target._config.DisplayName)..((l.dpsNow or 0)>0 and string.format(
' \u{2248} %.1f s',(dq.target._health or 0)/l.dpsNow)or''))or'')end _(game:
GetService('RunService').RenderStepped,function()if not(cD.Visible and dp.
Visible)then return end local el=dq.zones[dq.zi or 1]local em=el and dq.sets[el.
key]if not em then return end local en=os.clock()for eo,ep in em do if ep.model
then ep.model:PivotTo(CFrame.Angles(0,en*0.6+eo,0))end end end)do local el=j(
'Part',nil,{Name='SGHubEye',Anchored=true,CanCollide=false,CanQuery=false,
CanTouch=false,Transparency=1,Size=Vector3.one})local em,en function dq.byHand()
return os.clock()-(dq.walkedAt or-100)<15 end function dq.eyeOff()local eo=
workspace.CurrentCamera if eo and eo.CameraSubject==el then eo.CameraSubject=b.
Character and b.Character:FindFirstChildOfClass('Humanoid')end el.Parent=nil end
_(game:GetService('RunService').Heartbeat,function(eo)local ep=workspace.
CurrentCamera local eq=b.Character and b.Character:FindFirstChildOfClass(
'Humanoid')local er=eq and eq.RootPart if dq.pin then dq.pinAt=os.clock()end
local es=dq.byHand()or os.clock()-(dq.pinAt or-100)>5 if not ep or not er or es
or not(dq.on or dq.bpq or dq.prog or dq.hunter)or not dN[e:get('zone')]or k.cam
=='normale'then if el.Parent then dq.eyeOff()end return end local et,eu=k.cam or
'fixe',e:get('zone')if el.Parent and ep.CameraSubject~=el then el.Parent=nil
return end if not el.Parent and ep.CameraSubject~=eq then return end local ev=er
.Position+Vector3.new(0,1.5,0)if not el.Parent or em~=et or en~=eu then if et==
'fixe'then local ew,ex=Vector3.zero,{}for ey,ez in ds.GetAllEnemies()do if ez.
_root and not ez._destroyed and(ez._root.Position-er.Position).Magnitude<3000
then table.insert(ex,ez._root.Position)ew+=ez._root.Position end end if#ex==0
then return end table.sort(ex,function(ey,ez)return(ey-ew/#ex).Magnitude<(ez-ew/
#ex).Magnitude end)ev=ex[1]+Vector3.new(0,3,0)end el.Position=ev el.Parent=
workspace ep.CameraSubject=el em=et en=eu elseif et=='douce'then el.Position=(ev
-el.Position).Magnitude>500 and ev or el.Position:Lerp(ev,1-math.exp(-eo/1.5))
end end)end local el,em,en,eo=0,0,0,0 local ep=0 _(game:GetService('RunService')
.Heartbeat,function(eq)el+=eq em+=eq en+=eq local er=e:get('zone')local es=b.
Character and b.Character:FindFirstChildOfClass('Humanoid')if es and es.
MoveDirection.Magnitude>0 then dq.walkedAt=os.clock()end if dq.byHand()then dq.
pin=nil dq.spot=nil dq.target=nil end if not(dq.on or dq.bpq or dq.prog or dq.
hunter)or er~=dq.zone or not dN[er]then dq.pin=nil end if not dq.pin then dq.
held=nil end if dq.pin then local et=b.Character and b.Character:FindFirstChild(
'HumanoidRootPart')local eu=et and et.Position-dq.pin.Position or Vector3.zero
local ev=math.abs(eu.Y)<6 and Vector2.new(eu.X,eu.Z).Magnitude or eu.Magnitude
local ew=os.clock()if dq.held~=dq.pin then dq.held=dq.pin dq.heldAt=ew dq.
settledAt=nil dq.heldFrom=et and et.Position end if et and ev<=1.5 then dq.
settledAt=dq.settledAt or ew end local ex=dq.settledAt and ew-dq.settledAt>1 if
et and ev>60 and et.Position.Y>-300 and(ex or ew-dq.heldAt>4 or dq.heldFrom and(
et.Position-dq.heldFrom).Magnitude>60)then dq.pin=nil dq.spot=nil dq.target=nil
dq.zoneAt=ew+3 elseif et and ev>1.5 then et.AssemblyLinearVelocity=Vector3.zero
et.CFrame=dq.pin end end if dq.bpq and em>=2 then dq.bpTarget=dL()end local et=
not dq.prog and dq.hunter and dq.huntGoal()or nil if et~=dq.huntNow then if not
et or not dq.huntNow or et.diff~=dq.huntNow.diff then dq.spot=nil dq.target=nil
end if et and not dq.huntHome and dN[e:get('zone')]then dq.huntHome=e:get('zone'
)end dq.huntNow=et end if dq.prog or not dq.hunter or not et and dq.huntHome==e:
get('zone')then dq.huntHome=nil end ep+=eq if ep>=0.5 then ep=0 local eu=(dq.
prog or dq.summon and(dq.huntTask(3)or{}).Id=='Summon')and not dq.broken.gacha
and not(dq.noSpend and not dq.summon)if eu or dq.spending then dq.spending=eu
pcall(dq.spend,eu)end if dq.prog then pcall(dq.watch)if dq.progEquip and dN[e:
get('zone')]then dq.team()end end end if dq.prog and em>=2 then if dN[e:get(
'zone')]then dq.takeQuests()end local eu,ev=dq.progGoal,dQ()if not eu or not ev
or eu.zone~=ev.zone or eu.diff~=ev.diff then dq.spot=nil dq.target=nil end dq.
progGoal=ev end if(dq.on or dq.bpq or dq.prog or dq.hunter)and not dq.byHand()
and not dq.broken.farm and dN[e:get('zone')]and el>=0.25 then el=0 local eu=e:
get('zone')if eu~=dq.zone then dq.zone=eu dq.spot=nil dq.target=nil dq.pin=nil
dq.zoneAt=os.clock()end if os.clock()-(dq.zoneAt or 0)<2 then return end if ei(
eu)then return end local ev=dq.prog and dq.progGoal or not dq.prog and(dq.
huntNow or dq.huntHome and{zone=dq.huntHome}or dq.bpq and dq.bpTarget)if ev and
ev.zone~=eu then if os.clock()-(dq.tpAt or 0)>3 then dq.tpAt=os.clock()pcall(dr.
Fire,dr,'zones/teleport',ev.zone)end return end local ew=b.Character and b.
Character:FindFirstChild('HumanoidRootPart')if ew and not dq.pin and ew.Position
.Y<workspace.FallenPartsDestroyHeight+300 then if os.clock()-(dq.tpAt or 0)>3
then dq.tpAt=os.clock()pcall(dr.Fire,dr,'zones/teleport',eu)end return end dq.
noBody=ew and 0 or(dq.noBody or 0)+0.25 if dq.noBody>25 then dq.noBody=-60 dq.
say('Corps perdu : je rejoins le serveur')pcall(function()game:GetService(
'TeleportService'):TeleportToPlaceInstance(game.PlaceId,game.JobId,b)end)end if
ew then local ex=require(ad.Player.AutoAttackConfig)local ey=(ex.GetStat(
'Radius',e:get('AutoAttack.Radius')or 1)or 12)*(ex.HasGamepass(e:get())and ex.
GAMEPASS_RADIUS_MULTIPLIER or 1)*0.85 local ez={}for eA,eB in ds.GetAllEnemies()
do if eB._alive and not eB._destroyed and eB._root and eB._root.Position.Y>-500
and ej(eB)then table.insert(ez,eB)end end dq.prey=#ez>0 if dq.on and not dq.prog
and not dq.bpq and not dq.huntNow or dq.prog and dq.progGoal and dq.progGoal.
bossFirst then local eA={}for eB,eC in ez do if eC._config.Difficulty=='Boss'
then eA[#eA+1]=eC end end if#eA>0 then ez=eA end end local function eA(eB)local
eC,eD=0,nil for eE,eF in ez do local eG=eF._root.Position-eB if Vector2.new(eG.X
,eG.Z).Magnitude<=ey then eC+=1 if not eD or(eF._health or 0)<(eD._health or 0)
then eD=eF end end end return eC,eD end local eB,eC=0,nil if dq.spot then eB,eC=
eA(dq.spot)end if eB==0 then local eD if dq.quests then eD={}for eE,eF in e:get(
'Missions.OnGoing')or{}do if not eF.Completed and type(eF.ObjectiveProgress)==
'table'then for eG in eF.ObjectiveProgress do eD[eG]=true end end end if next(eD
)==nil then eD=nil end end local eE for eF,eG in ez do local eH,eI,eJ,eK=Vector3
.zero,0,0,0 for eL,eM in ez do local eN=eM._root.Position-eG._root.Position if
Vector2.new(eN.X,eN.Z).Magnitude<=ey*1.6 then eK+=1 eH+=eM._root.Position eI+=eM
._health or 0 if eD and eD[eM._config.Difficulty]then eJ+=1 end end end local eL
={spot=eH/eK,match=eJ,hp=eI}eL.n=eK+eJ*0.5-(eL.spot-(dq.pin or ew).Position).
Magnitude/60 if not eE or eL.n>eE.n or(eL.n==eE.n and(eL.match>eE.match or(eL.
match==eE.match and eL.hp<eE.hp)))then eE=eL end end dq.spot=eE and eE.spot or
nil if dq.spot then eB,eC=eA(dq.spot)if eC and not dq.land(ew,dq.spot,eC._root.
Position)then dq.spot=nil eC=nil end end elseif not dq.pin then if not dq.land(
ew,dq.spot)then eC=nil end end if not dq.spot then dq.pin=nil end dq.target=eC
dq.inCircle=eB if eC then eo=eo%2+1 pcall(dr.Fire,dr,'combat/m1',eo)end end end
if(dq.quests or dq.bpq or dq.prog)and em>=2 then em=0 for eu,ev in e:get(
'Missions.OnGoing')or{}do local ew,ex=tostring(eu):match('^(.*)_(%d+)$')if ev.
Completed and ew then if pcall(dr.Fire,dr,'missions/claim',ew,ex,true)then dq.
claimed+=1 end end end end if dq.ach and en>=10 then en=0 pcall(dr.Fire,dr,
'achievement/claimAll')end end)do local eq=cH[15]a8(eq,'Auto Progress',
"Qu\u{ea}tes, mondes, gachas et progressions, dans l'ordre et tout seul.")local
er=require(d.Client.UI.ChampionsManager)local es=t(eq,0,58,478,58,'141A2C')az(es
,q,0.88)w(es,16,8,330,22,'Auto Progress',q,16)local et=w(es,16,31,350,18,'',r,11
)local eu=x(es,366,14,100,'',function()dq.prog=not dq.prog if dq.prog then dq.
firstTime()if dq.hunterCut then dq.hunter=true dq.hunterCut=nil end dq.say(
'Auto Progress allum\u{e9}')else dq.stopped('prog')end dq.spot=nil dq.target=nil
dq.progGoal=dq.prog and dQ()or nil end)local ev=t(eq,0,124,478,86,'141A2C')aA(ev
,'352954','141A2C',20)az(ev,q,0.88)local ew=w(ev,16,8,330,24,'',q,15)local ex=
a4(ev,346,8,116,24,'',o,15)local ey=w(ev,16,33,446,18,'',r,12)local ez=t(ev,16,
58,446,7,'34425A')local eA=t(ez,0,0,0,7,o)aA(eA,o,p,0)local eB=w(ev,16,67,446,16
,'',r,10)local eC={}for eD,eE in dq.chain do local eF=t(eq,(eD-1)%2*244,218+(eD-
1)//2*36,234,34,'141A2C')local eG={}for eH=1,eE.finalStage do eG[eH]=t(eF,12+(eH
-1)*35,27,31,4,'34425A')end eC[eD]={w=eE,dots=eG,name=w(eF,12,2,140,22,(dN[eE.
zone]or{}).DisplayName or eE.zone,q,12),state=a4(eF,146,2,76,22,'',r,11)}end
local eD=222+math.ceil(#dq.chain/2)*36 local eE=x(eq,0,eD,90,'',function()pcall(
dr.Fire,dr,'settings/set','autoRankup',e:get('Settings.autoRankup')~=true)end)
local eF=x(eq,97,eD,90,'',function()dq.progEquip=not dq.progEquip if dq.
progEquip then pcall(er.EquipBest)end end)local eG=x(eq,194,eD,90,'',function()
dq.noSpend=not dq.noSpend end)local eH=x(eq,291,eD,90,'',function()dq.summon=not
dq.summon end)local eI=x(eq,388,eD,90,'',function()dq.hunter=not dq.hunter dq.
spot=nil dq.target=nil if not dq.hunter then dq.stopped('hunter')end end)for eJ,
eK in{eE,eF,eG,eH,eI}do eK.TextSize=10 end local eJ=w(eq,0,eD+33,478,16,'',r,11)
local eK=math.clamp((466-eD-54-28)//17,1,5)local eL=t(eq,0,eD+54,478,28+eK*17,
'0E1322')az(eL,q,0.88)w(eL,14,6,300,18,"Ce qu'il fait",o,12)local eM={}for eN=1,
eK do eM[eN]=w(eL,14,8+eN*17,450,17,'',eN==1 and q or r,11)end function l.
drawProg(eN)local eO=dq.progGoal or dQ()l.flip(eu,'',dq.prog)l.flip(eE,'Rangs',(
eN.Settings or{}).autoRankup)l.flip(eF,'\u{c9}quiper',dq.progEquip)l.flip(eH,
'Invoquer',dq.summon)l.flip(eI,'Chasseur',dq.hunter)l.flip(eG,'Gachas',not dq.
noSpend)local eP={}for eQ,eR in dq.collection()do table.insert(eP,eR.name..' '..
eR.have..'/'..eR.need)end eJ.Text=#eP>0 and'Reste :   '..table.concat(eP,
'   \u{b7}   ')or'Gachas et progressions d\u{e9}bloqu\u{e9}s : tout est complet'
local eQ if not dq.prog then eQ="\u{c9}teint : un clic et il s'occupe de tout"
elseif not dN[eN.zone]then eQ=
"Raid ou donjon en cours : le jeu s'en occupe, je reprends apr\u{e8}s"elseif not
eO then eQ='Tout est fini'elseif eO.zone~=eN.zone then eQ='En route vers '..((dN
[eO.zone]or{}).DisplayName or eO.zone)elseif dq.target then eQ="J'attaque "..
tostring(dq.target._config.DisplayName)else eQ=
"J'attends que la cible r\u{e9}apparaisse"end if dq.prog and dq.rolling and dN[
eN.zone]then eQ..='   \u{b7}   Tirages : '..dq.rolling end et.Text=eQ for eR,eS
in eM do eS.Text=dq.journal[#dq.journal+1-eR]or(eR==1 and"Rien pour l'instant"or
'')end ew.Text=eO and((dN[eO.zone]or{}).DisplayName or eO.zone)..'  \u{b7}  '..(
eO.of and'Mission '..eO.stage..' / '..eO.of or eO.name)or'Tout est fini'ey.Text=
eO and'\u{c0} tuer : '..eO.what or'Plus rien \u{e0} faire ici sur ce compte.'ex.
Text=eO and math.min(eO.have,eO.need)..' / '..eO.need or''eA.Size=n(eO and 446*
math.clamp(eO.have/eO.need,0,1)or 446,7)local eR=dq.prog and eO and tostring(eO.
line)..tostring(eO.stage)..tostring(eO.diff)..tostring(eO.name)if eR~=dq.paceKey
then dq.paceKey=eR dq.paceAt=os.clock()dq.paceFrom=eO and eO.have or 0 end local
eS=eO and eO.have-dq.paceFrom or 0 eB.Text=not eR and''or eS>0 and
'Encore environ '..ap((os.clock()-dq.paceAt)/eS*(eO.need-eO.have))..
' \u{e0} ce rythme'or'Je mesure le rythme\u{2026}'local eT=(eN.Missions or{}).
Finished or{}for eU,eV in eC do local eW=0 for eX,eY in eV.dots do local eZ=eT[
eV.w.lineId..'_'..eX]~=nil if eZ then eW+=1 end l.bind(eY,'BackgroundColor3',eZ
and o or'34425A')end local eX=dJ(eV.w.zone)eV.state.Text=eW==#eV.dots and
'Termin\u{e9}'or eX and eW..' / '..#eV.dots or'Verrouill\u{e9}'l.bind(eV.state,
'TextColor3',eW==#eV.dots and o or r)l.bind(eV.name,'TextColor3',eX and q or r)
end end end local eq=cH[9]a8(eq,'Modes de jeu',
[[Raids et donjons. Classe-les, l'auto rejoint le premier disponible.]])local er
=require(d.Shared.Packages.Events)local es=require(ad.AutoGamemodesConfig)local
et=a6(eq,152,292)do local eu=t(eq,0,62,467,46,'141A2C')az(eu,'2B3858',0.5)w(eu,
16,5,330,22,"Tuer les mobs \u{e0} l'int\u{e9}rieur",q,15)w(eu,16,26,330,18,
'Va de mob en mob et tape, dans les raids et donjons',r,11)local ev=x(eu,349,8,
104,'',function()dq.modes=not dq.modes end)function l.drawModes()l.flip(ev,'',dq
.modes)end local ew=require(ad.Player.AutoAttackConfig)local ex,ey,ez,eA,eB=0,0,
0,nil,nil _(game:GetService('RunService').Heartbeat,function(eC)local eD=e:get(
'zone')local eE=b.Character and b.Character:FindFirstChild('HumanoidRootPart')if
not dq.modes or dq.broken.farm or dN[eD]or not eE then eA=nil eB=eD return end
local eF,eG=os.clock(),eE.Position if eB~=eD or not eA or(eG-eA).Magnitude>40
then ez=eF+0.5 end eB=eD eA=eG ex+=eC if ex<0.25 or eF<ez then return end ex=0
local eH=(ew.GetStat('Radius',e:get('AutoAttack.Radius')or 1)or 12)*0.85 local
eI,eJ for eK,eL in ds.GetAllEnemies()do if eL._alive and not eL._destroyed and
eL._root then local eM=(eL._root.Position-eG).Magnitude if not eJ or eM<eJ then
eI,eJ=eL,eM end end end if not eI or eJ>700 then dq.modeWhy=eI and'loin '..math.
floor(eJ)or'aucun mob'return end if eJ>eH then local eK=eI._root.Position local
eL=dq.ground(eK+Vector3.new(0,0,4))if not eL or math.abs(eL.Y-eK.Y)>20 then dq.
modeWhy=eL and'hauteur '..math.floor(eL.Y-eK.Y)or'sol pas charg\u{e9}'return end
eE.CFrame=CFrame.lookAt(eL,Vector3.new(eK.X,eL.Y,eK.Z))eA=eL end dq.modeWhy=
'tape'ey=ey%2+1 pcall(dr.Fire,dr,'combat/m1',ey)end)end function dq.raidClock()
local eu=e:get('zone')if eu~='Raid'and eu~='ChristmasRaid'then return end local
ev,ew,ex=pcall(function()local ev=c.Main.Hud.GamemodeViewer if not ev.Visible
then return end return tonumber(ev.Simple.Wave.Text.Value.Text:match('^(%d+)')),
tonumber(ev.Simple.Timer.Text.Value.Text:match('^(%d+)s$'))end)if ev then return
ew,ex end end do for eu,ev in{{'leaveStuck','Sortir si bloqu\u{e9}'},{
'bestPlace','Meilleur lieu'},{'lateDrink','Potions \u{e0} la fin'}}do local ew=
x(eq,(eu-1)*157,112,150,'',function()k[ev[1] ]=not k[ev[1] ]end)ew.TextSize=12
local ex=l.drawModes function l.drawModes()ex()l.flip(ew,ev[2],k[ev[1] ])end end
local eu,ev,ew,ex=0,0,nil,-100 task.spawn(function()while s.Parent do task.wait(
1)local ey,ez=dq.raidClock()if ey and ez and k.leaveStuck and not k.hold and not
dq.broken.raid then local eA=0 for eB,eC in ds.GetAllEnemies()do if eC._alive
and not eC._destroyed then eA+=eC._health or 0 end end local eB=os.clock()if ey
~=ew then ew=ey eu=eB ev=eA end if eA>ev then ev=eA eu=eB end if ez<=30 and eB-
eu>=15 and eA>0 and eA>(ev-eA)/(eB-eu)*ez*1.3 and eB-ex>30 and firesignal then
ex=eB dq.say('Vague '..ey..' impossible, je sors du raid')pcall(function()local
eC=c.Main.Confirmation if eC.Visible then return end firesignal(c.Main.Hud.
GamemodeViewer.Simple.Leave.Button.Activated)for eD=1,20 do task.wait(0.1)if eC.
Visible and eC.Popup.Title.Text:match('^Leave')then task.wait(0.3)firesignal(eC.
Popup.Buttons.Confirm.Button.Activated)return end end end)end else ew=nil end
end end)end et.AutomaticCanvasSize=Enum.AutomaticSize.Y local eu={}local ev={[''
]=r,join=o,start='78FF9A'}local ew={['']='Ignor\u{e9}',join='Auto rejoindre',
start='Auto lancer'}local function ex()return e:get('AutoGamemodes')or{}end
local function ey()for ez,eA in eu do eA.card:Destroy()end table.clear(eu)local
ez=e:get('Missions.Finished')or{}for eA,eB in es:GetOrdered(nil)do local eC=eB.
ReferenceZone and not require(ad.ZoneProgression):IsUnlocked(eB.ReferenceZone,ez
)local eD=t(et,0,0,467,86,'141A2C')az(eD,'2B3858',0.5)local eE=t(eD,12,12,62,62,
'0E1322','ImageLabel')eE.Image=eB.Icon or''eE:FindFirstChildOfClass('UICorner').
CornerRadius=UDim.new(0,10)local eF=w(eD,84,10,40,26,'',o,15)eF.FontFace=l.bold
w(eD,118,10,250,26,eB.Title,q,16)local eG=a4(eD,300,10,155,26,'',r,12)local eH=
t(eD,118,44,230,6,'232E45')local eI=t(eH,0,0,1,6,o)local eJ=x(eD,118,54,124,'',
function()end)if not eC then l.select(eJ,function()local eK={}for eL,eM in eB.
Modes do table.insert(eK,{ew[eM]or eM,eM})end return eK end,function(eK)pcall(er
.Fire,er,'autoGamemodes/setMode',eB.Id,eK)end)end eJ.TextSize=12 local eK if eB.
MaxProgress then eK=t(eD,250,54,102,30,'0E1322','TextBox')eK.PlaceholderText=
'Quitter \u{e0} '..tostring(eB.ProgressField)eK.FontFace=l.medium eK.
TextXAlignment=Enum.TextXAlignment.Left eK.Text=''eK.TextColor3=m(q)eK.
PlaceholderColor3=m(r)eK.TextSize=12 eK.ClearTextOnFocus=false j('UIPadding',eK,
{PaddingLeft=UDim.new(0,8)})eK.FocusLost:Connect(function()pcall(er.Fire,er,
'autoGamemodes/setLeave',eB.Id,tonumber(eK.Text)or 0)end)end local eL=x(eD,398,
48,30,'\u{25b2}',function()pcall(er.Fire,er,'autoGamemodes/move',eB.Id,-1)end)
local eM=x(eD,434,48,30,'\u{25bc}',function()pcall(er.Fire,er,
'autoGamemodes/move',eB.Id,1)end)eL.TextSize=12 eM.TextSize=12 if eC then eD.
BackgroundTransparency=0.5 eE.ImageTransparency=0.6 eG.Text='Verrouill\u{e9}'end
eu[eB.Id]={cfg=eB,card=eD,icon=eE,rank=eF,prog=eG,fill=eI,track=eH,modeBtn=eJ,
leave=eK,locked=eC}end end ey()function l.drawGames(ez)l.drawModes()local eA=ex(
)local eB,eC=eA.Order,{}local eD=0 for eE,eF in es:GetOrdered(eB)do if eu[eF.Id]
then eD+=1 eC[eF.Id]=eD end end for eE,eF in eu do eF.card.LayoutOrder=eC[eE]or
99 eF.rank.Text='#'..(eC[eE]or'-')if not eF.locked then local eG=(eA.Mode or{})[
eF.cfg.Id]or''eF.modeBtn.Text=ew[eG]or eG a5(eF.modeBtn,eG~='')eF.modeBtn.
TextColor3=m(ev[eG]or q)local eH=0 if eF.cfg.Id=='Raid'then eH=ez.Gamemodes.Raid
.BestWave or 0 elseif eF.cfg.Id=='ChristmasRaid'then eH=(ez.Gamemodes.
ChristmasRaid or{}).BestWave or 0 else eH=(ez.Gamemodes.Dungeon.Phases or{})[eF.
cfg.Title:match('^(%a+)')]or 0 end local eI=eF.cfg.MaxProgress or 50 eF.prog.
Text=(eF.cfg.ProgressField or'Record')..'  '..eH..' / '..eI eF.fill.Size=n(math.
clamp(230*eH/eI,2,230),6)if eF.leave and not eF.leave:IsFocused()then local eJ=(
eA.Leave or{})[eF.cfg.Id]eF.leave.Text=typeof(eJ)=='number'and tostring(eJ)or''
end end end end j('UIListLayout',et,{Padding=UDim.new(0,8),SortOrder=Enum.
SortOrder.LayoutOrder})j('UIPadding',et,{PaddingBottom=UDim.new(0,8)})do local
ez=cH[11]a8(ez,'Automatisation',
'R\u{e9}clame et \u{e9}quipe tout seul. R\u{e9}glages du jeu, partag\u{e9}s avec son menu.'
)local eA=require(d.Shared.Packages.Events)local eB={}for eC,eD in{{'autoRankup'
,'Mont\u{e9}e de rang','Rang up d\u{e8}s que le Power suffit'},{
'autoDailyRewards','R\u{e9}compenses quotidiennes',
'R\u{e9}clame la r\u{e9}compense du jour'},{'autoPlaytimeRewards',
'R\u{e9}compenses de temps','R\u{e9}clame les paliers de temps de jeu'},{
'autoAchievements','Succ\u{e8}s','R\u{e9}clame les succ\u{e8}s termin\u{e9}s'},{
'autoBattlepass','Battlepass','R\u{e9}clame les paliers du battlepass'},{
'autoClaimChests','Coffres','Ouvre les coffres pr\u{ea}ts'}}do local eE=t(ez,0,
58+(eC-1)*52,478,46,'141A2C')az(eE,'2B3858',0.5)w(eE,16,5,320,22,eD[2],q,15)w(eE
,16,26,330,18,eD[3],r,11)local eF=x(eE,360,8,104,'',function()pcall(eA.Fire,eA,
'settings/set',eD[1],e:get('Settings.'..eD[1])~=true)end)eB[eC]={key=eD[1],btn=
eF}end local eC=t(ez,0,370,478,46,'141A2C')az(eC,'2B3858',0.5)w(eC,16,5,320,22,
'Prestige',q,15)local eD=w(eC,16,26,330,18,'',r,11)local eE=x(eC,360,8,104,'',
function()dq.prestige=not dq.prestige end)local eF=require(ad.Player.LevelConfig
)function dq.doPrestige()local eG=require(d.Client.UI.InterfaceManager)local eH=
c.Main.Confirmation if not firesignal or eG:getDisplayingUi()or eH.Visible then
return false end local function eI()return e:get('LevelUp.Prestige')or 0 end
local eJ=eI()eG:openUi('Prestige')task.wait(1.5)local eK,eL=pcall(function()
firesignal(c.Main.Container.Prestige.Prestige.Button.Activated)for eK=1,40 do
task.wait(0.1)if eI()>eJ then break end if eH.Visible then task.wait(0.3)local
eL=false for eM,eN in eH:GetDescendants()do if eN:IsA('TextLabel')and eN.Text:
lower():find('prestige')then eL=true end end firesignal(eH.Popup.Buttons[eL and
'Confirm'or'Cancel'].Button.Activated)task.wait(2)break end end end)pcall(
function()eG:closeUi('Prestige')end)if not eK then error(eL,0)end return eI()>eJ
end task.spawn(function()while s.Parent do task.wait(10)local eG=dq.prestige and
e:get('LevelUp')if eG and(eG.Prestige or 0)<eF.MAX_PRESTIGE and eG.Level>=eF.
MAX_LEVEL+(eG.Prestige or 0)*eF.LEVELS_PER_PRESTIGE then local eH,eI=pcall(dq.
doPrestige)if eH and eI then dq.say('Prestige '..e:get('LevelUp.Prestige')..
' fait !')l.event(1,'Prestige fait')else l.event(3,
'Prestige pas pass\u{e9}, je r\u{e9}essaie'..(eH and''or' : '..tostring(eI)))
task.wait(50)end end end end)x(ez,0,424,234,
'\u{c9}quiper les meilleures \u{e9}p\u{e9}es',function()pcall(eA.Fire,eA,
'swords/equipBest')end)x(ez,244,424,234,'Rang up maintenant',function()pcall(eA.
Fire,eA,'rankup/power')end)function l.drawAuto(eG)local eH=eG.LevelUp or{}local
eI=eH.Prestige or 0 l.flip(eE,'',dq.prestige)eD.Text=eI>=eF.MAX_PRESTIGE and
'Prestige maximum atteint'or'D\u{e8}s le niveau '..eF.MAX_LEVEL+eI*eF.
LEVELS_PER_PRESTIGE..' (tu es '..tostring(eH.Level)..') : repart au niveau 1'for
eJ,eK in eB do local eL=(eG.Settings or{})[eK.key]==true l.flip(eK.btn,'',eL)end
end end do local ez=cH[12]a8(ez,'Invocation',
'Invoque et auto-fuse tes champions par zone.')local eA=require(d.Shared.
Packages.Events)local eB=require(ad.Player.ChampionsGachaConfig)local eC=
require(d.Client.UI.ChampionsManager)local eD=require(ad.Player.ChampionsConfig)
local eE=eD.AUTO_FUSE_TARGET_LIMIT or 3 local eF=require(ad.Zones).Directory
local eG={}for eH,eI in eB.Zones do local eJ=eF[eH]table.insert(eG,{key=eH,name=
eJ and eJ.DisplayName or eH,order=eJ and eJ.Order or 50,cost=eI.Cost,champs=eI.
Champions})end table.sort(eG,function(eH,eI)return eH.order==eI.order and eH.key
<eI.key or eH.order<eI.order end)local eH={zi=1,cards={},track={},auto=false,
clock=0}local function eI()local eJ=eG[eH.zi]pcall(eA.Fire,eA,'champions/spin',
'single',eJ.key)end local eJ=x(ez,0,50,344,'',function()end)l.select(eJ,function
()local eK={}for eL,eM in eG do eK[eL]={eM.name,eL}end return eK end,function(eK
)eH.zi=eK eH.auto=false end)x(ez,352,50,126,'Menu du jeu',function()local eK=eG[
eH.zi]local eL=pcall(function()require(d.Client.UI.InterfaceManager):openUi(eK.
key=='christmasvillage'and'ChampionsSummonChristmas'or'ChampionsSummon',nil,{
Zone=eK.key})end)if eL then u.Visible=false end end)local eK=x(ez,0,86,234,
'Invoquer \u{d7} 1',function()eI()end)l.primary(eK)local eL=x(ez,244,86,234,'',
function()eH.auto=not eH.auto end)local eM={Mythic=true,Secret=true}local 
function eN(eO)local eP=e:get()local eQ=eP.ChampionAutoActions or{}local eR for
eS,eT in eP.Equipped.Champions or{}do local eU=eT and eP.Inventory.Champions[eS]
if eU then eR=math.min(eR or math.huge,eD.GetEffectiveMultiplier(eP,eU))end end
local function eS(eT)if not eR then return true end local eU,eV=pcall(eD.
GetEffectiveMultiplier,eP,{Id=eT,Level=1,Exp=0})return eU and eV>eR end for eT,
eU in eG do for eV,eW in eU.champs do local eX=eW.Drop if eX then local eY=(eM[
eW.Rarity and eW.Rarity.Name]or eS(eX.Id))and'Lock'or'Fuse'if eQ[eX.Id]~=eY then
pcall(eA.Fire,eA,'champions/setAutoAction',eX.Id,eY)end end end end local eT=eO
and{key=eO}or eG[eH.zi]local eU={}for eV,eW in eP.Inventory.Champions or{}do if
eD.CanReceiveAutoFuse(eW,eT.key)then table.insert(eU,{guid=eV,mult=eD.
GetEffectiveMultiplier(eP,eW)})end end table.sort(eU,function(eV,eW)return eV.
mult>eW.mult end)local eV={}for eW=1,eE do eV[eW]=eU[eW]and eU[eW].guid or false
end pcall(eA.Fire,eA,'champions/setAutoFuseTargets',eV,eT.key)end dq.fuse=eN
local eO=x(ez,0,120,234,'',function()eH.autoEquip=not eH.autoEquip if eH.
autoEquip then pcall(eC.EquipBest)end end)local eP=x(ez,244,120,234,'',function(
)eH.autoFuse=not eH.autoFuse if eH.autoFuse then pcall(eN)end end)_(game:
GetService('RunService').Heartbeat,function(eQ)eH.eqClock=(eH.eqClock or 0)+eQ
if eH.eqClock<3 then return end eH.eqClock=0 if eH.autoEquip then pcall(eC.
EquipBest)end if eH.autoFuse then pcall(eN)end end)_(game:GetService(
'RunService').Heartbeat,function(eQ)if not(eH.auto and cD.Visible and ez.Visible
)then return end eH.clock+=eQ if eH.clock<0.4 then return end eH.clock=0 local
eR=eG[eH.zi]local eS=eR.cost and eR.cost.Amount or 0 local eT=eR.cost and eR.
cost.Type if eT and(e:get(eT)or 0)>=eS then eI()end end)local eQ=x(ez,0,154,478,
'',function()pcall(eA.Fire,eA,'settings/set','showGachaDrops',e:get(
'Settings.showGachaDrops')==false)end)local eR=w(ez,0,190,478,20,'',cA,12)local
eS=a6(ez,212,262)local eT={'','Fuse','Lock','Sell'}local eU={Fuse=o,Lock=
'7FC4FF',Sell='F4C579'}local eV={Fuse='Fuse',Lock='Garder',Sell='Vendre'}local
eW function l.drawSummon(eX)local eY=eG[eH.zi]eJ.Text=eY.name local eZ=eY.cost
and eY.cost.Amount or 0 local e_=eY.cost and eY.cost.Type local e0=e_ and(eX[e_]
or 0)or 0 local e1=eZ>0 and math.floor(e0/eZ)or 0 local e2=os.clock()local e3=eH
.track[e_]local e4 if e3 and e0>=e3.have then local e5=e2-e3.t0 if e5>=5 then e4
=(e0-e3.have)/e5*3600 end else eH.track[e_]={have=e0,t0=e2}end local e5=eH.auto
and eZ>0 and e0<eZ l.flip(eL,e5 and'Auto  \u{b7}  attend la monnaie'or
'Invocation auto',eH.auto)local e6=(eX.Settings or{}).showGachaDrops==false l.
flip(eQ,"Masquer l'animation d'invocation",e6)l.flip(eO,
'\u{c9}quiper les meilleurs',eH.autoEquip)l.flip(eP,'Fusion auto',eH.autoFuse)
local e7=e4 and eZ>0 and e4/eZ or nil eR.Text=ac(e0)..' '..tostring(e_)..
'    \u{b7}    '..ac(eZ)..' / invocation    \u{b7}    '..e1..' restantes'..(e7
and('    \u{b7}    '..math.floor(e7)..' / h')or'')if eW~=eY.key then eW=eY.key
for e8,e9 in eS:GetChildren()do if e9:IsA('GuiObject')then e9:Destroy()end end
eH.cards={}local e8=0 for e9,fa in eY.champs do local fb=fa.Drop if fb then e8+=
1 local fc='A5ABBE'local fd=fa.Rarity if fd and typeof(fd.CustomColorSequence)==
'ColorSequence'then local fe=fd.CustomColorSequence.Keypoints local ff=fe[math.
ceil(#fe/2)].Value fc=string.format('%02X%02X%02X',ff.R*255,ff.G*255,ff.B*255)
end local fe=t(eS,2+((e8-1)%3)*156,2+((e8-1)//3)*132,148,124,'141A2C')az(fe,fc,
0.2).Thickness=1.6 local ff=t(fe,50,22,48,48,fc,'ImageLabel')ff.
BackgroundTransparency=0.82 ff.Image=fb.Icon or''local fg=w(fe,4,5,140,14,string
.upper(tostring(fd and fd.Name or'')),fc,10)fg.TextXAlignment=Enum.
TextXAlignment.Center fg.FontFace=l.bold local fh=w(fe,4,72,140,18,fb.Name or fb
.Id,fc,12)fh.TextXAlignment=Enum.TextXAlignment.Center local fi=x(fe,10,92,128,
'',function()local fi=(e:get('ChampionAutoActions')or{})[fb.Id]or''local fj=
table.find(eT,fi)or 1 pcall(eA.Fire,eA,'champions/setAutoAction',fb.Id,eT[fj%#eT
+1])end)fi.TextSize=12 fi.Size=n(128,25)eH.cards[e8]={id=fb.Id,btn=fi}end end eS
.CanvasSize=n(0,math.ceil(e8/3)*132)end local e8=eX.ChampionAutoActions or{}for
e9,fa in eH.cards do local fb=e8[fa.id]or''fa.btn.Text=fb==''and'Toucher : Fuse'
or eV[fb]fa.btn.BackgroundColor3=m(eU[fb]or'232E45')fa.btn.
BackgroundTransparency=fb==''and 0.4 or 0.84 fa.btn.TextColor3=m(eU[fb]or r)end
end end do local ez=cH[14]a8(ez,'Marchand',
"Coche ce que SGHub ach\u{e8}te \u{e0} chaque stock, et ce qu'il boit pour toi."
)local eA=require(ad.Player.MerchantConfig)local eB=require(ad.Items).Directory
local eC=require(d.Client.UI.InterfaceManager)local eD=game:GetService(
'HttpService')local eE='Pulse-'..b.UserId..'.json'local eF,eG=pcall(function()
return eD:JSONDecode(readfile(eE))end)if not eF or type(eG)~='table'then eG={}
end k.merch=type(eG.merch)=='table'and eG.merch or k.merch or{}k.drink=type(eG.
drink)=='table'and eG.drink or k.drink or{}dq.prog=eG.prog==true dq.progEquip=eG
.equip==true dq.noSpend=eG.noSpend==true dq.summon=eG.summon==true dq.started=eG
.started==true dq.modes=eG.modes==true dq.hunter=eG.hunter==true dq.prestige=eG.
prestige==true if type(eG.farm)=='table'then for eH,eI in{'on','quests','ach',
'bpq'}do dq[eI]=eG.farm[eI]==true end if type(eG.farm.picked)=='table'then for
eH,eI in eG.farm.picked do if type(eH)=='string'and eI==true then dq.picked[eH]=
true end end end end local eH={on=eG.on==true,use=eG.use==true,status='',tried={
},cells={},drinks={},nextUse=0}aa.merchant=eH local function eI(eJ,eK)return(eK.
CurrencyIsItem and eJ.Inventory.Items[eK.Currency]or not eK.CurrencyIsItem and
eJ[eK.Currency])or 0 end local function eJ(eK,eL)local eM=eA.GetRestockId(eL,
workspace:GetServerTimeNow())local eN=eK.Merchant or{}local eO=(eN.Restocks or{}
)[eL]==eM and(eN.Bought or{})[eL]or{}local eP={}for eQ,eR in eA.GetStock(eL,eM)
do if eR.Stock then eP[eR.Item]={slot=eQ,cost=eR.Cost,amount=eR.Amount,left=eR.
Stock-(eO[eQ]or eO[tostring(eQ)]or 0)}end end return eP,eM end local function eK
(eL,eM)local eN=os.clock()while os.clock()-eN<eL do if eM()then return true end
task.wait(0.1)end return false end local function eL(eM)firesignal(eM.Activated)
end local function eM(eN)return(eN:gsub('\u{a0}',' '):gsub('%s+',' '):gsub('^ ',
''):gsub(' $',''))end local function eN(eO)return(eM(eO):gsub('^%d+x ',''))end
local eO local function eP()local eQ=c.Main for eR,eS in{'Inventory','Merchant',
'AmountSelector'}do if not eQ.Container:FindFirstChild(eS)then return true end
end local eR,eS=eQ.Container.AmountSelector,eQ.Confirmation if not eR.Visible
and not eS.Visible then eO=nil return false end eO=eO or os.clock()if os.clock()
-eO>15 then if eS.Visible then eL(eS.Popup.Buttons.Cancel.Button)end if eR.
Visible then eL(eR.Buttons.Close.Button)end eO=nil end return true end local 
function eQ(eR)return k.giftTo~=nil and eR.GiftingUser.Visible and eR.
GiftingUser.Text:lower():find('(@'..k.giftTo:lower()..')',1,true)~=nil end local 
function eR(eS)if eQ(eS)then return true end local eT=eS.GiftSelection if eS.
GiftingUser.Visible then eL(eS.Gift.Button)if not eK(2,function()return not eS.
GiftingUser.Visible end)then return false end end if not eT.Visible then eL(eS.
Gift.Button)end local eU if eK(4,function()eU=k.giftTo and eT.Gift.List.Scroll:
FindFirstChild(k.giftTo:lower())return eT.Visible and eU end)then eL(eU.Button)
end local eV=eK(3,function()return eQ(eS)end)if eT.Visible then eL(eT.Close)end
return eV end local function eS(eT,eU,eV,eW,eX)local eY=c.Main.Container local
eZ,e_=eY.Merchant,eY.AmountSelector if not eZ.Visible then eC:openUi('Merchant')
if not eK(4,function()return eZ.Visible end)then return false end task.wait(0.6)
end eL(eZ.Tabs[eT].Button)local e0 if not eK(3,function()e0=eZ.Area.List:
FindFirstChild(tostring(eV.slot))return eZ.Header.Title.Text==eA.Shops[eT].Title
and e0 and eN(e0.Button.Group.Title.Text)==eM(eB[eU].DisplayName)end)then return
false end local e1=c.Main.Confirmation local e2=eM(eB[eU].DisplayName)local e3=
eI(e:get(),eA.Shops[eT])local function e4()local e5=eJ(e:get(),eT)[eU]return e5
and e5.left<eV.left or eX and eI(e:get(),eA.Shops[eT])<=e3-eV.cost end local 
function e5()if eX then return eQ(eZ)end return eH.on and not eZ.GiftingUser.
Visible end if eX and not eR(eZ)then eH.status='Cadeau : '..tostring(k.giftTo)..
' introuvable dans la liste'return false end if not e5()then return false end
eL(e0.Button)if not eK(3,function()return e_.Visible or e1.Visible or e4()end)
then return false end if e_.Visible then task.wait(0.3)eL(e_.Quick.Max.Button)
task.wait(0.3)local e6=eN(e_.Title.Text)local e7=e6==e2 or e6==e2..' x'..eV.
amount if not e5()or not e7 or eA.GetRestockId(eT,workspace:GetServerTimeNow())
~=eW then eL(e_.Buttons.Close.Button)return false end eL(e_.Buttons.Confirm.
Button)end if eA.Shops[eT].ConfirmPurchase and not e4()then if not eK(3,function
()return e1.Visible end)then return false end task.wait(0.3)local e6=e1:
FindFirstChild('Description',true)e6=e6 and{Text=eM(e6.Text)}if eX then l.event(
3,'Cadeau : '..(e6 and e6.Text or'?'))end local e7=eX and a:FindFirstChild(k.
giftTo)local e8=e6 and(eX and e6.Text:match('^Gift ')and e6.Text:find(e2,1,true)
and e7 and(e6.Text:find(' to '..eM(e7.DisplayName)..' for ',1,true)or e6.Text:
find(' to '..e7.Name..' for ',1,true))or e6.Text:match('^Buy ')and(e6.Text:find(
' '..e2..' for ',1,true)or e6.Text:find(' '..e2..' x'..eV.amount..' for ',1,true
)))if not e5()or not e8 then eL(e1.Popup.Buttons.Cancel.Button)return false end
eL(e1.Popup.Buttons.Confirm.Button)end return eK(5,e4)end local function eT()
local eU=c.Main.Container.Merchant local eV,eW,eX=eU.Visible,false,false for eY,
eZ in eH.on and eA.ORDER or{}do if eZ=='BlackMarket'and k.giftTo then continue
end local e_=eA.IsUnlocked(eZ,e:get('Missions.Finished')or{})if not e_ and next(
k.merch[eZ])then eX=true end for e0 in e_ and k.merch[eZ]or{}do local e1=e:get()
local e2,e3=eJ(e1,eZ)local e4=e2[e0]local e5=eZ..e0..e3 if eH.on and e4 and e4.
left>0 and not eH.tried[e5]then if eI(e1,eA.Shops[eZ])<e4.cost then eW=true else
local e6=eB[e0].DisplayName eH.status='Achat : '..e6 local e7,e8=pcall(eS,eZ,e0,
e4,e3)if e7 and e8 then local e9=eJ(e:get(),eZ)[e0]eH.status='Achet\u{e9} : '..
e6..' \u{d7} '..(e4.left-(e9 and e9.left or 0))*e4.amount l.event(3,eH.status)
else eH.tried[e5]=true eH.status='Achat rat\u{e9} : '..e6..
', je r\u{e9}essaie au prochain stock'l.event(3,eH.status)local e9=c.Main.
Container.AmountSelector if e9.Visible then eL(e9.Buttons.Close.Button)end local
fa=c.Main.Confirmation if fa.Visible then eL(fa.Popup.Buttons.Cancel.Button)end
end task.wait(0.5)end end end end local eY,eZ='BlackMarket','PotionPower2'if k.
giftTo and not eA.IsUnlocked(eY,e:get('Missions.Finished')or{})then eX=true
elseif k.giftTo then local e_,e0=eJ(e:get(),eY)local e1,e2=e_[eZ],'gift'..e0 if
e1 and e1.left>0 and(eH.tried[e2]or 0)<3 then if not a:FindFirstChild(k.giftTo)
then eH.status=k.giftTo.." n'est pas dans ce serveur"elseif eI(e:get(),eA.Shops[
eY])<e1.cost then eW=true else local e3,e4=eB[eZ].DisplayName,e1.left eH.status=
'Cadeau pour '..k.giftTo..'\u{2026}'local e5,e6=pcall(eS,eY,eZ,e1,e0,true)if e5
and e6 then local e7=eJ(e:get(),eY)[eZ]eH.status='Offert \u{e0} '..k.giftTo..
' : '..e3..' \u{d7} '..math.max(1,e4-(e7 and e7.left or 0))*(e1.amount or 1)dq.
say(eH.status)else eH.tried[e2]=(eH.tried[e2]or 0)+1 if not e5 then eH.lastError
=os.date('%H:%M:%S ')..'cadeau : '..tostring(e6)end if not eH.status:find(
'introuvable')then eH.status='Cadeau rat\u{e9}, je r\u{e9}essaie'end local e7,e8
=c.Main.Container.AmountSelector,c.Main.Confirmation if e8.Visible then eL(e8.
Popup.Buttons.Cancel.Button)end if e7.Visible then eL(e7.Buttons.Close.Button)
end end l.event(3,eH.status)task.wait(0.5)if eU.GiftingUser.Visible then eL(eU.
Gift.Button)end end end end if not eV and eU.Visible then eL(eU.Close)end if eW
and not eH.status:find('adeau')and not eH.status:find('Offert')then eH.status=
"Pas assez de monnaie, j'attends"elseif eX and eH.status==''then eH.status=
'Black Market verrouill\u{e9} (mission \u{e0} finir)'end end local function eU(
eV)local eW,eX=c.Main.Container.Inventory,c.Main.Container.AmountSelector local
eY=c.Popups.ItemPopup local eZ=eM(eB[eV].DisplayName)local e_=e:get().Inventory.
Items[eV]or 0 if not eW.Visible then eC:openUi('Inventory')if not eK(4,function(
)return eW.Visible end)then return false end task.wait(0.6)end eL(eW.Tabs.Scroll
.Consumables.Button)local e0 if not eK(3,function()e0=eW.List.Scroll:
FindFirstChild(eV)return e0~=nil end)then return false end task.wait(0.3)eL(e0.
Button)if not eK(3,function()if not eY.Visible then return false end for e1,e2
in eY:GetDescendants()do if e2:IsA('TextLabel')and e2.Name=='Title'and eM(e2.
Text)==eZ then return true end end return false end)then return false end eL(eY.
Action.Button)local function e1()return(e:get().Inventory.Items[eV]or 0)<e_ end
if not eK(3,function()return eX.Visible or e1()end)then return false end if eX.
Visible then task.wait(0.3)if not eH.use or eM(eX.Title.Text)~=eZ or eX.Amount.
Text~='1x'then eL(eX.Buttons.Close.Button)return false end eL(eX.Buttons.Confirm
.Button)end return eK(5,e1)end local function eV()if os.clock()<eH.nextUse then
return end local eW,eX=dq.raidClock()local eY=eX and eX<=40 local eZ,e_={},{}for
e0,e1 in am do if(al:GetRemaining(e1._id)or 0)>3 or al:IsWaiting(e1._id)then e_[
e1.Stat]=true end local e2=k.lateDrink and(e1.Stat=='Damage'or e1.Stat=='Divine'
)and not eY if not e2 and k.drink[e1._id]and(e:get().Inventory.Items[e1._id]or 0
)>0 and(not eZ[e1.Stat]or e1.Tier>eZ[e1.Stat].Tier)then eZ[e1.Stat]=e1 end end
local e0=c.Main.Container.Inventory local e1=e0.Visible for e2,e3 in eZ do if eH
.use and not e_[e2]then local e4,e5=pcall(eU,e3._id)local e6=e4 and e5 eH.status
=(e6 and'Bue : 'or'Pas pu boire : ')..e3.DisplayName l.event(3,eH.status)if not
e6 then eH.nextUse=os.clock()+60 local e7,e8=c.Main.Container.AmountSelector,c.
Popups.ItemPopup if e7.Visible then eL(e7.Buttons.Close.Button)end if e8.Visible
then eL(e8.Close.Button)end end task.wait(0.5)end end if not e1 and e0.Visible
then eL(e0.Close)end end local function eW(eX)if not firesignal then eH.status=
"Ton ex\u{e9}cuteur n'a pas firesignal, impossible"return end eH[eX]=not eH[eX]
eH.status=''eH.nextUse=0 table.clear(eH.tried)end local eX=x(ez,0,58,150,'',
function()eW('on')end)local eY=x(ez,158,58,150,'',function()eW('use')end)local 
function eZ(e_)table.clear(k.drink)for e0,e1 in eH.pools do table.clear(k.merch[
e0])for e2 in e1 do if e_ and eB[e2].Stat==e_ then k.merch[e0][e2]=true k.drink[
e2]=true end end end end x(ez,316,58,86,'Que Power',function()eZ('Power')end)x(
ez,410,58,68,'Aucune',function()eZ()end)local e_=w(ez,0,94,478,22,'',cA,12)eH.
pools={}local e0={}for e1,e2 in eA.Shops do k.merch[e1]=k.merch[e1]or{}local e3=
{}local function e4(e5)for e6,e7 in e5 do if type(e7)=='table'then e4(e7)end for
e8,e9 in{e6,e7}do if type(e9)=='string'and e9:match('^Potion')and eB[e9]and eB[
e9].Stat then e3[e9]=true e0[e9]=true end end end end e4(e2.Pools)eH.pools[e1]=
e3 end local e1={}for e2 in e0 do table.insert(e1,e2)end table.sort(e1,function(
e2,e3)local e4,e5=eB[e2].Stat=='Power',eB[e3].Stat=='Power'if e4~=e5 then return
e4 end return e2<e3 end)local e2=x(ez,0,116,152,'',function()end)e2.Size=n(152,
24)e2.TextSize=11 l.select(e2,function()local e3={{'Offrir \u{e0} : personne',
nil}}for e4,e5 in a:GetPlayers()do if e5~=b then table.insert(e3,{
'Offrir \u{e0} : '..e5.Name,e5.Name})end end return e3 end,function(e3)k.giftTo=
e3 table.clear(eH.tried)end)local e3={}for e4,e5 in eA.ORDER do e3[e5]=w(ez,160+
(e4-1)*102,118,100,22,'',r,11)end w(ez,364,118,100,22,'Boire',r,11)local e4=a6(
ez,144,298)e4.CanvasSize=n(0,#e1*48)for e5,e6 in e1 do local e7=t(e4,0,(e5-1)*48
,468,42,'141A2C')az(e7,'2B3858',0.5)w(e7,12,3,144,20,eB[e6].DisplayName,q,14)w(
e7,12,22,144,17,eB[e6].Short or'',r,11)for e8,e9 in eA.ORDER do if eH.pools[e9][
e6]then local fa=x(e7,160+(e8-1)*102,6,98,'',function()k.merch[e9][e6]=not k.
merch[e9][e6]or nil end)fa.TextSize=11 table.insert(eH.cells,{b=fa,shop=e9,id=e6
})end end local e8=x(e7,364,6,98,'',function()k.drink[e6]=not k.drink[e6]or nil
end)e8.TextSize=11 table.insert(eH.drinks,{b=e8,id=e6})end function l.
drawMerchant(e5)l.flip(eX,'Achat auto',eH.on)l.flip(eY,'Boire auto',eH.use)e2.
Text='Offrir \u{e0} : '..(k.giftTo or'personne')for e6,e7 in eH.drinks do local
e8=al:GetRemaining(e7.id)or 0 e7.b.Text=(k.drink[e7.id]and'\u{2713} 'or'')..(e8>
0 and ap(e8)or ac(e5.Inventory.Items[e7.id]or 0)..' en sac')a5(e7.b,k.drink[e7.
id]==true)end local e6=workspace:GetServerTimeNow()e_.Text=
'Nouveau stock : Gold '..ap(math.ceil(eA.GetTimeLeft('Merchant',e6)))..
' \u{b7} Diamants '..ap(math.ceil(eA.GetTimeLeft('BlackMarket',e6)))..(eH.status
~=''and'   \u{b7}   '..eH.status or'')local e7={}for e8,e9 in eA.ORDER do e7[e9]
=eJ(e5,e9)local fa=eA.Shops[e9]e3[e9].Text=ac(eI(e5,fa))..' '..(fa.CurrencyName
=='Gold Bars'and'Gold'or'Diamants')end for e8,e9 in eH.cells do local fa=k.merch
[e9.shop][e9.id]==true local fb=e7[e9.shop][e9.id]e9.b.Text=(fa and'\u{2713} 'or
'')..(fb and(fb.left>0 and fb.left..' \u{e0} '..ac(fb.cost)or'\u{c9}puis\u{e9}')
or'Pas en stock')a5(e9.b,fa)end end local e5 task.spawn(function()while s.Parent
do local e6=eD:JSONEncode({ui={style=k.style,tint=k.tint,fade=k.fade,curve=k.
curve,plain=k.plain,hud=k.hud,zoom=k.zoom,orb=k.orb,chip=k.chip,cam=k.cam,hook=k
.hook,hookFor=k.hookFor,eco=k.eco,profile=k.profile,rateBy=k.rateBy,hold=k.hold,
leaveStuck=k.leaveStuck,bestPlace=k.bestPlace,skipped=k.skipped,lateDrink=k.
lateDrink,hudShow=k.hudShow,gameVersion=k.gameVersion,giftTo=k.giftTo,rushModes=
k.rushModes,basics=k.basics,xmasAt=k.xmasAt,key=k.key.Name},farm={on=dq.on==true
,quests=dq.quests==true,ach=dq.ach==true,bpq=dq.bpq==true,picked=dq.picked},
modes=dq.modes==true,hunter=dq.hunter==true,prestige=dq.prestige==true,prog=dq.
prog==true,equip=dq.progEquip==true,noSpend=dq.noSpend==true,summon=dq.summon==
true,started=dq.started==true,on=eH.on,use=eH.use,merch=k.merch,drink=k.drink})
if e6~=e5 then e5=e6 pcall(writefile,eE,e6)end local e7=k.giftTo and not k.hold
and firesignal if(eH.on or eH.use or e7)and not dq.broken.shop and not eP()then
local e8,e9=pcall(function()if eH.on or e7 then eT()end if eH.use then eV()end
end)if not e8 then eH.status='Erreur, je r\u{e9}essaie'eH.lastError=os.date(
'%H:%M:%S ')..tostring(e9)l.event(3,'Marchand : '..tostring(e9))end end task.
wait(5)end end)end do local ez=game:GetService('HttpService')local eA=require(ad
.Gamemodes.Dungeon)local eB={'facile','moyen','difficile'}local eC=request or
http_request dq.alert=nil k.hookFor=type(k.hookFor)=='table'and k.hookFor or{
stuck=true,rare=true,world=true}local eD={}function dq.tell(eE,eF)if k.hook and
eC and(eE=='test'or k.hookFor[eE])and#eD<10 then table.insert(eD,(k.anon and''or
'**'..b.Name..'** : ')..eF)end end local eE=''task.spawn(function()while s.
Parent do local eF=eD[1]if eF and k.hook then table.remove(eD,1)local eG,eH=
pcall(eC,{Url=k.hook,Method='POST',Headers={['Content-Type']='application/json'}
,Body=ez:JSONEncode({username='SGHub',content=eF,allowed_mentions={parse={}}})})
local eI=eG and type(eH)=='table'and eH.StatusCode or 0 eE=eI>=200 and eI<300
and'Dernier message envoy\u{e9} \u{e0} '..os.date('%H:%M')or
'Discord a refus\u{e9} le message ('..tostring(eI)..'), v\u{e9}rifie le lien'end
task.wait(3)end end)local eF=w(l.chip,14,92,204,16,'',r,11)l.chip.Size=n(232,114
)local function eG()local eH=math.floor(workspace:GetServerTimeNow())%3600 local
eI,eJ for eK,eL in eA.PHASES do for eM,eN in eL.START_TIMES do local eO=(eN*60-
eH)%3600 if 3600-eO<eA.JOIN_TIME then return'Donjon '..(eB[eK]or eL.Name)..
' ouvert'end if not eI or eO<eI then eI,eJ=eO,eB[eK]or eL.Name end end end
return eI and string.format('Donjon %s dans %02d:%02d',eJ,eI//60,eI%60)or''end
local eH=x(l.chip,14,112,204,'',function()dq.pause(not k.hold)end)eH.Size=n(204,
24)eH.TextSize=12 l.chip.Size=n(232,144)local eI=x(u,160,20,118,'',function()dq.
pause(not k.hold)end)eI.Name='CutAll'eI.TextSize=12 eI.ZIndex=20 function l.
drawCut()eI.Visible=aQ.Visible eI.Text=k.hold and'Tout rallumer'or'Tout couper'l
.bind(eI,'BackgroundColor3',k.hold and'1F5A47'or'6B2338')end _(aQ:
GetPropertyChangedSignal('Visible'),l.drawCut)l.drawCut()local eJ={'on','prog',
'bpq','quests','ach','modes','hunter'}function dq.pause(eK)if eK==(k.hold~=nil)
then return end local eL=aa.merchant if eK then local eM={farm={},gm={},buy=eL.
on,use=eL.use}for eN,eO in eJ do eM.farm[eO]=dq[eO]==true dq[eO]=false end for
eN,eO in(e:get('AutoGamemodes')or{}).Mode or{}do if eO~=''then eM.gm[eN]=eO end
end eL.on=false eL.use=false k.hold=eM dq.pin=nil dq.spot=nil dq.target=nil dq.
eyeOff()else local eM=k.hold k.hold=nil for eN,eO in eJ do if eM.farm[eO]then dq
[eO]=true end end eL.on=eL.on or eM.buy eL.use=eL.use or eM.use dq.progGoal=dq.
prog and dQ()or nil end local eM=eK and k.hold.gm or nil dq.gmQueue=dq.gmQueue
or{}if eK then for eN in eM do dq.gmQueue[eN]=''end else for eN,eO in dq.
heldModes or{}do dq.gmQueue[eN]=eO end end dq.heldModes=eM dq.fresh=true l.
drawCut()dq.say(eK and'Pause : tout est arr\u{ea}t\u{e9}'or'Reprise')end dq.
heldModes=k.hold and k.hold.gm task.spawn(function()local eK while s.Parent do
task.wait(2)if dq.prog and not eK then u.Visible=false end eK=dq.prog end end)
local eK={'autoRankup','autoAttack','autoClick','autoAbilities',
'autoStatsOnEquipBest','autoEquipAccessory','autoEquipAvatar','autoAchievements'
,'autoDailyRewards','autoPlaytimeRewards','autoBattlepass','autoClaimChests',
'autoDailyQuest'}function dq.basics()if not dq.prog or k.basics then return end
for eL=1,3 do local eM=0 for eN,eO in eK do if(e:get('Settings')or{})[eO]==false
then eM+=1 pcall(dr.Fire,dr,'settings/set',eO,true)task.wait(0.4)end end if eM==
0 then break end task.wait(1)end local eL=require(d.Client.UI.InterfaceManager)
if firesignal and next(e:get('LevelUp.Auto')or{})==nil then if eL:
getDisplayingUi()then return end local eM=c.Main.Container.Stats eL:openUi(
'Stats')task.wait(1.2)local eN=eM.List:FindFirstChild('Power')if eN then
firesignal(eN.Controls.Auto.Button.Activated)task.wait(1)end pcall(function()eL:
closeUi('Stats')end)end dq.say('R\u{e9}glages auto du jeu allum\u{e9}s')k.basics
=true end task.spawn(function()while s.Parent do task.wait(5)local eL,eM=pcall(
dq.basics)if not eL then l.event(3,'R\u{e9}glages auto : '..tostring(eM))end end
end)function dq.inbox()local eL=require(d.Client.UI.InterfaceManager)if not
firesignal or eL:getDisplayingUi()then return false end local eM=c.Main.
Container.Inbox local function eN()local eO=0 for eP,eQ in eM.box.List.Scroll:
GetChildren()do local eR=eQ:FindFirstChild('Button')if eR and eQ.Visible and eR:
FindFirstChild('Status')and eR.Status.Text~='Claimed'then eO+=1 end end return
eO end local eO=e:get('Diamond')or 0 eL:openUi('Inbox')task.wait(1.5)local eP,eQ
=pcall(function()local eP=eN()if eP==0 then return end firesignal(eM.box.Buttons
.Claim.Button.Activated)task.wait(3)if eN()<eP then dq.say(
'Bo\u{ee}te de r\u{e9}ception r\u{e9}cup\u{e9}r\u{e9}e : +'..math.max(0,(e:get(
'Diamond')or 0)-eO)..' diamants')end end)pcall(function()eL:closeUi('Inbox')end)
if not eP then error(eQ,0)end return true end task.spawn(function()local eL
while s.Parent do if not eL or dq.prog and os.clock()-eL>1800 then local eM,eN=
pcall(dq.inbox)if not eM then l.event(3,'Bo\u{ee}te de r\u{e9}ception : '..
tostring(eN))end if not eM or eN then eL=os.clock()end end task.wait(5)end end)
function dq.rush()local eL=(e:get('Missions.Finished')or{}).
BlackMarketSorceryAcademy_1 dq.gmQueue=dq.gmQueue or{}if dq.prog and k.giftTo
and not eL then local eM=(e:get('AutoGamemodes')or{}).Mode or{}if not k.
rushModes then k.rushModes={}for eN,eO in require(ad.AutoGamemodesConfig):
GetOrdered(nil)do k.rushModes[eO.Id]=eM[eO.Id]or''end dq.say(
'Direction la qu\u{ea}te du marchand : raids en pause')end local eN=(e:get(
'Missions.OnGoing')or{}).BlackMarketSorceryAcademy_1 for eO,eP in require(ad.
AutoGamemodesConfig):GetOrdered(nil)do local eQ=eN and eP.Id:match('^Dungeon')
and dJ(eP.ReferenceZone)and'join'or eP.Id=='ChristmasRaid'and dq.needTeam()and
'join'or''if(eM[eP.Id]or'')~=eQ then dq.gmQueue[eP.Id]=eQ end end elseif k.
rushModes and not k.hold then for eM,eN in k.rushModes do dq.gmQueue[eM]=eN end
k.rushModes=nil dq.say(eL and'Black Market ouvert : raids remis'or'Raids remis')
end end task.spawn(function()while s.Parent do task.wait(5)local eL,eM=pcall(dq.
rush)if not eL then l.event(3,'Qu\u{ea}te du marchand : '..tostring(eM))end end
end)task.spawn(function()while s.Parent do task.wait(0.4)for eL,eM in dq.gmQueue
or{}do if(((e:get('AutoGamemodes')or{}).Mode or{})[eL]or'')==eM then dq.gmQueue[
eL]=nil else pcall(dr.Fire,dr,'autoGamemodes/setMode',eL,eM)task.wait(0.6)end
end end end)_(h.InputBegan,function(eL,eM)if not eM and eL.KeyCode==Enum.KeyCode
.F6 and not h:GetFocusedTextBox()then dq.pause(not k.hold)end end)local eL,eM=-
100,nil local function eN()local eO=dq.raidClock()if not eO then eM=nil eL=-100
return end if os.clock()-eL>5 then eL=os.clock()local eP,eQ,eR=pcall(function()
return l.raidReach(ao(),1)end)eM=eP and(eR>1 and'seul max \u{2248} '..eQ..
' \u{b7} '..eR..' j'or'max \u{2248} '..eQ)or nil end return'Vague '..eO..(eM and
' \u{b7} '..eM or'')end local eO local function eP(eQ)local eR=s:FindFirstChild(
'AskMobs')local eS for eT,eU in dq.zones do if eU.key==eQ then eS=eU.mobs end
end local eT=eS and#eS>0 and dq.on and not dq.prog and not dq.bpq and next(dq.
picked)~=nil if eT then for eU,eV in eS do if dq.picked[eV.id]then eT=false end
end end if not eT then eO=nil if eR then eR:Destroy()end return end if eO==eQ or
os.clock()-(dq.zoneAt or 0)<5 then return end eO=eQ if eR then eR:Destroy()end
local eU=t(s,0,0,330,92,'0C1020')eU.Name='AskMobs'eU.ZIndex=50 eU.AnchorPoint=
Vector2.new(0.5,0)eU.Position=UDim2.new(0.5,0,0,70)az(eU,o,0.4)w(eU,16,10,260,22
,'Aucun mob coch\u{e9} dans ce monde',q,14)x(eU,290,8,30,'\u{d7}',function()eU:
Destroy()end)l.primary(x(eU,16,48,298,"Cocher tous ceux d'ici",function()for eV,
eW in eS do dq.picked[eW.id]=true end dq.spot=nil eU:Destroy()end))end local eQ=
{coins=0,power=0,since=os.clock()}local eR,eS,eT,eU,eV={},os.clock(),nil,0,nil
local eW=os.clock()local function eX(eY)local eZ={}for e_,e0 in eY.GachaOwned or
{}do for e1,e2 in e0 do if e2 and dR[e_]then eZ[e_..'/'..e1]=dR[e_].DisplayName
..' : '..((dR[e_].Items[e1]or{}).Name or e1)end end end return eZ end local 
function eY(eZ)local e_=0 for e0 in eZ or{}do e_+=1 end return e_ end local 
function eZ()local e_,e0=0,nil for e1,e2 in dq.chain do if dJ(e2.zone)then e_+=1
e0=(dN[e2.zone]or{}).DisplayName or e2.zone end end return e_,e0 end local 
function e_(e0)local e1={'Power gagn\u{e9} : +'..ac(eQ.power-eV.power),
'Coins gagn\u{e9}s : +'..ac(eQ.coins-eV.coins),'Qu\u{ea}tes finies : '..math.
max(0,eY(e0.Missions.Finished)-eV.quests),'Rang : '..eV.rank..' \u{2192} '..e0.
Rankup.Level}local e2={}for e3,e4 in eX(e0)do if not eV.items[e3]then table.
insert(e2,e4)end end table.insert(e1,#e2>0 and'Nouveaux objets : '..table.
concat(e2,', ')or'Aucun nouvel objet de gacha')if eV.alerts>0 then table.insert(
e1,'Blocages vus : '..eV.alerts)end local e3=s:FindFirstChild('Welcome')if e3
then e3:Destroy()end local e4=t(s,0,0,330,196,'0C1020')e4.Name='Welcome'e4.
ZIndex=50 e4.AnchorPoint=Vector2.new(0.5,0)e4.Position=UDim2.new(0.5,0,0,70)az(
e4,o,0.4)local e5=os.clock()-eV.at w(e4,16,10,260,24,string.format(
'Bilan AFK \u{b7} %d h %02d',e5//3600,e5//60%60),q,16).FontFace=l.bold local e6=
w(e4,16,40,298,146,table.concat(e1,'\n'),r,13)e6.TextWrapped=true e6.
TextYAlignment=Enum.TextYAlignment.Top x(e4,290,8,30,'\u{d7}',function()e4:
Destroy()end)end local function e0()local e1=os.clock()if eV then local e2,e3=
pcall(e_,e:get())if not e2 then l.event(3,'Bilan AFK : '..tostring(e3))end eV=
nil end eW=e1 end _(h.InputBegan,e0)_(h.InputChanged,function(e1)if e1.
UserInputType==Enum.UserInputType.MouseMovement and e1.Delta.Magnitude>0 then
e0()end end)local e1,e2 local function e3(e4)if e4 and not e2 then e2={}e1=
getfpscap and getfpscap()or 60 if setfpscap then setfpscap(15)end for e5,e6 in
workspace:GetDescendants()do if(e6:IsA('ParticleEmitter')or e6:IsA('Trail')or e6
:IsA('Beam'))and e6.Enabled then e6.Enabled=false table.insert(e2,e6)end end
elseif not e4 and e2 then if setfpscap then setfpscap(e1)end for e5,e6 in e2 do
pcall(function()e6.Enabled=true end)end e2=nil end end dq.eco=e3 _(h.
WindowFocusReleased,function()if k.eco then e3(true)end end)_(h.WindowFocused,
function()e3(false)e0()end)local function e4()local e5,e6=e:get(),os.clock()
local e7=tostring(e5.zone)local e8=dN[e7]~=nil local e9=dq.on or dq.bpq or dq.
prog or dq.hunter local fa=e5.Stats.PowerGained or 0 if eR.coins then eQ.coins+=
math.max(0,(e5.Coins or 0)-eR.coins)eQ.power+=math.max(0,fa-eR.gained)end local
fb=dq.byHand()or dq.prey==false and not dq.prog and not dq.bpq if fb or not e9
or not e8 or e7~=eR.zone or e5.Stats.DamageDealt~=eR.damage or e5.Stats.
EnemiesDefeated~=eR.kills then eS=e6 end local fc=b.Character and b.Character:
FindFirstChild('HumanoidRootPart')eU=fc and 0 or eU+1 local fd=dq.alert dq.alert
=eU>8 and'Corps perdu'or e6-eS>120 and'Bloqu\u{e9} : aucun d\u{e9}g\u{e2}t'or
nil if dq.alert and not fd then if eV then eV.alerts+=1 end eT=nil l.event(3,dq.
alert)dq.say(dq.alert)dq.tell('stuck',dq.alert..' ('..((dN[e7]or{}).DisplayName
or e7)..')')end if dq.alert and fc and e6-(eT or 0)>60 then eT=e6 dq.pin=nil dq.
spot=nil dq.target=nil pcall(dr.Fire,dr,'zones/teleport',e7)elseif eU==45 and
not e8 and(e9 or dq.modes)then pcall(function()game:GetService('TeleportService'
):TeleportToPlaceInstance(game.PlaceId,game.JobId,b)end)end local fe,ff,fg=eX(e5
),eZ()if eR.items then for fh,fi in fe do if not eR.items[fh]then dq.tell('rare'
,'nouvel objet, '..fi)end end if ff>eR.worlds then dq.tell('world',
'nouveau monde d\u{e9}bloqu\u{e9}, '..tostring(fg))end end eR={coins=e5.Coins or
0,gained=fa,zone=e7,damage=e5.Stats.DamageDealt,kills=e5.Stats.EnemiesDefeated,
items=fe,worlds=ff}if not eV and e6-eW>600 then eV={at=eW,power=eQ.power,coins=
eQ.coins,quests=eY(e5.Missions.Finished),rank=e5.Rankup.Level,items=fe,alerts=0}
end local fh,fi=pcall(eN)eF.Text=dq.alert or fh and fi or dq.gone or eG()eH.Text
=k.hold and'Reprendre  (F6)'or'Pause  (F6)'a5(eH,k.hold~=nil)pcall(eP,e7)l.bind(
eF,'TextColor3',(dq.alert or dq.gone)and'FF7A90'or r)local fj=math.max(1,e6-eQ.
since)eQ.powerH=eQ.power*3600/fj local fk=eQ.coinLog or{}eQ.coinLog=fk table.
insert(fk,{e6,eQ.coins})while#fk>2 and e6-fk[2][1]>=60 do table.remove(fk,1)end
eQ.coinsH=e6-fk[1][1]>=5 and(eQ.coins-fk[1][2])*3600/(e6-fk[1][1])or nil aR[4].
Text=eQ.coinsH and ac(eQ.coinsH)or'Mesure\u{2026}'end task.spawn(function()local
e5,e6=0,nil while s.Parent do local e7,e8=pcall(e4)if not e7 and e8~=e6 then e6=
e8 l.event(3,'Suivi : '..tostring(e8))end if e5%10==0 or dq.fresh then dq.fresh=
nil pcall(function()local e9=e:get()writefile('SGHub-live-'..b.UserId..'.json',
ez:JSONEncode({id=tostring(b.UserId),name=b.Name,at=os.time(),done=dq.
worldsDone(),zone=(dN[e9.zone]or{}).DisplayName or tostring(e9.zone),rank=e9.
Rankup.Level,power=e9.Power,powerH=eQ.powerH,coinsH=eQ.coinsH,alert=dq.alert,
mode=dq.prog and'Auto Progress'or(dq.on or dq.bpq)and'Combat'or k.hold and
'En pause'or'Farm \u{e9}teint'}))end)end e5+=1 task.wait(1)end e3(false)end)do k
.hudShow=type(k.hudShow)=='table'and k.hudShow or{dps=true,info=true,foot=true,
pause=true}local e5=l.hud if k.hudShow.coins==nil then k.hudShow.coins=true end
local e6=w(l.chip,14,92,204,16,'',r,11)local e7=w(l.chip,14,92,204,32,'',q,11)
function l.hudLayout()local e8,e9=k.hudShow,74 e5.dps.Visible=e8.dps==true e5.
dpsTitle.Visible=e8.dps==true e5.gain.Visible=e8.info==true e5.time.Visible=e8.
info==true if e8.info then e9+=18 end e7.Visible=e8.coins==true e7.Position=n(14
,e9)if e8.coins then e9+=34 end eF.Visible=e8.foot==true eF.Position=n(14,e9)if
e8.foot then e9+=18 end e6.Visible=e8.roll==true e6.Position=n(14,e9)if e8.roll
then e9+=18 end eH.Visible=e8.pause==true eH.Position=n(14,e9+2)if e8.pause then
e9+=28 end l.chip.Size=n(232,e9+6)end l.hudLayout()local e8=cH[24]a8(e8,'HUD',
'Coche ce que tu veux voir dans la petite carte du jeu.')local e9={}for fa,fb in
{{'dps','DPS','Tes d\u{e9}g\u{e2}ts par seconde'},{'info','Gain et temps',
'Power gagn\u{e9} et dur\u{e9}e de la session'},{'coins','Coins',
'Coins par heure, par seconde et total gagn\u{e9}'},{'foot','Raid et donjon',
[[La vague et ton max en raid, sinon le prochain donjon. Les alertes aussi]]},{
'roll','Gacha','Le gacha en cours'},{'pause','Bouton Pause',
'La touche F6 marche m\u{ea}me sans le bouton'}}do local fc=t(e8,0,62+(fa-1)*56,
478,50,'141A2C')az(fc,'2B3858',0.5)w(fc,16,5,330,22,fb[2],q,14)w(fc,16,27,345,18
,fb[3],r,11)e9[fb[1] ]=x(fc,364,10,98,'',function()k.hudShow[fb[1] ]=not k.
hudShow[fb[1] ]l.hudLayout()end)end function l.drawHud()for fa,fb in e9 do l.
flip(fb,'',k.hudShow[fa]==true)end end function l.hudRoll()e7.Text=eQ.coinsH and
'Coins  '..ac(eQ.coinsH)..' / h  \u{b7}  +'..ac(eQ.coinsH/3600)..' / s\n+'..ac(
eQ.coins)..' gagn\u{e9}'or'Coins  Mesure...'e6.Text=dq.rolling and'Tirages : '..
dq.rolling or'Aucun tirage en cours'end end do local function e5(e6)local e7=c
for e8 in e6:gmatch('[^%.]+')do e7=e7 and e7:FindFirstChild(e8)end return
assert(e7,e6:match('[^%.]+$')..' introuvable')end local function e6(e7,e8)
assert(type(e7)=='table'and type(e7[e8])=='function',e8..' introuvable')end
local e7={{'farm','Auto farm','Mobs, attaque, t\u{e9}l\u{e9}portation',function(
)e6(ds,'GetAllEnemies')e6(dr,'Fire')e6(require(ad.Player.AutoAttackConfig),
'GetStat')for e7,e8 in ds.GetAllEnemies()do assert(e8._config and e8._config._id
and e8._config.Difficulty,'fiche des mobs chang\u{e9}e')assert(e8._health~=nil
or not e8._alive,'vie des mobs chang\u{e9}e')break end end},{'quest',
'Qu\u{ea}tes et mondes','Auto Progress',function()assert(#dq.chain>0,
'liste des mondes vide')dQ()end},{'gacha','Gachas','Tirages automatiques',
function()assert(next(dR),'liste des gachas vide')for e7,e8 in dR do assert(e8.
Items and e8.Cost and e8.Cost.SubType and e8.Cost.Amount,
'prix des gachas chang\u{e9}')end dq.collection()end},{'swords',
'Fusion des \u{e9}p\u{e9}es',"Boutons de l'inventaire",function()e5(
'Main.Container.Inventory.Tabs.Scroll.Swords.Button')e5(
'Main.Container.Inventory.Swords.Toolbar.FuseAll.Button')end},{'shop',
'Marchand et potions','Achats et potions bues',function()e6(require(ad.Player.
MerchantConfig),'IsUnlocked')for e7,e8 in{'Main.Container.Merchant.Close',
'Main.Container.Inventory.Tabs.Scroll.Consumables.Button',
'Main.Container.Inventory.List.Scroll',
'Main.Container.AmountSelector.Buttons.Confirm.Button',
'Main.Confirmation.Popup.Buttons.Confirm.Button',
'Popups.ItemPopup.Action.Button'}do e5(e8)end end},{'raid','Raids',
'Vague, temps, bouton Leave',function()for e7,e8 in{'Wave.Text.Value',
'Timer.Text.Value','Leave.Button'}do e5('Main.Hud.GamemodeViewer.Simple.'..e8)
end assert(l.waveHealth(require(ad.Gamemodes.Raid),1,1)>0,
'vie des vagues chang\u{e9}e')end},{'auto','Auto raids et donjons',
'Ordre et choix des modes',function()assert(#require(ad.AutoGamemodesConfig):
GetOrdered(nil)>0,'liste des modes vide')end},{'calc',
'Calculs de d\u{e9}g\u{e2}ts','Pages Raid et Et si ?',function()assert(as(ao(),1
).hit>0,'calcul vide')end}}local e8,e9={},nil local function fa()for fb,fc in e7
do local fd,fe=pcall(fc[4])if not fd then task.wait(3)fd,fe=pcall(fc[4])end
local ff=not fd if ff and not dq.broken[fc[1] ]then dq.say(
'Cass\u{e9} par le jeu : '..fc[2])dq.tell('stuck',
'ne marche plus depuis la mise \u{e0} jour du jeu : '..fc[2])elseif not ff and
dq.broken[fc[1] ]then dq.say('Remarche : '..fc[2])end dq.broken[fc[1] ]=ff or
nil e8[fc[1] ]=ff and tostring(fe):gsub('^.-:%d+: ','')or nil end e9=os.clock()
local fb={}for fc,fd in e7 do if e8[fd[1] ]then table.insert(fb,fd[2]..' ('..e8[
fd[1] ]..')')end end pcall(writefile,'SGHub-health-'..b.UserId..'.txt','v'..game
.PlaceVersion..' '..(#fb==0 and'tout marche'or'cass\u{e9} : '..table.concat(fb,
', ')))end dq.checkGame=fa dq.tests=e7 local fb=cH[21]a8(fb,'\u{c9}tat du jeu',
"Apr\u{e8}s une mise \u{e0} jour, ce qui est cass\u{e9} s'\u{e9}teint tout seul."
)local fc={}for fd,fe in e7 do local ff=t(fb,0,62+(fd-1)*40,478,36,'141A2C')az(
ff,'2B3858',0.5)w(ff,14,7,170,22,fe[2],q,13)fc[fd]={info=w(ff,186,7,205,22,'',r,
11),ok=a4(ff,392,7,72,22,'',o,13)}end local fd=w(fb,0,390,340,40,'',r,11)fd.
TextWrapped=true local fe=false x(fb,350,394,128,'Rev\u{e9}rifier',function()if
fe then return end fe=true task.spawn(function()pcall(fa)fe=false end)end)
function l.drawHealth()for ff,fg in e7 do local fh=e8[fg[1] ]fc[ff].info.Text=fh
or fg[3]fc[ff].ok.Text=not e9 and'...'or fh and'Cass\u{e9}'or'OK'l.bind(fc[ff].
ok,'TextColor3',fh and'FF7A90'or'6CE5AF')end fd.Text='Version du jeu : '..game.
PlaceVersion..(e9 and'  \u{b7}  v\u{e9}rifi\u{e9} il y a '..math.floor((os.
clock()-e9)/60)..' min'or'')..
'\nCe test v\u{e9}rifie que les pi\u{e8}ces existent, pas chaque effet en jeu.'
end task.spawn(function()task.wait(12)local ff=k.gameVersion if ff and ff~=game.
PlaceVersion then dq.say('Le jeu a \u{e9}t\u{e9} mis \u{e0} jour (version '..
game.PlaceVersion..')')end k.gameVersion=game.PlaceVersion while s.Parent do
pcall(fa)task.wait(600)end end)end do local e5=cH[22]a8(e5,'Et si ?',
[[Choisis, et vois ce que tu gagnerais. Rien ne change dans le jeu.]])local e6={
}local e7,e8=require(ad.ArtifactsConfig),require(ad.Titles).Directory local e9=
require(ad.Player.LevelConfig)local function fa(fb,fc)local fd=table.clone(fb[fc
]or{})fb[fc]=fd return fd end local function fb(fc,fd)local fe=table.clone(fc)if
fd.potion then local ff,fg=fa(fa(fe,'Potions'),'Active'),fa(fe.Potions,'Paused')
for fh,fi in am do if fi.Stat==fd.potion.Stat then ff[fi._id]=nil fg[fi._id]=nil
end end ff[fd.potion._id]=3600 end if fd.title then fa(fa(fe,'Titles'),'Owned')[
fd.title]=true fa(fe,'Equipped').Title=fd.title end if fd.artifact then local ff
=fa(fe,'Artifacts')fa(ff,'Owned')[fd.artifact.id]=fd.artifact.level ff.Equipped=
{[fd.artifact.id]=true}end if fd.points then fa(fe,'LevelUp').Points=fd.points
end return fe end local function fc(fd)local fe=1 for ff,fg in A:GetChildren()do
if fg:IsA('ModuleScript')then local fh,fi=pcall(function()return E(require(fg),
fd)end)if fh then fe*=fi end end end return fe end local function fd()local fe=e
:get('zone')if fe=='Raid'or fe=='ChristmasRaid'then return fe,l.raidCrew()end
return'Raid',1 end function l.whatIf(fe,ff)local fg,fh=fd()local fi=fb(fe,ff)
local fj,fk=l.raidWave(fe,fg,fh)local fl,fm=l.raidWave(fi,fg,fh)return fc(fi)/
fc(fe),fk>0 and fm/fk or 1,fj,fl end local function fe(ff)return(ff>=1 and'+'or
'\u{2212}')..string.format('%.0f %%',math.abs(ff-1)*100)end local ff={}local 
function fg(fh,fi,fj,fk)ff[fi]=x(e5,(fh-1)*161,62,156,fj,function()end)ff[fi].
TextSize=12 ff[fi].TextTruncate=Enum.TextTruncate.AtEnd l.select(ff[fi],function
()local fl=fk()table.insert(fl,1,{fj})return fl end,function(fl)e6[fi]=fl and fl
.value or nil ff[fi].Text=fl and fl.name or fj l.whatAt=nil end)end fg(1,
'potion','Potion',function()local fh={}for fi,fj in am do if fj.Stat=='Power'or
fj.Stat=='Damage'or fj.Stat=='Divine'then table.insert(fh,{fj.DisplayName,{name=
fj.DisplayName,value=fj}})end end return fh end)fg(2,'title','Titre',function()
local fh,fi={},e:get('Titles.Owned')or{}for fj,fk in e8 do local fl=fk.
DisplayName or fj table.insert(fh,{(fi[fj]and'\u{2713} 'or'')..fl,{name=fl,value
=fj}})end table.sort(fh,function(fj,fk)return fj[1]>fk[1]end)return fh end)fg(3,
'artifact','Artefact',function()local fh,fi={},e:get('Artifacts.Owned')or{}for
fj,fk in e7.Artifacts do local fl=math.max(1,fi[fj]or 0)for fm,fn in fl<e7.
MAX_LEVEL and{fl,e7.MAX_LEVEL}or{fl}do local fo=(fk.DisplayName or fj):gsub(
' Artifact','')..' niv. '..fn table.insert(fh,{fo,{name=fo,value={id=fj,level=fn
}}})end end table.sort(fh,function(fj,fk)return fj[1]<fk[1]end)return fh end)
local fh=t(e5,0,104,478,76,'141A2C')az(fh,o,0.6)local fi={}for fj,fk in{
'Power / h','D\u{e9}g\u{e2}ts','Vague max'}do w(fh,16+(fj-1)*154,9,140,18,fk,r,
12)fi[fj]=w(fh,16+(fj-1)*154,30,146,32,'\u{2014}',o,fj==3 and 17 or 22)end local
fj=w(e5,0,192,478,24,'',q,14)local fk={}for fl,fm in{'Tout en Power',
'Moiti\u{e9} Power, moiti\u{e9} D\u{e9}g\u{e2}ts','Tout en D\u{e9}g\u{e2}ts'}do
local fn=t(e5,0,222+(fl-1)*48,478,42,'141A2C')az(fn,'2B3858',0.5)w(fn,14,10,190,
22,fm,q,13)fk[fl]=a4(fn,206,10,258,22,'',o,12)end local fl=w(e5,0,372,478,60,'',
r,11)fl.TextWrapped=true function l.drawWhat()if l.whatAt and os.clock()-l.
whatAt<4 then return end l.whatAt=os.clock()local fm=ao()local fn,fo,fp,fq=l.
whatIf(fm,e6)local fr=next(e6)~=nil fi[1].Text=fr and fe(fn)or'\u{2014}'fi[2].
Text=fr and fe(fo)or'\u{2014}'fi[3].Text=fr and fp..' \u{2192} '..fq or
'\u{2248} '..fp local fs=fm.LevelUp local ft=e9.GetSpentPoints(fs)+e9.
GetAvailablePoints(fs)local fu=fs.Points or{}fj.Text='Tes '..ft..
' points de stats   \u{b7}   Power '..(fu.Power or 0)..', D\u{e9}g\u{e2}ts '..(
fu.Damage or 0)for fv,fw in{{Power=ft},{Power=ft-ft//2,Damage=ft//2},{Damage=ft}
}do local fx,fy,fz,fA=l.whatIf(fm,{points=fw})fk[fv].Text='Power '..fe(fx)..
'  \u{b7}  D\u{e9}g\u{e2}ts '..fe(fy)..'  \u{b7}  vague '..fA end local fv,fw=
fd()fl.Text='Vague max '..(fv=='Raid'and'dans Frooze'or'au raid de No\u{eb}l')..
', '..(fw>1 and fw..' joueurs dedans, si tu tapes seul'or'seul')..
[[. C'est une estimation.
Pour changer tes points, il faut Reset dans le menu Stats du jeu (]]
..(fs.ResetsUsed or 0)..' d\u{e9}j\u{e0} faits). Regarde le prix avant.'end end
do local e5='SGHub-raids-'..b.UserId..'.json'local e6={}pcall(function()local e7
=ez:JSONDecode(readfile(e5))if type(e7)=='table'then e6=e7 end end)local e7
function l.trackRaid()local e8=e:get('zone')local e9=dq.raidClock()if e7 and e8
~=e7.z then if e7.w>e7.from or os.time()-e7.at>20 then table.insert(e6,1,{z=e7.z
,w=e7.w,s=os.time()-e7.at,p=math.max(0,eQ.power-e7.p),c=math.max(0,eQ.coins-e7.c
),n=e7.n,at=e7.at})while#e6>40 do table.remove(e6)end pcall(writefile,e5,ez:
JSONEncode(e6))end e7=nil l.raidsDrawn=nil end if e9 then e7=e7 or{z=e8,w=e9,
from=e9,at=os.time(),p=eQ.power,c=eQ.coins,n=1}e7.w=math.max(e7.w,e9)e7.n=math.
max(e7.n,l.raidCrew())end end local e8=cH[23]a8(e8,'Raids pass\u{e9}s',
'Les 40 derniers raids de ce compte, le plus r\u{e9}cent en haut.')local e9=w(e8
,0,62,478,24,'',q,13)local fa=a6(e8,94,350)function l.drawRaids(fb)local fc=fb.
Gamemodes or{}e9.Text='Record   \u{b7}   Frooze '..((fc.Raid or{}).BestWave or 0
)..'   \u{b7}   No\u{eb}l '..((fc.ChristmasRaid or{}).BestWave or 0)if l.
raidsDrawn then return end l.raidsDrawn=true fa:ClearAllChildren()if#e6==0 then
w(fa,0,8,460,40,[[Rien pour l'instant : le prochain raid fini s'affichera ici.]]
,r,13)end for fd,fe in e6 do local ff=t(fa,0,(fd-1)*50,467,45,'141A2C')w(ff,14,3
,250,22,(fe.z=='Raid'and'Frooze'or'No\u{eb}l')..'   \u{b7}   vague '..fe.w,q,14)
w(ff,14,23,300,18,os.date('%d/%m %H:%M',fe.at)..'   \u{b7}   '..math.floor(fe.s/
60)..' min '..fe.s%60 ..' s   \u{b7}   '..fe.n..(fe.n>1 and' joueurs'or' joueur'
),r,11)a4(ff,270,3,184,22,'+'..ac(fe.p)..' Power',o,13)a4(ff,300,23,154,18,'+'..
ac(fe.c)..' Coins',r,11)end fa.CanvasSize=n(0,#e6*50)end end task.spawn(function
()while s.Parent do task.wait(1)local e5,e6=pcall(function()l.trackRaid()l.
hudRoll()if not cD.Visible or not u.Visible then return end if a3==21 then l.
drawHealth()elseif a3==22 then l.drawWhat()elseif a3==23 then l.drawRaids(e:get(
))elseif a3==24 then l.drawHud()end end)if not e5 and e6~=l.pageErr then l.
pageErr=e6 l.event(3,'Page : '..tostring(e6))end end end)local e5=cH[16]a8(e5,
'Comptes','Tous tes comptes ouverts avec SGHub sur ce PC.')local e6=a6(e5,100,
344)local e7={}local function e8()local e9={}for fa,fb in listfiles('')do if fb:
find('SGHub%-live%-%d+%.json$')then local fc,fd=pcall(function()return ez:
JSONDecode(readfile(fb))end)if fc and type(fd)=='table'and fd.name and os.time()
-(fd.at or 0)<86400 then table.insert(e9,fd)end end end table.sort(e9,function(
fa,fb)return fa.name<fb.name end)return e9 end local e9={}function dq.siblings()
local fa,fb={},nil local fc=e8()for fd,fe in fc do if fe.id and os.time()-fe.at
<=45 and(not fb or fe.id<fb)then fb=fe.id end end for fd,fe in fc do if fe.id
and fe.id~=tostring(b.UserId)then local ff=os.time()-fe.at if ff<=45 then e9[fe.
id]='open'elseif e9[fe.id]then if e9[fe.id]=='open'then e9[fe.id]='closed'l.
event(3,'Compte ferm\u{e9} : '..fe.name)if fb==tostring(b.UserId)then dq.tell(
'stuck',(k.anon and'un autre compte'or fe.name)..
' est ferm\u{e9} ou a plant\u{e9}')end end if ff<1800 then table.insert(fa,k.
anon and'Un compte'or fe.name)end end end end dq.gone=#fa>0 and table.concat(fa,
', ')..' : ferm\u{e9}'or nil end for fa,fb in{{'combat','Tous : Combat'},{'prog'
,'Tous : Auto Progress'},{'stop','Tout couper'}}do x(e5,(fa-1)*161,58,156,fb[2],
function()for fc,fd in e8()do if fd.id and os.time()-fd.at<40 then dq.order(fd.
id,fb[1])end end for fc,fd in e7 do fd.sent=os.clock()fd.from=os.time()fd.want=(
{combat='Combat',prog='Auto Progress',stop='Farm \u{e9}teint'})[fb[1] ]end end).
TextSize=12 end local function fa()local fb=e8()for fc,fd in fb do local fe=e7[
fc]if not fe then local ff=t(e6,0,(fc-1)*130,467,122,'141A2C')az(ff,'2B3858',0.5
)fe={card=ff,name=w(ff,16,8,240,24,'',q,16),state=a4(ff,240,8,211,24,'',r,12),
where=w(ff,16,32,435,20,'',r,12),power=w(ff,16,56,220,22,'',o,14),coins=a4(ff,
230,56,221,22,'',q,13)}fe.name.FontFace=l.bold fe.btns={}for fg,fh in{{'combat',
'Combat','Combat'},{'prog','Auto Progress','Auto Progress'},{'stop','Couper',
'Farm \u{e9}teint'}}do fe.btns[fg]=x(ff,16+(fg-1)*147,84,141,fh[2],function()if
fe.id then fe.sent=os.clock()fe.want=fh[3]fe.from=os.time()dq.order(fe.id,fh[1])
end end)fe.btns[fg].TextSize=12 end e7[fc]=fe end local ff=os.time()-fd.at<40 fe
.card.Visible=true fe.id=ff and fd.id or nil for fg,fh in fe.btns do fh.Visible=
ff and fd.id~=nil end fe.name.Text=k.anon and'Compte '..fc or'@'..fd.name fe.
state.Text=not ff and'Ferm\u{e9}'or fe.sent and os.clock()-fe.sent<15 and(fd.
mode==fe.want and fd.at>=fe.from and'Fait  \u{b7}  '..fd.mode or os.clock()-fe.
sent<8 and'Ordre envoy\u{e9}'or'Pas de r\u{e9}ponse')or fd.alert or fd.mode for
fg,fh in{'Combat','Auto Progress','Farm \u{e9}teint'}do a5(fe.btns[fg],ff and fd
.mode==fh)end l.bind(fe.state,'TextColor3',not ff and r or fd.alert and'FF7A90'
or'6CE5AF')fe.where.Text=fd.zone..'   \u{b7}   Rang '..fd.rank fe.power.Text=ac(
fd.power)..' Power  \u{b7}  '..ac(fd.powerH or 0)..' / h'fe.coins.Text=ac(fd.
coinsH or 0)..' Coins / h'end for fc=#fb+1,#e7 do e7[fc].card.Visible=false end
e6.CanvasSize=n(0,#fb*130)end local fb=cH[17]a8(fb,'Alertes',
'Messages Discord et mode \u{e9}conomie.')local fc=t(fb,0,62,478,104,'141A2C')
az(fc,'2B3858',0.5)w(fc,16,8,300,22,'Webhook Discord',q,15)local fd=w(fc,16,78,
446,18,'',r,11)local fe=t(fc,16,36,270,34,'0E1322','TextBox')fe.PlaceholderText=
'Colle ton lien ici'fe.Text=''fe.ClearTextOnFocus=true fe.TextSize=12 fe.
FontFace=l.medium fe.TextColor3=m(q)fe.PlaceholderColor3=m(r)fe.TextXAlignment=
Enum.TextXAlignment.Left fe.ClipsDescendants=true j('UIPadding',fe,{PaddingLeft=
UDim.new(0,10)})fe.FocusLost:Connect(function()local ff=fe.Text:gsub('%s','')fe.
Text=''if ff==''then return end if ff:match(
'^https://discord%.com/api/webhooks/%d+/[%w_%-]+$')or ff:match(
'^https://discordapp%.com/api/webhooks/%d+/[%w_%-]+$')then k.hook=ff eE=
'Lien enregistr\u{e9}. Appuie sur Tester.'else eE=
"Ce n'est pas un lien de webhook Discord"end end)x(fc,294,37,80,'Tester',
function()if k.hook then eE='Envoi...'dq.tell('test',
'SGHub est bien reli\u{e9}.')else eE="Colle d'abord ton lien"end end)x(fc,382,37
,80,'Retirer',function()k.hook=nil table.clear(eD)eE='Lien retir\u{e9}'end)local
ff={}for fg,fh in{{'stuck','Blocage ou corps perdu',
'Pr\u{e9}vient si le compte ne fait plus de d\u{e9}g\u{e2}ts'},{'rare',
'Nouvel objet de gacha','Pr\u{e9}vient quand un objet manquant tombe'},{'world',
'Nouveau monde','Pr\u{e9}vient quand un monde se d\u{e9}bloque'},{'eco',
'Mode \u{e9}conomie',
'15 images/s et sans particules quand la fen\u{ea}tre est derri\u{e8}re'}}do
local fi=t(fb,0,176+(fg-1)*56,478,50,'141A2C')az(fi,'2B3858',0.5)w(fi,16,6,330,
22,fh[2],q,15)w(fi,16,27,340,18,fh[3],r,11)ff[fh[1] ]=x(fi,360,10,104,'',
function()if fh[1]=='eco'then k.eco=not k.eco if not k.eco then e3(false)end
else k.hookFor[fh[1] ]=not k.hookFor[fh[1] ]end end)end local fg=cH[18]a8(fg,
'Coins',
"Ce qui te rapporte le plus de Coins, et ce qu'il reste \u{e0} r\u{e9}gler.")
local fh=t(fg,0,62,478,74,'141A2C')az(fh,'2B3858',0.5)w(fh,16,10,200,18,
'Coins par heure, derni\u{e8}re minute',r,12)local fi=w(fh,16,30,300,34,'',o,24)
local fj=a4(fh,250,10,212,24,'',q,16)local fk=a4(fh,250,38,212,20,'',r,11)local
fl={}for fm,fn in am do if fn.Stat=='Coins'then table.insert(fl,fn)end end local
fm={}for fn=1,4 do local fo=t(fg,0,146+(fn-1)*62,478,56,'141A2C')az(fo,'2B3858',
0.5)fm[fn]={title=w(fo,16,7,320,22,'',q,14),info=w(fo,16,29,330,20,'',r,11),ok=
a4(fo,350,17,112,22,'',r,13),card=fo}end local fn=x(fm[4].card,360,13,104,'',
function()local fn=not dq.coinPots dq.coinPots=fn for fo,fp in fl do k.drink[fp.
_id]=fn or nil end if fn and aa.merchant then aa.merchant.use=true end end)local
fo='SGHub-days-'..b.UserId..'.json'local fp={days={},places={}}pcall(function()
local fq=ez:JSONDecode(readfile(fo))if type(fq.days)=='table'and type(fq.places)
=='table'then fp=fq end end)local fq={world='Monde (farm)',Raid='Raid de Frooze'
,ChristmasRaid='Raid de No\u{eb}l',['Dungeon:1']='Donjon facile',['Dungeon:2']=
'Donjon moyen',['Dungeon:3']='Donjon difficile'}local fr={}local fs={at=os.
clock(),from=(e:get('GachaStats')or{}).TotalSpins or 0}local ft={power=0,coins=0
,at=os.clock()}local function fu(fv)local fw=os.clock()local fx,fy,fz=fw-ft.at,
eQ.power-ft.power,eQ.coins-ft.coins ft={power=eQ.power,coins=eQ.coins,at=fw}
local fA=tostring(fv.zone)local fB=fq[fA]and fA or dN[fA]and(dq.on or dq.bpq or
dq.prog or dq.hunter)and'world'or nil if fB then local fC=fp.places[fB]or{s=0,p=
0,c=0}fC.s+=fx fC.p+=fy fC.c+=fz if fC.s>7200 then fC.s/=2 fC.p/=2 fC.c/=2 end
fp.places[fB]=fC end local fC=os.date('%Y-%m-%d')local fD=fp.days[fC]or{p=0,c=0}
fD.p+=fy fD.c+=fz fp.days[fC]=fD for fE in fp.days do if fE<os.date('%Y-%m-%d',
os.time()-6*86400)then fp.days[fE]=nil end end end local function fv()if k.hold
or dq.broken.auto then return end k.skipped=type(k.skipped)=='table'and k.
skipped or{}dq.gmQueue=dq.gmQueue or{}for fw,fx in k.skipped do if not k.
bestPlace or os.time()-fx.at>7200 then k.skipped[fw]=nil dq.gmQueue[fw]=fx.mode
if k.bestPlace then fp.places[fw]=nil end end end local fw,fx=fp.places.world,k.
rateBy or'p'if not k.bestPlace or not fw or fw.s<600 then return end local fy=(e
:get('AutoGamemodes')or{}).Mode or{}for fz,fA in fp.places do local fB=fy[fz]or
''if fz~='world'and fq[fz]and not k.skipped[fz]and not dq.gmQueue[fz]and fB~=''
and fA.s>=300 and fA[fx]/fA.s<0.8*fw[fx]/fw.s then k.skipped[fz]={mode=fB,at=os.
time()}dq.gmQueue[fz]=''dq.say(fq[fz]..
' rapporte moins que le monde : saut\u{e9} 2 h')end end end local fw=
'SGHub-cmd-'..b.UserId..'.json'local function fx(fy)dq.pause(false)dq.on=fy==
'combat'dq.prog=fy=='prog'if fy=='stop'then dq.bpq=false dq.hunter=false end if
dq.prog then dq.firstTime()end dq.spot=nil dq.target=nil dq.pin=nil dq.progGoal=
dq.prog and dQ()or nil dq.fresh=true local fz=dN[e:get('zone')]if fy=='combat'
and fz and next(fz.Spawners or{})==nil then local fA for fB,fC in dq.chain do if
dJ(fC.zone)then fA=fC.zone end end if fA then pcall(dr.Fire,dr,'zones/teleport',
fA)end end dq.say(fy=='stop'and'Farm coup\u{e9}'or fy=='prog'and
'Auto Progress allum\u{e9}'or'Combat allum\u{e9}')end local function fy()if not
isfile(fw)then return end local fz,fA=pcall(function()return ez:JSONDecode(
readfile(fw))end)pcall(delfile,fw)if fz and type(fA)=='table'and os.time()-(
tonumber(fA.at)or 0)<60 and(fA.mode=='combat'or fA.mode=='prog'or fA.mode==
'stop')then fx(fA.mode)end end function dq.order(fz,fA)if tostring(fz)==
tostring(b.UserId)then fx(fA)else pcall(writefile,'SGHub-cmd-'..fz..'.json',ez:
JSONEncode({mode=fA,at=os.time()}))end end task.spawn(function()local fz=0 while
s.Parent do task.wait(1)fz+=1 local fA,fB=pcall(function()fu(e:get())fy()end)if
not fA and fz%60==1 then l.event(3,'Mesures : '..tostring(fB))end if fz%10==5
then pcall(dq.siblings)end if fz%10==3 then pcall(fv)end if fz%30==0 then pcall(
function()writefile(fo,ez:JSONEncode(fp))end)end end end)local fz=cH[19]a8(fz,
'Profils','Un clic r\u{e8}gle tout. En dessous, ce qui te rapporte le plus.')
local function fA(fB,fC)for fD,fE in am do if fE.Stat==fB then k.drink[fE._id]=
fC or nil end end end local fB={{'power','Power','Farm et potions Power',
function()fA('Power',true)fA('Coins',false)k.eco=false e3(false)end},{'coins',
'Coins','Meilleur monde, potions Coins',function()fA('Coins',true)fA('Power',
false)k.eco=false e3(false)dq.prog=false dq.on=true dq.bpq=false table.clear(dq.
picked)local fB for fC,fD in dq.chain do if dJ(fD.zone)then fB=fD.zone end end
local fC=e:get('zone')if fB and fC~=fB and dN[fC]then dq.pin=nil pcall(dr.Fire,
dr,'zones/teleport',fB)end end},{'night','AFK nuit',
'Power, raids, \u{e9}conomie',function()fA('Power',true)fA('Coins',false)dq.
modes=true k.eco=true end}}local fC={}for fD,fE in fB do local fF=x(fz,(fD-1)*
161,62,156,'',function()dq.pause(false)fE[4]()if not dq.prog then dq.on=true end
if aa.merchant then aa.merchant.use=true end k.profile=fE[1]dq.say('Profil '..fE
[2])end)fF.Size=n(156,56)w(fF,14,8,130,22,fE[2],q,15).FontFace=l.bold w(fF,14,30
,138,18,fE[3],r,10)fC[fE[1] ]=fF end w(fz,0,132,260,26,
'Gain par heure, mesur\u{e9} sur ce compte',q,14)local fD=x(fz,350,130,128,'',
function()end)l.select(fD,function()return{{'Power','p'},{'Coins','c'}}end,
function(fE)k.rateBy=fE end)local fE={}for fF=1,6 do local fG=t(fz,0,166+(fF-1)*
39,478,35,'141A2C')az(fG,'2B3858',0.5)fE[fF]={card=fG,name=w(fG,14,6,230,23,'',q
,13),rate=a4(fG,236,6,228,23,'',o,13)}end local function fF()local fG,fH=k.
rateBy or'p',{}for fI,fJ in fp.places do if fq[fI]and fJ.s>=60 then table.
insert(fH,{id=fI,rate=fJ[fG]*3600/fJ.s,s=fJ.s})end end table.sort(fH,function(fI
,fJ)return fI.rate>fJ.rate end)return fH end local fG=w(fz,0,408,290,30,'',r,11)
fG.TextWrapped=true local fH=false x(fz,300,408,178,'Appliquer cet ordre',
function()if fH then return end fH=true task.spawn(function()for fI=1,20 do
local fJ,fK={},{}for fL,fM in fF()do fK[fM.id]=fL end local fL={}for fM,fN in
require(ad.AutoGamemodesConfig):GetOrdered((e:get('AutoGamemodes')or{}).Order)do
table.insert(fL,fN.Id)end local fM for fN=2,#fL do if fK[fL[fN] ]and(not fK[fL[
fN-1] ]or fK[fL[fN] ]<fK[fL[fN-1] ])then fM=fL[fN]break end end if not fM or not
s.Parent then break end pcall(dr.Fire,dr,'autoGamemodes/move',fM,-1)task.wait(
0.7)end fH=false end)end)local fI=cH[20]a8(fI,'Objectifs',
'Combien de temps il reste, \u{e0} ta vitesse actuelle.')local fJ={}for fK=1,2
do local fL=t(fI,0,62+(fK-1)*56,478,50,'141A2C')az(fL,'2B3858',0.5)fJ[fK]={title
=w(fL,14,5,300,22,'',q,14),info=w(fL,14,26,300,18,'',r,11),eta=a4(fL,300,13,164,
24,'',o,15)}end w(fI,0,178,478,22,'Objets de gacha manquants',q,14)local fK=a6(
fI,204,118)local fL={}local fM=t(fI,0,332,478,112,'141A2C')az(fM,'2B3858',0.5)w(
fM,14,6,300,20,'Power gagn\u{e9}, 7 derniers jours',r,11)local fN={}for fO=1,7
do local fP=14+(fO-1)*65 fN[fO]={bar=t(fM,fP+10,80,40,2,o),value=w(fM,fP,24,60,
14,'',r,9),day=w(fM,fP,92,60,14,'',r,10)}fN[fO].value.TextXAlignment=Enum.
TextXAlignment.Center fN[fO].day.TextXAlignment=Enum.TextXAlignment.Center l.
bind(fN[fO].bar,'BackgroundColor3',o)end local function fO(fP)if fP~=fP or fP>=
8640000 then return'tr\u{e8}s long'end if fP>=86400 then return string.format(
'%d j %d h',fP//86400,fP//3600%24)end if fP>=3600 then return string.format(
'%d h %02d',fP//3600,fP//60%60)end return math.max(1,math.ceil(fP/60))..' min'
end local function fP(fQ,fR)local fS,fT,fU=0,0,nil for fV,fW in fQ.Items do
local fX=fW.WeightOverride or(fW.Rarity or{}).Weight or 0 fS+=fX if fV==fR then
fT=fX fU=(fW.Rarity or{})._id end end if fT<=0 or fS<=0 then return nil end
local fV,fW=fT/fS,nil for fX,fY in fQ.Pity or{}do if fY.GuaranteedRarity==fU
then fW=fY.Threshold end end return fW and(1-(1-fV)^fW)/fV or 1/fV,fW,fU end
function dq.ease(fQ)local fR,fS,fT=dR[fQ],(e:get('GachaOwned')or{})[fQ]or{},math
.huge for fU in fR.Items do if not fS[fU]then fT=math.min(fT,(fP(fR,fU))or math.
huge)end end return fT end local function fQ(fR)local fS,fT=fJ[1],fR.Rankup.
Level if fT>=g.MAX_LEVEL then fS.title.Text='Rang maximum atteint'fS.info.Text=
''fS.eta.Text=''else local fU=g.GetRankupCost(fT)fS.title.Text='Rang '..(fT+1)fS
.info.Text=type(fU)=='number'and ac(math.min(fR.Power,fU))..' / '..ac(fU)..
' Power'or''fS.eta.Text=type(fU)~='number'and''or fR.Power>=fU and'Pr\u{ea}t'or(
eQ.powerH or 0)>0 and fO((fU-fR.Power)/eQ.powerH*3600)or'Mesure...'end local fU,
fV=fJ[2],dQ()if not fV or not fV.need then fU.title.Text=
'Toutes les missions sont finies'fU.info.Text=''fU.eta.Text=''else local fW=
tostring(fV.line)..tostring(fV.stage)..tostring(fV.zone)if fr.key~=fW or fV.have
<fr.from then fr={key=fW,from=fV.have,at=os.clock()}end local fX=(fV.have-fr.
from)/math.max(1,os.clock()-fr.at)fU.title.Text=tostring(fV.name or'Mission')fU.
info.Text=((dN[fV.zone]or{}).DisplayName or fV.zone)..'   \u{b7}   '..ac(fV.have
)..' / '..ac(fV.need)..(fV.of and'   \u{b7}   mission '..fV.stage..' sur '..fV.
of or'')fU.eta.Text=fX>0 and fO((fV.need-fV.have)/fX)or'Mesure...'end local fW=(
fR.GachaStats or{}).TotalSpins or 0 local fX=(fW-fs.from)*3600/math.max(1,os.
clock()-fs.at)local fY={}for fZ,f_ in dR do if dJ(f_.RequireZone)then for f0,f1
in f_.Items do if not((fR.GachaOwned or{})[fZ]or{})[f0]then local f2,f3,f4=fP(f_
,f0)if f2 then table.insert(fY,{name=f1.Name or f0,from=f_.DisplayName,n=f2,cap=
f3,rarity=f4,left=(fR.Inventory.Items[f_.Cost.SubType]or 0)//f_.Cost.Amount})end
end end end end table.sort(fY,function(fZ,f_)return fZ.n<f_.n end)for fZ,f_ in
fY do local f0=fL[fZ]if not f0 then local f1=t(fK,0,(fZ-1)*42,467,38,'141A2C')f0
={card=f1,name=w(f1,14,2,260,19,'',q,12),info=w(f1,14,19,300,16,'',r,10),eta=a4(
f1,300,8,153,22,'',o,13)}fL[fZ]=f0 end f0.card.Visible=true f0.name.Text=f_.name
..'   \u{b7}   '..f_.from..'   \u{b7}   '..tostring(f_.rarity)f0.info.Text=
'environ '..ac(math.ceil(f_.n))..' tirages'..(f_.cap and', garanti \u{e0} '..ac(
f_.cap)or'')..'   \u{b7}   de quoi en faire '..ac(f_.left)f0.eta.Text=fX>30 and
'~ '..fO(f_.n/fX*3600)or'auto \u{e9}teint'end for fZ=#fY+1,#fL do fL[fZ].card.
Visible=false end fK.CanvasSize=n(0,#fY*42)local fZ=0 for f_=1,7 do fZ=math.max(
fZ,(fp.days[os.date('%Y-%m-%d',os.time()-(7-f_)*86400)]or{}).p or 0)end for f_,
f0 in fN do local f1=os.time()-(7-f_)*86400 local f2=(fp.days[os.date('%Y-%m-%d'
,f1)]or{}).p or 0 local f3=fZ>0 and math.max(2,46*f2/fZ)or 2 f0.bar.Size=n(40,f3
)f0.bar.Position=n(14+(f_-1)*65+10,88-f3)f0.value.Text=f2>0 and ac(f2)or''f0.day
.Text=os.date('%d/%m',f1)end end local fR=false local fS fS=x(fb,0,404,478,
'Mettre \u{e0} jour SGHub',function()if fR then return end fR=true fS.Text=
'T\u{e9}l\u{e9}chargement...'task.spawn(function()local fT,fU=pcall(function()if
cJ and isfile('Pulse.luau')then return readfile('Pulse.luau')end return game:
HttpGet(
[[https://raw.githubusercontent.com/SpeedyGodsHub/SGHub/main/SGHub.luau]])end)
local fV=fT and type(fU)=='string'and#fU>50000 and loadstring(fU,'SGHub')if not
fV then fR=false fS.Text='\u{c9}chec, r\u{e9}essaie plus tard'return end fS.Text
='Mise \u{e0} jour...'task.wait(6)fV()end)end)function l.drawMore(fT)if a3==20
then fQ(fT)return end for fU,fV in fC do a5(fV,k.profile==fU)end fD.Text=k.
rateBy=='c'and'Coins'or'Power'local fU=fF()for fV,fW in fE do local fX=fU[fV]fW.
card.Visible=fX~=nil if fX then fW.name.Text=fV..'.  '..fq[fX.id]fW.rate.Text=
ac(fX.rate)..' / h   \u{b7}   '..fO(fX.s)end end fG.Text=fH and
"Je change l'ordre..."or#fU==0 and'Mesure en cours, il faut 1 min par endroit.'
or"Change l'ordre des raids et donjons dans Modes de jeu."end function l.
drawExtra(fT)if a3==16 then fa()elseif a3==17 then fd.Text=eE~=''and eE or k.
hook and'Lien enregistr\u{e9}'or"Aucun lien : rien n'est envoy\u{e9}"for fU,fV
in ff do l.flip(fV,'',fU=='eco'and k.eco==true or fU~='eco'and k.hookFor[fU]==
true)end else local fU=os.clock()-eQ.since fi.Text=eQ.coinsH and ac(eQ.coinsH)or
'Mesure...'fj.Text=eQ.coinsH and'+'..ac(eQ.coinsH/3600)..' / s'or''fk.Text=
string.format('+%s en %02d:%02d:%02d',ac(eQ.coins),fU//3600,fU//60%60,fU%60)
local function fV(fW,fX,fY,fZ)fm[fW].title.Text=fX fm[fW].info.Text=fY fm[fW].ok
.Text=fZ and'OK'or'\u{c0} faire'l.bind(fm[fW].ok,'TextColor3',fZ and'6CE5AF'or
'FFC46B')end local fW for fX,fY in dq.chain do if dJ(fY.zone)then fW=fY.zone end
end fV(1,'Meilleur monde : '..((dN[fW]or{}).DisplayName or tostring(fW)),
'Le dernier monde d\u{e9}bloqu\u{e9}, dans Farm > Combat',fT.zone==fW)local fX=(
(fT.LevelUp or{}).Points or{})local fY=0 for fZ,f_ in fX do fY+=f_ end fV(2,
'Points dans Coins : '..(fX.Coins or 0)..' / '..fY,
'\u{c0} faire dans le jeu, menu Stats. Regarde le prix de Reset avant.',fY>0 and
(fX.Coins or 0)>=fY*0.9)local fZ=fT.Artifacts or{}fV(3,'Artefact Coins',
'\u{c0} \u{e9}quiper dans le jeu, menu Artifacts',((fZ.Equipped or{}).
CoinsArtifact)==true)local f_,f0=0,false for f1,f2 in fl do f_+=fT.Inventory.
Items[f2._id]or 0 f0=f0 or k.drink[f2._id]==true end dq.coinPots=f0 fV(4,
'Boire les potions Coins','Tu en as '..f_,f0)fm[4].ok.Text=''l.flip(fn,'',f0)end
end end if cJ then local ez=cH[13]a8(ez,'Archive',
'Toutes les donn\u{e9}es du jeu \u{2014} visible seulement par toi.')local eA=
a6(ez,96,348)j('UIListLayout',eA,{Padding=UDim.new(0,4),SortOrder=Enum.SortOrder
.LayoutOrder})eA.AutomaticCanvasSize=Enum.AutomaticSize.Y local eB=0 local 
function eC()for eD,eE in eA:GetChildren()do if eE:IsA('GuiObject')then eE:
Destroy()end end eB=0 end local function eD(eE)eB+=1 local eF=w(eA,0,0,478,28,eE
,o,15)eF.LayoutOrder=eB eF.FontFace=l.serif eF.Size=n(478,28)end local function 
eE(eF,eG,eH)eB+=1 local eI=t(eA,0,0,478,24,'141A2C')eI.LayoutOrder=eB eI.Size=n(
478,24)w(eI,10,0,300,24,eF,q,12)if eG then a4(eI,250,0,218,24,eG,eH or cA,12)end
return eI end local eF for eG,eH in d:GetDescendants()do if eH:IsA(
'ModuleScript')and eH.Name=='StringUtils'then local eI,eJ=pcall(require,eH)if eI
then eF=eJ break end end end local function eG(eH)if eF then local eI,eJ=pcall(
function()return eF:abbreviate(eH)end)if eI then return eJ end end return ac(eH)
end local eH={mode=1,room=nil}local eI={}for eJ,eK in require(ad.Zones).
Directory do for eL,eM in eK.Spawners or{}do if eM.EnemyId then eI[tostring(eM.
EnemyId)]=eJ end end end local eJ={{'Ennemis',function()local eJ={}for eK,eL in
require(ad.Enemies).Directory do local eM=eI[eK]or'autre'eJ[eM]=eJ[eM]or{}table.
insert(eJ[eM],{id=eK,e=eL})end for eK,eL in eJ do eD('Ennemis \u{b7} '..eK)table
.sort(eL,function(eM,eN)return(eM.e.MaxHealth or 0)<(eN.e.MaxHealth or 0)end)for
eM,eN in eL do eE((eN.e.DisplayName or eN.id)..'  \u{b7}  '..tostring(eN.e.
Difficulty or''),eG(eN.e.MaxHealth or 0)..' PV')end end end},{'Champions',
function()for eJ,eK in require(ad.Player.ChampionsGachaConfig).Zones do eD(
'Champions \u{b7} '..eJ)for eL,eM in eK.Champions or{}do local eN=eM.Drop if eN
then eE((eN.Name or eN.Id)..'  \u{b7}  '..tostring(eM.Rarity and eM.Rarity.Name)
,'x'..tostring(eN.Multiplier))end end end end},{'Raids',function()local eJ=
require(ad:FindFirstChild('Dungeon',true))local eK={{n='Frooze',m=require(ad:
FindFirstChild('Raid',true)),kind='wave'},{n='No\u{eb}l',m=require(ad:
FindFirstChild('ChristmasRaid',true)),kind='wave'},{n='Shadow',m=require(ad.
Gamemodes.ShadowRaid),kind='wave'},{n='Easy',m=eJ,phase=eJ.PHASES[1],kind='room'
},{n='Medium',m=eJ,phase=eJ.PHASES[2],kind='room'},{n='Hard',m=eJ,phase=eJ.
PHASES[3],kind='room'}}local function eL()eC()local eM=eK[eH.mode]local eN=eM.
kind=='wave'and eM.m.WAVE_COUNT or eM.m.ROOM_AMOUNT if not eH.room or eH.room>eN
then eH.room=eN end eB+=1 local eO=t(eA,0,0,478,32,'0E1322')eO.LayoutOrder=eB eO
.Size=n(478,32)eO.BackgroundTransparency=1 for eP,eQ in eK do local eR=x(eO,(eP-
1)*80,0,77,eQ.n,function()eH.mode=eP eH.room=nil eL()end)eR.TextSize=12 a5(eR,eP
==eH.mode)end eB+=1 local eP=t(eA,0,0,478,34,'141A2C')eP.LayoutOrder=eB eP.Size=
n(478,34)w(eP,12,0,160,34,(eM.kind=='wave'and'Vague'or'Room')..'  '..eH.room..
' / '..eN,q,14)local function eQ(eR)eH.room=math.clamp(eH.room+eR,1,eN)eL()end
x(eP,250,3,34,'\u{2212}',function()eQ(-1)end)x(eP,288,3,46,'-10',function()eQ(-
10)end)x(eP,338,3,46,'+10',function()eQ(10)end)x(eP,388,3,34,'+',function()eQ(1)
end)x(eP,426,3,46,'Max',function()eH.room=eN eL()end)eD((eM.kind=='wave'and
'Vague 'or'Room ')..eH.room.."  \u{b7}  DPS moyen de toute l'\u{e9}quipe")local
eR=eM.kind=='wave'or eM.m.IsBossRoom(eH.room)local eS=eM.kind=='wave'and eM.m.
ENEMIES_PER_WAVE or eR and eM.m.BOSS_ADDS or eM.m.ENEMIES_PER_ROOM local eT=eM.
kind=='wave'and eM.m.WAVE_DURATION or eM.m.GetRoomDuration(eH.room)for eU=1,12
do eB+=1 local eV=t(eA,0,0,478,24,'141A2C')eV.LayoutOrder=eB eV.Size=n(478,24)w(
eV,10,0,66,24,eU..' j',q,12)local eW,eX,eY=pcall(function()local eW=eM.kind==
'wave'and eM.m.GetWaveEnemyHealth(eH.room)or eM.m.GetRoomEnemyHealth(eM.phase,eH
.room)local eX=eM.m.GetPartyHealthMultiplier(eU)return eW*eX,eW*eM.m.
GetBossHealthMultiplier(eH.room)*eX end)if eW then w(eV,52,0,130,24,'Mob  '..eG(
eX),r,12)w(eV,184,0,136,24,eR and'Boss  '..eG(eY)or'Pas de boss',r,12)a4(eV,318,
0,150,24,'DPS  '..eG((eX*eS+(eR and eY or 0))/eT),o,12)else a4(eV,80,0,388,24,
'\u{2014}',r,12)end end end eL()end},{'Update 1',function()local function eJ(eK)
return string.format('+%g %%',eK*100)end eD('Classes')local eK,eL={},0 for eM,eN
in require(ad.GachaConfig.ClassGacha).Items do local eO=eN.WeightOverride or eN.
Rarity.Weight eL+=eO table.insert(eK,{c=eN,w=eO})end table.sort(eK,function(eM,
eN)return eM.c.Rarity.Order<eN.c.Rarity.Order end)for eM,eN in eK do eE(eN.c.
Name..'  \u{b7}  '..eN.c.Rarity.Name..'  \u{b7}  '..string.format('%.3g %%',eN.w
/eL*100),'x'..eN.c.Multipliers[1].Amount..' '..eN.c.Multipliers[1].Type)end eD(
'Prestige')local eM=require(ad.Player.LevelConfig)for eN=0,eM.MAX_PRESTIGE do
eE('Prestige '..eN..'  \u{b7}  niveau max '..eM.GetMaxLevel(eN),eM.
GetPointsPerLevel(eN)..' pts / niveau')end eD('Rang de chasseur')local eN=
require(ad.HunterRankConfig)for eO,eP in eN.Ranks do eE('Rang '..eP.Letter..
'  \u{b7}  d\u{e8}s le niveau '..eP.FromLevel,eJ(eP.FromLevel*eN.POWER_PER_LEVEL
)..' Power')end eE('Niveau max  \u{b7}  '..eN.MAX_LEVEL,eJ(eN.MAX_LEVEL*eN.
POWER_PER_LEVEL)..' Power')eD('Ombres')local eO=require(ad.ShadowsConfig)eK={}
for eP,eQ in eO.Shadows do table.insert(eK,eQ)end table.sort(eK,function(eP,eQ)
return eP.Power<eQ.Power end)for eP,eQ in eK do eE(eQ.FullName,'x'..string.
format('%.4g',eQ.Power))end eD(
'Notes des ombres  \u{b7}  bonus de d\u{e9}g\u{e2}ts')for eP,eQ in eO.CLASSES do
eE('Note '..eQ.Letter,eJ(eQ.Damage))end end},{'Titres',function()eD('Titres')for
eJ,eK in(require(ad.Titles).Directory or{})do eE(type(eK)=='table'and(eK.
DisplayName or eJ)or tostring(eK),tostring(eJ),p)end end},{'Notations',function(
)eD('Notations  \u{b7}  du plus petit au plus grand')local eJ={'mille','million'
,'milliard','billion','billiard','trillion','trilliard','quadrillion',
'quadrilliard','quintillion','quintilliard'}for eK=1,102 do local eL=eG(10^(3*eK
)):match('^[%d%.,]+%s*(%a%w*)$')if not eL then break end local eM=ab[eK+1]eE(eL
..(eJ[eK]and'  \u{b7}  '..eJ[eK]or'')..(eM and eM~=eL and'  \u{b7}  '..eM..
' dans SGHub'or''),'1 et '..(3*eK)..' z\u{e9}ros')end end}}local eK={}for eL,eM
in eJ do eK[eL]=x(ez,(eL-1)*80,56,77,eM[1],function()for eN,eO in eK do a5(eO,eN
==eL)end eC()eM[2]()eA.CanvasPosition=Vector2.zero end)eK[eL].TextSize=12 end
a5(eK[1],true)eJ[1][2]()end local function ez(eA)if a3==8 then for eB,eC in di
do eC.here.Visible=eA.zone==eC.key if eC.g then local eD,eE=0,0 for eF in eC.g.
Items do eE+=1 if((eA.GachaOwned or{})[eC.id]or{})[eF]then eD+=1 end end eC.
owned.Text=eD..' / '..eE eC.tile.Text=eC.g.DisplayName..'    \u{b7}    '..eD..
' / '..eE..' obtenus    \u{203a}'local eF=eC.g.Cost local eG=eA.Inventory.Items[
eF.SubType]or 0 local eH=require(ad.Items).Directory[eF.SubType]eC.status.Text=
ac(eG)..' '..(eH and eH.DisplayName or eF.SubType)..'   \u{b7}   '..eF.Amount..
' par tirage'else eC.status.Text='Voir les syst\u{e8}mes de la zone'end end
elseif a3>=19 then l.drawMore(eA)elseif a3>=16 then l.drawExtra(eA)elseif a3==7
then dq.draw(eA)elseif a3==9 then l.drawGames(eA)elseif a3==11 then l.drawAuto(
eA)elseif a3==12 then l.drawSummon(eA)elseif a3==14 then l.drawMerchant(eA)
elseif a3==15 then l.drawProg(eA)end end local eA={}local function eB()cP:
ClearAllChildren()local eC=cM.Text:lower()local eD=0 local function eE(eF,eG)if
eD>=7 or not eF:lower():find(eC,1,true)then return end x(cP,8,7+eD*34,344,eF,
function()cM.Text=''cP.Visible=false eG()end)eD+=1 end if eC~=''then for eF,eG
in cG do eE(eG,function()bi(eF)end)end for eF,eG in di do eE(eG.c.DisplayName..(
eG.g and'  \u{b7}  '..eG.g.DisplayName or''),function()bi(8)dh.CanvasPosition=
Vector2.new(0,(eF-1)*141)end)end eE('Apparence et th\u{e8}mes',function()bi(6)l.
switch(true)end)eE('R\u{e9}glages  \u{b7}  Mode anonyme et raccourci',function()
bi(6)end)end if eD==0 and eC~=''then w(cP,12,4,330,35,'Aucun r\u{e9}sultat',r,14
)eD=1 end cP.Size=n(360,13+eD*34)cP.Visible=eD>0 end cM:
GetPropertyChangedSignal('Text'):Connect(eB)local eC=-3 function l.tick(eD,eE)if
not cD.Visible then return end cV.Text=k.anon and'Joueur priv\u{e9}'or'@'..b.
Name cU.Image=k.anon and''or aM if eD-eC>=0.8 then eC=eD local eF=e:get()cX.Text
=tostring(eF.zone)cY.Text=string.format('%02d:%02d:%02d',eE//3600,eE//60%60,eE%
60)cW.Text=bQ.Text..' Power'ez(eF)end end local eD=l.onPage l.onPage=function()
eC=-3 cM.Text=''eD()cV.Text=k.anon and'Joueur priv\u{e9}'or'@'..b.Name cU.Image=
k.anon and''or aM end local function eE(eF)if eF:IsA('TextButton')and not eF:
IsDescendantOf(da)and not eF:IsDescendantOf(cE)and not eF:IsDescendantOf(cP)then
eF.Activated:Connect(function()if eF.Text~=''then c2(2,eF.Text:sub(1,40))end end
)end end for eF,eG in s:GetDescendants()do eE(eG)end _(s.DescendantAdded,eE)c2(3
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