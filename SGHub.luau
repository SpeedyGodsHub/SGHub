if not game:IsLoaded()then game.Loaded:Wait()end local a=game:GetService('Players')while not a.LocalPlayer do a:GetPropertyChangedSignal('LocalPlayer'):Wait()
end local b=a.LocalPlayer local c=b:WaitForChild('PlayerGui')local d=game:GetService('ReplicatedStorage')local e=require(d:WaitForChild('Client'):WaitForChild(
'General'):WaitForChild('ProfileManager'))local f=os.clock()+45 while true do local g,h=pcall(function()return e:get()end)if g and h and h.Power~=nil and h.
Stats and h.Inventory and h.Equipped then break end if os.clock()>f then error('SGHub : profil indisponible pour @'..b.Name)end task.wait(0.25)end local g=
require(d.Shared.Configs.Player.RankupConfig)local h=game:GetService('UserInputService')local i=getgenv()for j,k in{'DPS_CALC','DPS_CALCULATOR'}do local l=i[k]
if l and l.Unload then pcall(l.Unload,l)end end local function j(k,l,m)local n=Instance.new(k)for o,p in m do n[o]=p end n.Parent=l return n end local k=i.
PulseInterface or{anon=false,key=Enum.KeyCode.RightShift,zoom=1}i.PulseInterface=k local l={}l.options={{'Hina','EDB35C','DE3B57','12080D','1C0C14','170910'},{
'\u{c9}clipse','FFAB69','FF709F','100F17','1C1A27','2B2436'},{'Arctique','69E5FF','A18AFF','080F20','131D35','1D2D48'},{'Jade','55F3B1','9BDEFF','091516',
'102524','1A3335'},{'Sakura','FF96CA','C29DFF','180F1F','27172F','382342'},{'Lunaire','DBC4FF','8F97FF','110F20','1E1934','2C2548'},{'Graphite','F6F7FF',
'ABBCD6','101113','1C1E23','2A2D35'}}k.style=l.options[k.style]and k.style or 1 k.fade=k.fade or 0 l.bindings={}l.fresh=0 function l.palette()local m=l.options[
k.style]local n,o=Color3.fromHex(k.tint or m[2]),Color3.fromHex(m[3])local p,q,r=Color3.fromHex(m[4]),Color3.fromHex(m[5]),Color3.fromHex(m[6])local s={}local 
function t(u,v)for w in u:gmatch('%S+')do s[w]=v end end t('5DF1CD 78FBD2 61E3FF',n)t('BCA6FF 41BCFA B496FF',o)t('0C1020 080B17 19112E',p)local u=Color3.new(1,1
,1)t('070B16',q:Lerp(o,0.17))t('0E1322 10172B',p:Lerp(q,0.45))t('141A2C 101628 101326 181933 1C2938',q)t('174961',q:Lerp(u,0.09))t('SWITCH 34425A 232E45',q:
Lerp(u,0.15))t('7586AB',q:Lerp(u,0.4))t([[13192B 171E31 182338 1A2336 181F32 192236 171D33 121A2B 1A1F37 171F30]],q)t('212B40 29334B 344163 343052 33435C',r)t(
'1C273F 1F3147',q:Lerp(o,0.07))t('20414B 1A3442',q:Lerp(n,0.17))t('153D42',q:Lerp(n,0.09))t('352954',q:Lerp(o,0.13))t('46536E 354261 405076 496892 2B3858',q:
Lerp(u,0.3))t('304259 2C3850',q:Lerp(o,0.16))t('102A2A 0D1D30',Color3.fromHex('11121A'))t('A6B1C9',Color3.fromHex(k.style==1 and'AD9CA3'or'BAC0D1'))l.colors=s
end l.palette()local function m(n)return l.colors[n]or Color3.fromHex(n)end function l.bind(n,o,p)local q=l.bindings[n]if not q then q={}l.fresh+=1 if l.fresh>
1500 then l.fresh=0 for r in l.bindings do if not r:IsDescendantOf(l.gui)then l.bindings[r]=nil end end end end l.bindings[n]=q q[o]=p n[o]=m(p)return n end
function l.apply()l.palette()for n,o in pairs(l.bindings)do if n.Parent then for p,q in o do if p=='Gradient'then n.Color=ColorSequence.new(m(q[1]),m(q[2]))else
n[p]=m(q)end end end end end local n=UDim2.fromOffset l.bold=Font.new('rbxasset://fonts/families/Montserrat.json',Enum.FontWeight.SemiBold)l.medium=Font.new(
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
end for ab,ac in Z do ac:Disconnect()end s:Destroy()if i.DPS_CALCULATOR==aa then i.DPS_CALCULATOR=nil end end i.DPS_CALCULATOR=aa function l.quiet(ab)ab.
BackgroundTransparency=1 ab.Line.Enabled=false return ab end function l.chevron(ab,ac,ad)local ae=j('Frame',ab,{Name='Chevron',Position=n(ac,ad),Size=n(9,7),
BackgroundTransparency=1})for af,ag in{{0,1,4.5,5.5},{4.5,5.5,9,1}}do local ah=t(ae,0,0,math.sqrt(4.5^2+4.5^2)+0.6,1.5,r)ah.AnchorPoint=Vector2.new(0.5,0.5)ah.
Position=n(0,0)ah.Position=UDim2.fromOffset((ag[1]+ag[3])/2,(ag[2]+ag[4])/2)ah.Rotation=math.deg(math.atan2(ag[4]-ag[2],ag[3]-ag[1]))end return ae end function
l.primary(ab)l.bind(ab,'BackgroundColor3',o)l.bind(ab,'TextColor3','102A2A')end function l.flip(ab,ac,ad)ad=ad==true local ae=ab:FindFirstChild('Switch')if not
ae then ab.TextXAlignment=Enum.TextXAlignment.Left j('UIPadding',ab,{PaddingLeft=UDim.new(0,9)})ae=t(ab,0,0,32,18,'33435C')ae.Name='Switch'ae.AnchorPoint=
Vector2.new(1,0.5)ae.Position=UDim2.new(1,-7,0.5,0)ae:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(1,0)local af=j('UIGradient',ae,{Enabled=false})l.
bindings[af]={Gradient={o,p}}af.Color=ColorSequence.new(m(o),m(p))local ag=t(ae,2,2,14,14,r)ag.Name='Knob'ag:FindFirstChildOfClass('UICorner').CornerRadius=UDim
.new(1,0)if ac==''then l.quiet(ab)end end if ab.Text~=ac then ab.Text=ac end if ae:GetAttribute('On')==ad then return end ae:SetAttribute('On',ad)ae:
FindFirstChildOfClass('UIGradient').Enabled=ad l.bind(ae,'BackgroundColor3',ad and'FFFFFF'or'SWITCH')l.bind(ae.Knob,'BackgroundColor3',ad and'0D1D30'or r)game:
GetService('TweenService'):Create(ae.Knob,TweenInfo.new(0.15,Enum.EasingStyle.Quad),{Position=n(ad and 16 or 2,2)}):Play()end function l.closeSelect()if l.menu
then l.menu:Destroy()l.menu=nil end end function l.select(ab,ac,ad)ab.TextXAlignment=Enum.TextXAlignment.Left j('UIPadding',ab,{PaddingLeft=UDim.new(0,11)})
local ae=l.chevron(ab,0,0)ae.AnchorPoint=Vector2.new(1,0.5)ae.Position=UDim2.new(1,-11,0.5,0)ab.Activated:Connect(function()l.closeSelect()local af=j(
'TextButton',l.root,{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text='',AutoButtonColor=false,ZIndex=30})l.menu=af af.Activated:Connect(l.closeSelect)
local ag=l.root.AbsoluteSize.X/812 local ah=(ab.AbsolutePosition-l.root.AbsolutePosition)/ag local ai,aj=ab.AbsoluteSize.X/ag,ac()local ak=math.min(#aj*30+8,250
)local al=ah.Y+ab.AbsoluteSize.Y/ag+4 if al+ak>606 then al=math.max(8,ah.Y-ak-4)end local am=t(af,ah.X,al,ai,ak,'10172B')j('UIStroke',am,{Color=m(q),
Transparency=0.85})local an=j('ScrollingFrame',am,{Position=n(4,4),Size=n(ai-8,ak-8),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=2,
ScrollBarImageColor3=m(r),CanvasSize=n(0,#aj*30)})for ao,ap in aj do local aq=x(an,0,(ao-1)*30,ai-10,ap[1],function()l.closeSelect()ad(ap[2])end)l.quiet(aq)aq.
TextSize=12 aq.TextXAlignment=Enum.TextXAlignment.Left j('UIPadding',aq,{PaddingLeft=UDim.new(0,8)})if ap[1]==ab.Text then l.bind(aq,'TextColor3',o)end aq.
MouseEnter:Connect(function()aq.BackgroundTransparency=0.3 end)aq.MouseLeave:Connect(function()aq.BackgroundTransparency=1 end)end end)end function l.float(ab,
ac,ad,ae,af)local ag,ah,ai,aj local function ak(al,am)local an=s.AbsoluteSize ab.Position=n(math.clamp(al,8,math.max(8,an.X-ab.Size.X.Offset-8)),math.clamp(am,0
,math.max(0,an.Y-ab.Size.Y.Offset)))end local al=k[ac]or{ad,ae}ak(al[1],al[2])_(s:GetPropertyChangedSignal('AbsoluteSize'),function()local am=k[ac]or{ad,ae}ak(
am[1],am[2])end)ab.InputBegan:Connect(function(am)if am.UserInputType==Enum.UserInputType.MouseButton1 or am.UserInputType==Enum.UserInputType.Touch then ag,ah,
ai,aj=am,am.Position,ab.Position,false end end)_(h.InputChanged,function(am)if ag and(am==ag or ag.UserInputType==Enum.UserInputType.MouseButton1 and am.
UserInputType==Enum.UserInputType.MouseMovement)then local an=am.Position-ah if an.Magnitude>5 then aj=true end if aj then ak(ai.X.Offset+an.X,ai.Y.Offset+an.Y)
k[ac]={ab.Position.X.Offset,ab.Position.Y.Offset}end end end)_(h.InputEnded,function(am)if am~=ag then return end ag=nil if af and not aj then af()end end)end
local ab={'','K','M','B','T','Qa','Qi','Sx','Sp','Oc','No','Dc'}local function ac(ad)local ae=1 while ad>=1000 and ae<#ab do ad/=1000 ae+=1 end if ad>=1000 then
return string.format('%.2fe%d',ad/10^math.floor(math.log10(ad)),33+math.floor(math.log10(ad)))end return(ae==1 and tostring(math.floor(ad))or string.format(
'%.2f',ad)..ab[ae])end local ad=d.Shared.Configs local function ae()local af=e:get()local ag,ah={},{}local function ai(aj,ak,al,am,an)table.insert(ag,{group=aj,
name=ak,info=al,ratio=am,category=an or ak})end local function aj(ak,al)local am,an=pcall(al)if not am then table.insert(ah,ak..' '..tostring(an))ai(3,ak,
'Donn\u{e9}es indisponibles')end end local function ak(al,am)local an=table.clone(al[am]or{})al[am]=an return an end local function al(am,an,ao,ap,aq,ar)local
as=require(A[am])local function at(au)local av=1 local function aw(ax)if not aq or ax.id==aq then av+=(ax.mult and ax.mult.Power or 0)end end as(au,aw,aw)return
av end local au=table.clone(af)ap(au)local av=at(au)/at(af)if av>1.000001 then ai(1,an,ao,av,ar or am)end return av end local function am(an,ao)table.sort(ao)if
#ao==0 then ai(2,an,'Collection compl\u{e8}te')end for ap,aq in ao do ai(2,an,aq)end end for an,ao in A:GetChildren()do if ao:IsA('ModuleScript')then aj(ao.Name
,function()local function ap(aq)local ar=aq.mult and aq.mult.Power if ar and ar>0 then ai(3,ao.Name..'  \u{b7}  \u{d7}'..(ar<999 and string.format('%.2f',1+ar)
or ac(1+ar)),tostring(aq.sourceName or aq.id or ao.Name),nil,ao.Name)end end require(ao)(af,ap,ap)end)end end aj('Succ\u{e8}s',function()for an,ao in G do if
not(af.Achievements or{})[ao.id]then local ap=I.Directory[ao.id]local aq,ar=pcall(I.GetStatValue,I,ap,af)local as=aq and type(ar)=='number'and type(ap.Target)==
'number'and('  \u{b7}  '..ac(ar)..' / '..ac(ap.Target))or''local at=string.lower(ao.id..' '..(ap.Category or'')..' '..(ap.Statistic or''))local au=at:find(
'raid')and'Succ\u{e8}s de raid'or at:find('dungeon')and'Succ\u{e8}s de donjon'or'Autres succ\u{e8}s'al('Achievements',ao.title,'Succ\u{e8}s +'..ao.value..' %'..
as,function(av)ak(av,'Achievements')[ao.id]=os.time()end,nil,au)end end end)aj('Champions',function()local an=require(ad.Player.ChampionsConfig)local ao=af.
Inventory.Champions or{}local ap=af.Equipped.Champions or{}local aq,ar={},{}local as,at=nil,-1 for au,av in ao do aq[av.Id]=true if ap[au]then local aw=table.
clone(af)ak(ak(aw,'Equipped'),'Champions')[au]=nil local ax=E(B,aw)if ax>at then at,as=ax,au end if(av.Level or 1)<an.MAX_LEVEL then al('Champions',D[av.Id].
Name..' \u{2192} niv. '..an.MAX_LEVEL,'\u{c9}quip\u{e9} \u{b7} niveau '..(av.Level or 1),function(ay)ak(ak(ak(ay,'Inventory'),'Champions'),au).Level=an.
MAX_LEVEL end)end end end local function au(av,aw,ax)local ay=ak(ak(av,'Equipped'),'Champions')if as then ay[as]=nil end if not ax then ax='PulseAudit'ak(ak(av,
'Inventory'),'Champions')[ax]={Id=aw,Level=an.MAX_LEVEL,Exp=0}end ay[ax]=true end local av={}for aw,ax in ao do if not ap[aw]and not av[ax.Id..':'..tostring(ax.
Level)]then av[ax.Id..':'..tostring(ax.Level)]=true al('Champions','\u{c9}quiper '..D[ax.Id].Name,'D\u{e9}j\u{e0} poss\u{e9}d\u{e9} \u{b7} niv. '..(ax.Level or
1),function(ay)au(ay,ax.Id,aw)end)end end for aw,ax in D do if not aq[aw]then local ay=''for az,aA in require(ad.Champions).Zones do if aA[aw]then ay=az break
end end table.insert(ar,ax.Name..' \u{b7} '..ay)al('Champions',ax.Name..' \u{b7} niv. '..an.MAX_LEVEL,ay..' \u{b7} '..(as and'remplace le plus faible'or
'\u{e0} \u{e9}quiper'),function(az)au(az,aw)end)end end am('Persos hors inventaire',ar)end)local an={CurseGacha='Curse',ChristmasGacha='SantasCrew',LineageGacha
='Lineage',DoujutsuGacha='Doujutsu'}for ao,ap in require(ad.GachaConfig).Directory do aj(ao,function()local aq=(af.GachaOwned or{})[ao]or{}local ar={}for as,at
in ap.Items do if not aq[as]then table.insert(ar,at.Name..' \u{b7} '..tostring(ap.RequireZone or''))end if an[ao]then local au=(((af.GachaUpgrades or{})[ao]or{}
)[as]or{}).Level or 1 local av=ap.Progression and#ap.Progression.Requirements+1 or 1 local function aw(ax)al('Gacha',at.Name..' \u{b7} niv. '..ax,ap.DisplayName
..' \u{b7} '..(not aq[as]and'\u{e0} obtenir'or ax>au and'\u{e0} am\u{e9}liorer'or'\u{e0} \u{e9}quiper'),function(ay)ak(ay,'Equipped')[an[ao] ]=as ak(ak(ay,
'GachaOwned'),ao)[as]=true ak(ak(ay,'GachaUpgrades'),ao)[as]={Level=ax,Progress=0}end,'Gacha/'..ao)end if aq[as]and af.Equipped[an[ao] ]~=as then aw(au)end if
not aq[as]or au<av then aw(av)end elseif ao=='SwordGacha'and af.Swords then local au=0 for av,aw in af.Swords.List or{}do if aw.Id==as then au=math.max(au,aw.
Stars or 0)end end for av,aw in{'Right','Left'}do if aw=='Right'or af.Swords.Left then al('Swords',at.Name..' \u{b7} '..au..' \u{2605}','\u{c9}p\u{e9}e \u{b7} '
..(aw=='Right'and'droite'or'gauche'),function(ax)local ay=ak(ax,'Swords')ak(ay,'List').PulseAudit={Id=as,Stars=au}ay[aw]='PulseAudit'ak(ax,'Equipped')[aw==
'Right'and'Sword'or'SwordLeft']=as end)end end end end am('Gacha \u{b7} '..ap.DisplayName,ar)end)end aj('Progression',function()local ao=require(ad.Player.
UpgradesConfig).Upgrades.Power local ap=af.Upgrades.Power or 0 if ap<#ao.Costs then al('Upgrades','Power \u{b7} niv. '..(ap+1),'Donjon \u{b7} co\u{fb}t '..ac(ao
.Costs[ap+1]),function(aq)ak(aq,'Upgrades').Power=ap+1 end)end if af.Rankup.Level<g.MAX_LEVEL then al('Rankup','Rang '..(af.Rankup.Level+1),
'Apr\u{e8}s le prochain rebirth',function(aq)ak(aq,'Rankup').Level+=1 end)end for aq,ar in require(ad.ProgressionsConfig).List do local as=af.Progressions.
Levels[aq]or 0 if as<ar.MaxLevel then al('Progressions',ar.DisplayName,'Niv. '..as..' \u{2192} '..(as+1),function(at)ak(ak(at,'Progressions'),'Levels')[aq]=as+1
end)end end end)aj('Missions secr\u{e8}tes',function()for ao,ap in require(ad.Quests).Directory do if ap.SecretPowerPercent and not af.Missions.Finished[ao..
'_1']then al('SecretMissions','Secret \u{b7} '..ap.ZoneRestriction,'Mission +'..ap.SecretPowerPercent..' %',function(aq)ak(ak(aq,'Missions'),'Finished')[ao..
'_1']=os.time()end)end end end)aj('Niveau',function()local ao=require(ad.Player.LevelConfig)local ap=ao.GetAvailablePoints(af.LevelUp)if ap>0 or af.LevelUp.
Level<ao.MAX_LEVEL then al('Level','Point en Power',ap>0 and(ap..' points disponibles')or'Au prochain niveau',function(aq)local ar=ak(aq,'LevelUp')if ap==0 then
ar.Level+=1 end local as=ak(ar,'Points')as.Power=(as.Power or 0)+1 end)end end)aj('Amis',function()local ao=require(ad.FriendsBoostConfig)if(af.FriendsBoost or
0)<ao.MAX_FRIENDS then al('FriendsBoost','Un ami en ligne','M\u{ea}me serveur \u{b7} '..(af.FriendsBoost or 0)..'/'..ao.MAX_FRIENDS,function(ap)ap.FriendsBoost=
(af.FriendsBoost or 0)+1 end)end end)aj('Artefacts',function()local ao=require(ad.ArtifactsConfig)local ap=af.Artifacts.Owned.PowerArtifact or 0 if ap<ao.
MAX_LEVEL or not af.Artifacts.Equipped.PowerArtifact then local aq=math.min(ap+1,ao.MAX_LEVEL)al('Artifacts','Power Artifact \u{b7} niv. '..aq,
'Obtenir ou am\u{e9}liorer puis \u{e9}quiper',function(ar)local as=ak(ar,'Artifacts')ak(as,'Owned').PowerArtifact=aq ak(as,'Equipped').PowerArtifact=true end)
end end)for ao,ap in{{'Titles','Titles','Title','Titres'},{'AurasConfig','Auras','Aura','Auras'},{'AccessoriesConfig','Accessories','Accessory','Accessoires'}}
do aj(ap[4],function()local aq={}for ar,as in require(ad[ap[1] ]).Directory do local at=af[ap[2] ].Owned[ar]local au=as.DisplayName or ar if not at then table.
insert(aq,au)end al(ap[3],au,ap[4]..' \u{b7} '..(at and'poss\u{e9}d\u{e9}'or'\u{e0} obtenir'),function(av)local aw=ak(av,ap[2])ak(aw,'Owned')[ar]=ap[2]==
'Accessories'and{}or true if ap[2]=='Titles'then ak(av,'Equipped').Title=ar else aw[as.Zone=='christmasvillage'and ap[2]=='Accessories'and'ChristmasEquipped'or
'Equipped']=ar end end)end am(ap[4],aq)end)end aj('Index',function()local ao=require(ad.IndexConfig)for ap,aq in ao.Zones do local ar,as=ao.
GetZoneChampionsCompletion(af,ap)local at=aq.Boosts.Champions if ar<as and at and at.Stat=='Power'then al('Index','Index \u{b7} '..ap,ar..'/'..as..
' persos d\u{e9}couverts',function(au)local av=ak(ak(au,'Index'),'Champions')for aw in require(ad.Champions).Zones[ap]or{}do av[aw]=true end end)end end local
ap,aq=ao.GetAvatarsCompletion(af)if ap<aq then al('Collection','Collection avatars',ap..'/'..aq..' hors \u{e9}v\u{e9}nements',function(ar)local as=ak(ak(ar,
'Avatars'),'Owned')for at in ao.Zones do for au in require(ad.AvatarsConfig).GetZone(at)do as[au]=as[au]or{Level=1,Progress=0}end end end)end end)aj('Avatars',
function()local ao=require(ad.AvatarsConfig)local ap={}for aq,ar in require(ad.Enemies).Directory do local as,at=pcall(ao.Get,aq)local au=as and at and at.Zone
if as and au and ao.Multipliers[au]and ao.Multipliers[au][ar.Difficulty]then local av=af.Avatars.Owned[aq]local aw=ar.DisplayName or aq if not av then table.
insert(ap,aw..' \u{b7} '..au)end al('Avatar',aw..' \u{b7} niv. '..ao.MAX_LEVEL,'Avatar \u{b7} '..(av and'poss\u{e9}d\u{e9}'or'\u{e0} obtenir'),function(ax)local
ay=ak(ax,'Avatars')ak(ay,'Owned')[aq]={Level=ao.MAX_LEVEL,Progress=0}ay.Equipped=aq end)end end am('Avatars',ap)end)table.sort(ag,function(ao,ap)if(ao.ratio or
0)~=(ap.ratio or 0)then return(ao.ratio or 0)>(ap.ratio or 0)end return ao.name..ao.info<ap.name..ap.info end)return ag,ah end local af=require(ad.Gamemodes.
Raid)local ag=require(d.Shared.Multipliers)local ah=require(ad.Player.AutoAttackConfig)local ai=require(ad.Player.AbilitiesConfig)local aj=af.WAVE_COUNT local
ak=require(ad.Player.LevelConfig)local al=require(d.Client.UI.PotionsHud)local am={}local an={}for ao,ap in require(ad.Items).Directory do if ap.Stat and ap.
Duration and ap.Tier and ao:match('^Potion')then table.insert(am,ap)end if ap.Stat=='Damage'or ap.Stat=='Divine'then if ap.Duration and ap.Tier then table.
insert(an,ap)end end end table.sort(am,function(ao,ap)return ao._id<ap._id end)local function ao()local ap=table.clone(e:get())local aq,ar,as={},{},{}for at,au
in am do local av=au._id local aw=al:GetRemaining(av)or 0 if aw>0 then aq[av]=aw as[av]=al:IsWaiting(av)ar[av]=al:IsPaused(av)or as[av]or nil end end ap.Potions
={Active=aq,Paused=ar}return ap,as end local function ap(aq)local ar=math.ceil(aq)if ar>=3600 then return string.format('%02dh %02dm',ar//3600,ar//60%60)end
return string.format('%02dm %02ds',ar//60,ar%60)end table.sort(an,function(aq,ar)return aq._id<ar._id end)local function aq(ar,as)local at=table.clone(ar[as]or{
})ar[as]=at return at end local function ar(as,at,au)local av=table.clone(as)av.zone='Raid'local aw=at==4 local ax=at>=3 if at>=2 then local ay=aq(av,'LevelUp')
local az=ak.GetSpentPoints(ay)+ak.GetAvailablePoints(ay)if aw then ay.Level=ak.MAX_LEVEL az=ay.Level-1 end ay.Points={Damage=az}end if aw then aq(av,
'Gamepasses')['2xDamage']=true av.Gamepasses.AutoAttack=true aq(av,'AutoAttack').Interval=ah.MAX_INTERVAL_LEVEL aq(av,'Upgrades').Damage=#require(ad.Player.
UpgradesConfig).Upgrades.Damage.Costs local ay=aq(aq(av,'Progressions'),'Levels')for az,aA in require(ad.ProgressionsConfig).List do ay[az]=aA.MaxLevel end
local az=aq(av,'Guild')az.Level=#require(ad.GuildConfig).Levels aq(az,'Boosts').Attack=os.time()+3600 local aA=aq(av,'Achievements')for aB,aC in I.Directory do
for aD,aE in aC.Boosts or{}do if aE.Stat=='Damage'or aE.Stat=='Attack'then aA[aB]=os.time()end end end local aB=aq(aq(av,'Index'),'Champions')for aC in D do aB[
aC]=true end local aC=aq(aq(av,'Avatars'),'Owned')for aD in require(ad.IndexConfig).Zones do for aE in require(ad.AvatarsConfig).GetZone(aD)do aC[aE]={Level=1,
Progress=0}end end end if ax then local ay=aq(av,'Artifacts')local az=aq(ay,'Owned')if aw then az.DamageArtifact=require(ad.ArtifactsConfig).MAX_LEVEL end if(az
.DamageArtifact or 0)>0 then ay.Equipped={DamageArtifact=true}end local aA=aq(aq(av,'Titles'),'Owned')local aB=aq(av,'Equipped')local aC=0 for aD,aE in require(
ad.Titles).Directory do if aA[aD]or aw then for aF,aG in aE.Boosts or{}do if(aG.Stat=='Attack'or aG.Stat=='Damage')and aG.Amount>aC then aC=aG.Amount aA[aD]=
true aB.Title=aD end end end end local aD=aq(av,'Accessories')local aE=aq(aD,'Owned')local aF={}for aG,aH in require(ad.AccessoriesConfig).Directory do local aI
=aH.Zone=='christmasvillage'and'ChristmasEquipped'or'Equipped'local aJ=aH.Boosts.Damage or 0 if(aw or aE[aG])and aJ>(aF[aI]or 0)then aF[aI]=aJ aE[aG]=aE[aG]or{}
aD[aI]=aG end end local aG=aq(av,'Abilities')local aH=aq(aG,'Owned')local aI={}local aJ=aw and ai.MAX_SLOTS or math.max(ai.GetSlotCount(as),#as.Abilities.
Equipped)for aK,aL in ai.Abilities do if aw then aH[aK]={Level=ai.MAX_LEVEL,Kills=0}end if aH[aK]then local aM=ai.GetStats(aL,aH[aK].Level)table.insert(aI,{id=
aK,score=aM.Damage/aM.Cooldown})end end table.sort(aI,function(aK,aL)return aK.score>aL.score or(aK.score==aL.score and aK.id<aL.id)end)aG.Equipped={}for aK=1,
math.min(aJ,#aI)do aG.Equipped[aK]=aI[aK].id end end local ay=aq(av,'Potions')local az=aq(ay,'Active')local aA=aq(ay,'Paused')local aB,aC=nil,0 for aD,aE in an
do local aF=aE._id local aG=(az[aF]or 0)>0 or(as.Inventory.Items[aF]or 0)>0 if(aw or aG)and aE.Tier>aC then aC=aE.Tier aB=aF end if ax or au then az[aF]=nil aA[
aF]=nil end end if ax or au then local aD=au or aB if aD and aD~='none'then az[aD]=3600 end end return av end local function as(at,au,av)local aw=ar(at,au,av)
local ax={}local ay=ag:GetEntity(ax,aw)local az,aA=pcall(function()local az=ag:GetDamage(ay,1)local aA=ah.GetInterval(aw.AutoAttack.Interval)local aB=(au==4 or
aw.Settings.autoAttack)and az*ah.DAMAGE/aA or 0 local aC,aD=0,{}local aE={}for aF,aG in aw.Abilities.Equipped do local aH=ai.Abilities[aG]local aI=aw.Abilities.
Owned[aG]if aH and aI then local aJ=ai.GetStats(aH,aI.Level)local aK=ag:GetDamage(ay,aJ.Damage)*ay:GetCachedAttrs().AbilityDamage/100 aC+=aK/aJ.Cooldown local
aL=aH.HitMarkers and tonumber(aH.HitMarkers[1])or aH.Release or 0 table.insert(aE,{name=aH.DisplayName or aG,hit=aK,cd=aJ.Cooldown,delay=aL,level=aI.Level})
table.insert(aD,aH.DisplayName or aG)end end local aF={}for aG,aH in an do if(aw.Potions.Active[aH._id]or 0)>0 and not aw.Potions.Paused[aH._id]then table.
insert(aF,aH.Stat..' '..aH.Tier)end end return{casts=aE,interval=aA,hit=az,dps=aB+aC,auto=aB,ability=aC,skills=table.concat(aD,', '),points=aw.LevelUp.Points.
Damage or 0,pot=#aF>0 and table.concat(aF,' + ')or'Aucune',artifact=aw.Artifacts.Equipped.DamageArtifact and aw.Artifacts.Owned.DamageArtifact or 0,title=aw.
Equipped.Title or'\u{2014}',accessory=aw.Accessories.Equipped or'\u{2014}',upgrade=aw.Upgrades.Damage or 0}end)ag:ReleaseEntity(ax)if not az then error(aA)end
return aA end local at,au=1,1 local av,aw={},-10 local function ax(ay,az)if e:get('zone')~='Raid'or not az then table.clear(av)return end if av[1]and az<av[#av]
[2]then table.clear(av)end table.insert(av,{ay,az})while#av>1 and av[2][1]<=ay-10 do table.remove(av,1)end end local ay={}local function az(aA,aB,aC)return l.
bind(j('UIStroke',aA,{Color=m(aB),Transparency=aC or 0.6,ApplyStrokeMode=Enum.ApplyStrokeMode.Border}),'Color',aB)end local function aA(aB,aC,aD,aE)aB.
BackgroundColor3=m('FFFFFF')l.bindings[aB]=nil local aF=j('UIGradient',aB,{Color=ColorSequence.new(m(aC),m(aD)),Rotation=aE or 35})l.bindings[aF]={Gradient={aC,
aD}}return aF end local function aB(aC,aD,aE,aF,aG,aH,aI)local aJ=t(aC,0,0,math.sqrt((aF-aD)^2+(aG-aE)^2)+1,aI or 2,aH)aJ.AnchorPoint=Vector2.new(0.5,0.5)aJ.
Position=n((aD+aF)/2,(aE+aG)/2)aJ.Rotation=math.deg(math.atan2(aG-aE,aF-aD))return aJ end function l.landscape(aC)local aD=t(aC,0,0,478,116,'171D33')aA(aD,
'352954','352954',7)local aE=j('Frame',aD,{Position=n(215,0),Size=n(260,116),BackgroundTransparency=1,ClipsDescendants=true})l.art=aE l.graph={}for aF=1,87 do
local aG=j('Frame',aE,{Position=n((aF-1)*3,114),Size=n(3,3),BorderSizePixel=0})l.bind(aG,'BackgroundColor3',o)j('UIGradient',aG,{Rotation=90,Transparency=
NumberSequence.new(0.3,1)})local aH=aF>1 and aB(aE,0,0,1,1,o,7)or nil if aH then aH.BackgroundTransparency=0.86 end l.graph[aF]={col=aG,glow=aH,seg=aF>1 and aB(
aE,0,0,1,1,o,2.2)or nil}end l.graphHalo=t(aE,0,0,18,18,o)l.graphHalo.BackgroundTransparency=0.75 l.graphHalo:FindFirstChildOfClass('UICorner').CornerRadius=UDim
.new(1,0)l.graphDot=t(aE,0,0,8,8,q)l.graphDot:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(1,0)l.graphLabel=w(aE,4,97,250,17,'',q,12)l.graphLabel.
TextXAlignment=Enum.TextXAlignment.Right l.graphLabel.ZIndex=3 local aF=j('Frame',aE,{Size=n(116,116),BorderSizePixel=0})l.bind(aF,'BackgroundColor3','352954')
j('UIGradient',aF,{Transparency=NumberSequence.new(0,1)})az(aD,p,0.72)return aD end local function aC(aD,aE,aF,aG,aH,aI)local aJ,aK=aI and aH or p,aI and aH or
o local aL=j('Frame',aD,{Name='Icon',Position=n(aE,aF),Size=n(20,20),BackgroundTransparency=1})local function aM(aN,aO)for aP=1,#aO-2,2 do aB(aL,aO[aP],aO[aP+1]
,aO[aP+2],aO[aP+3],aN,1.5)end end local function aN(aO,aP,aQ,aR,aS,aT)local aU=t(aL,aO,aP,aQ,aR,aT)aU.BackgroundTransparency=0.91 aU:FindFirstChildOfClass(
'UICorner').CornerRadius=UDim.new(0,aS)az(aU,aT,0).Thickness=1.4 end if aG==0 then aM(aH,{0,10,5,10,8,2,12,17,15,8,20,8})elseif aG==1 then aN(2,3,16,14,4,aH)aM(
aJ,{4,11,7,11,9,7,12,13,14,9,16,9})elseif aG==2 then for aO,aP in{6,14,8}do local aQ=4+(aO-1)*6 aM(aH,{2,aQ,aP-2,aQ})aM(aH,{aP+2,aQ,18,aQ})t(aL,aP-2.5,aQ-2.5,5,
5,aO==2 and aJ or aH)end elseif aG==3 then for aO,aP in{7,15,11}do t(aL,2+(aO-1)*6,18-aP,4,aP,aO==2 and aH or aJ)end elseif aG==4 then aM(aH,{10,1,18,4,17,11,15
,15,10,19,5,15,3,11,2,4,10,1})local aO=t(aL,7.5,6.5,5,7,aJ)aO.Rotation=45 aO:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(0,1)elseif aG==5 then aN(3,
6,14,12,6,aH)aM(aH,{7,5,7,2,13,2,13,5})aM(aH,{6,2,14,2})t(aL,5,12,10,4,aJ)t(aL,7,9,2,2,q)elseif aG==7 then aM(aH,{4,16,16,4})aM(aJ,{3,11,9,17})aM(aJ,{3,17,5,15}
)elseif aG==8 then aN(2,2,16,16,8,aH)aM(aJ,{2,10,18,10})aN(6,2,8,16,8,aJ)elseif aG==9 then aN(1,5,18,11,5,aH)aM(aJ,{4,10,8,10})aM(aJ,{6,8,6,12})t(aL,12,8,2,2,aJ
)t(aL,15,11,2,2,aJ)elseif aG==10 then aN(1,3,18,14,3,aH)aM(aJ,{5,7,8,10,5,13})aM(aH,{10,13,15,13})elseif aG==11 then aM(aH,{11,2,5,11,9,11,8,18,15,8,11,8,11,2})
elseif aG==12 then aM(aH,{10,1,12,8,19,10,12,12,10,19,8,12,1,10,8,8,10,1})elseif aG==13 then aN(3,2,14,16,2,aH)aM(aJ,{5,6,15,6})aM(aJ,{5,10,15,10})aM(aJ,{5,14,
12,14})elseif aG==14 then aN(4,8,12,10,5,aH)aM(aH,{8,8,8,2,12,2,12,8})aM(aJ,{6,13,14,13})elseif aG==15 then aM(aH,{3,17,8,11,12,14,18,4})aM(aJ,{12,4,18,4,18,10}
)else aN(4,4,12,12,6,aH)t(aL,8,8,4,4,aK)for aO=0,7 do local aP=aO*math.pi/4 aB(aL,10+7*math.cos(aP),10+7*math.sin(aP),10+9*math.cos(aP),10+9*math.sin(aP),aH,2.6
)end end end do local aD,aE=pcall(function()local aD='SGHub-logo-4.png'if not isfile(aD)then writefile(aD,(base64decode or crypt.base64decode)(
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
'Pr\u{e9}f\u{e9}rences conserv\u{e9}es pendant la session Roblox.',r,12)l.switch(true)local function bx(by,bz,bA)local bB=t(bm,0,by,478,68,'192236')w(bB,13,7,
285,26,bz,q,15)w(bB,13,32,316,27,bA,r,12)return bB end local by=bx(63,'Afficher ou masquer SGHub','Choisis une touche. \u{c9}chap pour annuler.')local bz=x(by,
321,19,144,'',function()aW=not aW end)local bA=bx(140,'Mode anonyme','Masque ton pseudo et ton avatar dans SGHub.')local bB=x(bA,321,19,144,'',function()k.anon=
not k.anon aN()end)local bC=bx(217,'Taille du panneau','Ajustement automatique sur les petits \u{e9}crans.')x(bC,316,19,37,'\u{2212}',function()k.zoom=math.max(
0.7,k.zoom-0.1)end)x(bC,428,19,37,'+',function()k.zoom=math.min(1.3,k.zoom+0.1)end)local bD=w(bC,354,19,73,30,'',q,14)bD.TextXAlignment=Enum.TextXAlignment.
Center local bE=bx(294,'Position et raccourci','R\u{e9}tablit la taille, la position et Maj droite.')x(bE,321,19,144,'R\u{e9}initialiser',function()k.zoom=1 k.
key=Enum.KeyCode.RightShift aY.Text=aZ()aW=false u.Position=n(200,40)for bF,bG in l.pins do k.pins[bF].x=nil k.pins[bF].y=nil bG.place()end end)local bF=x(bm,0,
391,200,'Arr\u{ea}ter SGHub',function()aa:Unload()end)bF.TextColor3=m('FF9AAB')local function bG()bw()bz.Text=aW and'Appuie sur une touche'or aZ()bz.TextSize=aW
and 11 or 13 a5(bz,aW)l.flip(bB,'',k.anon)bD.Text=math.round(100*k.zoom)..' %'end local bH,bI,bJ,bK,bL=table.unpack(a1)local bM=l.landscape(bH)l.art.Visible=not
k.plain local bN=w(bM,15,82,450,24,'',q,13)local bO=w(bM,14,32,325,50,'\u{2014}',q,36)bO.FontFace=l.bold l.hourTitle=w(bM,16,6,226,28,'POWER / HEURE',o,15)l.
hourModeButton=x(bM,241,7,90,'Auto',function()l.hourMode=l.hourMode%3+1 end)local bP=t(bH,0,131,478,173,'171F30')aA(bP,'1C273F','121A2B',55)az(bP,'405076',0.55)
w(bP,15,9,136,22,'POWER PRINCIPAL',r,12)local bQ=w(bP,14,30,210,41,'\u{2014}',o,26)w(bP,15,89,206,23,'D\u{c9}G\u{c2}TS / SECONDE',r,12)local bR=w(bP,14,110,220,
43,'0',p,26)t(bP,15,80,178,1,'2C3850')function l.createPins()k.pins=k.pins or{}l.pins={}for bS,bT in{'Power','Power / h','DPS'}do local bU=k.pins[bS]or{visible=
false}k.pins[bS]=bU local bV=bS==3 and p or o local bW=t(s,0,0,177,67,'171E31')bW.Name='Pinned'..bS bW.ZIndex=10 bW.Active=true aA(bW,bS==3 and'352954'or
'153D42','171D33',25)bW:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(0,14)az(bW,bV,0.45)local bX=w(bW,17,5,121,22,bT,bV,12)local bY=w(bW,16,24,155,37
,'\u{2014}',q,23)local bZ=w(bW,0,0,139,67,'',q,10)bZ.Active=true local b_,b0,b1 local function b2(b3,b4)local b5=s.AbsoluteSize local b6,b7=math.max(0,b5.X-177)
,math.max(0,b5.Y-67)bU.x=math.clamp(b3,0,b6)/math.max(1,b6)bU.y=math.clamp(b4,0,b7)/math.max(1,b7)bW.Position=n(math.clamp(b3,0,b6),math.clamp(b4,0,b7))end
local function b3()local b4=s.AbsoluteSize local b5,b6=math.max(0,b4.X-177),math.max(0,b4.Y-67)bW.Position=n(bU.x and bU.x*b5 or math.max(0,b5-24),bU.y and bU.y
*b6 or math.min(b6,75+(bS-1)*78))end b3()_(s:GetPropertyChangedSignal('AbsoluteSize'),b3)local b4=x(bS==2 and bM or bP,bS==2 and 340 or 153,bS==3 and 86 or 6,42
,'',function()l.pins[bS].set(not bU.visible)end)b4.Size=n(42,26)b4.TextSize=11 local function b5(b6)bU.visible=b6 bW.Visible=b6 b_=nil b4.Text=b6 and'Fix\u{e9}'
or'Fixer'a5(b4,b6)if b6 then b3()end end local b6=x(bW,143,5,28,'\u{d7}',function()b5(false)end)b6.Size=n(28,26)l.quiet(b6)bZ.InputBegan:Connect(function(b7)if
b7.UserInputType==Enum.UserInputType.MouseButton1 or b7.UserInputType==Enum.UserInputType.Touch then b_=b7 b0=b7.Position b1=bW.AbsolutePosition for b8,b9 in l.
pins do b9.card.ZIndex=10 end bW.ZIndex=11 end end)_(h.InputChanged,function(b7)if b_ and(b7==b_ or(b_.UserInputType==Enum.UserInputType.MouseButton1 and b7.
UserInputType==Enum.UserInputType.MouseMovement))then local b8=b7.Position-b0 b2(b1.X+b8.X,b1.Y+b8.Y)end end)_(h.InputEnded,function(b7)if b7==b_ then b_=nil
end end)l.pins[bS]={title=bX,set=b5,card=bW,value=bY,move=b2,place=b3,btn=b4}b5(bU.visible)end end l.createPins()local bS=a4(bP,206,7,254,26,'',o,12)local bT={}
l.lines={}for bU=0,3 do t(bP,211,42+bU*31,249,1,'2C3850')end for bU=1,84 do local bV=j('Frame',bP,{Position=n(211+(bU-1)*3,132),Size=n(3,3),BorderSizePixel=0})l
.bind(bV,'BackgroundColor3',p)j('UIGradient',bV,{Rotation=90,Transparency=NumberSequence.new(0.3,1)})local bW=bU>1 and aB(bP,0,0,1,1,p,7)or nil if bW then bW.
BackgroundTransparency=0.86 end bT[bU]={col=bV,glow=bW,seg=bU>1 and aB(bP,0,0,1,1,p,2.2)or nil}end l.barHalo=t(bP,0,0,16,16,p)l.barHalo.BackgroundTransparency=
0.75 l.barHalo:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(1,0)l.barDot=t(bP,0,0,7,7,q)l.barDot:FindFirstChildOfClass('UICorner').CornerRadius=UDim.
new(1,0)w(bP,210,140,126,22,'POWER GAGN\u{c9}  /  18 s',r,11)a4(bP,322,140,137,22,'Maintenant',r,11)local function bU(bV,bW)local bX=t(bH,bV,316,152,59,'1A2336'
)w(bX,11,5,135,20,bW,r,12)return w(bX,11,23,136,30,'\u{2014}',q,17)end local bV=bU(0,'Pic Power/h')local bW=bU(163,'Power gagn\u{e9}')local bX=bU(326,
'Moyenne Power/h')local bY=w(bH,0,382,309,24,'',q,12)local bZ=w(bH,0,407,310,26,'',r,12)local b_=x(bH,319,390,159,'Nouvelle session',function()Y()table.clear(av
)l.peakRate=0 end)b_.Size=n(159,38)local b0=a8(bI,'Simuler mon Power/h','Les changements restent dans SGHub.')local b1=a7(bI,0,59,233,'Mesur\u{e9}',q)local b2=
a7(bI,245,59,233,'Apr\u{e8}s simulation',o)local b3=w(bI,0,149,476,25,'',o,14)local b4=1 local b5=j('Frame',bI,{Position=n(0,226),Size=n(478,218),
BackgroundTransparency=1})local b6=j('Frame',bI,{Position=n(0,226),Size=n(478,218),BackgroundTransparency=1,Visible=false})local b7=x(bI,0,184,233,'Persos',
function()b4=1 end)local b8=x(bI,245,184,233,'\u{c0} d\u{e9}bloquer',function()b4=2 end)local b9=x(b5,0,0,147,'',function()z=not z end)x(b5,161,0,36,'\u{2212}',
function()y=math.max(-100,y-1)end)local ca=w(b5,202,0,114,30,'',q,14)ca.TextXAlignment=Enum.TextXAlignment.Center x(b5,321,0,36,'+',function()y=math.min(100,y+1
)end)local cb,cc,cd={},{},-60 x(b5,367,0,111,'Effacer',function()y=0 table.clear(F)table.clear(cc)end)local ce=w(b5,0,37,478,27,'',r,13)local cf=t(b5,342,35,128
,30,'343052','TextBox')cf.FontFace=l.medium cf.Text='10'cf.TextColor3=m(q)cf.TextSize=15 cf.ClearTextOnFocus=false do local cg={hours=4}aa.afk=cg local ch=
require(A.Boost)function cg.parse(ci)local cj=ci:lower():gsub('%s',''):gsub(',','.')local ck,cl=cj:match('^(%d+)h(%d+)m?$')local cm=ck and ck+cl/60 or tonumber(
(cj:gsub('h$','')))if not cm and cj:match('^[%d%.]+m$')then cm=(tonumber((cj:gsub('m$','')))or 0)/60 end return cm and cm>0 and cm<=1000 and cm or nil end
function cg.effective(ci)local cj,ck=e:get(),ci*3600 local cl,cm={},{}local function cn(co)local cp=table.clone(cj)cp.Potions={Active=co,Paused={}}return E(ch,
cp)end local co=aa.merchant and aa.merchant.use for cp,cq in am do if cq.Stat=='Power'then local cr=al:GetRemaining(cq._id)or 0 if cr>0 and not al:IsPaused(cq.
_id)and not al:IsWaiting(cq._id)then table.insert(cl,{id=cq._id,left=cr})end local cs=co and k.drink[cq._id]and cj.Inventory.Items[cq._id]or 0 if cs>0 then
table.insert(cm,{id=cq._id,left=cs*cq.Duration,tier=cq.Tier})end end end table.sort(cl,function(cp,cq)return cp.left<cq.left end)table.sort(cm,function(cp,cq)
return cp.tier>cq.tier end)local function cp(cq)local cr={}for cs=cq,#cl do cr[cl[cs].id]=60 end return cn(cr)end local cq,cr,cs=cp(1),0,0 for ct,cu in cl do
local cv=math.min(cu.left,ck)cs+=(cv-cr)*cp(ct)/cq cr=cv end local ct=#cl>0 and cl[#cl].left or nil for cu,cv in cm do local cw=math.min(cr+cv.left,ck)cs+=(cw-
cr)*cn({[cv.id]=60})/cq cr=cw ct=(ct or 0)+cv.left end local cu=cn({})/cq return(cs+(ck-cr)*cu)/3600,ct,cu end w(b5,0,76,112,30,'Si tu pars AFK',q,14)local ci={
}local cj for ck,cl in{1,4,8,12,24}do ci[cl]=x(b5,112+(ck-1)*54,76,49,cl..' h',function()cg.hours=cl cj.Text=''cg.at=nil end)end cj=t(b5,382,76,96,30,'0E1322',
'TextBox')az(cj,q,0.88)cj.FontFace=l.medium cj.TextSize=12 cj.TextColor3=m(q)cj.PlaceholderColor3=m(r)cj.PlaceholderText='Autre : 6h30'cj.Text=''cj.
ClearTextOnFocus=false cj:GetPropertyChangedSignal('Text'):Connect(function()local ck=cg.parse(cj.Text)if ck then cg.hours=ck cg.at=nil end end)local ck=t(b5,0,
116,478,104,'141A2C')az(ck,q,0.88)w(ck,14,9,215,18,'Tu gagneras',r,12)local cl=w(ck,14,28,215,32,'\u{2014}',o,24)w(ck,246,9,218,18,'Tu auras \u{e0} ton retour',
r,12)local cm=w(ck,246,28,218,32,'\u{2014}',q,24)local cn=w(ck,14,66,450,32,'',r,11)cn.TextWrapped=true function cg.draw(co,cp,cq)for cr,cs in ci do a5(cs,cg.
hours==cr)end if cg.at and os.clock()-cg.at<0.5 then return end cg.at=os.clock()local cr=e:get(cp and'ChristmasPower'or'Power')if not co or not cr then cl.Text=
'Mesure\u{2026}'cm.Text='\u{2014}'cn.Text='Il faut quelques secondes de mesure.'return end local cs,ct,cu=cg.hours,nil,1 if not cp then cs,ct,cu=cg.effective(cg
.hours)end cl.Text='+'..ac(co*cs)cm.Text=ac(cr+co*cs)cg.gain=co*cs local cv='Retour vers '..os.date('%H:%M',os.time()+math.floor(cg.hours*3600))..'  \u{b7}  '..
(cq and'avec ta simulation'or'au rythme mesur\u{e9}')if ct and cu<1 then cv..='  \u{b7}  '..(ct<cg.hours*3600 and string.format(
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
'Modes de jeu','Console','Automatisation','Invocation','Archive','Marchand','Auto Progress'}local cH={}for cI=7,15 do cH[cI]=j('Frame',cF,{Size=n(478,444),
BackgroundTransparency=1,Visible=false})end for cI,cJ in{a1[2],a1[3],a1[4],a1[5]}do cJ.Position=n(0,-24)end for cI,cJ in cH do if cI~=7 then cJ.Position=n(0,-24
)end end local cI={}local cJ=cI[b.UserId]==true local cK=w(cD,0,0,812,64,'',q,13)cK.Active=true cK.InputBegan:Connect(function(cL)if cL.UserInputType==Enum.
UserInputType.Touch or cL.UserInputType==Enum.UserInputType.MouseButton1 then a_=cL a0=u.AbsolutePosition-Vector2.new(cL.Position.X,cL.Position.Y)end end)local
cL=w(cD,226,14,270,36,'',q,22)cL.FontFace=l.serif l.quiet(x(cD,732,17,32,'\u{2013}',function()aU(true)end)).TextSize=18 l.quiet(x(cD,770,17,32,'\u{d7}',aX)).
TextSize=20 local cM=t(cD,508,16,212,33,'0E1322','TextBox')az(cM,q,0.88)cM.PlaceholderText='Rechercher'cM.Text=''cM.TextColor3=m(q)cM.PlaceholderColor3=m(r)cM.
TextSize=12 cM.FontFace=l.medium cM.ClearTextOnFocus=false cM.TextXAlignment=Enum.TextXAlignment.Left cM.ClipsDescendants=true j('UIPadding',cM,{PaddingLeft=
UDim.new(0,34)})local cN=j('Frame',cD,{Position=n(520,26),Size=n(14,14),BackgroundTransparency=1})local cO=t(cN,0,0,9,9,r)cO.BackgroundTransparency=1 cO:
FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(1,0)az(cO,r,0).Thickness=1.5 aB(cN,9,9,12,12,r,1.6)local cP=cC(t(cD,360,54,360,200,'10172B'))cP.ZIndex=
20 cP.Visible=false local cQ=t(cE,14,14,38,38,o)cQ:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(1,0)aA(cQ,o,p,45)aC(cQ,9,9,0,'0D1D30',true)l.logo(cQ)
local cR=w(cE,61,12,130,24,'SGHub',q,18)local cS=j('UIGradient',cR,{})w(cE,61,34,130,17,'Anime Power 2',r,11)local cT=t(cE,10,520,180,84,'0E1322')az(cT,q,0.9)
local cU=t(cT,10,9,40,40,'0E1322','ImageLabel')cU:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(1,0)az(cU,o,0.2)local cV=w(cT,60,8,114,20,'',q,12)
local cW=w(cT,60,28,114,18,'',o,11)local cX=w(cT,11,57,100,18,'',r,11)local cY=a4(cT,108,57,62,18,'',r,11)local cZ,c_={},{true,true,true}local c0,c1 local 
function c2(c3,c4)if not c_[c3]then return end table.insert(cZ,{c3,os.date('%H:%M:%S'),c4})if#cZ>80 then table.remove(cZ,1)end if a3==10 and c1 then c1()end end
l.event=c2 local c3=j('Frame',aP,{Position=n(7,96),Size=n(128,194),BackgroundTransparency=1,Visible=false})l.shortcuts=c3 for c4,c5 in{7,8,9,11,10}do local c6=
x(c3,0,(c4-1)*39,128,cG[c5],function()bi(c5)end)c6.TextSize=12 end local c4={}local c5=j('ScrollingFrame',cE,{Position=n(0,68),Size=n(200,444),
BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=2,ScrollBarImageColor3=m('7586AB'),CanvasSize=n(0,0)})local c6={{title='Auto Progress',ids={15},
glyph=15},{title='Farm',ids={7,9,12,11},glyph=7},{title='Power',ids={1,2,4},glyph=0},{title='Potions',ids={5,14},glyph=5},{title='Bilan',ids={3},glyph=3},{title
='Mondes',ids={8},glyph=8},{title='R\u{e9}glages',ids=cJ and{6,10,13}or{6,10},glyph=6}}local function c7()local c8=4 for c9,da in c6 do da.head.Position=n(10,c8
)c8+=38 if da.arrow then da.arrow.Rotation=da.open and 180 or 0 for db,dc in da.ids do c4[dc].Visible=da.open==true if da.open then c4[dc].Position=n(24,c8)c8+=
34 end end end end c5.CanvasSize=n(0,c8+4)end local function c8(c9)for da,db in c6 do db.open=db==c9 end c7()end local function c9(da,db,dc,dd,de)local df=l.
quiet(x(c5,10,0,da,'',de))df.Name=dd df.Size=n(da,db)aC(df,11,(db-20)/2,dc,o,true)w(df,41,0,da-45,db,dd,r,13).Name='Cap'return df end for da,db in c6 do db.has=
{}for dc,dd in db.ids do db.has[dd]=true end db.head=c9(180,34,db.glyph,db.title,function()if db.open then c8(nil)l.layout()elseif db.has[a3]then c8(db)l.
layout()else bi(db.last or db.ids[1])end end)if#db.ids>1 then db.arrow=l.chevron(db.head,160,14)for dc,dd in db.ids do c4[dd]=c9(166,31,dd,cG[dd],function()bi(
dd)end)end end end c7()function l.layout()local da=not aQ.Visible cD.Visible=da aD.Visible=not da aO.Visible=false if da then u.Size=n(812,614)end u.
BackgroundTransparency=da and 1 or k.fade u:FindFirstChildOfClass('UIStroke').Enabled=not da cD.BackgroundTransparency=0.03+k.fade local function db(dc,dd)dc.
BackgroundColor3=m('174961')dc.BackgroundTransparency=dd and 0 or 1 l.bind(dc.Cap,'TextColor3',dd and q or r)end for dc,dd in c4 do db(dd,a3==dc)end for dc,dd
in cH do dd.Visible=dc==a3 end for dc,dd in c6 do db(dd.head,dd.has[a3]and not(dd.open and dd.arrow))end cL.Text=cG[a3]local dc=k.style==1 and not k.tint and
Color3.fromHex('9CC4FF')or m(o)local dd=Color3.new(1,1,1)cS.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,dd),ColorSequenceKeypoint.new(0.19,dd),
ColorSequenceKeypoint.new(0.2,dc),ColorSequenceKeypoint.new(1,dc)})cP.Visible=false l.closeSelect()end function l.onPage()for da,db in c6 do if db.has[a3]then
db.last=a3 c8(db)end end l.layout()c2(1,'Ouverture \u{b7} '..cG[a3])if a3==6 then l.switch(false)end end local da=cH[10]a8(da,'Console',
'Historique local de SGHub \u{b7} 80 \u{e9}v\u{e9}nements maximum')local db={'Navigation','Actions','Diagnostic'}local dc={cA,'6CE5AF',cB}c0=a6(da,100,286)c1=
function()c0:ClearAllChildren()for dd,de in cZ do local df=(dd-1)*32 local dg=t(c0,0,df,467,29,'101628')w(dg,7,0,66,29,de[2],r,11).Font=Enum.Font.Code w(dg,79,0
,92,29,db[de[1] ],dc[de[1] ],12)w(dg,172,0,290,29,de[3],q,12)end c0.CanvasSize=n(0,#cZ*32)c0.CanvasPosition=Vector2.new(0,math.max(0,#cZ*32-286))end for dd,de
in db do local df df=x(da,(dd-1)*159,58,152,'',function()c_[dd]=not c_[dd]l.flip(df,de,c_[dd])end)l.flip(df,de,true)end local dd dd=x(da,0,401,224,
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
then pcall(dr.Fire,dr,'spins/stop',dS.id)end dS={}end function dq.spend(dV)if not dV then dU()dq.rolling=nil return end local dW,dX=dT('HiddenSpinToggle')if dS.
id and dW and dX.Visible and dW:FindFirstChild('Title')and dW.Title.Text=='Hide'and os.clock()-(dS.hideAt or 0)>1.5 then dS.hideAt=os.clock()firesignal(dW.
Activated)end local dY,dZ if not dq.noSpend then for d_,d0 in dq.collection()do if d0.bag>=d0.cost then if d0.kind=='progress'then pcall(dr.Fire,dr,
'progressions/upgrade',d0.id)elseif not dY or d0.have<dY.have or d0.have==dY.have and d0.id==dS.id then dY=d0 end end end end local d_=dq.summon and dR()if d_
then local d0=dQ.Zones[d_].Cost local d1=e:get(d0.Type)or 0 if d1>=d0.Amount then dZ={kind='champion',id=d_,name='Persos '..((dM[d_]or{}).DisplayName or d_),bag
=d1}end end local d0=dY or dZ if dY and dZ then local d1=dS.kind=='champion'and dZ or dY d0=(not dS.since or os.clock()-dS.since<45)and d1 or(d1==dY and dZ or
dY)end dq.rolling=d0 and d0.name if not d0 then if dS.id then dU()end return end if dS.id~=d0.id then dU()dS={id=d0.id,kind=d0.kind,since=os.clock(),ready=os.
clock()+2}for d1 in dO do pcall(dr.Fire,dr,'spins/stop',d1)end return end if os.clock()<dS.ready then return end if dS.bag~=d0.bag then dS.bag=d0.bag dS.moved=
os.clock()end if not dS.at or os.clock()-math.max(dS.at,dS.moved or 0)>6 then dS.at=os.clock()if d0.kind=='champion'then pcall(dr.Fire,dr,'champions/spin',
'auto',d0.id)else pcall(dr.Fire,dr,'gacha/spin',d0.id,'auto')end end end local dV=0 function dq.team()if os.clock()-dV<6 then return end dV=os.clock()if e:get(
'Settings.showGachaDrops')~=false then pcall(dr.Fire,dr,'settings/set','showGachaDrops',false)end pcall(require(d.Client.UI.ChampionsManager).EquipBest)if dq.
fuse then pcall(dq.fuse,dR())end end function dq.firstTime()if dq.started then return end dq.started=true dq.noSpend=false dq.summon=true dq.progEquip=true for
dW,dX in am do if dX.Stat=='Power'then k.drink[dX._id]=true end end if aa.merchant then aa.merchant.use=true end local dW=(e:get('AutoGamemodes')or{}).Mode or{}
for dX,dY in require(ad.AutoGamemodesConfig):GetOrdered(nil)do if(dY.Id=='Raid'or dY.Id=='ChristmasRaid'or dY.Id=='Dungeon:1')and(dW[dY.Id]or'')==''and dJ(dY.
ReferenceZone)then pcall(dr.Fire,dr,'autoGamemodes/setMode',dY.Id,'join')end end end local dW function dq.watch()local dX=e:get()local dY={zone=dX.zone,rank=dX.
Rankup.Level,on={},done={},items={},levels={},team={},potions=0}for dZ in dX.Missions.OnGoing or{}do dY.on[dZ]=true end for dZ in dX.Missions.Finished or{}do dY
.done[dZ]=true end for dZ,d_ in dX.GachaOwned or{}do for d0,d1 in d_ do if d1 and dO[dZ]then dY.items[dZ..'/'..d0]=dO[dZ].DisplayName..' : '..((dO[dZ].Items[d0]
or{}).Name or d0)end end end for dZ,d_ in dX.Progressions.Levels or{}do dY.levels[dZ]=d_ end for dZ,d_ in dX.Equipped.Champions or{}do local d0=d_ and dX.
Inventory.Champions[dZ]if d0 then dY.team[d0.Id]=true end end for dZ,d_ in am do if d_.Stat=='Power'then dY.potions+=dX.Inventory.Items[d_._id]or 0 end end
local dZ=dW dW=dY if not dZ then return end local function d_(d0)local d1,d2=d0:match('^(.*)_(%d+)$')local d3=d1 and dL[d1]and dL[d1].Quests[tonumber(d2)]return
d3 and d3.Name or d0 end if dY.zone~=dZ.zone then dq.say(dM[dY.zone]and'Arriv\u{e9} \u{e0} '..dM[dY.zone].DisplayName or'Entr\u{e9} dans un raid ou un donjon')
end for d0 in dY.done do if not dZ.done[d0]then dq.say('Qu\u{ea}te finie : '..d_(d0))end end for d0 in dY.on do if not dZ.on[d0]then dq.say(
'Qu\u{ea}te prise : '..d_(d0))end end for d0,d1 in dY.items do if not dZ.items[d0]then dq.say('Nouveau dans '..d1)end end for d0,d1 in dY.levels do local d2=dZ.
levels[d0]or 0 if d1//10>d2//10 then dq.say(dP.List[d0].DisplayName..' niveau '..d1)end end for d0 in dY.team do if not dZ.team[d0]then dq.say(
'Perso \u{e9}quip\u{e9} : '..((D[d0]or{}).Name or d0))end end if dY.rank>dZ.rank then dq.say('Rang '..dY.rank..' atteint')end if dY.potions<dZ.potions then dq.
say('Power Potion bue')end end local dX={}function dq.takeQuests()local dY,dZ,d_=e:get('zone'),e:get('Missions.Finished')or{},e:get('Missions.OnGoing')or{}for
d0,d1 in dL do if d1.ZoneRestriction==dY then for d2,d3 in d1.Quests do local d4=d0..'_'..d2 local d5=not d_[d4]and not dZ[d4]and os.clock()-(dX[d4]or-99)>10
for d6,d7 in d3.Requirements or{}do d5=d5 and dZ[d7]~=nil end if d5 then dX[d4]=os.clock()pcall(dr.Fire,dr,'missions/start',d0,tostring(d2))end end end end end
local function dY(dZ)if dq.prog then local d_=dq.progGoal return d_~=nil and(not d_.diff or dZ._config.Difficulty==d_.diff)end if dq.bpq and dq.bpTarget and dq.
bpTarget.enemy then return dZ._config._id==dq.bpTarget.enemy end return next(dq.picked)==nil or dq.picked[dZ._config._id]end function dq.ground(dZ)local d_=
RaycastParams.new()d_.FilterType=Enum.RaycastFilterType.Exclude d_.RespectCanCollide=true local d0={}if b.Character then d0[#d0+1]=b.Character end local d1=
workspace:FindFirstChild('Enemies')or workspace:FindFirstChild('Mobs')if d1 then d0[#d0+1]=d1 end d_.FilterDescendantsInstances=d0 local d2=workspace:Raycast(dZ
+Vector3.new(0,60,0),Vector3.new(0,-600,0),d_)if d2 then return Vector3.new(dZ.X,d2.Position.Y+3,dZ.Z)end if os.clock()-(dq.streamAt or 0)>3 then dq.streamAt=os
.clock()task.spawn(function()pcall(b.RequestStreamAroundAsync,b,dZ,5)end)end return nil end function dq.land(dZ,d_,d0)if not dq.pin and(dZ.Position-d_).
Magnitude>3000 then return false end if d0 and Vector2.new(d0.X-d_.X,d0.Z-d_.Z).Magnitude<2 then d_=Vector3.new(d0.X,d_.Y,d0.Z+4)end local d1=dq.ground(d_)if
not d1 then return false end local d2=d0 and CFrame.lookAt(d1,Vector3.new(d0.X,d1.Y,d0.Z))or CFrame.new(d1)*dZ.CFrame.Rotation dq.pin=d2 return true end local 
function dZ(d_)local d0=dq.sets[d_.key]if d0 then return d0 end d0={}for d1,d2 in d_.mobs do local d3=dt[d2.id]or{}local d4=x(dD,((d1-1)%3)*157,((d1-1)//3)*130,
150,'',function()dq.picked[d2.id]=not dq.picked[d2.id]or nil end)d4.Size=n(150,122)local d5=j('ViewportFrame',d4,{Position=n(0,0),Size=n(150,80),
BackgroundTransparency=1,Ambient=m('CDD5FF'),LightColor=m('FFF1DA'),LightDirection=Vector3.new(-1,-1,-1)})local d6=d.Assets.Enemies:FindFirstChild(d2.id)local
d7,d8=pcall(function()return d6 and d6:Clone()end)if d7 and d8 then for d9,ea in d8:GetDescendants()do if ea:IsA('LuaSourceContainer')or ea:IsA('Sound')or ea:
IsA('ParticleEmitter')or ea:IsA('BillboardGui')or ea:IsA('Trail')or ea:IsA('Beam')then ea:Destroy()elseif ea:IsA('BasePart')then ea.Anchored=true end end d8:
PivotTo(CFrame.new())d8.Parent=d5 local d9,ea=d8:GetBoundingBox()local eb=j('Camera',d5,{FieldOfView=30})d5.CurrentCamera=eb eb.CFrame=CFrame.lookAt(d9.Position
+Vector3.new(0,ea.Y*0.08,-ea.Magnitude*1.9),d9.Position)end local d9=w(d4,8,80,136,20,d3.DisplayName or d2.id,q,12)d9.FontFace=l.bold d9.TextXAlignment=Enum.
TextXAlignment.Center local ea=w(d4,8,99,136,18,'',r,11)ea.TextXAlignment=Enum.TextXAlignment.Center table.insert(d0,{id=d2.id,diff=d3.Difficulty or'',card=d4,
info=ea,model=d7 and d8 or nil})end dq.sets[d_.key]=d0 return d0 end function dq.draw(d_)if not dq.zi then for d0,d1 in dq.zones do if d1.key==d_.zone then dq.
zi=d0 end end end local d0=dq.zones[dq.zi or 1]if not d0 then return end dv.Image=d0.icon or''dx.Text=d0.name dy.Text=d0.key==d_.zone and'\u{25cf}  TU ES ICI'or
"Clique sur Aller pour t'y rendre"for d1,d2 in dB do local d3=d2.setting and((d_.Settings or{})[d2.setting]==true)or(not d2.setting and dq[d2.key]==true)l.flip(
d2.btn,d2.title,d3)end local d1,d2={},{}if d0.key==d_.zone then for d3,d4 in ds.GetAllEnemies()do local d5=d4._config._id d2[d5]=(d2[d5]or 0)+1 if d4._alive
then d1[d5]=(d1[d5]or 0)+1 end end end for d3,d4 in dq.sets do for d5,d6 in d4 do d6.card.Visible=d3==d0.key end end local d3,d4=dZ(d0),0 for d5,d6 in d3 do
local d7=dq.picked[d6.id]==true if d7 then d4+=1 end d6.card.Visible=true d6.info.Text=(d2[d6.id]and((d1[d6.id]or 0)..' / '..d2[d6.id]..' en vie  \u{b7}  ')or''
)..d6.diff a5(d6.card,d7)end dD.CanvasSize=n(0,math.ceil(#d3/3)*130)dC.Text=dq.bpq and('Qu\u{ea}te BP  \u{b7}  '..(dq.bpTarget and(tostring(dq.bpTarget.label)..
' @ '..dq.bpTarget.zone)or'rien \u{e0} farmer (zone verrouill\u{e9}e, raid/donjon, ou d\u{e9}j\u{e0} fait)'))or'Ennemis    \u{b7}    '..(d4==0 and
'tous cibl\u{e9}s'or d4..' choisis')dE.Text='DPS '..bR.Text..'    \u{b7}    Pic '..ac(S)..'    \u{b7}    Qu\u{ea}tes valid\u{e9}es '..dq.claimed..(dq.target and
('    \u{b7}    '..(dq.inCircle or 0)..' dans le cercle  \u{b7}  '..tostring(dq.target._config.DisplayName)..((l.dpsNow or 0)>0 and string.format(
' \u{2248} %.1f s',(dq.target._health or 0)/l.dpsNow)or''))or'')end _(game:GetService('RunService').RenderStepped,function()if not(cD.Visible and dp.Visible)
then return end local d_=dq.zones[dq.zi or 1]local d0=d_ and dq.sets[d_.key]if not d0 then return end local d1=os.clock()for d2,d3 in d0 do if d3.model then d3.
model:PivotTo(CFrame.Angles(0,d1*0.6+d2,0))end end end)local d_,d0,d1,d2=0,0,0,0 local d3=0 _(game:GetService('RunService').Heartbeat,function(d4)d_+=d4 d0+=d4
d1+=d4 local d5=e:get('zone')if not(dq.on or dq.bpq or dq.prog)or d5~=dq.zone or not dM[d5]then dq.pin=nil end if dq.pin then local d6=b.Character and b.
Character:FindFirstChild('HumanoidRootPart')local d7=d6 and(d6.Position-dq.pin.Position).Magnitude or 0 local d8=os.clock()if dq.held~=dq.pin then dq.held=dq.
pin dq.heldAt=d8 dq.settledAt=nil dq.heldFrom=d6 and d6.Position end if d6 and d7<=1.5 then dq.settledAt=dq.settledAt or d8 end local d9=dq.settledAt and d8-dq.
settledAt>1 if d6 and d7>60 and d6.Position.Y>-300 and(d9 or d8-dq.heldAt>4 or dq.heldFrom and(d6.Position-dq.heldFrom).Magnitude>60)then dq.pin=nil dq.spot=nil
dq.target=nil dq.zoneAt=d8+3 elseif d6 and d7>1.5 then d6.AssemblyLinearVelocity=Vector3.zero d6.CFrame=dq.pin end end if dq.bpq and d0>=2 then dq.bpTarget=dK()
end d3+=d4 if d3>=0.5 then d3=0 local d6=dq.prog and not(dq.noSpend and not dq.summon)and dM[e:get('zone')]~=nil if d6 or dq.spending then dq.spending=d6 pcall(
dq.spend,d6)end if dq.prog then pcall(dq.watch)if dq.progEquip and dM[e:get('zone')]then dq.team()end end end if dq.prog and d0>=2 then if dM[e:get('zone')]then
dq.takeQuests()end local d6,d7=dq.progGoal,dN()if not d6 or not d7 or d6.zone~=d7.zone or d6.diff~=d7.diff then dq.spot=nil dq.target=nil end dq.progGoal=d7 end
if(dq.on or dq.bpq or dq.prog)and dM[e:get('zone')]and d_>=0.25 then d_=0 local d6=e:get('zone')if d6~=dq.zone then dq.zone=d6 dq.spot=nil dq.target=nil dq.pin=
nil dq.zoneAt=os.clock()end if os.clock()-(dq.zoneAt or 0)<2 then return end local d7=dq.prog and dq.progGoal or not dq.prog and dq.bpq and dq.bpTarget if d7
and d7.zone~=d6 then if os.clock()-(dq.tpAt or 0)>3 then dq.tpAt=os.clock()pcall(dr.Fire,dr,'zones/teleport',d7.zone)end return end local d8=b.Character and b.
Character:FindFirstChild('HumanoidRootPart')if d8 and not dq.pin and d8.Position.Y<workspace.FallenPartsDestroyHeight+300 then if os.clock()-(dq.tpAt or 0)>3
then dq.tpAt=os.clock()pcall(dr.Fire,dr,'zones/teleport',d6)end return end dq.noBody=d8 and 0 or(dq.noBody or 0)+0.25 if dq.noBody>25 then dq.noBody=-60 dq.say(
'Corps perdu : je rejoins le serveur')pcall(function()game:GetService('TeleportService'):TeleportToPlaceInstance(game.PlaceId,game.JobId,b)end)end if d8 then
local d9=require(ad.Player.AutoAttackConfig)local ea=(d9.GetStat('Radius',e:get('AutoAttack.Radius')or 1)or 12)*(d9.HasGamepass(e:get())and d9.
GAMEPASS_RADIUS_MULTIPLIER or 1)*0.85 local eb={}for ec,ed in ds.GetAllEnemies()do if ed._alive and not ed._destroyed and ed._root and ed._root.Position.Y>-500
and dY(ed)then table.insert(eb,ed)end end local function ec(ed)local ee,ef=0,nil for eg,eh in eb do local ei=eh._root.Position-ed if Vector2.new(ei.X,ei.Z).
Magnitude<=ea then ee+=1 if not ef or(eh._health or 0)<(ef._health or 0)then ef=eh end end end return ee,ef end local ed,ee=0,nil if dq.spot then ed,ee=ec(dq.
spot)end if ed==0 then local ef if dq.quests then ef={}for eg,eh in e:get('Missions.OnGoing')or{}do if not eh.Completed and type(eh.ObjectiveProgress)=='table'
then for ei in eh.ObjectiveProgress do ef[ei]=true end end end if next(ef)==nil then ef=nil end end local eg for eh,ei in eb do local ej,ek,el,em=Vector3.zero,0
,0,0 for en,eo in eb do local ep=eo._root.Position-ei._root.Position if Vector2.new(ep.X,ep.Z).Magnitude<=ea*1.6 then em+=1 ej+=eo._root.Position ek+=eo._health
or 0 if ef and ef[eo._config.Difficulty]then el+=1 end end end local en={spot=ej/em,match=el,hp=ek}en.n=em+el*0.5-(en.spot-(dq.pin or d8).Position).Magnitude/60
if not eg or en.n>eg.n or(en.n==eg.n and(en.match>eg.match or(en.match==eg.match and en.hp<eg.hp)))then eg=en end end dq.spot=eg and eg.spot or nil if dq.spot
then ed,ee=ec(dq.spot)if ee and not dq.land(d8,dq.spot,ee._root.Position)then dq.spot=nil ee=nil end end elseif not dq.pin then if not dq.land(d8,dq.spot)then
ee=nil end end if not dq.spot then dq.pin=nil end dq.target=ee dq.inCircle=ed if ee then d2=d2%2+1 pcall(dr.Fire,dr,'combat/m1',d2)end end end if(dq.quests or
dq.bpq or dq.prog)and d0>=2 then d0=0 for d6,d7 in e:get('Missions.OnGoing')or{}do local d8,d9=tostring(d6):match('^(.*)_(%d+)$')if d7.Completed and d8 then if
pcall(dr.Fire,dr,'missions/claim',d8,d9,true)then dq.claimed+=1 end end end end if dq.ach and d1>=10 then d1=0 pcall(dr.Fire,dr,'achievement/claimAll')end end)
do local d4=cH[15]a8(d4,'Auto Progress',"Qu\u{ea}tes, mondes, gachas et progressions, dans l'ordre et tout seul.")local d5=require(d.Client.UI.ChampionsManager)
local d6=t(d4,0,58,478,58,'141A2C')az(d6,q,0.88)w(d6,16,8,330,22,'Auto Progress',q,16)local d7=w(d6,16,31,350,18,'',r,11)local d8=x(d6,366,14,100,'',function()
dq.prog=not dq.prog if dq.prog then dq.firstTime()end dq.say(dq.prog and'Auto Progress allum\u{e9}'or'Auto Progress \u{e9}teint')dq.spot=nil dq.target=nil dq.
progGoal=dq.prog and dN()or nil end)local d9=t(d4,0,124,478,86,'141A2C')aA(d9,'352954','141A2C',20)az(d9,q,0.88)local ea=w(d9,16,8,330,24,'',q,15)local eb=a4(d9
,346,8,116,24,'',o,15)local ec=w(d9,16,33,446,18,'',r,12)local ed=t(d9,16,58,446,7,'34425A')local ee=t(ed,0,0,0,7,o)aA(ee,o,p,0)local ef=w(d9,16,67,446,16,'',r,
10)local eg={}for eh,ei in dq.chain do local ej=t(d4,(eh-1)%2*244,218+(eh-1)//2*42,234,38,'141A2C')local ek={}for el=1,ei.finalStage do ek[el]=t(ej,12+(el-1)*35
,27,31,4,'34425A')end eg[eh]={w=ei,dots=ek,name=w(ej,12,2,140,22,(dM[ei.zone]or{}).DisplayName or ei.zone,q,12),state=a4(ej,146,2,76,22,'',r,11)}end local eh=
222+math.ceil(#dq.chain/2)*42 local ei=x(d4,0,eh,113,'',function()pcall(dr.Fire,dr,'settings/set','autoRankup',e:get('Settings.autoRankup')~=true)end)local ej=
x(d4,122,eh,113,'',function()dq.progEquip=not dq.progEquip if dq.progEquip then pcall(d5.EquipBest)end end)local ek=x(d4,243,eh,113,'',function()dq.noSpend=not
dq.noSpend end)local el=x(d4,365,eh,113,'',function()dq.summon=not dq.summon end)for em,en in{ei,ej,ek,el}do en.TextSize=12 end local em=w(d4,0,eh+33,478,16,'',
r,11)local en=t(d4,0,eh+54,478,116,'0E1322')az(en,q,0.88)w(en,14,6,300,18,"Ce qu'il fait",o,12)local eo={}for ep=1,5 do eo[ep]=w(en,14,8+ep*17,450,17,'',ep==1
and q or r,11)end function l.drawProg(ep)local eq=dq.progGoal or dN()l.flip(d8,'',dq.prog)l.flip(ei,'Rangs',(ep.Settings or{}).autoRankup)l.flip(ej,
'\u{c9}quiper',dq.progEquip)l.flip(el,'Invoquer',dq.summon)l.flip(ek,'Gachas',not dq.noSpend)local er={}for es,et in dq.collection()do table.insert(er,et.name..
' '..et.have..'/'..et.need)end em.Text=#er>0 and'Reste :   '..table.concat(er,'   \u{b7}   ')or'Gachas et progressions d\u{e9}bloqu\u{e9}s : tout est complet'
local es if not dq.prog then es="\u{c9}teint : un clic et il s'occupe de tout"elseif not dM[ep.zone]then es=
"Raid ou donjon en cours : le jeu s'en occupe, je reprends apr\u{e8}s"elseif not eq then es='Tout est fini'elseif eq.zone~=ep.zone then es='En route vers '..((
dM[eq.zone]or{}).DisplayName or eq.zone)elseif dq.target then es="J'attaque "..tostring(dq.target._config.DisplayName)else es=
"J'attends que la cible r\u{e9}apparaisse"end if dq.prog and dq.rolling and dM[ep.zone]then es..='   \u{b7}   Tirages : '..dq.rolling end d7.Text=es for et,eu
in eo do eu.Text=dq.journal[#dq.journal+1-et]or(et==1 and"Rien pour l'instant"or'')end ea.Text=eq and((dM[eq.zone]or{}).DisplayName or eq.zone)..'  \u{b7}  '..(
eq.of and'Mission '..eq.stage..' / '..eq.of or eq.name)or'Tout est fini'ec.Text=eq and'\u{c0} tuer : '..eq.what or'Plus rien \u{e0} faire ici sur ce compte.'eb.
Text=eq and math.min(eq.have,eq.need)..' / '..eq.need or''ee.Size=n(eq and 446*math.clamp(eq.have/eq.need,0,1)or 446,7)local et=dq.prog and eq and tostring(eq.
line)..tostring(eq.stage)..tostring(eq.diff)..tostring(eq.name)if et~=dq.paceKey then dq.paceKey=et dq.paceAt=os.clock()dq.paceFrom=eq and eq.have or 0 end
local eu=eq and eq.have-dq.paceFrom or 0 ef.Text=not et and''or eu>0 and'Encore environ '..ap((os.clock()-dq.paceAt)/eu*(eq.need-eq.have))..' \u{e0} ce rythme'
or'Je mesure le rythme\u{2026}'local ev=(ep.Missions or{}).Finished or{}for ew,ex in eg do local ey=0 for ez,eA in ex.dots do local eB=ev[ex.w.lineId..'_'..ez]
~=nil if eB then ey+=1 end l.bind(eA,'BackgroundColor3',eB and o or'34425A')end local ez=dJ(ex.w.zone)ex.state.Text=ey==#ex.dots and'Termin\u{e9}'or ez and ey..
' / '..#ex.dots or'Verrouill\u{e9}'l.bind(ex.state,'TextColor3',ey==#ex.dots and o or r)l.bind(ex.name,'TextColor3',ez and q or r)end end end local d4=cH[9]a8(
d4,'Modes de jeu',[[Raids et donjons. Classe-les, l'auto rejoint le premier disponible.]])local d5=require(d.Shared.Packages.Events)local d6=require(ad.
AutoGamemodesConfig)local d7=a6(d4,62,382)d7.AutomaticCanvasSize=Enum.AutomaticSize.Y local d8={}local d9={['']=r,join=o,start='78FF9A'}local ea={['']=
'Ignor\u{e9}',join='Auto rejoindre',start='Auto lancer'}local function eb()return e:get('AutoGamemodes')or{}end local function ec()for ed,ee in d8 do ee.card:
Destroy()end table.clear(d8)local ed=e:get('Missions.Finished')or{}for ee,ef in d6:GetOrdered(nil)do local eg=ef.ReferenceZone and not require(ad.
ZoneProgression):IsUnlocked(ef.ReferenceZone,ed)local eh=t(d7,0,0,467,86,'141A2C')az(eh,'2B3858',0.5)local ei=t(eh,12,12,62,62,'0E1322','ImageLabel')ei.Image=ef
.Icon or''ei:FindFirstChildOfClass('UICorner').CornerRadius=UDim.new(0,10)local ej=w(eh,84,10,40,26,'',o,15)ej.FontFace=l.bold w(eh,118,10,250,26,ef.Title,q,16)
local ek=a4(eh,300,10,155,26,'',r,12)local el=t(eh,118,44,230,6,'232E45')local em=t(el,0,0,1,6,o)local en=x(eh,118,54,124,'',function()end)if not eg then l.
select(en,function()local eo={}for ep,eq in ef.Modes do table.insert(eo,{ea[eq]or eq,eq})end return eo end,function(eo)pcall(d5.Fire,d5,'autoGamemodes/setMode',
ef.Id,eo)end)end en.TextSize=12 local eo if ef.MaxProgress then eo=t(eh,250,54,102,30,'0E1322','TextBox')eo.PlaceholderText='Quitter \u{e0} '..tostring(ef.
ProgressField)eo.FontFace=l.medium eo.TextXAlignment=Enum.TextXAlignment.Left eo.Text=''eo.TextColor3=m(q)eo.PlaceholderColor3=m(r)eo.TextSize=12 eo.
ClearTextOnFocus=false j('UIPadding',eo,{PaddingLeft=UDim.new(0,8)})eo.FocusLost:Connect(function()pcall(d5.Fire,d5,'autoGamemodes/setLeave',ef.Id,tonumber(eo.
Text)or 0)end)end local ep=x(eh,398,48,30,'\u{25b2}',function()pcall(d5.Fire,d5,'autoGamemodes/move',ef.Id,-1)end)local eq=x(eh,434,48,30,'\u{25bc}',function()
pcall(d5.Fire,d5,'autoGamemodes/move',ef.Id,1)end)ep.TextSize=12 eq.TextSize=12 if eg then eh.BackgroundTransparency=0.5 ei.ImageTransparency=0.6 ek.Text=
'Verrouill\u{e9}'end d8[ef.Id]={cfg=ef,card=eh,icon=ei,rank=ej,prog=ek,fill=em,track=el,modeBtn=en,leave=eo,locked=eg}end end ec()function l.drawGames(ed)local
ee=eb()local ef,eg=ee.Order,{}local eh=0 for ei,ej in d6:GetOrdered(ef)do if d8[ej.Id]then eh+=1 eg[ej.Id]=eh end end for ei,ej in d8 do ej.card.LayoutOrder=eg[
ei]or 99 ej.rank.Text='#'..(eg[ei]or'-')if not ej.locked then local ek=(ee.Mode or{})[ej.cfg.Id]or''ej.modeBtn.Text=ea[ek]or ek a5(ej.modeBtn,ek~='')ej.modeBtn.
TextColor3=m(d9[ek]or q)local el=0 if ej.cfg.Id=='Raid'then el=ed.Gamemodes.Raid.BestWave or 0 elseif ej.cfg.Id=='ChristmasRaid'then el=(ed.Gamemodes.
ChristmasRaid or{}).BestWave or 0 else el=(ed.Gamemodes.Dungeon.Phases or{})[ej.cfg.Title:match('^(%a+)')]or 0 end local em=ej.cfg.MaxProgress or 50 ej.prog.
Text=(ej.cfg.ProgressField or'Record')..'  '..el..' / '..em ej.fill.Size=n(math.clamp(230*el/em,2,230),6)if ej.leave and not ej.leave:IsFocused()then local en=(
ee.Leave or{})[ej.cfg.Id]ej.leave.Text=typeof(en)=='number'and tostring(en)or''end end end end j('UIListLayout',d7,{Padding=UDim.new(0,8),SortOrder=Enum.
SortOrder.LayoutOrder})j('UIPadding',d7,{PaddingBottom=UDim.new(0,8)})do local ed=cH[11]a8(ed,'Automatisation',
'R\u{e9}clame et \u{e9}quipe tout seul. R\u{e9}glages du jeu, partag\u{e9}s avec son menu.')local ee=require(d.Shared.Packages.Events)local ef={}for eg,eh in{{
'autoRankup','Mont\u{e9}e de rang','Rang up d\u{e8}s que le Power suffit'},{'autoDailyRewards','R\u{e9}compenses quotidiennes',
'R\u{e9}clame la r\u{e9}compense du jour'},{'autoPlaytimeRewards','R\u{e9}compenses de temps','R\u{e9}clame les paliers de temps de jeu'},{'autoAchievements',
'Succ\u{e8}s','R\u{e9}clame les succ\u{e8}s termin\u{e9}s'},{'autoBattlepass','Battlepass','R\u{e9}clame les paliers du battlepass'},{'autoClaimChests',
'Coffres','Ouvre les coffres pr\u{ea}ts'}}do local ei=t(ed,0,58+(eg-1)*52,478,46,'141A2C')az(ei,'2B3858',0.5)w(ei,16,5,320,22,eh[2],q,15)w(ei,16,26,330,18,eh[3]
,r,11)local ej=x(ei,360,8,104,'',function()pcall(ee.Fire,ee,'settings/set',eh[1],e:get('Settings.'..eh[1])~=true)end)ef[eg]={key=eh[1],btn=ej}end x(ed,0,384,234
,'\u{c9}quiper les meilleures \u{e9}p\u{e9}es',function()pcall(ee.Fire,ee,'swords/equipBest')end)x(ed,244,384,234,'Rang up maintenant',function()pcall(ee.Fire,
ee,'rankup/power')end)function l.drawAuto(eg)for eh,ei in ef do local ej=(eg.Settings or{})[ei.key]==true l.flip(ei.btn,'',ej)end end end do local ed=cH[12]a8(
ed,'Invocation','Invoque et auto-fuse tes champions par zone.')local ee=require(d.Shared.Packages.Events)local ef=require(ad.Player.ChampionsGachaConfig)local
eg=require(d.Client.UI.ChampionsManager)local eh=require(ad.Player.ChampionsConfig)local ei=eh.AUTO_FUSE_TARGET_LIMIT or 3 local ej=require(ad.Zones).Directory
local ek={}for el,em in ef.Zones do local en=ej[el]table.insert(ek,{key=el,name=en and en.DisplayName or el,order=en and en.Order or 50,cost=em.Cost,champs=em.
Champions})end table.sort(ek,function(el,em)return el.order==em.order and el.key<em.key or el.order<em.order end)local el={zi=1,cards={},track={},auto=false,
clock=0}local function em()local en=ek[el.zi]pcall(ee.Fire,ee,'champions/spin','single',en.key)end local en=x(ed,0,50,344,'',function()end)l.select(en,function(
)local eo={}for ep,eq in ek do eo[ep]={eq.name,ep}end return eo end,function(eo)el.zi=eo el.auto=false end)x(ed,352,50,126,'Menu du jeu',function()local eo=ek[
el.zi]local ep=pcall(function()require(d.Client.UI.InterfaceManager):openUi(eo.key=='christmasvillage'and'ChampionsSummonChristmas'or'ChampionsSummon',nil,{Zone
=eo.key})end)if ep then u.Visible=false end end)local eo=x(ed,0,86,234,'Invoquer \u{d7} 1',function()em()end)l.primary(eo)local ep=x(ed,244,86,234,'',function()
el.auto=not el.auto end)local eq={Mythic=true,Secret=true}local function er(es)local et=e:get()local eu=et.ChampionAutoActions or{}local ev for ew,ex in et.
Equipped.Champions or{}do local ey=ex and et.Inventory.Champions[ew]if ey then ev=math.min(ev or math.huge,eh.GetEffectiveMultiplier(et,ey))end end local 
function ew(ex)if not ev then return true end local ey,ez=pcall(eh.GetEffectiveMultiplier,et,{Id=ex,Level=1,Exp=0})return ey and ez>ev end for ex,ey in ek do
for ez,eA in ey.champs do local eB=eA.Drop if eB then local eC=(eq[eA.Rarity and eA.Rarity.Name]or ew(eB.Id))and'Lock'or'Fuse'if eu[eB.Id]~=eC then pcall(ee.
Fire,ee,'champions/setAutoAction',eB.Id,eC)end end end end local ex=es and{key=es}or ek[el.zi]local ey={}for ez,eA in et.Inventory.Champions or{}do if eh.
CanReceiveAutoFuse(eA,ex.key)then table.insert(ey,{guid=ez,mult=eh.GetEffectiveMultiplier(et,eA)})end end table.sort(ey,function(ez,eA)return ez.mult>eA.mult
end)local ez={}for eA=1,ei do ez[eA]=ey[eA]and ey[eA].guid or false end pcall(ee.Fire,ee,'champions/setAutoFuseTargets',ez,ex.key)end dq.fuse=er local es=x(ed,0
,120,234,'',function()el.autoEquip=not el.autoEquip if el.autoEquip then pcall(eg.EquipBest)end end)local et=x(ed,244,120,234,'',function()el.autoFuse=not el.
autoFuse if el.autoFuse then pcall(er)end end)_(game:GetService('RunService').Heartbeat,function(eu)el.eqClock=(el.eqClock or 0)+eu if el.eqClock<3 then return
end el.eqClock=0 if el.autoEquip then pcall(eg.EquipBest)end if el.autoFuse then pcall(er)end end)_(game:GetService('RunService').Heartbeat,function(eu)if not(
el.auto and cD.Visible and ed.Visible)then return end el.clock+=eu if el.clock<0.4 then return end el.clock=0 local ev=ek[el.zi]local ew=ev.cost and ev.cost.
Amount or 0 local ex=ev.cost and ev.cost.Type if ex and(e:get(ex)or 0)>=ew then em()end end)local eu=x(ed,0,154,478,'',function()pcall(ee.Fire,ee,'settings/set'
,'showGachaDrops',e:get('Settings.showGachaDrops')==false)end)local ev=w(ed,0,190,478,20,'',cA,12)local ew=a6(ed,212,262)local ex={'','Fuse','Lock','Sell'}local
ey={Fuse=o,Lock='7FC4FF',Sell='F4C579'}local ez={Fuse='Fuse',Lock='Garder',Sell='Vendre'}local eA function l.drawSummon(eB)local eC=ek[el.zi]en.Text=eC.name
local eD=eC.cost and eC.cost.Amount or 0 local eE=eC.cost and eC.cost.Type local eF=eE and(eB[eE]or 0)or 0 local eG=eD>0 and math.floor(eF/eD)or 0 local eH=os.
clock()local eI=el.track[eE]local eJ if eI and eF>=eI.have then local eK=eH-eI.t0 if eK>=5 then eJ=(eF-eI.have)/eK*3600 end else el.track[eE]={have=eF,t0=eH}end
local eK=el.auto and eD>0 and eF<eD l.flip(ep,eK and'Auto  \u{b7}  attend la monnaie'or'Invocation auto',el.auto)local eL=(eB.Settings or{}).showGachaDrops==
false l.flip(eu,"Masquer l'animation d'invocation",eL)l.flip(es,'\u{c9}quiper les meilleurs',el.autoEquip)l.flip(et,'Fusion auto',el.autoFuse)local eM=eJ and eD
>0 and eJ/eD or nil ev.Text=ac(eF)..' '..tostring(eE)..'    \u{b7}    '..ac(eD)..' / invocation    \u{b7}    '..eG..' restantes'..(eM and('    \u{b7}    '..math
.floor(eM)..' / h')or'')if eA~=eC.key then eA=eC.key for eN,eO in ew:GetChildren()do if eO:IsA('GuiObject')then eO:Destroy()end end el.cards={}local eN=0 for eO
,eP in eC.champs do local eQ=eP.Drop if eQ then eN+=1 local eR='A5ABBE'local eS=eP.Rarity if eS and typeof(eS.CustomColorSequence)=='ColorSequence'then local eT
=eS.CustomColorSequence.Keypoints local eU=eT[math.ceil(#eT/2)].Value eR=string.format('%02X%02X%02X',eU.R*255,eU.G*255,eU.B*255)end local eT=t(ew,2+((eN-1)%3)*
156,2+((eN-1)//3)*132,148,124,'141A2C')az(eT,eR,0.2).Thickness=1.6 local eU=t(eT,50,22,48,48,eR,'ImageLabel')eU.BackgroundTransparency=0.82 eU.Image=eQ.Icon or
''local eV=w(eT,4,5,140,14,string.upper(tostring(eS and eS.Name or'')),eR,10)eV.TextXAlignment=Enum.TextXAlignment.Center eV.FontFace=l.bold local eW=w(eT,4,72,
140,18,eQ.Name or eQ.Id,eR,12)eW.TextXAlignment=Enum.TextXAlignment.Center local eX=x(eT,10,92,128,'',function()local eX=(e:get('ChampionAutoActions')or{})[eQ.
Id]or''local eY=table.find(ex,eX)or 1 pcall(ee.Fire,ee,'champions/setAutoAction',eQ.Id,ex[eY%#ex+1])end)eX.TextSize=12 eX.Size=n(128,25)el.cards[eN]={id=eQ.Id,
btn=eX}end end ew.CanvasSize=n(0,math.ceil(eN/3)*132)end local eN=eB.ChampionAutoActions or{}for eO,eP in el.cards do local eQ=eN[eP.id]or''eP.btn.Text=eQ==''
and'Toucher : Fuse'or ez[eQ]eP.btn.BackgroundColor3=m(ey[eQ]or'232E45')eP.btn.BackgroundTransparency=eQ==''and 0.4 or 0.84 eP.btn.TextColor3=m(ey[eQ]or r)end
end end do local ed=cH[14]a8(ed,'Marchand',"Coche ce que SGHub ach\u{e8}te \u{e0} chaque stock, et ce qu'il boit pour toi.")local ee=require(ad.Player.
MerchantConfig)local ef=require(ad.Items).Directory local eg=require(d.Client.UI.InterfaceManager)local eh=game:GetService('HttpService')local ei='Pulse-'..b.
UserId..'.json'local ej,ek=pcall(function()return eh:JSONDecode(readfile(ei))end)if not ej or type(ek)~='table'then ek={}end k.merch=type(ek.merch)=='table'and
ek.merch or k.merch or{}k.drink=type(ek.drink)=='table'and ek.drink or k.drink or{}dq.prog=ek.prog==true dq.progEquip=ek.equip==true dq.noSpend=ek.noSpend==true
dq.summon=ek.summon==true dq.started=ek.started==true local el={on=ek.on==true,use=ek.use==true,status='',tried={},cells={},drinks={},nextUse=0}aa.merchant=el
local function em(en,eo)return(eo.CurrencyIsItem and en.Inventory.Items[eo.Currency]or not eo.CurrencyIsItem and en[eo.Currency])or 0 end local function en(eo,
ep)local eq=ee.GetRestockId(workspace:GetServerTimeNow())local er=eo.Merchant or{}local es=er.Restock==eq and(er.Bought or{})[ep]or{}local et={}for eu,ev in ee.
GetStock(ep,eq)do if ev.Stock then et[ev.Item]={slot=eu,cost=ev.Cost,amount=ev.Amount,left=ev.Stock-(es[eu]or es[tostring(eu)]or 0)}end end return et,eq end
local function eo(ep,eq)local er=os.clock()while os.clock()-er<ep do if eq()then return true end task.wait(0.1)end return false end local function ep(eq)
firesignal(eq.Activated)end local eq local function er()local es=c.Main local et,eu=es.Container.AmountSelector,es.Confirmation if not et.Visible and not eu.
Visible then eq=nil return false end eq=eq or os.clock()if os.clock()-eq>15 then if eu.Visible then ep(eu.Popup.Buttons.Cancel.Button)end if et.Visible then ep(
et.Buttons.Close.Button)end eq=nil end return true end local function es(et,eu,ev,ew)local ex=c.Main.Container local ey,ez=ex.Merchant,ex.AmountSelector if not
ey.Visible then eg:openUi('Merchant')if not eo(4,function()return ey.Visible end)then return false end task.wait(0.6)end ep(ey.Tabs[et].Button)local eA if not
eo(3,function()eA=ey.Area.List:FindFirstChild(tostring(ev.slot))return ey.Header.Title.Text==ee.Shops[et].Title and eA and eA.Button.Group.Title.Text==ef[eu].
DisplayName end)then return false end local eB=c.Main.Confirmation local eC=ef[eu].DisplayName local function eD()local eE=en(e:get(),et)[eu]return eE and eE.
left<ev.left end ep(eA.Button)if not eo(3,function()return ez.Visible or eB.Visible or eD()end)then return false end if ez.Visible then task.wait(0.3)ep(ez.
Quick.Max.Button)task.wait(0.3)local eE=ez.Title.Text==eC or ez.Title.Text==eC..' x'..ev.amount if not el.on or not eE or ee.GetRestockId(workspace:
GetServerTimeNow())~=ew then ep(ez.Buttons.Close.Button)return false end ep(ez.Buttons.Confirm.Button)end if ee.Shops[et].ConfirmPurchase and not eD()then if
not eo(3,function()return eB.Visible end)then return false end task.wait(0.3)local eE=eB:FindFirstChild('Description',true)if not el.on or not eE or not eE.Text
:match('^Buy ')or not eE.Text:find(' '..eC..' for ',1,true)and not eE.Text:find(' '..eC..' x'..ev.amount..' for ',1,true)then ep(eB.Popup.Buttons.Cancel.Button)
return false end ep(eB.Popup.Buttons.Confirm.Button)end return eo(5,eD)end local function et()local eu=c.Main.Container.Merchant local ev,ew,ex=eu.Visible,false
,false for ey,ez in ee.ORDER do local eA=ee.IsUnlocked(ez,e:get('Missions.Finished')or{})if not eA and next(k.merch[ez])then ex=true end for eB in eA and k.
merch[ez]or{}do local eC=e:get()local eD,eE=en(eC,ez)local eF=eD[eB]local eG=ez..eB..eE if el.on and eF and eF.left>0 and not el.tried[eG]then if em(eC,ee.Shops
[ez])<eF.cost then ew=true else local eH=ef[eB].DisplayName el.status='Achat : '..eH local eI,eJ=pcall(es,ez,eB,eF,eE)if eI and eJ then local eK=en(e:get(),ez)[
eB]el.status='Achet\u{e9} : '..eH..' \u{d7} '..(eF.left-(eK and eK.left or 0))*eF.amount l.event(3,el.status)else el.tried[eG]=true el.status=
'Achat rat\u{e9} : '..eH..', je r\u{e9}essaie au prochain stock'l.event(3,el.status)local eK=c.Main.Container.AmountSelector if eK.Visible then ep(eK.Buttons.
Close.Button)end local eL=c.Main.Confirmation if eL.Visible then ep(eL.Popup.Buttons.Cancel.Button)end end task.wait(0.5)end end end end if not ev and eu.
Visible then ep(eu.Close)end if ew then el.status="Pas assez de monnaie, j'attends"elseif ex and el.status==''then el.status=
'Black Market verrouill\u{e9} (mission \u{e0} finir)'end end local function eu(ev)local ew,ex=c.Main.Container.Inventory,c.Main.Container.AmountSelector local
ey=c.Popups.ItemPopup local ez=ef[ev].DisplayName local eA=e:get().Inventory.Items[ev]or 0 if not ew.Visible then eg:openUi('Inventory')if not eo(4,function()
return ew.Visible end)then return false end task.wait(0.6)end ep(ew.Tabs.Scroll.Consumables.Button)local eB if not eo(3,function()eB=ew.List.Scroll:
FindFirstChild(ev)return eB~=nil end)then return false end task.wait(0.3)ep(eB.Button)if not eo(3,function()if not ey.Visible then return false end for eC,eD in
ey:GetDescendants()do if eD:IsA('TextLabel')and eD.Name=='Title'and eD.Text==ez then return true end end return false end)then return false end ep(ey.Action.
Button)local function eC()return(e:get().Inventory.Items[ev]or 0)<eA end if not eo(3,function()return ex.Visible or eC()end)then return false end if ex.Visible
then task.wait(0.3)if not el.use or ex.Title.Text~=ez or ex.Amount.Text~='1x'then ep(ex.Buttons.Close.Button)return false end ep(ex.Buttons.Confirm.Button)end
return eo(5,eC)end local function ev()if os.clock()<el.nextUse then return end local ew,ex={},{}for ey,ez in am do if(al:GetRemaining(ez._id)or 0)>3 or al:
IsWaiting(ez._id)then ex[ez.Stat]=true end if k.drink[ez._id]and(e:get().Inventory.Items[ez._id]or 0)>0 and(not ew[ez.Stat]or ez.Tier>ew[ez.Stat].Tier)then ew[
ez.Stat]=ez end end local ey=c.Main.Container.Inventory local ez=ey.Visible for eA,eB in ew do if el.use and not ex[eA]then local eC,eD=pcall(eu,eB._id)local eE
=eC and eD el.status=(eE and'Bue : 'or'Pas pu boire : ')..eB.DisplayName l.event(3,el.status)if not eE then el.nextUse=os.clock()+60 local eF,eG=c.Main.
Container.AmountSelector,c.Popups.ItemPopup if eF.Visible then ep(eF.Buttons.Close.Button)end if eG.Visible then ep(eG.Close.Button)end end task.wait(0.5)end
end if not ez and ey.Visible then ep(ey.Close)end end local function ew(ex)if not firesignal then el.status="Ton ex\u{e9}cuteur n'a pas firesignal, impossible"
return end el[ex]=not el[ex]el.status=''el.nextUse=0 table.clear(el.tried)end local ex=x(ed,0,58,150,'',function()ew('on')end)local ey=x(ed,158,58,150,'',
function()ew('use')end)local function ez(eA)table.clear(k.drink)for eB,eC in el.pools do table.clear(k.merch[eB])for eD in eC do if eA and ef[eD].Stat==eA then
k.merch[eB][eD]=true k.drink[eD]=true end end end end x(ed,316,58,86,'Que Power',function()ez('Power')end)x(ed,410,58,68,'Aucune',function()ez()end)local eA=w(
ed,0,94,478,22,'',cA,12)el.pools={}local eB={}for eC,eD in ee.Shops do k.merch[eC]=k.merch[eC]or{}local eE={}local function eF(eG)for eH,eI in eG do if type(eI)
=='table'then eF(eI)end for eJ,eK in{eH,eI}do if type(eK)=='string'and eK:match('^Potion')and ef[eK]and ef[eK].Stat then eE[eK]=true eB[eK]=true end end end end
eF(eD.Pools)el.pools[eC]=eE end local eC={}for eD in eB do table.insert(eC,eD)end table.sort(eC,function(eD,eE)local eF,eG=ef[eD].Stat=='Power',ef[eE].Stat==
'Power'if eF~=eG then return eF end return eD<eE end)local eD={}for eE,eF in ee.ORDER do eD[eF]=w(ed,160+(eE-1)*102,118,100,22,'',r,11)end w(ed,364,118,100,22,
'Boire',r,11)local eE=a6(ed,144,298)eE.CanvasSize=n(0,#eC*48)for eF,eG in eC do local eH=t(eE,0,(eF-1)*48,468,42,'141A2C')az(eH,'2B3858',0.5)w(eH,12,3,144,20,ef
[eG].DisplayName,q,14)w(eH,12,22,144,17,ef[eG].Short or'',r,11)for eI,eJ in ee.ORDER do if el.pools[eJ][eG]then local eK=x(eH,160+(eI-1)*102,6,98,'',function()k
.merch[eJ][eG]=not k.merch[eJ][eG]or nil end)eK.TextSize=11 table.insert(el.cells,{b=eK,shop=eJ,id=eG})end end local eI=x(eH,364,6,98,'',function()k.drink[eG]=
not k.drink[eG]or nil end)eI.TextSize=11 table.insert(el.drinks,{b=eI,id=eG})end function l.drawMerchant(eF)l.flip(ex,'Achat auto',el.on)l.flip(ey,'Boire auto',
el.use)for eG,eH in el.drinks do local eI=al:GetRemaining(eH.id)or 0 eH.b.Text=(k.drink[eH.id]and'\u{2713} 'or'')..(eI>0 and ap(eI)or ac(eF.Inventory.Items[eH.
id]or 0)..' en sac')a5(eH.b,k.drink[eH.id]==true)end local eG=math.ceil(ee.RESTOCK_INTERVAL-workspace:GetServerTimeNow()%ee.RESTOCK_INTERVAL)eA.Text=
'Nouveau stock dans '..ap(eG)..(el.status~=''and'   \u{b7}   '..el.status or'')local eH={}for eI,eJ in ee.ORDER do eH[eJ]=en(eF,eJ)local eK=ee.Shops[eJ]eD[eJ].
Text=ac(em(eF,eK))..' '..(eK.CurrencyName=='Gold Bars'and'Gold'or'Diamants')end for eI,eJ in el.cells do local eK=k.merch[eJ.shop][eJ.id]==true local eL=eH[eJ.
shop][eJ.id]eJ.b.Text=(eK and'\u{2713} 'or'')..(eL and(eL.left>0 and eL.left..' \u{e0} '..ac(eL.cost)or'\u{c9}puis\u{e9}')or'Pas en stock')a5(eJ.b,eK)end end
local eF task.spawn(function()while s.Parent do local eG=eh:JSONEncode({prog=dq.prog==true,equip=dq.progEquip==true,noSpend=dq.noSpend==true,summon=dq.summon==
true,started=dq.started==true,on=el.on,use=el.use,merch=k.merch,drink=k.drink})if eG~=eF then eF=eG pcall(writefile,ei,eG)end if(el.on or el.use)and not er()
then local eH,eI=pcall(function()if el.on then et()end if el.use then ev()end end)if not eH then el.status='Erreur, je r\u{e9}essaie'l.event(3,'Marchand : '..
tostring(eI))end end task.wait(5)end end)end if cJ then local ed=cH[13]a8(ed,'Archive','Toutes les donn\u{e9}es du jeu \u{2014} visible seulement par toi.')
local ee=a6(ed,96,348)j('UIListLayout',ee,{Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder})ee.AutomaticCanvasSize=Enum.AutomaticSize.Y local ef=0
local function eg()for eh,ei in ee:GetChildren()do if ei:IsA('GuiObject')then ei:Destroy()end end ef=0 end local function eh(ei)ef+=1 local ej=w(ee,0,0,478,28,
ei,o,15)ej.LayoutOrder=ef ej.FontFace=l.serif ej.Size=n(478,28)end local function ei(ej,ek,el)ef+=1 local em=t(ee,0,0,478,24,'141A2C')em.LayoutOrder=ef em.Size=
n(478,24)w(em,10,0,300,24,ej,q,12)if ek then a4(em,250,0,218,24,ek,el or cA,12)end return em end local ej for ek,el in d:GetDescendants()do if el:IsA(
'ModuleScript')and el.Name=='StringUtils'then local em,en=pcall(require,el)if em then ej=en break end end end local function ek(el)if ej then local em,en=pcall(
function()return ej:abbreviate(el)end)if em then return en end end return ac(el)end local el={mode=1,room=nil}local em={}for en,eo in require(ad.Zones).
Directory do for ep,eq in eo.Spawners or{}do if eq.EnemyId then em[tostring(eq.EnemyId)]=en end end end local en={{'Ennemis',function()local en={}for eo,ep in
require(ad.Enemies).Directory do local eq=em[eo]or'autre'en[eq]=en[eq]or{}table.insert(en[eq],{id=eo,e=ep})end for eo,ep in en do eh('Ennemis \u{b7} '..eo)table
.sort(ep,function(eq,er)return(eq.e.MaxHealth or 0)<(er.e.MaxHealth or 0)end)for eq,er in ep do ei((er.e.DisplayName or er.id)..'  \u{b7}  '..tostring(er.e.
Difficulty or''),ek(er.e.MaxHealth or 0)..' PV')end end end},{'Champions',function()for en,eo in require(ad.Player.ChampionsGachaConfig).Zones do eh(
'Champions \u{b7} '..en)for ep,eq in eo.Champions or{}do local er=eq.Drop if er then ei((er.Name or er.Id)..'  \u{b7}  '..tostring(eq.Rarity and eq.Rarity.Name)
,'x'..tostring(er.Multiplier))end end end end},{'Raids & Donjons',function()local en=require(ad:FindFirstChild('Dungeon',true))local eo={{n='Frooze',m=require(
ad:FindFirstChild('Raid',true)),kind='wave'},{n='No\u{eb}l',m=require(ad:FindFirstChild('ChristmasRaid',true)),kind='wave'},{n='Easy',m=en,phase=en.PHASES[1],
kind='room'},{n='Medium',m=en,phase=en.PHASES[2],kind='room'},{n='Hard',m=en,phase=en.PHASES[3],kind='room'}}local function ep()eg()local eq=eo[el.mode]local er
=eq.kind=='wave'and eq.m.WAVE_COUNT or eq.m.ROOM_AMOUNT if not el.room or el.room>er then el.room=er end ef+=1 local es=t(ee,0,0,478,32,'0E1322')es.LayoutOrder=
ef es.Size=n(478,32)es.BackgroundTransparency=1 for et,eu in eo do local ev=x(es,(et-1)*96,0,92,eu.n,function()el.mode=et el.room=nil ep()end)ev.TextSize=12 a5(
ev,et==el.mode)end ef+=1 local et=t(ee,0,0,478,34,'141A2C')et.LayoutOrder=ef et.Size=n(478,34)w(et,12,0,160,34,(eq.kind=='wave'and'Vague'or'Room')..'  '..el.
room..' / '..er,q,14)local function eu(ev)el.room=math.clamp(el.room+ev,1,er)ep()end x(et,250,3,34,'\u{2212}',function()eu(-1)end)x(et,288,3,46,'-10',function()
eu(-10)end)x(et,338,3,46,'+10',function()eu(10)end)x(et,388,3,34,'+',function()eu(1)end)x(et,426,3,46,'Max',function()el.room=er ep()end)eh((eq.kind=='wave'and
'Vague 'or'Room ')..el.room..'  \u{b7}  Mob et Boss par joueurs')for ev=1,12 do ef+=1 local ew=t(ee,0,0,478,24,'141A2C')ew.LayoutOrder=ef ew.Size=n(478,24)w(ew,
10,0,66,24,ev..' j',q,12)local ex,ey,ez=pcall(function()local ex=eq.kind=='wave'and eq.m.GetWaveEnemyHealth(el.room)or eq.m.GetRoomEnemyHealth(eq.phase,el.room)
local ey=eq.m.GetPartyHealthMultiplier(ev)return ex*ey,ex*eq.m.GetBossHealthMultiplier(el.room)*ey end)if ex then w(ew,80,0,190,24,'Mob  '..ek(ey),r,12)a4(ew,
285,0,183,24,'Boss  '..ek(ez),o,12)else a4(ew,80,0,388,24,'\u{2014}',r,12)end end end ep()end},{'Titres',function()eh('Titres')for en,eo in(require(ad.Titles).
Directory or{})do ei(type(eo)=='table'and(eo.DisplayName or en)or tostring(eo),tostring(en),p)end end}}local eo={}for ep,eq in en do eo[ep]=x(ed,(ep-1)*120,56,
114,eq[1],function()for er,es in eo do a5(es,er==ep)end eg()eq[2]()ee.CanvasPosition=Vector2.zero end)eo[ep].TextSize=12 end a5(eo[1],true)en[1][2]()end local 
function ed(ee)if a3==8 then for ef,eg in di do eg.here.Visible=ee.zone==eg.key if eg.g then local eh,ei=0,0 for ej in eg.g.Items do ei+=1 if((ee.GachaOwned or{
})[eg.id]or{})[ej]then eh+=1 end end eg.owned.Text=eh..' / '..ei eg.tile.Text=eg.g.DisplayName..'    \u{b7}    '..eh..' / '..ei..' obtenus    \u{203a}'local ej=
eg.g.Cost local ek=ee.Inventory.Items[ej.SubType]or 0 local el=require(ad.Items).Directory[ej.SubType]eg.status.Text=ac(ek)..' '..(el and el.DisplayName or ej.
SubType)..'   \u{b7}   '..ej.Amount..' par tirage'else eg.status.Text='Voir les syst\u{e8}mes de la zone'end end elseif a3==7 then dq.draw(ee)elseif a3==9 then
l.drawGames(ee)elseif a3==11 then l.drawAuto(ee)elseif a3==12 then l.drawSummon(ee)elseif a3==14 then l.drawMerchant(ee)elseif a3==15 then l.drawProg(ee)end end
local ee={}local function ef()cP:ClearAllChildren()local eg=cM.Text:lower()local eh=0 local function ei(ej,ek)if eh>=7 or not ej:lower():find(eg,1,true)then
return end x(cP,8,7+eh*34,344,ej,function()cM.Text=''cP.Visible=false ek()end)eh+=1 end if eg~=''then for ej,ek in cG do ei(ek,function()bi(ej)end)end for ej,ek
in di do ei(ek.c.DisplayName..(ek.g and'  \u{b7}  '..ek.g.DisplayName or''),function()bi(8)dh.CanvasPosition=Vector2.new(0,(ej-1)*141)end)end ei(
'Apparence et th\u{e8}mes',function()bi(6)l.switch(true)end)ei('R\u{e9}glages  \u{b7}  Mode anonyme et raccourci',function()bi(6)end)end if eh==0 and eg~=''then
w(cP,12,4,330,35,'Aucun r\u{e9}sultat',r,14)eh=1 end cP.Size=n(360,13+eh*34)cP.Visible=eh>0 end cM:GetPropertyChangedSignal('Text'):Connect(ef)local eg=-3
function l.tick(eh,ei)if not cD.Visible then return end cV.Text=k.anon and'Joueur priv\u{e9}'or'@'..b.Name cU.Image=k.anon and''or aM if eh-eg>=0.8 then eg=eh
local ej=e:get()cX.Text=tostring(ej.zone)cY.Text=string.format('%02d:%02d:%02d',ei//3600,ei//60%60,ei%60)cW.Text=bQ.Text..' Power'ed(ej)end end local eh=l.
onPage l.onPage=function()eg=-3 cM.Text=''eh()cV.Text=k.anon and'Joueur priv\u{e9}'or'@'..b.Name cU.Image=k.anon and''or aM end local function ei(ej)if ej:IsA(
'TextButton')and not ej:IsDescendantOf(da)and not ej:IsDescendantOf(cE)and not ej:IsDescendantOf(cP)then ej.Activated:Connect(function()if ej.Text~=''then c2(2,
ej.Text:sub(1,40))end end)end end for ej,ek in s:GetDescendants()do ei(ek)end _(s.DescendantAdded,ei)c2(3,'Interface charg\u{e9}e')end l.workspace()l.style()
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