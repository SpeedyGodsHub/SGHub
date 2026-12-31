if not game:IsLoaded()then game.Loaded:Wait()end local a=game:GetService('Players')while not a.LocalPlayer do a:GetPropertyChangedSignal('LocalPlayer'):Wait()
end local b=a.LocalPlayer local c=b:WaitForChild('PlayerGui')local d=game:GetService('ReplicatedStorage')local e=require(d:WaitForChild('Client'):WaitForChild(
'General'):WaitForChild('ProfileManager'))local f=os.clock()+45 while true do local g,h=pcall(function()return e:get()end)if g and h and h.Power~=nil and h.
Stats and h.Inventory and h.Equipped then break end if os.clock()>f then error('SGHub : profil indisponible pour @'..b.Name)end task.wait(0.25)end local g=
require(d.Shared.Configs.Player.RankupConfig)local h=game:GetService('UserInputService')local i=getgenv()for j,k in{'DPS_CALC','DPS_CALCULATOR'}do local l=i[k]
if l and l.Unload then pcall(l.Unload,l)end end local function j(k,l,m)local n=Instance.new(k)for o,p in m do n[o]=p end n.Parent=l return n end local k=i.
PulseInterface or{anon=false,key=Enum.KeyCode.RightShift,zoom=1}if not i.PulseInterface then local l,m=pcall(function()return game:GetService('HttpService'):
JSONDecode(readfile('Pulse-'..b.UserId..'.json')).ui end)if l and type(m)=='table'then for n,o in{'style','tint','fade','curve','plain','hud','zoom','orb',
'chip','cam','hook','hookFor','eco','profile','rateBy'}do k[o]=m[o]end k.zoom=k.zoom or 1 pcall(function()k.key=Enum.KeyCode[m.key]end)end end i.PulseInterface=
k local l={}l.options={{'Hina','EDB35C','DE3B57','12080D','1C0C14','170910'},{'\u{c9}clipse','FFAB69','FF709F','100F17','1C1A27','2B2436'},{'Arctique','69E5FF',
'A18AFF','080F20','131D35','1D2D48'},{'Jade','55F3B1','9BDEFF','091516','102524','1A3335'},{'Sakura','FF96CA','C29DFF','180F1F','27172F','382342'},{'Lunaire',
'DBC4FF','8F97FF','110F20','1E1934','2C2548'},{'Graphite','F6F7FF','ABBCD6','101113','1C1E23','2A2D35'}}k.style=l.options[k.style]and k.style or 1 k.fade=k.fade
or 0 l.bindings={}l.fresh=0 function l.palette()local m=l.options[k.style]local n,o=Color3.fromHex(k.tint or m[2]),Color3.fromHex(m[3])local p,q,r=Color3.
fromHex(m[4]),Color3.fromHex(m[5]),Color3.fromHex(m[6])local s={}local function t(u,v)for w in u:gmatch('%S+')do s[w]=v end end t('5DF1CD 78FBD2 61E3FF',n)t(
'BCA6FF 41BCFA B496FF',o)t('0C1020 080B17 19112E',p)local u=Color3.new(1,1,1)t('070B16',q:Lerp(o,0.17))t('0E1322 10172B',p:Lerp(q,0.45))t(
'141A2C 101628 101326 181933 1C2938',q)t('174961',q:Lerp(u,0.09))t('SWITCH 34425A 232E45',q:Lerp(u,0.15))t('7586AB',q:Lerp(u,0.4))t(
[[13192B 171E31 182338 1A2336 181F32 192236 171D33 121A2B 1A1F37 171F30]],q)t('212B40 29334B 344163 343052 33435C',r)t('1C273F 1F3147',q:Lerp(o,0.07))t(
'20414B 1A3442',q:Lerp(n,0.17))t('153D42',q:Lerp(n,0.09))t('352954',q:Lerp(o,0.13))t('46536E 354261 405076 496892 2B3858',q:Lerp(u,0.3))t('304259 2C3850',q:
Lerp(o,0.16))t('102A2A 0D1D30',Color3.fromHex('11121A'))t('A6B1C9',Color3.fromHex(k.style==1 and'AD9CA3'or'BAC0D1'))l.colors=s end l.palette()local function m(n
)return l.colors[n]or Color3.fromHex(n)end function l.bind(n,o,p)local q=l.bindings[n]if not q then q={}l.fresh+=1 if l.fresh>1500 then l.fresh=0 for r in l.
bindings do if not r:IsDescendantOf(l.gui)then l.bindings[r]=nil end end end end l.bindings[n]=q q[o]=p n[o]=m(p)return n end function l.apply()l.palette()for n
,o in pairs(l.bindings)do if n.Parent then for p,q in o do if p=='Gradient'then n.Color=ColorSequence.new(m(q[1]),m(q[2]))else n[p]=m(q)end end end end end
local n=UDim2.fromOffset l.bold=Font.new('rbxasset://fonts/families/Montserrat.json',Enum.FontWeight.SemiBold)l.medium=Font.new(
'rbxasset://fonts/families/Montserrat.json',Enum.FontWeight.Medium)l.serif=Font.new('rbxasset://fonts/families/Merriweather.json',Enum.FontWeight.Bold)local o,p
,q,r='5DF1CD','BCA6FF','F4F6FF','A6B1C9'local s=j('ScreenGui',c,{Name='PulseAP2',ResetOnSpawn=false,DisplayOrder=120,ZIndexBehavior=Enum.ZIndexBehavior.Sibling}
)l.gui=s local function t(u,v,w,x,y,z,A)local B=j(A or'Frame',u,{Position=n(v,w),Size=n(x,y),BackgroundColor3=m(z),BorderSizePixel=0})j('UICorner',B,{
CornerRadius=UDim.new(0,10)})return l.bind(B,'BackgroundColor3',z)end local u=t(s,200,40,666,554,'0C1020')j('UIStroke',u,{Color=m('46536E')})u:
FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(0,18)local v=j('UIScale',u,{})local function w(x,y,z,A,B,C,D,E)local F=j('TextLabel',x,{Position=n(y,z),
Size=n(A,B),BackgroundTransparency=1,Text=C,TextColor3=m(D),TextSize=E,FontFace=l.bold,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.
AtEnd})if E<=13 then F.FontFace=l.medium end return l.bind(F,'TextColor3',D)end local function x(y,z,A,B,C,D)local E=t(y,z,A,B,30,'29334B','TextButton')E.Text=C
E.TextColor3=m(q)E.FontFace=l.medium E.TextSize=13 E.TextTruncate=Enum.TextTruncate.AtEnd E.AutoButtonColor=false local F=j('UIStroke',E,{Name='Line',
Transparency=0.88,ApplyStrokeMode=Enum.ApplyStrokeMode.Border})l.bind(F,'Color',q)E.MouseEnter:Connect(function()F.Transparency=0.5 end)E.MouseLeave:Connect(
function()F.Transparency=E:GetAttribute('On')and 0.45 or 0.88 end)E.Activated:Connect(D)return E end local y=0 local z=true local A=d.Shared.Multipliers.Sources
local B=require(A.Champions)local C=require(A.Achievements)local D=require(d.Shared.Configs.Champions).Directory local function E(F,G)local H=1 local function I
(J)H+=(J.mult and J.mult.Power or 0)end F(G,I,I)return H end local F,G={},{}local function H()local I=e:get()local J=table.clone(I)J.Inventory=table.clone(I.
Inventory)local K=table.clone(I.Inventory.Champions or{})J.Inventory.Champions=K J.Equipped=table.clone(I.Equipped)local L=table.clone(I.Equipped.Champions or{}
)J.Equipped.Champions=L local M=E(B,I)local N,O=nil,1 local P={}for Q,R in L do if R then table.insert(P,Q)end end for Q,R in K do J.Equipped.Champions={[Q]=
true}local S=E(B,J)if S>O or(S==O and not N)then N,O=R,S end end J.Equipped.Champions=L if z then y=math.max(y,-#P)if y>0 and not N then error('Inventaire vide'
)end for Q=1,y do local R='PulseCopy'..Q K[R]=table.clone(N)L[R]=true end for Q=1,-y do local R,S=nil,-1 for T,U in L do if U then local V=table.clone(L)V[T]=
nil J.Equipped.Champions=V local W=E(B,J)if W>S then R,S=T,W end end end L[R]=nil end J.Equipped.Champions=L end local Q=N and((D[N.Id]and D[N.Id].Name or N.Id)
..'  \u{2022}  Niv. '..tostring(N.Level or 1))or'Aucun perso'local R=E(B,J)/M J.Achievements=table.clone(I.Achievements or{})for S,T in F do if T then J.
Achievements[S]=os.time()end end return{name=Q,score=O,ratio=R,size=#P,ach=E(C,J)/E(C,I)}end local I=require(d.Shared.Configs.Achievements)local J,K,L=-2,nil,''
local function M(N)local O=tostring(y)..tostring(z)for P,Q in F do if Q then O=O..P end end if O~=L or N-J>=2 then J,L=N,O local P,Q=pcall(H)K=P and Q or nil
end return K end local N=e:get('Stats.PowerGained')local O=os.clock()l.hourMode=1 l.eventTotal=0 l.eventStart=O l.eventLast=e:get('ChristmasPower')local P,Q,R,S
,T,U={},0,0,0,0,0 local V=e:get('Stats.DamageDealt')local W,X={},0 local function Y()table.clear(W)X=0 N=e:get('Stats.PowerGained')O=os.clock()l.eventTotal=0 l.
eventStart=O l.eventLast=e:get('ChristmasPower')z=true table.clear(F)table.clear(P)Q,R,S,T,U,y=0,0,0,0,0,0 V=e:get('Stats.DamageDealt')end local Z={}local 
function _(aa,ab)table.insert(Z,aa:Connect(ab))end local aa={Reset=Y}function aa:Unload()if self.farm and self.farm.spending then pcall(self.farm.spend,false)
end if self.farm and self.farm.eco then self.farm.eco(false)end if self.farm and self.farm.eyeOff then self.farm.eyeOff()end for ab,ac in Z do ac:Disconnect()
end s:Destroy()if i.DPS_CALCULATOR==aa then i.DPS_CALCULATOR=nil end end i.DPS_CALCULATOR=aa function l.quiet(ab)ab.BackgroundTransparency=1 ab.Line.Enabled=
false return ab end function l.chevron(ab,ac,ad)local ae=j('Frame',ab,{Name='Chevron',Position=n(ac,ad),Size=n(9,7),BackgroundTransparency=1})for af,ag in{{0,1,
4.5,5.5},{4.5,5.5,9,1}}do local ah=t(ae,0,0,math.sqrt(4.5^2+4.5^2)+0.6,1.5,r)ah.AnchorPoint=Vector2.new(0.5,0.5)ah.Position=n(0,0)ah.Position=UDim2.fromOffset((
ag[1]+ag[3])/2,(ag[2]+ag[4])/2)ah.Rotation=math.deg(math.atan2(ag[4]-ag[2],ag[3]-ag[1]))end return ae end function l.primary(ab)l.bind(ab,'BackgroundColor3',o)l
.bind(ab,'TextColor3','102A2A')end function l.flip(ab,ac,ad)ad=ad==true local ae=ab:FindFirstChild('Switch')if not ae then ab.TextXAlignment=Enum.TextXAlignment
.Left j('UIPadding',ab,{PaddingLeft=UDim.new(0,9)})ae=t(ab,0,0,32,18,'33435C')ae.Name='Switch'ae.AnchorPoint=Vector2.new(1,0.5)ae.Position=UDim2.new(1,-7,0.5,0)
ae:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(1,0)local af=j('UIGradient',ae,{Enabled=false})l.bindings[af]={Gradient={o,p}}af.Color=ColorSequence.
new(m(o),m(p))local ag=t(ae,2,2,14,14,r)ag.Name='Knob'ag:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(1,0)if ac==''then l.quiet(ab)end end if ab.Text
~=ac then ab.Text=ac end if ae:GetAttribute('On')==ad then return end ae:SetAttribute('On',ad)ae:FindFirstChildOfClass('UIGradient').Enabled=ad l.bind(ae,
'BackgroundColor3',ad and'FFFFFF'or'SWITCH')l.bind(ae.Knob,'BackgroundColor3',ad and'0D1D30'or r)game:GetService('TweenService'):Create(ae.Knob,TweenInfo.new(
0.15,Enum.EasingStyle.Quad),{Position=n(ad and 16 or 2,2)}):Play()end function l.closeSelect()if l.menu then l.menu:Destroy()l.menu=nil end end function l.
select(ab,ac,ad)ab.TextXAlignment=Enum.TextXAlignment.Left j('UIPadding',ab,{PaddingLeft=UDim.new(0,11)})local ae=l.chevron(ab,0,0)ae.AnchorPoint=Vector2.new(1,
0.5)ae.Position=UDim2.new(1,-11,0.5,0)ab.Activated:Connect(function()l.closeSelect()local af=j('TextButton',l.root,{Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,Text='',AutoButtonColor=false,ZIndex=30})l.menu=af af.Activated:Connect(l.closeSelect)local ag=l.root.AbsoluteSize.X/812 local ah=(ab.
AbsolutePosition-l.root.AbsolutePosition)/ag local ai,aj=ab.AbsoluteSize.X/ag,ac()local ak=math.min(#aj*30+8,250)local al=ah.Y+ab.AbsoluteSize.Y/ag+4 if al+ak>
606 then al=math.max(8,ah.Y-ak-4)end local am=t(af,ah.X,al,ai,ak,'10172B')j('UIStroke',am,{Color=m(q),Transparency=0.85})local an=j('ScrollingFrame',am,{
Position=n(4,4),Size=n(ai-8,ak-8),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=2,ScrollBarImageColor3=m(r),CanvasSize=n(0,#aj*30)})for ao,ap in
aj do local aq=x(an,0,(ao-1)*30,ai-10,ap[1],function()l.closeSelect()ad(ap[2])end)l.quiet(aq)aq.TextSize=12 aq.TextXAlignment=Enum.TextXAlignment.Left j(
'UIPadding',aq,{PaddingLeft=UDim.new(0,8)})if ap[1]==ab.Text then l.bind(aq,'TextColor3',o)end aq.MouseEnter:Connect(function()aq.BackgroundTransparency=0.3 end
)aq.MouseLeave:Connect(function()aq.BackgroundTransparency=1 end)end end)end function l.float(ab,ac,ad,ae,af)local ag,ah,ai,aj local function ak(al,am)local an=
s.AbsoluteSize ab.Position=n(math.clamp(al,8,math.max(8,an.X-ab.Size.X.Offset-8)),math.clamp(am,0,math.max(0,an.Y-ab.Size.Y.Offset)))end local al=k[ac]or{ad,ae}
ak(al[1],al[2])_(s:GetPropertyChangedSignal('AbsoluteSize'),function()local am=k[ac]or{ad,ae}ak(am[1],am[2])end)ab.InputBegan:Connect(function(am)if am.
UserInputType==Enum.UserInputType.MouseButton1 or am.UserInputType==Enum.UserInputType.Touch then ag,ah,ai,aj=am,am.Position,ab.Position,false end end)_(h.
InputChanged,function(am)if ag and(am==ag or ag.UserInputType==Enum.UserInputType.MouseButton1 and am.UserInputType==Enum.UserInputType.MouseMovement)then local
an=am.Position-ah if an.Magnitude>5 then aj=true end if aj then ak(ai.X.Offset+an.X,ai.Y.Offset+an.Y)k[ac]={ab.Position.X.Offset,ab.Position.Y.Offset}end end
end)_(h.InputEnded,function(am)if am~=ag then return end ag=nil if af and not aj then af()end end)end local ab={'','K','M','B','T','Qa','Qi','Sx','Sp','Oc','No'
,'Dc'}local function ac(ad)local ae=1 while ad>=1000 and ae<#ab do ad/=1000 ae+=1 end if ad>=1000 then return string.format('%.2fe%d',ad/10^math.floor(math.
log10(ad)),33+math.floor(math.log10(ad)))end return(ae==1 and tostring(math.floor(ad))or string.format('%.2f',ad)..ab[ae])end local ad=d.Shared.Configs local 
function ae()local af=e:get()local ag,ah={},{}local function ai(aj,ak,al,am,an)table.insert(ag,{group=aj,name=ak,info=al,ratio=am,category=an or ak})end local 
function aj(ak,al)local am,an=pcall(al)if not am then table.insert(ah,ak..' '..tostring(an))ai(3,ak,'Donn\u{e9}es indisponibles')end end local function ak(al,am
)local an=table.clone(al[am]or{})al[am]=an return an end local function al(am,an,ao,ap,aq,ar)local as=require(A[am])local function at(au)local av=1 local 
function aw(ax)if not aq or ax.id==aq then av+=(ax.mult and ax.mult.Power or 0)end end as(au,aw,aw)return av end local au=table.clone(af)ap(au)local av=at(au)/
at(af)if av>1.000001 then ai(1,an,ao,av,ar or am)end return av end local function am(an,ao)table.sort(ao)if#ao==0 then ai(2,an,'Collection compl\u{e8}te')end
for ap,aq in ao do ai(2,an,aq)end end for an,ao in A:GetChildren()do if ao:IsA('ModuleScript')then aj(ao.Name,function()local function ap(aq)local ar=aq.mult
and aq.mult.Power if ar and ar>0 then ai(3,ao.Name..'  \u{b7}  \u{d7}'..(ar<999 and string.format('%.2f',1+ar)or ac(1+ar)),tostring(aq.sourceName or aq.id or ao
.Name),nil,ao.Name)end end require(ao)(af,ap,ap)end)end end aj('Succ\u{e8}s',function()for an,ao in G do if not(af.Achievements or{})[ao.id]then local ap=I.
Directory[ao.id]local aq,ar=pcall(I.GetStatValue,I,ap,af)local as=aq and type(ar)=='number'and type(ap.Target)=='number'and('  \u{b7}  '..ac(ar)..' / '..ac(ap.
Target))or''local at=string.lower(ao.id..' '..(ap.Category or'')..' '..(ap.Statistic or''))local au=at:find('raid')and'Succ\u{e8}s de raid'or at:find('dungeon')
and'Succ\u{e8}s de donjon'or'Autres succ\u{e8}s'al('Achievements',ao.title,'Succ\u{e8}s +'..ao.value..' %'..as,function(av)ak(av,'Achievements')[ao.id]=os.time(
)end,nil,au)end end end)aj('Champions',function()local an=require(ad.Player.ChampionsConfig)local ao=af.Inventory.Champions or{}local ap=af.Equipped.Champions
or{}local aq,ar={},{}local as,at=nil,-1 for au,av in ao do aq[av.Id]=true if ap[au]then local aw=table.clone(af)ak(ak(aw,'Equipped'),'Champions')[au]=nil local
ax=E(B,aw)if ax>at then at,as=ax,au end if(av.Level or 1)<an.MAX_LEVEL then al('Champions',D[av.Id].Name..' \u{2192} niv. '..an.MAX_LEVEL,
'\u{c9}quip\u{e9} \u{b7} niveau '..(av.Level or 1),function(ay)ak(ak(ak(ay,'Inventory'),'Champions'),au).Level=an.MAX_LEVEL end)end end end local function au(av
,aw,ax)local ay=ak(ak(av,'Equipped'),'Champions')if as then ay[as]=nil end if not ax then ax='PulseAudit'ak(ak(av,'Inventory'),'Champions')[ax]={Id=aw,Level=an.
MAX_LEVEL,Exp=0}end ay[ax]=true end local av={}for aw,ax in ao do if not ap[aw]and not av[ax.Id..':'..tostring(ax.Level)]then av[ax.Id..':'..tostring(ax.Level)]
=true al('Champions','\u{c9}quiper '..D[ax.Id].Name,'D\u{e9}j\u{e0} poss\u{e9}d\u{e9} \u{b7} niv. '..(ax.Level or 1),function(ay)au(ay,ax.Id,aw)end)end end for
aw,ax in D do if not aq[aw]then local ay=''for az,aA in require(ad.Champions).Zones do if aA[aw]then ay=az break end end table.insert(ar,ax.Name..' \u{b7} '..ay
)al('Champions',ax.Name..' \u{b7} niv. '..an.MAX_LEVEL,ay..' \u{b7} '..(as and'remplace le plus faible'or'\u{e0} \u{e9}quiper'),function(az)au(az,aw)end)end end
am('Persos hors inventaire',ar)end)local an={CurseGacha='Curse',ChristmasGacha='SantasCrew',LineageGacha='Lineage',DoujutsuGacha='Doujutsu'}for ao,ap in
require(ad.GachaConfig).Directory do aj(ao,function()local aq=(af.GachaOwned or{})[ao]or{}local ar={}for as,at in ap.Items do if not aq[as]then table.insert(ar,
at.Name..' \u{b7} '..tostring(ap.RequireZone or''))end if an[ao]then local au=(((af.GachaUpgrades or{})[ao]or{})[as]or{}).Level or 1 local av=ap.Progression and
#ap.Progression.Requirements+1 or 1 local function aw(ax)al('Gacha',at.Name..' \u{b7} niv. '..ax,ap.DisplayName..' \u{b7} '..(not aq[as]and'\u{e0} obtenir'or ax
>au and'\u{e0} am\u{e9}liorer'or'\u{e0} \u{e9}quiper'),function(ay)ak(ay,'Equipped')[an[ao] ]=as ak(ak(ay,'GachaOwned'),ao)[as]=true ak(ak(ay,'GachaUpgrades'),
ao)[as]={Level=ax,Progress=0}end,'Gacha/'..ao)end if aq[as]and af.Equipped[an[ao] ]~=as then aw(au)end if not aq[as]or au<av then aw(av)end elseif ao==
'SwordGacha'and af.Swords then local au=0 for av,aw in af.Swords.List or{}do if aw.Id==as then au=math.max(au,aw.Stars or 0)end end for av,aw in{'Right','Left'}
do if aw=='Right'or af.Swords.Left then al('Swords',at.Name..' \u{b7} '..au..' \u{2605}','\u{c9}p\u{e9}e \u{b7} '..(aw=='Right'and'droite'or'gauche'),function(
ax)local ay=ak(ax,'Swords')ak(ay,'List').PulseAudit={Id=as,Stars=au}ay[aw]='PulseAudit'ak(ax,'Equipped')[aw=='Right'and'Sword'or'SwordLeft']=as end)end end end
end am('Gacha \u{b7} '..ap.DisplayName,ar)end)end aj('Progression',function()local ao=require(ad.Player.UpgradesConfig).Upgrades.Power local ap=af.Upgrades.
Power or 0 if ap<#ao.Costs then al('Upgrades','Power \u{b7} niv. '..(ap+1),'Donjon \u{b7} co\u{fb}t '..ac(ao.Costs[ap+1]),function(aq)ak(aq,'Upgrades').Power=ap
+1 end)end if af.Rankup.Level<g.MAX_LEVEL then al('Rankup','Rang '..(af.Rankup.Level+1),'Apr\u{e8}s le prochain rebirth',function(aq)ak(aq,'Rankup').Level+=1
end)end for aq,ar in require(ad.ProgressionsConfig).List do local as=af.Progressions.Levels[aq]or 0 if as<ar.MaxLevel then al('Progressions',ar.DisplayName,
'Niv. '..as..' \u{2192} '..(as+1),function(at)ak(ak(at,'Progressions'),'Levels')[aq]=as+1 end)end end end)aj('Missions secr\u{e8}tes',function()for ao,ap in
require(ad.Quests).Directory do if ap.SecretPowerPercent and not af.Missions.Finished[ao..'_1']then al('SecretMissions','Secret \u{b7} '..ap.ZoneRestriction,
'Mission +'..ap.SecretPowerPercent..' %',function(aq)ak(ak(aq,'Missions'),'Finished')[ao..'_1']=os.time()end)end end end)aj('Niveau',function()local ao=require(
ad.Player.LevelConfig)local ap=ao.GetAvailablePoints(af.LevelUp)if ap>0 or af.LevelUp.Level<ao.MAX_LEVEL then al('Level','Point en Power',ap>0 and(ap..
' points disponibles')or'Au prochain niveau',function(aq)local ar=ak(aq,'LevelUp')if ap==0 then ar.Level+=1 end local as=ak(ar,'Points')as.Power=(as.Power or 0)
+1 end)end end)aj('Amis',function()local ao=require(ad.FriendsBoostConfig)if(af.FriendsBoost or 0)<ao.MAX_FRIENDS then al('FriendsBoost','Un ami en ligne',
'M\u{ea}me serveur \u{b7} '..(af.FriendsBoost or 0)..'/'..ao.MAX_FRIENDS,function(ap)ap.FriendsBoost=(af.FriendsBoost or 0)+1 end)end end)aj('Artefacts',
function()local ao=require(ad.ArtifactsConfig)local ap=af.Artifacts.Owned.PowerArtifact or 0 if ap<ao.MAX_LEVEL or not af.Artifacts.Equipped.PowerArtifact then
local aq=math.min(ap+1,ao.MAX_LEVEL)al('Artifacts','Power Artifact \u{b7} niv. '..aq,'Obtenir ou am\u{e9}liorer puis \u{e9}quiper',function(ar)local as=ak(ar,
'Artifacts')ak(as,'Owned').PowerArtifact=aq ak(as,'Equipped').PowerArtifact=true end)end end)for ao,ap in{{'Titles','Titles','Title','Titres'},{'AurasConfig',
'Auras','Aura','Auras'},{'AccessoriesConfig','Accessories','Accessory','Accessoires'}}do aj(ap[4],function()local aq={}for ar,as in require(ad[ap[1] ]).
Directory do local at=af[ap[2] ].Owned[ar]local au=as.DisplayName or ar if not at then table.insert(aq,au)end al(ap[3],au,ap[4]..' \u{b7} '..(at and
'poss\u{e9}d\u{e9}'or'\u{e0} obtenir'),function(av)local aw=ak(av,ap[2])ak(aw,'Owned')[ar]=ap[2]=='Accessories'and{}or true if ap[2]=='Titles'then ak(av,
'Equipped').Title=ar else aw[as.Zone=='christmasvillage'and ap[2]=='Accessories'and'ChristmasEquipped'or'Equipped']=ar end end)end am(ap[4],aq)end)end aj(
'Index',function()local ao=require(ad.IndexConfig)for ap,aq in ao.Zones do local ar,as=ao.GetZoneChampionsCompletion(af,ap)local at=aq.Boosts.Champions if ar<as
and at and at.Stat=='Power'then al('Index','Index \u{b7} '..ap,ar..'/'..as..' persos d\u{e9}couverts',function(au)local av=ak(ak(au,'Index'),'Champions')for aw
in require(ad.Champions).Zones[ap]or{}do av[aw]=true end end)end end local ap,aq=ao.GetAvatarsCompletion(af)if ap<aq then al('Collection','Collection avatars',
ap..'/'..aq..' hors \u{e9}v\u{e9}nements',function(ar)local as=ak(ak(ar,'Avatars'),'Owned')for at in ao.Zones do for au in require(ad.AvatarsConfig).GetZone(at)
do as[au]=as[au]or{Level=1,Progress=0}end end end)end end)aj('Avatars',function()local ao=require(ad.AvatarsConfig)local ap={}for aq,ar in require(ad.Enemies).
Directory do local as,at=pcall(ao.Get,aq)local au=as and at and at.Zone if as and au and ao.Multipliers[au]and ao.Multipliers[au][ar.Difficulty]then local av=af
.Avatars.Owned[aq]local aw=ar.DisplayName or aq if not av then table.insert(ap,aw..' \u{b7} '..au)end al('Avatar',aw..' \u{b7} niv. '..ao.MAX_LEVEL,
'Avatar \u{b7} '..(av and'poss\u{e9}d\u{e9}'or'\u{e0} obtenir'),function(ax)local ay=ak(ax,'Avatars')ak(ay,'Owned')[aq]={Level=ao.MAX_LEVEL,Progress=0}ay.
Equipped=aq end)end end am('Avatars',ap)end)table.sort(ag,function(ao,ap)if(ao.ratio or 0)~=(ap.ratio or 0)then return(ao.ratio or 0)>(ap.ratio or 0)end return
ao.name..ao.info<ap.name..ap.info end)return ag,ah end local af=require(ad.Gamemodes.Raid)local ag=require(d.Shared.Multipliers)local ah=require(ad.Player.
AutoAttackConfig)local ai=require(ad.Player.AbilitiesConfig)local aj=af.WAVE_COUNT local ak=require(ad.Player.LevelConfig)local al=require(d.Client.UI.
PotionsHud)local am={}local an={}for ao,ap in require(ad.Items).Directory do if ap.Stat and ap.Duration and ap.Tier and ao:match('^Potion')then table.insert(am,
ap)end if ap.Stat=='Damage'or ap.Stat=='Divine'then if ap.Duration and ap.Tier then table.insert(an,ap)end end end table.sort(am,function(ao,ap)return ao._id<ap
._id end)local function ao()local ap=table.clone(e:get())local aq,ar,as={},{},{}for at,au in am do local av=au._id local aw=al:GetRemaining(av)or 0 if aw>0 then
aq[av]=aw as[av]=al:IsWaiting(av)ar[av]=al:IsPaused(av)or as[av]or nil end end ap.Potions={Active=aq,Paused=ar}return ap,as end local function ap(aq)local ar=
math.ceil(aq)if ar>=3600 then return string.format('%02dh %02dm',ar//3600,ar//60%60)end return string.format('%02dm %02ds',ar//60,ar%60)end table.sort(an,
function(aq,ar)return aq._id<ar._id end)local function aq(ar,as)local at=table.clone(ar[as]or{})ar[as]=at return at end local function ar(as,at,au)local av=
table.clone(as)av.zone='Raid'local aw=at==4 local ax=at>=3 if at>=2 then local ay=aq(av,'LevelUp')local az=ak.GetSpentPoints(ay)+ak.GetAvailablePoints(ay)if aw
then ay.Level=ak.MAX_LEVEL az=ay.Level-1 end ay.Points={Damage=az}end if aw then aq(av,'Gamepasses')['2xDamage']=true av.Gamepasses.AutoAttack=true aq(av,
'AutoAttack').Interval=ah.MAX_INTERVAL_LEVEL aq(av,'Upgrades').Damage=#require(ad.Player.UpgradesConfig).Upgrades.Damage.Costs local ay=aq(aq(av,'Progressions')
,'Levels')for az,aA in require(ad.ProgressionsConfig).List do ay[az]=aA.MaxLevel end local az=aq(av,'Guild')az.Level=#require(ad.GuildConfig).Levels aq(az,
'Boosts').Attack=os.time()+3600 local aA=aq(av,'Achievements')for aB,aC in I.Directory do for aD,aE in aC.Boosts or{}do if aE.Stat=='Damage'or aE.Stat=='Attack'
then aA[aB]=os.time()end end end local aB=aq(aq(av,'Index'),'Champions')for aC in D do aB[aC]=true end local aC=aq(aq(av,'Avatars'),'Owned')for aD in require(ad
.IndexConfig).Zones do for aE in require(ad.AvatarsConfig).GetZone(aD)do aC[aE]={Level=1,Progress=0}end end end if ax then local ay=aq(av,'Artifacts')local az=
aq(ay,'Owned')if aw then az.DamageArtifact=require(ad.ArtifactsConfig).MAX_LEVEL end if(az.DamageArtifact or 0)>0 then ay.Equipped={DamageArtifact=true}end
local aA=aq(aq(av,'Titles'),'Owned')local aB=aq(av,'Equipped')local aC=0 for aD,aE in require(ad.Titles).Directory do if aA[aD]or aw then for aF,aG in aE.Boosts
or{}do if(aG.Stat=='Attack'or aG.Stat=='Damage')and aG.Amount>aC then aC=aG.Amount aA[aD]=true aB.Title=aD end end end end local aD=aq(av,'Accessories')local aE
=aq(aD,'Owned')local aF={}for aG,aH in require(ad.AccessoriesConfig).Directory do local aI=aH.Zone=='christmasvillage'and'ChristmasEquipped'or'Equipped'local aJ
=aH.Boosts.Damage or 0 if(aw or aE[aG])and aJ>(aF[aI]or 0)then aF[aI]=aJ aE[aG]=aE[aG]or{}aD[aI]=aG end end local aG=aq(av,'Abilities')local aH=aq(aG,'Owned')
local aI={}local aJ=aw and ai.MAX_SLOTS or math.max(ai.GetSlotCount(as),#as.Abilities.Equipped)for aK,aL in ai.Abilities do if aw then aH[aK]={Level=ai.
MAX_LEVEL,Kills=0}end if aH[aK]then local aM=ai.GetStats(aL,aH[aK].Level)table.insert(aI,{id=aK,score=aM.Damage/aM.Cooldown})end end table.sort(aI,function(aK,
aL)return aK.score>aL.score or(aK.score==aL.score and aK.id<aL.id)end)aG.Equipped={}for aK=1,math.min(aJ,#aI)do aG.Equipped[aK]=aI[aK].id end end local ay=aq(av
,'Potions')local az=aq(ay,'Active')local aA=aq(ay,'Paused')local aB,aC=nil,0 for aD,aE in an do local aF=aE._id local aG=(az[aF]or 0)>0 or(as.Inventory.Items[aF
]or 0)>0 if(aw or aG)and aE.Tier>aC then aC=aE.Tier aB=aF end if ax or au then az[aF]=nil aA[aF]=nil end end if ax or au then local aD=au or aB if aD and aD~=
'none'then az[aD]=3600 end end return av end local function as(at,au,av)local aw=ar(at,au,av)local ax={}local ay=ag:GetEntity(ax,aw)local az,aA=pcall(function()
local az=ag:GetDamage(ay,1)local aA=ah.GetInterval(aw.AutoAttack.Interval)local aB=(au==4 or aw.Settings.autoAttack)and az*ah.DAMAGE/aA or 0 local aC,aD=0,{}
local aE={}for aF,aG in aw.Abilities.Equipped do local aH=ai.Abilities[aG]local aI=aw.Abilities.Owned[aG]if aH and aI then local aJ=ai.GetStats(aH,aI.Level)
local aK=ag:GetDamage(ay,aJ.Damage)*ay:GetCachedAttrs().AbilityDamage/100 aC+=aK/aJ.Cooldown local aL=aH.HitMarkers and tonumber(aH.HitMarkers[1])or aH.Release
or 0 table.insert(aE,{name=aH.DisplayName or aG,hit=aK,cd=aJ.Cooldown,delay=aL,level=aI.Level})table.insert(aD,aH.DisplayName or aG)end end local aF={}for aG,aH
in an do if(aw.Potions.Active[aH._id]or 0)>0 and not aw.Potions.Paused[aH._id]then table.insert(aF,aH.Stat..' '..aH.Tier)end end return{casts=aE,interval=aA,hit
=az,dps=aB+aC,auto=aB,ability=aC,skills=table.concat(aD,', '),points=aw.LevelUp.Points.Damage or 0,pot=#aF>0 and table.concat(aF,' + ')or'Aucune',artifact=aw.
Artifacts.Equipped.DamageArtifact and aw.Artifacts.Owned.DamageArtifact or 0,title=aw.Equipped.Title or'\u{2014}',accessory=aw.Accessories.Equipped or'\u{2014}'
,upgrade=aw.Upgrades.Damage or 0}end)ag:ReleaseEntity(ax)if not az then error(aA)end return aA end local at,au=1,1 local av,aw={},-10 local function ax(ay,az)if
e:get('zone')~='Raid'or not az then table.clear(av)return end if av[1]and az<av[#av][2]then table.clear(av)end table.insert(av,{ay,az})while#av>1 and av[2][1]<=
ay-10 do table.remove(av,1)end end local ay={}local function az(aA,aB,aC)return l.bind(j('UIStroke',aA,{Color=m(aB),Transparency=aC or 0.6,ApplyStrokeMode=Enum.
ApplyStrokeMode.Border}),'Color',aB)end local function aA(aB,aC,aD,aE)aB.BackgroundColor3=m('FFFFFF')l.bindings[aB]=nil local aF=j('UIGradient',aB,{Color=
ColorSequence.new(m(aC),m(aD)),Rotation=aE or 35})l.bindings[aF]={Gradient={aC,aD}}return aF end local function aB(aC,aD,aE,aF,aG,aH,aI)local aJ=t(aC,0,0,math.
sqrt((aF-aD)^2+(aG-aE)^2)+1,aI or 2,aH)aJ.AnchorPoint=Vector2.new(0.5,0.5)aJ.Position=n((aD+aF)/2,(aE+aG)/2)aJ.Rotation=math.deg(math.atan2(aG-aE,aF-aD))return
aJ end function l.landscape(aC)local aD=t(aC,0,0,478,116,'171D33')aA(aD,'352954','352954',7)local aE=j('Frame',aD,{Position=n(215,0),Size=n(260,116),
BackgroundTransparency=1,ClipsDescendants=true})l.art=aE l.graph={}for aF=1,87 do local aG=j('Frame',aE,{Position=n((aF-1)*3,114),Size=n(3,3),BorderSizePixel=0}
)l.bind(aG,'BackgroundColor3',o)j('UIGradient',aG,{Rotation=90,Transparency=NumberSequence.new(0.3,1)})local aH=aF>1 and aB(aE,0,0,1,1,o,7)or nil if aH then aH.
BackgroundTransparency=0.86 end l.graph[aF]={col=aG,glow=aH,seg=aF>1 and aB(aE,0,0,1,1,o,2.2)or nil}end l.graphHalo=t(aE,0,0,18,18,o)l.graphHalo.
BackgroundTransparency=0.75 l.graphHalo:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(1,0)l.graphDot=t(aE,0,0,8,8,q)l.graphDot:FindFirstChildOfClass(
'UICorner').CornerRadius=UDim.new(1,0)l.graphLabel=w(aE,4,97,250,17,'',q,12)l.graphLabel.TextXAlignment=Enum.TextXAlignment.Right l.graphLabel.ZIndex=3 local aF
=j('Frame',aE,{Size=n(116,116),BorderSizePixel=0})l.bind(aF,'BackgroundColor3','352954')j('UIGradient',aF,{Transparency=NumberSequence.new(0,1)})az(aD,p,0.72)
return aD end local function aC(aD,aE,aF,aG,aH,aI)local aJ,aK=aI and aH or p,aI and aH or o local aL=j('Frame',aD,{Name='Icon',Position=n(aE,aF),Size=n(20,20),
BackgroundTransparency=1})local function aM(aN,aO)for aP=1,#aO-2,2 do aB(aL,aO[aP],aO[aP+1],aO[aP+2],aO[aP+3],aN,1.5)end end local function aN(aO,aP,aQ,aR,aS,aT
)local aU=t(aL,aO,aP,aQ,aR,aT)aU.BackgroundTransparency=0.91 aU:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(0,aS)az(aU,aT,0).Thickness=1.4 end if aG
==0 then aM(aH,{0,10,5,10,8,2,12,17,15,8,20,8})elseif aG==1 then aN(2,3,16,14,4,aH)aM(aJ,{4,11,7,11,9,7,12,13,14,9,16,9})elseif aG==2 then for aO,aP in{6,14,8}
do local aQ=4+(aO-1)*6 aM(aH,{2,aQ,aP-2,aQ})aM(aH,{aP+2,aQ,18,aQ})t(aL,aP-2.5,aQ-2.5,5,5,aO==2 and aJ or aH)end elseif aG==3 then for aO,aP in{7,15,11}do t(aL,2
+(aO-1)*6,18-aP,4,aP,aO==2 and aH or aJ)end elseif aG==4 then aM(aH,{10,1,18,4,17,11,15,15,10,19,5,15,3,11,2,4,10,1})local aO=t(aL,7.5,6.5,5,7,aJ)aO.Rotation=45
aO:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(0,1)elseif aG==5 then aN(3,6,14,12,6,aH)aM(aH,{7,5,7,2,13,2,13,5})aM(aH,{6,2,14,2})t(aL,5,12,10,4,aJ)
t(aL,7,9,2,2,q)elseif aG==7 then aM(aH,{4,16,16,4})aM(aJ,{3,11,9,17})aM(aJ,{3,17,5,15})elseif aG==8 then aN(2,2,16,16,8,aH)aM(aJ,{2,10,18,10})aN(6,2,8,16,8,aJ)
elseif aG==9 then aN(1,5,18,11,5,aH)aM(aJ,{4,10,8,10})aM(aJ,{6,8,6,12})t(aL,12,8,2,2,aJ)t(aL,15,11,2,2,aJ)elseif aG==10 then aN(1,3,18,14,3,aH)aM(aJ,{5,7,8,10,5
,13})aM(aH,{10,13,15,13})elseif aG==11 then aM(aH,{11,2,5,11,9,11,8,18,15,8,11,8,11,2})elseif aG==12 then aM(aH,{10,1,12,8,19,10,12,12,10,19,8,12,1,10,8,8,10,1}
)elseif aG==13 then aN(3,2,14,16,2,aH)aM(aJ,{5,6,15,6})aM(aJ,{5,10,15,10})aM(aJ,{5,14,12,14})elseif aG==14 then aN(4,8,12,10,5,aH)aM(aH,{8,8,8,2,12,2,12,8})aM(
aJ,{6,13,14,13})elseif aG==16 then for aO=0,1 do t(aL,4+aO*8,3,4,4,aO==0 and aH or aJ)aN(2+aO*8,9,7,8,3,aO==0 and aH or aJ)end elseif aG==17 then aN(5,3,10,12,5
,aH)aM(aH,{3,15,17,15})t(aL,9,16,3,2,aJ)elseif aG==18 then aN(2,2,16,16,8,aH)aM(aJ,{13,7,9,6,7,10,9,14,13,13})elseif aG==19 then for aO=0,2 do aN(2,2+aO*6,16,4,
2,aO==1 and aJ or aH)end elseif aG==20 then aN(2,2,16,16,8,aH)aN(6,6,8,8,4,aJ)elseif aG==15 then aM(aH,{3,17,8,11,12,14,18,4})aM(aJ,{12,4,18,4,18,10})else aN(4,
4,12,12,6,aH)t(aL,8,8,4,4,aK)for aO=0,7 do local aP=aO*math.pi/4 aB(aL,10+7*math.cos(aP),10+7*math.sin(aP),10+9*math.cos(aP),10+9*math.sin(aP),aH,2.6)end end
end do local aD,aE=pcall(function()local aD='SGHub-logo-4.png'if not isfile(aD)then writefile(aD,(base64decode or crypt.base64decode)(
[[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]]
))end return getcustomasset(aD)end)local aF={}function l.logo(aG)if not aD or not aE then return end local aH=j('Frame',aG,{Name='Logo',Size=UDim2.fromScale(1,1
),BorderSizePixel=0,ZIndex=3})j('UICorner',aH,{CornerRadius=UDim.new(1,0)})local aI={disc=aH}for aJ,aK in{'glow','depth','face','rim'}do aI[aK]=j('ImageLabel',
aH,{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Image=aE,ImageRectOffset=Vector2.new((aJ-1)*128,0),ImageRectSize=Vector2.new(128,128),ZIndex=aJ})end aI.
rim.ImageTransparency=0.25 aI.faceTint=j('UIGradient',aI.face,{Rotation=83})aI.depthTint=j('UIGradient',aI.depth,{Rotation=83})table.insert(aF,aI)end function l
.tintLogos()local aG,aH,aI,aJ=m(o),m(p),Color3.new(),Color3.new(1,1,1)local function aK(aL,aM)return ColorSequence.new({ColorSequenceKeypoint.new(0,aL),
ColorSequenceKeypoint.new(0.36,aL),ColorSequenceKeypoint.new(0.62,aM),ColorSequenceKeypoint.new(1,aM)})end for aL,aM in aF do aM.disc.BackgroundColor3=m(
'0C1020'):Lerp(aH,0.14)aM.glow.ImageColor3=aH aM.faceTint.Color=aK(aH,aG)aM.depthTint.Color=aK(aH:Lerp(aI,0.55),aG:Lerp(aI,0.5))aM.rim.ImageColor3=aG:Lerp(aJ,
0.65)end end end local aD=w(u,0,0,666,69,'',q,17)aD.Active=true local aE=t(aD,17,15,40,40,o)aA(aE,'78FBD2','41BCFA',55)aC(aE,10,10,0,'0D1D30')l.logo(aE)local aF
=w(aD,68,10,125,30,'SGHub',q,19)aE:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(1,0)local aG=w(aD,69,37,110,16,'Anime Power 2',r,11)local aH=t(aD,421
,9,226,51,'171E31')local aI=t(aH,7,5,41,41,'344163','ImageLabel')aI:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(1,0)az(aI,o,0.32)local aJ=w(aI,0,0,
41,41,'?',q,20)aJ.TextXAlignment=Enum.TextXAlignment.Center local aK=w(aH,58,4,158,24,'',q,14)local aL=w(aH,58,26,158,19,'',o,11)local aM=''az(aH,'405076',0.65)
aA(aH,'1C273F','171D33',25)local function aN()aK.Text=k.anon and'Joueur priv\u{e9}'or'@'..b.Name aL.Text=k.anon and'Mode anonyme'or'Connect\u{e9}'aI.Image=k.
anon and''or aM aJ.Visible=k.anon or aM==''aJ.Text=k.anon and'?'or b.Name:sub(1,1):upper()end aN()task.spawn(function()for aO=1,3 do local aP,aQ,aR=pcall(a.
GetUserThumbnailAsync,a,b.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size150x150)if not s.Parent then return end if aP and aR then aM=aQ aN()break
end task.wait(1)end end)local aO=j('Frame',u,{Position=n(0,70),Size=n(666,487),BackgroundTransparency=1})local aP=t(aO,12,5,142,459,'13192B')az(aP,'354261',0.63
)w(aP,14,10,120,23,'ESPACE DE JEU',r,11)local aQ=t(u,13,70,354,62,'182338')aQ.Visible=false aA(aQ,'153D42','352954',5)az(aQ,o,0.65)local aR={}for aS,aT in{
'POWER','POWER / H','DPS'}do local aU=13+(aS-1)*115 local aV=w(aQ,aU,7,107,17,aT,r,11)if aS==2 then l.miniRate=aV end aR[aS]=w(aQ,aU,24,106,32,'\u{2014}',aS==2
and o or q,18)end local aS,aT local function aU(aV)aO.Visible=not aV aQ.Visible=aV u.Size=aV and n(380,145)or n(666,554)aD.Size=n(aV and 285 or 666,69)aH.
Visible=not aV aS.Parent=aV and u or aP aT.Parent=aV and u or aP aS.Position=aV and n(289,20)or n(8,350)aT.Position=aV and n(331,20)or n(75,350)aS.Size=n(aV and
36 or 60,30)aT.Size=n(aV and 36 or 60,30)aS.Text=aV and'+'or'Mini'aT.Text=aV and'\u{d7}'or'Cacher'if l.layout then l.layout()end end local function aV()local aW
=s.AbsoluteSize local aX,aY,aZ=u.Position,u.AbsoluteSize.X,u.AbsoluteSize.Y if aX.X.Offset+aY<60 or aX.X.Offset>aW.X-60 or aX.Y.Offset+aZ<60 or aX.Y.Offset>aW.Y
-60 then u.Position=n(math.clamp(aX.X.Offset,0,math.max(0,aW.X-aY)),math.clamp(aX.Y.Offset,0,math.max(0,aW.Y-aZ)))end end local aW=false local function aX()u.
Visible=not u.Visible if u.Visible then aV()end aW=false end do local aY=t(s,0,0,44,44,o)aY.Name='Orb'aY.Active=true aY:FindFirstChildOfClass('UICorner').
CornerRadius=UDim.new(1,0)aA(aY,o,p,45)az(aY,q,0.35).Thickness=2 aC(aY,12,12,0,'0D1D30',true)l.logo(aY)l.float(aY,'orb',12,8,aX)local aZ=t(s,0,0,232,96,'0C1020'
)aZ.Name='Hud'aZ.Active=true aZ:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(0,14)aA(aZ,'070B16','0C1020',60)aZ.BackgroundTransparency=0.08 l.
bindings[j('UIGradient',az(aZ,'FFFFFF',0.35),{Color=ColorSequence.new(m(o),m(p)),Rotation=30})]={Gradient={o,p}}local a_={title=w(aZ,14,9,120,16,'Power / h',r,
11),rate=w(aZ,14,24,134,28,'\u{2014}',o,22),dps=w(aZ,140,26,78,24,'0',q,16),gain=w(aZ,14,74,130,16,'',q,11),time=w(aZ,140,74,78,16,'',r,11)}local a0=w(aZ,140,9,
78,16,'DPS',r,11)for a1,a2 in{a_.dps,a_.time,a0}do a2.TextXAlignment=Enum.TextXAlignment.Right end a_.levels={}local a1,a2={},nil for a3=1,42 do local a4=j(
'Frame',aZ,{Size=n(5,1),BorderSizePixel=0})l.bind(a4,'BackgroundColor3',o)j('UIGradient',a4,{Rotation=90,Transparency=NumberSequence.new(0.62,1)})a1[a3]={col=a4
,seg=a3>1 and aB(aZ,0,0,1,1,o,1.6)or nil}end function a_.point(a3,a4)local a5,a6=14+(a3-1)*4.95,71-17*math.clamp(a4,0,1)local a7=a1[a3]a7.col.Position=n(a5,a6)
a7.col.Size=n(a3<42 and 5 or 1,72-a6)if a7.seg then a7.seg.Position=n(a5-2.5,(a6+a2)/2)a7.seg.Size=n(math.sqrt(4.95^2+(a6-a2)^2)+0.8,1.6)a7.seg.Rotation=math.
deg(math.atan2(a6-a2,4.95))end a2=a6 end l.hud=a_ l.float(aZ,'chip',66,8)l.chip=aZ end aS=x(u,574,20,36,'\u{2212}',function()aU(aO.Visible)end)aT=x(u,616,20,36,
'\u{d7}',aX)aU(false)local aY=w(aP,13,421,120,24,'',o,12)w(aP,13,399,123,22,'Afficher / masquer',r,11)local function aZ()return k.key==Enum.KeyCode.RightShift
and'Maj droite'or k.key==Enum.KeyCode.LeftShift and'Maj gauche'or k.key.Name end aY.Text=aZ()_(h.InputBegan,function(a_,a0)if a_.UserInputType~=Enum.
UserInputType.Keyboard or h:GetFocusedTextBox()then return end if aW then aW=false if a_.KeyCode~=Enum.KeyCode.Escape and a_.KeyCode~=Enum.KeyCode.Unknown then
k.key=a_.KeyCode aY.Text=aZ()end elseif not a0 and a_.KeyCode==k.key then aX()end end)local a_,a0 aD.InputBegan:Connect(function(a1)if a1.UserInputType==Enum.
UserInputType.MouseButton1 or a1.UserInputType==Enum.UserInputType.Touch then a_=a1 a0=u.AbsolutePosition-Vector2.new(a1.Position.X,a1.Position.Y)end end)_(h.
InputEnded,function(a1)if a1==a_ then a_=nil end end)_(h.InputChanged,function(a1)if a_ and(a1==a_ or(a_.UserInputType==Enum.UserInputType.MouseButton1 and a1.
UserInputType==Enum.UserInputType.MouseMovement))then u.Position=n(a0.X+a1.Position.X,a0.Y+a1.Position.Y)end end)local a1,a2={},{}local a3=1 local function a4(
a5,a6,a7,a8,a9,ba,bb,bc)local bd=w(a5,a6,a7,a8,a9,ba,bb,bc)bd.TextXAlignment=Enum.TextXAlignment.Right return bd end local function a5(a6,a7)a7=a7==true l.bind(
a6,'BackgroundColor3',a7 and'20414B'or'212B40')l.bind(a6,'TextColor3',a7 and o or'D3DBEC')if a6:GetAttribute('On')==a7 then return end a6:SetAttribute('On',a7)l
.bind(a6.Line,'Color',a7 and o or q)a6.Line.Transparency=a7 and 0.45 or 0.88 end local function a6(a7,a8,a9)return j('ScrollingFrame',a7,{Position=n(0,a8),Size=
n(478,a9),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=4,ScrollBarImageColor3=m('7586AB'),CanvasSize=n(0,0)})end local function a7(a8,a9,ba,bb,
bc,bd)local be=t(a8,a9,ba,bb,83,'1A2336')aA(be,bd==o and'153D42'or'352954','171D33',25)az(be,bd,0.72)for bf=0,3 do local bg=aB(be,bb-55+bf*10,74,bb-27+bf*10,10,
bd,3)bg.BackgroundTransparency=0.88 end t(be,13,16,6,6,bd)w(be,26,8,bb-33,22,bc,r,13)return w(be,13,31,bb-22,43,'\u{2014}',bd,25)end local function a8(a9,ba,bb)
return w(a9,0,29,478,23,bb,r,12)end local function a9(ba,bb,bc)w(ba,14,bb,275,34,bc,r,14)return a4(ba,280,bb,180,34,'\u{2014}',q,15)end local ba=true local bb=
j('Frame',aO,{Name='PowerCalculator',Position=n(173,9),Size=n(478,444),BackgroundTransparency=1})local bc=j('Frame',aP,{Name='PowerSections',Position=n(7,94),
Size=n(128,192),BackgroundTransparency=1})t(bc,5,7,2,172,'304259')local bd,be=true,1 local bf,bg local function bh()bc.Visible=bd bg.Text=bd and'\u{2212}'or'+'
bf.BackgroundColor3=m(a3<=5 and'20414B'or'212B40')a2[6].Position=n(7,294)if l.shortcuts then l.shortcuts.Visible=not bd end end local function bi(bj)if bj==3
then ba=true end a3=bj if bj<=5 then be=bj bd=true else bd=false end bb.Visible=bj<=5 aW=false aw=-10 for bk,bl in a1 do bl.Visible=bk==bj local bm=a2[bk]l.
bind(bm,'BackgroundColor3',bk==bj and'1A3442'or'13192B')l.bind(bm.Caption,'TextColor3',bk==bj and o or r)bm.Marker.Visible=bk==bj end bh()if l.onPage then l.
onPage()end end local function bj()if a3==6 then bi(be)else bd=not bd bh()end end bf=x(aP,7,36,128,'',bj)bf.Name='PowerTab'bf.Size=n(128,51)w(bf,10,3,100,21,
'Calculateur',q,14)w(bf,10,23,96,23,'POWER',o,15)bg=w(bf,104,5,22,40,'\u{2212}',o,18)for bk,bl in{'Suivi','Simuler','Bilan','Raid','Potions','R\u{e9}glages'}do
local bm=bk<=5 a1[bk]=j('Frame',bm and bb or aO,{Name=bl,Position=bm and n(0,0)or n(173,9),Size=n(478,444),BackgroundTransparency=1})local bn=x(bm and bc or aP,
bm and 12 or 7,bm and(bk-1)*38 or 294,bm and 116 or 128,'',function()bi(bk)end)bn.Size=n(bm and 116 or 128,bm and 34 or 40)aC(bn,9,bm and 7 or 10,bk,bm and o or
p)local bo=w(bn,36,0,bm and 79 or 90,bm and 34 or 40,bl,q,bm and 13 or 14)bo.Name='Caption't(bn,0,7,3,bm and 20 or 26,o).Name='Marker'a2[bk]=bn end local bk=a1[
6]local bl=j('Frame',bk,{Size=n(478,444),BackgroundTransparency=1})local bm=j('Frame',bk,{Size=n(478,444),BackgroundTransparency=1,Visible=false})local bn,bo
function l.switch(bp)bl.Visible=bp bm.Visible=not bp aW=false a5(bn,bp)a5(bo,not bp)end bn=x(bk,0,1,226,'Apparence',function()l.switch(true)end)bo=x(bk,238,1,
238,'Commandes et confidentialit\u{e9}',function()l.switch(false)end)local bp=t(bl,0,48,478,73,'192236')aA(bp,'352954','153D42',15)local bq=w(bp,16,6,265,34,'',
q,22)w(bp,16,39,270,23,'Aper\u{e7}u en direct   /   SGHub',r,13)for br=1,23 do local bs=math.floor(9+math.abs(math.sin(br*0.42)*32+math.cos(br*1.14)*9))t(bp,295
+br*7,60-bs,4,bs,br<13 and p or o)end local br={}function l.style()l.apply()l.tintLogos()u.BackgroundTransparency=k.fade if l.root then l.layout()end aP.
BackgroundTransparency=k.fade*0.6 bq.Text=l.options[k.style][1]..(k.tint and'  +'or'')for bs,bt in br do bt.Mark.Visible=bs==k.style bt.TextColor3=m(bs==k.style
and q or r)end l.switch(bl.Visible)bh()end for bs,bt in l.options do local bu=x(bl,((bs-1)%4)*121,135+math.floor((bs-1)/4)*47,115,bt[1],function()k.style=bs k.
tint=nil l.hex:SetAttribute('Editing',false)l.style()end)bu.Size=n(115,39)bu.Text='   '..bt[1]local bv=j('Frame',bu,{Position=n(12,11),Size=n(17,17),
BorderSizePixel=0,BackgroundColor3=Color3.fromHex(bt[2])})j('UICorner',bv,{CornerRadius=UDim.new(1,0)})local bw=w(bu,96,5,18,28,'\u{2713}',o,15)bw.Name='Mark'br
[bs]=bu end w(bl,0,231,300,26,'Couleur d\u{2019}accent',q,15)local bs=t(bl,260,261,116,32,'29334B','TextBox')l.hex=bs bs.Font=Enum.Font.Code bs.TextSize=15 bs.
TextColor3=m(q)bs.ClearTextOnFocus=false local bt=w(bl,0,298,478,24,'Choisis une pastille ou saisis un code hexad\u{e9}cimal.',r,12)local function bu(bv)local
bw=bv:gsub('#',''):gsub('%s',''):upper()if#bw~=6 or not bw:match('^%x+$')then bt.Text='Format attendu  #FF9955'return end local bx=Color3.fromHex(bw)if bx.R*0.3
+bx.G*0.58+bx.B*0.12<0.47 then bx=bx:Lerp(Color3.new(1,1,1),0.43)bt.Text='Teinte \u{e9}claircie pour garder les boutons lisibles.'else bt.Text=
'Couleur appliqu\u{e9}e \u{e0} SGHub et au mini HUD.'end bs:SetAttribute('Editing',false)k.tint=bx:ToHex()bs.Text='#'..k.tint l.style()end for bv,bw in{'FF9E61'
,'FC759E','CA99FF','77B9FF','56E9CC','E0F36B'}do local bx=x(bl,(bv-1)*41,261,33,'',function()bu(bw)end)l.bindings[bx]=nil bx.BackgroundColor3=Color3.fromHex(bw)
end x(bl,383,262,93,'Appliquer',function()bu(bs.Text)end)bs.FocusLost:Connect(function(bv)if bv then bu(bs.Text)end end)w(bl,0,330,210,29,'Transparence du fond'
,q,14)local bv={}for bw,bx in{0,15,30,45}do bv[bw]=x(bl,201+(bw-1)*70,330,65,bx..'%',function()k.fade=bx/100 l.style()end)end l.artButton=x(bl,0,368,150,'',
function()k.plain=not k.plain l.art.Visible=not k.plain end)l.lineButton=x(bl,161,368,154,'',function()k.curve=not k.curve X=-1 end)local function bw()l.flip(l.
artButton,'Graphique',not k.plain)l.flip(l.lineButton,'Courbe seule',k.curve)l.flip(l.hudButton,'HUD en jeu',k.hud~=false)if not bs:IsFocused()and not bs:
GetAttribute('Editing')then bs.Text='#'..(k.tint or l.options[k.style][2])end for bx,by in bv do a5(by,math.abs(k.fade-(bx-1)*0.15)<0.01)end end bs.Focused:
Connect(function()bs:SetAttribute('Editing',true)end)x(bl,325,368,152,'Par d\u{e9}faut',function()k.style=1 k.tint=nil k.fade=0 k.curve=false k.plain=false l.
art.Visible=true bs:SetAttribute('Editing',false)l.style()end)l.hudButton=x(bl,325,406,152,'',function()k.hud=k.hud==false end)w(bl,0,402,315,38,
'Pr\u{e9}f\u{e9}rences gard\u{e9}es pour chaque compte.',r,12)l.switch(true)local function bx(by,bz,bA)local bB=t(bm,0,by,478,62,'192236')w(bB,13,7,285,26,bz,q,
15)w(bB,13,32,316,27,bA,r,12)return bB end local by=bx(46,'Afficher ou masquer SGHub','Choisis une touche. \u{c9}chap pour annuler.')local bz=x(by,321,19,144,''
,function()aW=not aW end)local bA=bx(114,'Mode anonyme','Masque ton pseudo et ton avatar dans SGHub.')local bB=x(bA,321,19,144,'',function()k.anon=not k.anon
aN()end)local bC=bx(182,'Taille du panneau','Ajustement automatique sur les petits \u{e9}crans.')x(bC,316,19,37,'\u{2212}',function()k.zoom=math.max(0.7,k.zoom-
0.1)end)x(bC,428,19,37,'+',function()k.zoom=math.min(1.3,k.zoom+0.1)end)local bD=w(bC,354,19,73,30,'',q,14)bD.TextXAlignment=Enum.TextXAlignment.Center l.
camNames={fixe='Fixe',douce='Douce',normale='Normale'}l.camButton=x(bx(250,'Cam\u{e9}ra pendant le farm','Fixe : ne bouge pas. Douce : suit lentement.'),321,19,
144,'',function()end)l.select(l.camButton,function()return{{'Fixe','fixe'},{'Douce','douce'},{'Normale','normale'}}end,function(bE)k.cam=bE end)local bE=bx(318,
'Position et raccourci','R\u{e9}tablit la taille, la position et Maj droite.')x(bE,321,19,144,'R\u{e9}initialiser',function()k.zoom=1 k.key=Enum.KeyCode.
RightShift aY.Text=aZ()aW=false u.Position=n(200,40)for bF,bG in l.pins do k.pins[bF].x=nil k.pins[bF].y=nil bG.place()end end)local bF=x(bm,0,396,200,
'Arr\u{ea}ter SGHub',function()aa:Unload()end)bF.TextColor3=m('FF9AAB')local function bG()bw()bz.Text=aW and'Appuie sur une touche'or aZ()bz.TextSize=aW and 11
or 13 a5(bz,aW)l.flip(bB,'',k.anon)l.camButton.Text=l.camNames[k.cam]or'Fixe'bD.Text=math.round(100*k.zoom)..' %'end local bH,bI,bJ,bK,bL=table.unpack(a1)local
bM=l.landscape(bH)l.art.Visible=not k.plain local bN=w(bM,15,82,450,24,'',q,13)local bO=w(bM,14,32,325,50,'\u{2014}',q,36)bO.FontFace=l.bold l.hourTitle=w(bM,16
,6,226,28,'POWER / HEURE',o,15)l.hourModeButton=x(bM,241,7,90,'Auto',function()l.hourMode=l.hourMode%3+1 end)local bP=t(bH,0,131,478,173,'171F30')aA(bP,'1C273F'
,'121A2B',55)az(bP,'405076',0.55)w(bP,15,9,136,22,'POWER PRINCIPAL',r,12)local bQ=w(bP,14,30,210,41,'\u{2014}',o,26)w(bP,15,89,206,23,
'D\u{c9}G\u{c2}TS / SECONDE',r,12)local bR=w(bP,14,110,220,43,'0',p,26)t(bP,15,80,178,1,'2C3850')function l.createPins()k.pins=k.pins or{}l.pins={}for bS,bT in{
'Power','Power / h','DPS'}do local bU=k.pins[bS]or{visible=false}k.pins[bS]=bU local bV=bS==3 and p or o local bW=t(s,0,0,177,67,'171E31')bW.Name='Pinned'..bS
bW.ZIndex=10 bW.Active=true aA(bW,bS==3 and'352954'or'153D42','171D33',25)bW:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(0,14)az(bW,bV,0.45)local bX
=w(bW,17,5,121,22,bT,bV,12)local bY=w(bW,16,24,155,37,'\u{2014}',q,23)local bZ=w(bW,0,0,139,67,'',q,10)bZ.Active=true local b_,b0,b1 local function b2(b3,b4)
local b5=s.AbsoluteSize local b6,b7=math.max(0,b5.X-177),math.max(0,b5.Y-67)bU.x=math.clamp(b3,0,b6)/math.max(1,b6)bU.y=math.clamp(b4,0,b7)/math.max(1,b7)bW.
Position=n(math.clamp(b3,0,b6),math.clamp(b4,0,b7))end local function b3()local b4=s.AbsoluteSize local b5,b6=math.max(0,b4.X-177),math.max(0,b4.Y-67)bW.
Position=n(bU.x and bU.x*b5 or math.max(0,b5-24),bU.y and bU.y*b6 or math.min(b6,75+(bS-1)*78))end b3()_(s:GetPropertyChangedSignal('AbsoluteSize'),b3)local b4=
x(bS==2 and bM or bP,bS==2 and 340 or 153,bS==3 and 86 or 6,42,'',function()l.pins[bS].set(not bU.visible)end)b4.Size=n(42,26)b4.TextSize=11 local function b5(
b6)bU.visible=b6 bW.Visible=b6 b_=nil b4.Text=b6 and'Fix\u{e9}'or'Fixer'a5(b4,b6)if b6 then b3()end end local b6=x(bW,143,5,28,'\u{d7}',function()b5(false)end)
b6.Size=n(28,26)l.quiet(b6)bZ.InputBegan:Connect(function(b7)if b7.UserInputType==Enum.UserInputType.MouseButton1 or b7.UserInputType==Enum.UserInputType.Touch
then b_=b7 b0=b7.Position b1=bW.AbsolutePosition for b8,b9 in l.pins do b9.card.ZIndex=10 end bW.ZIndex=11 end end)_(h.InputChanged,function(b7)if b_ and(b7==b_
or(b_.UserInputType==Enum.UserInputType.MouseButton1 and b7.UserInputType==Enum.UserInputType.MouseMovement))then local b8=b7.Position-b0 b2(b1.X+b8.X,b1.Y+b8.Y
)end end)_(h.InputEnded,function(b7)if b7==b_ then b_=nil end end)l.pins[bS]={title=bX,set=b5,card=bW,value=bY,move=b2,place=b3,btn=b4}b5(bU.visible)end end l.
createPins()local bS=a4(bP,206,7,254,26,'',o,12)local bT={}l.lines={}for bU=0,3 do t(bP,211,42+bU*31,249,1,'2C3850')end for bU=1,84 do local bV=j('Frame',bP,{
Position=n(211+(bU-1)*3,132),Size=n(3,3),BorderSizePixel=0})l.bind(bV,'BackgroundColor3',p)j('UIGradient',bV,{Rotation=90,Transparency=NumberSequence.new(0.3,1)
})local bW=bU>1 and aB(bP,0,0,1,1,p,7)or nil if bW then bW.BackgroundTransparency=0.86 end bT[bU]={col=bV,glow=bW,seg=bU>1 and aB(bP,0,0,1,1,p,2.2)or nil}end l.
barHalo=t(bP,0,0,16,16,p)l.barHalo.BackgroundTransparency=0.75 l.barHalo:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(1,0)l.barDot=t(bP,0,0,7,7,q)l.
barDot:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(1,0)w(bP,210,140,126,22,'POWER GAGN\u{c9}  /  18 s',r,11)a4(bP,322,140,137,22,'Maintenant',r,11)
local function bU(bV,bW)local bX=t(bH,bV,316,152,59,'1A2336')w(bX,11,5,135,20,bW,r,12)return w(bX,11,23,136,30,'\u{2014}',q,17)end local bV=bU(0,'Pic Power/h')
local bW=bU(163,'Power gagn\u{e9}')local bX=bU(326,'Moyenne Power/h')local bY=w(bH,0,382,309,24,'',q,12)local bZ=w(bH,0,407,310,26,'',r,12)local b_=x(bH,319,390
,159,'Nouvelle session',function()Y()table.clear(av)l.peakRate=0 end)b_.Size=n(159,38)local b0=a8(bI,'Simuler mon Power/h','Les changements restent dans SGHub.'
)local b1=a7(bI,0,59,233,'Mesur\u{e9}',q)local b2=a7(bI,245,59,233,'Apr\u{e8}s simulation',o)local b3=w(bI,0,149,476,25,'',o,14)local b4=1 local b5=j('Frame',bI
,{Position=n(0,226),Size=n(478,218),BackgroundTransparency=1})local b6=j('Frame',bI,{Position=n(0,226),Size=n(478,218),BackgroundTransparency=1,Visible=false})
local b7=x(bI,0,184,233,'Persos',function()b4=1 end)local b8=x(bI,245,184,233,'\u{c0} d\u{e9}bloquer',function()b4=2 end)local b9=x(b5,0,0,147,'',function()z=
not z end)x(b5,161,0,36,'\u{2212}',function()y=math.max(-100,y-1)end)local ca=w(b5,202,0,114,30,'',q,14)ca.TextXAlignment=Enum.TextXAlignment.Center x(b5,321,0,
36,'+',function()y=math.min(100,y+1)end)local cb,cc,cd={},{},-60 x(b5,367,0,111,'Effacer',function()y=0 table.clear(F)table.clear(cc)end)local ce=w(b5,0,37,478,
27,'',r,13)local cf=t(b5,342,35,128,30,'343052','TextBox')cf.FontFace=l.medium cf.Text='10'cf.TextColor3=m(q)cf.TextSize=15 cf.ClearTextOnFocus=false do local
cg={hours=4}aa.afk=cg local ch=require(A.Boost)function cg.parse(ci)local cj=ci:lower():gsub('%s',''):gsub(',','.')local ck,cl=cj:match('^(%d+)h(%d+)m?$')local
cm=ck and ck+cl/60 or tonumber((cj:gsub('h$','')))if not cm and cj:match('^[%d%.]+m$')then cm=(tonumber((cj:gsub('m$','')))or 0)/60 end return cm and cm>0 and
cm<=1000 and cm or nil end function cg.effective(ci)local cj,ck=e:get(),ci*3600 local cl,cm={},{}local function cn(co)local cp=table.clone(cj)cp.Potions={Active
=co,Paused={}}return E(ch,cp)end local co=aa.merchant and aa.merchant.use for cp,cq in am do if cq.Stat=='Power'then local cr=al:GetRemaining(cq._id)or 0 if cr>
0 and not al:IsPaused(cq._id)and not al:IsWaiting(cq._id)then table.insert(cl,{id=cq._id,left=cr})end local cs=co and k.drink[cq._id]and cj.Inventory.Items[cq.
_id]or 0 if cs>0 then table.insert(cm,{id=cq._id,left=cs*cq.Duration,tier=cq.Tier})end end end table.sort(cl,function(cp,cq)return cp.left<cq.left end)table.
sort(cm,function(cp,cq)return cp.tier>cq.tier end)local function cp(cq)local cr={}for cs=cq,#cl do cr[cl[cs].id]=60 end return cn(cr)end local cq,cr,cs=cp(1),0,
0 for ct,cu in cl do local cv=math.min(cu.left,ck)cs+=(cv-cr)*cp(ct)/cq cr=cv end local ct=#cl>0 and cl[#cl].left or nil for cu,cv in cm do local cw=math.min(cr
+cv.left,ck)cs+=(cw-cr)*cn({[cv.id]=60})/cq cr=cw ct=(ct or 0)+cv.left end local cu=cn({})/cq return(cs+(ck-cr)*cu)/3600,ct,cu end w(b5,0,76,112,30,
'Si tu pars AFK',q,14)local ci={}local cj for ck,cl in{1,4,8,12,24}do ci[cl]=x(b5,112+(ck-1)*54,76,49,cl..' h',function()cg.hours=cl cj.Text=''cg.at=nil end)end
cj=t(b5,382,76,96,30,'0E1322','TextBox')az(cj,q,0.88)cj.FontFace=l.medium cj.TextSize=12 cj.TextColor3=m(q)cj.PlaceholderColor3=m(r)cj.PlaceholderText=
'Autre : 6h30'cj.Text=''cj.ClearTextOnFocus=false cj:GetPropertyChangedSignal('Text'):Connect(function()local ck=cg.parse(cj.Text)if ck then cg.hours=ck cg.at=
nil end end)local ck=t(b5,0,116,478,104,'141A2C')az(ck,q,0.88)w(ck,14,9,215,18,'Tu gagneras',r,12)local cl=w(ck,14,28,215,32,'\u{2014}',o,24)w(ck,246,9,218,18,
'Tu auras \u{e0} ton retour',r,12)local cm=w(ck,246,28,218,32,'\u{2014}',q,24)local cn=w(ck,14,66,450,32,'',r,11)cn.TextWrapped=true function cg.draw(co,cp,cq)
for cr,cs in ci do a5(cs,cg.hours==cr)end if cg.at and os.clock()-cg.at<0.5 then return end cg.at=os.clock()local cr=e:get(cp and'ChristmasPower'or'Power')if
not co or not cr then cl.Text='Mesure\u{2026}'cm.Text='\u{2014}'cn.Text='Il faut quelques secondes de mesure.'return end local cs,ct,cu=cg.hours,nil,1 if not cp
then cs,ct,cu=cg.effective(cg.hours)end cl.Text='+'..ac(co*cs)cm.Text=ac(cr+co*cs)cg.gain=co*cs local cv='Retour vers '..os.date('%H:%M',os.time()+math.floor(cg
.hours*3600))..'  \u{b7}  '..(cq and'avec ta simulation'or'au rythme mesur\u{e9}')if ct and cu<1 then cv..='  \u{b7}  '..(ct<cg.hours*3600 and string.format(
'Power Potion finie apr\u{e8}s %s, puis %.0f %% de moins',ap(ct),(1-cu)*100)or'Power Potion active tout du long')end if not cp and(e:get('Rankup.Level')or 1)<g.
MAX_LEVEL and e:get('Settings.autoRankup')==true then cv..='  \u{b7}  Rang auto actif : chaque rang remet ton Power \u{e0} z\u{e9}ro'end cn.Text=cv end end
local cg=w(b6,0,0,477,26,'',q,14)local ch=a6(b6,31,184)local ci=w(ch,9,0,448,34,'Rien \u{e0} d\u{e9}bloquer, tout est acquis',r,14)local function cj()for ck,cl
in cb do cl.btn:Destroy()end table.clear(cb)local ck,cl=pcall(ae)if not ck or type(cl)~='table'then return end for cm,cn in cl do if cn.group==1 and cn.ratio
and not tostring(cn.category):find('Succ\u{e8}s')then local co=tostring(cn.category)..'|'..cn.name local cp=x(ch,0,0,467,'',function()cc[co]=not cc[co]end)cp.
TextSize=13 table.insert(cb,{key=co,e=cn,btn=cp})end end table.sort(cb,function(cm,cn)return cm.e.ratio>cn.e.ratio end)end local function ck(cl)F[cl]=not F[cl]
end for cl,cm in I.Directory do local cn=0 for co,cp in cm.Boosts or{}do if cp.Stat=='Power'then cn+=tonumber(tostring(cp.Value):match('^%+([%d%.]+)%%$'))or 0
end end if cn>0 then local co=x(ch,0,0,467,'',function()ck(cl)end)co.TextSize=13 table.insert(G,{id=cl,title=cm.Title or cl,value=cn,btn=co})end end table.sort(
G,function(cl,cm)return cl.title<cm.title end)local function cl(cm,cn,co)local cp=e:get('Achievements')or{}local cq,cr=0,0 for cs,ct in G do local cu,cv=ct.btn,
ct.id cu.Visible=not cp[cv]if cu.Visible then cu.Position=n(0,cq*36)cq+=1 if F[cv]then cr+=1 end cu.Text=(F[cv]and'\u{2713}  'or'+  ')..ct.title..
'    \u{b7}    +'..ct.value..' %'a5(cu,F[cv])else F[cv]=nil end end ci.Visible=cq==0 ch.CanvasSize=n(0,cq*36)if b4==2 and os.clock()-cd>30 then cd=os.clock()cj(
)end local cs=1 for ct,cu in cb do local cv=cc[cu.key]==true cu.btn.Position=n(0,cq*36)cq+=1 if cv then cs*=cu.e.ratio cr+=1 end cu.btn.Text=(cv and'\u{2713}  '
or'+  ')..tostring(cu.e.category)..'  \u{b7}  '..cu.e.name..'    \u{b7}    +'..string.format('%.2f',(cu.e.ratio-1)*100)..' %'a5(cu.btn,cv)end ci.Visible=cq==0
ch.CanvasSize=n(0,cq*36)cg.Text='\u{c0} d\u{e9}bloquer    \u{b7}    '..cr..' sur '..cq..' s\u{e9}lectionn\u{e9}s'b5.Visible=b4==1 b6.Visible=b4==2 a5(b7,b4==1)
a5(b8,b4==2)b8.Text='\u{c0} d\u{e9}bloquer  \u{b7}  '..cq local ct=M(cm)b0.Text=z and'Le bouton + ajoute une copie de ton meilleur perso.'or
'Indique le pourcentage \u{e0} ajouter par personnage.'b9.Text=z and'Mode automatique'or'Mode manuel'cf.Visible=not z ca.Text=string.format('%+d perso%s',y,math
.abs(y)>1 and's'or'')ce.Text=z and(ct and('Meilleur perso  \u{b7}  '..ct.name..'    |    '..ct.size..' \u{2192} '..(ct.size+y)..' \u{e9}quip\u{e9}s')or
'Aucun perso disponible. Passe en manuel.')or'Bonus en % par personnage'local cu=tonumber((cf.Text:gsub(',','.')))local cv=z and ct and ct.ratio or(not z and cu
and cu>=0 and cu<1e9 and math.max(0,1+y*cu/100))local cw=(ct and ct.ach or 1)*cs local cx=cv and cv*cw b1.Text=cn and ac(cn)or'Mesure\u{2026}'aa.afk.draw(cn and
cn*(cx or 1),co,cx and math.abs(cx-1)>1e-6)b2.Text=cx and(cn and ac(cn*cx)or'Mesure\u{2026}')or'\u{2014}'b3.Text=cx and string.format(
'Gain total  %+.2f %%     \u{b7}     \u{c9}quipe  %+.2f %%     \u{b7}     D\u{e9}blocages  %+.2f %%',(cx-1)*100,(cv-1)*100,(cw-1)*100)or
'V\u{e9}rifie le bonus ou la s\u{e9}lection.'end local cm=a8(bJ,'Bilan du compte','')local cn=a6(bJ,106,333)local co,cp,cq,cr=1,nil,{},{}local cs={Avatar=
'Avatars',Collection='Avatars',Gacha='Gachas',Swords='Gachas',Champions='Personnages',Index='Personnages',['Persos hors inventaire']='Personnages',Upgrades=
'Am\u{e9}liorations de donjon',Achievements='Succ\u{e8}s',Title='Titres',Accessory='Accessoires',Aura='Auras',Artifacts='Artefacts',SecretMissions=
'Missions secr\u{e8}tes',Rankup='Progression',Level='Progression',Progressions='Progression',Guild='Guilde et amis',FriendsBoost='Guilde et amis',Boost=
'Boosts et potions',PlusBoost='Boosts et potions',Mount='Montures'}local ct={{},{},{}}local function cu(cv,cw)local cx,cy={},{}for cz,cA in cv do if cA.group==
cw then local cB=cs[cA.category]or cA.category if cB:match('^Gacha \u{b7}')then cB='Gachas'end if not cy[cB]then cy[cB]={name=cB,items={},missing=0}table.
insert(cx,cy[cB])end local cC=cy[cB]table.insert(cC.items,cA)if cA.info~='Collection compl\u{e8}te'then cC.missing+=1 end end end table.sort(cx,function(cz,cA)
local cB,cC=cz.items[1].ratio or 0,cA.items[1].ratio or 0 if cB~=cC then return cB>cC end if cw==2 and(cz.missing==0)~=(cA.missing==0)then return cz.missing>0
end return cz.name<cA.name end)return cx end local function cv(cw)cp,cq=ae()cn:ClearAllChildren()cn.CanvasPosition=Vector2.zero local cx=co local cy=cu(cp,cx)
for cz,cA in cr do a5(cA,cx==cz)end local cz=ct[cx]if not cz.initialized and#cy>0 then cz.initialized=true if cx==1 then cz[cy[1].name]=true end end local 
function cA()local cB=0 for cC,cD in cy do local cE=cz[cD.name]cD.button.Position=n(0,cB)cD.arrow.Text=cE and'\u{2212}'or'+'cD.button.BackgroundColor3=m(cE and
'20414B'or'212B40')cB+=45 for cF,cG in cD.cards do cG.Visible=cE==true if cE then cG.Position=n(9,cB)cB+=61 end end end cn.CanvasSize=n(0,cB)end for cB,cC in cy
do cC.cards={}local cD=x(cn,0,0,467,'',function()cz[cC.name]=not cz[cC.name]cA()end)cC.button=cD cD.Size=n(467,39)cC.arrow=w(cD,12,0,22,39,'',o,17)w(cD,36,0,250
,39,cC.name,q,14)local cE=cx==1 and string.format('%d  \u{b7}  max +%.2f %%',#cC.items,(cC.items[1].ratio-1)*100)or cx==2 and(cC.missing==0 and'Complet'or cC.
missing..' \u{e0} obtenir')or(#cC.items..' bonus')a4(cD,279,0,174,39,cE,o,13)for cF,cG in cC.items do local cH=t(cn,9,0,458,55,'181F32')table.insert(cC.cards,cH
)local cI=cG.ratio and 302 or 431 local cJ,cK=cG.name,cG.info if cx==2 and cK~='Collection compl\u{e8}te'then cJ,cK=cK,cJ end w(cH,12,4,cI,22,cJ,q,14)local cL=
w(cH,12,26,cI,26,cK,r,12)cL.TextWrapped=true if cG.ratio then a4(cH,315,4,130,22,string.format('+%.2f %%',(cG.ratio-1)*100),o,14)a4(cH,315,26,130,21,cw and('+'
..ac(cw*(cG.ratio-1))..'/h')or'Mesure\u{2026}',p,12)end end end cA()if#cy==0 then w(cn,0,8,460,32,'Aucun \u{e9}l\u{e9}ment d\u{e9}tect\u{e9}',r,14)end cm.Text=#
cq>0 and'Bilan partiel \u{b7} certaines donn\u{e9}es sont indisponibles'or({'Ouvre une cat\u{e9}gorie pour comparer les gains de Power/h.',
'Ouvre une collection pour voir les objets manquants.','Bonus de Power actifs, regroup\u{e9}s par origine.'})[cx]ba=false end for cw,cx in{'Priorit\u{e9}s',
'Collections','Bonus actifs'}do cr[cw]=x(bJ,(cw-1)*158,62,151,cx,function()co=cw ba=true end)end x(bJ,362,24,116,'Actualiser',function()cp=nil ba=true end)local
cw,cx,cy local cz=1 do local cA=a8(bK,'Frooze  \u{b7}  Vague '..aj,'')local cB={}local cC local function cD(cE)au=cE aw=-10 cC.CanvasPosition=Vector2.zero end
for cE,cF in{'Actuel','D\u{e9}g\u{e2}ts','Optimis\u{e9}','Max th\u{e9}orique'}do cB[cE]=x(bK,(cE-1)*121,60,114,cF,function()cD(cE)end)end local cE=w(bK,0,95,478
,34,'',r,13)cE.TextWrapped=true local cF=1 local cG={}w(bK,0,126,69,30,'Potion',r,14)for cH,cI in{'Auto','Sans','I +50%','II +100%','III +200%'}do cG[cH]=x(bK,
69+(cH-1)*82,126,78,cI,function()cF=cH aw=-10 cC.CanvasPosition=Vector2.zero end)cG[cH].TextSize=12 end local cH=t(bK,0,166,478,84,'1C2938')aA(cH,'1F3147',
'1A1F37',22)az(cH,'496892',0.6)local cI=w(cH,13,6,320,28,'',o,17)local cJ=a4(cH,330,6,132,28,'',o,17)local cK=t(cH,14,39,448,6,'34425A')local cL=t(cK,0,0,1,6,o)
local cM=w(cH,14,49,450,28,'',q,13)cC=a6(bK,259,182)cC.ScrollBarThickness=6 local cN=a4(bK,311,24,121,30,'',q,13)x(bK,276,24,34,'\u{2212}',function()at=math.
max(1,at-1)aw=-10 end)x(bK,441,24,34,'+',function()at=math.min(99,at+1)aw=-10 end)local cO=a8(bL,'Mes potions','')local cP=a6(bL,106,334)local cQ={}for cR,cS in
{'Effets en cours','Dans le sac','Tester les d\u{e9}g\u{e2}ts'}do cQ[cR]=x(bL,(cR-1)*161,60,154,cS,function()cz=cR cP.CanvasPosition=Vector2.zero aw=-10 end)end
function cw(cR)local cS=0 local cT=cR.CanvasPosition cR:ClearAllChildren()local function cU(cV,cW,cX,cY)local cZ=cY and 56 or 38 local c_=t(cR,0,cS,467,cZ,
'1A2336')w(c_,12,cY and 3 or 4,276,30,cV,q,14)a4(c_,274,cY and 3 or 4,180,30,cW,cX or o,14)if cY then w(c_,12,29,442,22,cY,r,12)end cS+=cZ+5 end local function 
cV()if cS==0 then cU('Aucune potion dans cette liste','',r)end cR.CanvasSize=n(0,cS)cR.CanvasPosition=cT end return cU,cV end function cx(cR,cS)local cT,cU=cw(
cP)for cV,cW in cQ do a5(cW,cV==cz)end cO.Text=({'Temps et \u{e9}tats du panneau Potions du jeu.','Quantit\u{e9}s disponibles avant utilisation.',
'Mode optimis\u{e9} \u{b7} chaque potion est test\u{e9}e s\u{e9}par\u{e9}ment.'})[cz]if cz==3 then local cV=as(cR,3,'none')cT('Sans potion',ac(cV.dps)..' DPS',q
,'D\u{e9}g\u{e2}ts par coup  \u{b7}  '..ac(cV.hit))end for cV,cW in(cz==3 and an or am)do local cX=cW._id local cY=cR.Inventory.Items[cX]or 0 local cZ=cR.
Potions.Active[cX]or 0 local c_=cR.Potions.Paused[cX]if cz==1 and cZ>0 then local c0=cS[cX]and'En attente'or c_ and'En pause'or'Active'cT(cW.DisplayName,ap(cZ),
c_ and'F4C579'or o,c0..'    \u{b7}    '..(cW.Short or''))elseif cz==2 and cY>0 then cT(cW.DisplayName,'\u{d7} '..cY,p,cW.Short or'')elseif cz==3 then local c0=
as(cR,3,cX)cT(cW.DisplayName,ac(c0.dps)..' DPS',o,'Coup  '..ac(c0.hit)..'     \u{b7}     '..((cZ>0 or cY>0)and'Disponible'or'\u{c0} obtenir'))end end cU()end
local function cR(cS,cT)local cU=math.floor(cT/cS.interval+1e-6)local cV=cS.auto*cS.interval*cU local cW={}for cX,cY in cS.casts do local cZ=math.max(0,math.
ceil((cT-cY.delay)/cY.cd-1e-8))cV+=cY.hit*cZ table.insert(cW,cZ)end return cV,cW end function cy(cS)local cT,cU=cw(cC)for cV,cW in cB do a5(cW,cV==au)end cN.
Text=at==1 and'Solo'or at..' joueurs'cA.Text='Record '..(cS.Gamemodes.Raid.BestWave or 0)..'    \u{b7}    '..af.WAVE_DURATION..' s    \u{b7}    Power '..ac(cS.
Power)local cV=af.GetWaveEnemyHealth(aj)*af.GetBossHealthMultiplier(aj)*af.GetPartyHealthMultiplier(at)local cW=cV/af.WAVE_DURATION for cX,cY in cG do a5(cY,cF
==cX)end local cX=cF-2 local cY=cF==2 and'none'or cX>0 and('PotionDamage'..cX)or nil local cZ=as(cS,au,cY)local c_=false for c0,c1 in an do if c1.Tier==cX and((
cS.Potions.Active[c1._id]or 0)>0 or(cS.Inventory.Items[c1._id]or 0)>0)then c_=true end end local c0,c1=cR(cZ,af.WAVE_DURATION)local c2=c0/cV local c3=c0/af.
WAVE_DURATION local c4=cX>0 and(c_ and'Disponible'or'\u{c0} obtenir')or(cF==2 and'D\u{e9}sactiv\u{e9}e'or'Auto')cE.Text=({'\u{c9}quipement actuel',
'Points en d\u{e9}g\u{e2}ts','Meilleurs objets disponibles','Bonus au maximum'})[au]..'   \u{b7}   '..c4..'   \u{b7}   '..cZ.pot local function c5()if c3<=0
then return'\u{2014}'end local c6,c7=0,86400 if cR(cZ,c7)<cV then return'> 24 h'end for c8=1,24 do local c9=(c6+c7)/2 if cR(cZ,c9)>=cV then c7=c9 else c6=c9 end
end return string.format('%.1f s',c7)end local c6=c2>=1 and o or'F4C579'local c7 if at>1 then cI.Text='Ta part du DPS requis'elseif c2>=1 then cI.Text=
'Boss solo plausible'else local c8=cR(as(cS,2,cY),af.WAVE_DURATION)/cV if au~=2 and c8>=1 then cI.Text='Passe tes points en d\u{e9}g\u{e2}ts'c7=string.format(
'En plein d\u{e9}g\u{e2}ts tu ferais %.0f %% du boss. Mets tes points en d\u{e9}g\u{e2}ts.',100*c8)else cI.Text=
"Am\u{e9}liore ton Power / Power d'\u{e9}v\u{e9}nement"c6='FF9AAB'c7=
"M\u{ea}me en plein d\u{e9}g\u{e2}ts le boss survit. Monte ton Power (et ton Power d'\u{e9}v\u{e9}nement)."end end cJ.Text=string.format('%.2f %%',100*c2)cJ.
TextColor3=m(c6)cI.TextColor3=m(c6)cL.Size=n(math.clamp(448*c2,0,448),6)cL.BackgroundColor3=m(c6)cM.Text=c7 or(ac(c3)..' DPS estim\u{e9}s    /    '..ac(cW)..
' requis pour le boss seul')for c8,c9 in cZ.casts do cT('Ultime \u{b7} '..c9.name,ac(c9.hit)..' / lancer',p,string.format(
'Niv. %d   \u{b7}   Recharge %.2g s   \u{b7}   %d impacts en %d s',c9.level,c9.cd,c1[c8],af.WAVE_DURATION))end cT('Temps estim\u{e9} seul',c5(),q)cT(
'D\u{e9}g\u{e2}ts sur '..af.WAVE_DURATION..' s',ac(c0),o,'Boss seul  \u{b7}  '..ac(cV)..' PV')cT('Coup de base',ac(cZ.hit),p)cT(at==1 and
'Power cible estim\u{e9}'or'DPS \u{e0} fournir par les alli\u{e9}s',at==1 and(c2>0 and ac(cS.Power/c2)or'\u{2014}')or ac(math.max(0,cW-c3)),q)cT(
'Potion de d\u{e9}g\u{e2}ts',cZ.pot,o,'Points en d\u{e9}g\u{e2}ts  '..cZ.points..'    \u{b7}    Artefact niv. '..cZ.artifact..'    \u{b7}    Donjon niv. '..cZ.
upgrade)cT('DPS auto',ac(cZ.auto))cT('DPS moyen des comp\u{e9}tences',ac(cZ.ability),o,cZ.skills)cT('Titre et accessoire','',q,cZ.title..'   /   '..cZ.accessory
)local c8='Hors Frooze'if av[1]then local c9=av[#av][1]-av[1][1]c8=c9>=9.8 and ac((av[#av][2]-av[1][2])/c9)or'Mesure\u{2026}'end cT('DPS r\u{e9}el sur 10 s',c8,
q,'Toutes cibles. Estimation hors clics et d\u{e9}placements.')cT('Hypoth\u{e8}ses','',q,
'Sorts pr\u{ea}ts au d\u{e9}part, un impact par lancer. Bonus constants.')cU()end end l.style()function l.workspace()local cA,cB='61E3FF','B496FF'local function 
cC(cD)az(cD,q,0.9)return cD end local cD=t(u,0,0,812,614,'080B17')cD.Name='Observatoire'cD.Visible=false cD:FindFirstChildOfClass('UICorner').CornerRadius=UDim.
new(0,12)aA(cD,'070B16','19112E',38).Offset=Vector2.new(-0.28,-0.1)l.bindings[j('UIGradient',az(cD,'FFFFFF',0.45),{Color=ColorSequence.new(m(o),m(p)),Rotation=
60})]={Gradient={o,p}}l.root=cD local cE=j('Frame',cD,{Size=n(200,614),BackgroundTransparency=1})t(cD,200,0,1,614,q).BackgroundTransparency=0.92 t(cD,200,64,612
,1,q).BackgroundTransparency=0.9 local cF=j('Frame',cD,{Position=n(226,80),Size=n(478,444),BackgroundTransparency=1})j('UIScale',cF,{Scale=1.17})for cG=1,6 do
a1[cG].Parent=cF a1[cG].Position=n(0,0)end local cG={'Suivi','Simuler','Bilan','Raid','Mes potions','Pr\u{e9}f\u{e9}rences','Combat','Mondes et gachas',
'Modes de jeu','Console','Automatisation','Invocation','Archive','Marchand','Auto Progress','Comptes','Alertes','Thune','Profils','Objectifs'}local cH={}for cI=
7,20 do cH[cI]=j('Frame',cF,{Size=n(478,444),BackgroundTransparency=1,Visible=false})end for cI,cJ in{a1[2],a1[3],a1[4],a1[5]}do cJ.Position=n(0,-24)end for cI,
cJ in cH do if cI~=7 then cJ.Position=n(0,-24)end end local cI={}local cJ=cI[b.UserId]==true local cK=w(cD,0,0,812,64,'',q,13)cK.Active=true cK.InputBegan:
Connect(function(cL)if cL.UserInputType==Enum.UserInputType.Touch or cL.UserInputType==Enum.UserInputType.MouseButton1 then a_=cL a0=u.AbsolutePosition-Vector2.
new(cL.Position.X,cL.Position.Y)end end)local cL=w(cD,226,14,270,36,'',q,22)cL.FontFace=l.serif l.quiet(x(cD,732,17,32,'\u{2013}',function()aU(true)end)).
TextSize=18 l.quiet(x(cD,770,17,32,'\u{d7}',aX)).TextSize=20 local cM=t(cD,508,16,212,33,'0E1322','TextBox')az(cM,q,0.88)cM.PlaceholderText='Rechercher'cM.Text=
''cM.TextColor3=m(q)cM.PlaceholderColor3=m(r)cM.TextSize=12 cM.FontFace=l.medium cM.ClearTextOnFocus=false cM.TextXAlignment=Enum.TextXAlignment.Left cM.
ClipsDescendants=true j('UIPadding',cM,{PaddingLeft=UDim.new(0,34)})local cN=j('Frame',cD,{Position=n(520,26),Size=n(14,14),BackgroundTransparency=1})local cO=
t(cN,0,0,9,9,r)cO.BackgroundTransparency=1 cO:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(1,0)az(cO,r,0).Thickness=1.5 aB(cN,9,9,12,12,r,1.6)local
cP=cC(t(cD,360,54,360,200,'10172B'))cP.ZIndex=20 cP.Visible=false local cQ=t(cE,14,14,38,38,o)cQ:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(1,0)aA(
cQ,o,p,45)aC(cQ,9,9,0,'0D1D30',true)l.logo(cQ)local cR=w(cE,61,12,130,24,'SGHub',q,18)local cS=j('UIGradient',cR,{})w(cE,61,34,130,17,'Anime Power 2',r,11)local
cT=t(cE,10,520,180,84,'0E1322')az(cT,q,0.9)local cU=t(cT,10,9,40,40,'0E1322','ImageLabel')cU:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(1,0)az(cU,o
,0.2)local cV=w(cT,60,8,114,20,'',q,12)local cW=w(cT,60,28,114,18,'',o,11)local cX=w(cT,11,57,100,18,'',r,11)local cY=a4(cT,108,57,62,18,'',r,11)local cZ,c_={},
{true,true,true}local c0,c1 local function c2(c3,c4)if not c_[c3]then return end table.insert(cZ,{c3,os.date('%H:%M:%S'),c4})if#cZ>80 then table.remove(cZ,1)end
if a3==10 and c1 then c1()end end l.event=c2 local c3=j('Frame',aP,{Position=n(7,96),Size=n(128,194),BackgroundTransparency=1,Visible=false})l.shortcuts=c3 for
c4,c5 in{7,8,9,11,10}do local c6=x(c3,0,(c4-1)*39,128,cG[c5],function()bi(c5)end)c6.TextSize=12 end local c4={}local c5=j('ScrollingFrame',cE,{Position=n(0,68),
Size=n(200,444),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=2,ScrollBarImageColor3=m('7586AB'),CanvasSize=n(0,0)})local c6={{title=
'Auto Progress',ids={15},glyph=15},{title='Farm',ids={7,19,9,12,11,18},glyph=7},{title='Power',ids={1,20,2,4,16},glyph=0},{title='Potions',ids={5,14},glyph=5},{
title='Bilan',ids={3},glyph=3},{title='Mondes',ids={8},glyph=8},{title='R\u{e9}glages',ids=cJ and{6,17,10,13}or{6,17,10},glyph=6}}local function c7()local c8=4
for c9,da in c6 do da.head.Position=n(10,c8)c8+=38 if da.arrow then da.arrow.Rotation=da.open and 180 or 0 for db,dc in da.ids do c4[dc].Visible=da.open==true
if da.open then c4[dc].Position=n(24,c8)c8+=34 end end end end c5.CanvasSize=n(0,c8+4)end local function c8(c9)for da,db in c6 do db.open=db==c9 end c7()end
local function c9(da,db,dc,dd,de)local df=l.quiet(x(c5,10,0,da,'',de))df.Name=dd df.Size=n(da,db)aC(df,11,(db-20)/2,dc,o,true)w(df,41,0,da-45,db,dd,r,13).Name=
'Cap'return df end for da,db in c6 do db.has={}for dc,dd in db.ids do db.has[dd]=true end db.head=c9(180,34,db.glyph,db.title,function()if db.open then c8(nil)l
.layout()elseif db.has[a3]then c8(db)l.layout()else bi(db.last or db.ids[1])end end)if#db.ids>1 then db.arrow=l.chevron(db.head,160,14)for dc,dd in db.ids do c4
[dd]=c9(166,31,dd,cG[dd],function()bi(dd)end)end end end c7()function l.layout()local da=not aQ.Visible cD.Visible=da aD.Visible=not da aO.Visible=false if da
then u.Size=n(812,614)end u.BackgroundTransparency=da and 1 or k.fade u:FindFirstChildOfClass('UIStroke').Enabled=not da cD.BackgroundTransparency=0.03+k.fade
local function db(dc,dd)dc.BackgroundColor3=m('174961')dc.BackgroundTransparency=dd and 0 or 1 l.bind(dc.Cap,'TextColor3',dd and q or r)end for dc,dd in c4 do
db(dd,a3==dc)end for dc,dd in cH do dd.Visible=dc==a3 end for dc,dd in c6 do db(dd.head,dd.has[a3]and not(dd.open and dd.arrow))end cL.Text=cG[a3]local dc=k.
style==1 and not k.tint and Color3.fromHex('9CC4FF')or m(o)local dd=Color3.new(1,1,1)cS.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,dd),
ColorSequenceKeypoint.new(0.19,dd),ColorSequenceKeypoint.new(0.2,dc),ColorSequenceKeypoint.new(1,dc)})cP.Visible=false l.closeSelect()end function l.onPage()for
da,db in c6 do if db.has[a3]then db.last=a3 c8(db)end end l.layout()c2(1,'Ouverture \u{b7} '..cG[a3])if a3==6 then l.switch(false)end end local da=cH[10]a8(da,
'Console','Historique local de SGHub \u{b7} 80 \u{e9}v\u{e9}nements maximum')local db={'Navigation','Actions','Diagnostic'}local dc={cA,'6CE5AF',cB}c0=a6(da,100
,286)c1=function()c0:ClearAllChildren()for dd,de in cZ do local df=(dd-1)*32 local dg=t(c0,0,df,467,29,'101628')w(dg,7,0,66,29,de[2],r,11).Font=Enum.Font.Code
w(dg,79,0,92,29,db[de[1] ],dc[de[1] ],12)w(dg,172,0,290,29,de[3],q,12)end c0.CanvasSize=n(0,#cZ*32)c0.CanvasPosition=Vector2.new(0,math.max(0,#cZ*32-286))end
for dd,de in db do local df df=x(da,(dd-1)*159,58,152,'',function()c_[dd]=not c_[dd]l.flip(df,de,c_[dd])end)l.flip(df,de,true)end local dd dd=x(da,0,401,224,
'Copier le journal',function()local de={}for df,dg in cZ do table.insert(de,table.concat({dg[2],db[dg[1] ],dg[3]},'  '))end local df=pcall(setclipboard,table.
concat(de,'\n'))dd.Text=df and'Copi\u{e9}'or'Copie indisponible'task.delay(1.5,function()if dd.Parent then dd.Text='Copier le journal'end end)end)x(da,235,401,
231,'Effacer',function()table.clear(cZ)c1()end)local de=x(bm,236,394,230,'Ouvrir la console',function()bi(10)end)for df,dg in bm:GetChildren()do if dg:IsA(
'Frame')then cC(dg)end end local df=cH[8]local dg=a8(df,'Mondes et gachas',"Clique sur un gacha pour l'ouvrir directement.")local dh=a6(df,59,381)local di={}
local dj=require(ad.GachaConfig).Directory for dk,dl in require(ad.Zones).Directory do local dm={key=dk,c=dl}for dn,dp in dj do if dp.RequireZone==dk then dm.id
=dn dm.g=dp end end table.insert(di,dm)end table.sort(di,function(dk,dl)local dm,dn=dk.c.Order or 99,dl.c.Order or 99 return dm==dn and dk.key<dl.key or dm<dn
end)local dk=false local function dl(dm,dn)if dk then return end dk=true local dp,dq=pcall(function()local dp=require(d.Client.UI.InterfaceManager)local dq=dp:
getDisplayingUi()if dq and dq~='Teleport'then dg.Text='Ferme le menu du jeu d\u{e9}j\u{e0} ouvert puis r\u{e9}essaie.'return end if not dq then dp:openUi(
'Teleport')end task.wait(0.38)local dr=dp:getUi('Teleport')local ds for dt=1,25 do task.wait(0.05)local du=dr.List.Scroll:FindFirstChild(dm.key)if du and du:
FindFirstChild('Systems')then ds=dn and du.Systems:FindFirstChild(dn)if not dn or ds then dr.List.Scroll.CanvasPosition=Vector2.new(0,math.max(0,dr.List.Scroll.
CanvasPosition.Y+du.AbsolutePosition.Y-dr.List.Scroll.AbsolutePosition.Y))break end end end if dn and ds and ds.Active and ds.Visible and dr.Visible and type(
firesignal)=='function'then firesignal(ds.Activated)task.wait(0.25)end if dp:getDisplayingUi()or dr.Visible then c2(2,dm.c.DisplayName..' \u{b7} '..tostring(dp:
getDisplayingUi()or'Carte'))u.Visible=false else dg.Text='Menu indisponible ici. V\u{e9}rifie la zone et les pr\u{e9}requis.'end end)dk=false if not dp then dg.
Text='Ouverture indisponible. Utilise la carte du jeu.'c2(3,'Menu indisponible \u{b7} '..dm.c.DisplayName)end end local function dm(dn,dp,dq)local dr=pcall(
function()require(d.Client.UI.InterfaceManager):openUi(dn,nil,dp)end)if dr then c2(2,dq)u.Visible=false else dg.Text=
'Ouverture impossible ici. Essaie depuis la carte.'end end x(df,378,24,100,'Shop',function()dm('Shop',nil,'Shop')end)local dn={}for dp,dq in di do local dr=cC(
t(dh,1,2+(dp-1)*160,465,150,'101326'))dr.ClipsDescendants=true local ds=t(dr,0,0,465,150,'181933','ImageLabel')ds.Image=dq.c.Icon or''ds.ScaleType=Enum.
ScaleType.Crop ds.ImageTransparency=0.15 local dt=t(dr,0,0,465,150,'080B17')j('UIGradient',dt,{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,
0.08),NumberSequenceKeypoint.new(0.62,0.5),NumberSequenceKeypoint.new(1,0.92)})})local du for dv,dw in dq.c.Spawners or{}do if d.Assets.Enemies:FindFirstChild(
tostring(dw.EnemyId))and(not du or(dw.MaxHealth or 0)>(du.MaxHealth or 0))then du=dw end end local dv=du and d.Assets.Enemies:FindFirstChild(du.EnemyId)local dw
,dx=pcall(function()return dv and dv:Clone()end)if dw and dx then local dy=j('ViewportFrame',dr,{Position=n(292,0),Size=n(173,150),BackgroundTransparency=1,
Ambient=m('CDD5FF'),LightColor=m('FFF1DA'),LightDirection=Vector3.new(-1,-1,-1)})for dz,dA in dx:GetDescendants()do if dA:IsA('LuaSourceContainer')or dA:IsA(
'Sound')or dA:IsA('ParticleEmitter')or dA:IsA('BillboardGui')or dA:IsA('Trail')or dA:IsA('Beam')then dA:Destroy()elseif dA:IsA('BasePart')then dA.Anchored=true
end end dx:PivotTo(CFrame.new())dx.Parent=dy local dz,dA=dx:GetBoundingBox()local dB=j('Camera',dy,{FieldOfView=30})dy.CurrentCamera=dB local dC=dA.Magnitude*
1.9 dB.CFrame=CFrame.lookAt(dz.Position+Vector3.new(0,dA.Y*0.08,-dC),dz.Position)table.insert(dn,dx)end local dy=w(dr,16,10,276,28,dq.c.DisplayName,q,20)dy.
FontFace=l.serif dq.here=a4(dr,300,30,152,18,'\u{25cf}  TU ES ICI',o,11)local dz=w(dr,16,38,270,38,dq.c.Description or'',r,11)dz.TextWrapped=true dz.
TextYAlignment=Enum.TextYAlignment.Top dq.desc=dz dq.owned=a4(dr,300,8,152,22,'',cB,13)dq.status=a4(dr,300,124,152,20,'',q,11)if dq.g then dq.tile=x(dr,16,80,
276,dq.g.DisplayName,function()dm(dq.g.Ui or'Gacha',{GachaType=dq.id},dq.c.DisplayName..' \u{b7} '..dq.g.DisplayName)end)l.primary(dq.tile)x(dr,16,116,132,
'Persos',function()dm(dq.key=='christmasvillage'and'ChampionsSummonChristmas'or'ChampionsSummon',{Zone=dq.key},dq.c.DisplayName..' \u{b7} Persos')end)else x(dr,
16,80,276,'Am\u{e9}liorations du donjon',function()dm('Upgrades',nil,dq.c.DisplayName..' \u{b7} Am\u{e9}liorations')end)end x(dr,160,116,132,'Carte',function()
dl(dq)end)end dh.CanvasSize=n(0,#di*160)_(game:GetService('RunService').RenderStepped,function()if not(cD.Visible and df.Visible)then return end local dp=os.
clock()for dq,dr in dn do dr:PivotTo(CFrame.new(0,0.15*math.sin(dp*1.8+dq),0)*CFrame.Angles(0,dp*0.6+dq,0))end end)local dp=cH[7]local dq={on=false,quests=false
,ach=false,picked={},sets={},claimed=0,zones={},zi=nil,target=nil}aa.farm=dq local dr=require(d.Shared.Packages.Events)local ds=require(d.Client.Zones.
EnemiesManager)local dt=require(ad.Enemies)dt=dt.Directory or dt for du,dv in require(ad.Zones).Directory do local dw,dx={},{}for dy,dz in dv.Spawners or{}do
local dA=tostring(dz.EnemyId)if not dx[dA]then dx[dA]=true table.insert(dw,{id=dA,hp=dz.MaxHealth or 0})end end table.sort(dw,function(dy,dz)return dy.hp<dz.hp
end)table.insert(dq.zones,{key=du,name=dv.DisplayName or du,order=dv.Order or 99,icon=dv.Icon,mobs=dw})end table.sort(dq.zones,function(du,dv)return du.order==
dv.order and du.key<dv.key or du.order<dv.order end)local du=cC(t(dp,0,0,478,118,'101326'))du.ClipsDescendants=true local dv=t(du,0,0,478,118,'181933',
'ImageLabel')dv.ScaleType=Enum.ScaleType.Crop dv.ImageTransparency=0.15 local dw=t(du,0,0,478,118,'080B17')j('UIGradient',dw,{Transparency=NumberSequence.new({
NumberSequenceKeypoint.new(0,0.1),NumberSequenceKeypoint.new(0.7,0.55),NumberSequenceKeypoint.new(1,0.88)})})local dx=w(du,16,10,330,30,'',q,22)dx.FontFace=l.
serif local dy=w(du,16,42,330,18,'',o,11)local function dz(dA)dq.zi=((dq.zi or 1)-1+dA)%#dq.zones+1 end x(du,16,78,36,'\u{2039}',function()dz(-1)end)x(du,58,78,
36,'\u{203a}',function()dz(1)end)local dA=x(du,102,78,120,'Aller',function()local dA=dq.zones[dq.zi or 1]if dA then pcall(dr.Fire,dr,'zones/teleport',dA.key)end
end)l.primary(dA)l.pins[3].btn.Parent=du l.pins[3].btn.Position=n(426,8)local dB={}for dC,dD in{{key='on',title='Farm'},{key='quests',title='Qu\u{ea}tes'},{key=
'ach',title='Succ\u{e8}s'},{key='bpq',title='Qu\u{ea}tes BP'}}do local dE=x(dp,(dC-1)*121,128,113,'',function()if dD.setting then pcall(dr.Fire,dr,
'settings/set',dD.setting,e:get('Settings.'..dD.setting)~=true)else dq[dD.key]=not dq[dD.key]if not dq.on then dq.target=nil dq.spot=nil end end end)dE.TextSize
=12 dB[dC]={key=dD.key,title=dD.title,setting=dD.setting,btn=dE}end local dC=w(dp,0,168,380,24,'',q,14)x(dp,398,166,80,'Tous',function()table.clear(dq.picked)
end)local dD=a6(dp,198,208)local dE=w(dp,0,412,478,26,'',r,12)local dF=require(ad.BattlepassConfig)local dG={}for dH,dI in require(ad.Zones).Directory do for dJ
,dK in dI.Spawners or{}do if dK.EnemyId then dG[tostring(dK.EnemyId)]=dH end end end local dH={SwordFragment='holykingdom',IslandKills='christmasvillage',
IslandSnowballs='christmasvillage'}local dI=require(ad.ZoneProgression)local function dJ(dK)local dL,dM=pcall(function()return dI:IsUnlocked(dK,e:get(
'Missions.Finished')or{})end)return dL and dM end local function dK()local dL=(e:get('Battlepass')or{})[dF.SeasonId]if not dL then return nil end for dM,dN in{{
'Daily',dL.Day},{'Weekly',dL.Week}}do local dO,dP=pcall(dF.GetQuests,dN[1],dN[2])local dQ=dL[dN[1]..'Done']or{}if dO then for dR,dS in dP or{}do local dT=dS.
Goals and dS.Goals[1]if dT and not dQ[dS.Id]then local dU=tostring(dT.Key)local dV=dG[dU]or dH[dU]if dV and dJ(dV)then return{zone=dV,enemy=dG[dU]and dU or nil,
label=dU}end end end end end return nil end local dL=require(ad.Quests).Directory local dM=require(ad.Zones).Directory dq.chain=dI:GetChain()table.sort(dq.chain
,function(dN,dO)return dN.order<dO.order end)local function dN()local dO=e:get('Missions.Finished')or{}local dP=e:get('Missions.OnGoing')or{}local function dQ(
dR,dS,dT,dU,dV,dW)local dX=dL[dR].Quests[dS]return{zone=dT,diff=dU~='any'and dU or nil,have=dV or 0,need=dW,stage=dS,line=dR,name=dX.Name,what=(dX.Description
or''):match('^Defeat [%d,]+ (.-)%.$')or dU,done=(dP[dR..'_'..dS]or{}).Completed==true}end local function dR(dS,dT)for dU,dV in dL do if dV.Category==dS and dV.
ZoneRestriction==dT and not dO[dU..'_1']then local dW,dX=dV.Quests[1],dP[dU..'_1']or{}if not dX.Completed then if dW.Objective.Type=='Slayer'then local dY=dQ(dU
,1,dT,dW.Objective.Target,dX.Progress,dW.Objective.Goal)dY.what=dY.diff and dY.what or"N'importe quel ennemi"return dY end for dY,dZ in dW.Objectives or{}do
local d_=(dX.ObjectiveProgress or{})[dZ.Id]or 0 if dZ.MinDifficulty and d_<dZ.Goal then local d0=dQ(dU,1,dT,dZ.MinDifficulty,d_,dZ.Goal)d0.what=(dZ.Label or''):
match('^Defeat [%d,]+ (.+)$')or dZ.MinDifficulty return d0 end end end end end end for dS,dT in dq.chain do if dJ(dT.zone)then for dU=1,dT.finalStage do if not
dO[dT.lineId..'_'..dU]then local dV=dL[dT.lineId].Quests[dU].Objective local dW=dQ(dT.lineId,dU,dT.zone,dV.Target,(dP[dT.lineId..'_'..dU]or{}).Progress,dV.Goal)
dW.of=dT.finalStage return dW end end local dU=dR('Trainer',dT.zone)or dR('SideQuests',dT.zone)if dU then return dU end end end for dS,dT in dq.chain do local
dU=dJ(dT.zone)and dR('Secret',dT.zone)if dU then return dU end end if dq.noSpend then return nil end local dS=dq.collection()for dT,dU in dq.chain do for dV,dW
in dS do if dW.zone==dU.zone then return{zone=dU.zone,have=dW.have,need=dW.need,name=dW.name,what="N'importe quel ennemi, pour gagner des jetons",tokens=true}
end end end return nil end local dO=require(ad.GachaConfig).Directory local dP=require(ad.ProgressionsConfig)function dq.collection()local dQ,dR=e:get(),{}for
dS,dT in dP.List do local dU=(dQ.Progressions.Levels or{})[dS]or 0 if dU<dT.MaxLevel and dP.IsUnlocked(dS,dQ)==true then table.insert(dR,{kind='progress',id=dS,
zone=dT.Zone,name=dT.DisplayName,have=dU,need=dT.MaxLevel,cost=dP.GetCost(dS,dU),bag=dQ.Inventory.Items[dT.Token]or 0})end end for dS,dT in dO do local dU,dV=0,
0 for dW in dT.Items do dV+=1 if((dQ.GachaOwned or{})[dS]or{})[dW]then dU+=1 end end if dU<dV and dJ(dT.RequireZone)then table.insert(dR,{kind='gacha',id=dS,
zone=dT.RequireZone,name='Gacha '..dT.DisplayName,have=dU,need=dV,cost=dT.Cost.Amount,bag=dQ.Inventory.Items[dT.Cost.SubType]or 0})end end table.sort(dR,
function(dS,dT)return dS.id<dT.id end)return dR end dq.journal={}function dq.say(dQ)table.insert(dq.journal,os.date('%H:%M')..'   '..dQ)if#dq.journal>40 then
table.remove(dq.journal,1)end end local dQ=require(ad.Player.ChampionsGachaConfig)local function dR()local dS for dT,dU in dq.chain do if dQ.Zones[dU.zone]and
dJ(dU.zone)then dS=dU.zone end end return dS end local dS={}local function dT(dU)local dV=c:FindFirstChild('Summon')local dW=dV and dV:FindFirstChild(dU)return
dW and dW:FindFirstChild('Button'),dW end local function dU()if dS.kind=='champion'then local dV=dT('Stop')if dV then firesignal(dV.Activated)end elseif dS.id
then pcall(dr.Fire,dr,'spins/stop',dS.id)end dS={}end local dV local function dW()if dV and os.clock()-dV<120 or not firesignal then return end local dX=
require(d.Client.UI.InterfaceManager)if dX:getDisplayingUi()then return end dV=os.clock()task.spawn(function()local dY,dZ=pcall(function()local dY=c.Main.
Container.Inventory dX:openUi('Inventory')task.wait(1)firesignal(dY.Tabs.Scroll.Swords.Button.Activated)task.wait(0.6)firesignal(dY.Swords.Toolbar.FuseAll.
Button.Activated)task.wait(2)end)pcall(function()dX:closeUi('Inventory')end)pcall(dr.Fire,dr,'swords/equipBest')dq.say(dY and
'\u{c9}p\u{e9}es fusionn\u{e9}es, meilleure \u{e9}p\u{e9}e \u{e9}quip\u{e9}e'or'Fusion des \u{e9}p\u{e9}es impossible : '..tostring(dZ))end)end function dq.
spend(dX)if not dX then dU()dq.rolling=nil return end local dY,dZ=dT('HiddenSpinToggle')if dS.id and dY and dZ.Visible and dY:FindFirstChild('Title')and dY.
Title.Text=='Hide'and os.clock()-(dS.hideAt or 0)>1.5 then dS.hideAt=os.clock()firesignal(dY.Activated)end local d_,d0 if not dq.noSpend then for d1,d2 in dq.
collection()do local d3=d2.kind=='gacha'and dO[d2.id]local d4=d3 and d3.Inventory and d3.Visual and e:get(tostring(d3.Visual.SkinName)..'.List')local d5=0 if
type(d4)=='table'then for d6 in d4 do d5+=1 end end local d6=d5>0 and d5>=(d3.Inventory.Capacity or math.huge)if d3 and d3.Inventory then if d6 and not dq.
bagFull then dq.say("Sac d'\u{e9}p\u{e9}es plein ("..d5..')')end if d6 then dW()end dq.bagFull=d6 end if d2.bag>=d2.cost and not d6 then if d2.kind=='progress'
then pcall(dr.Fire,dr,'progressions/upgrade',d2.id)else d2.ease=dq.ease and dq.ease(d2.id)or d2.have if not d_ or d2.ease<d_.ease then d_=d2 end end end end end
local d1=dq.summon and dR()if d1 then local d2=dQ.Zones[d1].Cost local d3=e:get(d2.Type)or 0 if d3>=d2.Amount then d0={kind='champion',id=d1,name='Persos '..((
dM[d1]or{}).DisplayName or d1),bag=d3}end end local d2=d_ or d0 if d_ and d0 then local d3=dS.kind=='champion'and d0 or d_ d2=(not dS.since or os.clock()-dS.
since<600)and d3 or(d3==d_ and d0 or d_)end dq.rolling=d2 and d2.name if not d2 then if dS.id then dU()end return end if dS.id~=d2.id then dU()dS={id=d2.id,kind
=d2.kind,since=os.clock(),ready=os.clock()+2}for d3 in dO do pcall(dr.Fire,dr,'spins/stop',d3)end return end if os.clock()<dS.ready then return end if d2.bag<(
dS.bag or 0)then dS.moved=os.clock()end dS.bag=d2.bag if not dS.at or os.clock()-math.max(dS.at,dS.moved or 0)>6 then dS.at=os.clock()if d2.kind=='champion'then
pcall(dr.Fire,dr,'champions/spin','auto',d2.id)else pcall(dr.Fire,dr,'gacha/spin',d2.id,'auto')end end end local dX=0 function dq.team()if os.clock()-dX<6 then
return end dX=os.clock()if e:get('Settings.showGachaDrops')~=false then pcall(dr.Fire,dr,'settings/set','showGachaDrops',false)end pcall(require(d.Client.UI.
ChampionsManager).EquipBest)if dq.fuse then pcall(dq.fuse,dR())end end function dq.firstTime()if dq.started then return end dq.started=true dq.noSpend=false dq.
summon=true dq.progEquip=true for dY,dZ in am do if dZ.Stat=='Power'then k.drink[dZ._id]=true end end if aa.merchant then aa.merchant.use=true end local dY=(e:
get('AutoGamemodes')or{}).Mode or{}for dZ,d_ in require(ad.AutoGamemodesConfig):GetOrdered(nil)do if(d_.Id=='Raid'or d_.Id=='ChristmasRaid'or d_.Id=='Dungeon:1'
)and(dY[d_.Id]or'')==''and dJ(d_.ReferenceZone)then pcall(dr.Fire,dr,'autoGamemodes/setMode',d_.Id,'join')end end end local dY function dq.watch()local dZ=e:
get()local d_={zone=dZ.zone,rank=dZ.Rankup.Level,on={},done={},items={},levels={},team={},potions=0}for d0 in dZ.Missions.OnGoing or{}do d_.on[d0]=true end for
d0 in dZ.Missions.Finished or{}do d_.done[d0]=true end for d0,d1 in dZ.GachaOwned or{}do for d2,d3 in d1 do if d3 and dO[d0]then d_.items[d0..'/'..d2]=dO[d0].
DisplayName..' : '..((dO[d0].Items[d2]or{}).Name or d2)end end end for d0,d1 in dZ.Progressions.Levels or{}do d_.levels[d0]=d1 end for d0,d1 in dZ.Equipped.
Champions or{}do local d2=d1 and dZ.Inventory.Champions[d0]if d2 then d_.team[d2.Id]=true end end for d0,d1 in am do if d1.Stat=='Power'then d_.potions+=dZ.
Inventory.Items[d1._id]or 0 end end local d0=dY dY=d_ if not d0 then return end local function d1(d2)local d3,d4=d2:match('^(.*)_(%d+)$')local d5=d3 and dL[d3]
and dL[d3].Quests[tonumber(d4)]return d5 and d5.Name or d2 end if d_.zone~=d0.zone then dq.say(dM[d_.zone]and'Arriv\u{e9} \u{e0} '..dM[d_.zone].DisplayName or
'Entr\u{e9} dans un raid ou un donjon')end for d2 in d_.done do if not d0.done[d2]then dq.say('Qu\u{ea}te finie : '..d1(d2))end end for d2 in d_.on do if not d0
.on[d2]then dq.say('Qu\u{ea}te prise : '..d1(d2))end end for d2,d3 in d_.items do if not d0.items[d2]then dq.say('Nouveau dans '..d3)end end for d2,d3 in d_.
levels do local d4=d0.levels[d2]or 0 if d3//10>d4//10 then dq.say(dP.List[d2].DisplayName..' niveau '..d3)end end for d2 in d_.team do if not d0.team[d2]then dq
.say('Perso \u{e9}quip\u{e9} : '..((D[d2]or{}).Name or d2))end end if d_.rank>d0.rank then dq.say('Rang '..d_.rank..' atteint')end if d_.potions<d0.potions then
dq.say('Power Potion bue')end end local dZ={}function dq.takeQuests()local d_,d0,d1=e:get('zone'),e:get('Missions.Finished')or{},e:get('Missions.OnGoing')or{}
for d2,d3 in dL do if d3.ZoneRestriction==d_ then for d4,d5 in d3.Quests do local d6=d2..'_'..d4 local d7=not d1[d6]and not d0[d6]and os.clock()-(dZ[d6]or-99)>
10 for d8,d9 in d5.Requirements or{}do d7=d7 and d0[d9]~=nil end if d7 then dZ[d6]=os.clock()pcall(dr.Fire,dr,'missions/start',d2,tostring(d4))end end end end
end local function d_(d0)if dq.prog then local d1=dq.progGoal return d1~=nil and(not d1.diff or d0._config.Difficulty==d1.diff)end if dq.bpq and dq.bpTarget and
dq.bpTarget.enemy then return d0._config._id==dq.bpTarget.enemy end return next(dq.picked)==nil or dq.picked[d0._config._id]end function dq.ground(d0)local d1=
RaycastParams.new()d1.FilterType=Enum.RaycastFilterType.Exclude d1.RespectCanCollide=true local d2={}if b.Character then d2[#d2+1]=b.Character end local d3=
workspace:FindFirstChild('Enemies')or workspace:FindFirstChild('Mobs')if d3 then d2[#d2+1]=d3 end d1.FilterDescendantsInstances=d2 local d4=workspace:Raycast(d0
+Vector3.new(0,6,0),Vector3.new(0,-40,0),d1)or workspace:Raycast(d0+Vector3.new(0,60,0),Vector3.new(0,-600,0),d1)if d4 then local d5=b.Character and b.Character
:FindFirstChildOfClass('Humanoid')local d6=d5 and d5.RootPart local d7=d6 and d5.RigType==Enum.HumanoidRigType.R15 and d5.HipHeight+d6.Size.Y/2 or 3 return
Vector3.new(d0.X,d4.Position.Y+d7,d0.Z)end if os.clock()-(dq.streamAt or 0)>3 then dq.streamAt=os.clock()task.spawn(function()pcall(b.RequestStreamAroundAsync,b
,d0,5)end)end return nil end function dq.land(d0,d1,d2)if not dq.pin and(d0.Position-d1).Magnitude>3000 then return false end if d2 and Vector2.new(d2.X-d1.X,d2
.Z-d1.Z).Magnitude<2 then d1=Vector3.new(d2.X,d1.Y,d2.Z+4)end local d3=dq.ground(d1)if not d3 then return false end local d4=d2 and CFrame.lookAt(d3,Vector3.
new(d2.X,d3.Y,d2.Z))or CFrame.new(d3)*d0.CFrame.Rotation dq.pin=d4 return true end local function d0(d1)local d2=dq.sets[d1.key]if d2 then return d2 end d2={}
for d3,d4 in d1.mobs do local d5=dt[d4.id]or{}local d6=x(dD,((d3-1)%3)*157,((d3-1)//3)*130,150,'',function()dq.picked[d4.id]=not dq.picked[d4.id]or nil end)d6.
Size=n(150,122)local d7=j('ViewportFrame',d6,{Position=n(0,0),Size=n(150,80),BackgroundTransparency=1,Ambient=m('CDD5FF'),LightColor=m('FFF1DA'),LightDirection=
Vector3.new(-1,-1,-1)})local d8=d.Assets.Enemies:FindFirstChild(d4.id)local d9,ea=pcall(function()return d8 and d8:Clone()end)if d9 and ea then for eb,ec in ea:
GetDescendants()do if ec:IsA('LuaSourceContainer')or ec:IsA('Sound')or ec:IsA('ParticleEmitter')or ec:IsA('BillboardGui')or ec:IsA('Trail')or ec:IsA('Beam')then
ec:Destroy()elseif ec:IsA('BasePart')then ec.Anchored=true end end ea:PivotTo(CFrame.new())ea.Parent=d7 local eb,ec=ea:GetBoundingBox()local ed=j('Camera',d7,{
FieldOfView=30})d7.CurrentCamera=ed ed.CFrame=CFrame.lookAt(eb.Position+Vector3.new(0,ec.Y*0.08,-ec.Magnitude*1.9),eb.Position)end local eb=w(d6,8,80,136,20,d5.
DisplayName or d4.id,q,12)eb.FontFace=l.bold eb.TextXAlignment=Enum.TextXAlignment.Center local ec=w(d6,8,99,136,18,'',r,11)ec.TextXAlignment=Enum.
TextXAlignment.Center table.insert(d2,{id=d4.id,diff=d5.Difficulty or'',card=d6,info=ec,model=d9 and ea or nil})end dq.sets[d1.key]=d2 return d2 end function dq
.draw(d1)if not dq.zi then for d2,d3 in dq.zones do if d3.key==d1.zone then dq.zi=d2 end end end local d2=dq.zones[dq.zi or 1]if not d2 then return end dv.Image
=d2.icon or''dx.Text=d2.name dy.Text=d2.key==d1.zone and'\u{25cf}  TU ES ICI'or"Clique sur Aller pour t'y rendre"for d3,d4 in dB do local d5=d4.setting and((d1.
Settings or{})[d4.setting]==true)or(not d4.setting and dq[d4.key]==true)l.flip(d4.btn,d4.title,d5)end local d3,d4={},{}if d2.key==d1.zone then for d5,d6 in ds.
GetAllEnemies()do local d7=d6._config._id d4[d7]=(d4[d7]or 0)+1 if d6._alive then d3[d7]=(d3[d7]or 0)+1 end end end for d5,d6 in dq.sets do for d7,d8 in d6 do
d8.card.Visible=d5==d2.key end end local d5,d6=d0(d2),0 for d7,d8 in d5 do local d9=dq.picked[d8.id]==true if d9 then d6+=1 end d8.card.Visible=true d8.info.
Text=(d4[d8.id]and((d3[d8.id]or 0)..' / '..d4[d8.id]..' en vie  \u{b7}  ')or'')..d8.diff a5(d8.card,d9)end dD.CanvasSize=n(0,math.ceil(#d5/3)*130)dC.Text=dq.bpq
and('Qu\u{ea}te BP  \u{b7}  '..(dq.bpTarget and(tostring(dq.bpTarget.label)..' @ '..dq.bpTarget.zone)or
'rien \u{e0} farmer (zone verrouill\u{e9}e, raid/donjon, ou d\u{e9}j\u{e0} fait)'))or'Ennemis    \u{b7}    '..(d6==0 and'tous cibl\u{e9}s'or d6..' choisis')dE.
Text='DPS '..bR.Text..'    \u{b7}    Pic '..ac(S)..'    \u{b7}    Qu\u{ea}tes valid\u{e9}es '..dq.claimed..(dq.target and('    \u{b7}    '..(dq.inCircle or 0)..
' dans le cercle  \u{b7}  '..tostring(dq.target._config.DisplayName)..((l.dpsNow or 0)>0 and string.format(' \u{2248} %.1f s',(dq.target._health or 0)/l.dpsNow)
or''))or'')end _(game:GetService('RunService').RenderStepped,function()if not(cD.Visible and dp.Visible)then return end local d1=dq.zones[dq.zi or 1]local d2=d1
and dq.sets[d1.key]if not d2 then return end local d3=os.clock()for d4,d5 in d2 do if d5.model then d5.model:PivotTo(CFrame.Angles(0,d3*0.6+d4,0))end end end)do
local d1=j('Part',nil,{Name='SGHubEye',Anchored=true,CanCollide=false,CanQuery=false,CanTouch=false,Transparency=1,Size=Vector3.one})local d2,d3 function dq.
eyeOff()local d4=workspace.CurrentCamera if d4 and d4.CameraSubject==d1 then d4.CameraSubject=b.Character and b.Character:FindFirstChildOfClass('Humanoid')end
d1.Parent=nil end _(game:GetService('RunService').Heartbeat,function(d4)local d5=workspace.CurrentCamera local d6=b.Character and b.Character:
FindFirstChildOfClass('Humanoid')local d7=d6 and d6.RootPart if not d5 or not d7 or not(dq.on or dq.bpq or dq.prog)or not dM[e:get('zone')]or k.cam=='normale'
then if d1.Parent then dq.eyeOff()end return end local d8,d9=k.cam or'fixe',e:get('zone')if d1.Parent and d5.CameraSubject~=d1 then d1.Parent=nil return end if
not d1.Parent and d5.CameraSubject~=d6 then return end local ea=d7.Position+Vector3.new(0,1.5,0)if not d1.Parent or d2~=d8 or d3~=d9 then if d8=='fixe'then
local eb,ec=Vector3.zero,{}for ed,ee in ds.GetAllEnemies()do if ee._root and not ee._destroyed and(ee._root.Position-d7.Position).Magnitude<3000 then table.
insert(ec,ee._root.Position)eb+=ee._root.Position end end if#ec==0 then return end table.sort(ec,function(ed,ee)return(ed-eb/#ec).Magnitude<(ee-eb/#ec).
Magnitude end)ea=ec[1]+Vector3.new(0,3,0)end d1.Position=ea d1.Parent=workspace d5.CameraSubject=d1 d2=d8 d3=d9 elseif d8=='douce'then d1.Position=(ea-d1.
Position).Magnitude>500 and ea or d1.Position:Lerp(ea,1-math.exp(-d4/1.5))end end)end local d1,d2,d3,d4=0,0,0,0 local d5=0 _(game:GetService('RunService').
Heartbeat,function(d6)d1+=d6 d2+=d6 d3+=d6 local d7=e:get('zone')if not(dq.on or dq.bpq or dq.prog)or d7~=dq.zone or not dM[d7]then dq.pin=nil end if dq.pin
then local d8=b.Character and b.Character:FindFirstChild('HumanoidRootPart')local d9=d8 and d8.Position-dq.pin.Position or Vector3.zero local ea=math.abs(d9.Y)<
6 and Vector2.new(d9.X,d9.Z).Magnitude or d9.Magnitude local eb=os.clock()if dq.held~=dq.pin then dq.held=dq.pin dq.heldAt=eb dq.settledAt=nil dq.heldFrom=d8
and d8.Position end if d8 and ea<=1.5 then dq.settledAt=dq.settledAt or eb end local ec=dq.settledAt and eb-dq.settledAt>1 if d8 and ea>60 and d8.Position.Y>-
300 and(ec or eb-dq.heldAt>4 or dq.heldFrom and(d8.Position-dq.heldFrom).Magnitude>60)then dq.pin=nil dq.spot=nil dq.target=nil dq.zoneAt=eb+3 elseif d8 and ea>
1.5 then d8.AssemblyLinearVelocity=Vector3.zero d8.CFrame=dq.pin end end if dq.bpq and d2>=2 then dq.bpTarget=dK()end d5+=d6 if d5>=0.5 then d5=0 local d8=dq.
prog and not(dq.noSpend and not dq.summon)if d8 or dq.spending then dq.spending=d8 pcall(dq.spend,d8)end if dq.prog then pcall(dq.watch)if dq.progEquip and dM[e
:get('zone')]then dq.team()end end end if dq.prog and d2>=2 then if dM[e:get('zone')]then dq.takeQuests()end local d8,d9=dq.progGoal,dN()if not d8 or not d9 or
d8.zone~=d9.zone or d8.diff~=d9.diff then dq.spot=nil dq.target=nil end dq.progGoal=d9 end if(dq.on or dq.bpq or dq.prog)and dM[e:get('zone')]and d1>=0.25 then
d1=0 local d8=e:get('zone')if d8~=dq.zone then dq.zone=d8 dq.spot=nil dq.target=nil dq.pin=nil dq.zoneAt=os.clock()end if os.clock()-(dq.zoneAt or 0)<2 then
return end local d9=dq.prog and dq.progGoal or not dq.prog and dq.bpq and dq.bpTarget if d9 and d9.zone~=d8 then if os.clock()-(dq.tpAt or 0)>3 then dq.tpAt=os.
clock()pcall(dr.Fire,dr,'zones/teleport',d9.zone)end return end local ea=b.Character and b.Character:FindFirstChild('HumanoidRootPart')if ea and not dq.pin and
ea.Position.Y<workspace.FallenPartsDestroyHeight+300 then if os.clock()-(dq.tpAt or 0)>3 then dq.tpAt=os.clock()pcall(dr.Fire,dr,'zones/teleport',d8)end return
end dq.noBody=ea and 0 or(dq.noBody or 0)+0.25 if dq.noBody>25 then dq.noBody=-60 dq.say('Corps perdu : je rejoins le serveur')pcall(function()game:GetService(
'TeleportService'):TeleportToPlaceInstance(game.PlaceId,game.JobId,b)end)end if ea then local eb=require(ad.Player.AutoAttackConfig)local ec=(eb.GetStat(
'Radius',e:get('AutoAttack.Radius')or 1)or 12)*(eb.HasGamepass(e:get())and eb.GAMEPASS_RADIUS_MULTIPLIER or 1)*0.85 local ed={}for ee,ef in ds.GetAllEnemies()do
if ef._alive and not ef._destroyed and ef._root and ef._root.Position.Y>-500 and d_(ef)then table.insert(ed,ef)end end local function ee(ef)local eg,eh=0,nil
for ei,ej in ed do local ek=ej._root.Position-ef if Vector2.new(ek.X,ek.Z).Magnitude<=ec then eg+=1 if not eh or(ej._health or 0)<(eh._health or 0)then eh=ej
end end end return eg,eh end local ef,eg=0,nil if dq.spot then ef,eg=ee(dq.spot)end if ef==0 then local eh if dq.quests then eh={}for ei,ej in e:get(
'Missions.OnGoing')or{}do if not ej.Completed and type(ej.ObjectiveProgress)=='table'then for ek in ej.ObjectiveProgress do eh[ek]=true end end end if next(eh)
==nil then eh=nil end end local ei for ej,ek in ed do local el,em,en,eo=Vector3.zero,0,0,0 for ep,eq in ed do local er=eq._root.Position-ek._root.Position if
Vector2.new(er.X,er.Z).Magnitude<=ec*1.6 then eo+=1 el+=eq._root.Position em+=eq._health or 0 if eh and eh[eq._config.Difficulty]then en+=1 end end end local ep
={spot=el/eo,match=en,hp=em}ep.n=eo+en*0.5-(ep.spot-(dq.pin or ea).Position).Magnitude/60 if not ei or ep.n>ei.n or(ep.n==ei.n and(ep.match>ei.match or(ep.match
==ei.match and ep.hp<ei.hp)))then ei=ep end end dq.spot=ei and ei.spot or nil if dq.spot then ef,eg=ee(dq.spot)if eg and not dq.land(ea,dq.spot,eg._root.
Position)then dq.spot=nil eg=nil end end elseif not dq.pin then if not dq.land(ea,dq.spot)then eg=nil end end if not dq.spot then dq.pin=nil end dq.target=eg dq
.inCircle=ef if eg then d4=d4%2+1 pcall(dr.Fire,dr,'combat/m1',d4)end end end if(dq.quests or dq.bpq or dq.prog)and d2>=2 then d2=0 for d8,d9 in e:get(
'Missions.OnGoing')or{}do local ea,eb=tostring(d8):match('^(.*)_(%d+)$')if d9.Completed and ea then if pcall(dr.Fire,dr,'missions/claim',ea,eb,true)then dq.
claimed+=1 end end end end if dq.ach and d3>=10 then d3=0 pcall(dr.Fire,dr,'achievement/claimAll')end end)do local d6=cH[15]a8(d6,'Auto Progress',
"Qu\u{ea}tes, mondes, gachas et progressions, dans l'ordre et tout seul.")local d7=require(d.Client.UI.ChampionsManager)local d8=t(d6,0,58,478,58,'141A2C')az(d8
,q,0.88)w(d8,16,8,330,22,'Auto Progress',q,16)local d9=w(d8,16,31,350,18,'',r,11)local ea=x(d8,366,14,100,'',function()dq.prog=not dq.prog if dq.prog then dq.
firstTime()end dq.say(dq.prog and'Auto Progress allum\u{e9}'or'Auto Progress \u{e9}teint')dq.spot=nil dq.target=nil dq.progGoal=dq.prog and dN()or nil end)local
eb=t(d6,0,124,478,86,'141A2C')aA(eb,'352954','141A2C',20)az(eb,q,0.88)local ec=w(eb,16,8,330,24,'',q,15)local ed=a4(eb,346,8,116,24,'',o,15)local ee=w(eb,16,33,
446,18,'',r,12)local ef=t(eb,16,58,446,7,'34425A')local eg=t(ef,0,0,0,7,o)aA(eg,o,p,0)local eh=w(eb,16,67,446,16,'',r,10)local ei={}for ej,ek in dq.chain do
local el=t(d6,(ej-1)%2*244,218+(ej-1)//2*42,234,38,'141A2C')local em={}for en=1,ek.finalStage do em[en]=t(el,12+(en-1)*35,27,31,4,'34425A')end ei[ej]={w=ek,dots
=em,name=w(el,12,2,140,22,(dM[ek.zone]or{}).DisplayName or ek.zone,q,12),state=a4(el,146,2,76,22,'',r,11)}end local ej=222+math.ceil(#dq.chain/2)*42 local ek=x(
d6,0,ej,113,'',function()pcall(dr.Fire,dr,'settings/set','autoRankup',e:get('Settings.autoRankup')~=true)end)local el=x(d6,122,ej,113,'',function()dq.progEquip=
not dq.progEquip if dq.progEquip then pcall(d7.EquipBest)end end)local em=x(d6,243,ej,113,'',function()dq.noSpend=not dq.noSpend end)local en=x(d6,365,ej,113,''
,function()dq.summon=not dq.summon end)for eo,ep in{ek,el,em,en}do ep.TextSize=12 end local eo=w(d6,0,ej+33,478,16,'',r,11)local ep=t(d6,0,ej+54,478,116,
'0E1322')az(ep,q,0.88)w(ep,14,6,300,18,"Ce qu'il fait",o,12)local eq={}for er=1,5 do eq[er]=w(ep,14,8+er*17,450,17,'',er==1 and q or r,11)end function l.
drawProg(er)local es=dq.progGoal or dN()l.flip(ea,'',dq.prog)l.flip(ek,'Rangs',(er.Settings or{}).autoRankup)l.flip(el,'\u{c9}quiper',dq.progEquip)l.flip(en,
'Invoquer',dq.summon)l.flip(em,'Gachas',not dq.noSpend)local et={}for eu,ev in dq.collection()do table.insert(et,ev.name..' '..ev.have..'/'..ev.need)end eo.Text
=#et>0 and'Reste :   '..table.concat(et,'   \u{b7}   ')or'Gachas et progressions d\u{e9}bloqu\u{e9}s : tout est complet'local eu if not dq.prog then eu=
"\u{c9}teint : un clic et il s'occupe de tout"elseif not dM[er.zone]then eu="Raid ou donjon en cours : le jeu s'en occupe, je reprends apr\u{e8}s"elseif not es
then eu='Tout est fini'elseif es.zone~=er.zone then eu='En route vers '..((dM[es.zone]or{}).DisplayName or es.zone)elseif dq.target then eu="J'attaque "..
tostring(dq.target._config.DisplayName)else eu="J'attends que la cible r\u{e9}apparaisse"end if dq.prog and dq.rolling and dM[er.zone]then eu..=
'   \u{b7}   Tirages : '..dq.rolling end d9.Text=eu for ev,ew in eq do ew.Text=dq.journal[#dq.journal+1-ev]or(ev==1 and"Rien pour l'instant"or'')end ec.Text=es
and((dM[es.zone]or{}).DisplayName or es.zone)..'  \u{b7}  '..(es.of and'Mission '..es.stage..' / '..es.of or es.name)or'Tout est fini'ee.Text=es and
'\u{c0} tuer : '..es.what or'Plus rien \u{e0} faire ici sur ce compte.'ed.Text=es and math.min(es.have,es.need)..' / '..es.need or''eg.Size=n(es and 446*math.
clamp(es.have/es.need,0,1)or 446,7)local ev=dq.prog and es and tostring(es.line)..tostring(es.stage)..tostring(es.diff)..tostring(es.name)if ev~=dq.paceKey then
dq.paceKey=ev dq.paceAt=os.clock()dq.paceFrom=es and es.have or 0 end local ew=es and es.have-dq.paceFrom or 0 eh.Text=not ev and''or ew>0 and'Encore environ '
..ap((os.clock()-dq.paceAt)/ew*(es.need-es.have))..' \u{e0} ce rythme'or'Je mesure le rythme\u{2026}'local ex=(er.Missions or{}).Finished or{}for ey,ez in ei do
local eA=0 for eB,eC in ez.dots do local eD=ex[ez.w.lineId..'_'..eB]~=nil if eD then eA+=1 end l.bind(eC,'BackgroundColor3',eD and o or'34425A')end local eB=dJ(
ez.w.zone)ez.state.Text=eA==#ez.dots and'Termin\u{e9}'or eB and eA..' / '..#ez.dots or'Verrouill\u{e9}'l.bind(ez.state,'TextColor3',eA==#ez.dots and o or r)l.
bind(ez.name,'TextColor3',eB and q or r)end end end local d6=cH[9]a8(d6,'Modes de jeu',[[Raids et donjons. Classe-les, l'auto rejoint le premier disponible.]])
local d7=require(d.Shared.Packages.Events)local d8=require(ad.AutoGamemodesConfig)local d9=a6(d6,116,328)do local ea=t(d6,0,62,467,46,'141A2C')az(ea,'2B3858',
0.5)w(ea,16,5,330,22,"Tuer les mobs \u{e0} l'int\u{e9}rieur",q,15)w(ea,16,26,330,18,'Va de mob en mob et tape, dans les raids et donjons',r,11)local eb=x(ea,349
,8,104,'',function()dq.modes=not dq.modes end)function l.drawModes()l.flip(eb,'',dq.modes)end local ec=require(ad.Player.AutoAttackConfig)local ed,ee,ef,eg,eh=0
,0,0,nil,nil _(game:GetService('RunService').Heartbeat,function(ei)local ej=e:get('zone')local ek=b.Character and b.Character:FindFirstChild('HumanoidRootPart')
if not dq.modes or dM[ej]or not ek then eg=nil eh=ej return end local el,em=os.clock(),ek.Position if eh~=ej or not eg or(em-eg).Magnitude>40 then ef=el+0.5 end
eh=ej eg=em ed+=ei if ed<0.25 or el<ef then return end ed=0 local en=(ec.GetStat('Radius',e:get('AutoAttack.Radius')or 1)or 12)*0.85 local eo,ep for eq,er in ds
.GetAllEnemies()do if er._alive and not er._destroyed and er._root then local es=(er._root.Position-em).Magnitude if not ep or es<ep then eo,ep=er,es end end
end if not eo or ep>700 then dq.modeWhy=eo and'loin '..math.floor(ep)or'aucun mob'return end if ep>en then local eq=eo._root.Position local er=dq.ground(eq+
Vector3.new(0,0,4))if not er or math.abs(er.Y-eq.Y)>20 then dq.modeWhy=er and'hauteur '..math.floor(er.Y-eq.Y)or'sol pas charg\u{e9}'return end ek.CFrame=CFrame
.lookAt(er,Vector3.new(eq.X,er.Y,eq.Z))eg=er end dq.modeWhy='tape'ee=ee%2+1 pcall(dr.Fire,dr,'combat/m1',ee)end)end d9.AutomaticCanvasSize=Enum.AutomaticSize.Y
local ea={}local eb={['']=r,join=o,start='78FF9A'}local ec={['']='Ignor\u{e9}',join='Auto rejoindre',start='Auto lancer'}local function ed()return e:get(
'AutoGamemodes')or{}end local function ee()for ef,eg in ea do eg.card:Destroy()end table.clear(ea)local ef=e:get('Missions.Finished')or{}for eg,eh in d8:
GetOrdered(nil)do local ei=eh.ReferenceZone and not require(ad.ZoneProgression):IsUnlocked(eh.ReferenceZone,ef)local ej=t(d9,0,0,467,86,'141A2C')az(ej,'2B3858',
0.5)local ek=t(ej,12,12,62,62,'0E1322','ImageLabel')ek.Image=eh.Icon or''ek:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(0,10)local el=w(ej,84,10,40,
26,'',o,15)el.FontFace=l.bold w(ej,118,10,250,26,eh.Title,q,16)local em=a4(ej,300,10,155,26,'',r,12)local en=t(ej,118,44,230,6,'232E45')local eo=t(en,0,0,1,6,o)
local ep=x(ej,118,54,124,'',function()end)if not ei then l.select(ep,function()local eq={}for er,es in eh.Modes do table.insert(eq,{ec[es]or es,es})end return
eq end,function(eq)pcall(d7.Fire,d7,'autoGamemodes/setMode',eh.Id,eq)end)end ep.TextSize=12 local eq if eh.MaxProgress then eq=t(ej,250,54,102,30,'0E1322',
'TextBox')eq.PlaceholderText='Quitter \u{e0} '..tostring(eh.ProgressField)eq.FontFace=l.medium eq.TextXAlignment=Enum.TextXAlignment.Left eq.Text=''eq.
TextColor3=m(q)eq.PlaceholderColor3=m(r)eq.TextSize=12 eq.ClearTextOnFocus=false j('UIPadding',eq,{PaddingLeft=UDim.new(0,8)})eq.FocusLost:Connect(function()
pcall(d7.Fire,d7,'autoGamemodes/setLeave',eh.Id,tonumber(eq.Text)or 0)end)end local er=x(ej,398,48,30,'\u{25b2}',function()pcall(d7.Fire,d7,'autoGamemodes/move'
,eh.Id,-1)end)local es=x(ej,434,48,30,'\u{25bc}',function()pcall(d7.Fire,d7,'autoGamemodes/move',eh.Id,1)end)er.TextSize=12 es.TextSize=12 if ei then ej.
BackgroundTransparency=0.5 ek.ImageTransparency=0.6 em.Text='Verrouill\u{e9}'end ea[eh.Id]={cfg=eh,card=ej,icon=ek,rank=el,prog=em,fill=eo,track=en,modeBtn=ep,
leave=eq,locked=ei}end end ee()function l.drawGames(ef)l.drawModes()local eg=ed()local eh,ei=eg.Order,{}local ej=0 for ek,el in d8:GetOrdered(eh)do if ea[el.Id]
then ej+=1 ei[el.Id]=ej end end for ek,el in ea do el.card.LayoutOrder=ei[ek]or 99 el.rank.Text='#'..(ei[ek]or'-')if not el.locked then local em=(eg.Mode or{})[
el.cfg.Id]or''el.modeBtn.Text=ec[em]or em a5(el.modeBtn,em~='')el.modeBtn.TextColor3=m(eb[em]or q)local en=0 if el.cfg.Id=='Raid'then en=ef.Gamemodes.Raid.
BestWave or 0 elseif el.cfg.Id=='ChristmasRaid'then en=(ef.Gamemodes.ChristmasRaid or{}).BestWave or 0 else en=(ef.Gamemodes.Dungeon.Phases or{})[el.cfg.Title:
match('^(%a+)')]or 0 end local eo=el.cfg.MaxProgress or 50 el.prog.Text=(el.cfg.ProgressField or'Record')..'  '..en..' / '..eo el.fill.Size=n(math.clamp(230*en/
eo,2,230),6)if el.leave and not el.leave:IsFocused()then local ep=(eg.Leave or{})[el.cfg.Id]el.leave.Text=typeof(ep)=='number'and tostring(ep)or''end end end
end j('UIListLayout',d9,{Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder})j('UIPadding',d9,{PaddingBottom=UDim.new(0,8)})do local ef=cH[11]a8(ef,
'Automatisation','R\u{e9}clame et \u{e9}quipe tout seul. R\u{e9}glages du jeu, partag\u{e9}s avec son menu.')local eg=require(d.Shared.Packages.Events)local eh=
{}for ei,ej in{{'autoRankup','Mont\u{e9}e de rang','Rang up d\u{e8}s que le Power suffit'},{'autoDailyRewards','R\u{e9}compenses quotidiennes',
'R\u{e9}clame la r\u{e9}compense du jour'},{'autoPlaytimeRewards','R\u{e9}compenses de temps','R\u{e9}clame les paliers de temps de jeu'},{'autoAchievements',
'Succ\u{e8}s','R\u{e9}clame les succ\u{e8}s termin\u{e9}s'},{'autoBattlepass','Battlepass','R\u{e9}clame les paliers du battlepass'},{'autoClaimChests',
'Coffres','Ouvre les coffres pr\u{ea}ts'}}do local ek=t(ef,0,58+(ei-1)*52,478,46,'141A2C')az(ek,'2B3858',0.5)w(ek,16,5,320,22,ej[2],q,15)w(ek,16,26,330,18,ej[3]
,r,11)local el=x(ek,360,8,104,'',function()pcall(eg.Fire,eg,'settings/set',ej[1],e:get('Settings.'..ej[1])~=true)end)eh[ei]={key=ej[1],btn=el}end x(ef,0,384,234
,'\u{c9}quiper les meilleures \u{e9}p\u{e9}es',function()pcall(eg.Fire,eg,'swords/equipBest')end)x(ef,244,384,234,'Rang up maintenant',function()pcall(eg.Fire,
eg,'rankup/power')end)function l.drawAuto(ei)for ej,ek in eh do local el=(ei.Settings or{})[ek.key]==true l.flip(ek.btn,'',el)end end end do local ef=cH[12]a8(
ef,'Invocation','Invoque et auto-fuse tes champions par zone.')local eg=require(d.Shared.Packages.Events)local eh=require(ad.Player.ChampionsGachaConfig)local
ei=require(d.Client.UI.ChampionsManager)local ej=require(ad.Player.ChampionsConfig)local ek=ej.AUTO_FUSE_TARGET_LIMIT or 3 local el=require(ad.Zones).Directory
local em={}for en,eo in eh.Zones do local ep=el[en]table.insert(em,{key=en,name=ep and ep.DisplayName or en,order=ep and ep.Order or 50,cost=eo.Cost,champs=eo.
Champions})end table.sort(em,function(en,eo)return en.order==eo.order and en.key<eo.key or en.order<eo.order end)local en={zi=1,cards={},track={},auto=false,
clock=0}local function eo()local ep=em[en.zi]pcall(eg.Fire,eg,'champions/spin','single',ep.key)end local ep=x(ef,0,50,344,'',function()end)l.select(ep,function(
)local eq={}for er,es in em do eq[er]={es.name,er}end return eq end,function(eq)en.zi=eq en.auto=false end)x(ef,352,50,126,'Menu du jeu',function()local eq=em[
en.zi]local er=pcall(function()require(d.Client.UI.InterfaceManager):openUi(eq.key=='christmasvillage'and'ChampionsSummonChristmas'or'ChampionsSummon',nil,{Zone
=eq.key})end)if er then u.Visible=false end end)local eq=x(ef,0,86,234,'Invoquer \u{d7} 1',function()eo()end)l.primary(eq)local er=x(ef,244,86,234,'',function()
en.auto=not en.auto end)local es={Mythic=true,Secret=true}local function et(eu)local ev=e:get()local ew=ev.ChampionAutoActions or{}local ex for ey,ez in ev.
Equipped.Champions or{}do local eA=ez and ev.Inventory.Champions[ey]if eA then ex=math.min(ex or math.huge,ej.GetEffectiveMultiplier(ev,eA))end end local 
function ey(ez)if not ex then return true end local eA,eB=pcall(ej.GetEffectiveMultiplier,ev,{Id=ez,Level=1,Exp=0})return eA and eB>ex end for ez,eA in em do
for eB,eC in eA.champs do local eD=eC.Drop if eD then local eE=(es[eC.Rarity and eC.Rarity.Name]or ey(eD.Id))and'Lock'or'Fuse'if ew[eD.Id]~=eE then pcall(eg.
Fire,eg,'champions/setAutoAction',eD.Id,eE)end end end end local ez=eu and{key=eu}or em[en.zi]local eA={}for eB,eC in ev.Inventory.Champions or{}do if ej.
CanReceiveAutoFuse(eC,ez.key)then table.insert(eA,{guid=eB,mult=ej.GetEffectiveMultiplier(ev,eC)})end end table.sort(eA,function(eB,eC)return eB.mult>eC.mult
end)local eB={}for eC=1,ek do eB[eC]=eA[eC]and eA[eC].guid or false end pcall(eg.Fire,eg,'champions/setAutoFuseTargets',eB,ez.key)end dq.fuse=et local eu=x(ef,0
,120,234,'',function()en.autoEquip=not en.autoEquip if en.autoEquip then pcall(ei.EquipBest)end end)local ev=x(ef,244,120,234,'',function()en.autoFuse=not en.
autoFuse if en.autoFuse then pcall(et)end end)_(game:GetService('RunService').Heartbeat,function(ew)en.eqClock=(en.eqClock or 0)+ew if en.eqClock<3 then return
end en.eqClock=0 if en.autoEquip then pcall(ei.EquipBest)end if en.autoFuse then pcall(et)end end)_(game:GetService('RunService').Heartbeat,function(ew)if not(
en.auto and cD.Visible and ef.Visible)then return end en.clock+=ew if en.clock<0.4 then return end en.clock=0 local ex=em[en.zi]local ey=ex.cost and ex.cost.
Amount or 0 local ez=ex.cost and ex.cost.Type if ez and(e:get(ez)or 0)>=ey then eo()end end)local ew=x(ef,0,154,478,'',function()pcall(eg.Fire,eg,'settings/set'
,'showGachaDrops',e:get('Settings.showGachaDrops')==false)end)local ex=w(ef,0,190,478,20,'',cA,12)local ey=a6(ef,212,262)local ez={'','Fuse','Lock','Sell'}local
eA={Fuse=o,Lock='7FC4FF',Sell='F4C579'}local eB={Fuse='Fuse',Lock='Garder',Sell='Vendre'}local eC function l.drawSummon(eD)local eE=em[en.zi]ep.Text=eE.name
local eF=eE.cost and eE.cost.Amount or 0 local eG=eE.cost and eE.cost.Type local eH=eG and(eD[eG]or 0)or 0 local eI=eF>0 and math.floor(eH/eF)or 0 local eJ=os.
clock()local eK=en.track[eG]local eL if eK and eH>=eK.have then local eM=eJ-eK.t0 if eM>=5 then eL=(eH-eK.have)/eM*3600 end else en.track[eG]={have=eH,t0=eJ}end
local eM=en.auto and eF>0 and eH<eF l.flip(er,eM and'Auto  \u{b7}  attend la monnaie'or'Invocation auto',en.auto)local eN=(eD.Settings or{}).showGachaDrops==
false l.flip(ew,"Masquer l'animation d'invocation",eN)l.flip(eu,'\u{c9}quiper les meilleurs',en.autoEquip)l.flip(ev,'Fusion auto',en.autoFuse)local eO=eL and eF
>0 and eL/eF or nil ex.Text=ac(eH)..' '..tostring(eG)..'    \u{b7}    '..ac(eF)..' / invocation    \u{b7}    '..eI..' restantes'..(eO and('    \u{b7}    '..math
.floor(eO)..' / h')or'')if eC~=eE.key then eC=eE.key for eP,eQ in ey:GetChildren()do if eQ:IsA('GuiObject')then eQ:Destroy()end end en.cards={}local eP=0 for eQ
,eR in eE.champs do local eS=eR.Drop if eS then eP+=1 local eT='A5ABBE'local eU=eR.Rarity if eU and typeof(eU.CustomColorSequence)=='ColorSequence'then local eV
=eU.CustomColorSequence.Keypoints local eW=eV[math.ceil(#eV/2)].Value eT=string.format('%02X%02X%02X',eW.R*255,eW.G*255,eW.B*255)end local eV=t(ey,2+((eP-1)%3)*
156,2+((eP-1)//3)*132,148,124,'141A2C')az(eV,eT,0.2).Thickness=1.6 local eW=t(eV,50,22,48,48,eT,'ImageLabel')eW.BackgroundTransparency=0.82 eW.Image=eS.Icon or
''local eX=w(eV,4,5,140,14,string.upper(tostring(eU and eU.Name or'')),eT,10)eX.TextXAlignment=Enum.TextXAlignment.Center eX.FontFace=l.bold local eY=w(eV,4,72,
140,18,eS.Name or eS.Id,eT,12)eY.TextXAlignment=Enum.TextXAlignment.Center local eZ=x(eV,10,92,128,'',function()local eZ=(e:get('ChampionAutoActions')or{})[eS.
Id]or''local e_=table.find(ez,eZ)or 1 pcall(eg.Fire,eg,'champions/setAutoAction',eS.Id,ez[e_%#ez+1])end)eZ.TextSize=12 eZ.Size=n(128,25)en.cards[eP]={id=eS.Id,
btn=eZ}end end ey.CanvasSize=n(0,math.ceil(eP/3)*132)end local eP=eD.ChampionAutoActions or{}for eQ,eR in en.cards do local eS=eP[eR.id]or''eR.btn.Text=eS==''
and'Toucher : Fuse'or eB[eS]eR.btn.BackgroundColor3=m(eA[eS]or'232E45')eR.btn.BackgroundTransparency=eS==''and 0.4 or 0.84 eR.btn.TextColor3=m(eA[eS]or r)end
end end do local ef=cH[14]a8(ef,'Marchand',"Coche ce que SGHub ach\u{e8}te \u{e0} chaque stock, et ce qu'il boit pour toi.")local eg=require(ad.Player.
MerchantConfig)local eh=require(ad.Items).Directory local ei=require(d.Client.UI.InterfaceManager)local ej=game:GetService('HttpService')local ek='Pulse-'..b.
UserId..'.json'local el,em=pcall(function()return ej:JSONDecode(readfile(ek))end)if not el or type(em)~='table'then em={}end k.merch=type(em.merch)=='table'and
em.merch or k.merch or{}k.drink=type(em.drink)=='table'and em.drink or k.drink or{}dq.prog=em.prog==true dq.progEquip=em.equip==true dq.noSpend=em.noSpend==true
dq.summon=em.summon==true dq.started=em.started==true dq.modes=em.modes==true if type(em.farm)=='table'then for en,eo in{'on','quests','ach','bpq'}do dq[eo]=em.
farm[eo]==true end if type(em.farm.picked)=='table'then for en,eo in em.farm.picked do if type(en)=='string'and eo==true then dq.picked[en]=true end end end end
local en={on=em.on==true,use=em.use==true,status='',tried={},cells={},drinks={},nextUse=0}aa.merchant=en local function eo(ep,eq)return(eq.CurrencyIsItem and ep
.Inventory.Items[eq.Currency]or not eq.CurrencyIsItem and ep[eq.Currency])or 0 end local function ep(eq,er)local es=eg.GetRestockId(workspace:GetServerTimeNow()
)local et=eq.Merchant or{}local eu=et.Restock==es and(et.Bought or{})[er]or{}local ev={}for ew,ex in eg.GetStock(er,es)do if ex.Stock then ev[ex.Item]={slot=ew,
cost=ex.Cost,amount=ex.Amount,left=ex.Stock-(eu[ew]or eu[tostring(ew)]or 0)}end end return ev,es end local function eq(er,es)local et=os.clock()while os.clock()
-et<er do if es()then return true end task.wait(0.1)end return false end local function er(es)firesignal(es.Activated)end local es local function et()local eu=c
.Main local ev,ew=eu.Container.AmountSelector,eu.Confirmation if not ev.Visible and not ew.Visible then es=nil return false end es=es or os.clock()if os.clock()
-es>15 then if ew.Visible then er(ew.Popup.Buttons.Cancel.Button)end if ev.Visible then er(ev.Buttons.Close.Button)end es=nil end return true end local function 
eu(ev,ew,ex,ey)local ez=c.Main.Container local eA,eB=ez.Merchant,ez.AmountSelector if not eA.Visible then ei:openUi('Merchant')if not eq(4,function()return eA.
Visible end)then return false end task.wait(0.6)end er(eA.Tabs[ev].Button)local eC if not eq(3,function()eC=eA.Area.List:FindFirstChild(tostring(ex.slot))return
eA.Header.Title.Text==eg.Shops[ev].Title and eC and eC.Button.Group.Title.Text==eh[ew].DisplayName end)then return false end local eD=c.Main.Confirmation local
eE=eh[ew].DisplayName local function eF()local eG=ep(e:get(),ev)[ew]return eG and eG.left<ex.left end er(eC.Button)if not eq(3,function()return eB.Visible or eD
.Visible or eF()end)then return false end if eB.Visible then task.wait(0.3)er(eB.Quick.Max.Button)task.wait(0.3)local eG=eB.Title.Text==eE or eB.Title.Text==eE
..' x'..ex.amount if not en.on or not eG or eg.GetRestockId(workspace:GetServerTimeNow())~=ey then er(eB.Buttons.Close.Button)return false end er(eB.Buttons.
Confirm.Button)end if eg.Shops[ev].ConfirmPurchase and not eF()then if not eq(3,function()return eD.Visible end)then return false end task.wait(0.3)local eG=eD:
FindFirstChild('Description',true)if not en.on or not eG or not eG.Text:match('^Buy ')or not eG.Text:find(' '..eE..' for ',1,true)and not eG.Text:find(' '..eE..
' x'..ex.amount..' for ',1,true)then er(eD.Popup.Buttons.Cancel.Button)return false end er(eD.Popup.Buttons.Confirm.Button)end return eq(5,eF)end local function 
ev()local ew=c.Main.Container.Merchant local ex,ey,ez=ew.Visible,false,false for eA,eB in eg.ORDER do local eC=eg.IsUnlocked(eB,e:get('Missions.Finished')or{})
if not eC and next(k.merch[eB])then ez=true end for eD in eC and k.merch[eB]or{}do local eE=e:get()local eF,eG=ep(eE,eB)local eH=eF[eD]local eI=eB..eD..eG if en
.on and eH and eH.left>0 and not en.tried[eI]then if eo(eE,eg.Shops[eB])<eH.cost then ey=true else local eJ=eh[eD].DisplayName en.status='Achat : '..eJ local eK
,eL=pcall(eu,eB,eD,eH,eG)if eK and eL then local eM=ep(e:get(),eB)[eD]en.status='Achet\u{e9} : '..eJ..' \u{d7} '..(eH.left-(eM and eM.left or 0))*eH.amount l.
event(3,en.status)else en.tried[eI]=true en.status='Achat rat\u{e9} : '..eJ..', je r\u{e9}essaie au prochain stock'l.event(3,en.status)local eM=c.Main.Container
.AmountSelector if eM.Visible then er(eM.Buttons.Close.Button)end local eN=c.Main.Confirmation if eN.Visible then er(eN.Popup.Buttons.Cancel.Button)end end task
.wait(0.5)end end end end if not ex and ew.Visible then er(ew.Close)end if ey then en.status="Pas assez de monnaie, j'attends"elseif ez and en.status==''then en
.status='Black Market verrouill\u{e9} (mission \u{e0} finir)'end end local function ew(ex)local ey,ez=c.Main.Container.Inventory,c.Main.Container.AmountSelector
local eA=c.Popups.ItemPopup local eB=eh[ex].DisplayName local eC=e:get().Inventory.Items[ex]or 0 if not ey.Visible then ei:openUi('Inventory')if not eq(4,
function()return ey.Visible end)then return false end task.wait(0.6)end er(ey.Tabs.Scroll.Consumables.Button)local eD if not eq(3,function()eD=ey.List.Scroll:
FindFirstChild(ex)return eD~=nil end)then return false end task.wait(0.3)er(eD.Button)if not eq(3,function()if not eA.Visible then return false end for eE,eF in
eA:GetDescendants()do if eF:IsA('TextLabel')and eF.Name=='Title'and eF.Text==eB then return true end end return false end)then return false end er(eA.Action.
Button)local function eE()return(e:get().Inventory.Items[ex]or 0)<eC end if not eq(3,function()return ez.Visible or eE()end)then return false end if ez.Visible
then task.wait(0.3)if not en.use or ez.Title.Text~=eB or ez.Amount.Text~='1x'then er(ez.Buttons.Close.Button)return false end er(ez.Buttons.Confirm.Button)end
return eq(5,eE)end local function ex()if os.clock()<en.nextUse then return end local ey,ez={},{}for eA,eB in am do if(al:GetRemaining(eB._id)or 0)>3 or al:
IsWaiting(eB._id)then ez[eB.Stat]=true end if k.drink[eB._id]and(e:get().Inventory.Items[eB._id]or 0)>0 and(not ey[eB.Stat]or eB.Tier>ey[eB.Stat].Tier)then ey[
eB.Stat]=eB end end local eA=c.Main.Container.Inventory local eB=eA.Visible for eC,eD in ey do if en.use and not ez[eC]then local eE,eF=pcall(ew,eD._id)local eG
=eE and eF en.status=(eG and'Bue : 'or'Pas pu boire : ')..eD.DisplayName l.event(3,en.status)if not eG then en.nextUse=os.clock()+60 local eH,eI=c.Main.
Container.AmountSelector,c.Popups.ItemPopup if eH.Visible then er(eH.Buttons.Close.Button)end if eI.Visible then er(eI.Close.Button)end end task.wait(0.5)end
end if not eB and eA.Visible then er(eA.Close)end end local function ey(ez)if not firesignal then en.status="Ton ex\u{e9}cuteur n'a pas firesignal, impossible"
return end en[ez]=not en[ez]en.status=''en.nextUse=0 table.clear(en.tried)end local ez=x(ef,0,58,150,'',function()ey('on')end)local eA=x(ef,158,58,150,'',
function()ey('use')end)local function eB(eC)table.clear(k.drink)for eD,eE in en.pools do table.clear(k.merch[eD])for eF in eE do if eC and eh[eF].Stat==eC then
k.merch[eD][eF]=true k.drink[eF]=true end end end end x(ef,316,58,86,'Que Power',function()eB('Power')end)x(ef,410,58,68,'Aucune',function()eB()end)local eC=w(
ef,0,94,478,22,'',cA,12)en.pools={}local eD={}for eE,eF in eg.Shops do k.merch[eE]=k.merch[eE]or{}local eG={}local function eH(eI)for eJ,eK in eI do if type(eK)
=='table'then eH(eK)end for eL,eM in{eJ,eK}do if type(eM)=='string'and eM:match('^Potion')and eh[eM]and eh[eM].Stat then eG[eM]=true eD[eM]=true end end end end
eH(eF.Pools)en.pools[eE]=eG end local eE={}for eF in eD do table.insert(eE,eF)end table.sort(eE,function(eF,eG)local eH,eI=eh[eF].Stat=='Power',eh[eG].Stat==
'Power'if eH~=eI then return eH end return eF<eG end)local eF={}for eG,eH in eg.ORDER do eF[eH]=w(ef,160+(eG-1)*102,118,100,22,'',r,11)end w(ef,364,118,100,22,
'Boire',r,11)local eG=a6(ef,144,298)eG.CanvasSize=n(0,#eE*48)for eH,eI in eE do local eJ=t(eG,0,(eH-1)*48,468,42,'141A2C')az(eJ,'2B3858',0.5)w(eJ,12,3,144,20,eh
[eI].DisplayName,q,14)w(eJ,12,22,144,17,eh[eI].Short or'',r,11)for eK,eL in eg.ORDER do if en.pools[eL][eI]then local eM=x(eJ,160+(eK-1)*102,6,98,'',function()k
.merch[eL][eI]=not k.merch[eL][eI]or nil end)eM.TextSize=11 table.insert(en.cells,{b=eM,shop=eL,id=eI})end end local eK=x(eJ,364,6,98,'',function()k.drink[eI]=
not k.drink[eI]or nil end)eK.TextSize=11 table.insert(en.drinks,{b=eK,id=eI})end function l.drawMerchant(eH)l.flip(ez,'Achat auto',en.on)l.flip(eA,'Boire auto',
en.use)for eI,eJ in en.drinks do local eK=al:GetRemaining(eJ.id)or 0 eJ.b.Text=(k.drink[eJ.id]and'\u{2713} 'or'')..(eK>0 and ap(eK)or ac(eH.Inventory.Items[eJ.
id]or 0)..' en sac')a5(eJ.b,k.drink[eJ.id]==true)end local eI=math.ceil(eg.RESTOCK_INTERVAL-workspace:GetServerTimeNow()%eg.RESTOCK_INTERVAL)eC.Text=
'Nouveau stock dans '..ap(eI)..(en.status~=''and'   \u{b7}   '..en.status or'')local eJ={}for eK,eL in eg.ORDER do eJ[eL]=ep(eH,eL)local eM=eg.Shops[eL]eF[eL].
Text=ac(eo(eH,eM))..' '..(eM.CurrencyName=='Gold Bars'and'Gold'or'Diamants')end for eK,eL in en.cells do local eM=k.merch[eL.shop][eL.id]==true local eN=eJ[eL.
shop][eL.id]eL.b.Text=(eM and'\u{2713} 'or'')..(eN and(eN.left>0 and eN.left..' \u{e0} '..ac(eN.cost)or'\u{c9}puis\u{e9}')or'Pas en stock')a5(eL.b,eM)end end
local eH task.spawn(function()while s.Parent do local eI=ej:JSONEncode({ui={style=k.style,tint=k.tint,fade=k.fade,curve=k.curve,plain=k.plain,hud=k.hud,zoom=k.
zoom,orb=k.orb,chip=k.chip,cam=k.cam,hook=k.hook,hookFor=k.hookFor,eco=k.eco,profile=k.profile,rateBy=k.rateBy,key=k.key.Name},farm={on=dq.on==true,quests=dq.
quests==true,ach=dq.ach==true,bpq=dq.bpq==true,picked=dq.picked},modes=dq.modes==true,prog=dq.prog==true,equip=dq.progEquip==true,noSpend=dq.noSpend==true,
summon=dq.summon==true,started=dq.started==true,on=en.on,use=en.use,merch=k.merch,drink=k.drink})if eI~=eH then eH=eI pcall(writefile,ek,eI)end if(en.on or en.
use)and not et()then local eJ,eK=pcall(function()if en.on then ev()end if en.use then ex()end end)if not eJ then en.status='Erreur, je r\u{e9}essaie'l.event(3,
'Marchand : '..tostring(eK))end end task.wait(5)end end)end do local ef=game:GetService('HttpService')local eg=require(ad.Gamemodes.Dungeon)local eh={'facile',
'moyen','difficile'}local ei=request or http_request dq.alert=nil k.hookFor=type(k.hookFor)=='table'and k.hookFor or{stuck=true,rare=true,world=true}local ej={}
function dq.tell(ek,el)if k.hook and ei and(ek=='test'or k.hookFor[ek])and#ej<10 then table.insert(ej,(k.anon and''or'**'..b.Name..'** : ')..el)end end local ek
=''task.spawn(function()while s.Parent do local el=ej[1]if el and k.hook then table.remove(ej,1)local em,en=pcall(ei,{Url=k.hook,Method='POST',Headers={[
'Content-Type']='application/json'},Body=ef:JSONEncode({username='SGHub',content=el,allowed_mentions={parse={}}})})local eo=em and type(en)=='table'and en.
StatusCode or 0 ek=eo>=200 and eo<300 and'Dernier message envoy\u{e9} \u{e0} '..os.date('%H:%M')or'Discord a refus\u{e9} le message ('..tostring(eo)..
'), v\u{e9}rifie le lien'end task.wait(3)end end)local el=w(l.chip,14,92,204,16,'',r,11)l.chip.Size=n(232,114)local function em()local en=math.floor(workspace:
GetServerTimeNow())%3600 local eo,ep for eq,er in eg.PHASES do for es,et in er.START_TIMES do local eu=(et*60-en)%3600 if 3600-eu<eg.JOIN_TIME then return
'Donjon '..(eh[eq]or er.Name)..' ouvert'end if not eo or eu<eo then eo,ep=eu,eh[eq]or er.Name end end end return eo and string.format('Donjon %s dans %02d:%02d'
,ep,eo//60,eo%60)or''end local en={coins=0,power=0,since=os.clock()}local eo,ep,eq,er,es={},os.clock(),nil,0,nil local et=os.clock()local function eu(ev)local
ew={}for ex,ey in ev.GachaOwned or{}do for ez,eA in ey do if eA and dO[ex]then ew[ex..'/'..ez]=dO[ex].DisplayName..' : '..((dO[ex].Items[ez]or{}).Name or ez)end
end end return ew end local function ev(ew)local ex=0 for ey in ew or{}do ex+=1 end return ex end local function ew()local ex,ey=0,nil for ez,eA in dq.chain do
if dJ(eA.zone)then ex+=1 ey=(dM[eA.zone]or{}).DisplayName or eA.zone end end return ex,ey end local function ex(ey)local ez={'Power gagn\u{e9} : +'..ac(en.power
-es.power),'Coins gagn\u{e9}s : +'..ac(en.coins-es.coins),'Qu\u{ea}tes finies : '..math.max(0,ev(ey.Missions.Finished)-es.quests),'Rang : '..es.rank..
' \u{2192} '..ey.Rankup.Level}local eA={}for eB,eC in eu(ey)do if not es.items[eB]then table.insert(eA,eC)end end table.insert(ez,#eA>0 and'Nouveaux objets : '
..table.concat(eA,', ')or'Aucun nouvel objet de gacha')if es.alerts>0 then table.insert(ez,'Blocages vus : '..es.alerts)end local eB=s:FindFirstChild('Welcome')
if eB then eB:Destroy()end local eC=t(s,0,0,330,196,'0C1020')eC.Name='Welcome'eC.ZIndex=50 eC.AnchorPoint=Vector2.new(0.5,0)eC.Position=UDim2.new(0.5,0,0,70)az(
eC,o,0.4)local eD=os.clock()-es.at w(eC,16,10,260,24,string.format('Bilan AFK \u{b7} %d h %02d',eD//3600,eD//60%60),q,16).FontFace=l.bold local eE=w(eC,16,40,
298,146,table.concat(ez,'\n'),r,13)eE.TextWrapped=true eE.TextYAlignment=Enum.TextYAlignment.Top x(eC,290,8,30,'\u{d7}',function()eC:Destroy()end)end local 
function ey()local ez=os.clock()if es then local eA,eB=pcall(ex,e:get())if not eA then l.event(3,'Bilan AFK : '..tostring(eB))end es=nil end et=ez end _(h.
InputBegan,ey)_(h.InputChanged,function(ez)if ez.UserInputType==Enum.UserInputType.MouseMovement and ez.Delta.Magnitude>0 then ey()end end)local ez,eA local 
function eB(eC)if eC and not eA then eA={}ez=getfpscap and getfpscap()or 60 if setfpscap then setfpscap(15)end for eD,eE in workspace:GetDescendants()do if(eE:
IsA('ParticleEmitter')or eE:IsA('Trail')or eE:IsA('Beam'))and eE.Enabled then eE.Enabled=false table.insert(eA,eE)end end elseif not eC and eA then if setfpscap
then setfpscap(ez)end for eD,eE in eA do pcall(function()eE.Enabled=true end)end eA=nil end end dq.eco=eB _(h.WindowFocusReleased,function()if k.eco then eB(
true)end end)_(h.WindowFocused,function()eB(false)ey()end)local function eC()local eD,eE=e:get(),os.clock()local eF=tostring(eD.zone)local eG=dM[eF]~=nil local
eH=dq.on or dq.bpq or dq.prog local eI=eD.Stats.PowerGained or 0 if eo.coins then en.coins+=math.max(0,(eD.Coins or 0)-eo.coins)en.power+=math.max(0,eI-eo.
gained)end if not eH or not eG or eF~=eo.zone or eD.Stats.DamageDealt~=eo.damage then ep=eE end local eJ=b.Character and b.Character:FindFirstChild(
'HumanoidRootPart')er=eJ and 0 or er+1 local eK=dq.alert dq.alert=er>8 and'Corps perdu'or eE-ep>120 and'Bloqu\u{e9} : aucun d\u{e9}g\u{e2}t'or nil if dq.alert
and not eK then if es then es.alerts+=1 end eq=nil l.event(3,dq.alert)dq.say(dq.alert)dq.tell('stuck',dq.alert..' ('..((dM[eF]or{}).DisplayName or eF)..')')end
if dq.alert and eJ and eE-(eq or 0)>60 then eq=eE dq.pin=nil dq.spot=nil dq.target=nil pcall(dr.Fire,dr,'zones/teleport',eF)elseif er==45 and not eG and(eH or
dq.modes)then pcall(function()game:GetService('TeleportService'):TeleportToPlaceInstance(game.PlaceId,game.JobId,b)end)end local eL,eM,eN=eu(eD),ew()if eo.items
then for eO,eP in eL do if not eo.items[eO]then dq.tell('rare','nouvel objet, '..eP)end end if eM>eo.worlds then dq.tell('world',
'nouveau monde d\u{e9}bloqu\u{e9}, '..tostring(eN))end end eo={coins=eD.Coins or 0,gained=eI,zone=eF,damage=eD.Stats.DamageDealt,items=eL,worlds=eM}if not es
and eE-et>600 then es={at=et,power=en.power,coins=en.coins,quests=ev(eD.Missions.Finished),rank=eD.Rankup.Level,items=eL,alerts=0}end el.Text=dq.alert or dq.
gone or em()l.bind(el,'TextColor3',(dq.alert or dq.gone)and'FF7A90'or r)local eO=math.max(1,eE-en.since)en.coinsH=en.coins*3600/eO en.powerH=en.power*3600/eO
end task.spawn(function()local eD,eE=0,nil while s.Parent do local eF,eG=pcall(eC)if not eF and eG~=eE then eE=eG l.event(3,'Suivi : '..tostring(eG))end if eD%
10==0 or dq.fresh then dq.fresh=nil pcall(function()local eH=e:get()writefile('SGHub-live-'..b.UserId..'.json',ef:JSONEncode({id=tostring(b.UserId),name=b.Name,
at=os.time(),zone=(dM[eH.zone]or{}).DisplayName or tostring(eH.zone),rank=eH.Rankup.Level,power=eH.Power,powerH=en.powerH,coinsH=en.coinsH,alert=dq.alert,mode=
dq.prog and'Auto Progress'or(dq.on or dq.bpq)and'Combat'or'Farm \u{e9}teint'}))end)end eD+=1 task.wait(1)end eB(false)end)local eD=cH[16]a8(eD,'Comptes',
'Tous tes comptes ouverts avec SGHub sur ce PC.')local eE=a6(eD,100,344)local eF={}local function eG()local eH={}for eI,eJ in listfiles('')do if eJ:find(
'SGHub%-live%-%d+%.json$')then local eK,eL=pcall(function()return ef:JSONDecode(readfile(eJ))end)if eK and type(eL)=='table'and eL.name and os.time()-(eL.at or
0)<86400 then table.insert(eH,eL)end end end table.sort(eH,function(eI,eJ)return eI.name<eJ.name end)return eH end local eH={}function dq.siblings()local eI,eJ=
{},nil local eK=eG()for eL,eM in eK do if eM.id and os.time()-eM.at<=45 and(not eJ or eM.id<eJ)then eJ=eM.id end end for eL,eM in eK do if eM.id and eM.id~=
tostring(b.UserId)then local eN=os.time()-eM.at if eN<=45 then eH[eM.id]='open'elseif eH[eM.id]then if eH[eM.id]=='open'then eH[eM.id]='closed'l.event(3,
'Compte ferm\u{e9} : '..eM.name)if eJ==tostring(b.UserId)then dq.tell('stuck',(k.anon and'un autre compte'or eM.name)..' est ferm\u{e9} ou a plant\u{e9}')end
end if eN<1800 then table.insert(eI,k.anon and'Un compte'or eM.name)end end end end dq.gone=#eI>0 and table.concat(eI,', ')..' : ferm\u{e9}'or nil end for eI,eJ
in{{'combat','Tous : Combat'},{'prog','Tous : Auto Progress'},{'stop','Tout couper'}}do x(eD,(eI-1)*161,58,156,eJ[2],function()for eK,eL in eG()do if eL.id and
os.time()-eL.at<40 then dq.order(eL.id,eJ[1])end end for eK,eL in eF do eL.sent=os.clock()eL.from=os.time()eL.want=({combat='Combat',prog='Auto Progress',stop=
'Farm \u{e9}teint'})[eJ[1] ]end end).TextSize=12 end local function eI()local eJ=eG()for eK,eL in eJ do local eM=eF[eK]if not eM then local eN=t(eE,0,(eK-1)*130
,467,122,'141A2C')az(eN,'2B3858',0.5)eM={card=eN,name=w(eN,16,8,240,24,'',q,16),state=a4(eN,240,8,211,24,'',r,12),where=w(eN,16,32,435,20,'',r,12),power=w(eN,16
,56,220,22,'',o,14),coins=a4(eN,230,56,221,22,'',q,13)}eM.name.FontFace=l.bold eM.btns={}for eO,eP in{{'combat','Combat','Combat'},{'prog','Auto Progress',
'Auto Progress'},{'stop','Couper','Farm \u{e9}teint'}}do eM.btns[eO]=x(eN,16+(eO-1)*147,84,141,eP[2],function()if eM.id then eM.sent=os.clock()eM.want=eP[3]eM.
from=os.time()dq.order(eM.id,eP[1])end end)eM.btns[eO].TextSize=12 end eF[eK]=eM end local eN=os.time()-eL.at<40 eM.card.Visible=true eM.id=eN and eL.id or nil
for eO,eP in eM.btns do eP.Visible=eN and eL.id~=nil end eM.name.Text=k.anon and'Compte '..eK or'@'..eL.name eM.state.Text=not eN and'Ferm\u{e9}'or eM.sent and
os.clock()-eM.sent<15 and(eL.mode==eM.want and eL.at>=eM.from and'Fait  \u{b7}  '..eL.mode or os.clock()-eM.sent<8 and'Ordre envoy\u{e9}'or'Pas de r\u{e9}ponse'
)or eL.alert or eL.mode for eO,eP in{'Combat','Auto Progress','Farm \u{e9}teint'}do a5(eM.btns[eO],eN and eL.mode==eP)end l.bind(eM.state,'TextColor3',not eN
and r or eL.alert and'FF7A90'or'6CE5AF')eM.where.Text=eL.zone..'   \u{b7}   Rang '..eL.rank eM.power.Text=ac(eL.power)..' Power  \u{b7}  '..ac(eL.powerH or 0)..
' / h'eM.coins.Text=ac(eL.coinsH or 0)..' Coins / h'end for eK=#eJ+1,#eF do eF[eK].card.Visible=false end eE.CanvasSize=n(0,#eJ*130)end local eJ=cH[17]a8(eJ,
'Alertes','Messages Discord et mode \u{e9}conomie.')local eK=t(eJ,0,62,478,104,'141A2C')az(eK,'2B3858',0.5)w(eK,16,8,300,22,'Webhook Discord',q,15)local eL=w(eK
,16,78,446,18,'',r,11)local eM=t(eK,16,36,270,34,'0E1322','TextBox')eM.PlaceholderText='Colle ton lien ici'eM.Text=''eM.ClearTextOnFocus=true eM.TextSize=12 eM.
FontFace=l.medium eM.TextColor3=m(q)eM.PlaceholderColor3=m(r)eM.TextXAlignment=Enum.TextXAlignment.Left eM.ClipsDescendants=true j('UIPadding',eM,{PaddingLeft=
UDim.new(0,10)})eM.FocusLost:Connect(function()local eN=eM.Text:gsub('%s','')eM.Text=''if eN==''then return end if eN:match(
'^https://discord%.com/api/webhooks/%d+/[%w_%-]+$')or eN:match('^https://discordapp%.com/api/webhooks/%d+/[%w_%-]+$')then k.hook=eN ek=
'Lien enregistr\u{e9}. Appuie sur Tester.'else ek="Ce n'est pas un lien de webhook Discord"end end)x(eK,294,37,80,'Tester',function()if k.hook then ek=
'Envoi...'dq.tell('test','SGHub est bien reli\u{e9}.')else ek="Colle d'abord ton lien"end end)x(eK,382,37,80,'Retirer',function()k.hook=nil table.clear(ej)ek=
'Lien retir\u{e9}'end)local eN={}for eO,eP in{{'stuck','Blocage ou corps perdu','Pr\u{e9}vient si le compte ne fait plus de d\u{e9}g\u{e2}ts'},{'rare',
'Nouvel objet de gacha','Pr\u{e9}vient quand un objet manquant tombe'},{'world','Nouveau monde','Pr\u{e9}vient quand un monde se d\u{e9}bloque'},{'eco',
'Mode \u{e9}conomie','15 images/s et sans particules quand la fen\u{ea}tre est derri\u{e8}re'}}do local eQ=t(eJ,0,176+(eO-1)*56,478,50,'141A2C')az(eQ,'2B3858',
0.5)w(eQ,16,6,330,22,eP[2],q,15)w(eQ,16,27,340,18,eP[3],r,11)eN[eP[1] ]=x(eQ,360,10,104,'',function()if eP[1]=='eco'then k.eco=not k.eco if not k.eco then eB(
false)end else k.hookFor[eP[1] ]=not k.hookFor[eP[1] ]end end)end local eO=cH[18]a8(eO,'Thune',
"Ce qui te rapporte le plus de Coins, et ce qu'il reste \u{e0} r\u{e9}gler.")local eP=t(eO,0,62,478,74,'141A2C')az(eP,'2B3858',0.5)w(eP,16,10,200,18,
'Coins par heure',r,12)local eQ=w(eP,16,30,300,34,'',o,24)local eR=a4(eP,250,38,212,20,'',r,11)local eS={}for eT,eU in am do if eU.Stat=='Coins'then table.
insert(eS,eU)end end local eT={}for eU=1,4 do local eV=t(eO,0,146+(eU-1)*62,478,56,'141A2C')az(eV,'2B3858',0.5)eT[eU]={title=w(eV,16,7,320,22,'',q,14),info=w(eV
,16,29,330,20,'',r,11),ok=a4(eV,350,17,112,22,'',r,13),card=eV}end local eU=x(eT[4].card,360,13,104,'',function()local eU=not dq.coinPots dq.coinPots=eU for eV,
eW in eS do k.drink[eW._id]=eU or nil end if eU and aa.merchant then aa.merchant.use=true end end)local eV='SGHub-days-'..b.UserId..'.json'local eW={days={},
places={}}pcall(function()local eX=ef:JSONDecode(readfile(eV))if type(eX.days)=='table'and type(eX.places)=='table'then eW=eX end end)local eX={world=
'Monde (farm)',Raid='Raid de Frooze',ChristmasRaid='Raid de No\u{eb}l',['Dungeon:1']='Donjon facile',['Dungeon:2']='Donjon moyen',['Dungeon:3']=
'Donjon difficile'}local eY={}local eZ={at=os.clock(),from=(e:get('GachaStats')or{}).TotalSpins or 0}local e_={power=0,coins=0,at=os.clock()}local function e0(
e1)local e2=os.clock()local e3,e4,e5=e2-e_.at,en.power-e_.power,en.coins-e_.coins e_={power=en.power,coins=en.coins,at=e2}local e6=tostring(e1.zone)local e7=eX[
e6]and e6 or dM[e6]and(dq.on or dq.bpq or dq.prog)and'world'or nil if e7 then local e8=eW.places[e7]or{s=0,p=0,c=0}e8.s+=e3 e8.p+=e4 e8.c+=e5 if e8.s>7200 then
e8.s/=2 e8.p/=2 e8.c/=2 end eW.places[e7]=e8 end local e8=os.date('%Y-%m-%d')local e9=eW.days[e8]or{p=0,c=0}e9.p+=e4 e9.c+=e5 eW.days[e8]=e9 for fa in eW.days
do if fa<os.date('%Y-%m-%d',os.time()-6*86400)then eW.days[fa]=nil end end end local e1='SGHub-cmd-'..b.UserId..'.json'local function e2(e3)dq.on=e3=='combat'dq
.prog=e3=='prog'if e3=='stop'then dq.bpq=false end if dq.prog then dq.firstTime()end dq.spot=nil dq.target=nil dq.pin=nil dq.progGoal=dq.prog and dN()or nil dq.
fresh=true local e4=dM[e:get('zone')]if e3=='combat'and e4 and next(e4.Spawners or{})==nil then local e5 for e6,e7 in dq.chain do if dJ(e7.zone)then e5=e7.zone
end end if e5 then pcall(dr.Fire,dr,'zones/teleport',e5)end end dq.say(e3=='stop'and'Farm coup\u{e9}'or e3=='prog'and'Auto Progress allum\u{e9}'or
'Combat allum\u{e9}')end local function e3()if not isfile(e1)then return end local e4,e5=pcall(function()return ef:JSONDecode(readfile(e1))end)pcall(delfile,e1)
if e4 and type(e5)=='table'and os.time()-(tonumber(e5.at)or 0)<60 and(e5.mode=='combat'or e5.mode=='prog'or e5.mode=='stop')then e2(e5.mode)end end function dq.
order(e4,e5)if tostring(e4)==tostring(b.UserId)then e2(e5)else pcall(writefile,'SGHub-cmd-'..e4..'.json',ef:JSONEncode({mode=e5,at=os.time()}))end end task.
spawn(function()local e4=0 while s.Parent do task.wait(1)e4+=1 local e5,e6=pcall(function()e0(e:get())e3()end)if not e5 and e4%60==1 then l.event(3,'Mesures : '
..tostring(e6))end if e4%10==5 then pcall(dq.siblings)end if e4%30==0 then pcall(function()writefile(eV,ef:JSONEncode(eW))end)end end end)local e4=cH[19]a8(e4,
'Profils','Un clic r\u{e8}gle tout. En dessous, ce qui te rapporte le plus.')local function e5(e6,e7)for e8,e9 in am do if e9.Stat==e6 then k.drink[e9._id]=e7
or nil end end end local e6={{'power','Power','Farm et potions Power',function()e5('Power',true)e5('Coins',false)k.eco=false eB(false)end},{'coins','Thune',
'Meilleur monde, potions Coins',function()e5('Coins',true)e5('Power',false)k.eco=false eB(false)dq.prog=false dq.on=true dq.bpq=false table.clear(dq.picked)
local e6 for e7,e8 in dq.chain do if dJ(e8.zone)then e6=e8.zone end end local e7=e:get('zone')if e6 and e7~=e6 and dM[e7]then dq.pin=nil pcall(dr.Fire,dr,
'zones/teleport',e6)end end},{'night','AFK nuit','Power, raids, \u{e9}conomie',function()e5('Power',true)e5('Coins',false)dq.modes=true k.eco=true end}}local e7
={}for e8,e9 in e6 do local fa=x(e4,(e8-1)*161,62,156,'',function()e9[4]()if not dq.prog then dq.on=true end if aa.merchant then aa.merchant.use=true end k.
profile=e9[1]dq.say('Profil '..e9[2])end)fa.Size=n(156,56)w(fa,14,8,130,22,e9[2],q,15).FontFace=l.bold w(fa,14,30,138,18,e9[3],r,10)e7[e9[1] ]=fa end w(e4,0,132
,260,26,'Gain par heure, mesur\u{e9} sur ce compte',q,14)local e8=x(e4,350,130,128,'',function()end)l.select(e8,function()return{{'Power','p'},{'Coins','c'}}end
,function(e9)k.rateBy=e9 end)local e9={}for fa=1,6 do local fb=t(e4,0,166+(fa-1)*39,478,35,'141A2C')az(fb,'2B3858',0.5)e9[fa]={card=fb,name=w(fb,14,6,230,23,'',
q,13),rate=a4(fb,236,6,228,23,'',o,13)}end local function fa()local fb,fc=k.rateBy or'p',{}for fd,fe in eW.places do if eX[fd]and fe.s>=60 then table.insert(fc,
{id=fd,rate=fe[fb]*3600/fe.s,s=fe.s})end end table.sort(fc,function(fd,fe)return fd.rate>fe.rate end)return fc end local fb=w(e4,0,408,290,30,'',r,11)fb.
TextWrapped=true local fc=false x(e4,300,408,178,'Appliquer cet ordre',function()if fc then return end fc=true task.spawn(function()for fd=1,20 do local fe,ff={
},{}for fg,fh in fa()do ff[fh.id]=fg end local fg={}for fh,fi in require(ad.AutoGamemodesConfig):GetOrdered((e:get('AutoGamemodes')or{}).Order)do table.insert(
fg,fi.Id)end local fh for fi=2,#fg do if ff[fg[fi] ]and(not ff[fg[fi-1] ]or ff[fg[fi] ]<ff[fg[fi-1] ])then fh=fg[fi]break end end if not fh or not s.Parent then
break end pcall(dr.Fire,dr,'autoGamemodes/move',fh,-1)task.wait(0.7)end fc=false end)end)local fd=cH[20]a8(fd,'Objectifs',
'Combien de temps il reste, \u{e0} ta vitesse actuelle.')local fe={}for ff=1,2 do local fg=t(fd,0,62+(ff-1)*56,478,50,'141A2C')az(fg,'2B3858',0.5)fe[ff]={title=
w(fg,14,5,300,22,'',q,14),info=w(fg,14,26,300,18,'',r,11),eta=a4(fg,300,13,164,24,'',o,15)}end w(fd,0,178,478,22,'Objets de gacha manquants',q,14)local ff=a6(fd
,204,118)local fg={}local fh=t(fd,0,332,478,112,'141A2C')az(fh,'2B3858',0.5)w(fh,14,6,300,20,'Power gagn\u{e9}, 7 derniers jours',r,11)local fi={}for fj=1,7 do
local fk=14+(fj-1)*65 fi[fj]={bar=t(fh,fk+10,80,40,2,o),value=w(fh,fk,24,60,14,'',r,9),day=w(fh,fk,92,60,14,'',r,10)}fi[fj].value.TextXAlignment=Enum.
TextXAlignment.Center fi[fj].day.TextXAlignment=Enum.TextXAlignment.Center l.bind(fi[fj].bar,'BackgroundColor3',o)end local function fj(fk)if fk~=fk or fk>=
8640000 then return'tr\u{e8}s long'end if fk>=86400 then return string.format('%d j %d h',fk//86400,fk//3600%24)end if fk>=3600 then return string.format(
'%d h %02d',fk//3600,fk//60%60)end return math.max(1,math.ceil(fk/60))..' min'end local function fk(fl,fm)local fn,fo,fp=0,0,nil for fq,fr in fl.Items do local
fs=fr.WeightOverride or(fr.Rarity or{}).Weight or 0 fn+=fs if fq==fm then fo=fs fp=(fr.Rarity or{})._id end end if fo<=0 or fn<=0 then return nil end local fq,
fr=fo/fn,nil for fs,ft in fl.Pity or{}do if ft.GuaranteedRarity==fp then fr=ft.Threshold end end return fr and(1-(1-fq)^fr)/fq or 1/fq,fr,fp end function dq.
ease(fl)local fm,fn,fo=dO[fl],(e:get('GachaOwned')or{})[fl]or{},math.huge for fp in fm.Items do if not fn[fp]then fo=math.min(fo,(fk(fm,fp))or math.huge)end end
return fo end local function fl(fm)local fn,fo=fe[1],fm.Rankup.Level if fo>=g.MAX_LEVEL then fn.title.Text='Rang maximum atteint'fn.info.Text=''fn.eta.Text=''
else local fp=g.GetRankupCost(fo)fn.title.Text='Rang '..(fo+1)fn.info.Text=type(fp)=='number'and ac(math.min(fm.Power,fp))..' / '..ac(fp)..' Power'or''fn.eta.
Text=type(fp)~='number'and''or fm.Power>=fp and'Pr\u{ea}t'or(en.powerH or 0)>0 and fj((fp-fm.Power)/en.powerH*3600)or'Mesure...'end local fp,fq=fe[2],dN()if not
fq or not fq.need then fp.title.Text='Toutes les missions sont finies'fp.info.Text=''fp.eta.Text=''else local fr=tostring(fq.line)..tostring(fq.stage)..
tostring(fq.zone)if eY.key~=fr or fq.have<eY.from then eY={key=fr,from=fq.have,at=os.clock()}end local fs=(fq.have-eY.from)/math.max(1,os.clock()-eY.at)fp.title
.Text=tostring(fq.name or'Mission')fp.info.Text=((dM[fq.zone]or{}).DisplayName or fq.zone)..'   \u{b7}   '..ac(fq.have)..' / '..ac(fq.need)..(fq.of and
'   \u{b7}   mission '..fq.stage..' sur '..fq.of or'')fp.eta.Text=fs>0 and fj((fq.need-fq.have)/fs)or'Mesure...'end local fr=(fm.GachaStats or{}).TotalSpins or
0 local fs=(fr-eZ.from)*3600/math.max(1,os.clock()-eZ.at)local ft={}for fu,fv in dO do if dJ(fv.RequireZone)then for fw,fx in fv.Items do if not((fm.GachaOwned
or{})[fu]or{})[fw]then local fy,fz,fA=fk(fv,fw)if fy then table.insert(ft,{name=fx.Name or fw,from=fv.DisplayName,n=fy,cap=fz,rarity=fA,left=(fm.Inventory.Items
[fv.Cost.SubType]or 0)//fv.Cost.Amount})end end end end end table.sort(ft,function(fu,fv)return fu.n<fv.n end)for fu,fv in ft do local fw=fg[fu]if not fw then
local fx=t(ff,0,(fu-1)*42,467,38,'141A2C')fw={card=fx,name=w(fx,14,2,260,19,'',q,12),info=w(fx,14,19,300,16,'',r,10),eta=a4(fx,300,8,153,22,'',o,13)}fg[fu]=fw
end fw.card.Visible=true fw.name.Text=fv.name..'   \u{b7}   '..fv.from..'   \u{b7}   '..tostring(fv.rarity)fw.info.Text='environ '..ac(math.ceil(fv.n))..
' tirages'..(fv.cap and', garanti \u{e0} '..ac(fv.cap)or'')..'   \u{b7}   de quoi en faire '..ac(fv.left)fw.eta.Text=fs>30 and'~ '..fj(fv.n/fs*3600)or
'auto \u{e9}teint'end for fu=#ft+1,#fg do fg[fu].card.Visible=false end ff.CanvasSize=n(0,#ft*42)local fu=0 for fv=1,7 do fu=math.max(fu,(eW.days[os.date(
'%Y-%m-%d',os.time()-(7-fv)*86400)]or{}).p or 0)end for fv,fw in fi do local fx=os.time()-(7-fv)*86400 local fy=(eW.days[os.date('%Y-%m-%d',fx)]or{}).p or 0
local fz=fu>0 and math.max(2,46*fy/fu)or 2 fw.bar.Size=n(40,fz)fw.bar.Position=n(14+(fv-1)*65+10,88-fz)fw.value.Text=fy>0 and ac(fy)or''fw.day.Text=os.date(
'%d/%m',fx)end end local fm=false local fn fn=x(eJ,0,404,478,'Mettre \u{e0} jour SGHub',function()if fm then return end fm=true fn.Text=
'T\u{e9}l\u{e9}chargement...'task.spawn(function()local fo,fp=pcall(function()if cJ and isfile('Pulse.luau')then return readfile('Pulse.luau')end return game:
HttpGet([[https://raw.githubusercontent.com/SpeedyGodsHub/SGHub/main/SGHub.luau]])end)local fq=fo and type(fp)=='string'and#fp>50000 and loadstring(fp,'SGHub')
if not fq then fm=false fn.Text='\u{c9}chec, r\u{e9}essaie plus tard'return end fn.Text='Mise \u{e0} jour...'task.wait(6)fq()end)end)function l.drawMore(fo)if
a3==20 then fl(fo)return end for fp,fq in e7 do a5(fq,k.profile==fp)end e8.Text=k.rateBy=='c'and'Coins'or'Power'local fp=fa()for fq,fr in e9 do local fs=fp[fq]
fr.card.Visible=fs~=nil if fs then fr.name.Text=fq..'.  '..eX[fs.id]fr.rate.Text=ac(fs.rate)..' / h   \u{b7}   '..fj(fs.s)end end fb.Text=fc and
"Je change l'ordre..."or#fp==0 and'Mesure en cours, il faut 1 min par endroit.'or"Change l'ordre des raids et donjons dans Modes de jeu."end function l.
drawExtra(fo)if a3==16 then eI()elseif a3==17 then eL.Text=ek~=''and ek or k.hook and'Lien enregistr\u{e9}'or"Aucun lien : rien n'est envoy\u{e9}"for fp,fq in
eN do l.flip(fq,'',fp=='eco'and k.eco==true or fp~='eco'and k.hookFor[fp]==true)end else local fp=os.clock()-en.since eQ.Text=fp<30 and'Mesure...'or ac(en.
coinsH or 0)eR.Text='mesur\u{e9} sur '..fp//60 ..' min'local function fq(fr,fs,ft,fu)eT[fr].title.Text=fs eT[fr].info.Text=ft eT[fr].ok.Text=fu and'OK'or
'\u{c0} faire'l.bind(eT[fr].ok,'TextColor3',fu and'6CE5AF'or'FFC46B')end local fr for fs,ft in dq.chain do if dJ(ft.zone)then fr=ft.zone end end fq(1,
'Meilleur monde : '..((dM[fr]or{}).DisplayName or tostring(fr)),'Le dernier monde d\u{e9}bloqu\u{e9}, dans Farm > Combat',fo.zone==fr)local fs=((fo.LevelUp or{}
).Points or{})local ft=0 for fu,fv in fs do ft+=fv end fq(2,'Points dans Coins : '..(fs.Coins or 0)..' / '..ft,
'\u{c0} faire dans le jeu, menu Stats. Regarde le prix de Reset avant.',ft>0 and(fs.Coins or 0)>=ft*0.9)local fu=fo.Artifacts or{}fq(3,'Artefact Coins',
'\u{c0} \u{e9}quiper dans le jeu, menu Artifacts',((fu.Equipped or{}).CoinsArtifact)==true)local fv,fw=0,false for fx,fy in eS do fv+=fo.Inventory.Items[fy._id]
or 0 fw=fw or k.drink[fy._id]==true end dq.coinPots=fw fq(4,'Boire les potions Coins','Tu en as '..fv,fw)eT[4].ok.Text=''l.flip(eU,'',fw)end end end if cJ then
local ef=cH[13]a8(ef,'Archive','Toutes les donn\u{e9}es du jeu \u{2014} visible seulement par toi.')local eg=a6(ef,96,348)j('UIListLayout',eg,{Padding=UDim.new(
0,4),SortOrder=Enum.SortOrder.LayoutOrder})eg.AutomaticCanvasSize=Enum.AutomaticSize.Y local eh=0 local function ei()for ej,ek in eg:GetChildren()do if ek:IsA(
'GuiObject')then ek:Destroy()end end eh=0 end local function ej(ek)eh+=1 local el=w(eg,0,0,478,28,ek,o,15)el.LayoutOrder=eh el.FontFace=l.serif el.Size=n(478,28
)end local function ek(el,em,en)eh+=1 local eo=t(eg,0,0,478,24,'141A2C')eo.LayoutOrder=eh eo.Size=n(478,24)w(eo,10,0,300,24,el,q,12)if em then a4(eo,250,0,218,
24,em,en or cA,12)end return eo end local el for em,en in d:GetDescendants()do if en:IsA('ModuleScript')and en.Name=='StringUtils'then local eo,ep=pcall(require
,en)if eo then el=ep break end end end local function em(en)if el then local eo,ep=pcall(function()return el:abbreviate(en)end)if eo then return ep end end
return ac(en)end local en={mode=1,room=nil}local eo={}for ep,eq in require(ad.Zones).Directory do for er,es in eq.Spawners or{}do if es.EnemyId then eo[
tostring(es.EnemyId)]=ep end end end local ep={{'Ennemis',function()local ep={}for eq,er in require(ad.Enemies).Directory do local es=eo[eq]or'autre'ep[es]=ep[
es]or{}table.insert(ep[es],{id=eq,e=er})end for eq,er in ep do ej('Ennemis \u{b7} '..eq)table.sort(er,function(es,et)return(es.e.MaxHealth or 0)<(et.e.MaxHealth
or 0)end)for es,et in er do ek((et.e.DisplayName or et.id)..'  \u{b7}  '..tostring(et.e.Difficulty or''),em(et.e.MaxHealth or 0)..' PV')end end end},{
'Champions',function()for ep,eq in require(ad.Player.ChampionsGachaConfig).Zones do ej('Champions \u{b7} '..ep)for er,es in eq.Champions or{}do local et=es.Drop
if et then ek((et.Name or et.Id)..'  \u{b7}  '..tostring(es.Rarity and es.Rarity.Name),'x'..tostring(et.Multiplier))end end end end},{'Raids & Donjons',function
()local ep=require(ad:FindFirstChild('Dungeon',true))local eq={{n='Frooze',m=require(ad:FindFirstChild('Raid',true)),kind='wave'},{n='No\u{eb}l',m=require(ad:
FindFirstChild('ChristmasRaid',true)),kind='wave'},{n='Easy',m=ep,phase=ep.PHASES[1],kind='room'},{n='Medium',m=ep,phase=ep.PHASES[2],kind='room'},{n='Hard',m=
ep,phase=ep.PHASES[3],kind='room'}}local function er()ei()local es=eq[en.mode]local et=es.kind=='wave'and es.m.WAVE_COUNT or es.m.ROOM_AMOUNT if not en.room or
en.room>et then en.room=et end eh+=1 local eu=t(eg,0,0,478,32,'0E1322')eu.LayoutOrder=eh eu.Size=n(478,32)eu.BackgroundTransparency=1 for ev,ew in eq do local
ex=x(eu,(ev-1)*96,0,92,ew.n,function()en.mode=ev en.room=nil er()end)ex.TextSize=12 a5(ex,ev==en.mode)end eh+=1 local ev=t(eg,0,0,478,34,'141A2C')ev.LayoutOrder
=eh ev.Size=n(478,34)w(ev,12,0,160,34,(es.kind=='wave'and'Vague'or'Room')..'  '..en.room..' / '..et,q,14)local function ew(ex)en.room=math.clamp(en.room+ex,1,et
)er()end x(ev,250,3,34,'\u{2212}',function()ew(-1)end)x(ev,288,3,46,'-10',function()ew(-10)end)x(ev,338,3,46,'+10',function()ew(10)end)x(ev,388,3,34,'+',
function()ew(1)end)x(ev,426,3,46,'Max',function()en.room=et er()end)ej((es.kind=='wave'and'Vague 'or'Room ')..en.room..'  \u{b7}  Mob et Boss par joueurs')for
ex=1,12 do eh+=1 local ey=t(eg,0,0,478,24,'141A2C')ey.LayoutOrder=eh ey.Size=n(478,24)w(ey,10,0,66,24,ex..' j',q,12)local ez,eA,eB=pcall(function()local ez=es.
kind=='wave'and es.m.GetWaveEnemyHealth(en.room)or es.m.GetRoomEnemyHealth(es.phase,en.room)local eA=es.m.GetPartyHealthMultiplier(ex)return ez*eA,ez*es.m.
GetBossHealthMultiplier(en.room)*eA end)if ez then w(ey,80,0,190,24,'Mob  '..em(eA),r,12)a4(ey,285,0,183,24,'Boss  '..em(eB),o,12)else a4(ey,80,0,388,24,
'\u{2014}',r,12)end end end er()end},{'Titres',function()ej('Titres')for ep,eq in(require(ad.Titles).Directory or{})do ek(type(eq)=='table'and(eq.DisplayName or
ep)or tostring(eq),tostring(ep),p)end end}}local eq={}for er,es in ep do eq[er]=x(ef,(er-1)*120,56,114,es[1],function()for et,eu in eq do a5(eu,et==er)end ei()
es[2]()eg.CanvasPosition=Vector2.zero end)eq[er].TextSize=12 end a5(eq[1],true)ep[1][2]()end local function ef(eg)if a3==8 then for eh,ei in di do ei.here.
Visible=eg.zone==ei.key if ei.g then local ej,ek=0,0 for el in ei.g.Items do ek+=1 if((eg.GachaOwned or{})[ei.id]or{})[el]then ej+=1 end end ei.owned.Text=ej..
' / '..ek ei.tile.Text=ei.g.DisplayName..'    \u{b7}    '..ej..' / '..ek..' obtenus    \u{203a}'local el=ei.g.Cost local em=eg.Inventory.Items[el.SubType]or 0
local en=require(ad.Items).Directory[el.SubType]ei.status.Text=ac(em)..' '..(en and en.DisplayName or el.SubType)..'   \u{b7}   '..el.Amount..' par tirage'else
ei.status.Text='Voir les syst\u{e8}mes de la zone'end end elseif a3>=19 then l.drawMore(eg)elseif a3>=16 then l.drawExtra(eg)elseif a3==7 then dq.draw(eg)elseif
a3==9 then l.drawGames(eg)elseif a3==11 then l.drawAuto(eg)elseif a3==12 then l.drawSummon(eg)elseif a3==14 then l.drawMerchant(eg)elseif a3==15 then l.
drawProg(eg)end end local eg={}local function eh()cP:ClearAllChildren()local ei=cM.Text:lower()local ej=0 local function ek(el,em)if ej>=7 or not el:lower():
find(ei,1,true)then return end x(cP,8,7+ej*34,344,el,function()cM.Text=''cP.Visible=false em()end)ej+=1 end if ei~=''then for el,em in cG do ek(em,function()bi(
el)end)end for el,em in di do ek(em.c.DisplayName..(em.g and'  \u{b7}  '..em.g.DisplayName or''),function()bi(8)dh.CanvasPosition=Vector2.new(0,(el-1)*141)end)
end ek('Apparence et th\u{e8}mes',function()bi(6)l.switch(true)end)ek('R\u{e9}glages  \u{b7}  Mode anonyme et raccourci',function()bi(6)end)end if ej==0 and ei
~=''then w(cP,12,4,330,35,'Aucun r\u{e9}sultat',r,14)ej=1 end cP.Size=n(360,13+ej*34)cP.Visible=ej>0 end cM:GetPropertyChangedSignal('Text'):Connect(eh)local ei
=-3 function l.tick(ej,ek)if not cD.Visible then return end cV.Text=k.anon and'Joueur priv\u{e9}'or'@'..b.Name cU.Image=k.anon and''or aM if ej-ei>=0.8 then ei=
ej local el=e:get()cX.Text=tostring(el.zone)cY.Text=string.format('%02d:%02d:%02d',ek//3600,ek//60%60,ek%60)cW.Text=bQ.Text..' Power'ef(el)end end local ej=l.
onPage l.onPage=function()ei=-3 cM.Text=''ej()cV.Text=k.anon and'Joueur priv\u{e9}'or'@'..b.Name cU.Image=k.anon and''or aM end local function ek(el)if el:IsA(
'TextButton')and not el:IsDescendantOf(da)and not el:IsDescendantOf(cE)and not el:IsDescendantOf(cP)then el.Activated:Connect(function()if el.Text~=''then c2(2,
el.Text:sub(1,40))end end)end end for el,em in s:GetDescendants()do ek(em)end _(s.DescendantAdded,ek)c2(3,'Interface charg\u{e9}e')end l.workspace()l.style()
local cA=false bi(1)local function cB()if b_.BackgroundColor3~=m(o)then l.primary(b_)end local cC=s.AbsoluteSize v.Scale=math.max(0.1,math.min(cC.X/(u.Size.X.
Offset+6),cC.Y/(u.Size.Y.Offset+6),k.zoom))local cD=u.Position local cE,cF=u.AbsoluteSize.X,u.AbsoluteSize.Y u.Position=n(math.clamp(cD.X.Offset,-cE,cC.X),math.
clamp(cD.Y.Offset,-cF,cC.Y))local cG=os.clock()local cH=e:get('Stats.DamageDealt')if cH and V and cH>V then local cI=cH-V if R==0 then T=cG end U=cG R+=1 Q+=cI
table.insert(P,{cG,cI})end V=cH ax(cG,cH)while P[1]and cG-P[1][1]>=1 do table.remove(P,1)end local cI=0 for cJ,cK in P do cI+=cK[2]end S=math.max(S,cI)bR.Text=
ac(cI)l.dpsNow=cI local cJ=e:get('Power')bQ.Text=cJ and ac(cJ)or'\u{2014}'local cK=e:get('Stats.PowerGained')if not cK or not N or cK<N then N=cK O=cG end local
cL=cG-O local cM=cK and N and cL>=5 and(cK-N)*3600/cL if cM and not cA then ba=true end cA=not not cM if cG-X>=0.5 then X=cG local cN=e:get('zone')local cO=l.
hourMode==3 or(l.hourMode==1 and(cN=='ChristmasRaid'or cN=='christmasvillage'))local cP=(cO and e:get('ChristmasPower')or cK)or 0 local cQ=l.barLast and cP-l.
barLast or 0 if l.barEv~=cO then cQ=0 table.clear(W)end l.barLast,l.barEv=cP,cO table.insert(W,math.max(0,cQ))if#W>36 then table.remove(W,1)end end do local cN,
cO=os.clock(),#W local cP,cQ,cR={},-math.huge,math.huge for cS=1,84 do local cT,cU=0,0 if cO>0 then local cV=math.floor(1+(cO-1)*(cS-1)/83+0.5)for cW=math.max(1
,cV-4),math.min(cO,cV+4)do cT+=W[cW]cU+=1 end end cP[cS]=cU>0 and cT/cU or 0 cQ=math.max(cQ,cP[cS])cR=math.min(cR,cP[cS])end local cS=cQ-cR<=math.abs(cQ)*0.01
local cT=cS and 0.25 or 0.06 local cU for cV,cW in bT do local cX=cS and 0.5 or(cP[cV]-cR)/(cQ-cR)local cY=0.5+0.3*math.sin(cV/10-cN*0.5)+0.1*math.sin(cV/5+cN*
0.7)local cZ=130-80*(cX*(1-cT)+cY*cT)cW.col.Position=n(211+(cV-1)*3,cZ)cW.col.Size=n(3,135-cZ)cW.col.Visible=not k.curve if cW.seg then local c_=211+(cV-1)*3
for c0,c1 in{cW.seg,cW.glow}do c1.Position=n(c_,(cZ+cU)/2)c1.Size=n(math.sqrt(9+(cZ-cU)^2)+1,c1.Size.Y.Offset)c1.Rotation=math.deg(math.atan2(cZ-cU,3))end end l
.hud.levels[cV]=(130-cZ)/80 cU=cZ end if k.hud~=false then for cV=1,42 do local cW,cX=0,0 for cY=math.max(1,2*cV-10),math.min(84,2*cV+10)do cW+=l.hud.levels[cY]
cX+=1 end l.hud.point(cV,cW/cX)end end local cV=16+4*math.sin(cN*3)l.barHalo.Size=n(cV,cV)l.barHalo.Position=n(461-cV/2,cU-cV/2)l.barDot.Position=n(458,cU-3.5)
end local cN=e:get('ChristmasPower')local cO=e:get('zone')local cP=cO=='ChristmasRaid'or cO=='christmasvillage'if cN and l.eventLast then l.eventTotal+=math.
max(0,cN-l.eventLast)end l.eventLast=cN if cP~=l.inEvent then l.inEvent=cP l.eventTotal=0 l.eventStart=cG end local cQ=l.hourMode==3 or(l.hourMode==1 and cP)
local cR=cQ and(cG-l.eventStart)or cL local cS=cQ and l.eventTotal or(cK and N and cK-N or 0)local cT=cM if cQ then cT=cN and cR>=5 and cS*3600/cR or nil end if
cG-(l.graphAt or 0)>=2 then local cU=l.graphHist or{}l.graphHist=cU local cV,cW=l.graphGain,l.graphAt if l.graphMode~=cQ or(cV and cS<cV)then table.clear(cU)cV=
nil end if cV and cG>cW then table.insert(cU,(cS-cV)*3600/(cG-cW))if#cU>87 then table.remove(cU,1)end end l.graphAt,l.graphGain,l.graphMode=cG,cS,cQ local cX,cY
=0,math.huge for cZ,c_ in cU do cX=math.max(cX,c_)cY=math.min(cY,c_)end l.graphLabel.Text=#cU>1 and('Haut '..ac(cX)..'  \u{b7}  Bas '..ac(cY)..' /h')or
'Courbe Power/h\u{2026}'end if l.graphHist and l.art.Visible then local cU,cV=l.graphHist,os.clock()local cW,cX,cY=#cU,-math.huge,math.huge for cZ,c_ in cU do
cX=math.max(cX,c_)cY=math.min(cY,c_)end local cZ=cW<2 or cX-cY<=math.abs(cX)*0.01 local c_=cZ and 0.35 or 0.12 local c0 for c1,c2 in l.graph do local c3,c4=c1-
87+cW,0.5 if not cZ and c3>=1 then local c5,c6=0,0 for c7=math.max(1,c3-3),math.min(cW,c3+3)do c5+=cU[c7]c6+=1 end c4=(c5/c6-cY)/(cX-cY)end local c5=0.5+0.3*
math.sin(c1/9+cV*0.4)+0.1*math.sin(c1/4-cV*0.6)local c6=104-78*(c4*(1-c_)+c5*c_)c2.col.Position=n((c1-1)*3,c6)c2.col.Size=n(3,117-c6)if c2.seg then local c7=(c1
-1)*3+1.5 for c8,c9 in{c2.seg,c2.glow}do c9.Position=n(c7-1.5,(c6+c0)/2)c9.Size=n(math.sqrt(9+(c6-c0)^2)+1,c9.Size.Y.Offset)c9.Rotation=math.deg(math.atan2(c6-
c0,3))end end c0=c6 end local c1=18+4*math.sin(cV*3)l.graphHalo.Size=n(c1,c1)l.graphHalo.Position=n(259-c1/2,c0-c1/2)l.graphDot.Position=n(255,c0-4)end l.
hourTitle.Text=cQ and'POWER NO\u{cb}L / HEURE'or'POWER / HEURE'l.hourModeButton.Text=({'Auto','Principal','No\u{eb}l'})[l.hourMode]l.pins[2].title.Text=cQ and
'No\u{eb}l / h'or'Power / h'l.miniRate.Text=l.pins[2].title.Text bN.Text=string.format('+%s en %02d:%02d:%02d',ac(cS),cR//3600,cR//60%60,cR%60)bS.Text=(l.dpsNow
or 0)>0 and'En combat'or'En attente de d\u{e9}g\u{e2}ts'l.peakRate=math.max(l.peakRate or 0,cT or 0)bO.Text=cT and(ac(cT)..' /h')or(cR<5 and('Mesure '..math.
ceil(5-cR)..' s')or'Indisponible')bV.Text=l.peakRate>0 and ac(l.peakRate)or'\u{2014}'bW.Text=ac(cS)bX.Text=cT and ac(cT)or'Mesure\u{2026}'bY.Text=
'Multiplicateur de rang  \u{d7}'..ac(g.GetPowerMultiplier(e:get('Rankup.Level')or 1))bZ.Text=cM and'Moyenne depuis le d\u{e9}but de la session'or
'Calcul du Power/h apr\u{e8}s 5 secondes'if cP then bZ.Text=cQ and('Power de No\u{eb}l  \u{b7}  '..ac(cN or 0))or
'Zone de No\u{eb}l \u{b7} Power principal hors \u{e9}v\u{e9}nement'end aR[1].Text=bQ.Text aR[2].Text=cT and ac(cT)or'Mesure\u{2026}'aR[3].Text=bR.Text for cU,cV
in l.pins do cV.value.Text=aR[cU].Text end l.chip.Visible=k.hud~=false local cU=l.hud cU.title.Text=cQ and'No\u{eb}l / h'or'Power / h'cU.rate.Text=aR[2].Text cU
.dps.Text=bR.Text cU.gain.Text='+'..ac(cS)..' gagn\u{e9}'cU.time.Text=string.format('%02d:%02d:%02d',cR//3600,cR//60%60,cR%60)if not u.Visible or aQ.Visible
then return end l.tick(cG,cL)if a3==6 then bG()end if a3==2 then cl(cG,cT,cQ)elseif a3==3 and ba then cv(cT)elseif(a3==4 or a3==5)and cG-aw>=2 then aw=cG local
cV,cW=ao()if a3==4 then cy(cV)else cx(cV,cW)end end end cB()local cC=0 _(game:GetService('RunService').Heartbeat,function(cD)cC+=cD if cC>=0.1 then cC=0 cB()end
end)return aa