-- Lootora Kaitun V4 v5.2 | Original Attack + Group4 | Training Anti-Freeze Tab v6 | Attack cap 0.20s (5/s)

local
 Qs=false 
do
 
local
 jx=(type(getgenv)== "function" and getgenv())or _G 
local
 JW=(type(shared)== "table" and shared)or _G 
local
 C3=(jx.__LootoraFromTeleport==true)or(_G.__LootoraFromTeleport==true)jx.__LootoraFromTeleport=nil _G.__LootoraFromTeleport=nil 
local
 zs=nil for ii,uO in ipairs({jx,_G,JW})
do
 if type(uO)== "table" 
then
 
local
 kQ=(type(uO.config)== "table" and uO.config)or(type(uO.Config)== "table" and uO.Config)or nil if kQ and not kQ.__LootoraDefaultGenerated 
then
 zs=kQ break 
end
 
end
 
end
 Qs=(not C3)and(type(zs)== "table" )if zs 
then
 jx.config=zs _G.config=zs 
end
 jx.config=jx.config or{__LootoraDefaultGenerated=true,Language= "vi" ,Enabled=true,[ "Auto Load" ]=true,FPS= 60 ,TweenSpeed= 200 ,Team= "Marines" ,AutoTrial=true,AutoUpgradeRace=true,HelpGhoulV3=false,Main={Account={ "" },Tier= 6 ,Gear= "A-B-A" ,},Help={Account={ "" , "" },Reset=true},Fruit={Random=false,Store=false},Webhook={Enabled=false,Url= "" ,PingMode= "Kh\195\180ng ping" ,UserId= "" },trainingAreas= "Bone" ,HopNear=false,HopFullMoon=true,}
end
 if not game:IsLoaded()
then
 game.Loaded:Wait()
end
 
local
 WF=game:GetService( "Players" )
local
 Wu=game:GetService( "ReplicatedStorage" )
local
 D6=game:GetService( "RunService" )
local
 sY=game:GetService( "TeleportService" )
local
 th=game:GetService( "HttpService" )
local
 Mo=game:GetService( "Lighting" )
local
 Bh=game:GetService( "CollectionService" )
local
 Z5=game:GetService( "TweenService" )
local
 tG=game:GetService( "UserInputService" )
local
 jQ=WF.LocalPlayer while not jQ 
do
 WF.PlayerAdded:Wait()jQ=WF.LocalPlayer 
end
 
local
 Sz=(type(getgenv)== "function" and getgenv())or _G 
local
 yw=(type(shared)== "table" and shared)or _G 
local
 
function
 Wr(a2)
local
 oY={}if type(gethui)== "function" 
then
 
local
 XA,fZ=pcall(gethui)if XA and fZ 
then
 table.insert(oY,fZ)
end
 
end
 
local
 Zs,BS=pcall(game.GetService,game, "CoreGui" )if Zs and BS 
then
 table.insert(oY,BS)
end
 
local
 lN=jQ:FindFirstChildOfClass( "PlayerGui" )if lN 
then
 table.insert(oY,lN)
end
 for sf,bj in ipairs(oY)
do
 pcall(
function
()for ve,lQ in ipairs(bj:GetChildren())
do
 if lQ~=a2 and lQ.Name== "LootoraKaitunV4_UI" 
then
 pcall(lQ.Destroy,lQ)
end
 
end
 
end
)
end
 
end
 for YR,y5 in ipairs({Sz,_G,yw})
do
 if type(y5)== "table" and type(y5 .__LootoraKaitunV4Cleanup)== "function" 
then
 pcall(y5 .__LootoraKaitunV4Cleanup)
end
 
end
 Wr(nil)
local
 fg=tostring(os.clock()).. "_" ..tostring(math.random( 100000 , 999999 ))Sz.__LootoraKaitunV4Token=fg _G.__LootoraKaitunV4Token=fg yw.__LootoraKaitunV4Token=fg 
local
 ms={}
local
 S1 
local
 
function
 OG(sF)if sF 
then
 if#ms>= 96 
then
 
local
 w= 1 for r= 1 ,#ms 
do
 
local
 c=ms[r]if c and c.Connected~=false 
then
 ms[w]=c w=w+ 1 
end
 
end
 for r=w,#ms 
do
 ms[r]=nil 
end
 
end
 table.insert(ms,sF)
end
 
return
 sF 
end
 
local
 
function
 q4()
return
 Sz.__LootoraKaitunV4Token==fg and _G.__LootoraKaitunV4Token==fg and yw.__LootoraKaitunV4Token==fg 
end
 
local
 HS= "https://raw.githubusercontent.com/ntduong16042009-oss/Lootora/refs/heads/main/LootoraKaitunV4.lua" 
local
 aE= "LootoraKaitunV4" 
local
 HA=aE.. "/sync_state.json" 
local
 Bt=aE.. "/done_mains.json" 
local
 PY=aE.. "/joined_servers_" ..tostring(jQ.Name).. ".json" 
local
 iQ=aE.. "/lever_" ..tostring(jQ.Name).. ".json" 
local
 pX=aE.. "/config_" ..tostring(jQ.Name).. ".json" 
local
 sc=aE.. "/vm_boot_cache.lua" 
local
 RG=aE.. "/loader_url.txt" 
local
 UO=aE.. "/v3_" ..tostring(jQ.Name).. ".json" 
local
 z0=aE.. "/force_fm_" ..tostring(jQ.Name).. ".json" 
local
 
function
 CO(KJ)
local
 RJ={Language= "vi" ,Enabled=true,[ "Auto Load" ]=true,FPS= 60 ,TweenSpeed= 200 ,Team= "Marines" ,AutoTrial=true,AutoUpgradeRace=true,HelpGhoulV3=false,Main={Account={ "" },Tier= 6 ,Gear= "A-B-A" },Help={Account={ "" , "" },Reset=true},Fruit={Random=false,Store=false},Webhook={Enabled=false,Url= "" ,PingMode= "Kh\195\180ng ping" ,UserId= "" },trainingAreas= "Bone" ,HopNear=false,HopFullMoon=true,}if type(KJ)~= "table" 
then
 
return
 RJ 
end
 for o6,zu in pairs(KJ)
do
 if type(zu)== "table" and type(RJ[o6])== "table" 
then
 for b3,J1 in pairs(zu)
do
 RJ[o6][b3]=J1 
end
 
else
 RJ[o6]=zu 
end
 
end
 RJ.TweenSpeed=math.clamp(tonumber(RJ.TweenSpeed)or  200 , 50 , 200 )RJ.FPS=tonumber(RJ.FPS)or  60 
do
 
local
 SY=string.lower(tostring(RJ.Team or  "Marines" ))if string.find(SY, "pirate" , 1 ,true)or string.find(SY, "tac" , 1 ,true)or string.find(SY, "t\225\186\183c" , 1 ,true)
then
 RJ.Team= "Pirates" 
else
 RJ.Team= "Marines" 
end
 
end
 RJ.Main.Tier=math.clamp(tonumber(RJ.Main.Tier)or  6 , 1 , 6 )RJ.Main.Gear=tostring(RJ.Main.Gear or  "A-B-A" )
return
 RJ 
end
 Sz.__LootoraRamFS=type(Sz.__LootoraRamFS)== "table" and Sz.__LootoraRamFS or{}
 Sz.__LootoraFsMeta=type(Sz.__LootoraFsMeta)== "table" and Sz.__LootoraFsMeta or{ReadAt={},MissAt={},FolderOk=false}
local
 
function
 P1(Qy)if type(isfile)~= "function" 
then
 
return
 false 
end
 
local
 f4,es=pcall(isfile,Qy)
return
 f4 and es==true 
end
 
local
 
function
 Ne()if Sz.__LootoraFsMeta.FolderOk 
then
 
return
 
end
 if type(isfolder)== "function" and type(makefolder)== "function" 
then
 
local
 OY,xA=pcall(isfolder,aE)if not(OY and xA==true)
then
 pcall(makefolder,aE)
end
 Sz.__LootoraFsMeta.FolderOk=true 
end
 
end
 Ne()if type(delfile)== "function" and P1(aE.. "/script_cache.lua" )
then
 pcall(delfile,aE.. "/script_cache.lua" )
end
 
local
 
function
 l3(le)
local
 fm=Sz.__LootoraFsMeta 
local
 nw=os.clock()
local
 pn=tostring(jQ.Name or  "" )
local
 tt=(pn~= "" and string.find(tostring(le or  "" ),pn, 1 ,true)~=nil)and 12.0 or 2.5 
local
 VL=nil 
local
 cS=Sz.__LootoraRamFS[le]if type(cS)== "string" and cS~= "" and fm.ReadAt[le]and(nw-fm.ReadAt[le])<tt 
then
 VL=cS 
elseif
 cS==nil and fm.MissAt[le]and(nw-fm.MissAt[le])<tt 
then
 
return
 nil 
else
 if type(readfile)== "function" and P1(le)
then
 
local
 p6,Lb=pcall(readfile,le)if p6 and type(Lb)== "string" and Lb~= "" 
then
 VL=Lb Sz.__LootoraRamFS[le]=Lb fm.ReadAt[le]=nw fm.MissAt[le]=nil 
end
 
else
 fm.MissAt[le]=nw 
end
 if not VL and type(cS)== "string" and cS~= "" 
then
 VL=cS fm.ReadAt[le]=nw 
end
 
end
 if type(VL)== "string" and VL~= "" 
then
 
local
 pJ,Of=pcall(th.JSONDecode,th,VL)if pJ and type(Of)== "table" 
then
 
return
 Of 
end
 
end
 
return
 nil 
end
 
local
 
function
 Qr(Qv,xP)
local
 Ee,Mp=pcall(th.JSONEncode,th,xP)if not(Ee and type(Mp)== "string" )
then
 
return
 false 
end
 
local
 pv=Sz.__LootoraRamFS[Qv]
local
 fm=Sz.__LootoraFsMeta Sz.__LootoraRamFS[Qv]=Mp fm.ReadAt[Qv]=os.clock()fm.MissAt[Qv]=nil if pv~=Mp and type(writefile)== "function" 
then
 Ne()pcall(writefile,Qv,Mp)
end
 
return
 true 
end
 
do
 
local
 
function
 Uu(EP)if type(EP)~= "table" 
then
 
return
 false 
end
 if type(EP.SyncKey)== "string" and EP.SyncKey:gsub( "%s+" , "" )~= "" 
then
 
return
 true 
end
 for pB,jS in ipairs({EP.Main,EP.Help})
do
 
local
 L1=type(jS)== "table" and jS.Account or nil if type(L1)== "string" and L1:gsub( "%s+" , "" )~= "" 
then
 
return
 true 
elseif
 type(L1)== "table" 
then
 for QY,pb in ipairs(L1)
do
 
local
 PS=tostring(pb or  "" ):gsub( "%s+" , "" ):lower()if PS~= "" and PS~= "tenaccmain" and PS~= "tenacchelp1" and PS~= "tenacchelp2" 
then
 
return
 true 
end
 
end
 
end
 
end
 
return
 false 
end
 
local
 v3=l3(pX)if(not Qs)or type(Sz.config)~= "table" or(not Uu(Sz.config)and Uu(v3))
then
 if type(v3)== "table" 
then
 Sz.config=v3 
end
 
end
 
end
 
local
 ry=CO(Sz.config)ry.__LootoraDefaultGenerated=nil Sz.config=ry _G.config=ry Qr(pX,ry)if type(setfpscap)== "function" and ry.FPS and ry.FPS> 0 
then
 pcall(setfpscap,ry.FPS)
end
 
local
 
function
 cp()
return
 string.lower(tostring(ry.Language or  "vi" ))~= "en" 
end
 
local
 
function
 DO(Zi,Pz)
return
 cp()and Zi or Pz 
end
 
local
 t7 
do
 
local
 LR=nil 
local
 
function
 og()
local
 Hs=false pcall(
function
()
local
 jT=game:GetService( "VirtualUser" )if jT 
then
 jT:CaptureController()
local
 cv=workspace.CurrentCamera 
local
 ZK=(cv and cv.CFrame)or CFrame.identity pcall(jT.ClickButton2,jT,Vector2 .zero,ZK)pcall(jT.Button2Down,jT,Vector2 .zero,ZK)task.wait(0.1)
local
 kf=workspace.CurrentCamera pcall(jT.Button2Up,jT,Vector2 .zero,(kf and kf.CFrame)or ZK)Hs=true 
end
 
end
)if not Hs 
then
 pcall(
function
()
local
 JS=game:GetService( "VirtualInputManager" )if JS and JS.SendMouseMoveEvent 
then
 JS:SendMouseMoveEvent( 1 , 1 ,game)
end
 
end
)
end
 
end
 
local
 
function
 kU()if type(getconnections)~= "function" 
then
 
return
 
end
 pcall(
function
()for k3,rX in ipairs(getconnections(jQ.Idled))
do
 if rX~=LR 
then
 
local
 Kk=false if type(isexecutorclosure)== "function" and type(rX.Function)== "function" 
then
 
local
 AL,IV=pcall(isexecutorclosure,rX.Function)Kk=(AL and IV==true)
end
 if not Kk 
then
 if type(rX.Disable)== "function" 
then
 pcall(rX.Disable,rX)
elseif
 type(rX.Disconnect)== "function" 
then
 pcall(rX.Disconnect,rX)
end
 
end
 
end
 
end
 
end
)
end
 kU()LR=OG(jQ.Idled:Connect(
function
()kU()task.spawn(og)
end
))task.spawn(
function
()while q4()and jQ.Parent 
do
 task.wait( 180 )if not q4()or not jQ.Parent 
then
 break 
end
 kU()og()
end
 
end
)
local
 P6= 0 t7=
function
(preserveV4)
if preserveV4 then return end
local
 Qe=os.clock()if Qe-P6< 18 
then
 
return
 
end
 P6=Qe if type(sethiddenproperty)== "function" 
then
 pcall(sethiddenproperty,jQ, "SimulationRadius" , 450 )
elseif
 type(setsimulationradius)== "function" 
then
 pcall(setsimulationradius, 450 , 450 )
end
 pcall(
function
()
local
 ag=Wu:FindFirstChild( "Assets" )
local
 gu=ag and ag:FindFirstChild( "GUI" )
local
 dc=gu and gu:FindFirstChild( "DamageCounter" )if dc and dc:IsA( "BillboardGui" )and dc.Enabled 
then
 dc.Enabled=false 
end
 
local
 pg=jQ:FindFirstChildOfClass( "PlayerGui" )
local
 nf=pg and pg:FindFirstChild( "Notifications" )
local
 nd=nf and nf:FindFirstChild( "DamageCounter" )if nd and nd:IsA( "GuiObject" )and nd.Visible 
then
 nd.Visible=false 
end
 -- During training never stop camera, animation tracks or destroy effect objects.
 if preserveV4 then return end
 
local
 ut=Wu:FindFirstChild( "Util" )
local
 cs=ut and ut:FindFirstChild( "CameraShaker" )if cs 
then
 
local
 okS,sk=pcall(require,cs)if okS and type(sk)== "table" and type(sk.Stop)== "function" 
then
 pcall(sk.Stop,sk)
end
 
end
 
local
 ch=jQ.Character 
local
 hm=ch and ch:FindFirstChildOfClass( "Humanoid" )
local
 am=hm and hm:FindFirstChildOfClass( "Animator" )if am 
then
 
local
 tr=am:GetPlayingAnimationTracks()if#tr> 12 
then
 for i= 7 ,#tr 
do
 pcall(tr[i].Stop,tr[i], 0 )
end
 
end
 
end
 
local
 wo=workspace:FindFirstChild( "_WorldOrigin" )if wo 
then
 for _,v in ipairs(wo:GetChildren())
do
 if v.Name== "DamageCounter" or v:IsA( "Sound" )
then
 pcall(v.Destroy,v)
end
 
end
 
end
 
local
 en=workspace:FindFirstChild( "Enemies" )if en 
then
 for _,m in ipairs(en:GetChildren())
do
 
local
 eh=m:FindFirstChildOfClass( "Humanoid" )if eh and eh.MaxHealth> 0 and eh.Health<= 0 
then
 pcall(m.Destroy,m)
end
 
end
 
end
 
end
)
 
end
 
end
 
local
 
function
 kX(CU,Ln)Ln=Ln or  0 
local
 ge=type(CU)if ge== "string" 
then
 
return
 string.format( "%q" ,CU)
elseif
 ge== "number" or ge== "boolean" 
then
 
return
 tostring(CU)
elseif
 ge== "table" and Ln< 5 
then
 
local
 it={}
local
 l6=true 
local
 ae= 0 for B3 in pairs(CU)
do
 ae=ae+ 1 if type(B3)~= "number" or B3< 1 or B3% 1 ~= 0 
then
 l6=false 
end
 
end
 if l6 and ae==#CU 
then
 for nv= 1 ,ae 
do
 table.insert(it,kX(CU[nv],Ln+ 1 ))
end
 
else
 for nm,pZ in pairs(CU)
do
 
local
 uI if type(nm)== "string" and string.match(nm, "^[%a_][%w_]*$" )
then
 uI=nm 
else
 uI= "[" ..kX(nm,Ln+ 1 ).. "]" 
end
 table.insert(it,uI.. "=" ..kX(pZ,Ln+ 1 ))
end
 
end
 
return
  "{" ..table.concat(it, "," ).. "}" 
end
 
return
  "nil" 
end
 
local
 x1,kI,fJ 
do
 
local
 hJ={Armed=false,LastPayload=nil,Teleporting=false,TeleportStartedAt= 0 ,}fJ=
function
()if not hJ.Teleporting 
then
 
return
 false 
end
 if(os.clock()-hJ.TeleportStartedAt)> 25 
then
 hJ.Teleporting=false 
return
 false 
end
 
return
 true 
end
 
local
 
function
 YF(h4)
local
 al=(tostring(h4 or  "" ):gsub( "^%s+" , "" ):gsub( "%s+$" , "" ))if al== "" 
then
 
return
  "" 
end
 al=al:gsub( "([%?&])v=[%w_%-]+&" , "%1" )al=al:gsub( "[%?&]v=[%w_%-]+$" , "" )
return
 al 
end
 
local
 
function
 Z2()
local
 kE=YF(Sz.LootoraKaitunV4Url)if kE~= "" and string.find(kE, "^https?://" )
then
 if type(writefile)== "function" 
then
 Ne()pcall(writefile,RG,kE)
end
 Sz.LootoraKaitunV4Url=kE 
return
 kE 
end
 if type(readfile)== "function" and P1(RG)
then
 
local
 xs,kF=pcall(readfile,RG)
local
 CH=xs and YF(kF)or  "" if CH~= "" and string.find(CH, "^https?://" )
then
 Sz.LootoraKaitunV4Url=CH 
return
 CH 
end
 
end
 Sz.LootoraKaitunV4Url=HS 
return
 HS 
end
 
local
 
function
 ED()
local
 Gd=(type(getgenv)== "function" and getgenv())or _G 
return
 queue_on_teleport or queueonteleport or request_queue_on_teleport or queue_on_tp or(syn and syn.queue_on_teleport)or(fluxus and fluxus.queue_on_teleport)or(delta and delta.queue_on_teleport)or(codex and codex.queue_on_teleport)or(arceus and arceus.queue_on_teleport)or(appleware and appleware.queue_on_teleport)or(cryptic and cryptic.queue_on_teleport)or(ronix and ronix.queue_on_teleport)or(hydrogen and hydrogen.queue_on_teleport)or(vegax and vegax.queue_on_teleport)or(wave and wave.queue_on_teleport)or(swift and swift.queue_on_teleport)or(solara and solara.queue_on_teleport)or(velocity and velocity.queue_on_teleport)or Gd.queue_on_teleport or Gd.queueonteleport or Gd.request_queue_on_teleport 
end
 
local
 
function
 Iz()
local
 LO=(type(getgenv)== "function" and getgenv())or _G 
return
 clearqueueonteleport or clear_teleport_queue or clearteleportqueue or(syn and syn.clear_queue_on_teleport)or(fluxus and fluxus.clear_queue_on_teleport)or(delta and delta.clear_queue_on_teleport)or(codex and codex.clear_queue_on_teleport)or(appleware and appleware.clear_queue_on_teleport)or(cryptic and cryptic.clear_queue_on_teleport)or(ronix and ronix.clear_queue_on_teleport)or LO.clearqueueonteleport or LO.clear_teleport_queue 
end
 
local
 SV=table.concat({ "-- __LootoraKaitunV4Boot" , "repeat task.wait(0.2) until game:IsLoaded() and game:GetService('Players') and game:GetService('Players').LocalPlayer" , "local _env = (type(getgenv) == 'function' and getgenv()) or _G" , "local _lk = tostring(game.PlaceId) .. ':' .. tostring(game.JobId)" , "if _env.__LootoraKaitunBootKey == _lk and type(_env.__LootoraKaitunBootAt) == 'number' and (os.time() - _env.__LootoraKaitunBootAt) < 8 then return end" , "_env.__LootoraKaitunBootKey = _lk" , "_env.__LootoraKaitunBootAt = os.time()" , "_env.__LootoraFromTeleport = true" , "_env.config = %s" , "_env.LootoraKaitunV4Url = %q" , "local _ld = loadstring or load" , "local function _comp(s)" , "    if type(s) ~= 'string' or #s < 1000 then return nil, 0 end" , "    local ok, fn = pcall(_ld, s)" , "    if ok and type(fn) == 'function' then" , "        return fn, tonumber(string.match(s, 'Build:%%s*(%%d+)')) or 0" , "    end" , "    return nil, 0" , "end" , "local _cFn, _cBuild = nil, 0" , "if type(isfile) == 'function' and type(readfile) == 'function' then" , "    local okF, ex = pcall(isfile, %q)" , "    if okF and ex == true then" , "        local okR, raw = pcall(readfile, %q)" , "        if okR then _cFn, _cBuild = _comp(raw) end" , "    end" , "end" , "local _u = _env.LootoraKaitunV4Url" , "local _sep = string.find(_u, '?', 1, true) and '&' or '?'" , "local _req = request or http_request or _env.request or _env.http_request or (syn and syn.request) or (http and http.request) or (fluxus and fluxus.request) or (delta and delta.request) or (codex and codex.request) or (appleware and appleware.request) or (arceus and arceus.request) or (cryptic and cryptic.request)" , "local _maxT = _cFn and 2 or 6" , "for _t = 1, _maxT do" , "    local _fu = _u .. _sep .. 'v=' .. tostring(os.time()) .. '_' .. tostring(_t)" , "    local _ok, _src = false, nil" , "    if type(_req) == 'function' then" , "        local rok, res = pcall(_req, { Url = _fu, Method = 'GET', Headers = { ['Cache-Control'] = 'no-cache, no-store', ['Pragma'] = 'no-cache' } })" , "        local rb = rok and type(res) == 'table' and (res.Body or res.body) or nil" , "        if type(rb) == 'string' and #rb > 1000 then _ok, _src = true, rb end" , "    end" , "    if not _ok then" , "        _ok, _src = pcall(game.HttpGet, game, _fu)" , "    end" , "    if _ok then" , "        local _rFn, _rBuild = _comp(_src)" , "        if _rFn and (not _cFn or _rBuild >= _cBuild) then _rFn(); return end" , "    end" , "    if _cFn and _t >= _maxT then _cFn(); return end" , "    task.wait(1.2)" , "end" , "if _cFn then _cFn() end" ,}, "\010" )
local
 
function
 FV()
local
 kD=Z2()
local
 Dl=string.format(SV,kX(ry),kD,sc,sc)Sz.__LootoraKaitunLoader=Dl 
return
 Dl 
end
 x1=
function
(jg)Qr(pX,ry)
local
 vu=Iz()if ry[ "Auto Load" ]==false 
then
 if type(vu)== "function" 
then
 pcall(vu)
end
 hJ.Armed=false hJ.LastPayload=nil 
return
 false 
end
 
local
 dx=ED()if type(dx)~= "function" 
then
 
return
 false 
end
 
local
 HK=FV()if hJ.Armed 
then
 if HK==hJ.LastPayload and not jg 
then
 
return
 true 
end
 if type(vu)~= "function" 
then
 
return
 true 
end
 pcall(vu)
elseif
 type(vu)== "function" 
then
 pcall(vu)
end
 
local
 UH=pcall(dx,HK)if UH 
then
 hJ.Armed=true hJ.LastPayload=HK 
return
 true 
end
 
return
 false 
end
 kI=
function
()Sz.__LootoraKaitunBootKey=nil Sz.__LootoraKaitunBootAt=nil x1(false)
end
 
local
 
function
 nt()hJ.Teleporting=false hJ.Armed=false hJ.LastPayload=nil task.delay(0.35,
function
()if q4()
then
 x1(true)
end
 
end
)
end
 Sz.__LootoraClearTpLock=nt Sz.__LootoraQueueKaitunTeleport=x1 task.defer(
function
()if q4()
then
 x1(true)
end
 
end
)OG(jQ.OnTeleport:Connect(
function
(v1)if v1==Enum.TeleportState.Started or v1==Enum.TeleportState.InProgress 
then
 Sz.__LootoraKaitunBootKey=nil Sz.__LootoraKaitunBootAt=nil hJ.Teleporting=true hJ.TeleportStartedAt=os.clock()Qr(pX,ry)if not hJ.Armed 
then
 x1(true)
end
 
elseif
 v1==Enum.TeleportState.Failed 
then
 nt()
end
 
end
))OG(sY.TeleportInitFailed:Connect(
function
()nt()
end
))
end
 
local
 
function
 jA(QF)
local
 hQ=tostring(QF or  "" )hQ=hQ:gsub( "\239\187\191" , "" ):gsub( "\194\160" , " " ):gsub( "\226\128[\139-\143]" , "" ):gsub( "[%c\034'`]" , " " ):gsub( "^%s+" , "" ):gsub( "%s+$" , "" )
local
 s5=string.match(hQ, "roblox%.com/users/(%d+)" )if s5 
then
 
return
 s5 
end
 if string.sub(hQ, 1 , 1 )== "@" and#hQ> 1 
then
 hQ=(string.sub(hQ, 2 ):gsub( "^%s+" , "" ))
end
 
return
 hQ 
end
 
local
 
function
 DS(MB)
return
 string.lower(jA(MB))
end
 
local
 
function
 lI(_Y)
local
 wE={}
local
 qw={}
local
 
function
 x9(P7)
local
 x4=jA(P7)if x4== "" 
then
 
return
 
end
 
local
 SG,DF=string.match(x4, "^(.-)%s*%(%s*@?([%w_]+)%s*%)$" )if DF and DF~= "" 
then
 
local
 Yk=string.lower(DF)if not qw[Yk]
then
 qw[Yk]=true table.insert(wE,DF)
end
 
local
 VD=jA(SG)
local
 ys=string.lower(VD)if VD~= "" and not qw[ys]
then
 qw[ys]=true table.insert(wE,VD)
end
 
return
 
end
 
local
 gL=string.lower(x4)if not qw[gL]
then
 qw[gL]=true table.insert(wE,x4)
end
 
end
 
local
 
function
 ex(ab)
local
 a7=tostring(ab or  "" )if string.find(a7, "[,;\013\010]" )
then
 for ck in string.gmatch(a7, "[^,;\013\010]+" )
do
 x9(ck)
end
 
else
 x9(a7)
end
 
end
 if type(_Y)== "table" 
then
 for A4,PM in ipairs(_Y)
do
 ex(PM)
end
 
elseif
 type(_Y)== "string" and _Y~= "" 
then
 ex(_Y)
end
 
return
 wE 
end
 
local
 ua=lI(ry.Main and ry.Main.Account)
local
 bT=lI(ry.Help and ry.Help.Account)
local
 
function
 kS(c2,DN,Le,Ik)
local
 fo=DS(DN)
local
 J4=DS(Le)
local
 ec=Ik and tostring(Ik)or((fo==DS(jQ.Name))and tostring(jQ.UserId)or  "" )for Qi,To in ipairs(c2)
do
 
local
 Pd=DS(To)if Pd~= "" and(Pd==fo or(J4~= "" and Pd==J4)or(ec~= "" and Pd==ec))
then
 
return
 true,Qi,To 
end
 
end
 
return
 false,nil,nil 
end
 
local
 CX,iq=kS(bT,jQ.Name,jQ.DisplayName)
local
 rx,If=kS(ua,jQ.Name,jQ.DisplayName)
local
 
function
 hs(yT)if#yT== 0 
then
 
return
 true 
end
 if#yT== 1 
then
 
local
 Cf=DS(yT[ 1 ])if Cf== "" or Cf== "tenaccmain" 
then
 
return
 true 
end
 
end
 
return
 false 
end
 
local
 r1= "IDLE" if CX 
then
 r1= "HELP" 
elseif
 rx 
then
 r1= "MAIN" 
elseif
 hs(ua)
then
 r1= "MAIN" If= 1 
else
 r1= "HELP" iq=(#bT< 2 )and(#bT+ 1 )or  2 if not kS(bT,jQ.Name,jQ.DisplayName)
then
 table.insert(bT,jQ.Name)
end
 
end
 
local
 
function
 Py(fb)if not fb or fb==jQ 
then
 
return
 true 
end
 if kS(ua,fb.Name,fb.DisplayName)
then
 
return
 true 
end
 if kS(bT,fb.Name,fb.DisplayName)
then
 
return
 true 
end
 
return
 false 
end
 
local
 
function
 WO(E6)
local
 dG={}
local
 ND={}for EA,TO in ipairs(WF:GetPlayers())
do
 if TO~=jQ 
then
 
local
 vY,SU=kS(bT,TO.Name,TO.DisplayName)if vY and(not E6 or(SU and SU<=E6))and not ND[TO]
then
 ND[TO]=true table.insert(dG,TO)
end
 
end
 
end
 
return
 dG 
end
 
local
 
function
 Vv()
    if D6:IsServer() 
then

        
return
 game.PrivateServerId ~= "" or game.PrivateServerOwnerId ~= 0
    
end

    
local
 explicit = ry.PrivateServer
    if type(explicit) == "boolean" 
then
 
return
 explicit 
end

    
return
 game:GetAttribute("IsPrivateServer") == true

end


local
 
function
 Pb(xw)
local
 gK={}for wq in string.gmatch(string.upper(tostring(xw or  "A-B-A" )), "[AB]" )
do
 table.insert(gK,wq== "A" and  "Alpha" or  "Omega" )
end
 
local
 bP={Gear1= "Omega" ,Gear2= "Alpha" ,Gear3= "Omega" ,Gear4= "Alpha" ,}if#gK>= 4 
then
 bP.Gear1=gK[ 1 ]bP.Gear2=gK[ 2 ]bP.Gear3=gK[ 3 ]bP.Gear4=gK[ 4 ]
elseif
#gK>= 1 
then
 bP.Gear1= "Omega" bP.Gear2=gK[ 1 ]or  "Alpha" bP.Gear3=gK[ 2 ]or  "Omega" bP.Gear4=gK[ 3 ]or bP.Gear2 
end
 
return
 bP 
end
 
local
 AW=Pb(ry.Main and ry.Main.Gear)
local
 xS,KP,RK,cV,tJ,Sl,U1 
local
 Mt={}
do
 
local
 yG= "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" 
local
 tI=aE.. "/lootora_logo_v2.png" 
local
 
function
 Fq(Hu)
local
 cW= "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/" 
local
 hH={}for fF= 1 ,#cW 
do
 hH[string.byte(cW,fF)]=fF- 1 
end
 
local
 As,fG={}, 0 
local
 O6,Wv= 0 , 0 for Fu= 1 ,#Hu 
do
 
local
 LX=string.byte(Hu,Fu)if LX== 61 
then
 break 
end
 
local
 K7=hH[LX]if K7~=nil 
then
 O6=O6* 64 +K7 Wv=Wv+ 6 if Wv>= 8 
then
 Wv=Wv- 8 
local
 CV= 2 ^Wv 
local
 eq=math.floor(O6/CV)% 256 O6=O6%CV fG=fG+ 1 As[fG]=string.char(eq)
end
 
end
 
end
 
return
 table.concat(As)
end
 
local
 
function
 In()
local
 DI=getcustomasset or getsynasset if type(DI)== "function" and type(writefile)== "function" 
then
 Ne()
local
 z6=true if P1(tI)and type(readfile)== "function" 
then
 
local
 Qc,K_=pcall(readfile,tI)if Qc and type(K_)== "string" and#K_> 1000 
then
 z6=false 
end
 
end
 if z6 
then
 pcall(
function
()writefile(tI,Fq(yG))
end
)
end
 
local
 r6,gN=pcall(DI,tI)if r6 and type(gN)== "string" and gN~= "" 
then
 
return
 gN 
end
 
end
 
return
 nil 
end
 
local
 Dv=In()U1=os.clock()xS={Status=DO( "\196\144ang kh\225\187\159i t\225\186\161o..." , "Initializing..." ),Phase= "INIT" ,CurrentTier= 0 ,GearCount= 0 ,RaceLevel= 0 ,LeverPulled=(l3(iQ)or{}).Done==true,TempleDoorOpen=false,JustCollectedBlueGear=false,LeverVerifiedInTemple=(l3(iQ)or{}).Done==true,StatusSynced=false,UpgradeCode=nil,UpgradeCount= 0 ,UpgradePrice= 0 ,TrialStarted=false,ResetDone=false,DoneAt=nil,FailAt=nil,CountAt= 0 ,MoonEndAt=nil,BlackScreen=false,LastWebhookAt= 0 ,WebhookStatus=(ry.Webhook and ry.Webhook.Enabled and ry.Webhook.Url~= "" )and DO( "\196\144ang b\225\186\173t (ch\225\187\137 b\195\161o khi xong m\225\187\145c)" , "Enabled (reports completed milestones only)" )or DO( "Ch\198\176a g\225\187\173i th\195\180ng b\195\161o" , "No notification sent yet" ),RerollTarget= "" ,AutoReroll=false,InputJobId= "" ,}KP={JoinJobId=
function
(ty)
end
,Rejoin=
function
()
end
,HopFullMoonNow=
function
()
end
,RandomFruitNow=
function
()
end
,BuyGhoul=
function
()
end
,BuyCyborg=
function
()
end
,}Wr(nil)RK=Instance.new( "ScreenGui" )RK.Name= "LootoraKaitunV4_UI" RK.ResetOnSpawn=false RK.IgnoreGuiInset=true RK.ZIndexBehavior=Enum.ZIndexBehavior.Sibling pcall(RK.SetAttribute,RK, "LootoraRunToken" ,fg)S1=
function
()for Et,Iv in ipairs(ms)
do
 pcall(
function
()Iv:Disconnect()
end
)
end
 table.clear(ms)if RK 
then
 pcall(RK.Destroy,RK)
end
 
end
 Sz.__LootoraKaitunV4Cleanup=S1 _G.__LootoraKaitunV4Cleanup=S1 yw.__LootoraKaitunV4Cleanup=S1 
do
 
local
 ID=false 
local
 
function
 WA(jD)if not jD 
then
 
return
 false 
end
 
local
 GJ=pcall(
function
()RK.Parent=jD 
end
)
return
 GJ and RK.Parent==jD 
end
 if type(gethui)== "function" 
then
 
local
 V3,Rz=pcall(gethui)if V3 and Rz 
then
 ID=WA(Rz)
end
 
end
 if not ID 
then
 
local
 Zw,R2=pcall(game.GetService,game, "CoreGui" )if Zw and R2 
then
 ID=WA(R2)
end
 
end
 if not ID 
then
 
local
 VH=jQ:FindFirstChildOfClass( "PlayerGui" )or jQ:WaitForChild( "PlayerGui" , 20 )WA(VH)
end
 Wr(RK)
end
 task.spawn(
function
()while q4()
do
 Wr(RK)task.wait(12.0)
end
 pcall(S1)
end
)
local
 
function
 m8(YK,T9,UE)
local
 Cg=Instance.new(YK)for gw,IC in pairs(T9 or{})
do
 Cg[gw]=IC 
end
 if UE 
then
 Cg.Parent=UE 
end
 
return
 Cg 
end
 
local
 
function
 Mn(DM,rj)
return
 m8( "UICorner" ,{CornerRadius=UDim.new( 0 ,rj or  8 )},DM)
end
 
local
 
function
 V9(Po,UI,CE,DC)
return
 m8( "UIStroke" ,{Color=UI or Color3 .fromRGB( 72 , 78 , 94 ),Thickness=CE or  1 ,Transparency=DC or 0.45,ApplyStrokeMode=Enum.ApplyStrokeMode.Border,},Po)
end
 
local
 
function
 ix(VK,_b,mP)if Dv 
then
 
local
 Jl=m8( "ImageLabel" ,{Size=UDim2 .fromScale( 1 , 1 ),BackgroundTransparency= 1 ,Image=Dv,ScaleType=Enum.ScaleType.Fit,ZIndex=_b,},VK)Mn(Jl,mP or  10 )
return
 Jl 
else
 
local
 aN=m8( "TextLabel" ,{Size=UDim2 .fromScale( 1 , 1 ),BackgroundTransparency= 1 ,Font=Enum.Font.GothamBlack,Text= "L" ,TextSize= 20 ,TextColor3=Color3 .fromRGB( 235 , 242 , 255 ),ZIndex=_b,},VK)
local
 lY=m8( "TextLabel" ,{Size=UDim2 .fromOffset( 14 , 14 ),Position=UDim2 .new( 1 ,- 15 , 0 , 2 ),BackgroundTransparency= 1 ,Font=Enum.Font.GothamBold,Text= "\226\156\166" ,TextSize= 11 ,TextColor3=Color3 .fromRGB( 167 , 139 , 250 ),ZIndex=_b+ 1 ,},VK)
return
 aN,lY 
end
 
end
 
local
 
function
 hi(sC,NK,gy)
local
 VV=false 
local
 oC=nil 
local
 ZM=nil 
local
 sH=nil 
local
 BJ= 0 OG(sC.InputBegan:Connect(
function
(yk)if not q4()
then
 pcall(S1)
return
 
end
 if yk.UserInputType==Enum.UserInputType.MouseButton1 or yk.UserInputType==Enum.UserInputType.Touch 
then
 if VV 
then
 
return
 
end
 VV=true ZM=yk.Position sH=NK.Position BJ= 0 
local
 wS=nil wS=(yk.Changed:Connect(
function
()if yk.UserInputState==Enum.UserInputState.End 
then
 if wS 
then
 pcall(
function
()wS:Disconnect()
end
)wS=nil 
end
 
local
 Ev=VV VV=false if not q4()
then
 pcall(S1)
return
 
end
 if Ev and gy and ZM and BJ< 10 and(yk.Position-ZM).Magnitude< 10 
then
 gy()
end
 
end
 
end
))
end
 
end
))OG(sC.InputChanged:Connect(
function
(AH)if AH.UserInputType==Enum.UserInputType.MouseMovement or AH.UserInputType==Enum.UserInputType.Touch 
then
 oC=AH 
end
 
end
))OG(tG.InputChanged:Connect(
function
(T8)if VV and T8==oC and ZM and sH 
then
 
local
 mO=T8 .Position-ZM if mO.Magnitude>BJ 
then
 BJ=mO.Magnitude 
end
 NK.Position=UDim2 .new(sH.X.Scale,sH.X.Offset+mO.X,sH.Y.Scale,sH.Y.Offset+mO.Y)
end
 
end
))
end
 
local
 vB=m8( "Frame" ,{Name= "LootoraStatusBanner" ,AnchorPoint=Vector2 .new(0.5, 0 ),Position=UDim2 .new(0.5, 0 , 0 , 9 ),Size=UDim2 .fromOffset( 304 , 62 ),BackgroundColor3=Color3 .fromRGB( 9 , 13 , 22 ),BackgroundTransparency=0.08,BorderSizePixel= 0 ,ZIndex= 30 ,},RK)Mn(vB, 12 )V9(vB,Color3 .fromRGB( 56 , 172 , 255 ),1.4,0.15)
local
 Vb=m8( "TextLabel" ,{Position=UDim2 .fromOffset( 14 , 7 ),Size=UDim2 .new( 1 ,- 72 , 0 , 16 ),BackgroundTransparency= 1 ,Font=Enum.Font.GothamBold,TextSize= 13 ,TextColor3=Color3 .fromRGB( 76 , 194 , 255 ),TextXAlignment=Enum.TextXAlignment.Left,Text= "Lootora Kaitun V4" ,ZIndex= 31 ,},vB)
local
 bX=m8( "TextButton" ,{Position=UDim2 .fromOffset( 14 , 23 ),Size=UDim2 .new( 1 ,- 72 , 0 , 14 ),BackgroundTransparency= 1 ,BorderSizePixel= 0 ,AutoButtonColor=false,Font=Enum.Font.GothamBold,TextSize= 10 ,TextColor3=Color3 .fromRGB( 115 , 162 , 220 ),TextXAlignment=Enum.TextXAlignment.Left,Text= "https://discord.gg/bwZ5H67KSv" ,ZIndex= 32 ,},vB)OG(bX.MouseButton1Click:Connect(
function
()
local
 P5=setclipboard or toclipboard if type(P5)== "function" 
then
 pcall(P5, "https://discord.gg/bwZ5H67KSv" )
end
 
end
))
local
 JR=m8( "TextLabel" ,{Position=UDim2 .fromOffset( 14 , 38 ),Size=UDim2 .new( 1 ,- 72 , 0 , 17 ),BackgroundTransparency= 1 ,Font=Enum.Font.GothamBold,TextSize= 12 ,TextColor3=Color3 .fromRGB( 244 , 247 , 255 ),TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,Text=DO( "Tr\225\186\161ng th\195\161i : " , "Status : " )..xS.Status,ZIndex= 31 ,},vB)
local
 mZ=m8( "Frame" ,{AnchorPoint=Vector2 .new( 1 ,0.5),Position=UDim2 .new( 1 ,- 11 ,0.5, 0 ),Size=UDim2 .fromOffset( 40 , 40 ),BackgroundColor3=Color3 .fromRGB( 13 , 18 , 32 ),BorderSizePixel= 0 ,ZIndex= 31 ,},vB)Mn(mZ, 9 )V9(mZ,Color3 .fromRGB( 76 , 194 , 255 ),1.3,0.15)ix(mZ, 32 , 9 )hi(vB,vB,nil)
local
 gb=Color3 .fromRGB( 76 , 194 , 255 )
local
 oI=Vector2 .new( 576 , 344 )
local
 pa=Vector2 .new( 650 , 392 )
local
 wD=false 
local
 Di=m8( "Frame" ,{Name= "LootoraMainWindow" ,AnchorPoint=Vector2 .new(0.5,0.5),Position=UDim2 .new(0.5, 0 ,0.53, 0 ),Size=UDim2 .fromOffset(oI.X,oI.Y),BackgroundColor3=Color3 .fromRGB( 23 , 25 , 31 ),BackgroundTransparency=0.08,BorderSizePixel= 0 ,ZIndex= 15 ,},RK)Mn(Di, 9 )V9(Di,Color3 .fromRGB( 75 , 82 , 98 ), 1 ,0.35)
local
 mc=m8( "UIScale" ,{Scale= 1 },Di)
local
 Sm=m8( "UIScale" ,{Scale= 1 },vB)
local
 
function
 Li()
local
 Se=workspace.CurrentCamera 
local
 nV=(Se and Se.ViewportSize)or Vector2 .new( 1280 , 720 )
local
 ct=wD and pa.X or oI.X 
local
 uz=wD and pa.Y or oI.Y 
local
 VA=(nV.X- 32 )/math.max(ct, 1 )
local
 PH=(nV.Y- 76 )/math.max(uz, 1 )mc.Scale=math.clamp(math.min(VA,PH, 1 ),0.65, 1 )Sm.Scale=math.clamp(nV.X/ 800 ,0.78, 1 )
end
 
do
 
local
 eP=nil 
local
 
function
 os()if eP 
then
 pcall(
function
()eP:Disconnect()
end
)eP=nil 
end
 
local
 Xp=workspace.CurrentCamera if Xp 
then
 eP=OG(Xp:GetPropertyChangedSignal( "ViewportSize" ):Connect(Li))
end
 Li()
end
 os()OG(workspace:GetPropertyChangedSignal( "CurrentCamera" ):Connect(os))
end
 
local
 tk=m8( "Frame" ,{Size=UDim2 .new( 1 , 0 , 0 , 38 ),BackgroundTransparency= 1 ,ZIndex= 16 ,},Di)
local
 UT=m8( "Frame" ,{Position=UDim2 .fromOffset( 12 , 9 ),Size=UDim2 .fromOffset( 18 , 18 ),BackgroundColor3=Color3 .fromRGB( 14 , 18 , 30 ),BorderSizePixel= 0 ,ZIndex= 17 ,},tk)Mn(UT, 5 )ix(UT, 18 , 5 )
local
 y7=m8( "TextLabel" ,{Position=UDim2 .fromOffset( 36 , 0 ),Size=UDim2 .new( 1 ,- 150 , 1 , 0 ),BackgroundTransparency= 1 ,Font=Enum.Font.GothamMedium,RichText=true,TextSize= 13 ,TextColor3=Color3 .fromRGB( 242 , 245 , 250 ),TextXAlignment=Enum.TextXAlignment.Left,Text= "Lootora Kaitun V4  <font color=\034#8C95A8\034>by Lootora</font>" ,ZIndex= 17 ,},tk)hi(tk,Di,nil)
local
 
function
 Vx(EK,su,_D,mg)
local
 vS=m8( "TextButton" ,{AnchorPoint=Vector2 .new( 1 ,0.5),Position=UDim2 .new( 1 ,-su,0.5, 0 ),Size=UDim2 .fromOffset( 30 , 26 ),BackgroundColor3=Color3 .fromRGB( 45 , 49 , 60 ),BackgroundTransparency= 1 ,BorderSizePixel= 0 ,Font=Enum.Font.GothamMedium,TextSize=_D or  13 ,TextColor3=Color3 .fromRGB( 205 , 212 , 226 ),Text=EK,ZIndex= 18 ,},tk)Mn(vS, 6 )OG(vS.MouseEnter:Connect(
function
()vS.BackgroundTransparency=0.35 
end
))OG(vS.MouseLeave:Connect(
function
()vS.BackgroundTransparency= 1 
end
))OG(vS.MouseButton1Click:Connect(mg))
return
 vS 
end
 Vx( "\226\128\148" , 72 , 13 ,
function
()Di.Visible=false 
end
)Vx( "\226\150\161" , 40 , 13 ,
function
()wD=not wD 
local
 kJ=wD and pa or oI Z5:Create(Di,TweenInfo.new(0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Size=UDim2 .fromOffset(kJ.X,kJ.Y),}):Play()Li()
end
)Vx( "\226\156\149" , 8 , 13 ,
function
()Di.Visible=false 
end
)
local
 YI=m8( "TextButton" ,{Name= "LootoraMenuToggleIcon" ,Position=UDim2 .fromOffset( 16 , 76 ),Size=UDim2 .fromOffset( 48 , 48 ),BackgroundColor3=Color3 .fromRGB( 10 , 13 , 24 ),BorderSizePixel= 0 ,Text= "" ,AutoButtonColor=true,ZIndex= 40 ,},RK)Mn(YI, 12 )
local
 DU=V9(YI,Color3 .fromRGB( 112 , 128 , 255 ),1.7,0.12)ix(YI, 41 , 12 )
local
 bu= 0 
local
 
function
 cd()if not q4()
then
 pcall(S1)
return
 
end
 
local
 q0=os.clock()if(q0-bu)<0.22 
then
 
return
 
end
 bu=q0 Wr(RK)Di.Visible=not Di.Visible DU.Color=Di.Visible and Color3 .fromRGB( 76 , 194 , 255 )or Color3 .fromRGB( 138 , 92 , 255 )
end
 hi(YI,YI,cd)
local
 s9=m8( "Frame" ,{Position=UDim2 .fromOffset( 8 , 42 ),Size=UDim2 .new( 0 , 156 , 1 ,- 50 ),BackgroundTransparency= 1 ,ZIndex= 16 ,},Di)m8( "UIListLayout" ,{Padding=UDim.new( 0 , 4 ),SortOrder=Enum.SortOrder.LayoutOrder,},s9)
local
 zb=m8( "Frame" ,{Position=UDim2 .fromOffset( 174 , 40 ),Size=UDim2 .new( 1 ,- 186 , 1 ,- 48 ),BackgroundTransparency= 1 ,ZIndex= 16 ,},Di)
local
 rd=m8( "TextLabel" ,{Position=UDim2 .fromOffset( 2 , 0 ),Size=UDim2 .new( 1 ,- 4 , 0 , 28 ),BackgroundTransparency= 1 ,Font=Enum.Font.GothamBold,TextSize= 20 ,TextColor3=Color3 .fromRGB( 245 , 247 , 252 ),TextXAlignment=Enum.TextXAlignment.Left,Text= "" ,ZIndex= 17 ,},zb)
local
 
function
 tP(Nn,zm)
local
 UX=m8( "Frame" ,{AnchorPoint=Vector2 .new( 0 ,0.5),Position=UDim2 .new( 0 , 11 ,0.5, 0 ),Size=UDim2 .fromOffset( 16 , 16 ),BackgroundTransparency= 1 ,ZIndex= 18 ,},zm)
local
 jU=Color3 .fromRGB( 215 , 222 , 236 )if Nn== "pulse" 
then
 for oO,uW in ipairs({{ 0 , 8 , 4 , 2 , 0 },{ 3 , 5 , 6 , 2 ,- 55 },{ 6 , 8 , 7 , 2 , 60 },{ 10 , 6 , 5 , 2 ,- 50 },{ 12 , 8 , 4 , 2 , 0 },})
do
 
local
 Si=m8( "Frame" ,{Position=UDim2 .fromOffset(uW[ 1 ],uW[ 2 ]),Size=UDim2 .fromOffset(uW[ 3 ],uW[ 4 ]),Rotation=uW[ 5 ],BackgroundColor3=jU,BorderSizePixel= 0 ,ZIndex= 19 ,},UX)Mn(Si, 1 )
end
 
elseif
 Nn== "server" 
then
 for WI,WZ in ipairs({ 2 , 9 })
do
 
local
 F2=m8( "Frame" ,{Position=UDim2 .fromOffset( 1 ,WZ),Size=UDim2 .fromOffset( 14 , 5 ),BackgroundTransparency= 1 ,ZIndex= 19 ,},UX)Mn(F2, 2 )V9(F2,jU,1.3,0.05)
local
 P_=m8( "Frame" ,{Position=UDim2 .fromOffset( 3 , 2 ),Size=UDim2 .fromOffset( 2 , 2 ),BackgroundColor3=(WI== 1 )and gb or jU,BorderSizePixel= 0 ,ZIndex= 20 ,},F2)Mn(P_, 1 )
end
 
elseif
 Nn== "bell" 
then
 
local
 xq=m8( "Frame" ,{Position=UDim2 .fromOffset( 3 , 2 ),Size=UDim2 .fromOffset( 10 , 9 ),BackgroundTransparency= 1 ,ZIndex= 19 ,},UX)Mn(xq, 5 )V9(xq,jU,1.3,0.05)m8( "Frame" ,{Position=UDim2 .fromOffset( 1 , 9 ),Size=UDim2 .fromOffset( 14 ,1.5),BackgroundColor3=jU,BorderSizePixel= 0 ,ZIndex= 19 ,},UX)
local
 jL=m8( "Frame" ,{Position=UDim2 .fromOffset( 6 , 13 ),Size=UDim2 .fromOffset( 4 , 2 ),BackgroundColor3=jU,BorderSizePixel= 0 ,ZIndex= 19 ,},UX)Mn(jL, 1 )
elseif
 Nn== "fruit" 
then
 
local
 we=m8( "Frame" ,{Position=UDim2 .fromOffset( 2 , 4 ),Size=UDim2 .fromOffset( 12 , 9 ),BackgroundTransparency= 1 ,ZIndex= 19 ,},UX)Mn(we, 5 )V9(we,jU,1.3,0.05)
local
 NR=m8( "Frame" ,{Position=UDim2 .fromOffset( 8 , 1 ),Size=UDim2 .fromOffset( 4 , 3 ),Rotation=- 28 ,BackgroundColor3=jU,BorderSizePixel= 0 ,ZIndex= 19 ,},UX)Mn(NR, 2 )
end
 
return
 UX 
end
 
local
 LI={}
local
 RF={}
local
 HW=nil 
local
 
function
 GI(e0,Ro,PA)table.insert(RF,{Label=e0,Vi=Ro,En=PA})e0 .Text=cp()and Ro or PA 
end
 
local
 
function
 Ub(xk,lE,ok,ZL,eW)
local
 xW=m8( "TextButton" ,{LayoutOrder=lE,Size=UDim2 .new( 1 , 0 , 0 , 34 ),BackgroundColor3=Color3 .fromRGB( 45 , 50 , 62 ),BackgroundTransparency= 1 ,BorderSizePixel= 0 ,Text= "" ,AutoButtonColor=false,ZIndex= 17 ,},s9)Mn(xW, 7 )
local
 G6=m8( "Frame" ,{AnchorPoint=Vector2 .new( 0 ,0.5),Position=UDim2 .new( 0 , 2 ,0.5, 0 ),Size=UDim2 .fromOffset( 3 , 16 ),BackgroundColor3=gb,BorderSizePixel= 0 ,Visible=false,ZIndex= 19 ,},xW)Mn(G6, 2 )tP(ok,xW)
local
 dt=m8( "TextLabel" ,{Position=UDim2 .fromOffset( 34 , 0 ),Size=UDim2 .new( 1 ,- 38 , 1 , 0 ),BackgroundTransparency= 1 ,Font=Enum.Font.GothamMedium,TextSize= 12 ,TextColor3=Color3 .fromRGB( 186 , 194 , 210 ),TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,ZIndex= 18 ,},xW)GI(dt,ZL,eW)
local
 hy=m8( "ScrollingFrame" ,{Position=UDim2 .fromOffset( 0 , 34 ),Size=UDim2 .new( 1 , 0 , 1 ,- 34 ),BackgroundTransparency= 1 ,BorderSizePixel= 0 ,ScrollBarThickness= 3 ,ScrollBarImageColor3=Color3 .fromRGB( 92 , 102 , 124 ),CanvasSize=UDim2 .fromOffset( 0 , 0 ),AutomaticCanvasSize=Enum.AutomaticSize.Y,Visible=false,ZIndex= 17 ,},zb)m8( "UIListLayout" ,{Padding=UDim.new( 0 , 6 ),SortOrder=Enum.SortOrder.LayoutOrder,},hy)m8( "UIPadding" ,{PaddingTop=UDim.new( 0 , 2 ),PaddingBottom=UDim.new( 0 , 9 ),PaddingLeft=UDim.new( 0 , 2 ),PaddingRight=UDim.new( 0 , 6 ),},hy)
local
 KL={Key=xk,Vi=ZL,En=eW,Btn=xW,Bar=G6,Label=dt,Page=hy,NextOrder= 0 ,}LI[xk]=KL OG(xW.MouseButton1Click:Connect(
function
()HW=xk for bW,uN in pairs(LI)
do
 
local
 F7=(bW==xk)uN.Page.Visible=F7 uN.Bar.Visible=F7 uN.Btn.BackgroundTransparency=F7 and 0.28 or  1 uN.Label.TextColor3=F7 and Color3 .fromRGB( 246 , 248 , 255 )or Color3 .fromRGB( 182 , 190 , 206 )
end
 rd.Text=cp()and KL.Vi or KL.En 
end
))
return
 KL 
end
 
local
 
function
 Ri(om,_J)om.NextOrder=om.NextOrder+ 1 
local
 lJ=m8( "Frame" ,{LayoutOrder=om.NextOrder,Size=UDim2 .new( 1 , 0 , 0 ,_J or  46 ),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=Color3 .fromRGB( 37 , 40 , 49 ),BackgroundTransparency=0.16,BorderSizePixel= 0 ,ZIndex= 18 ,},om.Page)Mn(lJ, 7 )V9(lJ,Color3 .fromRGB( 78 , 85 , 102 ), 1 ,0.55)m8( "UIPadding" ,{PaddingTop=UDim.new( 0 , 9 ),PaddingBottom=UDim.new( 0 , 9 ),PaddingLeft=UDim.new( 0 , 14 ),PaddingRight=UDim.new( 0 , 14 ),},lJ)
return
 lJ 
end
 
local
 
function
 dB(Yv,kA,Bu,Fz)
local
 Zz=Ri(Yv, 54 )
local
 Xf=m8( "TextLabel" ,{Size=UDim2 .new( 1 , 0 , 0 , 17 ),BackgroundTransparency= 1 ,Font=Enum.Font.GothamMedium,TextSize= 13 ,TextColor3=Color3 .fromRGB( 242 , 245 , 250 ),TextXAlignment=Enum.TextXAlignment.Left,ZIndex= 19 ,},Zz)GI(Xf,kA,Bu)
local
 Yl=m8( "TextLabel" ,{Position=UDim2 .fromOffset( 0 , 20 ),Size=UDim2 .new( 1 , 0 , 0 , 16 ),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency= 1 ,Font=Enum.Font.Gotham,TextSize= 12 ,LineHeight=1.18,TextColor3=Color3 .fromRGB( 164 , 172 , 188 ),TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,TextWrapped=true,Text=tostring(Fz or  "..." ),ZIndex= 19 ,},Zz)
return
{Card=Zz,SetValue=
function
(W5)Yl.Text=tostring(W5 or  "" )
end
,}
end
 
local
 
function
 qs(Ph,at,Zo,CQ,xa)
local
 NC=Ri(Ph, 44 )
local
 J7=m8( "TextLabel" ,{AnchorPoint=Vector2 .new( 0 ,0.5),Position=UDim2 .new( 0 , 0 ,0.5, 0 ),Size=UDim2 .new( 1 ,- 64 , 0 , 20 ),BackgroundTransparency= 1 ,Font=Enum.Font.GothamMedium,TextSize= 13 ,TextColor3=Color3 .fromRGB( 242 , 245 , 250 ),TextXAlignment=Enum.TextXAlignment.Left,ZIndex= 19 ,},NC)GI(J7,at,Zo)
local
 _9=(CQ==true)
local
 qC=m8( "TextButton" ,{AnchorPoint=Vector2 .new( 1 ,0.5),Position=UDim2 .new( 1 , 0 ,0.5, 0 ),Size=UDim2 .fromOffset( 42 , 21 ),BackgroundColor3=_9 and gb or Color3 .fromRGB( 30 , 33 , 41 ),BorderSizePixel= 0 ,Text= "" ,AutoButtonColor=false,ZIndex= 19 ,},NC)Mn(qC, 9 )
local
 ZV=V9(qC,Color3 .fromRGB( 142 , 150 , 168 ),1.2,_9 and  1 or 0.25)
local
 K2=m8( "Frame" ,{AnchorPoint=Vector2 .new( 0 ,0.5),Position=_9 and UDim2 .new( 1 ,- 18 ,0.5, 0 )or UDim2 .new( 0 , 3 ,0.5, 0 ),Size=UDim2 .fromOffset( 15 , 15 ),BackgroundColor3=_9 and Color3 .fromRGB( 14 , 18 , 26 )or Color3 .fromRGB( 190 , 197 , 212 ),BorderSizePixel= 0 ,ZIndex= 20 ,},qC)Mn(K2, 8 )
local
 
function
 K8(i2,Uc)_9=(i2==true)Z5:Create(qC,TweenInfo.new(0.15,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{BackgroundColor3=_9 and gb or Color3 .fromRGB( 30 , 33 , 41 ),}):Play()ZV.Transparency=_9 and  1 or 0.25 Z5:Create(K2,TweenInfo.new(0.15,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Position=_9 and UDim2 .new( 1 ,- 18 ,0.5, 0 )or UDim2 .new( 0 , 3 ,0.5, 0 ),BackgroundColor3=_9 and Color3 .fromRGB( 14 , 18 , 26 )or Color3 .fromRGB( 190 , 197 , 212 ),}):Play()if Uc and xa 
then
 task.spawn(xa,_9)
end
 
end
 OG(qC.MouseButton1Click:Connect(
function
()K8(not _9,true)
end
))
return
{Set=
function
(RO,er)K8(RO,er)
end
,Get=
function
()
return
 _9 
end
,}
end
 
local
 
function
 Kd(mK,gB,vh,hA)
local
 AD=Ri(mK, 44 )
local
 qF=m8( "TextButton" ,{Position=UDim2 .fromOffset(- 14 ,- 10 ),Size=UDim2 .new( 1 , 28 , 1 , 20 ),BackgroundTransparency= 1 ,Text= "" ,ZIndex= 21 ,},AD)
local
 Xe=m8( "TextLabel" ,{AnchorPoint=Vector2 .new( 0 ,0.5),Position=UDim2 .new( 0 , 0 ,0.5, 0 ),Size=UDim2 .new( 1 ,- 34 , 0 , 20 ),BackgroundTransparency= 1 ,Font=Enum.Font.GothamMedium,TextSize= 13 ,TextColor3=Color3 .fromRGB( 242 , 245 , 250 ),TextXAlignment=Enum.TextXAlignment.Left,ZIndex= 19 ,},AD)GI(Xe,gB,vh)m8( "TextLabel" ,{AnchorPoint=Vector2 .new( 1 ,0.5),Position=UDim2 .new( 1 , 0 ,0.5, 0 ),Size=UDim2 .fromOffset( 20 , 20 ),BackgroundTransparency= 1 ,Font=Enum.Font.GothamBold,TextSize= 15 ,TextColor3=Color3 .fromRGB( 195 , 202 , 218 ),Text= "\226\128\186" ,ZIndex= 19 ,},AD)OG(qF.MouseButton1Click:Connect(
function
()Z5:Create(AD,TweenInfo.new(0.1),{BackgroundColor3=Color3 .fromRGB( 54 , 60 , 74 )}):Play()task.delay(0.14,
function
()if AD and AD.Parent 
then
 Z5:Create(AD,TweenInfo.new(0.15),{BackgroundColor3=Color3 .fromRGB( 37 , 40 , 49 )}):Play()
end
 
end
)if hA 
then
 task.spawn(hA)
end
 
end
))
return
 AD 
end
 
local
 
function
 wt(iW,za,Ff,Ls,K9,dn,hV)
local
 Hi=Ri(iW, 46 )
local
 m5=m8( "TextLabel" ,{AnchorPoint=Vector2 .new( 0 ,0.5),Position=UDim2 .new( 0 , 0 ,0.5, 0 ),Size=UDim2 .new(0.45,- 8 , 0 , 20 ),BackgroundTransparency= 1 ,Font=Enum.Font.GothamMedium,TextSize= 13 ,TextColor3=Color3 .fromRGB( 242 , 245 , 250 ),TextXAlignment=Enum.TextXAlignment.Left,ZIndex= 19 ,},Hi)GI(m5,za,Ff)
local
 CF=m8( "Frame" ,{AnchorPoint=Vector2 .new( 1 ,0.5),Position=UDim2 .new( 1 , 0 ,0.5, 0 ),Size=UDim2 .new(0.55, 0 , 0 , 28 ),BackgroundColor3=Color3 .fromRGB( 48 , 52 , 64 ),BorderSizePixel= 0 ,ZIndex= 19 ,},Hi)Mn(CF, 6 )V9(CF,Color3 .fromRGB( 88 , 96 , 114 ), 1 ,0.45)
local
 HL=m8( "TextBox" ,{Position=UDim2 .fromOffset( 9 , 0 ),Size=UDim2 .new( 1 ,- 18 , 1 , 0 ),BackgroundTransparency= 1 ,ClearTextOnFocus=false,Font=Enum.Font.Gotham,TextSize= 12 ,TextColor3=Color3 .fromRGB( 238 , 242 , 250 ),PlaceholderColor3=Color3 .fromRGB( 134 , 142 , 158 ),PlaceholderText=cp()and(K9 or  "" )or(dn or  "" ),TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,Text=tostring(Ls or  "" ),ZIndex= 20 ,},CF)OG(HL.FocusLost:Connect(
function
()if hV 
then
 hV(HL.Text)
end
 
end
))
return
{Box=HL,Set=
function
(Fg)HL.Text=tostring(Fg or  "" )
end
,}
end
 
local
 
function
 Hb(o0,XO,yA,Px,q1,wJ,Dm,R_)
local
 DD=Ri(o0, 46 )
local
 kC=m8( "Frame" ,{Size=UDim2 .new( 1 , 0 , 0 , 28 ),BackgroundTransparency= 1 ,ZIndex= 19 ,},DD)
local
 ag=m8( "TextLabel" ,{AnchorPoint=Vector2 .new( 0 ,0.5),Position=UDim2 .new( 0 , 0 ,0.5, 0 ),Size=UDim2 .new(0.46,- 8 , 0 , 20 ),BackgroundTransparency= 1 ,Font=Enum.Font.GothamMedium,TextSize= 13 ,TextColor3=Color3 .fromRGB( 242 , 245 , 250 ),TextXAlignment=Enum.TextXAlignment.Left,ZIndex= 20 ,},kC)GI(ag,XO,yA)
local
 hM=m8( "TextButton" ,{AnchorPoint=Vector2 .new( 1 ,0.5),Position=UDim2 .new( 1 , 0 ,0.5, 0 ),Size=UDim2 .new(0.54, 0 , 0 , 28 ),BackgroundColor3=Color3 .fromRGB( 48 , 52 , 64 ),BorderSizePixel= 0 ,Text= "" ,AutoButtonColor=false,ZIndex= 20 ,},kC)Mn(hM, 6 )V9(hM,Color3 .fromRGB( 88 , 96 , 114 ), 1 ,0.45)
local
 z4=tostring(q1 or  "" )
local
 G3=m8( "TextLabel" ,{Position=UDim2 .fromOffset( 10 , 0 ),Size=UDim2 .new( 1 ,- 28 , 1 , 0 ),BackgroundTransparency= 1 ,Font=Enum.Font.Gotham,TextSize= 12 ,TextColor3=(z4~= "" )and Color3 .fromRGB( 238 , 242 , 250 )or Color3 .fromRGB( 160 , 168 , 184 ),TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,Text=(z4~= "" )and z4 or(cp()and(wJ or  "Ch\225\187\141n..." )or(Dm or  "Select..." )),ZIndex= 21 ,},hM)
local
 VE=m8( "TextLabel" ,{AnchorPoint=Vector2 .new( 1 ,0.5),Position=UDim2 .new( 1 ,- 8 ,0.5, 0 ),Size=UDim2 .fromOffset( 16 , 16 ),BackgroundTransparency= 1 ,Font=Enum.Font.GothamBold,TextSize= 11 ,TextColor3=Color3 .fromRGB( 185 , 192 , 208 ),Text= "\226\140\132" ,ZIndex= 21 ,},hM)
local
 pQ=m8( "Frame" ,{Position=UDim2 .fromOffset( 0 , 34 ),Size=UDim2 .new( 1 , 0 , 0 , 0 ),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=Color3 .fromRGB( 29 , 32 , 40 ),BorderSizePixel= 0 ,Visible=false,ZIndex= 22 ,},DD)Mn(pQ, 6 )V9(pQ,Color3 .fromRGB( 78 , 86 , 104 ), 1 ,0.4)m8( "UIListLayout" ,{Padding=UDim.new( 0 , 2 ),SortOrder=Enum.SortOrder.LayoutOrder,},pQ)m8( "UIPadding" ,{PaddingTop=UDim.new( 0 , 4 ),PaddingBottom=UDim.new( 0 , 4 ),PaddingLeft=UDim.new( 0 , 4 ),PaddingRight=UDim.new( 0 , 4 ),},pQ)
local
 c3=false 
local
 X_={}
local
 
function
 js(aS,wC)z4=tostring(aS or  "" )G3 .Text=(z4~= "" )and z4 or(cp()and(wJ or  "Ch\225\187\141n..." )or(Dm or  "Select..." ))G3 .TextColor3=(z4~= "" )and Color3 .fromRGB( 238 , 242 , 250 )or Color3 .fromRGB( 160 , 168 , 184 )for qe,dr in pairs(X_)
do
 dr.BackgroundTransparency=(qe==z4)and 0.35 or  1 dr.TextColor3=(qe==z4)and gb or Color3 .fromRGB( 224 , 230 , 242 )
end
 c3=false pQ.Visible=false VE.Text= "\226\140\132" if wC and R_ 
then
 task.spawn(R_,z4)
end
 
end
 for ME,m2 in ipairs(Px)
do
 
local
 Lf=m8( "TextButton" ,{LayoutOrder=ME,Size=UDim2 .new( 1 , 0 , 0 , 26 ),BackgroundColor3=Color3 .fromRGB( 52 , 58 , 74 ),BackgroundTransparency=(m2==z4)and 0.35 or  1 ,BorderSizePixel= 0 ,Font=Enum.Font.GothamMedium,TextSize= 12 ,TextColor3=(m2==z4)and gb or Color3 .fromRGB( 224 , 230 , 242 ),TextXAlignment=Enum.TextXAlignment.Left,Text= "   " ..tostring(m2),ZIndex= 23 ,},pQ)Mn(Lf, 5 )X_[m2]=Lf OG(Lf.MouseButton1Click:Connect(
function
()js(m2,true)
end
))
end
 OG(hM.MouseButton1Click:Connect(
function
()c3=not c3 pQ.Visible=c3 VE.Text=c3 and  "\226\140\131" or  "\226\140\132" 
end
))
return
{Set=js,RefreshPlaceholder=
function
()if z4== "" 
then
 G3 .Text=cp()and(wJ or  "Ch\225\187\141n..." )or(Dm or  "Select..." )
end
 
end
,}
end
 
local
 eB=Ub( "V4" , 1 , "pulse" , "Tr\225\186\161ng th\195\161i n\195\162ng V4" , "V4 Upgrade Status" )
local
 gi=Ub( "Server" , 2 , "server" , "M\195\161y ch\225\187\167" , "Server" )
local
 aM=Ub( "Webhook" , 3 , "bell" , "Webhook Discord" , "Discord Webhook" )
local
 Bv=Ub( "Fruit" , 4 , "fruit" , "Tr\195\161i \195\161c qu\225\187\183" , "Devil Fruit" )
local
 A6 
local
 gc=dB(eB, "Tr\225\186\161ng th\195\161i" , "Status" ,xS.Status)
local
 W8=dB(eB, "T\195\160i kho\225\186\163n" , "Account" ,(r1== "HELP" and( "Acc ph\225\187\165 #" ..tostring(iq or  1 ))or  "Acc ch\195\173nh" ).. " - " ..jQ.Name.. "\010T\225\187\153c: ... | Tier: V4 0\01000h 00m 00s" )
local
 g0=dB(eB, "Tr\225\186\161ng th\195\161i n\195\162ng t\225\187\153c" , "Race Trainer Status" ,DO( "\196\144ang ki\225\187\131m tra ti\225\186\191n \196\145\225\187\153..." , "Checking trainer progress..." ))
local
 dV=qs(eB, "T\225\187\177 \196\145\225\187\153ng ch\225\186\161y Kaitun V4" , "Enable Auto Kaitun V4" ,ry.Enabled,
function
(lt)ry.Enabled=lt xS.AutoStoppedByFullGear=false xS.AutoStoppedAtRace=nil ry._AutoStoppedHelp=nil ry._AutoStoppedMain=nil if lt 
then
 xS.CompletedStopMsg=nil 
end
 x1(false)
end
)
local
 Gc=Hb(eB, "Ng\195\180n ng\225\187\175" , "Language" ,{ "Ti\225\186\191ng Vi\225\187\135t" , "English" },cp()and  "Ti\225\186\191ng Vi\225\187\135t" or  "English" , "Ch\225\187\141n ng\195\180n ng\225\187\175" , "Select language" ,
function
(Ld)ry.Language=(Ld== "English" )and  "en" or  "vi" x1(false)if A6 
then
 A6()
end
 
end
)
local
 yC=Hb(eB, "T\225\187\153c mu\225\187\145n \196\145\225\187\149i" , "Target Race" ,{ "Human" , "Mink" , "Fishman" , "Skypiea" }, "" , "Ch\225\187\141n t\225\187\153c mu\225\187\145n \196\145\225\187\149i" , "Select target race" ,
function
(qQ)xS.RerollTarget=qQ 
end
)
local
 Mr=qs(eB, "T\225\187\177 \196\145\225\187\149i t\225\187\153c" , "Auto Reroll Race" ,false,
function
(Zt)xS.AutoReroll=Zt 
end
)Kd(eB, "Mua t\225\187\153c Qu\225\187\183" , "Buy / Switch Ghoul Race" ,
function
()KP.BuyGhoul()
end
)Kd(eB, "Mua t\225\187\153c Cyborg (2.500 fragment)" , "Buy / Switch Cyborg Race (2,500 Frag)" ,
function
()KP.BuyCyborg()
end
)
local
 _U=dB(gi, "M\195\161y ch\225\187\167" , "Current Server" ,tostring(game.JobId))wt(gi, "T\195\170n Acc Main / M\195\163 \196\145\225\187\153i (\196\145\225\187\147ng b\225\187\153 n\195\179ng)" , "Main Username / SyncKey (Live Sync)" ,(type(ry.SyncKey)== "string" and ry.SyncKey~= "" and( "key:" ..ry.SyncKey))or(ua[ 1 ]or  "" ), "Nh\225\186\173p @Username Main ho\225\186\183c key:nhom1..." , "Enter Main @Username or key:team1..." ,
function
(KB)if KP.SetLiveMainOrSyncKey 
then
 KP.SetLiveMainOrSyncKey(KB)
end
 
end
)Kd(gi, "L\195\160m m\225\187\155i & b\225\186\175t l\225\186\161i t\195\173n hi\225\187\135u 3 Acc ngay" , "Force Refresh 3-Acc Sync Now" ,
function
()if KP.ForceResyncTeam 
then
 KP.ForceResyncTeam()
end
 
end
)wt(gi, "JobId" , "JobId" , "" , "Nh\225\186\173p JobId..." , "Paste JobId..." ,
function
(Zc)xS.InputJobId=(tostring(Zc or  "" ):gsub( "^%s+" , "" ):gsub( "%s+$" , "" ))
end
)Kd(gi, "V\195\160o m\195\161y ch\225\187\167" , "Join Server" ,
function
()KP.JoinJobId(xS.InputJobId)
end
)Kd(gi, "Sao ch\195\169p JobId" , "Copy JobId" ,
function
()
local
 Xx=setclipboard or toclipboard if type(Xx)== "function" 
then
 pcall(Xx,tostring(game.JobId))
end
 
end
)Kd(gi, "\196\144\225\187\149i sang server Full Moon (\226\137\16410 ng\198\176\225\187\157i)" , "Hop Full Moon Server (<=10 Players)" ,
function
()KP.HopFullMoonNow()
end
)Kd(gi, "V\195\160o l\225\186\161i m\195\161y ch\225\187\167" , "Rejoin Server" ,
function
()KP.Rejoin()
end
)qs(gi, "T\225\187\177 t\225\186\163i l\225\186\161i script khi \196\145\225\187\149i server" , "Auto Load Script on Server Hop" ,ry[ "Auto Load" ]~=false,
function
(Kj)ry[ "Auto Load" ]=Kj x1(true)
end
)
local
 ln=dB(aM, "Tr\225\186\161ng th\195\161i webhook" , "Webhook Status" ,xS.WebhookStatus)
local
 
function
 OW(MT)
local
 BP=DS(MT)if string.find(BP, "everyone" , 1 ,true)
then
 
return
  "Everyone" 
elseif
 string.find(BP, "id" , 1 ,true)or string.find(BP, "user" , 1 ,true)
then
 
return
  "ID Discord" 
end
 
return
  "Kh\195\180ng ping" 
end
 wt(aM, "URL webhook" , "Webhook URL" ,(ry.Webhook and ry.Webhook.Url)or  "" , "https://discord.com/api/webhooks/..." , "https://discord.com/api/webhooks/..." ,
function
(p2)ry.Webhook=ry.Webhook or{}ry.Webhook.Url=(tostring(p2 or  "" ):gsub( "^%s+" , "" ):gsub( "%s+$" , "" ))x1(false)
end
)Hb(aM, "Ch\225\186\191 \196\145\225\187\153 ping Discord" , "Discord Ping Mode" ,{ "Kh\195\180ng ping" , "ID Discord" , "Everyone" },OW(ry.Webhook and ry.Webhook.PingMode), "Ch\225\187\141n ch\225\186\191 \196\145\225\187\153 ping" , "Select ping mode" ,
function
(sZ)ry.Webhook=ry.Webhook or{}ry.Webhook.PingMode=sZ x1(false)
end
)wt(aM, "ID ng\198\176\225\187\157i d\195\185ng Discord" , "Discord User ID" ,(ry.Webhook and ry.Webhook.UserId)or  "" , "Nh\225\186\173p ID Discord..." , "Enter Discord User ID..." ,
function
(F6)ry.Webhook=ry.Webhook or{}ry.Webhook.UserId=(tostring(F6 or  "" ):gsub( "%D" , "" ))x1(false)
end
)qs(aM, "B\195\161o ti\225\186\191n \196\145\225\187\153 n\195\162ng t\225\187\153c" , "Report Race Upgrade Progress" ,ry.Webhook and ry.Webhook.Enabled==true,
function
(Lr)ry.Webhook=ry.Webhook or{}ry.Webhook.Enabled=Lr x1(false)if Lr and type(ry.Webhook.Url)== "string" and ry.Webhook.Url~= "" 
then
 xS.WebhookStatus=DO( "\196\144ang b\225\186\173t (ch\225\187\137 b\195\161o khi xong m\225\187\145c)" , "Enabled (reports completed milestones only)" )
else
 xS.WebhookStatus=Lr and DO( "Thi\225\186\191u URL webhook" , "Missing Webhook URL" )or DO( "\196\144\195\163 t\225\186\175t b\195\161o c\195\161o" , "Webhook disabled" )
end
 ln.SetValue(xS.WebhookStatus)
end
)Kd(Bv, "Random tr\195\161i ngay" , "Random Fruit Now" ,
function
()KP.RandomFruitNow()
end
)qs(Bv, "T\225\187\177 random tr\195\161i" , "Auto Random Fruit" ,ry.Fruit and ry.Fruit.Random==true,
function
(PZ)ry.Fruit=ry.Fruit or{}ry.Fruit.Random=PZ x1(false)
end
)qs(Bv, "T\225\187\177 l\198\176u tr\195\161i" , "Auto Store Fruit" ,ry.Fruit and ry.Fruit.Store==true,
function
(Vl)ry.Fruit=ry.Fruit or{}ry.Fruit.Store=Vl x1(false)
end
)
do
 HW= "V4" eB.Page.Visible=true eB.Bar.Visible=true eB.Btn.BackgroundTransparency=0.28 eB.Label.TextColor3=Color3 .fromRGB( 246 , 248 , 255 )rd.Text=cp()and eB.Vi or eB.En 
end
 A6=
function
()for rf,iK in ipairs(RF)
do
 iK.Label.Text=cp()and iK.Vi or iK.En 
end
 if HW and LI[HW]
then
 
local
 I6=LI[HW]rd.Text=cp()and I6 .Vi or I6 .En 
end
 yC.RefreshPlaceholder()Gc.RefreshPlaceholder()JR.Text=DO( "Tr\225\186\161ng th\195\161i : " , "Status : " )..xS.Status 
end
 cV=
function
(cs)cs=tostring(cs or  "" )if xS.Status~=cs 
then
 xS.Status=cs gc.SetValue(cs)JR.Text=DO( "Tr\225\186\161ng th\195\161i : " , "Status : " )..cs 
end
 
end
 Sl=
function
()
local
 mt=(type(request)== "function" and request)or(type(http_request)== "function" and http_request)or(type(Sz)== "table" and type(Sz.request)== "function" and Sz.request)or(type(Sz)== "table" and type(Sz.http_request)== "function" and Sz.http_request)or(type(syn)== "table" and type(syn.request)== "function" and syn.request)or(type(http)== "table" and type(http.request)== "function" and http.request)or(type(Sz)== "table" and type(Sz.http)== "table" and type(Sz.http.request)== "function" and Sz.http.request)or(type(fluxus)== "table" and type(fluxus.request)== "function" and fluxus.request)or(type(delta)== "table" and type(delta.request)== "function" and delta.request)or(type(codex)== "table" and type(codex.request)== "function" and codex.request)or(type(appleware)== "table" and type(appleware.request)== "function" and appleware.request)or(type(arceus)== "table" and type(arceus.request)== "function" and arceus.request)or(type(cryptic)== "table" and type(cryptic.request)== "function" and cryptic.request)or(type(ronix)== "table" and type(ronix.request)== "function" and ronix.request)or(type(vegax)== "table" and type(vegax.request)== "function" and vegax.request)or(type(hydrogen)== "table" and type(hydrogen.request)== "function" and hydrogen.request)or(type(wave)== "table" and type(wave.request)== "function" and wave.request)or(type(swift)== "table" and type(swift.request)== "function" and swift.request)or(type(solara)== "table" and type(solara.request)== "function" and solara.request)or(type(velocity)== "table" and type(velocity.request)== "function" and velocity.request)or nil if type(mt)== "function" 
then
 
return
 mt 
end
 
return
 nil 
end
 
local
 by=aE.. "/webhook_sent_" ..tostring(jQ.Name).. ".json" 
local
 ug=l3(by)or{}
local
 Te={}tJ=
function
(a0,GM,Jc,DP)
local
 w3=ry.Webhook if type(w3)~= "table" or not w3 .Enabled or type(w3 .Url)~= "string" or w3 .Url== "" 
then
 
return
 
end
 
local
 _g=(type(DP)== "string" and DP~= "" )and DP or nil if _g 
then
 if ug[_g]==true or Te[_g]==true 
then
 
return
 
end
 Te[_g]=true 
end
 
local
 Dk=Sl()if not Dk 
then
 if _g 
then
 Te[_g]=nil 
end
 xS.WebhookStatus=DO( "Executor kh\195\180ng h\225\187\151 tr\225\187\163 HTTP" , "Executor lacks HTTP" )ln.SetValue(xS.WebhookStatus)
return
 
end
 
local
 zh= "" 
local
 iC=DS(w3 .PingMode)if iC== "everyone" or iC== "@everyone" or string.find(iC, "everyone" , 1 ,true)
then
 zh= "@everyone" 
elseif
 w3 .UserId and tostring(w3 .UserId)~= "" and(string.find(iC, "id" , 1 ,true)or string.find(iC, "user" , 1 ,true)or(iC~= "kh\195\180ng ping" and iC~= "khong ping" and iC~= "none" ))
then
 
local
 gW=tostring(w3 .UserId):gsub( "%D" , "" )if gW~= "" 
then
 zh= "<@" ..gW.. ">" 
end
 
end
 
local
 sv=jQ:FindFirstChild( "Data" )and jQ.Data:FindFirstChild( "Race" )and jQ.Data.Race.Value or  "?" 
local
 ui=jQ:FindFirstChild( "Data" )and jQ.Data:FindFirstChild( "Fragments" )and jQ.Data.Fragments.Value or  0 
local
 dD={content=zh,username= "Lootora Kaitun V4" ,embeds={{title=a0,description=GM,color=Jc or  5030655 ,fields={{name= "T\195\160i kho\225\186\163n" ,value= "`" ..jQ.Name.. "` (" ..r1 .. ")" ,inline=true},{name= "T\225\187\153c / Tier" ,value=tostring(sv).. " \226\128\162 Tier `V4 " ..tostring(xS.CurrentTier).. "/" ..tostring(ry.Main.Tier).. "`" ,inline=true},{name= "Gears / Fragment" ,value= "`" ..tostring(xS.GearCount).. "/4` (`" ..tostring(xS.GearDetailText or ry.Main.Gear).. "`) \226\128\162 `" ..tostring(ui).. "` Frag" ,inline=true},},footer={text= "Lootora Kaitun V4 \226\128\162 https://discord.gg/bwZ5H67KSv \226\128\162 " ..os.date( "%H:%M:%S" )},}},}task.spawn(
function
()
local
 xK=th:JSONEncode(dD)
local
 IY=false for jB= 1 , 3 
do
 
local
 g_,rq=pcall(Dk,{Url=w3 .Url,Method= "POST" ,Headers={[ "Content-Type" ]= "application/json" },Body=xK,})
local
 Bq=(type(rq)== "table" and(tonumber(rq.StatusCode)or tonumber(rq.Status)))or nil if g_ and(Bq==nil or(Bq>= 200 and Bq< 300 ))
then
 IY=true break 
end
 if Bq and Bq>= 400 and Bq< 500 and Bq~= 429 
then
 break 
end
 if jB< 3 
then
 task.wait(2.2*jB)
end
 
end
 if _g 
then
 Te[_g]=nil 
end
 if IY 
then
 if _g 
then
 ug[_g]=true Qr(by,ug)
end
 xS.WebhookStatus=DO( "\196\144\195\163 g\225\187\173i m\225\187\145c: " , "Sent milestone: " )..tostring(a0)
else
 xS.WebhookStatus=DO( "L\225\187\151i g\225\187\173i th\195\180ng b\195\161o (ki\225\187\131m tra URL)" , "Send failed (check URL)" )
end
 ln.SetValue(xS.WebhookStatus)
end
)
end
 Mt.PillTitleLbl=Vb Mt.PillStatusLbl=JR Mt.AccountInfoCard=W8 Mt.TrainerInfoCard=g0 Mt.ServerJobCard=_U Mt.StatusInfoCard=gc Mt.EnableKaitunToggle=dV Mt.AutoRerollToggle=Mr 
end
 
local
 
function
 mj(bq,...)
local
 tb=bq for AV,VW in ipairs({...})
do
 tb=tb and tb:FindFirstChild(VW)
end
 
return
 tb 
end
 
local
 
function
 Xa(n1)if not n1 
then
 
return
 nil 
end
 
local
 pO=nil if type(getrenv)== "function" 
then
 
local
 Ko,oi=pcall(getrenv)if Ko and type(oi)== "table" and type(oi.require)== "function" 
then
 pO=oi.require 
end
 
end
 if pO 
then
 
local
 d2,Pf=pcall(pO,n1)if d2 and Pf~=nil 
then
 
return
 Pf 
end
 
end
 
local
 Lt,qB=pcall(require,n1)if Lt and qB~=nil 
then
 
return
 qB 
end
 
local
 tT=(type(setthreadidentity)== "function" and setthreadidentity)or(type(set_thread_identity)== "function" and set_thread_identity)or(type(syn)== "table" and type(syn.set_thread_identity)== "function" and syn.set_thread_identity)or nil 
local
 _I=(type(getthreadidentity)== "function" and getthreadidentity)or(type(get_thread_identity)== "function" and get_thread_identity)or(type(syn)== "table" and type(syn.get_thread_identity)== "function" and syn.get_thread_identity)or nil if tT 
then
 
local
 jH,tc=false, 7 if _I 
then
 jH,tc=pcall(_I)if not jH or type(tc)~= "number" 
then
 tc= 7 
end
 
end
 pcall(tT, 2 )
local
 i1,Kf=false,nil if pO 
then
 i1,Kf=pcall(pO,n1)
end
 if not i1 or Kf==nil 
then
 i1,Kf=pcall(require,n1)
end
 pcall(tT,tc)if i1 and Kf~=nil 
then
 
return
 Kf 
end
 
end
 
return
 nil 
end
 
local
 
function
 Iu(...)
local
 kG=Wu:FindFirstChild( "Remotes" )
local
 O2=kG and kG:FindFirstChild( "CommF_" )if not O2 
then
 
return
 nil 
end
 
local
 PL=table.pack(...)
local
 LE=nil 
local
 jI=os.clock()local requestThread=task.spawn(
function
()LE=table.pack(pcall(O2 .InvokeServer,O2,table.unpack(PL, 1 ,PL.n)))
end
)while not LE and os.clock()-jI<4.0 
do
 task.wait(0.05)
end
 if not LE and type(task.cancel)=="function" then pcall(task.cancel,requestThread) end
 if LE and LE[ 1 ] and LE.n >= 2 
then
 
return
 table.unpack(LE, 2 ,LE.n)
end
 
return
 nil 
end
 
local
 
function
 ZR()
local
 Vm=game.PlaceId if Vm== 2753915549 or Vm==85211729168715 
then
 
return
  "Sea1" 
elseif
 Vm==4442272183 or Vm==79091703265657 
then
 
return
  "Sea2" 
elseif
 Vm==7449423635 or Vm==100117331123089 
then
 
return
  "Sea3" 
end
 
local
 ws=tonumber(string.match(tostring(workspace:GetAttribute( "MAP" )), "%d" ))if ws== 1 
then
 
return
  "Sea1" 
elseif
 ws== 2 
then
 
return
  "Sea2" 
elseif
 ws== 3 
then
 
return
  "Sea3" 
end
 
local
 tM,yY=pcall(
function
()
local
 fM=Xa(mj(Wu, "Util" , "Realm" ))
return
 fM and fM.getCurrentSeaAsync()
end
)if tM and(yY== "Sea1" or yY== "Sea2" or yY== "Sea3" )
then
 
return
 yY 
end
 
local
 Eb=mj(workspace, "_WorldOrigin" , "Locations" )if Eb 
then
 if Eb:FindFirstChild( "Castle on the Sea" )or Eb:FindFirstChild( "Mansion" )or Eb:FindFirstChild( "Great Tree" )or Eb:FindFirstChild( "Tiki Outpost" )
then
 
return
  "Sea3" 
elseif
 Eb:FindFirstChild( "Kingdom of Rose" )or Eb:FindFirstChild( "Cafe" )or Eb:FindFirstChild( "Green Zone" )
then
 
return
  "Sea2" 
elseif
 Eb:FindFirstChild( "Marine Starter" )or Eb:FindFirstChild( "Middle Town" )or Eb:FindFirstChild( "Jungle" )
then
 
return
  "Sea1" 
end
 
end
 
return
  "Sea3" 
end
 
local
 tx={Sea1= "TravelMain" ,Sea2= "TravelDressrosa" ,Sea3= "TravelZou" ,}
local
 
function
 Sp()
local
 Wh=jQ.Character if not Wh 
then
 
return
 nil,nil,nil 
end
 
local
 yu=Wh:FindFirstChildOfClass( "Humanoid" )
local
 UA=Wh:FindFirstChild( "HumanoidRootPart" )if yu and UA and yu.Health> 0 
then
 
return
 Wh,yu,UA 
end
 
return
 nil,nil,nil 
end
 
local
 
function
 wz(U_)if typeof(U_)~= "Instance" or not U_.Parent 
then
 
return
 false,nil,nil 
end
 
local
 DT=U_:FindFirstChildOfClass( "Humanoid" )
local
 mJ=U_:FindFirstChild( "HumanoidRootPart" )if DT and mJ and DT.Health> 0 
then
 
return
 true,DT,mJ 
end
 
return
 false,nil,nil 
end
 
local
 
function
 GE(S9)
local
 Cq=jQ:FindFirstChild( "Data" )
local
 yP=Cq and Cq:FindFirstChild(S9)
return
 yP and yP.Value or nil 
end
 
local
 W6={At= 0 ,Map={}}
local
 
function
 BT(CS)if not CS and os.clock()-W6 .At< 5 
then
 
return
 W6 .Map 
end
 
local
 ue={}
local
 Y4=false pcall(
function
()
local
 x8=Xa(Wu:FindFirstChild( "ItemReplicationService" ))
local
 TL=Xa(Wu:FindFirstChild( "ItemConfig" ))if type(x8)== "table" and type(TL)== "table" and type(x8 .GetItems)== "function" and type(x8 .KEYS)== "table" 
then
 
local
 m1={}for nb,OQ in pairs(x8:GetItems(x8 .KEYS.IS_OWNED))
do
 if type(OQ)== "table" and OQ.Value 
then
 
local
 Qa,gH=pcall(
function
()
return
 TL.match(OQ.ItemId):unwrap()
end
)
local
 JH=Qa and type(gH)== "table" and gH.Index if type(JH)== "table" and type(JH.StorageKey)== "string" 
then
 
local
 Y3={Name=JH.StorageKey,Type=JH.IdType,Count= 1 }ue[JH.StorageKey]=Y3 m1[OQ.ItemId]=Y3 Y4=true 
end
 
end
 
end
 if x8 .KEYS.QUANTITY 
then
 for kj,jj in pairs(x8:GetItems(x8 .KEYS.QUANTITY))
do
 if type(jj)== "table" and m1[jj.ItemId]
then
 m1[jj.ItemId].Count=tonumber(jj.Value)or m1[jj.ItemId].Count 
end
 
end
 
end
 
end
 
end
)
local
 ZO=Iu( "getInventory" )if type(ZO)== "table" 
then
 for qq,nL in pairs(ZO)
do
 if type(nL)== "table" and type(nL.Name)== "string" 
then
 ue[nL.Name]=ue[nL.Name]or nL Y4=true 
end
 
end
 
end
 if Y4 
then
 W6 .Map=ue W6 .At=os.clock()
end
 
return
 W6 .Map 
end
 
local
 
function
 mE(OP)if BT()[OP]~=nil 
then
 
return
 true 
end
 
local
 is=jQ:FindFirstChildOfClass( "Backpack" )if is and is:FindFirstChild(OP)
then
 
return
 true 
end
 
local
 F5=jQ.Character if F5 and F5:FindFirstChild(OP)
then
 
return
 true 
end
 
return
 false 
end
 
local
 
function
 H3(ol)
local
 mi=BT()[ol]
return
(mi and tonumber(mi.Count))or  0 
end
 
local
 
function
 Vf(CN,GU)
local
 od={jQ.Character,jQ:FindFirstChildOfClass( "Backpack" )}for OK,x2 in ipairs(od)
do
 if x2 
then
 for eV,nz in ipairs(x2:GetChildren())
do
 if nz:IsA( "Tool" )
then
 if GU 
then
 if nz:FindFirstChild( "EatRemote" ,true)==nil 
then
 
local
 gv=nz:GetAttribute( "WeaponType" )
local
 LA=nz.ToolTip if gv==CN or LA==CN or(CN== "Blox Fruit" and gv== "Demon Fruit" )
then
 
return
 nz 
end
 
end
 
elseif
 nz.Name==CN 
then
 
return
 nz 
end
 
end
 
end
 
end
 
end
 
return
 nil 
end
 
local
 
function
 LY(Sj)
local
 w1,Mx=Sp()if not w1 or not Mx or not Sj 
then
 
return
 false 
end
 if Sj.Parent==w1 
then
 
return
 true 
end
 pcall(Mx.EquipTool,Mx,Sj)if Sj.Parent~=w1 
then
 
local
 M6=os.clock()while Sj.Parent~=w1 and(os.clock()-M6)<0.18 
do
 task.wait(0.03)
end
 
end
 
return
 Sj.Parent==w1 
end
 
local
 Xt= 0 
local
 
function
 A2(nK)
local
 YG=jQ:FindFirstChildOfClass( "PlayerGui" )if not YG 
then
 
return
 
end
 
local
 C2=false for wk,LL in ipairs({ "Main (minimal)" , "Main" , "ChooseTeam" })
do
 
local
 Ix=YG:FindFirstChild(LL)
local
 _R=Ix and(Ix.Name== "ChooseTeam" and Ix or Ix:FindFirstChild( "ChooseTeam" ,true))if _R and(not _R:IsA( "GuiObject" )or _R.Visible~=false)
then
 
local
 w_=_R:FindFirstChild( "Container" )or _R 
local
 cc=w_:FindFirstChild(nK)if cc 
then
 for EV,td in ipairs(cc:GetDescendants())
do
 if td:IsA( "GuiButton" )
then
 if type(firesignal)== "function" 
then
 pcall(firesignal,td.Activated)pcall(firesignal,td.MouseButton1Click)
end
 if type(getconnections)== "function" 
then
 for hY,Ak in ipairs({td.Activated,td.MouseButton1Click})
do
 
local
 ko,Jf=pcall(getconnections,Ak)if ko and type(Jf)== "table" 
then
 for lc,f1 in ipairs(Jf)
do
 if type(f1 .Fire)== "function" 
then
 pcall(f1 .Fire,f1)
elseif
 type(f1 .Function)== "function" 
then
 pcall(f1 .Function)
end
 
end
 
end
 
end
 
end
 if(not C2)and(not jQ.Team)and td.Visible and td.AbsoluteSize.X> 12 and td.AbsoluteSize.Y> 12 
then
 C2=true pcall(
function
()
local
 Bo=game:GetService( "GuiService" ):GetGuiInset()
local
 GZ=game:GetService( "VirtualInputManager" )
local
 yI=td.AbsolutePosition.X+td.AbsoluteSize.X*0.5+Bo.X 
local
 ti=td.AbsolutePosition.Y+td.AbsoluteSize.Y*0.5+Bo.Y GZ:SendMouseButtonEvent(yI,ti, 0 ,true,game, 1 )task.wait(0.04)GZ:SendMouseButtonEvent(yI,ti, 0 ,false,game, 1 )
end
)
end
 
end
 
end
 
end
 
end
 
end
 
end
 
local
 
function
 ow(F0,h5)F0=(F0== "Pirates" or F0== "Marines" )and F0 or ry.Team 
local
 MM=jQ.Team if MM and MM.Name==F0 
then
 
return
 true 
end
 if(not h5)and MM and(MM.Name== "Pirates" or MM.Name== "Marines" )
then
 
return
 true 
end
 
local
 zH=os.clock()
local
 MS=h5 and 6.0 or 1.05 if(zH-Xt)<MS 
then
 
return
 MM~=nil and(not h5 or MM.Name==F0)
end
 Xt=zH pcall(A2,F0)
local
 lA=Wu:FindFirstChild( "Remotes" )or Wu:WaitForChild( "Remotes" ,1.5)
local
 ze=lA and(lA:FindFirstChild( "CommF_" )or lA:WaitForChild( "CommF_" ,1.5))if ze 
then
 
local
 Y_=false 
local
 pD=os.clock()task.spawn(
function
()pcall(ze.InvokeServer,ze, "SetTeam" ,F0)Y_=true 
end
)while(not Y_)and(not jQ.Team or(h5 and jQ.Team.Name~=F0))and(os.clock()-pD<2.2)
do
 task.wait(0.05)
end
 
end
 if not jQ.Team 
then
 pcall(A2,F0)
end
 MM=jQ.Team if not h5 
then
 
return
 MM~=nil and(MM.Name== "Pirates" or MM.Name== "Marines" )
end
 
return
 MM~=nil and MM.Name==F0 
end
 if not jQ.Team 
then
 cV(DO( "\196\144ang v\195\160o \196\145\225\187\153i " ..ry.Team.. " & kh\225\187\159i t\225\186\161o t\195\173n hi\225\187\135u 3 acc..." , "Joining team " ..ry.Team.. " & starting 3-acc sync..." ))task.spawn(ow,ry.Team,false)
else
 cV(DO( "\196\144ang \196\145\225\187\147ng b\225\187\153 ti\225\186\191n \196\145\225\187\153 V4 & k\225\186\191t n\225\187\145i t\195\173n hi\225\187\135u \196\145\225\187\153i..." , "Syncing V4 progress & connecting team signals..." ))
end
 
local
 cU=nil 
local
 uT,HZ,AX,p9 
do
 
local
 Ut={}
local collisionBefore=setmetatable({}, {__mode="k"})
local
 yo=nil 
local
 B2=nil 
local
 wA=nil 
local
 b2=ry.TweenSpeed 
local physicsAt=0
local
 
function
 Hc(HU)table.clear(Ut)if not HU 
then
 
return
 
end
 for L4,O7 in ipairs(HU:GetDescendants())
do
 if O7:IsA( "BasePart" )and(O7 .Parent==HU or O7 .Name== "Handle" or O7 .CanCollide)
then
 table.insert(Ut,O7)
end
 
end
 
end
 
local
 
function
 nS(Ih,sw)if not Ih or not Ih.Parent 
then
 
return
 
end
 
local
 Db=Ih:FindFirstChild( "LootoraHoverLV" )
local
 zY=Ih:FindFirstChild( "LootoraHoverBV" )if sw 
then
 pcall(
function
()
local
 kR=Ih:FindFirstChild( "LootoraHoverAtt" )if not kR 
then
 kR=Instance.new( "Attachment" )kR.Name= "LootoraHoverAtt" kR.Parent=Ih 
end
 if not Db 
then
 Db=Instance.new( "LinearVelocity" )Db.Name= "LootoraHoverLV" Db.Attachment0=kR Db.RelativeTo=Enum.ActuatorRelativeTo.World Db.VelocityConstraintMode=Enum.VelocityConstraintMode.Vector Db.ForceLimitsEnabled=false Db.MaxForce=math.huge Db.VectorVelocity=Vector3 .zero Db.Parent=Ih 
else
 if xS.Phase=="TRAINING" then
 if Db.Attachment0~=kR then Db.Attachment0=kR end
 if Db.ForceLimitsEnabled then Db.ForceLimitsEnabled=false end
 if Db.VectorVelocity~=Vector3.zero then Db.VectorVelocity=Vector3.zero end
 if not Db.Enabled then Db.Enabled=true end
 else
 Db.Attachment0=kR Db.ForceLimitsEnabled=false Db.MaxForce=math.huge Db.VectorVelocity=Vector3 .zero Db.Enabled=true
 end 
end
 
end
)if not Ih:FindFirstChild( "LootoraHoverLV" )and not zY 
then
 pcall(
function
()zY=Instance.new( "BodyVelocity" )zY.Name= "LootoraHoverBV" zY.MaxForce=Vector3 .new(1e6,1e6,1e6)zY.Velocity=Vector3 .zero zY.Parent=Ih 
end
)
end
 
else
 if Db 
then
 pcall(Db.Destroy,Db)
end
 if zY 
then
 pcall(zY.Destroy,zY)
end
 
local
 Cz=Ih:FindFirstChild( "LootoraHoverAtt" )if Cz 
then
 pcall(Cz.Destroy,Cz)
end
 
end
 
end
 
local
 
function
 _A(fl)if cU 
then
 pcall(
function
()cU:Disconnect()
end
)cU=nil 
end
 Hc(fl)if fl 
then
 cU=fl.DescendantAdded:Connect(
function
(Ni)if Ni:IsA( "BasePart" )
then
 if(yo or B2)and Ni.CanCollide 
then
 if collisionBefore[Ni]==nil then collisionBefore[Ni]=Ni.CanCollide end
 Ni.CanCollide=false 
end
 if Ni.Parent==fl or Ni.Name== "Handle" 
then
 if#Ut>= 64 
then
 
local
 wIdx= 1 for rIdx= 1 ,#Ut 
do
 
local
 pRef=Ut[rIdx]if pRef and pRef.Parent and pRef:IsDescendantOf(fl)
then
 Ut[wIdx]=pRef wIdx=wIdx+ 1 
end
 
end
 for rIdx=wIdx,#Ut 
do
 Ut[rIdx]=nil 
end
 
end
 table.insert(Ut,Ni)
end
 
end
 
end
)
end
 
end
 if jQ.Character 
then
 _A(jQ.Character)
end
 OG(jQ.CharacterAdded:Connect(
function
(yn)task.wait(0.2)_A(yn)
end
))uT=
function
()yo=nil B2=nil wA=nil 
local
 qm=jQ.Character if qm 
then
 
local
 O5=qm:FindFirstChild( "HumanoidRootPart" )if O5 
then
 nS(O5,false)
end
end
 for part,original in pairs(collisionBefore) do
     if part.Parent and qm and part:IsDescendantOf(qm) and part.CanCollide~=original then
         pcall(function() part.CanCollide=original end)
     end
     collisionBefore[part]=nil
 end
end
 HZ=
function
(ha)
local
 wU=tx[ha]if not wU 
then
 
return
 false 
end
 uT()kI()Iu(wU)
return
 true 
end
 OG(D6 .Stepped:Connect(
function
(vn,e6)
local
 lj=yo or B2 if not q4()or not ry.Enabled or not lj or fJ()
then
 
return
 
end
 
local
 FN,ON,LQ=Sp()if not FN or not ON or not LQ 
then
 
return
 
end
 if xS.Phase=="TRAINING" then
     local now=os.clock()
     if now-physicsAt<1/20 then return end
     e6=math.clamp(now-physicsAt,0.005,0.1)
     physicsAt=now
 end
 nS(LQ,true)for Js=#Ut, 1 ,- 1 
do
 
local
 kL=Ut[Js]if not kL or not kL.Parent 
then
 Ut[Js]=Ut[#Ut]Ut[#Ut]=nil 
elseif
 kL.CanCollide 
then
 if collisionBefore[kL]==nil then collisionBefore[kL]=kL.CanCollide end
 kL.CanCollide=false 
end
 
end
 if ON.Sit 
then
 ON.Sit=false 
end
 if ON.PlatformStand 
then
 ON.PlatformStand=false 
end
 if xS.Phase=="TRAINING" then
 if LQ.AssemblyLinearVelocity.Magnitude>0.1 then LQ.AssemblyLinearVelocity=Vector3.zero end
 if LQ.AssemblyAngularVelocity.Magnitude>0.1 then LQ.AssemblyAngularVelocity=Vector3.zero end
 else LQ.AssemblyLinearVelocity=Vector3.zero LQ.AssemblyAngularVelocity=Vector3.zero end
local
 QU=LQ.Position 
local
 Lx=lj-QU 
local
 oj=Lx.Magnitude 
local
 iH=math.clamp(b2, 50 , 200 )*math.clamp(e6,0.005,0.1)
local
 J6 if oj<=math.max(iH,1.5)
then
 J6=lj 
else
 
local
 En=Vector3 .new(lj.X-QU.X, 0 ,lj.Z-QU.Z)
local
 ca=En.Magnitude if ca> 320 and math.abs(lj.Y-QU.Y)< 450 and lj.Y< 230 and QU.Y< 230 
then
 
local
 Lh=Vector3 .new(lj.X,math.max(lj.Y, 188 ),lj.Z)
local
 iE=Lh-QU 
local
 u5=iE.Magnitude J6=(u5>0.01)and(QU+(iE/u5)*iH)or QU 
else
 J6=QU+Lx.Unit*iH 
end
 
end
 if wA and(wA-J6).Magnitude>1.5 
then
 LQ.CFrame=CFrame.lookAt(J6,wA)
elseif xS.Phase=="TRAINING" then
 if (J6-QU).Magnitude>0.05 then LQ.CFrame=LQ.CFrame+(J6-QU) end
else
 LQ.CFrame=CFrame.new(J6)
end
 
end
))AX=
function
(gG,Ew,bL,i0)if fJ()
then
 uT()
return
 false 
end
 B2=nil wA=nil bL=bL or  8 b2=math.clamp(tonumber(ry.TweenSpeed)or  200 , 50 , 200 )if Ew 
then
 cV(Ew)
end
 
local
 b7,y0,D7=Sp()if not D7 
then
 uT()
return
 false 
end
 if(D7 .Position-gG).Magnitude<=bL 
then
 uT()
return
 true 
end
 yo=gG 
local
 eC=os.clock()+ 140 while q4()and ry.Enabled and not fJ()and os.clock()<eC 
do
 if i0 and i0()
then
 uT()
return
 false 
end
 
local
 Cm,nE,V_=Sp()if not V_ 
then
 uT()
return
 false 
end
 if(V_.Position-gG).Magnitude<=bL 
then
 uT()V_.AssemblyLinearVelocity=Vector3 .zero 
return
 true 
end
 task.wait(0.06)
end
 uT()
return
 false 
end
 p9=
function
(M3,dQ,rJ,XR,E0,Jb)if fJ()
then
 uT()
return
 false 
end
 rJ=rJ or  8 b2=math.clamp(tonumber(ry.TweenSpeed)or  200 , 50 , 200 )if dQ 
then
 cV(dQ)
end
 
local
 rg,g7,_a=Sp()if not _a 
then
 
return
 false 
end
 yo=nil wA=XR B2=M3 nS(_a,true)if Jb or(_a.Position-M3).Magnitude<=rJ 
then
 
return
 true 
end
 
local
 vQ=os.clock()+ 18 while q4()and ry.Enabled and not fJ()and os.clock()<vQ 
do
 if E0 and E0()
then
 if xS.Phase=="TRAINING" then uT() end
return
 false 
end
 
local
 nw,Uv,qh=Sp()if not qh 
then
 if xS.Phase=="TRAINING" then uT() end
return
 false 
end
 B2=M3 wA=XR if(qh.Position-M3).Magnitude<=rJ 
then
 qh.AssemblyLinearVelocity=Vector3 .zero 
return
 true 
end
 task.wait(0.05)
end
 
local
 xb,e9,TK=Sp()
 if xS.Phase=="TRAINING" and (not TK or (TK.Position-M3).Magnitude>rJ) then uT() end
return
 TK~=nil and(TK.Position-M3).Magnitude<=rJ 
end
 
end
 
local
 k2,OA,uj,wm,Pi,JZ,fX,hw 
do
 
local
 OH={Combo= 0 ,CombatUtil=nil,GlobalMod=nil,MouseMod=nil,MouseMods={},HitSender=nil,RegisterAttack=nil,RegisterHit=nil,LastGcScanAt= 0 ,GcScans= 0 ,LastActAt= 0 ,WepTiming={},MobNoCol=setmetatable({},{__mode= "k" }),}
local
 
function
 fC(am)if type(am)~= "table" 
then
 
return
 
end
 for fr,g2 in ipairs(OH.MouseMods)
do
 if rawequal(g2,am)
then
 
return
 
end
 
end
 table.insert(OH.MouseMods,am)if not OH.MouseMod 
then
 OH.MouseMod=am 
end
 
end
 
local
 
function
 US(C5)
local
 t4={}if not C5 
then
 
return
 t4 
end
 
local
 
function
 UV(Ja)if type(Ja)== "table" 
then
 for DE,dk in ipairs(t4)
do
 if rawequal(dk,Ja)
then
 
return
 
end
 
end
 table.insert(t4,Ja)
end
 
end
 
local
 eF,Rb=pcall(require,C5)if eF 
then
 UV(Rb)
end
 
local
 Aa=nil if type(getrenv)== "function" 
then
 
local
 u1,jt=pcall(getrenv)if u1 and type(jt)== "table" and type(jt.require)== "function" 
then
 Aa=jt.require 
end
 
end
 if Aa 
then
 
local
 tE,tm=pcall(Aa,C5)if tE 
then
 UV(tm)
end
 
end
 if#t4== 0 
then
 UV(Xa(C5))
end
 
return
 t4 
end
 
local
 
function
 r3()
if xS.Phase=="TRAINING" then
 local now=os.clock()
 if OH.RegisterAttack and (OH.RegisterHit or type(OH.HitSender)=="function" or (OH.GlobalMod and type(OH.GlobalMod.SendHitsToServer)=="function")) then return end
 if now-(OH.TrainResolveAt or -100)<15 then return end
 OH.TrainResolveAt=now
end
local
 Mb=Wu:FindFirstChild( "Modules" )if Mb and not OH.CombatUtil 
then
 OH.CombatUtil=Xa(Mb:FindFirstChild( "CombatUtil" ))
end
 if not(type(OH.GlobalMod)== "table" and type(OH.GlobalMod.casFunc)== "function" )
then
 
local
 Ex=Wu:FindFirstChild( "Global" )for GT,Cr in ipairs(US(Ex))
do
 if not OH.GlobalMod 
then
 OH.GlobalMod=Cr 
end
 if type(Cr.casFunc)== "function" 
then
 OH.GlobalMod=Cr break 
end
 
end
 
end
 if#OH.MouseMods== 0 and xS.Phase~="TRAINING" 
then
 
local
 WP=Wu:FindFirstChild( "Mouse" )for zy,D_ in ipairs(US(WP))
do
 fC(D_)
end
 
end
 
local
 _f=not(type(OH.GlobalMod)== "table" and type(OH.GlobalMod.casFunc)== "function" )
local
 A3=(#OH.MouseMods== 0 )if (_f or A3) and xS.Phase~="TRAINING" and(OH.GcScans or  0 )< 2 and type(getgc)== "function" and(os.clock()-OH.LastGcScanAt)>=45.0 
then
 OH.GcScans=(OH.GcScans or  0 )+ 1 OH.LastGcScanAt=os.clock()pcall(
function
()for yR,rE in ipairs(getgc(true))
do
 if type(rE)== "table" 
then
 if _f and type(rawget(rE, "casFunc" ))== "function" 
then
 OH.GlobalMod=rE _f=false 
end
 if A3 and typeof(rawget(rE, "Hit" ))== "CFrame" and(rawget(rE, "UnitRay" )~=nil or type(getmetatable(rE))== "table" )
then
 fC(rE)A3=(#OH.MouseMods== 0 )
end
 if not _f and not A3 
then
 break 
end
 
end
 
end
 
end
)
end
 
local
 ot=Mb and Mb:FindFirstChild( "Net" )if not ot 
then
 
return
 
end
 
local
 tf=OH.NetMod or Xa(ot)if tf then OH.NetMod=tf end if tf and type(tf.RemoteEvent)== "function" 
then
 if not OH.RegisterAttack 
then
 
local
 Dr,gT=pcall(
function
()
return
 tf:RemoteEvent( "RegisterAttack" ,true)
end
)if Dr and gT 
then
 OH.RegisterAttack=gT 
end
 
end
 if not OH.RegisterHit 
then
 
local
 e4,BX=pcall(
function
()
return
 tf:RemoteEvent( "RegisterHit" ,true)
end
)if e4 and BX 
then
 OH.RegisterHit=BX 
end
 
end
 
end
 OH.RegisterAttack=OH.RegisterAttack or ot:FindFirstChild( "RE/RegisterAttack" )OH.RegisterHit=OH.RegisterHit or ot:FindFirstChild( "RE/RegisterHit" )if OH.HitSender==nil 
then
 OH.HitSender=false pcall(
function
()if OH.GlobalMod and type(OH.GlobalMod.SendHitsToServer)== "function" 
then
 OH.HitSender=OH.GlobalMod.SendHitsToServer 
return
 
end
 
local
 Z4=getsenv or getmenv if type(Z4)== "function" 
then
 OH.HitSender=Z4(ot)._G.SendHitsToServer or false 
end
 
end
)
end
 
end
 
local
 
function
 ZF(Qk)if not Qk 
then
 
return
 nil 
end
 
return
 Qk:FindFirstChild( "HumanoidRootPart" )or Qk:FindFirstChild( "Head" )or Qk:FindFirstChild( "UpperTorso" )or Qk:FindFirstChildWhichIsA( "BasePart" )
end
 
local
 xI={[ "Last Resort" ]=true,[ "Agility" ]=true,[ "Water Body" ]=true,[ "Heavenly Blood" ]=true,[ "Energy Core" ]=true,[ "Heightened Senses" ]=true,[ "Awakening" ]=true,}
local
 
function
 N5(T6)if not T6 or not T6:IsA( "Tool" )
then
 
return
 nil 
end
 if xI[T6 .Name]or T6:FindFirstChild( "EatRemote" ,true)~=nil 
then
 
return
 nil 
end
 
local
 RA=tostring(T6:GetAttribute( "WeaponType" )or  "" )
local
 u_=tostring(T6 .ToolTip or  "" )
local
 Im=string.lower(u_)if RA== "Melee" or u_== "Melee" or string.find(Im, "c\225\186\173n chi\225\186\191n" , 1 ,true)or Im== "melee" 
then
 
return
  "Melee" 
elseif
 RA== "Sword" or u_== "Sword" or string.find(Im, "ki\225\186\191m" , 1 ,true)or Im== "sword" 
then
 
return
  "Sword" 
elseif
 RA== "Demon Fruit" or RA== "Blox Fruit" or u_== "Blox Fruit" or string.find(Im, "tr\195\161i" , 1 ,true)or string.find(Im, "blox fruit" , 1 ,true)
then
 
return
  "Fruit" 
elseif
 RA== "Gun" or u_== "Gun" or string.find(Im, "s\195\186ng" , 1 ,true)or Im== "gun" 
then
 
return
  "Gun" 
end
 r3()if OH.CombatUtil and type(OH.CombatUtil.GetWeaponData)== "function" 
then
 
local
 Sw,N9=pcall(OH.CombatUtil.GetWeaponData,OH.CombatUtil,T6 .Name)
local
 z7=Sw and type(N9)== "table" and tostring(N9 .WeaponType or  "" )or  "" if z7== "Melee" or z7== "Sword" or z7== "Gun" 
then
 
return
 z7 
elseif
 z7== "Demon Fruit" or z7== "Blox Fruit" 
then
 
return
  "Fruit" 
end
 
end
 if not string.match(T6 .Name, "%sFruit$" )
then
 
return
  "Other" 
end
 
return
 nil 
end
 k2=
function
()
local
 eY=mj(jQ, "Data" , "Stats" )
local
 B0=(eY and mj(eY, "Melee" , "Level" )and tonumber(eY.Melee.Level.Value))or  0 
local
 cH=(eY and mj(eY, "Sword" , "Level" )and tonumber(eY.Sword.Level.Value))or  0 
local
 nR=(cH>B0)and  "Sword" or  "Melee" 
local
 wp=(nR== "Sword" )and  "Melee" or  "Sword" 
local
 l2={}for VN,LF in ipairs({jQ.Character,jQ:FindFirstChildOfClass( "Backpack" )})
do
 if LF 
then
 for wy,bm in ipairs(LF:GetChildren())
do
 
local
 oZ=N5(bm)if oZ and not l2[oZ]
then
 l2[oZ]=bm 
end
 
end
 
end
 
end
 
return
 l2[nR]or l2[wp]or l2[ "Melee" ]or l2[ "Sword" ]or l2[ "Fruit" ]or l2[ "Other" ]
end
 
local
 qU= 0 local busoPending=false OA=
function
()
local
 TP,W9=Sp()if TP and W9 and W9 .Health> 0 and not TP:FindFirstChild( "HasBuso" )
then
 
local
 Up=os.clock()if not busoPending and (Up-qU)>=2.2 
then
 qU=Up busoPending=true task.spawn(function() pcall(Iu,"Buso") busoPending=false end)
end
 
end
 
end
 OG(jQ.CharacterAdded:Connect(
function
()qU= 0 task.delay(0.85,
function
()if q4()
then
 OA()
end
 
end
)task.delay(2.5,
function
()if q4()
then
 OA()
end
 
end
)
end
))task.spawn(
function
()OA()while q4()
do
 pcall(OA)task.wait(1.6)
end
 
end
)uj=
function
()
local
 oW,Dc=Sp()if oW 
then
 
local
 oo=oW:FindFirstChild( "Stun" )if oo and oo:IsA( "NumberValue" )and oo.Value~= 0 
then
 oo.Value= 0 
end
 
local
 R9=oW:FindFirstChild( "Busy" )if R9 and R9:IsA( "BoolValue" )and R9 .Value 
then
 R9 .Value=false 
end
 
end
 if Dc and Dc.Sit 
then
 Dc.Sit=false 
end
 
local
 ph=Wu:FindFirstChild( "Remotes" )or Wu:WaitForChild( "Remotes" , 2 )
local
 Dw=ph and ph:FindFirstChild( "CommE" )if Dw 
then
 pcall(Dw.FireServer,Dw, "ActivateAbility" )
end
 
end
 
local
 n2= 0 local awakeningPending=nil wm=
function
()
local
 _x=Sp()if not _x 
then
 
return
 false 
end
 
local
 XF=_x:FindFirstChild( "RaceEnergy" )
local
 xo=_x:FindFirstChild( "RaceTransformed" )if not XF or XF.Value< 1 or(xo and xo.Value)
then
 
return
 false 
end
 if awakeningPending or (os.clock()-n2)<2.4 
then
 
return
 false 
end
 n2=os.clock()
local
 ro=Vf( "Awakening" )
local
 xv=ro and ro:FindFirstChild( "RemoteFunction" )if xv 
then
 local ticket={}
 awakeningPending=ticket
 ticket.thread=task.spawn(function()
     pcall(xv.InvokeServer,xv,true)
     if awakeningPending==ticket then awakeningPending=nil end
 end)
 task.delay(12,function()
     if awakeningPending==ticket then
         if ticket.thread and type(task.cancel)=="function" then pcall(task.cancel,ticket.thread) end
         awakeningPending=nil
     end
 end)
return
 true 
end
 pcall(
function
()
local
 uV=game:GetService( "VirtualInputManager" )uV:SendKeyEvent(true,Enum.KeyCode.Y,false,game)task.wait(0.06)uV:SendKeyEvent(false,Enum.KeyCode.Y,false,game)
end
)
return
 true 
end
 Pi=
function
(sQ,Vc,lk)t7(xS.Phase=="TRAINING")OA()
local
 Ot,Tw=Sp()if not Ot or not Tw 
then
 
return
 
end
 
local
 ER=Ot:FindFirstChildOfClass( "Tool" )
local
 Df=ER and N5(ER)or nil 
local
 Zu=nil if lk and ER and(Df== "Melee" or Df== "Sword" )
then
 Zu=ER 
else
 
local
 jb=k2()if not jb or not LY(jb)
then
 
return
 
end
 ER=Ot:FindFirstChildOfClass( "Tool" )Zu=(ER and N5(ER)~=nil)and ER or jb 
end
 r3()
local
 zV=ZF(sQ)if not zV 
then
 
return
 
end
 
local
 OV=0.45 OH.Combo=(OH.Combo% 3 )+ 1 if Zu 
then
 
local
 wt=OH.WepTiming[Zu.Name]if not wt and OH.CombatUtil 
then
 pcall(
function
()
local
 Kr=OH.CombatUtil 
local
 Q1=Kr:GetWeaponName(Zu)
local
 Gg=Kr:GetWeaponData(Q1)
local
 xF=math.clamp(#(Gg.Moveset.Basic), 1 , 3 )
local
 ln={}
local
 Ch=Kr:GetMovesetAnimCache(Tw)or{}
local
 pwN=Kr:GetPureWeaponName(Q1)for ci= 1 ,xF 
do
 
local
 Nt=Ch[pwN.. "-basic" ..tostring(ci)]if Nt and Nt.Length> 0 
then
 
local
 Oa=tonumber(Nt:GetAttribute( "SpeedMult" ))or  1 ln[ci]=Nt.Length/((Oa> 0 )and Oa or  1 )
end
 
end
 wt={Max=xF,Len=ln}OH.WepTiming[Zu.Name]=wt 
end
)
end
 if wt 
then
 OH.Combo=((OH.Combo- 1 )%wt.Max)+ 1 OV=wt.Len[OH.Combo]or 0.45 
end
 
end
 if OH.RegisterAttack 
then
 pcall(OH.RegisterAttack.FireServer,OH.RegisterAttack,OV,OH.Combo)
end
 if Zu and(not OH.RegisterAttack or(os.clock()-(OH.LastActAt or  0 ))>=2.2)
then
 OH.LastActAt=os.clock()pcall(Zu.Activate,Zu)
end
 
local
 Su={}for Tc,eu in ipairs(Vc or{})
do
 if eu~=sQ 
then
 
local
 IA,_o,SN=wz(eu)if IA and SN and(SN.Position-zV.Position).Magnitude< 60 
then
 
local
 SI=ZF(eu)if SI 
then
 table.insert(Su,{eu,SI})
end
 
end
 
end
 
end
 if OH.GlobalMod and type(OH.GlobalMod.SendHitsToServer)== "function" 
then
 if pcall(OH.GlobalMod.SendHitsToServer,zV,Su)
then
 
return true
 
end
 
end
 if type(OH.HitSender)== "function" 
then
 if pcall(OH.HitSender,zV,Su)
then
 
return true
 
end
 
end
 if OH.RegisterHit 
then
 return pcall(OH.RegisterHit.FireServer,OH.RegisterHit,zV,Su)
end
 
end
 
local
 qG= 0 
local
 Lp={}
local
 Ob={}
local
 Ry={}
local
 JC={}
local
 DR=setmetatable({},{__mode= "k" })
local
 wM= 0 
local
 Fi= 0 
local
 wB= 0 
local
 P2= 0 
local
 CK= "LootoraSkillAim" 
local
 fP={Installed=false,Active=false,CF=CFrame.new(),Part=nil,PlayerMouse=nil,OldIndex=nil,}
local
 
function
 JM()if fP.Installed 
then
 
return
 
end
 fP.Installed=true if type(hookmetamethod)== "function" and type(checkcaller)== "function" 
then
 pcall(
function
()
local
 GD=jQ:GetMouse()if not GD 
then
 
return
 
end
 fP.PlayerMouse=GD 
local
 HO=(type(newcclosure)== "function" )and newcclosure or 
function
(aw)
return
 aw 
end
 
local
 Wy Wy=hookmetamethod(game, "__index" ,HO(
function
(self,Ky)if fP.Active and rawequal(self,fP.PlayerMouse)and not checkcaller()
then
 if Ky== "Hit" 
then
 
return
 fP.CF 
elseif
 Ky== "Target" and fP.Part 
then
 
return
 fP.Part 
end
 
end
 
return
 Wy(self,Ky)
end
))fP.OldIndex=Wy 
end
)
end
 
end
 
local
 
function
 r0(Wj)if not Wj 
then
 
return
 
end
 
local
 Ms=Wj:FindFirstChild( "Stun" )if Ms and Ms:IsA( "NumberValue" )and Ms.Value~= 0 
then
 Ms.Value= 0 
end
 
local
 No=Wj:FindFirstChild( "Busy" )if No and No:IsA( "BoolValue" )and No.Value 
then
 No.Value=false 
end
 
end
 
local
 
function
 kT(s4)if not(s4 and s4:IsA( "TextLabel" ))
then
 
return
 false 
end
 
local
 lb=s4 .TextColor3 
return
(lb==Color3 .new( 1 , 1 , 1 ))or(lb.R>0.94 and lb.G>0.94 and lb.B>0.94)
end
 
local
 
function
 yd(Fw,XC)if not Fw or not XC 
then
 
return
  "UNKNOWN" , 0 
end
 
local
 Ss=jQ.Character if not Ss or Fw.Parent~=Ss 
then
 
return
  "UNEQUIPPED" , 0 
end
 
local
 Ao=mj(jQ, "PlayerGui" , "Main" , "Skills" )
local
 Oe=Ao and Ao:FindFirstChild(Fw.Name)if not Oe 
then
 
return
  "UNKNOWN" , 0 
end
 
local
 YW=Oe:FindFirstChild(XC)if not YW 
then
 
return
  "UNKNOWN" , 0 
end
 
local
 XN=YW:FindFirstChild( "Title" )
local
 nB=YW:FindFirstChild( "Cooldown" )
local
 RM=(nB and nB:IsA( "GuiObject" )and tonumber(nB.Size.X.Scale))or  0 if XN and XN:IsA( "TextLabel" )
then
 if kT(XN)
then
 
local
 xj=Fw.Name.. ":" ..XC JC[xj]=nil if RM<=0.025 
then
 
return
  "READY" , 0 
end
 
return
  "COOLDOWN" ,RM 
end
 
local
 JB=false for LG,Gq in ipairs(Oe:GetChildren())
do
 if Gq~=YW and Gq:IsA( "GuiObject" )
then
 
local
 nM=Gq:FindFirstChild( "Title" )if kT(nM)
then
 JB=true break 
end
 
end
 
end
 
local
 ri=OH.GlobalMod 
local
 tO=ri and ri.busy~=nil and ri.busy~=false 
local
 mI=os.clock()-(DR[Fw]or  0 )if JB and not tO and mI>=0.32 
then
 
return
  "UNLEARNED_NOW" , 1 
end
 
end
 if nB and nB:IsA( "GuiObject" )
then
 if RM<=0.025 
then
 
return
  "READY" , 0 
end
 
return
  "COOLDOWN" ,RM 
end
 
return
  "UNKNOWN" , 0 
end
 
local
 
function
 v4(c4,N4,Ib)
local
 wg=Lp[c4]if wg and N4>0.05 and N4<0.95 
then
 
local
 hG=(Ib-wg)/math.max( 1 -N4,0.05)if hG>=1.5 and hG<= 45 
then
 Ob[c4]=hG 
end
 
end
 
local
 ky=Ob[c4]or 8.0 Ry[c4]=Ib+math.clamp(N4*ky,0.35,14.0)
end
 
local
 
function
 Ce(af,YV)if not af or not YV 
then
 
return
 nil 
end
 
local
 xn=mj(jQ, "PlayerGui" , "Main" , "Skills" ,af.Name,YV)if not xn 
then
 
return
 nil 
end
 for fc,iD in ipairs(xn:GetDescendants())
do
 if iD:IsA( "GuiButton" )
then
 
local
 KQ=string.lower(tostring(iD.Name or  "" ))
local
 k0=iD:IsA( "TextButton" )and string.lower(tostring(iD.Text or  "" ))or  "" if KQ== "use" or k0== "use" or string.find(k0, "use" , 1 ,true)or string.find(k0, "d\195\185ng" , 1 ,true)
then
 
return
 iD 
end
 
end
 
end
 if xn:IsA( "GuiButton" )
then
 
return
 xn 
end
 
local
 ll=xn:FindFirstChildWhichIsA( "GuiButton" ,true)if ll 
then
 
return
 ll 
end
 if xn.Parent and xn.Parent:IsA( "GuiButton" )
then
 
return
 xn.Parent 
end
 
return
 nil 
end
 
local
 
function
 nf(Ks,PJ)if not Ks 
then
 
return
 false 
end
 
local
 hg=false if type(firesignal)== "function" 
then
 if not PJ 
then
 pcall(firesignal,Ks.MouseButton1Down)pcall(firesignal,Ks.Activated)
else
 pcall(firesignal,Ks.MouseButton1Up)pcall(firesignal,Ks.MouseButton1Click)
end
 hg=true 
end
 if type(getconnections)== "function" 
then
 
local
 q9=(not PJ)and{Ks.MouseButton1Down,Ks.Activated,Ks.TouchTap}or{Ks.MouseButton1Up,Ks.MouseButton1Click}for j5,B6 in ipairs(q9)
do
 if B6 
then
 
local
 WM,G8=pcall(getconnections,B6)if WM and type(G8)== "table" 
then
 for Z1,KX in ipairs(G8)
do
 if type(KX.Fire)== "function" 
then
 pcall(KX.Fire,KX)hg=true 
elseif
 type(KX.Function)== "function" 
then
 task.spawn(pcall,KX.Function)hg=true 
end
 
end
 
end
 
end
 
end
 
local
 qN=(not PJ)and Ks.InputBegan or Ks.InputEnded if qN 
then
 
local
 Kn,rV=pcall(getconnections,qN)if Kn and type(rV)== "table" and#rV> 0 
then
 
local
 YY=Ks.AbsolutePosition+(Ks.AbsoluteSize*0.5)
local
 oG={UserInputType=Enum.UserInputType.Touch,UserInputState=(not PJ)and Enum.UserInputState.Begin or Enum.UserInputState.End,Position=Vector3 .new(YY.X,YY.Y, 0 ),KeyCode=Enum.KeyCode.Unknown,}for oE,H6 in ipairs(rV)
do
 if type(H6 .Function)== "function" 
then
 task.spawn(pcall,H6 .Function,oG,false)hg=true 
end
 
end
 
end
 
end
 
end
 
return
 hg 
end
 
local
 
function
 Yp(wR,Np)if not wR or not wR.Parent or not wR.Visible 
then
 
return
 false, 0 , 0 
end
 
local
 v0=wR.AbsoluteSize if v0 .X<= 4 or v0 .Y<= 4 
then
 
return
 false, 0 , 0 
end
 
local
 sr,bS,Nj=pcall(
function
()
local
 BK=game:GetService( "GuiService" ):GetGuiInset()
local
 p8=wR.AbsolutePosition 
local
 ss=p8 .X+v0 .X*0.5 
local
 y3=p8 .Y+v0 .Y*0.5+BK.Y 
local
 s7=game:GetService( "VirtualInputManager" )s7:SendMouseButtonEvent(ss,y3, 0 ,Np,game, 1 )
return
 ss,y3 
end
)if sr 
then
 
return
 true,bS,Nj 
end
 
return
 false, 0 , 0 
end
 
local
 
function
 JD(Ul,Tt,J9,vT,Bz)r3()JM()
local
 AO={}fP.CF=Ul fP.Part=J9 fP.Active=true for K4,q7 in ipairs(OH.MouseMods)
do
 if type(q7)== "table" 
then
 pcall(
function
()q7 .Hit=Ul if J9 
then
 q7 .Target=J9 
end
 if Bz and(Tt-Bz).Magnitude>0.5 
then
 q7 .UnitRay=Ray.new(Bz,(Tt-Bz).Unit)
end
 
end
)
local
 cC,sV=pcall(getmetatable,q7)if cC and type(sV)== "table" and type(sV.__index)== "function" and sV.__newindex==nil 
then
 
local
 TS=sV.__index 
local
 S6=rawget(q7, "Hit" )pcall(
function
()rawset(q7, "Hit" ,nil)sV.__index=
function
(xi,aK)if aK== "Hit" 
then
 
return
 fP.CF 
elseif
 aK== "Target" and fP.Part 
then
 
return
 fP.Part 
end
 
return
 TS(xi,aK)
end
 sV.__newindex=
function
(vO,xz,Ju)if xz== "Hit" 
then
 S6=Ju 
return
 
end
 rawset(vO,xz,Ju)
end
 table.insert(AO,
function
()sV.__index=TS sV.__newindex=nil rawset(q7, "Hit" ,S6)
end
)
end
)
end
 
end
 
end
 
local
 
function
 MD()
local
 vo=fP.CF 
local
 KY=vo.Position for Mk,dp in ipairs(OH.MouseMods)
do
 if type(dp)== "table" 
then
 pcall(
function
()dp.Hit=vo 
end
)
end
 
end
 if vT and vT.Parent 
then
 pcall(
function
()for xU,WR in ipairs(vT:GetDescendants())
do
 if WR.Name== "MousePos" 
then
 if WR:IsA( "Vector3Value" )
then
 WR.Value=KY 
elseif
 WR:IsA( "CFrameValue" )
then
 WR.Value=vo 
end
 
end
 
end
 
end
)
end
 
local
 e7=workspace.CurrentCamera if e7 and(e7 .CFrame.Position-KY).Magnitude>1.5 
then
 pcall(
function
()e7 .CFrame=CFrame.lookAt(e7 .CFrame.Position,KY)
end
)
end
 
end
 MD()pcall(
function
()D6:UnbindFromRenderStep(CK)
end
)pcall(
function
()D6:BindToRenderStep(CK,Enum.RenderPriority.First.Value,MD)
end
)
return
 
function
(Yd,ez)if Yd 
then
 fP.CF=Yd if ez 
then
 fP.Part=ez 
end
 MD()
return
 
end
 fP.Active=false pcall(
function
()D6:UnbindFromRenderStep(CK)
end
)for gE,Lv in ipairs(AO)
do
 pcall(Lv)
end
 table.clear(AO)
end
 
end
 
local
 
function
 K1(uf,CW,OL,WT,ce,Nm)r3()
local
 tn,vG,R6=Sp()if not tn or not vG or not R6 
then
 
return
 false 
end
 
local
 Pn=(typeof(CW)== "EnumItem" )and CW or Enum.KeyCode[tostring(CW)]if not Pn 
then
 
return
 false 
end
 
local
 M8=Pn.Name uf=uf or tn:FindFirstChildOfClass( "Tool" )if not uf or uf.Parent~=tn 
then
 
return
 false 
end
 r0(tn)
local
 
function
 Uo(SX)
local
 p1,DX,dY=Sp()
local
 pU=(dY and dY.Position)or R6 .Position 
local
 Id=SX-pU if Id.Magnitude> 1 
then
 
return
 CFrame.lookAt(SX,SX+Id.Unit),pU 
end
 
return
 CFrame.new(SX),pU 
end
 
local
 Dt=OL or(R6 .Position+R6 .CFrame.LookVector* 45 )
local
 wx,Ww=Uo(Dt)
local
 sX=math.clamp(tonumber(ce)or 0.12,0.08,0.45)
local
 bD=OH.GlobalMod if bD and bD.busy 
then
 
local
 jr=os.clock()+0.45 while bD.busy and os.clock()<jr 
do
 r0(tn)if Nm 
then
 
local
 x5=Nm()if x5 
then
 Dt=x5 wx=Uo(Dt)
end
 
end
 task.wait(0.04)
end
 
end
 
local
 cl=uf.Name.. ":" ..M8 
local
 zR=os.clock()Lp[cl]=zR Ry[cl]=zR+(Ob[cl]or 2.0)
local
 Z9=JD(wx,Dt,WT,uf,Ww)
local
 XW=false 
local
 
function
 R1()if bD and bD.busy~=nil and bD.busy~=false 
then
 
return
 true 
end
 
local
 xB,x7=yd(uf,M8)if xB== "COOLDOWN" and x7>0.01 
then
 
return
 true 
end
 
local
 FJ=uf:FindFirstChild( "Holding" )if FJ and FJ:IsA( "BoolValue" )and FJ.Value==true 
then
 
return
 true 
end
 
local
 Fs=tn:FindFirstChild( "Busy" )if Fs and Fs:IsA( "BoolValue" )and Fs.Value==true 
then
 
return
 true 
end
 
return
 false 
end
 
local
 N6=pcall(
function
()
local
 QK=Instance.new( "BindableEvent" )
local
 _c=Vector2 .new( 400 , 300 )pcall(
function
()
local
 XL=game:GetService( "GuiService" )_c=tG:GetMouseLocation()-XL:GetGuiInset()
end
)
local
 Qx={KeyCode=Pn,UserInputState=Enum.UserInputState.Begin,Position=_c,Changed=QK.Event,}if bD and type(bD.casFunc)== "function" 
then
 task.spawn(
function
()pcall(bD.casFunc, "DevilFruit" ,Enum.UserInputState.Begin,Qx,Pn)
end
)
end
 task.wait(0.05)if Nm 
then
 
local
 ma=Nm()if ma 
then
 Dt=ma wx=Uo(Dt)Z9(wx,WT)
end
 
end
 
local
 Fp=nil 
local
 UL=false 
local
 aW,dI,HV=false, 0 , 0 
local
 TM=false if not R1()
then
 Fp=Ce(uf,M8)if Fp 
then
 UL=nf(Fp,false)task.wait(0.03)
end
 
end
 if not R1()
then
 Fp=Fp or Ce(uf,M8)if Fp 
then
 aW,dI,HV=Yp(Fp,true)
end
 pcall(
function
()game:GetService( "VirtualInputManager" ):SendKeyEvent(true,Pn,false,game)TM=true 
end
)
end
 
local
 Z8=math.max(sX-0.05,0.05)
local
 IS=os.clock()+Z8 while os.clock()<IS 
do
 if Nm 
then
 
local
 xO=Nm()if xO 
then
 Dt=xO wx=Uo(Dt)Z9(wx,WT)
end
 
end
 task.wait(0.04)
end
 Qx.UserInputState=Enum.UserInputState.End pcall(QK.Fire,QK, "UserInputState" )if UL and Fp 
then
 nf(Fp,true)
end
 if aW 
then
 pcall(
function
()game:GetService( "VirtualInputManager" ):SendMouseButtonEvent(dI,HV, 0 ,false,game, 1 )
end
)
end
 if TM 
then
 pcall(
function
()game:GetService( "VirtualInputManager" ):SendKeyEvent(false,Pn,false,game)
end
)
end
 task.wait(0.07)if bD 
then
 
local
 nd=os.clock()+1.65 while bD.busy==uf.Name and os.clock()<nd 
do
 if Nm 
then
 
local
 QJ=Nm()if QJ 
then
 Dt=QJ wx=Uo(Dt)Z9(wx,WT)
end
 
end
 task.wait(0.04)
end
 
end
 pcall(QK.Destroy,QK)XW=true 
end
)Z9(nil)if uf and uf.Parent==tn 
then
 
local
 uY,yz=yd(uf,M8)if uY== "COOLDOWN" and yz>0.02 
then
 v4(cl,yz,os.clock())
end
 
local
 oa=uf:FindFirstChild( "Holding" )if oa and oa:IsA( "BoolValue" )and oa.Value 
then
 
local
 Wo,mS=Sp()if mS 
then
 pcall(mS.UnequipTools,mS)
end
 
end
 
end
 
return
 N6 and XW 
end
 
local
 
function
 Wi(yU,Nq)if not yU or not Nq 
then
 
return
 false 
end
 
local
 Kx,dC,Wn=Sp()if not Kx or not dC or not Wn or yU.Parent~=Kx 
then
 
return
 false 
end
 
local
 NP=Nq-Wn.Position if NP.Magnitude<= 1 
then
 
return
 false 
end
 
local
 hF=yU:FindFirstChild( "LeftClickRemote" )if hF and hF:IsA( "RemoteEvent" )
then
 pcall(hF.FireServer,hF,NP.Unit, 1 )
return
 true 
end
 if N5(yU)== "Fruit" and(os.clock()-wM>=0.42)
then
 
local
 bf=dC:FindFirstChildOfClass( "RemoteFunction" )if bf 
then
 wM=os.clock()task.spawn(
function
()pcall(bf.InvokeServer,bf, "TAP" )
end
)
return
 true 
end
 
end
 
return
 false 
end
 
local
 yq={Buddha={Z=true},Diamond={Z=true},Portal={C=true,V=true},Door={C=true,V=true},Rubber={V=true},Phoenix={V=true},Mammoth={V=true},[ "T-Rex" ]={V=true},Venom={V=true},Gas={V=true},Tiger={V=true},Leopard={V=true},Yeti={V=true},Kitsune={V=true},Dragon={V=true},Werewolf={V=true},Empyrean={V=true},Fiend={V=true},}
local
 
function
 LJ(Un,MP)if MP== "Fruit" 
then
 
local
 pp=tostring(Un and Un.Name or  "" )
local
 eh=nil for NH,Io in pairs(yq)
do
 if string.sub(pp, 1 ,#NH)==NH or string.find(string.lower(pp),string.lower(NH), 1 ,true)
then
 eh=Io break 
end
 
end
 
local
 ni={}for n5,q6 in ipairs({ "Z" , "X" , "C" , "V" })
do
 if not(eh and eh[q6])
then
 table.insert(ni,q6)
end
 
end
 
return
 ni 
elseif
 MP== "Melee" 
then
 
return
{ "Z" , "X" , "C" }
elseif
 MP== "Sword" 
then
 
return
{ "Z" , "X" }
elseif
 MP== "Gun" 
then
 
return
{ "Z" , "X" }
end
 
return
{ "Z" , "X" }
end
 
local
 YX={ "Melee" , "Sword" , "Fruit" , "Gun" }
local
 MU={Melee= "Melee" ,Sword= "Ki\225\186\191m" ,Fruit= "Tr\195\161i \195\129c Qu\225\187\183" ,Gun= "S\195\186ng" ,}
local
 
function
 E3()
local
 Ow={}
local
 fS={}
local
 yc={}for Gy,KE in ipairs({jQ.Character,jQ:FindFirstChildOfClass( "Backpack" )})
do
 if KE 
then
 for qj,RQ in ipairs(KE:GetChildren())
do
 if RQ:IsA( "Tool" )and not yc[RQ]
then
 
local
 rw=N5(RQ)if rw== "Melee" or rw== "Sword" or rw== "Fruit" or rw== "Gun" 
then
 yc[RQ]=true 
local
 Dh={Tool=RQ,Kind=rw,LabelVi=MU[rw]or rw,Keys=LJ(RQ,rw),}if not Ow[rw]
then
 Ow[rw]=Dh 
else
 table.insert(fS,Dh)
end
 
end
 
end
 
end
 
end
 
end
 
local
 HM={}for iX,Wa in ipairs(YX)
do
 if Ow[Wa]
then
 table.insert(HM,Ow[Wa])
end
 
end
 for Cv,u0 in ipairs(fS)
do
 table.insert(HM,u0)
end
 
return
 HM 
end
 
local
 
function
 nr(oS)if not oS or not oS.Parent 
then
 
return
 false,nil,- 999 
end
 
local
 V4=oS:FindFirstChild( "HealthBBG" )or oS:FindFirstChild( "HealthBBG" ,true)
local
 mQ=nil if V4 
then
 pcall(
function
()for Ji,Hr in ipairs(V4:GetDescendants())
do
 if Hr:IsA( "TextLabel" )and type(Hr.Text)== "string" 
then
 
local
 pW=string.match(Hr.Text, "([%d,]+)%s*/%s*[%d,]+" )if pW 
then
 
local
 U2=tonumber((string.gsub(pW, "," , "" )))if U2~=nil 
then
 mQ=U2 break 
end
 
end
 
end
 
end
 
end
)
end
 if mQ~=nil and mQ<= 0 
then
 
return
 false,nil,- 999 
end
 if mQ==nil 
then
 
local
 HY=false pcall(
function
()for FS,IQ in ipairs(oS:GetChildren())
do
 if IQ.Name== "Health" and IQ:IsA( "ValueBase" )
then
 
local
 xd=tonumber(IQ.Value)if xd~=nil and xd<= 0 
then
 HY=true 
end
 
end
 
end
 
local
 _W=oS:FindFirstChildOfClass( "Humanoid" )if _W and _W.MaxHealth> 0 and _W.Health<= 0 
then
 HY=true 
end
 
end
)if HY 
then
 
return
 false,nil,- 999 
end
 
end
 
local
 dL=oS:FindFirstChild( "HumanoidRootPart" )or oS:FindFirstChild( "RootPart" )if not(dL and dL:IsA( "BasePart" ))
then
 pcall(
function
()if oS:IsA( "Model" )and oS.PrimaryPart 
then
 dL=oS.PrimaryPart 
end
 if not(dL and dL:IsA( "BasePart" ))and V4 and V4:IsA( "BillboardGui" )and V4 .Adornee and V4 .Adornee:IsA( "BasePart" )
then
 dL=V4 .Adornee 
end
 if not(dL and dL:IsA( "BasePart" ))
then
 dL=oS:FindFirstChild( "HumanoidRootPart" ,true)or oS:FindFirstChildWhichIsA( "BasePart" ,true)
end
 
end
)
end
 if not(dL and dL:IsA( "BasePart" ))
then
 
return
 false,nil,- 999 
end
 
local
 zN=dL.Position.Y pcall(
function
()for sa,cR in ipairs(oS:GetDescendants())
do
 if cR:IsA( "BasePart" )
then
 
local
 dm=cR.Position.Y+(cR.Size.Y*0.45)if dm>zN 
then
 zN=dm 
end
 
end
 
end
 
end
)
return
 true,dL,zN 
end
 
local
 
function
 _k(Is,TZ)if not Is or not Is:IsA( "Model" )
then
 
return
 false 
end
 if TZ 
then
 
local
 Zp=string.lower(Is.Name)if string.find(Zp, "leviathan" , 1 ,true)
then
 
return
 false 
end
 
return
 true 
end
 
local
 mR=string.lower(Is.Name)if string.find(mR, "seabeast" , 1 ,true)or string.find(mR, "sea beast" , 1 ,true)
then
 
return
 true 
end
 
local
 QV=Is:FindFirstChild( "HealthBBG" )if QV 
then
 
local
 dl=false pcall(
function
()for ny,M7 in ipairs(QV:GetDescendants())
do
 if M7:IsA( "TextLabel" )and string.find(string.lower(tostring(M7 .Text or  "" )), "sea beast" , 1 ,true)
then
 dl=true break 
end
 
end
 
end
)if dl 
then
 
return
 true 
end
 
end
 
return
 false 
end
 
local
 
function
 qO(B9,RH)
local
 Ll,im,JL=Sp()
local
 _m=B9 or(JL and JL.Position)if not _m 
then
 
return
 nil,nil,- 999 
end
 
local
 hK=tonumber(RH)or  3800 
local
 YL,SM,_n=nil,nil,- 999 
local
 H8=math.huge 
local
 
function
 Mf(Gj,Ai)if not _k(Gj,Ai)
then
 
return
 
end
 
local
 Uq,GR,hB=nr(Gj)if not Uq or not GR 
then
 
return
 
end
 
local
 k1=Vector3 .new(GR.Position.X-_m.X, 0 ,GR.Position.Z-_m.Z).Magnitude 
local
 Qu=JL and(GR.Position-JL.Position).Magnitude or k1 if math.min(k1,Qu)<=hK 
then
 
local
 ig=(GR.Position.Y<- 240 and hB<- 120 )and  5000 or  0 
local
 wF=Qu+ig if wF<H8 
then
 H8=wF YL=Gj SM=GR _n=hB 
end
 
end
 
end
 
local
 py=workspace:FindFirstChild( "SeaBeasts" )if py 
then
 for O4,Q0 in ipairs(py:GetChildren())
do
 Mf(Q0,true)if not Q0:IsA( "Model" )
then
 for NI,Fm in ipairs(Q0:GetChildren())
do
 Mf(Fm,true)
end
 
end
 
end
 
end
 if not YL 
then
 
local
 oA=workspace:FindFirstChild( "Enemies" )if oA 
then
 for nC,pM in ipairs(oA:GetChildren())
do
 Mf(pM,false)
end
 
end
 
end
 if not YL 
then
 for Pq,Qz in ipairs(workspace:GetChildren())
do
 if Qz:IsA( "Model" )
then
 Mf(Qz,false)
end
 
end
 
local
 KR=workspace:FindFirstChild( "Map" )if KR and not YL 
then
 for FZ,UQ in ipairs(KR:GetChildren())
do
 if string.find(string.lower(UQ.Name), "water" , 1 ,true)or string.find(string.lower(UQ.Name), "trial" , 1 ,true)
then
 for JX,EQ in ipairs(UQ:GetChildren())
do
 Mf(EQ,false)
end
 
end
 
end
 
end
 
end
 
return
 YL,SM,_n 
end
 
local
 
function
 S8(OD,Sb)
local
 DV=OD.Tool if not DV or not DV.Parent 
then
 
return
 false 
end
 
local
 Tf=(jQ.Character~=nil and DV.Parent==jQ.Character)for E8,em in ipairs(OD.Keys)
do
 
local
 KD=DV.Name.. ":" ..em if Sb>=(JC[KD]or  0 )
then
 if Tf 
then
 
local
 un,_j=yd(DV,em)if un== "READY" 
then
 
return
 true 
elseif
 un== "COOLDOWN" 
then
 v4(KD,_j,Sb)
elseif
 un== "UNLEARNED_NOW" 
then
 JC[KD]=Sb+3.0 
elseif
 Sb>=(Ry[KD]or  0 )
then
 
return
 true 
end
 
else
 if Sb>=(Ry[KD]or  0 )
then
 
return
 true 
end
 
end
 
end
 
end
 
return
 false 
end
 fX=
function
(AS,VQ,lO,R7)
local
 Lj,fu,DQ if AS 
then
 Lj,fu,DQ=nr(AS)
else
 AS,fu,DQ=qO(VQ, 3800 )Lj=(AS~=nil and fu~=nil)
end
 if not Lj or not fu 
then
 
return
 false, "none" ,nil 
end
 
local
 kw=fu.Position if kw.Y<- 240 and DQ<- 120 
then
 
return
 false, "submerged" ,kw 
end
 
local
 Gk,d7,E4=Sp()if not Gk or not d7 or not E4 
then
 
return
 false, "nobody" ,kw 
end
 r0(Gk)OA()wm()
local
 gr=os.clock()if(gr-Fi)>=2.0 
then
 Fi=gr uj()
end
 
local
 sy=math.clamp((VQ and VQ.Y)or-4.25,- 15 , 10 )
local
 cS=d7 .Health/math.max(d7 .MaxHealth, 1 )if cS<0.48 
then
 wB=math.max(wB,gr+2.8)
end
 
local
 VI=(gr<wB)and(cS<0.74)
local
 
function
 H4()
local
 Xd,u7,VS=nr(AS)
local
 SP=(u7 and u7 .Position)or(fu.Parent and fu.Position)or kw 
local
 Dj=(VS and VS>- 500 )and VS or DQ 
local
 Oj=(Dj>sy+ 12 )and math.clamp(Dj- 18 ,sy+ 26 ,sy+ 54 )or(sy+ 40 )
local
 yx=Vector3 .new(SP.X,Oj,SP.Z)
local
 Kw=os.clock()*1.35 
local
 eG=VI and  102 or  50 
local
 KH=VI and(sy+ 122 )or(sy+ 76 )
local
 v2=Vector3 .new(SP.X+math.cos(Kw)*eG,KH,SP.Z+math.sin(Kw)*eG)
return
 v2,yx 
end
 
local
 qc,Zq=H4()
local
 Ho=(E4 .Position-qc).Magnitude 
local
 Rq=(E4 .Position-Zq).Magnitude if Ho> 150 and Rq> 180 
then
 p9(qc,lO, 48 ,Zq,R7,false)
else
 p9(qc,lO, 48 ,Zq,R7,true)
end
 
local
 Bx,n8,gf=Sp()if not gf or(gf.Position-Zq).Magnitude> 270 
then
 
return
 true, "approaching" ,kw 
end
 
local
 IG=E3()if#IG== 0 
then
 
return
 true, "noweapon" ,kw 
end
 
local
 Vh=#IG if P2< 1 or P2>Vh 
then
 P2= 1 
end
 
local
 l_=nil 
local
 S2=nil for XI= 0 ,Vh- 1 
do
 
local
 Tu=((P2- 1 +XI)%Vh)+ 1 
local
 Bg=IG[Tu]if S8(Bg,os.clock())
then
 l_=Bg S2=Tu break 
end
 
end
 if not l_ 
then
 S2=P2 l_=IG[S2]
end
 P2=(S2%Vh)+ 1 if l_ and l_.Tool 
then
 
local
 Ou=(lO or  "Sea Beast" ).. " [" ..tostring(l_.LabelVi or l_.Kind).. ": " ..tostring(l_.Tool.Name).. "]" 
local
 N0=(l_.Tool.Parent==Gk)if LY(l_.Tool)
then
 if not N0 
then
 DR[l_.Tool]=os.clock()
local
 AU=os.clock()+0.24 while os.clock()<AU 
do
 if R7 and R7()
then
 
return
 true, "aborted" ,kw 
end
 qc,Zq=H4()p9(qc,Ou, 48 ,Zq,R7,true)
local
 Y9=mj(jQ, "PlayerGui" , "Main" , "Skills" ,l_.Tool.Name)if Y9 and(os.clock()-DR[l_.Tool])>=0.14 
then
 break 
end
 task.wait(0.04)
end
 
elseif
 not DR[l_.Tool]
then
 DR[l_.Tool]=os.clock()-1.0 
end
 for mu,AF in ipairs(l_.Keys)
do
 if R7 and R7()
then
 break 
end
 
local
 yl,m4,d3=nr(AS)if not yl or(m4 .Position.Y<- 240 and d3<- 120 )
then
 break 
end
 if l_.Tool.Parent~=jQ.Character 
then
 if not LY(l_.Tool)
then
 break 
end
 DR[l_.Tool]=os.clock()task.wait(0.12)
end
 
local
 uP=l_.Tool.Name.. ":" ..AF 
local
 KT=os.clock()if KT>=(JC[uP]or  0 )
then
 
local
 yB,fp=yd(l_.Tool,AF)if yB== "COOLDOWN" 
then
 v4(uP,fp,KT)
elseif
 yB== "UNLEARNED_NOW" 
then
 JC[uP]=KT+3.0 
elseif
 yB== "READY" or((yB== "UNKNOWN" or yB== "UNEQUIPPED" )and KT>=(Ry[uP]or  0 ))
then
 qc,Zq=H4()
local
 RP=Ou.. " (" ..AF.. ")" p9(qc,RP, 48 ,Zq,R7,true)K1(l_.Tool,AF,Zq,m4 or fu,0.12,
function
()
local
 t5,fD=H4()p9(t5,RP, 48 ,fD,R7,true)
return
 fD 
end
)
end
 
end
 
end
 if l_.Kind== "Fruit" or l_.Kind== "Gun" 
then
 qc,Zq=H4()p9(qc,Ou, 48 ,Zq,R7,true)Wi(l_.Tool,Zq)
end
 
end
 
end
 
return
 true, "attacking" ,kw 
end
 
local
 vJ= 0 
local
 n6= 0 
local
 uU= 0 
local
 vZ=setmetatable({},{__mode= "k" })
local
 
function
 iB(EF,gJ)if not gJ 
then
 
return
 false 
end
 
local
 km=os.clock()
local
 q_=vZ[gJ]if q_ and(km-q_.At)<0.9 
then
 
return
 q_.Big 
end
 
local
 Vk=false 
local
 AC,rZ=pcall(gJ.GetExtentsSize,gJ)if AC and rZ and rZ.Y> 14 
then
 Vk=true 
elseif
 EF 
then
 
local
 lq=mj(EF, "Data" , "DevilFruit" )
local
 eo=gJ:FindFirstChildOfClass( "Tool" )if lq and string.find(tostring(lq.Value), "Buddha" , 1 ,true)and eo and N5(eo)== "Fruit" 
then
 Vk=true 
end
 
end
 vZ[gJ]={Big=Vk,At=km}
return
 Vk 
end
 JZ=
function
(n9,wl,qR,P9,si)if not n9 or not n9 .Parent or not n9 .Character 
then
 
return
 false 
end
 
local
 mV=n9 .Character 
local
 Kl,jO,pS=wz(mV)if not Kl or not jO or not pS 
then
 
return
 false 
end
 
local
 Ca,b0,TT=Sp()if not Ca or not b0 or not TT 
then
 
return
 false 
end
 r0(Ca)OA()wm()
local
 d1=os.clock()if(d1-uU)>=1.8 
then
 uU=d1 uj()
end
 
local
 BY=iB(n9,mV)
local
 Jx=b0 .Health/math.max(b0 .MaxHealth, 1 )if Jx<0.35 
then
 n6=math.max(n6,d1+2.5)
end
 
local
 Wx=(d1<n6)and(Jx<0.70)
local
 uC=qR or Vector3 .new(28700.875,14889.656,-154.111)
local
 Wf=math.max((tonumber(P9)or  165 )- 16 , 75 )
local
 vE=math.clamp(math.floor((jO.Health/math.max(jO.MaxHealth, 1 ))* 100 +0.5), 0 , 100 )
local
 _i=wl and  "Ng\198\176\225\187\157i l\225\186\161" or  " \196\144\225\187\145i th\225\187\167" 
local
 _0=DO(string.format( "V\195\178ng PvP: \196\144ang spam chi\195\170u h\225\186\161 %s %s (%d%% HP)..." ,_i,n9 .Name,vE),string.format( "PvP Arena: Spamming skills on %s (%d%% HP)..." ,n9 .Name,vE))
local
 
function
 Ct()
local
 Rj=(pS and pS.Parent)and pS.Position or uC 
local
 ks=(pS and pS.Parent)and pS.AssemblyLinearVelocity or Vector3 .zero if ks.Magnitude> 85 
then
 ks=ks.Unit* 85 
end
 
local
 KV=Rj+Vector3 .new(ks.X,ks.Y*0.35,ks.Z)*0.11 
local
 C6=os.clock()
local
 gt,U5,gI if Wx 
then
 gt,U5,gI= 46 , 28 ,3.1 
elseif
 BY 
then
 gt,U5,gI= 27 , 13 ,3.6 
else
 gt,U5,gI=11.5,6.5,4.5 
end
 
local
 mx=C6*gI 
local
 Gz=Rj+Vector3 .new(math.cos(mx)*gt,U5,math.sin(mx)*gt)
local
 P0=Gz-uC if P0 .Magnitude>Wf 
then
 Gz=uC+P0 .Unit*Wf 
end
 if Gz.Y<uC.Y- 4 
then
 Gz=Vector3 .new(Gz.X,uC.Y+ 5 ,Gz.Z)
end
 
return
 Gz,KV 
end
 
local
 tZ,s1=Ct()if(TT.Position-tZ).Magnitude> 110 
then
 p9(tZ,_0, 22 ,s1,si,false)
else
 p9(tZ,_0, 22 ,s1,si,true)
end
 
local
 gM,Kb,r4=Sp()if not r4 
then
 
return
 false 
end
 
local
 iU=mV:FindFirstChild( "HumanoidRootPart" )or mV:FindFirstChild( "Head" )or pS 
local
 m9=E3()if#m9== 0 
then
 if(r4 .Position-pS.Position).Magnitude<= 55 
then
 Pi(mV,{})
end
 
return
 true 
end
 
local
 g6=#m9 if vJ< 1 or vJ>g6 
then
 vJ= 1 
end
 
local
 cx=nil 
local
 _5=nil for PV= 0 ,g6- 1 
do
 
local
 fU=((vJ- 1 +PV)%g6)+ 1 
local
 be=m9[fU]if S8(be,os.clock())
then
 cx=be _5=fU break 
end
 
end
 if not cx 
then
 _5=vJ cx=m9[_5]
end
 vJ=(_5%g6)+ 1 
local
 R4=false if cx and cx.Tool 
then
 
local
 dP=_0 .. " [" ..tostring(cx.LabelVi or cx.Kind).. ": " ..tostring(cx.Tool.Name).. "]" 
local
 pH=(cx.Tool.Parent==Ca)if LY(cx.Tool)
then
 if not pH 
then
 DR[cx.Tool]=os.clock()
local
 Rg=os.clock()+0.20 while os.clock()<Rg 
do
 if(si and si())or not wz(mV)
then
 break 
end
 tZ,s1=Ct()p9(tZ,dP, 22 ,s1,si,true)if(cx.Kind== "Melee" or cx.Kind== "Sword" )and(not BY)and(not Wx)
then
 
local
 HD,MJ,ah=Sp()if ah and(ah.Position-pS.Position).Magnitude<= 46 
then
 Pi(mV,{},true)
end
 
end
 
local
 E7=mj(jQ, "PlayerGui" , "Main" , "Skills" ,cx.Tool.Name)if E7 and(os.clock()-DR[cx.Tool])>=0.12 
then
 break 
end
 task.wait(0.04)
end
 
elseif
 not DR[cx.Tool]
then
 DR[cx.Tool]=os.clock()-1.0 
end
 for TW,Jw in ipairs(cx.Keys)
do
 if si and si()
then
 break 
end
 if not wz(mV)or mV:FindFirstChildOfClass( "ForceField" )
then
 break 
end
 if cx.Tool.Parent~=jQ.Character 
then
 if not LY(cx.Tool)
then
 break 
end
 DR[cx.Tool]=os.clock()task.wait(0.10)
end
 
local
 Sd=cx.Tool.Name.. ":" ..Jw 
local
 mk=os.clock()if mk>=(JC[Sd]or  0 )
then
 
local
 qL,GQ=yd(cx.Tool,Jw)if qL== "COOLDOWN" 
then
 v4(Sd,GQ,mk)
elseif
 qL== "UNLEARNED_NOW" 
then
 JC[Sd]=mk+3.0 
elseif
 qL== "READY" or((qL== "UNKNOWN" or qL== "UNEQUIPPED" )and mk>=(Ry[Sd]or  0 ))
then
 tZ,s1=Ct()
local
 NS=dP.. " (" ..Jw.. ")" p9(tZ,NS, 22 ,s1,si,true)if K1(cx.Tool,Jw,s1,iU,0.10,
function
()
local
 EC,Xh=Ct()p9(EC,NS, 22 ,Xh,si,true)
return
 Xh 
end
)
then
 R4=true 
end
 
end
 
end
 
end
 tZ,s1=Ct()p9(tZ,dP, 22 ,s1,si,true)if cx.Kind== "Fruit" or cx.Kind== "Gun" 
then
 Wi(cx.Tool,s1)
elseif
(not BY)and(not Wx)
then
 
local
 kv,YZ,a_=Sp()if a_ and(a_.Position-pS.Position).Magnitude<= 48 
then
 Pi(mV,{},true)
end
 
end
 
end
 
end
 if(not R4)and(not BY)and(not Wx)
then
 
local
 G7,PX,pm=Sp()if pm and pS.Parent and(pm.Position-pS.Position).Magnitude<= 50 
then
 Pi(mV,{})
end
 
end
 
return
 true 
end
 hw=
function
(mq,JN,M1,hb,dS,skipMob,trainMembers)
local
 Zd=workspace:FindFirstChild( "Enemies" )if not Zd 
then
 
return
{}
end
 
local
 UZ=tonumber(M1)or  320 
local
 nw=os.clock()
local
 mC=OH.MobNoCol 
local
 Ze={}
local mobList
if trainMembers then
 mobList={}
 for mob in pairs(trainMembers) do mobList[#mobList+1]=mob end
else mobList=Zd:GetChildren() end
for Al,Zv in ipairs(mobList)
do
 if#Ze>=(trainMembers and 4 or 8) 
then
 break 
end
 if Zv.Parent==Zd and (not JN or JN[Zv.Name])and not WF:GetPlayerFromCharacter(Zv) and (not skipMob or not skipMob(Zv))
then
 
local
 ML,jR,wi=wz(Zv)if ML and wi and wi.Position.Y>- 250 and(wi.Position-mq).Magnitude<UZ 
then
 if not hb or(wi.Position-hb).Magnitude<(dS or  650 )
then
 
local
 idx=#Ze+ 1 pcall(
function
()if not mC[Zv]or(nw-mC[Zv])>(trainMembers and 8 or 3.5) 
then
 mC[Zv]=nw for _,bp in ipairs(trainMembers and Zv:GetChildren() or Zv:GetDescendants())
do
 if bp:IsA( "BasePart" )and bp.CanCollide 
then
 bp.CanCollide=false 
elseif
 not trainMembers and (bp:IsA( "ParticleEmitter" )or bp:IsA( "Trail" ))and bp.Enabled 
then
 bp.Enabled=false 
end
 
end
 
else
 wi.CanCollide=false 
end
 if not trainMembers or wi.AssemblyLinearVelocity.Magnitude>0.1 then wi.AssemblyLinearVelocity=Vector3.zero end
 if not trainMembers or wi.AssemblyAngularVelocity.Magnitude>0.1 then wi.AssemblyAngularVelocity=Vector3.zero end
 if(wi.Position-mq).Magnitude> 6 
then
 
local
 ag=idx*0.785398 wi.CFrame=CFrame.new(mq.X+math.cos(ag)*1.35,mq.Y,mq.Z+math.sin(ag)*1.35)
end
 if not trainMembers or jR.WalkSpeed~=0 then jR.WalkSpeed=0 end
 if not trainMembers or jR.JumpPower~=0 then jR.JumpPower=0 end
end
)table.insert(Ze,Zv)
end
 
end
 
end
 
end
 
return
 Ze 
end
 
end
 
local
 Z7=l3(PY)or{}
do
 
local
 ng=os.time()for Hf,Ym in pairs(Z7)
do
 if type(Ym)~= "number" or ng-Ym> 1800 
then
 Z7[Hf]=nil 
end
 
end
 
end
 
local
 _M= 10 
local
 f7=_M- 1 
local
 VT,Hq 
do
 
local
 Vg=game:GetService( "GuiService" )
local
 yQ= 0 
local
 Uj={PendingJob= "" ,PendingIsHelper=false,FailedAt= 0 ,BadPublicJobs={},HelperCooldownUntil={},}Sz.__LootoraLastTpFailAt= 0 
local
 
function
 YB(X0)X0=tonumber(X0)if X0== 2753915549 or X0==85211729168715 
then
 
return
  "Sea1" 
elseif
 X0==4442272183 or X0==79091703265657 
then
 
return
  "Sea2" 
elseif
 X0==7449423635 or X0==100117331123089 
then
 
return
  "Sea3" 
end
 
return
 nil 
end
 
local
 
function
 A1(Q9)
local
 tH=Wu:FindFirstChild( "__ServerBrowser" )if not tH and Q9 and Q9> 0 
then
 tH=Wu:WaitForChild( "__ServerBrowser" ,Q9)
end
 
return
 tH 
end
 
local
 
function
 Xl(R5,...)
local
 Kc=A1( 4 )if not Kc 
then
 
return
 false,nil 
end
 
local
 Eg=tonumber(R5)or 0.28 
local
 eJ=os.clock()-yQ if eJ<Eg 
then
 task.wait(Eg-eJ)
end
 yQ=os.clock()
return
 pcall(Kc.InvokeServer,Kc,...)
end
 
local
 
function
 WB(Ha)
local
 TA,FQ=pcall(Vg.GetErrorCode,Vg)if TA and FQ~=nil 
then
 
local
 OI=tonumber(FQ.Value)if OI and OI>= 256 and OI<= 299 
then
 
return
 false 
end
 if OI and OI>= 769 and OI<= 779 
then
 
return
 true 
end
 
local
 Cc=string.lower(tostring(FQ))if string.find(Cc, "teleport" , 1 ,true)
then
 
return
 true 
end
 
end
 
local
 RC=string.lower(tostring(Ha or  "" ))if RC== "" 
then
 
return
 false 
end
 if string.find(RC, "267" , 1 ,true)or string.find(RC, "277" , 1 ,true)or string.find(RC, "268" , 1 ,true)or string.find(RC, "273" , 1 ,true)
then
 
return
 false 
end
 if string.find(RC, "773" , 1 ,true)or string.find(RC, "772" , 1 ,true)or string.find(RC, "771" , 1 ,true)or string.find(RC, "770" , 1 ,true)or string.find(RC, "769" , 1 ,true)or string.find(RC, "774" , 1 ,true)or string.find(RC, "teleport failed" , 1 ,true)or string.find(RC, "d\225\187\139ch chuy\225\187\131n th\225\186\165t b\225\186\161i" , 1 ,true)or string.find(RC, "b\225\187\139 h\225\186\161n ch\225\186\191" , 1 ,true)or string.find(RC, "place that is restricted" , 1 ,true)
then
 
return
 true 
end
 
return
 false 
end
 
local
 
function
 gs(YO)
local
 G4={}pcall(
function
()for vl,wW in ipairs(YO:GetDescendants())
do
 if wW:IsA( "TextLabel" )or wW:IsA( "TextButton" )
then
 
local
 md=tostring(wW.Text or  "" )if md~= "" 
then
 table.insert(G4,md)
end
 
end
 
end
 
end
)
return
 table.concat(G4, " | " )
end
 
local
 
function
 zW()
local
 Zl=os.clock()Uj.FailedAt=Zl Sz.__LootoraLastTpFailAt=Zl 
local
 Ug=Uj.PendingJob if type(Ug)== "string" and Ug~= "" 
then
 if Uj.PendingIsHelper 
then
 Uj.HelperCooldownUntil[string.lower(Ug)]=Zl+3.8 
else
 Uj.BadPublicJobs[Ug]=os.time()Z7[Ug]=os.time()Qr(PY,Z7)
end
 
end
 if type(Sz.__LootoraClearTpLock)== "function" 
then
 pcall(Sz.__LootoraClearTpLock)
end
 
end
 
local
 
function
 qx(PR)if not PR or PR.Name~= "ErrorPrompt" 
then
 
return
 
end
 
local
 xH=gs(PR)if WB(xH)
then
 pcall(
function
()PR.Visible=false 
end
)pcall(Vg.ClearError,Vg)zW()
end
 
end
 
local
 
function
 XH(JI)if not JI or JI.Name~= "ErrorPrompt" 
then
 
return
 
end
 task.defer(qx,JI)pcall(
function
()OG(JI:GetPropertyChangedSignal( "Visible" ):Connect(
function
()if q4()and JI.Visible 
then
 task.defer(qx,JI)
end
 
end
))
end
)
end
 task.spawn(
function
()
local
 vj,Da=pcall(game.GetService,game, "CoreGui" )if not vj or not Da 
then
 
return
 
end
 
local
 e3=Da:FindFirstChild( "RobloxPromptGui" )or Da:WaitForChild( "RobloxPromptGui" , 15 )if not e3 or not q4()
then
 
return
 
end
 
local
 iR=e3:FindFirstChild( "promptOverlay" )or e3:WaitForChild( "promptOverlay" , 15 )if not iR or not q4()
then
 
return
 
end
 for rn,B7 in ipairs(iR:GetChildren())
do
 XH(B7)
end
 OG(iR.ChildAdded:Connect(
function
(Bc)if q4()
then
 XH(Bc)
end
 
end
))
end
)OG(Vg.ErrorMessageChanged:Connect(
function
(IM)if not q4()
then
 
return
 
end
 if WB(IM)
then
 pcall(Vg.ClearError,Vg)pcall(
function
()
local
 zD=game:GetService( "CoreGui" )
local
 mU=zD and zD:FindFirstChild( "RobloxPromptGui" )
local
 ej=mU and mU:FindFirstChild( "promptOverlay" )
local
 Mw=ej and ej:FindFirstChild( "ErrorPrompt" )if Mw 
then
 Mw.Visible=false 
end
 
end
)zW()
end
 
end
))OG(sY.TeleportInitFailed:Connect(
function
(hf,Rk,TV)if not q4()
then
 
return
 
end
 if hf==nil or hf==jQ 
then
 if Uj.PendingJob ~= "" then
 warn("[Lootora Finder] TeleportInitFailed: " .. tostring(Rk) .. " | " .. tostring(TV) .. " | job=" .. tostring(Uj.PendingJob))
 end
 pcall(Vg.ClearError,Vg)zW()
end
 
end
))
local
 Kt=nil 
local
 
function
 I_(Er)
return
 type(Er)== "string" and string.match(Er, "^%x+%-%x+%-%x+%-%x+%-%x+$" )~=nil 
end
 
local
 
function
 g8(UK,EX)if not I_(UK)or UK==game.JobId or type(EX)~= "table" 
then
 
return
 false 
end
 if EX.PrivateServer==true or EX.VipServer==true or EX.VIP==true or EX.IsVip==true or EX.Reserved==true or EX.FriendsOnly==true 
then
 
return
 false 
end
 if type(EX.PrivateServerId)== "string" and EX.PrivateServerId~= "" and EX.PrivateServerId~= "0" 
then
 
return
 false 
end
 if(tonumber(EX.PrivateServerOwnerId)or  0 )~= 0 
then
 
return
 false 
end
 if type(EX.Password)== "string" and EX.Password~= "" 
then
 
return
 false 
end
 if type(EX.AccessCode)== "string" and EX.AccessCode~= "" 
then
 
return
 false 
end
 if EX.MaxPlayers~=nil and tonumber(EX.MaxPlayers)~= 12 
then
 
return
 false 
end
 
local
 KS=tonumber(EX.Count)
return
 KS~=nil and KS>= 1 and KS< 12 
end
 
local
 
function
 QR(mA)if type(mA)~= "table" 
then
 
return
 false 
end
 
local
 zF=tostring(mA.id or  "" )if not I_(zF)or zF==game.JobId 
then
 
return
 false 
end
 if mA.friendsOnly==true or mA.isPrivate==true or mA.isVip==true 
then
 
return
 false 
end
 if mA.privateServerId~=nil and tostring(mA.privateServerId)~= "" and tostring(mA.privateServerId)~= "0" 
then
 
return
 false 
end
 if mA.vipServerId~=nil and tostring(mA.vipServerId)~= "" and tostring(mA.vipServerId)~= "0" 
then
 
return
 false 
end
 if mA.accessCode~=nil and tostring(mA.accessCode)~= "" 
then
 
return
 false 
end
 
local
 vK=tonumber(mA.maxPlayers)or  12 if vK~= 12 
then
 
return
 false 
end
 
local
 OX=tonumber(mA.playing)
return
 OX~=nil and OX>= 1 and OX< 12 
end
 
local
 
function
 tL(X8)
local
 aC,j3=pcall(game.HttpGet,game,X8)if aC and type(j3)== "string" and#j3> 10 
then
 
return
 j3 
end
 
local
 V5=Sl()if V5 
then
 
local
 fe,oJ=pcall(V5,{Url=X8,Method= "GET" })if fe and type(oJ)== "table" and type(oJ.Body)== "string" and#oJ.Body> 10 
then
 
return
 oJ.Body 
end
 
end
 
return
 nil 
end
 VT=
function
(Rr,vd)
local
 Ej=math.min(tonumber(Rr)or f7,f7)
local
 Ae=math.min(Ej, 9 )
local
 fI=vd and  4 or  1 
local
 ns={}
local
 rl={}
local
 XZ={}
local
 z9=os.time()
local
 i3=A1( 3 )if i3 
then
 
local
 Xm={}
local
 XX= 0 
local
 iL= 121 
local
 jE={}if Kt and Kt>= 1 and Kt<= 115 
then
 table.insert(jE,Kt)table.insert(jE,math.max( 1 ,Kt+math.random(- 4 , 5 )))
end
 
local
 bO={ 36 , 52 , 68 , 24 , 84 , 14 , 96 , 7 , 3 , 1 }for jV=#bO, 2 ,- 1 
do
 
local
 ea=math.random( 1 ,jV)bO[jV],bO[ea]=bO[ea],bO[jV]
end
 for ip,uZ in ipairs(bO)
do
 table.insert(jE,uZ)
end
 
local
 Mc= 0 
local
 iJ= 1 while iJ<=#jE and Mc< 8 and#ns< 20 
do
 
local
 lU=jE[iJ]iJ=iJ+ 1 if lU>= 1 and lU<iL and lU>XX and not Xm[lU]
then
 Xm[lU]=true Mc=Mc+ 1 
local
 rW,Sx=Xl(0.14,lU)if rW and type(Sx)== "table" 
then
 if next(Sx)==nil 
then
 iL=math.min(iL,lU)
local
 Rn=math.max( 1 ,math.floor((XX+lU)/ 2 ))if not Xm[Rn]
then
 table.insert(jE,iJ,Rn)
end
 
else
 
local
 rh= 99 
local
 yK= 0 for FB,Tq in pairs(Sx)
do
 if type(Tq)== "table" 
then
 
local
 gh=tonumber(Tq.Count)if gh and gh<rh 
then
 rh=gh 
end
 
end
 
local
 hv=Uj.BadPublicJobs[FB]if g8(FB,Tq)and not XZ[FB]and not(hv and(z9-hv< 900 ))
then
 
local
 Ad=tonumber(Tq.Count)or  0 if Ad>=fI and Ad<=Ae 
then
 XZ[FB]=true yK=yK+ 1 table.insert(ns,{jobId=FB,players=Ad,maxPlayers= 12 ,fromBrowser=true,rand=math.random()})
elseif
 Ad>= 1 and Ad<=Ae 
then
 XZ[FB]=true yK=yK+ 1 table.insert(rl,{jobId=FB,players=Ad,maxPlayers= 12 ,fromBrowser=true,rand=math.random()})
end
 
end
 
end
 if yK> 0 
then
 Kt=lU 
local
 _q=lU+ 2 
local
 GF=math.max( 1 ,lU- 2 )if _q<iL and not Xm[_q]
then
 table.insert(jE,iJ,_q)
end
 if GF>XX and not Xm[GF]
then
 table.insert(jE,iJ+ 1 ,GF)
end
 
elseif
 rh>=(Ae+ 1 )and rh< 99 
then
 XX=math.max(XX,lU)
local
 BL=(iL<= 120 )and math.floor((lU+iL)/ 2 )or math.min( 115 ,lU+ 22 )if BL>XX and BL<iL and not Xm[BL]
then
 table.insert(jE,iJ,BL)
end
 
end
 
end
 
end
 
end
 
end
 if#ns< 6 and#rl> 0 
then
 for ax,gY in ipairs(rl)
do
 table.insert(ns,gY)
end
 
end
 
end
 if#ns< 8 
then
 
local
 QI= "" for sD= 1 , 4 
do
 
local
 cJ=( "https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&excludeFullGames=true&limit=100%s" ):format(game.PlaceId,(QI~= "" )and( "&cursor=" ..th:UrlEncode(QI))or  "" )
local
 Fa=tL(cJ)if not Fa 
then
 break 
end
 
local
 of,UN=pcall(th.JSONDecode,th,Fa)if not(of and type(UN)== "table" and type(UN.data)== "table" )
then
 break 
end
 
local
 W7= 0 for EL,sM in ipairs(UN.data)
do
 
local
 Zj=tonumber(sM.playing)or  0 if Zj>W7 
then
 W7=Zj 
end
 if QR(sM)and Zj<=Ae 
then
 
local
 pc=tostring(sM.id)
local
 BA=Uj.BadPublicJobs[pc]if not XZ[pc]and not(BA and(z9-BA< 900 ))
then
 XZ[pc]=true table.insert(ns,{jobId=pc,players=Zj,maxPlayers= 12 ,fromBrowser=false,rand=math.random()})
end
 
end
 
end
 QI=tostring(UN.nextPageCursor or  "" )if#ns>= 32 or W7>Ae or QI== "" or QI== "nil" 
then
 break 
end
 
end
 
end
 
return
 ns 
end
 Hq=
function
(qI,h_,us)qI=(tostring(qI or  "" ):gsub( "^%s+" , "" ):gsub( "%s+$" , "" ))if not I_(qI)or string.lower(qI)==string.lower(tostring(game.JobId))
then
 
return
 false 
end
 if us 
then
 
local
 zt=Uj.HelperCooldownUntil[string.lower(qI)]if zt and os.clock()<zt 
then
 
return
 false 
end
 
else
 
local
 LS=Uj.BadPublicJobs[qI]if LS and(os.time()-LS< 900 )
then
 
return
 false 
end
 
end
 if fJ()
then
 
return
 true 
end
 
local
 jk=ZR()
local
 JQ=YB(h_)or jk if JQ~=jk 
then
 
return
 HZ(JQ)
end
 uT()kI()Z7[game.JobId]=os.time()if not us 
then
 Z7[qI]=os.time()
end
 Qr(PY,Z7)
local
 FT=game.JobId 
local
 nj=os.clock()Uj.PendingJob=qI Uj.PendingIsHelper=(us==true)task.spawn(
function
()
local
 fj,mf=Xl(0.35, "teleport" ,qI)if not fj or mf==false 
then
 warn("[Lootora Finder] ServerBrowser teleport rejected: " .. tostring(mf))
 task.wait(0.85)if q4()and not fJ()and game.JobId==FT and Uj.FailedAt<=nj 
then
 kI()
local
 JT,Ge=Xl(0.45, "teleport" ,qI)if not JT or Ge==false 
then
 warn("[Lootora Finder] ServerBrowser retry rejected: " .. tostring(Ge))
 if jk== "Sea1" and not A1( 0 )
then
 pcall(sY.TeleportToPlaceInstance,sY,tonumber(h_)or game.PlaceId,qI,jQ)
else
 zW()
end
 
end
 
end
 
end
 
end
)
return
 true 
end
 
end
 
local
 oe,AP,aA,Cb,DA,n4,Zr 
do
 
local
 
function
 MG()
local
 Pr,ld=pcall(DateTime.now)if Pr and ld and tonumber(ld.UnixTimestamp)
then
 
return
 tonumber(ld.UnixTimestamp)
end
 
return
 os.time()
end
 oe=
function
(ih)ih=tonumber(ih)if ih== 2753915549 or ih==85211729168715 
then
 
return
  "Sea1" 
elseif
 ih==4442272183 or ih==79091703265657 
then
 
return
  "Sea2" 
elseif
 ih==7449423635 or ih==100117331123089 
then
 
return
  "Sea3" 
elseif
 ih and ih> 0 
then
 
return
  "Sea3" 
end
 
return
 nil 
end
 
local
 Jk=aE.. "/team_uid_cache.json" 
local
 Mj=aE.. "/help_hb_local.json" 
local
 
function
 WQ(qS,cy)
local
 sg=DS(cy)if sg== "" 
then
 
return
  "" 
end
 
local
 Ci= "LKV4_2026|" ..qS.. "|" ..sg 
local
 Ii,Qj= 2166136261 , 2654435769 for Ez= 1 ,#Ci 
do
 
local
 K3=string.byte(Ci,Ez)Ii=bit32 .band((bit32 .bxor(Ii,K3)* 16777619 ), 4294967295 )Qj=bit32 .band((bit32 .bxor(bit32 .lrotate(Qj, 7 ),K3+Ez* 31 )+Ii+ 2654435769 ), 4294967295 )
end
 
return
 string.format( "lk4_%08x%08x" ,Ii,Qj)
end
 
local
 wn={ "https://ntfy.envs.net" , "https://ntfy.sh" }
local
 
function
 Bb()
local
 TN={}for bw,Sf in ipairs(ua)
do
 
local
 Gx=DS(Sf)if Gx~= "" and Gx~= "tenaccmain" 
then
 table.insert(TN,Gx)
end
 
end
 table.sort(TN)if#TN== 0 and r1== "MAIN" 
then
 
return
  "self:" ..DS(jQ.Name)
end
 
return
 table.concat(TN, "|" )
end
 
local
 DH=Bb()
local
 L7=l3(Jk)or{}if L7 .MainConfigKey~=DH 
then
 L7={MainConfigKey=DH}
end
 
local
 L5={PrimaryMainUid=(r1== "MAIN" )and jQ.UserId or tonumber(L7 .VerifiedMainUid),AsyncCandidateMainUid=nil,CandidateMainUids={},KnownMainUserIds={},KnownHelpUserIds={},PublishTopics={},PollTopics={},PollCycleCount= 0 ,PendingPayload=nil,PendingSig= "" ,LastSentSig= "" ,LastSentAt= 0 ,LastTrySendAt= 0 ,SendCount= 0 ,SendBusy=false,PollBusy=false,LastPollAt= 0 ,PollSeq= 0 ,PreferredRelayIdx= 1 ,RelayCooldownUntil={ 0 , 0 },RelayLastOkAt={ 0 , 0 },CachedRemote=nil,FirstSeenByEventId={},MainSeqCounter= 0 ,FriendFallback=nil,PresenceFallback=nil,LastFriendCheckAt= 0 ,LastPresenceApiAt= 0 ,ConsumedTipJobs={},PendingHelperTip=nil,RemoteHelpers={},RemoteHelperCount= 0 ,LastHelperHbSentAt= 0 ,LastHelperHbSig= "" ,}if r1== "MAIN" 
then
 L5 .KnownMainUserIds[jQ.UserId]=true 
else
 L5 .KnownHelpUserIds[jQ.UserId]=true 
end
 if type(L7 .MainUids)== "table" 
then
 for V6,Oi in ipairs(L7 .MainUids)
do
 
local
 EO=tonumber(Oi)if EO and EO> 0 
then
 L5 .KnownMainUserIds[EO]=true 
end
 
end
 
end
 if type(L7 .HelpUids)== "table" 
then
 for L2,nq in ipairs(L7 .HelpUids)
do
 
local
 FF=tonumber(nq)if FF and FF> 0 
then
 L5 .KnownHelpUserIds[FF]=true 
end
 
end
 
end
 if r1== "MAIN" and#bT== 0 and type(L7 .HelpNames)== "table" 
then
 for Pc,Zb in ipairs(L7 .HelpNames)
do
 if type(Zb)== "string" and Zb~= "" and not kS(bT,Zb,nil)and#bT< 6 
then
 table.insert(bT,Zb)
end
 
end
 
end
 
local
 
function
 NT()
local
 Wq,OB,VY={},{},{}for I3 in pairs(L5 .KnownMainUserIds)
do
 table.insert(Wq,I3)
end
 for h9 in pairs(L5 .KnownHelpUserIds)
do
 table.insert(OB,h9)
end
 for dT,FH in ipairs(bT)
do
 
local
 JJ=DS(FH)if JJ~= "" and JJ~= "tenacchelp1" and JJ~= "tenacchelp2" 
then
 table.insert(VY,FH)
end
 
end
 Qr(Jk,{MainConfigKey=DH,VerifiedMainUid=L5 .PrimaryMainUid,MainUids=Wq,HelpUids=OB,HelpNames=VY,})
end
 
local
 
function
 K5(a4,_s,ie)if type(_s)== "string" and _s~= "" and#a4<(ie or  8 )
then
 if not table.find(a4,_s)
then
 table.insert(a4,_s)
end
 
end
 
end
 
local
 
function
 L_()
local
 Th,wh={},{}
local
 zz=type(ry.SyncKey)== "string" and DS(ry.SyncKey)or  "" if zz~= "" 
then
 
local
 yv=WQ( "K" ,zz)K5(Th,yv, 8 )K5(wh,yv, 8 )
end
 
local
 MV,pP={},{}for i4,Os in ipairs(ua)
do
 
local
 rF=DS(Os)if rF~= "" and rF~= "tenaccmain" 
then
 table.insert(MV,rF)
end
 
end
 table.sort(MV)for ht,db in ipairs(bT)
do
 
local
 It=DS(db)if It~= "" and It~= "tenacchelp1" and It~= "tenacchelp2" 
then
 table.insert(pP,It)
end
 
end
 table.sort(pP)if r1== "MAIN" 
then
 
local
 RB=DS(jQ.Name)
local
 NE=DS(jQ.DisplayName)K5(Th,WQ( "M" ,RB), 8 )K5(wh,WQ( "M" ,RB), 8 )if NE~= "" and NE~=RB 
then
 K5(Th,WQ( "M" ,NE), 8 )K5(wh,WQ( "M" ,NE), 8 )
end
 K5(Th,WQ( "U" ,tostring(jQ.UserId)), 8 )K5(wh,WQ( "U" ,tostring(jQ.UserId)), 8 )for bx,o5 in ipairs(MV)
do
 K5(Th,WQ( "M" ,o5), 8 )K5(wh,WQ( "M" ,o5), 8 )
end
 if#MV> 0 and#pP> 0 
then
 
local
 mB=WQ( "T" ,table.concat(MV, "," ).. "#" ..table.concat(pP, "," ))K5(Th,mB, 8 )K5(wh,mB, 8 )
end
 for sh,G_ in ipairs(pP)
do
 K5(Th,WQ( "H" ,G_), 8 )K5(wh,WQ( "H" ,G_), 8 )
end
 
else
 for _3,Ng in ipairs(MV)
do
 if string.match(Ng, "^%d+$" )
then
 K5(Th,WQ( "U" ,Ng), 8 )K5(wh,WQ( "U" ,Ng), 8 )
else
 K5(Th,WQ( "M" ,Ng), 8 )K5(wh,WQ( "M" ,Ng), 8 )
end
 
end
 if L5 .PrimaryMainUid and L5 .PrimaryMainUid> 0 
then
 K5(Th,WQ( "U" ,tostring(L5 .PrimaryMainUid)), 8 )K5(wh,WQ( "U" ,tostring(L5 .PrimaryMainUid)), 8 )
end
 for _E,x6 in ipairs(L5 .CandidateMainUids)
do
 if type(x6)== "number" and x6> 0 
then
 K5(Th,WQ( "U" ,tostring(x6)), 8 )K5(wh,WQ( "U" ,tostring(x6)), 8 )
end
 
end
 if#MV> 0 and#pP> 0 
then
 
local
 ox=WQ( "T" ,table.concat(MV, "," ).. "#" ..table.concat(pP, "," ))K5(Th,ox, 8 )K5(wh,ox, 8 )
end
 
local
 _7=DS(jQ.Name)
local
 s2=DS(jQ.DisplayName)K5(Th,WQ( "H" ,_7), 8 )K5(wh,WQ( "H" ,_7), 8 )if s2~= "" and s2~=_7 
then
 K5(Th,WQ( "H" ,s2), 8 )K5(wh,WQ( "H" ,s2), 8 )
end
 
end
 L5 .PublishTopics=Th L5 .PollTopics=wh 
end
 L_()
local
 Ua=WO WO=
function
(FW)
local
 fB=Ua(FW)
local
 gF={}for RN,aG in ipairs(fB)
do
 gF[aG]=true 
end
 for GG,GS in ipairs(WF:GetPlayers())
do
 if GS~=jQ and not gF[GS]and L5 .KnownHelpUserIds[GS.UserId]==true 
then
 gF[GS]=true table.insert(fB,GS)if FW and#fB>=FW 
then
 break 
end
 
end
 
end
 
return
 fB 
end
 
local
 
function
 aL(OZ,IK)
local
 HF=false OZ=tonumber(OZ)if OZ and OZ> 0 
then
 if not L5 .KnownMainUserIds[OZ]
then
 L5 .KnownMainUserIds[OZ]=true HF=true 
end
 if L5 .PrimaryMainUid~=OZ 
then
 L5 .PrimaryMainUid=OZ HF=true 
end
 
end
 if type(IK)== "string" and IK~= "" and not kS(ua,IK,nil)
then
 table.insert(ua,IK)HF=true 
end
 if HF 
then
 L_()NT()if r1== "MAIN" and L5 .PendingPayload 
then
 L5 .LastSentSig= "" 
end
 
end
 
end
 
local
 
function
 XB(yr,kY)
local
 _G=false yr=tonumber(yr)if yr and yr> 0 and not L5 .KnownHelpUserIds[yr]
then
 L5 .KnownHelpUserIds[yr]=true _G=true 
end
 if type(kY)== "string" and kY~= "" and not kS(bT,kY,nil)
then
 if#bT< 4 
then
 table.insert(bT,kY)_G=true 
end
 
end
 if _G 
then
 L_()NT()
end
 
end
 task.spawn(
function
()pcall(
function
()for Xj,jh in ipairs(WF:GetPlayers())
do
 if jh~=jQ 
then
 if kS(ua,jh.Name,jh.DisplayName)
then
 aL(jh.UserId,jh.Name)
end
 if kS(bT,jh.Name,jh.DisplayName)
then
 XB(jh.UserId,jh.Name)
end
 
end
 
end
 if r1== "HELP" 
then
 
local
 Ba=false for ob,EI in ipairs(ua)
do
 
local
 n3=DS(EI)if n3~= "" and n3~= "tenaccmain" 
then
 
local
 w9=tonumber(string.match(n3, "^(%d+)$" ))if w9 and w9> 0 
then
 if not table.find(L5 .CandidateMainUids,w9)
then
 table.insert(L5 .CandidateMainUids,w9)L5 .AsyncCandidateMainUid=L5 .AsyncCandidateMainUid or w9 Ba=true 
end
 
else
 
local
 NF,kZ=pcall(WF.GetUserIdFromNameAsync,WF,n3)if NF and type(kZ)== "number" and kZ> 0 
then
 if not table.find(L5 .CandidateMainUids,kZ)
then
 table.insert(L5 .CandidateMainUids,kZ)L5 .AsyncCandidateMainUid=L5 .AsyncCandidateMainUid or kZ Ba=true 
end
 
end
 
end
 
end
 
end
 if Ba 
then
 L_()
end
 
elseif
 r1== "MAIN" 
then
 
local
 FP={}for Xz,Lm in ipairs(bT)
do
 table.insert(FP,Lm)
end
 for da,ZX in ipairs(FP)
do
 
local
 Gp=DS(ZX)if Gp~= "" and Gp~= "tenacchelp1" and Gp~= "tenacchelp2" 
then
 
local
 oN=tonumber(string.match(Gp, "^(%d+)$" ))if oN and oN> 0 
then
 L5 .KnownHelpUserIds[oN]=true 
else
 
local
 Dy,O0=pcall(WF.GetUserIdFromNameAsync,WF,Gp)if Dy and type(O0)== "number" and O0> 0 
then
 L5 .KnownHelpUserIds[O0]=true 
end
 
end
 
end
 
end
 NT()
end
 
end
)
end
)
local
 
function
 b8(QT)if type(QT)~= "table" 
then
 
return
 
end
 
local
 k6=l3(Bt)or{}
local
 KF=false for bJ,gk in pairs(QT)
do
 if gk==true and not k6[bJ]
then
 k6[bJ]=true KF=true 
end
 
end
 if KF 
then
 Qr(Bt,k6)
end
 
end
 
local
 
function
 Uw(nO,kp)if not nO 
then
 
return
  0 , "" 
end
 if type(kp)== "string" 
then
 
return
  200 ,kp 
end
 if type(kp)~= "table" 
then
 
return
  0 , "" 
end
 
local
 ch=tonumber(kp.StatusCode)or tonumber(kp.Status)or tonumber(kp.status_code)or tonumber(kp.status)or  0 
local
 QD=kp.Body if type(QD)~= "string" 
then
 QD=kp.body 
end
 
return
 ch,tostring(QD or  "" )
end
 
local
 
function
 ZG(jz,SF)
local
 AM,aH=Uw(jz,SF)if AM== 429 
then
 
return
 false, 429 
end
 if string.find(aH, "\034code\034:429" , 1 ,true)or string.find(string.lower(aH), "too many requests" , 1 ,true)
then
 
return
 false, 429 
end
 
local
 fK=(AM== 0 )or(AM>= 200 and AM< 300 )if fK and(string.find(aH, "\034id\034" , 1 ,true)~=nil or string.find(aH, "\034event\034" , 1 ,true)~=nil)
then
 
return
 true, 200 
end
 
return
 false,AM 
end
 
local
 
function
 t1(Ui,lh,eZ,dZ)if type(lh)~= "string" or lh== "" 
then
 
return
 false 
end
 
local
 Zy=false 
local
 Jr=os.clock()
local
 yg=(L5 .PreferredRelayIdx== 2 )and{ 2 , 1 }or{ 1 , 2 }for o2,xr in ipairs(yg)
do
 if Jr>=(L5 .RelayCooldownUntil[xr]or  0 )
then
 
local
 NQ=wn[xr].. "/" ..lh 
local
 EJ,z2=false, 0 if Ui 
then
 
local
 kV,XG=pcall(Ui,{Url=NQ,Method= "POST" ,Headers={[ "Content-Type" ]= "text/plain" ,[ "Cache" ]= "yes" ,},Body=eZ,})EJ,z2=ZG(kV,XG)
else
 
local
 oz,eN=pcall(th.UrlEncode,th,eZ)if oz and type(eN)== "string" and#eN< 3200 
then
 L5 .PollSeq=L5 .PollSeq+ 1 
local
 _u=NQ.. "/publish?message=" ..eN.. "&cache=yes&_cb=" ..tostring(MG()).. "_" ..tostring(L5 .PollSeq)
local
 xg,bA=pcall(game.HttpGet,game,_u)if xg and type(bA)== "string" 
then
 EJ,z2=ZG(true,bA)
end
 
end
 
end
 if EJ 
then
 L5 .RelayLastOkAt[xr]=Jr if not Zy 
then
 L5 .PreferredRelayIdx=xr 
end
 Zy=true if not dZ 
then
 break 
end
 
elseif
 z2== 429 
then
 L5 .RelayCooldownUntil[xr]=Jr+35.0 
else
 L5 .RelayCooldownUntil[xr]=Jr+14.0 
end
 
end
 
end
 
return
 Zy 
end
 
local
 
function
 RS(nk,oh)if#L5 .PublishTopics== 0 
then
 L_()
end
 
local
 nX=Sl()
local
 mxT=(oh==true)and math.min(#L5 .PublishTopics, 3 )or math.min(#L5 .PublishTopics, 2 )
local
 Ft=false for Lk= 1 ,mxT 
do
 
local
 z8=L5 .PublishTopics[Lk]if t1(nX,z8,nk,oh==true and Lk== 1 )
then
 Ft=true 
end
 
end
 
return
 Ft 
end
 
local
 
function
 Ir()if L5 .SendBusy 
then
 
return
 
end
 
local
 Tb=L5 .PendingPayload 
local
 ia=L5 .PendingSig if not Tb or ia== "" 
then
 
return
 
end
 
local
 ST=os.clock()
local
 d9=(Tb.needHelp==true)and 14.0 or 20.0 
local
 Gh=(ia~=L5 .LastSentSig)
local
 EB=Gh or((ST-L5 .LastSentAt)>=d9)if not EB or((ST-L5 .LastTrySendAt)<0.9)
then
 
return
 
end
 Qr(HA,Tb)L5 .SendBusy=true L5 .LastTrySendAt=ST pcall(
function
()L5 .MainSeqCounter=L5 .MainSeqCounter+ 1 L5 .SendCount=L5 .SendCount+ 1 Tb.seq=L5 .MainSeqCounter Tb.updatedAt=MG()Qr(HA,Tb)
local
 kg,u6=pcall(th.JSONEncode,th,Tb)if kg and type(u6)== "string" 
then
 if RS(u6,Gh or(L5 .SendCount% 2 == 0 ))
then
 L5 .LastSentSig=ia L5 .LastSentAt=os.clock()
end
 
end
 
end
)L5 .SendBusy=false 
end
 task.spawn(
function
()while q4()
do
 Ir()task.wait(0.5)
end
 
end
)
local
 
function
 TD(qY)if type(qY)~= "table" or qY.kind== "HELP_HB" 
then
 
return
 false 
end
 if type(qY.mainName)~= "string" or qY.mainName== "" 
then
 
return
 false 
end
 
local
 xL=tonumber(qY.mainUserId)if xL and(L5 .KnownMainUserIds[xL]or L5 .PrimaryMainUid==xL)
then
 
return
 true 
end
 if not hs(ua)
then
 if kS(ua,qY.mainName,qY.mainDisplayName or qY.mainName)
then
 
return
 true 
end
 
end
 if type(qY.helpAccounts)== "table" and kS(qY.helpAccounts,jQ.Name,jQ.DisplayName)
then
 
return
 true 
end
 
return
 hs(ua)
end
 
local
 E5=aE.. "/remote_helpers_cache.json" if r1== "MAIN" 
then
 
local
 Nx=l3(E5)if type(Nx)== "table" and Nx.MainConfigKey==DH and type(Nx.Entries)== "table" 
then
 
local
 so=MG()for w7,Fd in pairs(Nx.Entries)
do
 if type(Fd)== "table" and type(Fd.Name)== "string" and math.abs(so-(tonumber(Fd.UpdatedUtc)or  0 ))<= 90 
then
 L5 .RemoteHelpers[w7]={Name=Fd.Name,Race=tostring(Fd.Race or  "" ),Sea=tostring(Fd.Sea or  "Online" ),SeenClock=os.clock(),UpdatedUtc=tonumber(Fd.UpdatedUtc)or so,Source=tostring(Fd.Source or  "Cloud" ),}
end
 
end
 
end
 
end
 
local
 
function
 ZJ()
local
 uM={}
local
 oc={}
local
 QB={}
local
 A8= 0 
local
 uH=MG()for wu,wj in pairs(L5 .RemoteHelpers)
do
 if type(wj)== "table" and type(wj.Name)== "string" and(os.clock()-(wj.SeenClock or  0 ))<= 120 
then
 
local
 GB=DS(wj.Name)QB[wu]={Name=wj.Name,Race=tostring(wj.Race or  "" ),Sea=tostring(wj.Sea or  "Online" ),UpdatedUtc=tonumber(wj.UpdatedUtc)or uH,Source=tostring(wj.Source or  "Cloud" ),}if not oc[GB]and WF:FindFirstChild(wj.Name)==nil 
then
 oc[GB]=true A8=A8+ 1 
local
 GL=(type(wj.Sea)== "string" and wj.Sea~= "" )and wj.Sea or  "Online" 
local
 Jp=(wj.Source== "Friends" or wj.Source== "Presence" )and( "/" ..wj.Source)or  "" table.insert(uM,wj.Name.. " [" ..GL..Jp.. "]" )
end
 
end
 
end
 if r1== "MAIN" 
then
 Qr(E5,{MainConfigKey=DH,Entries=QB,})
end
 table.sort(uM)L5 .RemoteHelperCount=A8 xS.RemoteHelpersBadge=(#uM> 0 )and table.concat(uM, ", " )or  "" 
end
 
local
 
function
 Ur(Tz,ev)if type(Tz)~= "table" or Tz.kind~= "HELP_HB" or type(Tz.helperName)~= "string" or Tz.helperName== "" 
then
 
return
 nil 
end
 if Tz.helperName==jQ.Name 
then
 
return
 nil 
end
 if r1~= "MAIN" 
then
 
return
 nil 
end
 
local
 vz=false if tonumber(Tz.targetMainUid)and tonumber(Tz.targetMainUid)==jQ.UserId 
then
 vz=true 
elseif
 type(Tz.targetMainUids)== "table" and table.find(Tz.targetMainUids,jQ.UserId)~=nil 
then
 vz=true 
elseif
 type(Tz.targetMainNames)== "table" and kS(Tz.targetMainNames,jQ.Name,jQ.DisplayName,jQ.UserId)
then
 vz=true 
elseif
 type(Tz.targetMainName)== "string" and Tz.targetMainName~= "" and kS({Tz.targetMainName},jQ.Name,jQ.DisplayName,jQ.UserId)
then
 vz=true 
elseif
 tonumber(Tz.helperUserId)and L5 .KnownHelpUserIds[tonumber(Tz.helperUserId)]
then
 vz=true 
elseif
 kS(bT,Tz.helperName,Tz.helperDisplayName or Tz.helperName)
then
 vz=true 
elseif
#bT== 0 
then
 vz=true 
end
 if not vz 
then
 
return
 nil 
end
 XB(Tz.helperUserId,Tz.helperName)
local
 qa=DS(Tz.helperName)L5 .RemoteHelpers[qa]={Name=Tz.helperName,Race=tostring(Tz.race or  "" ),Sea=tostring(Tz.sea or  "Online" ),SeenClock=os.clock(),UpdatedUtc=MG(),Source=ev or  "Cloud" ,}if Tz.isFullMoonTip==true and Tz.isVipServer~=true and type(Tz.jobId)== "string" and Tz.jobId~= "" and string.lower(Tz.jobId)~=string.lower(tostring(game.JobId))and string.match(Tz.jobId, "^%x+%-%x+%-%x+%-%x+%-%x+$" )and not L5 .ConsumedTipJobs[Tz.jobId]and(tonumber(Tz.players)or  12 )<=f7 
then
 L5 .PendingHelperTip=Tz 
return
 Tz 
end
 
return
 nil 
end
 
local
 
function
 p3(Bk,X6,o3)if type(o3)~= "string" or o3== "" 
then
 
return
 false, "" 
end
 
local
 Am=os.clock()if Am<(L5 .RelayCooldownUntil[X6]or  0 )
then
 
return
 false, "" 
end
 L5 .PollSeq=L5 .PollSeq+ 1 
local
 NJ=tostring(MG()).. "_" ..tostring(L5 .PollSeq)
local
 Eu=wn[X6].. "/" ..o3 .. "/json?poll=1&since=140s&_cb=" ..NJ if Bk 
then
 
local
 QP,vA=pcall(Bk,{Url=Eu,Method= "GET" ,Headers={[ "Cache-Control" ]= "no-cache, no-store" ,[ "Pragma" ]= "no-cache" ,},})
local
 pz,Rs=Uw(QP,vA)if pz== 429 or string.find(Rs, "\034code\034:429" , 1 ,true)or string.find(string.lower(Rs), "too many requests" , 1 ,true)
then
 L5 .RelayCooldownUntil[X6]=Am+35.0 
return
 false, "" 
elseif
 QP and(pz== 0 or(pz>= 200 and pz< 300 ))
then
 
return
 true,Rs 
end
 L5 .RelayCooldownUntil[X6]=Am+14.0 
return
 false, "" 
end
 
local
 Jt,bE=pcall(game.HttpGet,game,Eu)if Jt and type(bE)== "string" 
then
 if string.find(bE, "\034code\034:429" , 1 ,true)or string.find(string.lower(bE), "too many requests" , 1 ,true)
then
 L5 .RelayCooldownUntil[X6]=Am+35.0 
return
 false, "" 
end
 
return
 true,bE 
end
 L5 .RelayCooldownUntil[X6]=Am+14.0 
return
 false, "" 
end
 
local
 
function
 E1(Vy)if type(Vy)~= "string" or Vy== "" 
then
 
return
 false 
end
 
local
 Qf=false 
local
 wv=nil 
local
 bV=- 1 
local
 fE=- 1 for hz in string.gmatch(Vy, "[^\013\010]+" )
do
 
local
 CZ,xZ=pcall(th.JSONDecode,th,hz)if CZ and type(xZ)== "table" and xZ.event== "message" and type(xZ.message)== "string" and xZ.message~= "" 
then
 
local
 KU,ZQ=pcall(th.JSONDecode,th,xZ.message)if KU and type(ZQ)== "table" 
then
 if ZQ.kind== "HELP_HB" 
then
 Ur(ZQ, "Cloud" )Qf=true 
elseif
 TD(ZQ)
then
 Qf=true 
local
 U8=tostring(xZ.id or  "" )
local
 pF=tonumber(xZ.time)or tonumber(ZQ.updatedAt)or  0 
local
 Fc=tonumber(ZQ.seq)or  0 if U8~= "" and not L5 .FirstSeenByEventId[U8]
then
 L5 .EventSeenCount=(L5 .EventSeenCount or  0 )+ 1 if L5 .EventSeenCount> 160 
then
 table.clear(L5 .FirstSeenByEventId)L5 .EventSeenCount= 1 
end
 L5 .FirstSeenByEventId[U8]=os.clock()
end
 if(pF>bV)or(pF==bV and Fc>=fE)
then
 bV=pF fE=Fc ZQ._eventId=U8 ZQ._firstSeenClock=(U8~= "" and L5 .FirstSeenByEventId[U8])or os.clock()ZQ._pollVerifiedClock=os.clock()ZQ._eventTime=pF ZQ._source= "Cloud" wv=ZQ 
end
 
end
 
end
 
end
 
end
 if r1== "MAIN" 
then
 ZJ()
end
 if wv 
then
 aL(wv.mainUserId,wv.mainName)b8(wv.doneMains)
local
 Mq=L5 .CachedRemote 
local
 Hy=tonumber(Mq and Mq._eventTime)or  0 
local
 JA=tonumber(Mq and Mq.seq)or  0 if(not Mq)or(bV>Hy)or(bV==Hy and fE>=JA)or(Mq.mainName==wv.mainName and fE>=JA and fE> 0 )
then
 L5 .CachedRemote=wv 
end
 
end
 
return
 Qf 
end
 
local
 
function
 XE()if r1~= "MAIN" 
then
 
return
 nil 
end
 
local
 he=l3(Mj)if type(he)== "table" 
then
 
local
 Ke=MG()for EY,U6 in pairs(he)
do
 if type(U6)== "table" and math.abs(Ke-(tonumber(U6 .updatedAt)or  0 ))<= 95 
then
 Ur(U6, "Local" )
end
 
end
 ZJ()
end
 
return
 L5 .PendingHelperTip 
end
 
local
 
function
 jP()XE()if L5 .PollBusy 
then
 
return
 
end
 L5 .PollBusy=true L5 .LastPollAt=os.clock()pcall(
function
()if#L5 .PollTopics== 0 
then
 L_()
end
 if#L5 .PollTopics== 0 
then
 
return
 
end
 L5 .PollCycleCount=L5 .PollCycleCount+ 1 
local
 up=Sl()
local
 Pt=(L5 .PreferredRelayIdx== 2 )and{ 2 , 1 }or{ 1 , 2 }
local
 VJ=table.concat(L5 .PollTopics, "," )
local
 checkBoth=(L5 .PollCycleCount% 4 == 1 )for LK,rv in ipairs(Pt)
do
 if VJ~= "" 
then
 
local
 ey,Ox=p3(up,rv,VJ)if ey 
then
 L5 .RelayLastOkAt[rv]=os.clock()if E1(Ox)
then
 L5 .PreferredRelayIdx=rv break 
end
 if not checkBoth 
then
 break 
end
 
end
 
end
 
end
 
end
)L5 .PollBusy=false 
end
 Zr=
function
()if(os.clock()-L5 .LastPollAt)>=1.4 
then
 jP()
end
 
end
 
local
 
function
 wV(qr)if type(qr)~= "table" or type(qr.mainName)~= "string" or qr.mainName== "" 
then
 
return
 false 
end
 
local
 O3=tonumber(qr._pollVerifiedClock)or tonumber(qr._firstSeenClock)or  0 
return
 O3> 0 and((os.clock()-O3)<= 145 )
end
 
local
 
function
 pw()if type(jQ.GetFriendsOnline)~= "function" 
then
 
return
 
end
 
local
 AR,vx=pcall(jQ.GetFriendsOnline,jQ, 200 )if not(AR and type(vx)== "table" )
then
 
return
 
end
 for IR,qH in ipairs(vx)
do
 if type(qH)== "table" and qH.IsOnline 
then
 
local
 F3=tostring(qH.UserName or  "" )
local
 FG=tostring(qH.DisplayName or F3)
local
 Ah=tonumber(qH.VisitorId)
local
 oK=tonumber(qH.PlaceId)
local
 Ux=tostring(qH.GameId or  "" )
local
 Ve=(oK and oe(oK))or  "Online" if r1== "HELP" 
then
 
local
 Rp=(Ah and(L5 .KnownMainUserIds[Ah]==true or L5 .PrimaryMainUid==Ah))or kS(ua,F3,FG)if Rp 
then
 aL(Ah,F3~= "" and F3 or nil)
local
 Ay=string.match(Ux, "^%x+%-%x+%-%x+%-%x+%-%x+$" )~=nil L5 .FriendFallback={mainName=(F3~= "" and F3)or FG,mainUserId=Ah,placeId=oK or game.PlaceId,jobId= "" ,friendGameId=Ay and Ux or  "" ,sea=(oK and oe(oK))or  "Sea3" ,phase=oK and( "IN_" ..string.upper(tostring(oe(oK)or  "GAME" )))or  "ONLINE" ,moon= "Friends" ,needHelp=false,allowHelpJoin=false,allowGhoulJoin=false,isFullMoon=false,_receivedClock=os.clock(),_source= "Friends" ,}
end
 
elseif
 r1== "MAIN" 
then
 
local
 Xr=(Ah and L5 .KnownHelpUserIds[Ah]==true)or kS(bT,F3,FG)if Xr and F3~= "" 
then
 XB(Ah,F3)
local
 Nl=DS(F3)
local
 Lc=L5 .RemoteHelpers[Nl]if not Lc or(os.clock()-(Lc.SeenClock or  0 ))> 25 or Lc.Source~= "Cloud" 
then
 L5 .RemoteHelpers[Nl]={Name=F3,Sea=Ve,SeenClock=os.clock(),Source= "Friends" ,}
end
 
end
 
end
 
end
 
end
 if r1== "MAIN" 
then
 ZJ()
end
 
end
 
local
 
function
 tv()
local
 sK=os.clock()if(sK-L5 .LastPresenceApiAt)<18.0 
then
 
return
 
end
 
local
 La=Sl()if not La 
then
 
return
 
end
 
local
 Iw={}if r1== "HELP" 
then
 
local
 ut=L5 .PrimaryMainUid or L5 .AsyncCandidateMainUid if ut and ut> 0 
then
 table.insert(Iw,ut)
end
 
elseif
 r1== "MAIN" 
then
 for VC in pairs(L5 .KnownHelpUserIds)
do
 if type(VC)== "number" and VC> 0 
then
 table.insert(Iw,VC)
end
 
end
 
end
 if#Iw== 0 
then
 
return
 
end
 L5 .LastPresenceApiAt=sK pcall(
function
()
local
 xJ=th:JSONEncode({userIds=Iw})
local
 IL,hI=pcall(La,{Url= "https://presence.roblox.com/v1/presence/users" ,Method= "POST" ,Headers={[ "Content-Type" ]= "application/json" },Body=xJ,})
local
 EZ,yM=Uw(IL,hI)if IL and(EZ== 0 or(EZ>= 200 and EZ< 300 ))and yM~= "" 
then
 
local
 jv,q2=pcall(th.JSONDecode,th,yM)
local
 XS=jv and type(q2)== "table" and q2 .userPresences if type(XS)== "table" 
then
 
local
 lo=L5 .PrimaryMainUid or L5 .AsyncCandidateMainUid for f6,Aw in ipairs(XS)
do
 
local
 G1=tonumber(Aw.userPresenceType)or  0 
local
 VG=tonumber(Aw.userId)
local
 _8=tonumber(Aw.placeId)if G1>= 1 and VG 
then
 
local
 z1=(_8 and oe(_8))or(G1== 2 and  "InGame" or  "Online" )if r1== "HELP" and VG==lo 
then
 L5 .PresenceFallback={mainName=ua[ 1 ]or( "UID:" ..tostring(VG)),mainUserId=VG,placeId=_8 or game.PlaceId,jobId= "" ,sea=(_8 and oe(_8))or  "Sea3" ,phase=(G1== 2 )and( "IN_GAME (" ..tostring(z1).. ")" )or  "ONLINE" ,moon= "RobloxAPI" ,needHelp=false,allowHelpJoin=false,allowGhoulJoin=false,isFullMoon=false,_receivedClock=os.clock(),_source= "RobloxAPI" ,}
elseif
 r1== "MAIN" 
then
 
local
 mW,f8=pcall(WF.GetNameFromUserIdAsync,WF,VG)if mW and type(f8)== "string" and f8~= "" 
then
 
local
 SJ=DS(f8)
local
 Fx=L5 .RemoteHelpers[SJ]if not Fx or(os.clock()-(Fx.SeenClock or  0 ))> 25 
then
 L5 .RemoteHelpers[SJ]={Name=f8,Sea=z1,SeenClock=os.clock(),Source= "Presence" ,}
end
 
end
 
end
 
end
 
end
 if r1== "MAIN" 
then
 ZJ()
end
 
end
 
end
 
end
)
end
 
local
 
function
 f3(Rh)if r1~= "HELP" 
then
 
return
 
end
 
local
 Hv=os.clock()
local
 nn=ZR()
local
 zw=Vv()
local
 CC=#WF:GetPlayers()
local
 gu=math.min(f7,(WF.MaxPlayers or  12 )- 3 )
local
 lm=(not zw)and string.match(tostring(game.JobId or  "" ), "^%x+%-%x+%-%x+%-%x+%-%x+$" )~=nil 
local
 jK=Mo:FindFirstChildOfClass( "Sky" )
local
 pY=Mo.ClockTime 
local
 en=((jK and string.find(tostring(jK.MoonTextureId), "9709149431" , 1 ,true)~=nil)or Mo:GetAttribute( "MoonPhase" )== 5 )
local
 DG=(xS.MoonEndAt~=nil)and((os.clock()-xS.MoonEndAt)< 180 )
local
 Bp=(nn== "Sea3" )and lm and en and(not DG)and(pY>=17.0 or pY<4.65)and(CC<=gu)
local
 kn=tostring(GE( "Race" )or  "" )
local
 vm=table.concat({tostring(jQ.Name),tostring(nn),tostring(Bp and game.JobId or  "" ),tostring(kn),tostring(ry.Enabled==true),tostring(L5 .PrimaryMainUid or  "" ),}, "|" )
local
 gR=(vm~=L5 .LastHelperHbSig)if(not Rh)and(not gR)and((Hv-L5 .LastHelperHbSentAt)<15.0)
then
 
return
 
end
 if(Hv-L5 .LastHelperHbSentAt)<1.1 
then
 
return
 
end
 L5 .LastHelperHbSentAt=Hv L5 .LastHelperHbSig=vm 
local
 Ia={kind= "HELP_HB" ,helperName=jQ.Name,helperDisplayName=jQ.DisplayName,helperUserId=jQ.UserId,helperIndex=iq or  1 ,targetMainUid=L5 .PrimaryMainUid or L5 .AsyncCandidateMainUid,targetMainUids=L5 .CandidateMainUids,targetMainName=ua[ 1 ]or  "" ,targetMainNames=ua,race=kn,sea=nn,enabled=(ry.Enabled==true),isFullMoonTip=Bp,jobId=Bp and game.JobId or  "" ,placeId=game.PlaceId,isVipServer=zw,players=CC,clockTime=Mo.ClockTime,updatedAt=MG(),}pcall(
function
()
local
 vR=l3(Mj)or{}vR[DS(jQ.Name)]=Ia Qr(Mj,vR)
end
)
local
 jf,hu=pcall(th.JSONEncode,th,Ia)if jf and type(hu)== "string" 
then
 task.spawn(
function
()RS(hu,gR or Bp or Rh==true)
end
)
end
 
end
 DA=
function
()f3(false)
end
 n4=
function
()if r1~= "MAIN" 
then
 
return
 nil 
end
 XE()if(os.clock()-L5 .LastPollAt)>=4.5 
then
 jP()
end
 
local
 GA=L5 .PendingHelperTip if type(GA)== "table" and type(GA.jobId)== "string" and GA.jobId~= "" and not L5 .ConsumedTipJobs[GA.jobId]
then
 L5 .TipCount=(L5 .TipCount or  0 )+ 1 if L5 .TipCount> 120 
then
 table.clear(L5 .ConsumedTipJobs)L5 .TipCount= 1 
end
 L5 .ConsumedTipJobs[GA.jobId]=true L5 .PendingHelperTip=nil 
return
 GA 
end
 
return
 nil 
end
 task.spawn(
function
()task.wait(0.1)pcall(pw)if r1== "MAIN" 
then
 ZJ()pcall(
function
()Cb(ry.Enabled and  "STARTING" or  "PAUSED" ,false)
end
)pcall(jP)
elseif
 r1== "HELP" 
then
 pcall(f3,true)pcall(jP)
end
 while q4()
do
 
local
 pk=3.0 if r1== "HELP" 
then
 
local
 V8=(AP()~=nil)
local
 iS=(not ry.Enabled)and(xS.AutoStoppedByFullGear==true or(type(ry._AutoStoppedHelp)== "table" and ry._AutoStoppedHelp.Active==true))pk=(V8 and not iS)and 6.5 or 2.4 pcall(jP)pcall(f3,false)if(not V8)and(os.clock()-L5 .LastFriendCheckAt>=5.5)
then
 L5 .LastFriendCheckAt=os.clock()pcall(pw)if not wV(L5 .CachedRemote)and not L5 .FriendFallback 
then
 pcall(tv)
end
 
end
 
elseif
 r1== "MAIN" 
then
 
local
 ga=#WO()
local
 UJ=(#bT> 0 )and math.min( 2 ,#bT)or  2 if xS.Phase== "TRAINING" and#ua<= 1 
then
 if(os.clock()-L5 .LastPollAt)>=22.0 
then
 pcall(jP)
end
 pk=12.0 
elseif
 ga<UJ or#ua> 1 
then
 pcall(jP)if(os.clock()-L5 .LastFriendCheckAt>=10.0)
then
 L5 .LastFriendCheckAt=os.clock()pcall(pw)if L5 .RemoteHelperCount== 0 
then
 pcall(tv)
end
 
end
 pk=4.5 
else
 L5 .RemoteHelperCount= 0 xS.RemoteHelpersBadge= "" pk=10.0 
end
 
end
 task.wait(pk)
end
 
end
)AP=
function
()for lS,k_ in ipairs(WF:GetPlayers())
do
 if k_~=jQ 
then
 if L5 .KnownMainUserIds[k_.UserId]or L5 .PrimaryMainUid==k_.UserId 
then
 
return
 k_ 
end
 if kS(ua,k_.Name,k_.DisplayName)
then
 aL(k_.UserId,k_.Name)
return
 k_ 
end
 
end
 
end
 
return
 nil 
end
 aA=
function
()
local
 h0=AP()
local
 Jm=l3(HA)if TD(Jm)
then
 
local
 Mi=math.abs(MG()-(tonumber(Jm.updatedAt)or  0 ))if Mi< 110 and Jm.isVipServer~=true 
then
 
return
 Jm,true, "Local" 
end
 
end
 
local
 pK=L5 .CachedRemote if wV(pK)and pK.isVipServer~=true 
then
 
return
 pK,true, "Cloud" 
end
 if h0 
then
 
return
{mainName=h0 .Name,mainUserId=h0 .UserId,mainTeam=(h0 .Team and h0 .Team.Name)or ry.Team,sea=ZR(),placeId=game.PlaceId,jobId=Vv()and  "" or game.JobId,phase= "IN_SERVER" ,needHelp=false,allowHelpJoin=false,allowGhoulJoin=false,},true, "InServer" 
end
 
local
 bQ=L5 .FriendFallback if type(bQ)== "table" and(os.clock()-(tonumber(bQ._receivedClock)or  0 ))< 65 
then
 
return
 bQ,true, "Friends" 
end
 
local
 kO=L5 .PresenceFallback if type(kO)== "table" and(os.clock()-(tonumber(kO._receivedClock)or  0 ))< 65 
then
 
return
 kO,true, "RobloxAPI" 
end
 
return
 nil,false, "None" 
end
 Cb=
function
(c6,Qd,Ag)if r1~= "MAIN" 
then
 
return
 
end
 
local
 r7=ZR()
local
 zk=Vv()
local
 bn=Mo:FindFirstChildOfClass( "Sky" )
local
 wX=Mo.ClockTime 
local
 Gs=((bn and string.find(tostring(bn.MoonTextureId), "9709149431" , 1 ,true)~=nil)or Mo:GetAttribute( "MoonPhase" )== 5 )
local
 Bl=(xS.MoonEndAt~=nil)and((os.clock()-xS.MoonEndAt)< 180 )
local
 aI=(c6== "TRIAL_WAIT_TEAM" or c6== "TRIAL_ACTIVE" or c6== "PVP_FIGHT" )
local
 uv=aI and(wX>=16.8 or wX<4.92)or(wX>=17.0 or wX<4.65)
local
 ak=(r7== "Sea3" )and Gs and(not Bl)and uv 
local
 fs=r7 if r7== "Sea3" 
then
 if ak 
then
 fs= "Full Moon" 
elseif
 Gs 
then
 fs= "Full Moon (Ban ng\195\160y)" 
elseif
(bn and string.find(tostring(bn.MoonTextureId), "9709149052" , 1 ,true))or Mo:GetAttribute( "MoonPhase" )== 4 
then
 fs= "Near Full Moon" 
else
 fs= "Sea3 Normal" 
end
 
end
 
local
 c1=#WF:GetPlayers()
local
 Lq=WF.MaxPlayers or  12 
local
 kW=#WO()
local
 Vt=math.max( 1 ,c1-kW)
local
 PG=(#bT> 0 )and math.min( 2 ,#bT)or  2 
local
 tR=math.max( 0 ,PG-kW)
local
 WS=math.max( 0 ,Lq-c1)
local
 ik=(not zk)and(Qd==true)and(c6~= "HOPPING" )and(c6~= "PAUSED" )and(c6~= "STARTING" )and(c6~= "GHOUL_V3_HELP" )and(ak==true)and(Vt<=_M)and(WS>= 1 or tR== 0 )
local
 MZ=(not zk)and(Qd==true)and(c6== "GHOUL_V3_HELP" )and(ry.HelpGhoulV3==true)and(r7== "Sea2" )and(Vt<=_M)and(WS>= 1 or tR== 0 )
local
 gX=ik or MZ 
local
 VU={mainName=jQ.Name,mainDisplayName=jQ.DisplayName,mainUserId=jQ.UserId,mainTeam=(jQ.Team and jQ.Team.Name)or ry.Team,mainRace=tostring(GE( "Race" )or  "" ),helpAccounts=bT,sea=r7,placeId=game.PlaceId,jobId=gX and game.JobId or  "" ,currentJobId=not zk and game.JobId or "",isVipServer=zk,phase=c6,needHelp=gX,allowHelpJoin=ik,allowGhoulJoin=MZ,isFullMoon=ak,tier=xS.CurrentTier,gears=xS.GearCount,moon=fs,players=c1,nonHelperPlayers=Vt,freeSlots=WS,maxPlayers=Lq,doneMains=l3(Bt),updatedAt=MG(),}if type(Ag)== "table" 
then
 for l7,Kv in pairs(Ag)
do
 VU[l7]=Kv 
end
 
end
 xS.Phase=c6 
local
 Ka=table.concat({tostring(VU.jobId),tostring(VU.currentJobId),tostring(VU.placeId),tostring(VU.sea),tostring(VU.phase),tostring(VU.allowHelpJoin),tostring(VU.allowGhoulJoin),tostring(VU.isFullMoon),tostring(VU.isVipServer),tostring(VU.nonHelperPlayers),tostring(VU.mainTeam),tostring(VU.mainRace),}, "|" )
local
 lC=(Ka~=L5 .PendingSig)or(Ka~=L5 .LastSentSig)if Ka~=L5 .PendingSig or(os.clock()-(L5 .LastLocalWriteAt or  0 ))>=10.0 
then
 L5 .LastLocalWriteAt=os.clock()Qr(HA,VU)
end
 L5 .PendingPayload=VU L5 .PendingSig=Ka if lC 
then
 task.spawn(Ir)
end
 
end
 KP.ForceResyncTeam=
function
()L5 .RelayCooldownUntil[ 1 ]= 0 L5 .RelayCooldownUntil[ 2 ]= 0 L5 .LastSentSig= "" L5 .LastSentAt= 0 L5 .LastTrySendAt= 0 L5 .LastHelperHbSig= "" L5 .LastHelperHbSentAt= 0 L5 .LastPollAt= 0 L_()cV(DO( "\240\159\147\161 \196\144ang l\195\160m m\225\187\155i to\195\160n b\225\187\153 k\195\170nh \196\145\225\187\147ng b\225\187\153 3 Acc..." , "\240\159\147\161 Force-refreshing all 3-account sync channels..." ))task.spawn(
function
()pcall(pw)if r1== "MAIN" 
then
 Cb(ry.Enabled and(xS.Phase~= "INIT" and xS.Phase or  "STARTING" )or  "PAUSED" ,false)
else
 f3(true)
end
 jP()
end
)
end
 KP.SetLiveMainOrSyncKey=
function
(na)
local
 Qq=jA(na)if Qq== "" 
then
 
return
 
end
 
local
 Nc=string.match(Qq, "^[Kk][Ee][Yy]%s*:%s*(.+)$" )if Nc and jA(Nc)~= "" 
then
 ry.SyncKey=jA(Nc)
else
 ry.SyncKey=nil ry.Main=ry.Main or{}ry.Main.Account=lI(Qq)ua=lI(ry.Main.Account)rx,If=kS(ua,jQ.Name,jQ.DisplayName,jQ.UserId)CX,iq=kS(bT,jQ.Name,jQ.DisplayName,jQ.UserId)if rx 
then
 r1= "MAIN" L5 .PrimaryMainUid=jQ.UserId L5 .KnownMainUserIds[jQ.UserId]=true 
else
 r1= "HELP" iq=iq or  1 L5 .PrimaryMainUid=nil L5 .AsyncCandidateMainUid=nil table.clear(L5 .CandidateMainUids)L5 .CachedRemote=nil if not kS(bT,jQ.Name,jQ.DisplayName,jQ.UserId)
then
 table.insert(bT,jQ.Name)
end
 task.spawn(
function
()for UW,JY in ipairs(ua)
do
 
local
 tF=DS(JY)if tF~= "" and tF~= "tenaccmain" 
then
 
local
 bB,N1=pcall(WF.GetUserIdFromNameAsync,WF,tF)if bB and type(N1)== "number" and N1> 0 and not table.find(L5 .CandidateMainUids,N1)
then
 table.insert(L5 .CandidateMainUids,N1)L5 .AsyncCandidateMainUid=L5 .AsyncCandidateMainUid or N1 L_()
end
 
end
 
end
 
end
)
end
 
end
 DH=Bb()NT()Qr(pX,ry)x1(true)KP.ForceResyncTeam()
end
 
end
 
local
 kB 
do
 
local
 Oy=aE.. "/finder_expect_" ..tostring(jQ.Name).. ".json" 
local
 
function
 FK(jY)
return
 type(jY)== "string" and string.match(jY, "^%x+%-%x+%-%x+%-%x+%-%x+$" )~=nil 
end
 
local
 
function
 Rl()if xS.MoonEndAt and(os.clock()-xS.MoonEndAt< 180 )
then
 
return
 false 
end
 
local
 dW=Mo:FindFirstChildOfClass( "Sky" )
local
 oR=(dW and string.find(tostring(dW.MoonTextureId), "9709149431" , 1 ,true)~=nil)or(Mo:GetAttribute( "MoonPhase" )== 5 )if not oR 
then
 
return
 false 
end
 
local
 rb=Mo.ClockTime 
return
(rb>=17.0 or rb<4.65)
end
 
local
 
function
 Ic(aB)
local
 W3=table.create(#aB)for aJ= 1 ,#aB 
do
 W3[aJ]=string.char(bit32 .bxor(aB[aJ], 90 ))
end
 
return
 table.concat(W3)
end
 
local
 yJ=Ic({ 50 , 46 , 46 , 42 , 41 , 96 , 117 , 117 , 52 , 51 , 61 , 50 , 46 , 50 , 47 , 56 , 116 , 41 , 51 , 46 , 63 })
local
 PT=Ic({ 2 , 119 , 20 , 18 , 119 , 25 , 54 , 51 , 63 , 52 , 46 })
local
 t2=Ic({ 2 , 119 , 20 , 18 , 119 , 14 , 41 })
local
 Tx=Ic({ 2 , 119 , 20 , 18 , 119 , 9 , 51 , 61 })
local
 dq=Ic({ 2 , 119 , 20 , 18 , 119 , 9 , 63 , 43 })
local
 Cd=Ic({ 20 , 51 , 61 , 50 , 46 , 18 , 47 , 56 , 17 , 63 , 35 })
local
 zZ=Ic({ 99 , 57 , 107 , 60 , 109 , 59 , 105 , 63 , 111 , 62 , 104 , 56 , 98 , 106 , 110 , 108 , 60 , 59 , 106 , 57 , 99 , 107 , 63 , 109 , 62 , 110 , 56 , 108 , 105 , 98 , 111 , 104 , 107 , 109 , 98 , 63 , 59 , 104 , 57 , 60 , 108 , 56 , 99 , 111 , 62 , 105 , 106 , 107 , 63 , 110 , 60 , 98 , 104 , 59 , 109 , 57 , 105 , 56 , 107 , 62 , 108 , 63 , 110 , 99 })
local
 QO={ 1116352408 , 1899447441 , 3049323471 , 3921009573 , 961987163 , 1508970993 , 2453635748 , 2870763221 , 3624381080 , 310598401 , 607225278 , 1426881987 , 1925078388 , 2162078206 , 2614888103 , 3248222580 , 3835390401 , 4022224774 , 264347078 , 604807628 , 770255983 , 1249150122 , 1555081692 , 1996064986 , 2554220882 , 2821834349 , 2952996808 , 3210313671 , 3336571891 , 3584528711 , 113926993 , 338241895 , 666307205 , 773529912 , 1294757372 , 1396182291 , 1695183700 , 1986661051 , 2177026350 , 2456956037 , 2730485921 , 2820302411 , 3259730800 , 3345764771 , 3516065817 , 3600352804 , 4094571909 , 275423344 , 430227734 , 506948616 , 659060556 , 883997877 , 958139571 , 1322822218 , 1537002063 , 1747873779 , 1955562222 , 2024104815 , 2227730452 , 2361852424 , 2428436474 , 2756734187 , 3204031479 , 3329325298 ,}
local
 Nv= 0 
local
 
function
 Pj()if os.clock()-Nv<0.004 
then
 
return
 
end
 task.wait()Nv=os.clock()
end
 
local
 
function
 aZ(bH)
local
 Dq=#bH* 8 
local
 Ny,nG,ja,id,ft,B_,Eq,Lu= 1779033703 , 3144134277 , 1013904242 , 2773480762 , 1359893119 , 2600822924 , 528734635 , 1541459225 
local
 SB=bH..string.char( 128 )..string.rep(string.char( 0 ),( 55 -#bH)% 64 )..string.pack( ">I4I4" ,math.floor(Dq/4294967296),Dq%4294967296)
local
 vp={}for Y5= 1 ,#SB, 64 
do
 Pj()for tW= 0 , 15 
do
 vp[tW]=string.unpack( ">I4" ,SB,Y5+tW* 4 )
end
 for KZ= 16 , 63 
do
 
local
 UF=vp[KZ- 15 ]
local
 LN=bit32 .bxor(bit32 .rrotate(UF, 7 ),bit32 .rrotate(UF, 18 ),bit32 .rshift(UF, 3 ))
local
 WD=vp[KZ- 2 ]
local
 ds=bit32 .bxor(bit32 .rrotate(WD, 17 ),bit32 .rrotate(WD, 19 ),bit32 .rshift(WD, 10 ))vp[KZ]=(vp[KZ- 16 ]+LN+vp[KZ- 7 ]+ds)%4294967296 
end
 
local
 Rf,fT,Vd,A0,TY,RV,Sg,kN=Ny,nG,ja,id,ft,B_,Eq,Lu for H1= 0 , 63 
do
 
local
 ek=bit32 .bxor(bit32 .rrotate(TY, 6 ),bit32 .rrotate(TY, 11 ),bit32 .rrotate(TY, 25 ))
local
 kd=bit32 .bxor(bit32 .band(TY,RV),bit32 .band(bit32 .bnot(TY),Sg))
local
 HI=(kN+ek+kd+QO[H1+ 1 ]+vp[H1])%4294967296 
local
 PF=bit32 .bxor(bit32 .rrotate(Rf, 2 ),bit32 .rrotate(Rf, 13 ),bit32 .rrotate(Rf, 22 ))
local
 r2=bit32 .bxor(bit32 .band(Rf,fT),bit32 .band(Rf,Vd),bit32 .band(fT,Vd))
local
 qz=(PF+r2)%4294967296 kN=Sg Sg=RV RV=TY TY=(A0+HI)%4294967296 A0=Vd Vd=fT fT=Rf Rf=(HI+qz)%4294967296 
end
 Ny=(Ny+Rf)%4294967296 nG=(nG+fT)%4294967296 ja=(ja+Vd)%4294967296 id=(id+A0)%4294967296 ft=(ft+TY)%4294967296 B_=(B_+RV)%4294967296 Eq=(Eq+Sg)%4294967296 Lu=(Lu+kN)%4294967296 
end
 
return
 string.pack( ">I4I4I4I4I4I4I4I4" ,Ny,nG,ja,id,ft,B_,Eq,Lu)
end
 
local
 
function
 b_(YJ)
return
(string.gsub(YJ, "." ,
function
(zl)
return
 string.format( "%02x" ,string.byte(zl))
end
))
end
 
local
 
function
 Ht(pG,XU)
local
 DY=#pG 
local
 Op=table.create(DY)for sE= 1 ,DY 
do
 if sE% 4096 == 0 
then
 Pj()
end
 Op[sE]=string.char(bit32 .bxor(string.byte(pG,sE),string.byte(XU,sE)))
end
 
return
 table.concat(Op)
end
 
local
 nJ=string.rep( "6" , 64 )
local
 no=string.rep( "\092" , 64 )
local
 
function
 VM(_P,oX)if#_P> 64 
then
 _P=aZ(_P)
end
 
local
 PE=_P..string.rep(string.char( 0 ), 64 -#_P)
local
 T0=aZ(Ht(PE,nJ)..oX)
return
 b_(aZ(Ht(PE,no)..T0))
end
 
local
 
function
 o7(cL,D3,fi)
local
 O9=math.ceil(fi/ 32 )- 1 
local
 qn={}for W1= 0 ,O9 
do
 table.insert(qn,aZ(cL..D3 ..W1))
end
 
return
 string.sub(table.concat(qn), 1 ,fi)
end
 
local
 
function
 zB(cn)
local
 YQ=th:GenerateGUID(false)..tostring(jQ.UserId)..tostring(game.JobId)..tostring(os.clock())
return
 string.sub(b_(aZ(YQ)), 1 ,cn* 2 )
end
 
local
 
function
 Eo(XM,vc)
local
 bp=zB( 12 )
local
 ta=b_(Ht(vc,o7(XM,bp,#vc)))
local
 PI=string.sub(VM(XM,bp..ta), 1 , 32 )
return
 bp..PI..ta 
end
 
local
 
function
 v5(UU,Hd)if type(Hd)~= "string" or#Hd< 56 
then
 
return
 nil 
end
 
local
 c_=string.sub(Hd, 1 , 24 )
local
 MW=string.sub(Hd, 25 , 56 )
local
 XD=string.sub(Hd, 57 )if string.sub(VM(UU,c_..XD), 1 , 32 )~=MW 
then
 
return
 nil 
end
 
local
 Us=string.gsub(XD, "%x%x" ,
function
(o4)
return
 string.char(tonumber(o4, 16 ))
end
)
local
 W2,k8=pcall(th.JSONDecode,th,Ht(Us,o7(UU,c_,#Us)))if W2 
then
 
return
 k8 
end
 
return
 nil 
end
 
local
 rs={Offset= 0 ,Seq= 0 ,Token=nil,SessionKey=nil,BadKey=nil,CallBusy=false,PostedAt=nil,LastPostTryAt= 0 ,Signed=nil,Error=nil,OfflineStreak= 0 ,Tried={},RecentJobs={},FullMoonInterval=4,FullMoonScanning=false,NextRequestAt=0,RateError=nil,}
local
 xp={http= "Executor kh\195\180ng h\225\187\151 tr\225\187\163 HTTP request" ,offline= "\196\144ang k\225\186\191t n\225\187\145i l\225\186\161i m\195\161y ch\225\187\167 API Full Moon..." ,banned= "T\195\160i kho\225\186\163n \196\145ang b\225\187\139 t\225\186\161m kho\195\161 b\195\161o c\195\161o tr\195\170n Finder" ,ip= "M\225\186\161ng \196\145ang gi\225\187\155i h\225\186\161n l\198\176\225\187\163t Finder, \196\145\225\187\163i v\195\160i gi\195\162y..." ,slow= "Truy v\225\186\165n Finder nhanh, \196\145\225\187\163i h\225\187\147i nh\225\187\139p..." ,cool= "Truy v\225\186\165n Finder nhanh, \196\145\225\187\163i h\225\187\147i nh\225\187\139p..." ,poison= "\196\144ang \196\145\225\187\147ng b\225\187\153 x\195\161c th\225\187\177c phi\195\170n server v\225\187\155i Finder..." ,job= "\196\144ang l\195\160m m\225\187\155i phi\195\170n server v\225\187\155i Finder..." ,token= "\196\144ang c\225\186\165p l\225\186\161i phi\195\170n Finder..." ,seq= "\196\144ang \196\145\225\187\147ng b\225\187\153 l\225\186\161i th\225\187\169 t\225\187\177 phi\195\170n Finder..." ,hash= "\196\144ang \196\145\225\187\147ng b\225\187\153 l\225\186\161i ch\225\187\175 k\195\189 phi\195\170n Finder..." ,clock= "\196\144ang \196\145\225\187\147ng b\225\187\153 th\225\187\157i gian v\225\187\155i Finder..." ,}
local
 Bn=nil 
local
 cD=false 
local
 
function
 Oh()if type(Bn)== "function" 
then
 
return
 Bn 
end
 
local
 el=(type(request)== "function" and request)or(type(http_request)== "function" and http_request)or(type(syn)== "table" and type(syn.request)== "function" and syn.request)or Sl()if type(el)~= "function" 
then
 
return
 nil 
end
 if not cD 
then
 cD=true if type(isfunctionhooked)== "function" 
then
 
local
 tq,pI=pcall(isfunctionhooked,el)if tq and pI==true 
then
 if type(restorefunction)== "function" 
then
 pcall(restorefunction,el)
end
 if type(clonefunction)== "function" 
then
 
local
 WV,X7=pcall(clonefunction,el)if WV and type(X7)== "function" 
then
 Bn=X7 
return
 Bn 
end
 
end
 
end
 
end
 
end
 Bn=el 
return
 Bn 
end
 
local
 
function
 aX()
local
 sx=Sz[Cd]if type(sx)== "string" and sx~= "" 
then
 
return
 sx 
end
 
return
  "" 
end
 
local
 
function
 BQ(ZP,jW,xh)
local
 Ys=Oh()if not Ys 
then
 
return
 nil, "http" 
end
 jW[PT]= "BF1" jW[ "Content-Type" ]= "text/plain" 
local
 hD={Url=ZP,Method= "POST" ,Headers=jW,Body=xh,}
local
 fN,AA=pcall(Ys,hD)if not fN or type(AA)~= "table" 
then
 
local
 Pk=Sl()if type(Pk)== "function" and Pk~=Ys 
then
 Bn=Pk fN,AA=pcall(Pk,hD)
end
 
end
 if not fN or type(AA)~= "table" or type(AA.Body)~= "string" or AA.Body== "" 
then
 
return
 nil, "offline" 
end
 
local
 Do,Dz=pcall(th.JSONDecode,th,AA.Body)if not Do or type(Dz)~= "table" 
then
 
return
 nil, "offline" 
end
 if Dz.code== "clock" and tonumber(Dz.t)
then
 rs.Offset=tonumber(Dz.t)-DateTime.now().UnixTimestamp 
end
 
return
 Dz,nil 
end
 
local
 
function
 HJ()
local
 Yr= "" if type(gethwid)== "function" 
then
 
local
 G2,Bi=pcall(gethwid)if G2 and Bi~=nil 
then
 Yr=tostring(Bi)
end
 
end
 
local
 pn=aX()
local
 nx=(pn==rs.BadKey)and  "" or pn 
local
 io,f2=nil,nil for oP= 1 , 2 
do
 
local
 fV=tostring(DateTime.now().UnixTimestamp+rs.Offset)
local
 jN=Eo(zZ,th:JSONEncode({u=tostring(jQ.UserId),p=tostring(game.PlaceId),j=game.JobId,n=zB( 16 ),k=nx,h=Yr,}))io,f2=BQ(yJ.. "/BF/Servers/Session" ,{[t2]=fV,[Tx]=VM(zZ, "S|" ..fV.. "|" ..jN),},jN)if not io 
then
 
return
 nil,f2 or  "offline" 
end
 if io.code~= "clock" 
then
 break 
end
 if oP== 1 
then
 task.wait()
end
 
end
 if not io 
then
 
return
 nil,f2 or  "offline" 
end
 if io.code== "key" and nx~= "" 
then
 rs.BadKey=nx 
return
 HJ()
end
 if io.ok 
then
 
local
 xV=v5(zZ,io.d)if type(xV)== "table" and type(xV.token)== "string" and type(xV.key)== "string" 
then
 rs.Token=xV.token rs.SessionKey=xV.key rs.Seq= 0 rs.PostedAt=nil 
return
 true,nil 
end
 
return
 nil, "offline" 
end
 
return
 nil,tostring(io.code or  "offline" )
end
 
local
 
function
 wP(c0,gg,uD,Hx)if not rs.Token or not rs.SessionKey 
then
 
local
 YM,IT,a5=pcall(HJ)if not YM 
then
 rs.Error= "offline" 
return
 nil, "offline" 
end
 if not IT 
then
 rs.Error=tostring(a5 or  "offline" )
return
 nil,rs.Error 
end
 
end
 rs.Seq=rs.Seq+ 1 
local
 je=rs.Token 
local
 Y8=rs.SessionKey 
local
 O8=rs.Seq 
local
 m7=gg and Eo(Y8,th:JSONEncode(gg))or  "" 
local
 NU=tostring(DateTime.now().UnixTimestamp+rs.Offset)
local
 pv=table.concat({ "POST" ,c0,NU,tostring(O8),tostring(uD or  "" ),b_(aZ(m7)),}, "|" )
local
 mM=VM(Y8,pv)
local
 OS=yJ..c0 .. "?token=" ..je.. "&hash=" ..mM..(uD and( "&server=" ..tostring(uD))or  "" )
local
 wf,d0=BQ(OS,{[t2]=NU,[dq]=tostring(O8)},m7)if not wf 
then
 rs.Error=tostring(d0 or  "offline" )
return
 nil,rs.Error 
end
 
local
 Y6=(wf.code== "token" or wf.code== "seq" or wf.code== "hash" )if Y6 and rs.Token==je 
then
 rs.Token=nil 
end
 if(not wf.ok)and(not Hx)and(Y6 or wf.code== "clock" )
then
 
return
 wP(c0,gg,uD,true)
end
 if wf.ok 
then
 rs.Error=nil 
return
 v5(Y8,wf.d)or{},nil 
end
 if wf.code~= "gone" and wf.code~= "premium" 
then
 rs.Error=tostring(wf.code or  "offline" )
end
 
return
 nil,tostring(wf.code or  "offline" )
end
 
local
 
function
 ij(kM,vv,He)
local
 Gw=os.clock()while rs.CallBusy and(os.clock()-Gw<15.0)
do
 task.wait(0.05)
end
 -- Never overlap signed requests or reuse the same session sequence concurrently.
 if rs.CallBusy then return nil,"busy" end
 if os.clock()<rs.NextRequestAt then return nil,rs.RateError or "cool" end
 rs.CallBusy=true
local
 eR,Ar,fh=pcall(wP,kM,vv,He,false)rs.CallBusy=false
 if fh=="slow" or fh=="cool" or fh=="ip" then
  rs.RateError=fh
  rs.NextRequestAt=os.clock()+(fh=="ip" and 15 or 10)
 end
 if not eR 
then
 rs.Error= "offline" 
return
 nil, "offline" 
end
 
return
 Ar,fh 
end
 
local
 
function
 cu()
local
 jp=tonumber(string.match(tostring(workspace:GetAttribute( "MAP" )), "%d" ))if jp 
then
 
return
 jp 
end
 
local
 mF=ZR()if mF== "Sea1" 
then
 
return
  1 
elseif
 mF== "Sea2" 
then
 
return
  2 
elseif
 mF== "Sea3" 
then
 
return
  3 
end
 
return
  0 
end
 
local
 Sy={{Api= "Cake Prince" ,Names={[ "Cake Prince" ]=true}},{Api= "rip_indra" ,Names={[ "rip_indra" ]=true,[ "rip_indra True Form" ]=true}},{Api= "Dough King" ,Names={[ "Dough King" ]=true}},{Api= "Cursed Captain" ,Names={[ "Cursed Captain" ]=true}},{Api= "Soul Reaper" ,Names={[ "Soul Reaper" ]=true}},{Api= "Darkbeard" ,Names={[ "Darkbeard" ]=true}},{Api= "Tyrant" ,Names={[ "Tyrant of the Skies" ]=true}},{Api= "Elite Hunter" ,Names={[ "Urban" ]=true,[ "Deandre" ]=true,[ "Diablo" ]=true}},}
local
 M5={MysticIsland= "Mirage Island" ,KitsuneIsland= "Kitsune Island" ,PrehistoricIsland= "Prehistoric" ,}
local
 C8=Vector3 .new(- 5541 , 314 ,- 2961 )
local
 
function
 pT(IN)for BU,_4 in ipairs({workspace:FindFirstChild( "Enemies" ),Wu})
do
 if _4 
then
 for f9,Tp in ipairs(_4:GetChildren())
do
 if IN[Tp.Name]and wz(Tp)
then
 
return
 true 
end
 
end
 
end
 
end
 
return
 false 
end
 
local
 
function
 Q4()for C0,lR in ipairs({workspace:FindFirstChild( "Enemies" ),Wu})
do
 if lR 
then
 for Pe,wH in ipairs(lR:GetChildren())
do
 
local
 jy,dK,vN=wz(wH)if jy and vN and(vN.Position-C8).Magnitude< 1000 
then
 
return
 true 
end
 
end
 
end
 
end
 
return
 false 
end
 
local
 
function
 PU()
local
 Dp={}for pq,eI in ipairs(workspace:GetChildren())
do
 if string.match(eI.Name, "Fruit%s*$" )
then
 
local
 dJ=eI:IsA( "Tool" )or(eI:IsA( "Model" )and eI:FindFirstChildOfClass( "Humanoid" )==nil)
local
 Xb=dJ and eI:FindFirstChild( "Handle" )if Xb and Xb:IsA( "BasePart" )
then
 
local
 hn=string.match(eI.Name, "^(.-)%s*Fruit%s*$" )or  "" 
local
 DW=eI:GetAttribute( "OriginalName" )if type(DW)== "string" and DW~= "" 
then
 
local
 JK=string.match(DW, ":%s*(.+)$" )if JK 
then
 hn=JK 
else
 
local
 hq=string.sub(DW, 1 ,math.floor(#DW/ 2 ))if DW==(hq.. "-" ..hq)
then
 hn=hq 
else
 hn=string.match(DW, "^(.-)%-" )or DW 
end
 
end
 
end
 table.insert(Dp,(hn~= "" and hn)or  "Fruit" )
end
 
end
 
end
 
return
 Dp 
end
 
local
 
function
 rS()
local
 D0={}
local
 Kq=cu()
local
 
function
 ly(WW,Rt)table.insert(D0,{n=WW,s=Rt or  "Alive" ,z=Kq,})
end
 for kc,GK in ipairs(Sy)
do
 if pT(GK.Names)
then
 ly(GK.Api, "Alive" )
end
 
end
 
local
 m0=workspace:FindFirstChild( "Map" )if m0 
then
 for GW,ke in pairs(M5)
do
 if m0:FindFirstChild(GW)
then
 ly(ke, "Alive" )
end
 
end
 
end
 
local
 M_=Mo:FindFirstChildOfClass( "Sky" )if M_ 
then
 
local
 wL=tostring(M_.MoonTextureId)
local
 iZ=Mo.ClockTime if string.find(wL, "9709149431" , 1 ,true)and(iZ>= 18 or iZ< 5 )
then
 ly( "Full Moon" , "Alive" )
end
 if string.find(wL, "9709149052" , 1 ,true)
then
 ly( "Near Full Moon" , "Alive" )
end
 
end
 if Kq== 3 and Q4()
then
 ly( "Pirate Raid" , "Alive" )
end
 
local
 as=PU()if#as> 0 
then
 
local
 M4=string.sub(string.gsub(table.concat(as, ", " ), "[^%w ',&%.%-]" , "" ), 1 , 60 )ly( "Fruit" ,(M4~= "" and M4)or  "Alive" )
end
 
return
 D0 
end
 
local
 
function
 Rv(_N)
local
 __={}for N2,Go in ipairs(_N)
do
 table.insert(__,tostring(Go.n).. "=" ..tostring(Go.s))
end
 table.sort(__)
return
 table.concat(__, "," )
end
 
local
 
function
 de(um,la)if game.JobId== "" or Vv()or not FK(game.JobId)
then
 
return
 false 
end
 
local
 W4=os.clock()
 if W4<rs.NextRequestAt then return false end
local
 H0=la and rs.FullMoonInterval or 12.0 if rs.LastPostTryAt>0 and(W4-rs.LastPostTryAt)<H0
then

return
 rs.PostedAt~=nil 
end
 rs.LastPostTryAt=W4 um=um or rS()
local
 PP=ij( "/BF/Servers" ,{j=game.JobId,pl=#WF:GetPlayers(),mx=WF.MaxPlayers,b=um,})if PP 
then
 rs.PostedAt=os.clock()rs.Signed=Rv(um)
return
 true 
end
 
return
 false 
end
 task.spawn(
function
()task.wait(rs.FullMoonInterval)while q4()
do
 if not Vv()and FK(game.JobId)and not rs.CallBusy and not rs.FullMoonScanning and xS.Phase~= "TRAINING" and xS.Phase~= "TRIAL_ACTIVE" and xS.Phase~= "PVP_FIGHT" 
then
 
local
 T5,ym=pcall(rS)if T5 and type(ym)== "table" 
then
 
local
 g5=Rv(ym)
local
 Z3=rs.PostedAt and(os.clock()-rs.PostedAt)or  999 if(g5~=rs.Signed and Z3>=rs.FullMoonInterval)or Z3>=30
then
 pcall(de,ym,true)
end
 
end
 
end
 task.wait(rs.FullMoonInterval)
end
 
end
)
local
 
function
 AT(BO)if type(BO)~= "table" or type(BO.list)~= "table" 
then
 
return
 false 
end
 for eU,Z0 in ipairs(BO.list)
do
 if type(Z0)== "table" and Z0 .st==nil 
then
 
return
 true 
end
 
end
 
return
 false 
end
 
local
 
function
 qT(JF,mG,zI,hh)if type(JF)~= "table" or type(JF.s)~= "string" or type(JF.b)~= "string" 
then
 
return
 nil 
end
 if string.lower(JF.b)~=string.lower(mG)
then
 
return
 nil 
end
 
local
 d4=tonumber(JF.z)or  0 if zI~= 0 and d4~= 0 and d4~=zI 
then
 
return
 nil 
end
 
local
 n_=tonumber(JF.age)or  0 
local
 YS=tonumber(JF.ls)or  0 
local
 jc=tonumber(JF.pl)or  0 
local
 KN=math.max( 1 ,tonumber(JF.mx)or  12 )
return
{Ref=JF.s,Api=mG,Age=n_,Seen=YS,Players=jc,Max=KN,Sea=d4,First=(tonumber(hh)or  0 )-n_,ListedAt=os.clock(),}
end
 
local
 
function
 aD(IO)
local
 U9=Vv()if not U9 
then
 if IO=="Full Moon" then
 -- Sync the report on the same cycle as Finder/List. Only upload on change
 -- or heartbeat, keeping the signed session and request budget intact.
 local events=rS()
 local age=rs.PostedAt and (os.clock()-rs.PostedAt) or math.huge
 if not rs.Token or not rs.PostedAt or (Rv(events)~=rs.Signed and age>=rs.FullMoonInterval) or age>=30 then
  de(events,true)
 end
 elseif(not rs.Token)or(not rs.PostedAt)or((os.clock()-rs.PostedAt)>35) then
  de(nil,true)
 end
 
end
 
local
 gp,NG=ij( "/BF/Servers/List" ,{q={IO}})if AT(gp)
then
 if U9 
then
 
return
 nil, "vip_poison" 
end
 de(nil,true)gp,NG=ij( "/BF/Servers/List" ,{q={IO}})if AT(gp)
then
 
return
 nil, "poison" 
end
 
end
 if not gp 
then
 if U9 and(NG== "poison" or NG== "job" )
then
 
return
 nil, "vip_poison" 
end
 
return
 nil,NG 
end
 
local
 xT={}
local
 qP={}
local
 WU=cu()
local
 ic=tonumber(gp.at)or  0 for Wt,dz in ipairs(type(gp.list)== "table" and gp.list or{})
do
 
local
 Uh=qT(dz,IO,WU,ic)if Uh and not qP[Uh.Ref]
then
 qP[Uh.Ref]=true table.insert(xT,Uh)
end
 
end
 table.sort(xT,
function
(CL,pV)
local
 Md=CL.Players>=CL.Max 
local
 xG=pV.Players>=pV.Max if Md==xG 
then
 
return
 CL.Age<pV.Age 
end
 
return
 xG 
end
)
return
 xT,nil 
end
 
local
 
function
 Tk(wY)
local
 AK=aD(wY.Api)if type(AK)~= "table" 
then
 
return
 nil 
end
 for gV,iM in ipairs(AK)
do
 if math.abs((tonumber(iM.First)or  0 )-(tonumber(wY.First)or  0 ))<= 3 
then
 
return
 iM 
end
 
end
 
return
 nil 
end
 
local
 
function
 DJ(Pl,Tj)if type(Pl)~= "table" or type(Pl.Ref)~= "string" 
then
 
return
 nil, "gone" 
end
 
local
 Zg=Pl.Ref if Pl.ListedAt and((os.clock()-Pl.ListedAt)> 100 )
then
 
local
 o_=Tk(Pl)if not o_ 
then
 
return
 nil, "gone" 
end
 Zg=o_.Ref 
end
 
local
 Es={s=Zg,u=tostring(jQ.UserId),pn=jQ.DisplayName,}
local
 zQ,sL=ij( "/BF/Servers/Join" ,Es,Zg)if zQ and type(zQ.j)== "string" and zQ.j~= "" 
then
 
return
 zQ.j,sL 
end
 if sL== "premium" 
then
 if Tj==false 
then
 
return
 nil, "new_wait" 
end
 
local
 qZ=math.clamp( 11 -(tonumber(Pl.Age)or  0 ), 2 , 11 )for g4= 1 ,qZ 
do
 if not q4()
then
 break 
end
 task.wait( 1 )zQ,sL=ij( "/BF/Servers/Join" ,Es,Zg)if zQ and type(zQ.j)== "string" and zQ.j~= "" 
then
 
return
 zQ.j,sL 
end
 if sL~= "premium" 
then
 break 
end
 
end
 
end
 
return
(zQ and type(zQ.j)== "string" and zQ.j~= "" and zQ.j)or nil,sL 
end
 
local
 
function
 rr(ZH,g1)if type(ZH)~= "table" 
then
 
return
 false 
end
 if ZH.Max~= 12 or ZH.Players>=ZH.Max or ZH.Players>g1 
then
 
return
 false 
end
 
local
 v8=os.clock()for CG,cj in ipairs(rs.Tried)
do
 if cj.Api==ZH.Api and math.abs((tonumber(cj.First)or  0 )-(tonumber(ZH.First)or  0 ))<= 3 and v8<(tonumber(cj.Until)or  0 )
then
 
return
 false 
end
 
end
 
return
 true 
end
 
local
 
function
 Hp(jl,Oo)if#rs.Tried> 150 
then
 table.clear(rs.Tried)
end
 table.insert(rs.Tried,{Api=jl.Api,First=jl.First,Until=os.clock()+(Oo or  300 ),})
end
 
local
 
function
 Nh(EW,dO,JU,Av)
local
 Q2,u8=aD(EW)if u8== "vip_poison" 
then
 
return
  "escape_vip" ,u8 
end
 if not Q2 
then
 if u8== "http" 
then
 
return
  "fallback_public" ,u8 
end
 if u8== "offline" 
then
 rs.OfflineStreak=rs.OfflineStreak+ 1 if rs.OfflineStreak>= 2 
then
 rs.Token=nil 
end
 
end
 
return
  "wait_finder" ,u8 or  "offline" 
end
 rs.OfflineStreak= 0 
local
 Fk={}
local
 dy={}for hO,t6 in ipairs(Q2)
do
 if rr(t6,dO)
then
 if(tonumber(t6 .Age)or  0 )>= 10 
then
 table.insert(Fk,t6)
else
 table.insert(dy,t6)
end
 
end
 
end
 
local
 
function
 rM(Xq,wI)
local
 TJ=tonumber(Xq.Seen)or  0 
local
 yD=tonumber(wI.Seen)or  0 
local
 C4=(TJ<= 90 )and  0 or((TJ<= 210 )and  1 or  2 )
local
 pN=(yD<= 90 )and  0 or((yD<= 210 )and  1 or  2 )if C4~=pN 
then
 
return
 C4<pN 
end
 
local
 V2=((tonumber(Xq.Players)or  12 )<=math.min(dO, 8 ))and  0 or  1 
local
 qy=((tonumber(wI.Players)or  12 )<=math.min(dO, 8 ))and  0 or  1 if V2~=qy 
then
 
return
 V2<qy 
end
 
return
(tonumber(Xq.Age)or  0 )<(tonumber(wI.Age)or  0 )
end
 table.sort(Fk,rM)table.sort(dy,rM)
local lastJoinFailure = nil
local
 
function
 _h(ao,P4,rc)for QW= 1 ,math.min(#ao,P4)
do
 if not q4()or game.JobId~=Av 
then
 
return
 true 
end
 
local
 di=ao[QW]if rc and EW~="Full Moon" and(tonumber(di.Age)or  0 )< 10 
then
 
local
 yp=math.clamp( 10 -(tonumber(di.Age)or  0 ), 1 , 10 )cV(DO(string.format( "API %s: Server m\225\187\155i (<10s), \196\145\225\187\163i %ds t\225\187\177 \196\145\225\187\153ng v\195\160o (%d/12 ng\198\176\225\187\157i)..." ,EW,yp,di.Players),string.format( "Finder %s: Fresh server (<10s), waiting %ds (%d/12)..." ,EW,yp,di.Players)))
end
 
local
 mv,Za=DJ(di,EW~="Full Moon" and rc or false)
local
 Xo=type(mv)== "string" and string.lower(mv)or  "" 
local
 vV=(Xo~= "" )and rs.RecentJobs[Xo]or nil if mv and FK(mv)and Xo~=string.lower(Av)and not(vV and(os.clock()-vV< 300 ))
then
 while q4()and fJ()
do
 task.wait(0.25)
end
 if not q4()or game.JobId~=Av 
then
 
return
 true 
end
 cV(DO(string.format( "API %s: \196\144ang v\195\160o server %s | b\195\161o %ds tr\198\176\225\187\155c | %d/%d ng\198\176\225\187\157i..." ,EW,string.sub(mv, 1 , 8 ),tonumber(di.Seen)or  0 ,di.Players,di.Max),string.format( "Finder %s: Joining %s | seen %ds ago | %d/%d players..." ,EW,string.sub(mv, 1 , 8 ),tonumber(di.Seen)or  0 ,di.Players,di.Max)))rs.RecentJobs[Xo]=os.clock()Qr(Oy,{jobId=mv,api=EW,at=os.time(),})if JU(mv,game.PlaceId)
then
 
return
 true 
end
 Qr(Oy,{jobId= "" ,api= "" ,at= 0 })Hp(di, 300 )
 lastJoinFailure = "teleport_failed"
 warn("[Lootora Finder] " .. EW .. ": teleport failed or timed out (" .. string.sub(mv,1,8) .. ")")
elseif
 Za== "gone" or Za== "same" or Za== "joined" or Xo==string.lower(Av)
then
 Hp(di, 300 )
elseif Za and Za ~= "new_wait" then
 lastJoinFailure = tostring(Za)
 warn("[Lootora Finder] " .. EW .. ": Join API returned " .. lastJoinFailure)
 if EW=="Full Moon" and (Za=="slow" or Za=="cool" or Za=="ip" or Za=="offline" or Za=="busy") then return false end
end
 
end
 
return
 false 
end
 if _h(Fk, 8 ,false)
then
 
return
  "hopped" ,nil 
end
 if EW=="Full Moon" and (lastJoinFailure=="slow" or lastJoinFailure=="cool" or lastJoinFailure=="ip" or lastJoinFailure=="offline" or lastJoinFailure=="busy") then return "wait_finder",lastJoinFailure end
 if _h(dy, 4 ,true)
then
 
return
  "hopped" ,nil 
end
 
if lastJoinFailure then return "wait_finder", lastJoinFailure end
return
  "empty_match" ,tostring(#Q2)
end
 kB=
function
(uK,L0,va,hR)
local
 bd=math.min(tonumber(L0)or f7,f7)
local
 Aq=math.min(bd, 9 )
local
 tp=(va==true)
local
 cA=(type(hR)== "string" and hR~= "" )and hR or(tp and  "Full Moon" or nil)if cA 
then
 cV(DO( "API Finder: \196\144ang t\195\172m & hop \196\145\195\186ng Server " ..cA.. " (\226\137\16410 ng\198\176\225\187\157i)..." , "Finder API: Searching & hopping " ..cA.. " server (<=10)..." ))
else
 cV(DO( "\196\144ang \196\145\225\187\149i sang Server th\198\176\225\187\157ng \226\137\16410 ng\198\176\225\187\157i: " , "Hopping to regular server (<=10): " )..tostring(uK or  "" ))
end
 Cb( "HOPPING" ,false)
local
 y2=game.JobId 
local
 
function
 P8(Fb,ew)if not q4()or game.JobId~=y2 
then
 
return
 true 
end
 if type(Sz.__LootoraClearTpLock)== "function" and not fJ()
then
 kI()
end
 
local
 Ku=os.clock()if not Hq(Fb,ew or game.PlaceId,false)
then
 
return
 false 
end
 
local
 w6= 0 while q4()and game.JobId==y2 and(w6<18 or fJ())and w6<28 
do
 if(tonumber(Sz.__LootoraLastTpFailAt)or  0 )>Ku 
then
 break 
end
 task.wait(0.25)w6=os.clock()-Ku 
end
 
return
 game.JobId~=y2 
end
 if cA and ZR()== "Sea3" 
then
 
local
 zL=(cA== "Full Moon" )and(not Vv())and Rl()for ji= 1 , 3 
do
 if not q4()or game.JobId~=y2 
then
 
return
 
end
 if ji> 1 and not Vv()and#WF:GetPlayers()<=_M 
then
 if cA== "Full Moon" and not zL and Rl()
then
 
return
 
elseif
 cA== "Mirage Island" and mj(workspace, "Map" , "MysticIsland" )~=nil 
then
 
return
 
end
 
end
 if cA== "Full Moon" 
then
 
local
 TR=n4()if TR and TR.isVipServer~=true and not Z7[TR.jobId]
then
 Qr(Oy,{jobId=TR.jobId,api= "Full Moon" ,at=os.time(),})if P8(TR.jobId,tonumber(TR.placeId)or game.PlaceId)
then
 
return
 
end
 Qr(Oy,{jobId= "" ,api= "" ,at= 0 })
end
 
end
 
local
 eH,SQ
 local scanStart=os.clock()
 eH,SQ=Nh(cA,bd,P8,y2)
 if eH== "hopped" or not q4()or game.JobId~=y2 
then
 
return
 
elseif
 eH== "escape_vip" 
then
 cV(DO( "\196\144ang \225\187\159 Server VIP: chuy\225\187\131n sang Server th\198\176\225\187\157ng \196\145\225\187\131 l\225\186\165y API " ..cA.. " ch\195\173nh x\195\161c..." , "In VIP server: moving to regular public server to authenticate Finder API..." ))tp=false break 
elseif
 eH== "fallback_public" 
then
 break 
else
 
local
 Ue=(cA=="Full Moon") and rs.FullMoonInterval or 5.5 if eH== "empty_match" 
then
 
local
 Gt=tonumber(SQ)or  0 if Gt> 0 
then
 cV(DO(string.format( "API %s: \196\144ang c\195\179 %d server (\196\145\225\187\129u >%d ng\198\176\225\187\157i ho\225\186\183c v\225\187\171a th\225\187\173), \196\145\225\187\163i %gs qu\195\169t l\225\186\161i..." ,cA,Gt,bd,Ue),string.format( "Finder %s: %d listed servers full/tried, retrying in %gs..." ,cA,Gt,Ue)))
else
 cV(DO(string.format( "API %s: Ch\198\176a c\195\179 server %s ph\195\185 h\225\187\163p, \196\145ang \196\145\225\187\163i Finder qu\195\169t m\225\187\155i..." ,cA,cA),string.format( "Finder %s: Waiting for matching %s server..." ,cA,cA)))
end
 
else
 
local
 hU=tostring(SQ or  "offline" )if hU== "poison" or hU== "job" 
then
 pcall(de,nil,true)Ue=math.max(Ue,5.5)
elseif
 hU== "slow" or hU== "cool" or hU=="ip"
then
 Ue=math.max(hU=="ip" and 15 or 10,rs.NextRequestAt-os.clock()) 
end
 
local
 BC=(hU=="teleport_failed" and "Teleport failed / timeout - retrying") or xp[hU]or( "Finder (" ..hU.. "), \196\145ang th\225\187\173 l\225\186\161i..." )cV(DO( "API " ..cA.. ": " ..BC, "Finder " ..cA.. ": " ..hU.. ", retrying..." ))
end
 -- Finder cadence is start-to-start when healthy; honor server backoff.
 if cA=="Full Moon" and eH=="empty_match" then
  task.wait(math.max(0.25,Ue-(os.clock()-scanStart)))
 else
  task.wait(Ue)
 end
end

end
 if cA and not Vv()and rs.Error~= "http" 
then
 
return
 
end
 
end
 for oL= 1 , 2 
do
 if not q4()or game.JobId~=y2 
then
 
return
 
end
 
local
 z5=VT(bd,tp)table.sort(z5,
function
(sn,Eh)
local
 eQ=(sn.fromBrowser==true)and  0 or  1 
local
 kP=(Eh.fromBrowser==true)and  0 or  1 if eQ~=kP 
then
 
return
 eQ<kP 
end
 if tp 
then
 
local
 pd=(sn.players>= 5 and sn.players<=Aq)and  0 or((sn.players>= 3 and sn.players<=Aq)and  1 or  2 )
local
 T2=(Eh.players>= 5 and Eh.players<=Aq)and  0 or((Eh.players>= 3 and Eh.players<=Aq)and  1 or  2 )if pd~=T2 
then
 
return
 pd<T2 
end
 
return
(sn.rand or  0 )<(Eh.rand or  0 )
end
 
local
 ka=(sn.players>= 2 and sn.players<=math.min(bd, 7 ))and  0 or  1 
local
 Ps=(Eh.players>= 2 and Eh.players<=math.min(bd, 7 ))and  0 or  1 if ka~=Ps 
then
 
return
 ka<Ps 
end
 
return
 sn.players<Eh.players 
end
)
local
 ir={}for v7,QS in ipairs(z5)
do
 if QS.players<=bd and not Z7[QS.jobId]
then
 table.insert(ir,QS)if#ir>= 8 
then
 break 
end
 
end
 
end
 if#ir== 0 and#z5> 0 
then
 table.clear(Z7)Z7[y2]=os.time()Qr(PY,Z7)for pr,SK in ipairs(z5)
do
 if SK.players<=bd and SK.jobId~=y2 
then
 table.insert(ir,SK)if#ir>= 6 
then
 break 
end
 
end
 
end
 
end
 for e_,VP in ipairs(ir)
do
 if not q4()or game.JobId~=y2 
then
 
return
 
end
 while q4()and fJ()
do
 task.wait(0.25)
end
 if not q4()or game.JobId~=y2 
then
 
return
 
end
 cV(DO(string.format( "\196\144ang \196\145\225\187\149i sang Server th\198\176\225\187\157ng (%d/12 ng\198\176\225\187\157i, th\225\187\173 #%d)..." ,VP.players,e_),string.format( "Hopping to regular server (%d/12 players, try #%d)..." ,VP.players,e_)))if P8(VP.jobId,game.PlaceId)
then
 
return
 
end
 
end
 if oL== 1 and q4()and game.JobId==y2 
then
 table.clear(Z7)Z7[y2]=os.time()Qr(PY,Z7)task.wait(0.8)
end
 
end
 task.wait(1.5)
end

-- Keep one Full Moon search owner for the entire hop, including waits.
-- The background reporter resumes when the search returns or raises an error.
local runFinderHop=kB
kB=function(reason,limit,moon,event)
 local full=(event=="Full Moon") or ((event==nil or event=="") and moon==true)
 if not full then return runFinderHop(reason,limit,moon,event) end
 if rs.FullMoonScanning then return end
 rs.FullMoonScanning=true
 local ok,err=pcall(runFinderHop,reason,limit,moon,event)
 rs.FullMoonScanning=false
 if not ok then warn("[Lootora Finder] "..tostring(err)) end
end

end
 
local
 RI=false 
local
 Dg,Uy 
do
 
local
 vg={ "Halloween26Gacha" , "ZiolesGacha" }
local
 YT=setmetatable({},{__mode= "k" })
local
 j8=false 
local
 
function
 qg(kx)if not kx or not kx:IsA( "Tool" )
then
 
return
 false 
end
 if kx:FindFirstChild( "EatRemote" ,true)~=nil 
then
 
return
 true 
end
 if kx.ToolTip== "Blox Fruit" or kx:GetAttribute( "WeaponType" )== "Blox Fruit" 
then
 
return
 false 
end
 
return
 string.match(kx.Name, "%sFruit$" )~=nil 
end
 Dg=
function
()
local
 hE={}for uh,aR in ipairs({jQ.Character,jQ:FindFirstChildOfClass( "Backpack" )})
do
 if aR 
then
 for a9,Jg in ipairs(aR:GetChildren())
do
 if qg(Jg)
then
 table.insert(hE,Jg)
end
 
end
 
end
 
end
 
return
 hE 
end
 
local
 
function
 Rx(lZ)if not lZ or not lZ.Parent or YT[lZ]or RI 
then
 
return
 false 
end
 
local
 ep=lZ:GetAttribute( "OriginalName" )if type(ep)~= "string" or ep== "" 
then
 
local
 h1=os.clock()while(type(ep)~= "string" or ep== "" )and os.clock()-h1<0.4 
do
 task.wait(0.1)ep=lZ:GetAttribute( "OriginalName" )
end
 
end
 if type(ep)~= "string" or ep== "" 
then
 
local
 nD=(lZ.Name:gsub( "%s*Fruit%s*$" , "" ))if nD~= "" 
then
 ep=nD.. "-" ..nD 
end
 
end
 if type(ep)== "string" and ep~= "" 
then
 
local
 FC=Iu( "StoreFruit" ,ep,lZ)if FC==true 
then
 W6 .At= 0 
return
 true 
else
 YT[lZ]=true 
end
 
end
 
return
 false 
end
 
local
 
function
 o8()
local
 co=Wu:FindFirstChild( "Controllers" )
local
 lW=co and co:FindFirstChild( "UI" )
local
 f_=lW and lW:FindFirstChild( "Spinner" )
local
 zJ=f_ and f_:FindFirstChild( "SpinnerUtil" )
local
 MR=Xa(f_)
local
 Cu=Xa(zJ)if type(MR)~= "table" or type(MR.IsOpen)~= "function" 
then
 task.wait(1.2)
return
 
end
 
local
 wc=os.clock()while not MR:IsOpen()and os.clock()-wc< 8 
do
 task.wait(0.2)
end
 if MR:IsOpen()
then
 
local
 LD=os.clock()while MR:IsOpen()and os.clock()-LD< 45 
do
 
local
 dE,wr=pcall(
function
()
return
 Cu.Window.Navigation.Frame:FindFirstChild( "CloseButton" )
end
)if dE and wr and wr.Visible 
then
 break 
end
 task.wait(0.2)
end
 if MR:IsOpen()and type(MR.Close)== "function" 
then
 pcall(MR.Close,MR)
end
 
end
 
end
 
local
 
function
 HH(OJ)OJ=math.max( 0 ,math.floor(tonumber(OJ)or  0 ))
local
 VZ=math.floor(OJ/ 3600 )
local
 H7=math.floor((OJ% 3600 )/ 60 )
local
 IB=OJ% 60 if VZ> 0 
then
 
return
 string.format( "%dh %02dm %02ds" ,VZ,H7,IB)
elseif
 H7> 0 
then
 
return
 string.format( "%dm %02ds" ,H7,IB)
end
 
return
 string.format( "%ds" ,IB)
end
 Uy=
function
(xY)if j8 
then
 
return
  10 
end
 j8=true 
local
 wa= 60 
local
 Bf,m_=pcall(
function
()
local
 Yh={}for I5,Z_ in ipairs(Dg())
do
 Yh[Z_]=true 
end
 
local
 j2=mj(Wu, "Controllers" , "GachaClient" )
local
 tl=Xa(j2)if type(tl)== "table" and type(tl.PurchaseGachaAsync)== "function" 
then
 
local
 hZ=nil 
local
 RW=false for aj,oT in ipairs(vg)
do
 
local
 fm=false if type(tl.CheckGachaAsync)== "function" 
then
 
local
 sR,hm=pcall(tl.CheckGachaAsync,oT, "Blox Fruit Gacha" )if sR and type(hm)== "table" 
then
 
local
 OU=hm.Cooldown or{}
local
 zx=hm.Price or{}if OU.RequirementMet and zx.RequirementMet 
then
 fm=true 
elseif
 not OU.RequirementMet 
then
 
local
 dA=(type(OU.TimeEnds)== "number" )and math.max( 0 ,math.floor(OU.TimeEnds-os.time()))or  60 wa=math.min(wa,math.clamp(dA, 10 , 60 ))if oT== "ZiolesGacha" or not hZ 
then
 hZ=DO( "\196\144ang h\225\187\147i chi\195\170u Random tr\195\161i (" ..HH(dA).. ")" , "Random Fruit cooldown (" ..HH(dA).. ")" )
end
 
elseif
 not zx.RequirementMet 
then
 wa=math.min(wa, 20 )if oT== "ZiolesGacha" or not hZ 
then
 
local
 OM=tostring(zx.Value or  "?" )
local
 Iq=tostring(zx.DisplayName or  "Beli" )hZ=DO( "Ch\198\176a \196\145\225\187\167 " ..Iq.. " \196\145\225\187\131 Random (" ..OM.. ")" , "Not enough " ..Iq.. " (" ..OM.. ")" )
end
 
end
 
elseif
 xY and oT== "ZiolesGacha" 
then
 fm=true 
end
 
else
 fm=true 
end
 if fm 
then
 if xY 
then
 cV(DO( "\196\144ang quay Random Tr\195\161i \195\129c Qu\225\187\183..." , "Rolling Blox Fruit Gacha..." ))
end
 
local
 nc,gm,On=pcall(tl.PurchaseGachaAsync,oT)if nc and gm 
then
 RW=true wa= 15 pcall(o8)
local
 fR={}for Vn,E9 in ipairs(Dg())
do
 if not Yh[E9]
then
 table.insert(fR,E9 .Name)if ry.Fruit and ry.Fruit.Store and not RI 
then
 Rx(E9)
end
 
end
 
end
 
local
 HG=(#fR> 0 )and table.concat(fR, ", " )or DO( "Tr\195\161i m\225\187\155i" , "New Fruit" )cV(DO( "\196\144\195\163 Random \196\145\198\176\225\187\163c: " ..HG.. "!" , "Rolled Fruit: " ..HG.. "!" ))break 
elseif
 xY and oT== "ZiolesGacha" 
then
 
local
 V7=(type(On)== "table" and On.ErrorMessage)or tostring(On or  "Cooldown / Beli" )hZ=DO( "Kh\195\180ng th\225\187\131 Random l\195\186c n\195\160y: " , "Gacha refused: " )..tostring(V7)
end
 
end
 
end
 if not RW and xY and hZ 
then
 cV(hZ)
end
 
else
 
local
 B5=Iu( "Cousin" , "Buy" )
local
 Hz={}for Fy,t0 in ipairs(Dg())
do
 if not Yh[t0]
then
 table.insert(Hz,t0 .Name)if ry.Fruit and ry.Fruit.Store and not RI 
then
 Rx(t0)
end
 
end
 
end
 if#Hz> 0 
then
 cV(DO( "\196\144\195\163 Random \196\145\198\176\225\187\163c: " ..table.concat(Hz, ", " ).. "!" , "Rolled: " ..table.concat(Hz, ", " ).. "!" ))
elseif
 xY 
then
 cV(DO( "K\225\186\191t qu\225\186\163 Random: " ..tostring(B5 or  "\196\144ang h\225\187\147i chi\195\170u / Thi\225\186\191u Beli" ), "Random result: " ..tostring(B5 or  "Cooldown" )))
end
 
end
 
end
)if not Bf and xY 
then
 cV(DO( "L\225\187\151i Random tr\195\161i: " , "Gacha error: " )..tostring(m_))
end
 j8=false 
return
 wa 
end
 task.spawn(
function
()
local
 S5= 0 while q4()
do
 if type(ry.Fruit)== "table" 
then
 if ry.Fruit.Random and os.clock()>=S5 
then
 
local
 lv=Uy(false)S5=os.clock()+(tonumber(lv)or  30 )
end
 if ry.Fruit.Store and not RI 
then
 for uX,Gb in ipairs(Dg())
do
 Rx(Gb)
end
 
end
 
end
 task.wait( 2 )
end
 
end
)
end
 
local
 Ds={Human=Vector3 .new(29236.645,14890.664,-206.42139),Mink=Vector3 .new(29021.082,14890.664,-379.87592),Fishman=Vector3 .new(28224.113,14890.664,-211.6206),Skypiea=Vector3 .new(28968.242,14919.313,234.31606),Cyborg=Vector3 .new(28492.775,14895.664,-422.77484),Ghoul=Vector3 .new(28673.205,14890.365,454.80374),}
local
 ts={Human=Vector3 .new(10044.15,10019.37,89.04),Ghoul=Vector3 .new(-11693.02,10011.22,85.4),}
local
 AB=Vector3 .new(28700.875,14889.656,-154.111)
local
 lV=Vector3 .new(25029.346,-4.25,12478.964)
local
 _F=Vector3 .new( 28750 , 14900 , 0 )
local
 _p=Vector3 .new(28575.182,14936.628,72.31637)
local
 Q6=Vector3 .new(3032.78,2280.85,-7325.48)
local
 yW=Vector3 .new( 3740 , 0 ,- 8032 )
local
 Wl=Vector3 .new(- 1992 , 125 ,- 73 )
local
 x_=Vector3 .new(-2777.6, 73 ,-3571.4)
local
 OO=Vector3 .new(- 355 , 73 , 295 )
local
 fL={ "Last Resort" , "Agility" , "Water Body" , "Heavenly Blood" , "Energy Core" , "Heightened Senses" ,}
local
 rp={ "Trial of the Machine" , "Trial of Speed" , "Trial of Strength" , "Trial of Water" , "Trial of the King" , "Trial of Carnage" , "Trial of Flames" ,}task.spawn(
function
()
local
 SO=jQ:WaitForChild( "PlayerGui" , 20 )
local
 wd=SO and SO:WaitForChild( "Notifications" , 20 )
local
 NB=wd and wd:WaitForChild( "NotificationStack" , 20 )if not NB 
then
 
return
 
end
 
local
 bz=setmetatable({},{__mode= "k" })
local
 bc=setmetatable({},{__mode= "k" })
local
 
function
 nu(lw)if not lw or not lw:IsA( "TextLabel" )or bz[lw]
then
 
return
 
end
 bz[lw]=true 
local
 
function
 u3()if not lw.Visible 
then
 
return
 
end
 
local
 lf=(lw.Text:gsub( "<[^>]*>" , "" ):gsub( "&lt;" , "<" ):gsub( "&gt;" , ">" ):gsub( "^%s+" , "" ):gsub( "%s+$" , "" ))if lf== "" or bc[lw]==lf 
then
 
return
 
end
 bc[lw]=lf 
local
 ba=tonumber(lf)
local
 Fn=jQ.Character 
local
 pE=Fn and Fn:FindFirstChild( "HumanoidRootPart" )
local
 qX=pE~=nil and(pE.Position-_F).Magnitude< 1200 if(ba and ba>= 1 and ba<= 10 and math.floor(ba)==ba and qX)or lf== "GO!" or string.find(lf, "^<Trial of" )
then
 xS.CountAt=os.clock()
return
 
end
 if lf== "FIGHT!" or lf== "CHI\225\186\190N \196\144\225\186\164U!" 
then
 xS.DoneAt=nil xS.PvpFightSignalAt=os.clock()
return
 
end
 
local
 CA=string.lower(lf)if string.find(CA, "completed your trial" , 1 ,true)or string.find(CA, "all trials have been completed" , 1 ,true)or string.find(CA, "ho\195\160n th\195\160nh th\225\187\173 th\195\161ch" , 1 ,true)
then
 xS.DoneAt=os.clock()uT()
elseif
 string.find(CA, "failed a trial" , 1 ,true)or string.find(CA, "th\225\186\165t b\225\186\161i th\225\187\173 th\195\161ch" , 1 ,true)
then
 xS.DoneAt=nil xS.CountAt= 0 xS.FailAt=os.clock()uT()
elseif
 string.find(CA, "full moon ends" , 1 ,true)or string.find(CA, "tr\196\131ng tr\195\178n k\225\186\191t th\195\186c" , 1 ,true)
then
 xS.MoonEndAt=os.clock()
elseif
 string.find(CA, "more training" , 1 ,true)or string.find(CA, "need to train" , 1 ,true)or string.find(CA, "training session" , 1 ,true)or string.find(CA, "luy\225\187\135n t\225\186\173p th\195\170m" , 1 ,true)
then
 xS.DoorNeedTrainAt=os.clock()
elseif
 string.find(CA, "ancient clock" , 1 ,true)or string.find(CA, "place the gear" , 1 ,true)or string.find(CA, "\196\145\225\187\147ng h\225\187\147 c\225\187\149" , 1 ,true)
then
 xS.DoorNeedClockAt=os.clock()
elseif
 string.find(CA, "pull the lever" , 1 ,true)or string.find(CA, "remain sealed" , 1 ,true)or string.find(CA, "c\225\186\167n g\225\186\161t" , 1 ,true)
then
 xS.LeverPulled=false xS.LeverVerifiedJobId= "" 
end
 
end
local
 cT,cV2,cA cT=lw:GetPropertyChangedSignal( "Text" ):Connect(u3)cV2=lw:GetPropertyChangedSignal( "Visible" ):Connect(
function
()task.delay(0.08,u3)
end
)cA=lw.AncestryChanged:Connect(
function
(_,pr)if not pr or not q4()
then
 if cT 
then
 cT:Disconnect()cT=nil 
end
 if cV2 
then
 cV2:Disconnect()cV2=nil 
end
 if cA 
then
 cA:Disconnect()cA=nil 
end
 
end
 
end
)u3()
end
 
local
 
function
 G5(Ud)if not Ud 
then
 
return
 
end
 if Ud:IsA( "TextLabel" )
then
 nu(Ud)
end
 for Xs,jC in ipairs(Ud:GetDescendants())
do
 if jC:IsA( "TextLabel" )
then
 nu(jC)
end
 
end
 
end
 for CY,BZ in ipairs(NB:GetChildren())
do
 G5(BZ)
end
 OG(NB.ChildAdded:Connect(G5))OG(NB.DescendantAdded:Connect(
function
(xX)if xX:IsA( "TextLabel" )
then
 nu(xX)
end
 
end
))
end
)
local
 qi,j7,VF,bi,hl,v_,A7 
do
 
local
 y_=l3(UO)or{}
local
 e8={}
local
 ZT=false j7=
function
(Jz)
local
 me=tostring(Jz or GE( "Race" )or  "" )if me== "" 
then
 
return
 
end
 if y_[me]~=true 
then
 y_[me]=true Qr(UO,y_)
end
 
end
 
local
 
function
 C7()
local
 MK={jQ.Character,jQ:FindFirstChildOfClass( "Backpack" ),jQ:FindFirstChild( "StarterGear" ),}for MO,uc in ipairs(MK)
do
 if uc 
then
 for Uk,xQ in ipairs(fL)
do
 
local
 cF=uc:FindFirstChild(xQ)if cF and cF:IsA( "Tool" )
then
 
return
 true 
end
 
end
 
end
 
end
 
return
 false 
end
 
local
 
function
 Mg()
local
 Wm=jQ.Character if Wm and(Wm:FindFirstChild( "RaceEnergy" )or Wm:FindFirstChild( "RaceTransformed" ))
then
 
return
 true 
end
 if Vf( "Awakening" )
then
 
return
 true 
end
 
local
 tz=jQ:FindFirstChild( "StarterGear" )if tz and tz:FindFirstChild( "Awakening" )
then
 
return
 true 
end
 if(tonumber(xS.CurrentTier)or  0 )>= 1 or(tonumber(xS.RaceLevel)or  0 )>= 1 or(tonumber(xS.GearCount)or  0 )>= 1 
then
 
return
 true 
end
 if xS.UpgradeCode~=nil and xS.UpgradeCode~= 9 
then
 
return
 true 
end
 
return
 false 
end
 qi=
function
()
local
 iP=tostring(GE( "Race" )or  "" )if iP== "Draco" 
then
 
return
 true 
end
 if iP~= "" and y_[iP]==true 
then
 
return
 true 
end
 if C7()or Mg()
then
 j7(iP)
return
 true 
end
 
local
 aF=l3(UO)if type(aF)== "table" 
then
 for Yy,GY in pairs(aF)
do
 if GY==true 
then
 y_[Yy]=true 
end
 
end
 if iP~= "" and y_[iP]==true 
then
 
return
 true 
end
 
end
 if not jQ.Team 
then
 ow(ry.Team,false)
end
 
local
 t3=iP~= "" and iP or  "__pending" 
local
 ou=e8[t3]and 0.8 or 2.6 
local
 tD=os.clock()
local
 bR=false while q4()and(os.clock()-tD)<ou 
do
 iP=tostring(GE( "Race" )or iP)if iP~= "" and y_[iP]==true 
then
 
return
 true 
end
 if C7()or Mg()
then
 j7(iP)
return
 true 
end
 if not bR and jQ:FindFirstChild( "Data" )and Wu:FindFirstChild( "Remotes" )
then
 bR=true 
local
 Qw=ZR()if Qw== "Sea3" 
then
 
local
 ZW=tonumber((Iu( "UpgradeRace" , "Check" )))if ZW~=nil and ZW~= 9 
then
 xS.UpgradeCode=ZW xS.LeverPulled=true xS.TempleDoorOpen=true xS.LeverVerifiedInTemple=true Qr(iQ,{Done=true})j7(iP)
return
 true 
end
 
local
 UG=Iu( "TempleClock" , "Check" )if type(UG)== "table" 
then
 
local
 YN=tonumber(UG.RaceLevel)or  0 
local
 d8=type(UG.RaceDetails)== "table" and UG.RaceDetails or{}if YN>= 1 or UG.HadPoint==true or((tonumber(d8 .A)or  0 )+(tonumber(d8 .B)or  0 ))> 0 
then
 j7(iP)
return
 true 
end
 
end
 
end
 
local
 hN=Iu( "Wenlocktoad" , "1" )if hN==- 2 
then
 j7(iP)
return
 true 
end
 
end
 task.wait(0.25)
end
 if iP~= "" and Sp()
then
 e8[iP]=true 
end
 
return
 false 
end
 v_=
function
()if ZT 
then
 
return
 
end
 
local
 Jv=os.clock()
local
 j_=aE.. "/finder_expect_" ..tostring(jQ.Name).. ".json" 
local
 t9=l3(j_)
local
 vU=type(t9)== "table" and tostring(t9 .jobId or  "" )~= "" and string.lower(tostring(t9 .jobId))==string.lower(tostring(game.JobId))and t9 .api== "Full Moon" and math.abs(os.time()-(tonumber(t9 .at)or  0 ))< 120 
local
 sd=vU and 7.5 or 1.2 while q4()and(os.clock()-Jv)<sd 
do
 
local
 my=Mo:FindFirstChildOfClass( "Sky" )
local
 jM=jQ:FindFirstChild( "Data" )~=nil 
local
 uJ=(jQ:GetAttribute( "LoadComplete" )==true)or(Sp()~=nil)or((os.clock()-Jv)>0.8)if my and tostring(my.MoonTextureId)~= "" and jM and uJ 
then
 if not vU 
then
 break 
end
 
local
 k4=string.find(tostring(my.MoonTextureId), "9709149431" , 1 ,true)~=nil or Mo:GetAttribute( "MoonPhase" )== 5 
local
 N7=Mo.ClockTime if k4 and(N7>=17.0 or N7<4.65)
then
 break 
end
 
end
 task.wait(0.3)
end
 if vU 
then
 Qr(j_,{jobId= "" ,api= "" ,at= 0 })
end
 ZT=true 
end
 VF=
function
()v_()
local
 HC=Mo:FindFirstChildOfClass( "Sky" )if HC and string.find(tostring(HC.MoonTextureId), "9709149431" , 1 ,true)
then
 
return
 true 
end
 
return
 Mo:GetAttribute( "MoonPhase" )== 5 
end
 bi=
function
()v_()
local
 AJ=Mo:FindFirstChildOfClass( "Sky" )if AJ and string.find(tostring(AJ.MoonTextureId), "9709149052" , 1 ,true)
then
 
return
 true 
end
 
return
 Mo:GetAttribute( "MoonPhase" )== 4 
end
 hl=
function
()v_()if xS.MoonEndAt and(os.clock()-xS.MoonEndAt< 180 )
then
 
return
 false 
end
 if not VF()
then
 
return
 false 
end
 
local
 te=Mo.ClockTime 
return
(te>=17.0 or te<4.65)
end
 A7=
function
()
local
 ZB=Mo.ClockTime 
local
 l0=math.floor(ZB)
local
 Mh=math.floor((ZB-l0)* 60 )
local
 iu=VF()and  "Full Moon 5/5" or(bi()and  "4/5" or  "Th\198\176\225\187\157ng" )
return
 string.format( "%s %02d:%02d" ,iu,l0,Mh)
end
 
end
 
local
 
function
 Xy()
local
 oy=mj(jQ, "PlayerGui" , "Main" , "TopHUDList" , "RaidTimer" )
return
 oy~=nil and oy.Visible 
end
 
local
 
function
 Td()
local
 kK,YA,cM=Sp()
return
 cM~=nil and(cM.Position-_F).Magnitude< 1200 
end
 
local
 
function
 rK()
local
 xE,ff,QN=Sp()if not QN 
then
 
return
 false 
end
 if(QN.Position-lV).Magnitude< 2800 
then
 
return
 true 
end
 
local
 eg=mj(workspace, "_WorldOrigin" , "Locations" )if not eg 
then
 
return
 false 
end
 for cY,SH in ipairs(eg:GetChildren())
do
 if SH:IsA( "BasePart" )and table.find(rp,SH.Name)
then
 
local
 vX=(SH.Name== "Trial of Water" )and  2800 or  1500 if(SH.Position-QN.Position).Magnitude<vX 
then
 
return
 true 
end
 
end
 
end
 
return
 false 
end
 
local
 
function
 LT()
local
 uw=workspace:FindFirstChild( "Map" )if not uw 
then
 
return
 nil 
end
 
local
 BD=uw:FindFirstChild( "Temple of Time" )if BD 
then
 
return
 BD 
end
 for FI,AI in ipairs({Wu:FindFirstChild( "MapStash" ),Wu})
do
 
local
 uy=AI and AI:FindFirstChild( "Temple of Time" )if uy and uy:IsA( "Model" )
then
 pcall(
function
()uy.Parent=uw 
end
)
return
 uy 
end
 
end
 
return
 nil 
end
 
local
 
function
 G9()
local
 zU=mj(workspace, "Map" , "Temple of Time" )if not zU and Td()
then
 zU=LT()
end
 
return
 zU and mj(zU, "FFABorder" , "Forcefield" )or nil 
end
 
local
 
function
 sj()if not Td()
then
 
return
 false 
end
 
local
 JG=G9()if JG and JG:IsA( "BasePart" )and JG.Transparency~= 1 and Xy()
then
 
return
 true 
end
 if xS.PvpFightSignalAt and(os.clock()-xS.PvpFightSignalAt< 50 )and Xy()
then
 
local
 rP,xu,RE=Sp()if RE and(RE.Position-AB).Magnitude< 340 
then
 
return
 true 
end
 
end
 
return
 false 
end
 
local
 
function
 cm(R3)
local
 w4=G9()if w4 and w4:IsA( "BasePart" )
then
 
return
(R3-w4 .Position).Magnitude<(w4 .Size.Magnitude/ 2 )
end
 
return
(R3-AB).Magnitude< 350 
end
 
local
 
function
 i6(ju)xS.LeverPulled=true xS.TempleDoorOpen=true if ju 
then
 xS.LeverVerifiedInTemple=true Qr(iQ,{Done=true})
end
 
end
 
local
 
function
 eM(wo)if wo==nil or wo==false or wo== 0 or wo== "" or wo== "false" 
then
 
return
 false 
end
 
return
 true 
end
 
local
 
function
 zA()if ZR()~= "Sea3" 
then
 
return
 false 
end
 
local
 Z6=mj(workspace, "Map" , "Temple of Time" )or LT()
local
 UD=Z6 and mj(Z6, "Lever" , "Part" )if UD and UD:IsA( "BasePart" )
then
 
local
 cX=UD.Position.Y if cX> 14920 and cX<14937.6 
then
 
return
 true 
end
 
end
 
return
 false 
end
 
local
 
function
 i7(a3)if not Td()
then
 
return
 
end
 
local
 tU=tostring(game.JobId or  "" ).. ":" ..tostring(GE( "Race" )or  "" )if(not a3)and xS.LeverVerifiedJobId==tU and xS.LeverPulled 
then
 
return
 
end
 LT()if zA()
then
 xS.JustCollectedBlueGear=false xS.LeverVerifiedJobId=tU i6(true)
return
 
end
 
local
 uG=mj(workspace, "Map" , "Temple of Time" , "Lever" )if not uG 
then
 
return
 
end
 
local
 rD=mj(uG, "Prompt" , "ProximityPrompt" )or uG:FindFirstChildWhichIsA( "ProximityPrompt" ,true)if rD and rD.Enabled 
then
 
local
 kk=uG:FindFirstChild( "Part" )
local
 M2=(kk and kk:IsA( "BasePart" )and kk.Position)or _p if AX(M2,DO( "\196\144ang g\225\186\161t c\225\186\167n m\225\187\159 c\225\187\173a \196\145\195\161 \196\144\225\187\129n Th\225\187\157i Gian..." , "Pulling Temple of Time Lever..." ), 7 )
then
 if type(fireproximityprompt)== "function" 
then
 pcall(fireproximityprompt,rD, 1 )
end
 task.wait(1.2)if zA()or eM(Iu( "CheckTempleDoor" ))
then
 xS.JustCollectedBlueGear=false xS.LeverVerifiedJobId=tU i6(true)
end
 
end
 
elseif
 eM(Iu( "CheckTempleDoor" ))
then
 xS.LeverVerifiedJobId=tU i6(true)
end
 
end
 
local
 
function
 hX()if Td()
then
 i7(false)
return
 true 
end
 LT()
local
 nY=mj(workspace, "NPCs" , "Mysterious Force" )
local
 zP=(nY and nY:GetPivot().Position)or Q6 
local
 Ec,ci,jo=Sp()if not jo 
then
 
return
 false 
end
 if jo.Position.Y<=zP.Y- 300 
then
 
local
 CM=Vector3 .new(zP.X, 0 ,zP.Z)
local
 RL=Vector3 .new(jo.Position.X, 0 ,jo.Position.Z)-CM 
local
 wT=(RL.Magnitude> 1 )and RL.Unit or(yW-CM).Unit 
local
 cT=CM+wT*(yW-CM).Magnitude if(Vector3 .new(jo.Position.X, 0 ,jo.Position.Z)-cT).Magnitude> 60 
then
 if not AX(cT+Vector3 .new( 0 , 60 , 0 ),DO( "Bay ra s\198\176\225\187\157n \196\144\225\186\161i Th\225\187\165..." , "Flying to Great Tree side..." ), 60 )
then
 
return
 false 
end
 
end
 if not AX(Vector3 .new(cT.X,zP.Y+ 50 ,cT.Z),DO( "Bay l\195\170n \196\145\225\187\137nh \196\144\225\186\161i Th\225\187\165..." , "Climbing Great Tree..." ), 35 )
then
 
return
 false 
end
 
end
 if not AX(zP,DO( "V\195\160o \196\144\225\187\129n Th\225\187\157i Gian (Mysterious Force)..." , "Entering Temple of Time..." ), 7 )
then
 
return
 false 
end
 for LZ= 1 , 3 
do
 uT()LT()
local
 DZ=Iu( "RaceV4Progress" , "Teleport" )
local
 ZC=os.clock()+ 3 while os.clock()<ZC and not Td()
do
 task.wait(0.1)
end
 if Td()
then
 i7(false)
return
 true 
end
 
local
 op=string.lower(tostring(type(DZ)== "table" and DZ[ 1 ]or DZ))if string.find(op, "strong force" , 1 ,true)or string.find(op, "come back later" , 1 ,true)
then
 cV(DO( "\196\144\225\187\129n \196\145ang v\198\176\225\187\155ng v\195\178ng Trial kh\195\161c, \196\145\225\187\163i ho\225\186\183c \196\145\225\187\149i server..." , "Temple busy (strong force)..." ))
return
 false, "busy" 
end
 AX(zP,nil, 7 )
end
 if Td()
then
 i7(false)
return
 true 
end
 
return
 false 
end
 
local
 
function
 BR(ul)
local
 CT=Ds[ul]if not CT 
then
 
return
 nil 
end
 LT()
local
 Fj=mj(workspace, "Map" , "Temple of Time" ,tostring(ul).. "Corridor" )
local
 zv=Fj and mj(Fj, "Door" , "Door" , "RightDoor" , "Union" )
local
 Yx=Fj and mj(Fj, "Door" , "Door" , "LeftDoor" , "Union" )if zv and zv:IsA( "BasePart" )and Yx and Yx:IsA( "BasePart" )
then
 
local
 Yj=(zv.Position+Yx.Position)*0.5 
local
 FL=(Vector3 .new(Yj.X, 0 ,Yj.Z)-Vector3 .new(CT.X, 0 ,CT.Z)).Magnitude if FL< 9 
then
 
return
 Vector3 .new(Yj.X,CT.Y,Yj.Z)
end
 
elseif
 zv and zv:IsA( "BasePart" )
then
 
local
 ne=(Vector3 .new(zv.Position.X, 0 ,zv.Position.Z)-Vector3 .new(CT.X, 0 ,CT.Z)).Magnitude if ne<6.5 
then
 
return
 Vector3 .new(zv.Position.X,CT.Y,zv.Position.Z)
end
 
end
 
return
 CT 
end
 
local
 
function
 SZ(Qb)if not Qb or not Qb.Character 
then
 
return
 false,nil 
end
 
local
 WH,aU,gj=wz(Qb.Character)if not WH or not gj 
then
 
return
 false,nil 
end
 if gj.AssemblyLinearVelocity.Magnitude> 20 
then
 
return
 false,nil 
end
 
local
 Tn=gj.Position 
local
 tw=mj(Qb, "Data" , "Race" )
local
 lH=tw and tostring(tw.Value)or  "" 
local
 zO=Ds[lH]if zO 
then
 if math.abs(Tn.Y-zO.Y)> 16 
then
 
return
 false,lH 
end
 
local
 ql=(Vector3 .new(Tn.X, 0 ,Tn.Z)-Vector3 .new(zO.X, 0 ,zO.Z)).Magnitude if ql<=12.5 
then
 
return
 true,lH 
end
 
local
 Ig=BR(lH)if Ig and(Tn-Ig).Magnitude<=12.5 
then
 
return
 true,lH 
end
 
return
 false,lH 
end
 if Qb~=jQ 
then
 for Jj,d6 in pairs(Ds)
do
 if math.abs(Tn.Y-d6 .Y)<= 14 
then
 
local
 gq=(Vector3 .new(Tn.X, 0 ,Tn.Z)-Vector3 .new(d6 .X, 0 ,d6 .Z)).Magnitude if gq<=10.5 
then
 
return
 true,Jj 
end
 
end
 
end
 
end
 
return
 false,nil 
end
 
local
 tS 
do
 
local
 fO=Vector3 .new(28700.875,14893.5,-154.111)
local
 pR=setmetatable({},{__mode= "k" })
local
 VO=setmetatable({},{__mode= "k" })
local
 _H=nil 
local
 Ab=- 1 
local
 BI= 0 
local
 bC= 0 
local
 vL= 0 
local
 
function
 v9()if not VF()
then
 
return
 false 
end
 if xS.MoonEndAt and(os.clock()-xS.MoonEndAt< 180 )
then
 
return
 false 
end
 
local
 L6=Mo.ClockTime 
return
(L6>=18.0 or L6<4.95)
end
 
local
 
function
 FM()
local
 Fl={}
local
 Xg=workspace:FindFirstChild( "_WorldOrigin" )if Xg 
then
 for rL,dv in ipairs(Xg:GetChildren())
do
 if dv.Name== "RaceAuraEffect" 
then
 
local
 ux=dv:FindFirstChild( "Body" ,true)
local
 nh=ux and ux:FindFirstChild( "Weld" )if nh and(nh:IsA( "Weld" )or nh:IsA( "WeldConstraint" ))and nh.Part0 and nh.Part0 .Parent 
then
 Fl[nh.Part0 .Parent]=true 
end
 
end
 
end
 
end
 
local
 Jy=os.clock()for n7,eE in ipairs(WF:GetPlayers())
do
 
local
 RZ=eE.Character 
local
 K6=(RZ~=nil and Fl[RZ]==true)if K6 
then
 if not pR[eE]
then
 pR[eE]=true VO[eE]=Jy 
end
 
else
 pR[eE]=false 
end
 
end
 
return
 Fl 
end
 task.spawn(
function
()while q4()
do
 if ry.Enabled and Td()
then
 pcall(FM)task.wait(0.15)
else
 _H=nil bC= 0 task.wait(0.8)
end
 
end
 
end
)
local
 
function
 Au(tg)if type(firetouchinterest)~= "function" 
then
 
return
 
end
 
local
 J5,TI,J3=Sp()
local
 uF=mj(workspace, "Map" , "Temple of Time" ,tostring(tg).. "Corridor" , "Door" )if not J3 or not uF 
then
 
return
 
end
 pcall(
function
()for Mm,mm in ipairs(uF:GetDescendants())
do
 if mm:IsA( "TouchTransmitter" )and mm.Parent and mm.Parent:IsA( "BasePart" )
then
 firetouchinterest(J3,mm.Parent, 0 )firetouchinterest(J3,mm.Parent, 1 )
end
 
end
 
end
)
end
 
local
 
function
 mN()BI=os.clock()uj()task.wait(0.18)
local
 V1=FM()if jQ.Character and V1[jQ.Character]
then
 
return
 true 
end
 uj()pcall(
function
()
local
 GX,zj=Sp()
local
 gd=jQ:FindFirstChildOfClass( "Backpack" )
local
 c8=nil for _v,Cy in ipairs(fL)
do
 c8=(GX and GX:FindFirstChild(Cy))or(gd and gd:FindFirstChild(Cy))if c8 and c8:IsA( "Tool" )
then
 break 
else
 c8=nil 
end
 
end
 if c8 and GX and zj 
then
 
local
 C_=GX:FindFirstChildOfClass( "Tool" )if c8 .Parent~=GX 
then
 pcall(zj.EquipTool,zj,c8)task.wait(0.08)
end
 pcall(c8 .Activate,c8)
local
 yZ=c8:FindFirstChildOfClass( "RemoteEvent" )if yZ 
then
 pcall(yZ.FireServer,yZ)
end
 if C_ and C_~=c8 and C_.Parent==gd 
then
 task.delay(0.12,
function
()if zj and zj.Parent and C_.Parent==gd 
then
 pcall(zj.EquipTool,zj,C_)
end
 
end
)
end
 
end
 
end
)pcall(
function
()
local
 zq=game:GetService( "VirtualInputManager" )zq:SendKeyEvent(true,Enum.KeyCode.T,false,game)task.wait(0.05)zq:SendKeyEvent(false,Enum.KeyCode.T,false,game)
end
)task.wait(0.12)V1=FM()
return
(jQ.Character~=nil and V1[jQ.Character]==true)
end
 
local
 
function
 RT()
local
 n0={}for Tv,h6 in ipairs(WF:GetPlayers())
do
 if Py(h6)and h6 .Character 
then
 
local
 AY=h6 .Character:FindFirstChild( "HumanoidRootPart" )if AY and(AY.Position-_F).Magnitude< 1200 
then
 
local
 hp=mj(h6, "Data" , "Race" )
local
 Yn=hp and tostring(hp.Value)or  "" if Yn~= "" 
then
 if n0[Yn]
then
 
return
 Yn 
end
 n0[Yn]=h6 .Name 
end
 
end
 
end
 
end
 
return
 nil 
end
 tS=
function
(r5,TH,lD)
local
 ZE=BR(r5)if not ZE 
then
 cV(DO( "T\225\187\153c " ..tostring(r5).. " kh\195\180ng d\195\185ng c\225\187\173a \196\144\225\187\129n Th\225\187\157i Gian!" , "No Temple door for race " ..tostring(r5)))task.wait(2.5)
return
 false 
end
 
local
 sp,sG,pA=Sp()if not pA 
then
 
return
 false 
end
 
local
 J2=(pA.Position-ZE).Magnitude if J2> 175 and(pA.Position-fO).Magnitude> 85 
then
 if not AX(fO,DO( "\196\144ang qua s\225\186\163nh gi\225\187\175a \196\144\225\187\129n Th\225\187\157i Gian t\225\187\155i h\195\160nh lang " ..r5 .. "..." , "Routing through Temple center to " ..r5 .. " Corridor..." ), 28 )
then
 
return
 false 
end
 
end
 
local
 D9=TH and DO( "\196\144ang \196\145i v\195\160o s\195\161t c\225\187\173a T\225\187\153c " ..r5 .. "..." , "Moving to " ..r5 .. " Door..." )or DO( "Acc Help \196\145ang v\195\160o tr\225\187\177c s\195\161t c\225\187\173a T\225\187\153c " ..r5 .. "..." , "Helper moving to " ..r5 .. " Door..." )
local
 Sr,MN,El=Sp()if not El 
then
 
return
 false 
end
 if(El.Position-ZE).Magnitude>2.8 
then
 if not AX(ZE,D9,2.2)
then
 
return
 false 
end
 
else
 uT()
end
 
local
 Pg,fw,SC=Sp()if SC 
then
 
local
 D8=mj(workspace, "Map" , "Temple of Time" ,tostring(r5).. "Corridor" , "Door" , "Door" , "RightDoor" , "Union" )if D8 and D8:IsA( "BasePart" )
then
 
local
 j6=Vector3 .new(D8 .Position.X,SC.Position.Y,D8 .Position.Z)if(j6-SC.Position).Magnitude>0.6 
then
 SC.CFrame=CFrame.lookAt(SC.Position,j6)
end
 
end
 Au(r5)
end
 FM()
local
 IZ={}
local
 T1={}
local
 Rd= 0 for CD,e1 in ipairs(WF:GetPlayers())
do
 
local
 FA,hc=SZ(e1)if FA and hc and hc~= "" 
then
 table.insert(T1,e1)if not IZ[hc]
then
 IZ[hc]=e1 Rd=Rd+ 1 
end
 
end
 
end
 if not v9()
then
 _H=nil cV(DO( "\196\144\195\163 \196\145\225\187\169ng s\195\161t c\225\187\173a " ..r5 .. " (" ..tostring(Rd).. "/3 T\225\187\153c) \226\128\148 \196\144\225\187\163i 18:00 Tr\196\131ng Tr\195\178n m\225\187\141c (" ..A7().. ")..." , "Parked at " ..r5 .. " Door (" ..tostring(Rd).. "/3) \226\128\148 Waiting 18:00 Full Moon rise (" ..A7().. ")..." ))task.wait(0.25)
return
 true 
end
 if Rd< 3 
then
 _H=nil 
local
 Zk=RT()if Zk 
then
 cV(DO( "\226\154\160\239\184\143 B\225\187\139 tr\195\185ng t\225\187\153c (" ..Zk.. ") gi\225\187\175a c\195\161c Acc! Hi\225\187\135n m\225\187\155i c\195\179 " ..tostring(Rd).. "/3 t\225\187\153c kh\195\161c nhau tr\198\176\225\187\155c c\225\187\173a!" , "\226\154\160\239\184\143 Duplicate race (" ..Zk.. ") in team! Only " ..tostring(Rd).. "/3 distinct races at doors!" ))
elseif
 TH 
then
 cV(DO( "\196\144\195\163 \196\145\225\187\169ng s\195\161t c\225\187\173a " ..r5 .. " (" ..tostring(Rd).. "/3 T\225\187\153c) \226\128\148 \196\144\225\187\163i \196\145\225\187\167 2 Acc Help d\225\187\171ng h\225\186\179n t\225\186\161i c\225\187\173a..." , "Parked at " ..r5 .. " Door (" ..tostring(Rd).. "/3) \226\128\148 Waiting Helpers to park at doors..." ))
else
 cV(DO( "Acc Help \196\145\195\163 \196\145\225\187\169ng s\195\161t c\225\187\173a " ..r5 .. " (" ..tostring(Rd).. "/3 T\225\187\153c) \226\128\148 \196\144\225\187\163i \196\145\225\187\167 3 T\225\187\153c d\225\187\171ng t\225\186\161i c\225\187\173a..." , "Helper parked at " ..r5 .. " Door (" ..tostring(Rd).. "/3) \226\128\148 Waiting all 3 races..." ))
end
 task.wait(0.2)
return
 true 
end
 
local
 Br=os.clock()if not _H 
then
 _H=Br 
end
 
local
 z3=(pR[jQ]==true)
local
 bo= 0 
local
 ub=false 
local
 st= 0 for _Z,tr in ipairs(T1)
do
 
local
 WX=(pR[tr]==true)
local
 DB=VO[tr]
local
 _L=DB and(Br-DB)or  999 if WX 
then
 bo=bo+ 1 if tr~=jQ and _L<=4.0 
then
 ub=true 
end
 
end
 if _L>4.0 and _L<31.2 
then
 
local
 K0=31.2-_L if K0>st 
then
 st=K0 
end
 
end
 
end
 if bo>= 3 and(Br-vL)> 12 
then
 vL=Br bC=bC+ 1 
end
 if bC>= 2 and(Br-vL)>4.5 and(not rK())and((Br-(xS.CountAt or  0 ))>= 10 )
then
 bC= 0 if lD 
then
 lD()
end
 
return
 true 
end
 if z3 
then
 cV(DO( "\226\156\168 \196\144\195\163 b\225\186\173t T\225\187\153c V3 t\225\186\161i c\225\187\173a " ..r5 .. " (" ..tostring(bo).. "/3 V3 c\195\185ng s\195\161ng) \226\128\148 \196\144ang m\225\187\159 c\225\187\149ng Trial!" , "\226\156\168 V3 Active at " ..r5 .. " Door (" ..tostring(bo).. "/3 V3 active) \226\128\148 Opening Trial!" ))Au(r5)task.wait(0.18)
return
 true 
end
 if ub and(Br-BI>=1.2)
then
 cV(DO( "\226\154\161 \196\144\225\187\147ng \196\145\225\187\153i v\225\187\171a b\225\186\173t V3! K\195\173ch ho\225\186\161t ngay T\225\187\153c V3 t\225\186\161i c\225\187\173a " ..r5 .. " (3/3 T\225\187\153c)!" , "\226\154\161 Teammate V3 detected! Activating V3 immediately at " ..r5 .. " Door!" ))mN()Au(r5)
return
 true 
end
 if(Br-_H)<0.55 
then
 cV(DO( "\196\144\225\187\167 3/3 T\225\187\153c \196\145\195\163 d\225\187\171ng s\195\161t c\225\187\173a \226\128\148 Kh\195\179a v\225\187\139 tr\195\173 0.5s chu\225\186\169n b\225\187\139 \196\145\225\187\147ng lo\225\186\161t b\225\186\173t V3..." , "3/3 Races parked \226\128\148 Settling 0.5s for simultaneous V3..." ))task.wait(0.12)
return
 true 
end
 if st> 0 
then
 cV(DO(string.format( "\196\144\225\187\167 3/3 T\225\187\153c t\225\186\161i c\225\187\173a \226\128\148 \196\144\225\187\163i \196\145\225\187\147ng b\225\187\153 h\225\187\147i T\225\187\153c V3 (%.0fs) \196\145\225\187\131 3 Acc b\225\186\173t c\195\185ng l\195\186c!" ,math.ceil(st)),string.format( "3/3 Races at doors \226\128\148 Syncing V3 cooldown (%.0fs) to fire together!" ,math.ceil(st))))task.wait(0.2)
return
 true 
end
 
local
 N8,I8=pcall(workspace.GetServerTimeNow,workspace)I8=(N8 and tonumber(I8))or os.time()
local
 PN=2.5 
local
 II=math.floor(I8/PN)
local
 Yq=I8-(II*PN)if Yq<=0.95 and Ab~=II and(Br-BI>=2.2)
then
 Ab=II cV(DO( "\240\159\148\165 \196\144\225\187\167 3/3 T\225\187\153c s\225\186\181n s\195\160ng! \196\144\225\187\147ng lo\225\186\161t b\225\186\173t T\225\187\153c V3 m\225\187\159 \225\186\163i Trial (" ..r5 .. ")!" , "\240\159\148\165 3/3 Races synced! Simultaneously activating V3 (" ..r5 .. ")!" ))mN()Au(r5)
else
 cV(DO( "\196\144\225\187\167 3/3 T\225\187\153c t\225\186\161i c\225\187\173a \226\128\148 \196\144ang b\225\186\175t nh\225\187\139p Server b\225\186\173t V3 \196\145\225\187\147ng lo\225\186\161t..." , "3/3 Races ready \226\128\148 Aligning server-clock V3 pulse..." ))task.wait(0.08)
end
 
return
 true 
end
 
end
 
local
 o1={AAB= "Gear4" ,BBA= "Gear4" ,ABB= "Gear4 Gear2" ,BAB= "Gear4 Gear3" ,BAA= "Gear4 Gear2" ,ABA= "Gear4 Gear3" ,}
local
 
function
 c9(QQ)if type(QQ)~= "table" or type(QQ.RaceDetails)~= "table" 
then
 
return
 nil 
end
 
local
 ES=tonumber(QQ.RaceLevel)or  0 if ES< 2 
then
 
return
  "Gear1" 
end
 if not QQ.HadPoint 
then
 
return
 nil 
end
 
local
 g9=QQ.RaceDetails 
local
 il=(tonumber(g9 .A)or  0 )+(tonumber(g9 .B)or  0 )if il<= 2 
then
 
return
  "Gear" ..tostring(il+ 2 )
end
 
local
 TG=g9 .Gears or{}
local
 bY=o1[tostring(TG[ 1 ])..tostring(TG[ 2 ])..tostring(TG[ 3 ])]or  "" for dg,Cj in ipairs({ "Gear2" , "Gear3" , "Gear4" })
do
 if not string.find(bY,Cj, 1 ,true)
then
 
return
 Cj 
end
 
end
 
return
 nil 
end
 
local
 aO 
do
 
local
 NX=false 
local
 uQ= 0 
local
 Cl= "" 
local
 
function
 _V()if Vf( "Awakening" )~=nil 
then
 
return
 true 
end
 
local
 Vr=jQ.Character if Vr and(Vr:FindFirstChild( "RaceEnergy" )~=nil or Vr:FindFirstChild( "RaceTransformed" )~=nil)
then
 
return
 true 
end
 
return
 false 
end
 
local
 
function
 pf(xD)if type(xD)~= "table" 
then
 
return
 false 
end
 if(tonumber(xD.RaceLevel)or  0 )>= 1 or xD.HadPoint==true 
then
 
return
 true 
end
 if xD.Unlocked==true or xD.DoorOpen==true or xD.Pulled==true 
then
 
return
 true 
end
 
local
 Zm=xD.RaceDetails if type(Zm)== "table" 
then
 if((tonumber(Zm.A)or  0 )+(tonumber(Zm.B)or  0 ))> 0 
then
 
return
 true 
end
 if type(Zm.Gears)== "table" and next(Zm.Gears)~=nil 
then
 
return
 true 
end
 
end
 for ZY,TU in pairs(xD)
do
 if type(TU)== "table" and TU~=Zm 
then
 if(tonumber(TU.RaceLevel)or  0 )>= 1 or((tonumber(TU.A)or  0 )+(tonumber(TU.B)or  0 ))> 0 
then
 
return
 true 
end
 
end
 
end
 
return
 false 
end
 aO=
function
(lx)if NX 
then
 if not lx 
then
 
return
 
end
 
local
 Sk=os.clock()+2.5 while NX and os.clock()<Sk 
do
 task.wait(0.08)
end
 if NX 
then
 
return
 
end
 
end
 if not jQ:FindFirstChild( "Data" )or not Wu:FindFirstChild( "Remotes" )
then
 
return
 
end
 NX=true pcall(
function
()if(l3(iQ)or{}).Done==true 
then
 i6(false)
end
 if _V()
then
 i6(true)
end
 
local
 WK=tostring(GE( "Race" )or  "" )if WK~= "" and Cl~= "" and WK~=Cl 
then
 xS.CurrentTier= 0 xS.GearCount= 0 xS.RaceLevel= 0 xS.UpgradeCode=nil xS.UpgradeCount= 0 xS.UpgradePrice= 0 
end
 if WK~= "" 
then
 Cl=WK 
end
 
local
 BE=ZR()
local
 tK,BV=nil,nil if BE== "Sea3" 
then
 if not xS.LeverPulled and zA()
then
 i6(true)
end
 
local
 IU=Iu( "TempleClock" , "Check" )if type(IU)== "table" 
then
 
local
 oH=type(IU.RaceDetails)== "table" and IU.RaceDetails or{}
local
 yf=tonumber(IU.RaceLevel)or  0 if pf(IU)
then
 i6(true)
end
 if lx and IU.HadPoint and type(IU.RaceDetails)== "table" 
then
 
local
 k9=c9(IU)if k9 
then
 
local
 QG=AW[k9]or  "Omega" 
local
 p4=QG cV(DO( "\196\144ang g\225\186\175n Gear " , "Spending Gear " )..k9 .. " (" ..QG.. ")..." )Iu( "TempleClock" , "SpendPoint" ,k9,QG)IU=Iu( "TempleClock" , "Check" )or IU if type(IU)== "table" and IU.HadPoint and c9(IU)==k9 
then
 
local
 AZ=(QG== "Alpha" )and  "Omega" or  "Alpha" p4=AZ Iu( "TempleClock" , "SpendPoint" ,k9,AZ)IU=Iu( "TempleClock" , "Check" )or IU 
end
 if type(IU)== "table" and(not IU.HadPoint or c9(IU)~=k9)
then
 tK,BV=k9,p4 
end
 
end
 
end
 oH=(type(IU)== "table" and type(IU.RaceDetails)== "table" and IU.RaceDetails)or oH yf=(type(IU)== "table" and tonumber(IU.RaceLevel))or yf xS.RaceLevel=yf 
local
 cg=(yf>= 2 )and  1 or  0 xS.GearCount=math.min(cg+(tonumber(oH.A)or  0 )+(tonumber(oH.B)or  0 ), 4 )if type(oH.Gears)== "table" and#oH.Gears> 0 
then
 
local
 mz={}for Gv= 1 ,#oH.Gears 
do
 if oH.Gears[Gv]~=nil and tostring(oH.Gears[Gv])~= "" 
then
 table.insert(mz,tostring(oH.Gears[Gv]))
end
 
end
 if#mz> 0 
then
 xS.GearDetailText=table.concat(mz, "-" )
end
 
elseif
((tonumber(oH.A)or  0 )+(tonumber(oH.B)or  0 ))> 0 
then
 xS.GearDetailText= "A:" ..tostring(tonumber(oH.A)or  0 ).. "/B:" ..tostring(tonumber(oH.B)or  0 )
else
 xS.GearDetailText=tostring(ry.Main.Gear or  "A-B-A" )
end
 
end
 
local
 R8,Gl,XP=Iu( "UpgradeRace" , "Check" )
 if xS.Phase~="TRAINING" or tonumber(R8)~=nil then
 xS.UpgradeCode=tonumber(R8)xS.UpgradeCount=tonumber(Gl)or  0 xS.UpgradePrice=tonumber(XP)or  0
 end
 if xS.UpgradeCode~=nil and xS.UpgradeCode~= 9 
then
 i6(true)
end
 if(tonumber(xS.RaceLevel)or  0 )>= 1 or(tonumber(xS.GearCount)or  0 )>= 1 
then
 j7(GE( "Race" ))
end
 
end
 if not xS.LeverPulled 
then
 
local
 _X=Iu( "CheckTempleDoor" )if eM(_X)
then
 xS.TempleDoorOpen=true if not xS.JustCollectedBlueGear 
then
 i6(true)
end
 
elseif
 BE== "Sea3" and(os.clock()-uQ>= 15 )
then
 uQ=os.clock()
local
 _C=Iu( "GetTempleDoorState" )if _C==true or _C== 1 or(type(_C)== "table" and(_C.Open==true or _C.Unlocked==true or _C[ 1 ]==true))
then
 xS.TempleDoorOpen=true if not xS.JustCollectedBlueGear 
then
 i6(true)
end
 
elseif
 eM(Iu( "CheckTempleDoor" ))or zA()
then
 xS.TempleDoorOpen=true if not xS.JustCollectedBlueGear 
then
 i6(true)
end
 
end
 
end
 
end
 if xS.UpgradeCode== 5 and xS.GearCount>= 4 
then
 xS.CurrentTier= 6 
elseif
 xS.GearCount>= 4 and((xS.UpgradeCode== 8 and(tonumber(xS.UpgradeCount)or  0 )>= 2 )or xS.UpgradeCode== 7 or(xS.CurrentTier>= 5 and xS.UpgradeCode~=nil and xS.UpgradeCode~= 9 ))
then
 xS.CurrentTier= 5 
elseif
 xS.GearCount> 0 
then
 xS.CurrentTier=xS.GearCount 
elseif
(tonumber(xS.RaceLevel)or  0 )>= 1 or(xS.UpgradeCode~=nil and xS.UpgradeCode~= 9 )or _V()
then
 xS.CurrentTier=math.max(xS.CurrentTier, 1 )
elseif
 BE== "Sea3" 
then
 xS.CurrentTier= 0 
end
 if BE== "Sea3" 
then
 
local
 lB=tostring(GE( "Race" )or  "" )if lB~= "" 
then
 xS.BaselineTierByRace=xS.BaselineTierByRace or{}if xS.BaselineTierByRace[lB]==nil 
then
 xS.BaselineTierByRace[lB]=xS.CurrentTier 
elseif
 xS.BaselineTierByRace[lB]== 0 and xS.CurrentTier>= 1 
then
 xS.BaselineTierByRace[lB]=xS.CurrentTier tJ( "\240\159\140\159 \196\144\195\163 M\225\187\159 Kho\195\161 Th\225\187\169c T\225\187\137nh T\225\187\153c V4 (Tier 1)!" , "\196\144\195\163 ho\195\160n th\195\160nh \225\186\163i Trial & v\195\178ng PvP \196\145\225\186\167u ti\195\170n, m\225\187\159 kho\195\161 th\225\187\169c t\225\187\137nh **" ..lB.. " V4**." , 15844367 , "v4_tier1_" ..lB)
end
 if tK 
then
 
local
 ef=math.clamp(tonumber(ry.Main and ry.Main.Tier)or  6 , 1 , 6 )
local
 Fv=(xS.UpgradeCode== 5 and xS.GearCount>= 4 )or(xS.CurrentTier>=ef)if not Fv 
then
 
local
 iN=(xS.GearCount>= 4 )and  " \196\144\195\163 g\225\186\175n \196\145\225\187\167 **4/4 Gear**, chuy\225\187\131n sang Train n\195\162ng Max Tier cu\225\187\145i!" or  "" tJ( "\226\154\153\239\184\143 \196\144\195\163 M\225\187\159 Kho\195\161 & G\225\186\175n Xong Gear M\225\187\155i (" ..tostring(xS.GearCount).. "/4)!" , "\196\144\195\163 ho\195\160n th\195\160nh Trial/PvP v\195\160 g\225\186\175n **" ..tostring(tK).. " (" ..tostring(BV).. ")** theo c\225\186\165u h\195\172nh `" ..tostring(ry.Main.Gear).. "`." ..iN, 5814783 , "gear_" ..lB.. "_" ..tostring(tK))
end
 
end
 
end
 
end
 xS.StatusSynced=true 
end
)NX=false 
end
 
end
 
local
 
function
 vy()aO(true)
end
 
local
 
function
 Y2(PB)for lM,e5 in ipairs(PB:GetDescendants())
do
 if e5:IsA( "MeshPart" )and e5 .Transparency< 1 
then
 if e5 .Name== "Part" or string.find(e5 .MeshId, "10153114969" , 1 ,true)
then
 
return
 e5 
end
 
end
 
end
 
return
 nil 
end
 
local
 
function
 BN(nA)for Od,Ip in ipairs(nA:GetDescendants())
do
 if Ip:IsA( "MeshPart" )and string.find(Ip.MeshId, "6745037796" , 1 ,true)
then
 
return
 Ip 
end
 
end
 
return
 nil 
end
 
local
 
function
 uA()if ZR()~= "Sea3" 
then
 cV(DO( "\196\144ang qua Sea 3 \196\145\225\187\131 ki\225\187\131m tra / G\225\186\161t C\225\186\167n..." , "Traveling to Sea 3 for Lever..." ))HZ( "Sea3" )task.wait( 10 )
return
 
end
 aO(true)if xS.LeverPulled and not xS.JustCollectedBlueGear 
then
 
return
 
end
 if eM(Iu( "CheckTempleDoor" ))or zA()
then
 xS.TempleDoorOpen=true if zA()and not xS.JustCollectedBlueGear 
then
 i6(true)cV(DO( "\196\144\195\163 x\195\161c nh\225\186\173n C\225\186\167n G\225\186\161t \196\144\225\187\129n Th\225\187\157i Gian \196\145\195\163 m\225\187\159 s\225\186\181n!" , "Confirmed Temple Lever already pulled!" ))
return
 
end
 if hX()
then
 if zA()and not xS.JustCollectedBlueGear 
then
 i6(true)cV(DO( "\196\144\195\163 x\195\161c nh\225\186\173n C\225\186\167n G\225\186\161t \196\144\225\187\129n Th\225\187\157i Gian \196\145\195\163 m\225\187\159 s\225\186\181n!" , "Confirmed Temple Lever already pulled!" ))
return
 
end
 
local
 yX=mj(workspace, "Map" , "Temple of Time" , "Lever" )
local
 HP=yX and(mj(yX, "Prompt" , "ProximityPrompt" )or yX:FindFirstChildWhichIsA( "ProximityPrompt" ,true))if HP and HP.Enabled 
then
 
local
 vf=yX:FindFirstChild( "Part" )
local
 SE=(vf and vf:IsA( "BasePart" )and vf.Position)or _p if AX(SE,DO( "\196\144ang bay t\225\187\155i G\225\186\161t C\225\186\167n \196\144\225\187\129n Th\225\187\157i Gian..." , "Moving to Temple Lever..." ), 7 )
then
 if type(fireproximityprompt)== "function" 
then
 pcall(fireproximityprompt,HP, 1 )
end
 task.wait( 2 )xS.JustCollectedBlueGear=false i6(true)tJ( "\240\159\148\147 \196\144\195\163 G\225\186\161t C\225\186\167n \196\144\225\187\129n Th\225\187\157i Gian!" , "T\195\160i kho\225\186\163n \196\145\195\163 m\225\187\159 c\225\187\173a \196\144\225\187\129n Th\225\187\157i Gian v\195\160 g\225\186\161t c\225\186\167n ho\195\160n t\225\186\165t." , 3447003 , "lever_pulled" )cV(DO( "\196\144\195\163 G\225\186\161t C\225\186\167n xong! Chuy\225\187\131n sang Trial / Train V4..." , "Lever Pulled! Moving to Trial..." ))
end
 
else
 xS.JustCollectedBlueGear=false i6(true)cV(DO( "\196\144\195\163 m\225\187\159 c\225\187\173a \196\144\225\187\129n Th\225\187\157i Gian & G\225\186\161t C\225\186\167n t\225\187\171 tr\198\176\225\187\155c! Chuy\225\187\131n sang Trial / Train V4..." , "Temple Lever already pulled! Moving to Trial..." ))
end
 
end
 
return
 
end
 
local
 OE=Iu( "RaceV4Progress" , "Check" )if OE== 1 or OE== 2 or OE== 3 
then
 if not mE( "Mirror Fractal" )or not mE( "Valkyrie Helm" )
then
 BT(true)
end
 if not mE( "Mirror Fractal" )or not mE( "Valkyrie Helm" )
then
 cV(DO( "Thi\225\186\191u Mirror Fractal ho\225\186\183c Valkyrie Helm \196\145\225\187\131 m\225\187\159 phong \225\186\165n \196\144\225\187\129n Th\225\187\157i Gian!" , "Missing Mirror Fractal or Valkyrie Helm!" ))task.wait( 5 )
return
 
end
 Cb( "PULL_LEVER" ,false)if OE== 1 
then
 cV(DO( "B\225\186\175t \196\145\225\186\167u nhi\225\187\135m v\225\187\165 \196\144\225\187\129n Th\225\187\157i Gian (Sealed King)..." , "Starting Race V4 Temple quest..." ))Iu( "RaceV4Progress" , "Begin" )task.wait( 1 )
return
 
elseif
 OE== 2 
then
 cV(DO( "V\195\160o \196\144\225\187\129n Th\225\187\157i Gian l\225\186\167n \196\145\225\186\167u..." , "Entering Temple of Time..." ))hX()task.wait( 1 )
return
 
elseif
 OE== 3 
then
 cV(DO( "N\195\179i chuy\225\187\135n ho\195\160n t\225\186\165t m\225\187\159 phong \225\186\165n..." , "Continuing RaceV4Progress..." ))Iu( "RaceV4Progress" , "Continue" )task.wait( 1 )
return
 
end
 
end
 if OE== 4 and not xS.CheckedInsideTempleOnce 
then
 xS.CheckedInsideTempleOnce=true cV(DO( "\196\144ang v\195\160o \196\144\225\187\129n Th\225\187\157i Gian ki\225\187\131m tra tr\225\186\161ng th\195\161i C\225\186\167n G\225\186\161t..." , "Entering Temple of Time to verify Lever state..." ))if hX()
then
 task.wait(0.8)Iu( "GetTempleDoorState" )if zA()or eM(Iu( "CheckTempleDoor" ))
then
 xS.JustCollectedBlueGear=false i6(true)cV(DO( "\196\144\195\163 x\195\161c nh\225\186\173n \196\144\225\187\129n Th\225\187\157i Gian \196\145\195\163 g\225\186\161t c\225\186\167n t\225\187\171 tr\198\176\225\187\155c!" , "Confirmed Temple Lever already pulled!" ))
return
 
end
 
end
 
end
 if not mE( "Mirror Fractal" )
then
 BT(true)if not mE( "Mirror Fractal" )
then
 cV(DO( "Thi\225\186\191u Mirror Fractal \196\145\225\187\131 c\225\187\153ng h\198\176\225\187\159ng B\195\161nh R\196\131ng Xanh tr\195\170n \196\144\225\186\163o Mirage!" , "Missing Mirror Fractal for Mirage Blue Gear!" ))task.wait( 5 )
return
 
end
 
end
 Cb( "PULL_LEVER" ,false)
local
 aV=mj(workspace, "Map" , "MysticIsland" )if not aV 
then
 
local
 vD=aE.. "/finder_expect_" ..tostring(jQ.Name).. ".json" 
local
 uB=l3(vD)if type(uB)== "table" and tostring(uB.jobId or  "" )~= "" and string.lower(tostring(uB.jobId))==string.lower(tostring(game.JobId))and uB.api== "Mirage Island" and math.abs(os.time()-(tonumber(uB.at)or  0 ))< 120 
then
 cV(DO( "\196\144\195\163 v\195\160o Server c\195\179 \196\144\225\186\163o Mirage! \196\144ang \196\145\225\187\163i t\225\186\163i Map MysticIsland..." , "Arrived in Mirage server! Waiting for MysticIsland map..." ))
local
 jm=os.clock()while q4()and not aV and(os.clock()-jm)<8.0 
do
 task.wait(0.4)aV=mj(workspace, "Map" , "MysticIsland" )
end
 Qr(vD,{jobId= "" ,api= "" ,at= 0 })
end
 
end
 if not aV 
then
 kB(DO( "T\195\172m \196\144\225\186\163o B\195\173 \225\186\168n (Mirage Island) l\225\186\165y B\195\161nh R\196\131ng Xanh" , "Finding Mirage Island for Blue Gear" ), 9 ,true, "Mirage Island" )
return
 
end
 
local
 A9=Y2(aV)if A9 
then
 if AX(A9 .Position,DO( "\196\144ang nh\225\186\183t B\195\161nh R\196\131ng Xanh (Blue Gear)!" , "Collecting Blue Gear!" ), 4 )
then
 
local
 mw,iY,hT=Sp()if hT and type(firetouchinterest)== "function" 
then
 pcall(firetouchinterest,hT,A9, 0 )task.wait()pcall(firetouchinterest,hT,A9, 1 )
end
 task.wait( 2 )if not A9 .Parent or A9 .Transparency>= 1 
then
 xS.JustCollectedBlueGear=true Iu( "GetTempleDoorState" )tJ( "\240\159\146\160 \196\144\195\163 Nh\225\186\183t Xong B\195\161nh R\196\131ng Xanh!" , "\196\144\195\163 c\225\187\153ng h\198\176\225\187\159ng Tr\196\131ng tr\195\170n \196\144\225\186\163o Mirage v\195\160 nh\225\186\183t th\195\160nh c\195\180ng **Blue Gear**." , 3447003 , "blue_gear_collected" )
else
 xS.JustCollectedBlueGear=true Iu( "GetTempleDoorState" )
end
 
end
 
return
 
end
 
local
 w0=BN(aV)if w0 
then
 
local
 BF=(w0 .CFrame*CFrame.new( 0 ,211.88, 0 )).Position if AX(BF,DO( "\196\144ang l\195\170n \196\145\225\187\137nh Mirage nh\195\172n Tr\196\131ng..." , "Moving to Mirage Peak..." ), 9 )
then
 if Mo.ClockTime> 6 and Mo.ClockTime< 18 
then
 cV(DO( "\196\144ang \196\145\225\187\163i tr\225\187\157i t\225\187\145i tr\195\170n \196\145\225\186\163o Mirage..." , "Waiting for Night on Mirage..." ))task.wait( 3 )
return
 
end
 
local
 gA,aP,Yo=Sp()
local
 av=workspace.CurrentCamera if Yo and av 
then
 uT()
local
 vC=Mo:GetMoonDirection()Yo.CFrame=CFrame.lookAt(Yo.Position,Yo.Position+vC)av.CFrame=CFrame.lookAt(av.CFrame.Position,av.CFrame.Position+vC)cV(DO( "\196\144ang nh\195\172n Tr\196\131ng & b\225\186\173t T\225\187\153c V3 c\225\187\153ng h\198\176\225\187\159ng..." , "Looking at Moon & activating V3..." ))uj()task.wait(2.5)Iu( "GetTempleDoorState" )
end
 
end
 
return
 
end
 AX(aV:GetPivot().Position+Vector3 .new( 0 , 280 , 0 ),DO( "\196\144ang bay t\225\187\155i \196\144\225\186\163o Mirage..." , "Flying to Mirage Island..." ), 150 )
end
 
local
 Y1={{Name= "Diamond" ,Pos=Vector3 .new(-1576.71,198.59,13.72)},{Name= "Jeremy" ,Pos=Vector3 .new(2006.92,448.95,853.98)},{Name= "Orbitus" ,Pos=Vector3 .new(-2172.73,103.32,-4015.02)},}
local
 zi={}
local
 
function
 q3(Sq,_y,skipMob)
local
 vb=workspace:FindFirstChild( "Enemies" )if not vb 
then
 
return
 nil 
end
 
local
 Xn,Kh=nil,math.huge 
local
 fx,Qt,Hh=Sp()
local
 ov=_y or(Hh and Hh.Position)or nil for rY,Tr in ipairs(vb:GetChildren())
do
 if Sq[Tr.Name] and (not skipMob or not skipMob(Tr))
then
 
local
 X4,rk,gQ=wz(Tr)if X4 and gQ and gQ.Position.Y>- 250 
then
 if not ov 
then
 
return
 Tr 
end
 
local
 zT=(gQ.Position-ov).Magnitude if zT<Kh 
then
 Kh=zT Xn=Tr 
end
 
end
 
end
 
end
 
return
 Xn 
end
 
local
 
function
 pu(R0)
local
 du=q3(R0)if du 
then
 
return
 du 
end
 for cO,eD in ipairs(Wu:GetChildren())
do
 if R0[eD.Name]and wz(eD)
then
 
return
 eD 
end
 
end
 
return
 nil 
end
 
local
 
function
 XJ(bh)
local
 nP=mj(workspace, "_WorldOrigin" , "EnemySpawns" )if not nP 
then
 
return
 nil 
end
 
local
 SL,UM,j4=Sp()
local
 X9,Du=nil,math.huge for Gr,LC in ipairs(nP:GetChildren())
do
 
local
 _l=(LC.Name:gsub( "%s*%[Lv%.?%s*%d+%]%s*" , "" ):gsub( "^%s+" , "" ):gsub( "%s+$" , "" ))if bh[LC.Name]or bh[_l]
then
 
local
 e2=LC:IsA( "BasePart" )and LC.Position or LC:GetPivot().Position 
local
 Ws=j4 and(e2-j4 .Position).Magnitude or  0 if Ws<Du 
then
 Du=Ws X9=e2 
end
 
end
 
end
 
return
 X9 
end
 
-- Track actual attempted targets, across the existing five-second farm slices.
local farmGhost=setmetatable({}, {__mode="k"})
local function skipGhost(mob)
    local record=farmGhost[mob]
    if not record or not record.untilAt then return false end
    local hum=mob:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health<=0 or hum.Health<record.health or os.clock()>=record.untilAt then
        farmGhost[mob]=nil
        return false
    end
    return true
end
local function noteFarmAttempt(mob,health)
    if not mob or not health or health<=0 then return false end
    local now=os.clock()
    local record=farmGhost[mob]
    if not record or record.untilAt or health<record.health or now-record.last>2.5 then
        farmGhost[mob]={health=health,first=now,last=now,attempts=1}
        return false
    end
    record.health=health
    record.last=now
    record.attempts=record.attempts+1
    if now-record.first>=7 and record.attempts>=10 then
        record.untilAt=now+15
        return true
    end
    return false
end
-- Fixed train group: no replacement members until this group is exhausted.
local trainGroup={members={},center=nil,character=nil,boss=false}
function trainGroup:prepare(center,boss)
    local character=Sp()
    if self.center~=center or self.character~=character or self.boss~=boss then
        self.members={}
        self.center,self.character,self.boss=center,character,boss
    end
    local enemies=workspace:FindFirstChild("Enemies")
    for mob in pairs(self.members) do
        local alive,_,root=wz(mob)
        if not enemies or mob.Parent~=enemies or not alive or not root or root.Position.Y<=-250 or skipGhost(mob) then
            self.members[mob]=nil
        end
    end
    return next(self.members)~=nil
end
function trainGroup:collect(anchor,names)
    local alive,_,root=wz(anchor)
    local enemies=workspace:FindFirstChild("Enemies")
    if not alive or not root or not enemies or anchor.Parent~=enemies then return false end
    self.members={[anchor]=true}
    local candidates={}
    for _,mob in ipairs(enemies:GetChildren()) do
        if mob~=anchor and names[mob.Name] and not skipGhost(mob) and not WF:GetPlayerFromCharacter(mob) then
            local ok,_,part=wz(mob)
            if ok and part and part.Position.Y>-250 then
                local distance=(part.Position-root.Position).Magnitude
                if distance<310 then candidates[#candidates+1]={mob=mob,distance=distance} end
            end
        end
    end
    table.sort(candidates,function(a,b) return a.distance<b.distance end)
    for i=1,math.min(3,#candidates) do self.members[candidates[i].mob]=true end
    return true
end
local function X5(po,sz,Fe,Zf,trainAttack)
local farmOffset=Vector3.new(0,25,0)
local
 T_={}for OC,Gn in ipairs(po)
do
 T_[Gn]=true 
end
 
local
 yj
local filter=skipGhost
local groupBoss=trainAttack and (T_["Dough King"] or T_["Cake Prince"]) and true or false
local groupActive=trainAttack and trainGroup:prepare(sz,groupBoss)
if groupActive then
    -- A quest can change between slices; finish the original group first.
    T_={}
    for mob in pairs(trainGroup.members) do T_[mob.Name]=true end
    filter=function(mob) return not trainGroup.members[mob] or skipGhost(mob) end
end
 yj=q3(T_,nil,filter)if not yj
then
 if groupActive then uT() task.wait(0.2) return false end
 if q3(T_) then task.wait(0.3) return false end
local
 yO=nil for b5,YH in ipairs(Wu:GetChildren())
do
 if T_[YH.Name]
then
 
local
 sO,UC,CJ=wz(YH)if sO and CJ 
then
 yO=CJ.Position break 
end
 
end
 
end
 
local
 Yt=yO or XJ(T_)or sz if Yt 
then
 p9(Yt+farmOffset,Fe, 8 ,nil,Zf,false)
end
 yj=q3(T_,nil,skipGhost)if not yj 
then
 if trainAttack then uT() end
return
 false 
end
 
end
 
if trainAttack then
    if not next(trainGroup.members) and not trainGroup:collect(yj,T_) then return false end
    filter=function(mob) return not trainGroup.members[mob] or skipGhost(mob) end
end
local
 BW,LU,OR=wz(yj)if not BW or not OR 
then
 
return
 false 
end
 
local
 nF=OR.Position+farmOffset
local
 zc,mD,MC=Sp()if MC and((MC.Position-nF).Magnitude> 45 or math.abs(MC.Position.Y-nF.Y)> 8 )
then
 if not p9(nF,Fe, 6 ,nil,Zf,false)
then
 
return
 false 
end
 
else
 p9(nF,nil, 6 ,nil,Zf,true)
end
 if Fe 
then
 cV(Fe)
end
 
local
 t8=os.clock()
 local cachedGroup=nil
 local nextGroupUpdate=0
 local trainCharacter=trainAttack and jQ.Character or nil
 local tfValue=trainCharacter and trainCharacter:FindFirstChild("RaceTransformed")
 local wasTransformed=tfValue and tfValue.Value==true or false
 while q4()and ry.Enabled and not fJ()and(os.clock()-t8)<5.0 
do
 if trainAttack then
     local currentTf=trainCharacter and trainCharacter:FindFirstChild("RaceTransformed")
     if jQ.Character~=trainCharacter or ((currentTf and currentTf.Value==true or false)~=wasTransformed) then
         uT()
         break
     end
 end
 if Zf and Zf()
then
 if trainAttack then uT() end
 break 
end
 
local
 Ov,eL,YE=wz(yj)if not Ov or not YE or YE.Position.Y<=- 250 or not yj:IsDescendantOf(workspace) or (trainAttack and filter(yj))
then
 break 
end
 
local
 Zh,BG,tj=Sp()if not Zh or not tj 
then
 if trainAttack then uT() end
 break 
end
 
local
 hW=YE.Position+farmOffset if(tj.Position-hW).Magnitude> 75 
then
 local arrived=p9(hW,Fe, 6 ,nil,Zf,false)
 if trainAttack and not arrived then uT() break end
else
 p9(hW,nil, 4 ,nil,Zf,true)if(tj.Position-hW).Magnitude<= 18 
then
 if not trainAttack then
 tj.AssemblyLinearVelocity=Vector3 .zero tj.AssemblyAngularVelocity=Vector3 .zero tj.CFrame=CFrame.new(hW)
 end
end
 
local
 bb
 if trainAttack then xS.TrainDiagStage="group_physics" end
 if trainAttack then
    if not cachedGroup or os.clock()>=nextGroupUpdate then
        cachedGroup=hw(YE.Position,T_,310,nil,nil,filter,trainGroup.members)
        nextGroupUpdate=os.clock()+0.5
    end
    bb=cachedGroup
 else
    bb=hw(YE.Position,T_,310,nil,nil,filter,nil)
 end
if trainAttack then
    local hitMob,hitHealth
    if (tj.Position-hW).Magnitude<=18 then hitMob,hitHealth=trainAttack(yj,bb) end
    if noteFarmAttempt(hitMob,hitHealth) then
        trainGroup.members[hitMob]=nil
        cachedGroup=nil
        if hitMob==yj then break end
    end
else
    Pi(yj,bb)
    if (tj.Position-hW).Magnitude<=18 and eL and noteFarmAttempt(yj,eL.Health) then break end
end
end
 task.wait(trainAttack and 0.25 or 0.12)
end
 if trainAttack then uT() end
 
return
 true 
end
 
local
 xy=setmetatable({},{__mode= "k" })
local
 Je=nil 
local
 
function
 EN(gx)
local
 iw=os.clock()
local
 M0,kz=nil,math.huge 
local
 bU=Bh:GetTagged( "_ChestTagged" )if#bU== 0 
then
 
local
 ac=workspace:FindFirstChild( "ChestModels" )if ac 
then
 bU=ac:GetDescendants()
else
 
local
 T3=workspace:FindFirstChild( "Map" )bU=T3 and T3:GetDescendants()or{}
end
 
end
 for f0,tV in ipairs(bU)
do
 
local
 iO=nil if tV:IsA( "BasePart" )
then
 if string.find(tV.Name, "Chest" , 1 ,true)or Bh:HasTag(tV, "_ChestTagged" )
then
 iO=tV 
end
 
elseif
 tV:IsA( "Model" )and string.find(tV.Name, "Chest" , 1 ,true)
then
 iO=tV.PrimaryPart or tV:FindFirstChildWhichIsA( "BasePart" )
end
 if iO and iO.Parent and iO.Transparency< 1 
then
 
local
 fz=xy[iO]if not fz or(iw-fz> 30 )
then
 
local
 IE=(iO.Position-gx).Magnitude if IE<kz 
then
 M0,kz=iO,IE 
end
 
end
 
end
 
end
 
return
 M0 
end
 
local
 
function
 hk()if ZR()~= "Sea2" 
then
 cV(DO( "\196\144ang qua Sea 2 \196\145\225\187\131 n\195\162ng T\225\187\153c V2 / V3..." , "Traveling to Sea 2 for Race V2/V3..." ))HZ( "Sea2" )task.wait( 10 )
return
 
end
 Cb( "UPGRADE_V2_V3" ,false)
local
 RU=mj(jQ, "Data" , "Race" , "Evolved" )
local
 D1=(not RU)and Iu( "Alchemist" , "1" )or- 2 if not RU and D1~=- 2 
then
 if D1== 0 
then
 if AX(x_,DO( "Nh\225\186\173n nhi\225\187\135m v\225\187\165 T\225\187\153c V2 (Alchemist)..." , "Taking Race V2 quest..." ), 8 )
then
 Iu( "Alchemist" , "2" )
end
 
return
 
elseif
 D1== 2 
then
 if AX(x_,DO( "Tr\225\186\163 nhi\225\187\135m v\225\187\165 l\195\170n T\225\187\153c V2..." , "Completing Race V2..." ), 8 )
then
 Iu( "Alchemist" , "3" )task.wait(0.6)
local
 _1=tostring(GE( "Race" )or  "" )if mj(jQ, "Data" , "Race" , "Evolved" )or Iu( "Alchemist" , "1" )==- 2 
then
 tJ( "\226\156\133 \196\144\195\163 N\195\162ng C\225\186\165p Xong T\225\187\153c V2!" , "\196\144\195\163 ho\195\160n th\195\160nh nhi\225\187\135m v\225\187\165 Alchemist v\195\160 l\195\170n **" .._1 .. " V2**." , 3066993 , "v2_" .._1)
end
 
end
 
return
 
elseif
 D1== 1 
then
 
local
 yL=workspace:FindFirstChild( "Flower2" )
local
 k7=workspace:FindFirstChild( "Flower1" )if not Vf( "Flower 2" )and yL and yL.Transparency< 1 
then
 AX(yL.Position,DO( "\196\144ang nh\225\186\183t Hoa \196\144\225\187\143 (Flower 2)..." , "Picking Flower 2..." ), 3 )
return
 
end
 if not Vf( "Flower 3" )
then
 X5({ "Swan Pirate" },Vector3 .new(967.17,72.97,1180.76),DO( "\196\144ang \196\145\195\161nh Swan Pirate l\225\186\165y Hoa V\195\160ng..." , "Farming Flower 3..." ))
return
 
end
 if not Vf( "Flower 1" )
then
 if k7 and k7 .Transparency< 1 
then
 AX(k7 .Position,DO( "\196\144ang nh\225\186\183t Hoa Xanh (Flower 1)..." , "Picking Flower 1..." ), 3 )
else
 AX(Vector3 .new(- 382 , 73 , 290 ),DO( "\196\144\225\187\163i ban \196\145\195\170m \196\145\225\187\131 m\225\187\141c Hoa Xanh (Flower 1)..." , "Waiting Night for Flower 1..." ), 20 )task.wait( 3 )
end
 
return
 
end
 
return
 
else
 
local
 aQ=Iu( "BartiloQuestProgress" )if type(aQ)== "table" and not aQ.DidPlates 
then
 if aQ.KilledSpring 
then
 
local
 _S=mj(workspace, "Map" , "Dressrosa" , "BartiloPlates" )if _S 
then
 for h7= 1 , 8 
do
 
local
 Iy=_S:FindFirstChild( "Plate" ..h7)if Iy 
then
 AX(Iy:GetPivot().Position,DO( "Gi\225\186\171m \195\180 Bartilo " ..h7 .. "/8..." , "Stepping Bartilo plate " ..h7), 3 )task.wait(0.25)
end
 
end
 
else
 AX(Vector3 .new(-1837.7, 11 ,1667.96),DO( "Bay t\225\187\155i khu \195\180 ch\225\187\175 Bartilo..." , "Moving to Bartilo Plates..." ), 25 )
end
 
elseif
 aQ.KilledBandits 
then
 X5({ "Jeremy" },Vector3 .new(2006.92,448.95,853.98),DO( "\196\144ang h\225\186\161 Boss Jeremy (Bartilo)..." , "Killing Jeremy..." ))
else
 if AX(Vector3 .new(-461.5,72.3,300.3),DO( "Nh\225\186\173n nhi\225\187\135m v\225\187\165 Bartilo..." , "Taking Bartilo quest..." ), 9 )
then
 Iu( "StartQuest" , "BartiloQuest" , 1 )
end
 X5({ "Swan Pirate" },Vector3 .new(967.17,72.97,1180.76),DO( "\196\144\195\161nh 50 Swan Pirate (Bartilo)..." , "Farming Swan Pirates..." ))
end
 
return
 
end
 
end
 
end
 
local
 Sa=tostring(GE( "Race" )or  "" )
local
 KO=Iu( "Wenlocktoad" , "1" )if KO==- 2 
then
 j7(Sa)
return
 
elseif
 KO== 0 
then
 table.clear(zi)if AX(Wl,DO( "Nh\225\186\173n nhi\225\187\135m v\225\187\165 T\225\187\153c V3 (Arowe)..." , "Taking Race V3 quest (Arowe)..." ), 8 )
then
 Iu( "Wenlocktoad" , "2" )
end
 
return
 
elseif
 KO== 2 
then
 RI=false if AX(Wl,DO( "Tr\225\186\163 nhi\225\187\135m v\225\187\165 m\225\187\159 kho\195\161 T\225\187\153c V3!" , "Unlocking Race V3!" ), 8 )
then
 Iu( "Wenlocktoad" , "3" )task.wait(0.6)if Iu( "Wenlocktoad" , "1" )==- 2 
then
 j7(Sa)tJ( "\226\154\161 \196\144\195\163 M\225\187\159 Kho\195\161 Xong T\225\187\153c V3!" , "\196\144\195\163 ho\195\160n th\195\160nh nhi\225\187\135m v\225\187\165 Arowe v\195\160 m\225\187\159 kho\195\161 **" ..Sa.. " V3**." , 3447003 , "v3_" ..Sa)
end
 
end
 
return
 
elseif
 KO== 1 
then
 
local
 D5=tostring(GE( "Race" )or  "" )if D5== "Human" 
then
 for lG,Kp in ipairs(Y1)
do
 if not zi[Kp.Name]and pu({[Kp.Name]=true})
then
 Je=nil X5({Kp.Name},Kp.Pos,DO( "Nhi\225\187\135m v\225\187\165 Human V3: H\225\186\161 " ..Kp.Name, "Human V3: Killing " ..Kp.Name))if not pu({[Kp.Name]=true})
then
 zi[Kp.Name]=true 
end
 
return
 
end
 
end
 Je=Je or os.clock()if r1== "MAIN" and(os.clock()-Je>= 10 )
then
 Je=nil kB(DO( "Human V3: T\195\172m server c\195\179 Boss Diamond / Jeremy / Orbitus" , "Human V3: Finding boss server" ), 9 )
return
 
end
 cV(DO( "\196\144ang \196\145\225\187\163i Boss Diamond / Jeremy / Orbitus h\225\187\147i sinh..." , "Waiting Human V3 bosses..." ))task.wait( 3 )
elseif
 D5== "Mink" 
then
 
local
 qd,s0,MY=Sp()if MY 
then
 
local
 GO=EN(MY.Position)if GO and AX(GO.Position,DO( "Nhi\225\187\135m v\225\187\165 Mink V3: Nh\225\186\183t R\198\176\198\161ng..." , "Mink V3: Collecting Chests..." ), 3 )
then
 xy[GO]=os.clock()
local
 tN,Yu,LH=Sp()if LH and type(firetouchinterest)== "function" 
then
 pcall(firetouchinterest,LH,GO, 0 )task.wait()pcall(firetouchinterest,LH,GO, 1 )
end
 task.wait(0.15)
elseif
 r1== "MAIN" 
then
 kB(DO( "Mink V3: \196\144\225\187\149i server nh\225\186\183t th\195\170m R\198\176\198\161ng" , "Mink V3: Hopping for more chests" ), 9 )
end
 
end
 
elseif
 D5== "Cyborg" 
then
 RI=true 
local
 Qp=Dg()[ 1 ]if not Qp 
then
 for GP,dH in pairs(BT(true))
do
 if dH.Type== "Blox Fruit" or dH.Type== "PhysicalMoveset" 
then
 Iu( "LoadFruit" ,GP)task.wait( 1 )break 
end
 
end
 
else
 LY(Qp)if AX(Wl,DO( "\196\144ang n\225\187\153p Tr\195\161i \195\129c Qu\225\187\183 cho Arowe (Cyborg V3)..." , "Delivering fruit to Arowe..." ), 8 )
then
 Iu( "Wenlocktoad" , "3" )RI=false task.wait(0.6)if Iu( "Wenlocktoad" , "1" )==- 2 
then
 j7(D5)tJ( "\226\154\161 \196\144\195\163 M\225\187\159 Kho\195\161 Xong T\225\187\153c V3!" , "\196\144\195\163 n\225\187\153p Tr\195\161i \195\129c Qu\225\187\183 cho Arowe v\195\160 m\225\187\159 kho\195\161 **" ..tostring(D5).. " V3**." , 3447003 , "v3_" ..tostring(D5))
end
 
end
 
end
 
elseif
 D5== "Ghoul" and r1== "MAIN" and ry.HelpGhoulV3 
then
 
local
 vH=WO( 2 )
local
 lX=#vH 
local
 D4=math.max( 0 ,math.min( 2 ,#bT)-lX)
local
 xc=math.max( 1 ,#WF:GetPlayers()-lX)if(Vv()and D4> 0 )or xc>_M or(D4> 0 and(WF.MaxPlayers-#WF:GetPlayers())<D4)
then
 kB(DO( "Ghoul V3: \196\144\225\187\149i sang Server th\198\176\225\187\157ng \226\137\16410 ng\198\176\225\187\157i cho 2 Acc ph\225\187\165 v\195\160o" , "Ghoul V3: Hopping to regular server <=10 for Helpers" ), 9 )
return
 
end
 Cb( "GHOUL_V3_HELP" ,true,{ghoulSpot={OO.X,OO.Y,OO.Z},})Iu( "EnablePvp" )
local
 Vi=nil for ap,cI in ipairs(vH)
do
 if cI and cI.Character 
then
 
local
 Og,ZA,F8=wz(cI.Character)if Og and F8 and cI:GetAttribute( "InSafeZone" )~=true and(F8 .Position-OO).Magnitude< 250 
then
 Vi=cI break 
end
 
end
 
end
 if Vi and Vi.Character 
then
 
local
 WJ,sB,yE=wz(Vi.Character)if yE 
then
 cV(DO( "Ghoul V3: \196\144ang h\225\186\161 Acc Help " ..Vi.Name.. "..." , "Ghoul V3: Killing helper " ..Vi.Name))
local
 oM,Rm,TF=Sp()if TF and(TF.Position-yE.Position).Magnitude> 35 
then
 AX(yE.Position+Vector3 .new( 0 , 6 , 0 ),nil, 12 )
else
 uT()if TF 
then
 TF.CFrame=CFrame.new(yE.Position+Vector3 .new( 0 , 5 , 4 ),yE.Position)
end
 Pi(Vi.Character,{})
end
 
end
 
else
 AX(OO,DO( "Ghoul V3: \196\144ang \196\145\225\187\163i 2 Acc Help v\195\160o Sea 2 h\225\187\151 tr\225\187\163..." , "Ghoul V3: Waiting for 2 Helpers at Rose..." ), 9 )
end
 
elseif
 D5== "Ghoul" 
then
 Iu( "EnablePvp" )
local
 qD=nil for I7,A_ in ipairs(WF:GetPlayers())
do
 if A_~=jQ and not Py(A_)and A_.Character and A_:GetAttribute( "InSafeZone" )~=true and A_:GetAttribute( "PvpDisabled" )~=true 
then
 
local
 b6=jQ.Team and A_.Team==jQ.Team and jQ.Team.Name== "Marines" if not b6 and wz(A_.Character)
then
 qD=A_ break 
end
 
end
 
end
 if qD and qD.Character 
then
 
local
 wN,hP,P3=wz(qD.Character)
local
 Vq,r8,lT=Sp()if P3 and lT 
then
 if(lT.Position-P3 .Position).Magnitude> 40 
then
 AX(P3 .Position+Vector3 .new( 0 , 6 , 0 ),DO( "Ghoul V3: \196\144ang h\225\186\161 " ..qD.Name, "Ghoul V3: Killing " ..qD.Name), 14 )
else
 uT()lT.CFrame=CFrame.new(P3 .Position+Vector3 .new( 0 , 6 , 4 ),P3 .Position)Pi(qD.Character,{})
end
 
end
 
elseif
 r1== "MAIN" 
then
 kB(DO( "Ghoul V3: T\195\172m server c\195\179 ng\198\176\225\187\157i ch\198\161i b\225\186\173t PvP" , "Ghoul V3: Finding PvP server" ), 9 )
else
 cV(DO( "Ghoul V3: \196\144ang t\195\172m m\225\187\165c ti\195\170u PvP ngo\195\160i SafeZone..." , "Ghoul V3: Waiting PvP target..." ))task.wait( 2 )
end
 
elseif
 D5== "Fishman" 
then
 
local
 xm,OF,mb=Sp()
local
 yS=mb and Vector3 .new(mb.Position.X, 0 ,mb.Position.Z)or Vector3 .zero 
local
 y4,Qm,rt=fX(nil,yS,DO( "Fishman V3: \196\144ang xoay v\195\178ng 4 v\197\169 kh\195\173 & spam chi\195\170u h\225\186\161 Sea Beast..." , "Fishman V3: Spamming 4-weapon skills on Sea Beast..." ),nil)if y4 
then
 
return
 
elseif
 Qm== "submerged" and rt 
then
 p9(Vector3 .new(rt.X, 85 ,rt.Z),DO( "Fishman V3: Sea Beast \196\145ang l\225\186\183n s\195\162u, \196\145\225\187\163i tr\225\187\147i l\195\170n..." , "Fishman V3: Sea Beast submerged, waiting..." ), 18 )
else
 
local
 DK={Vector3 .new(- 2500 , 65 , 9000 ),Vector3 .new( 3500 , 65 , 15000 ),Vector3 .new(- 7550 , 65 ,- 5200 ),Vector3 .new(- 9200 , 65 ,- 6800 ),}xS.SeaSpotIdx=((xS.SeaSpotIdx or  0 )%#DK)+ 1 AX(DK[xS.SeaSpotIdx],DO( "Fishman V3: Bay ra bi\225\187\131n t\195\172m Sea Beast..." , "Fishman V3: Searching Sea Beast..." ), 45 )task.wait(1.5)
end
 
elseif
 D5== "Skypiea" 
then
 Iu( "EnablePvp" )
local
 _z=nil for I2,Bd in ipairs(WF:GetPlayers())
do
 if Bd~=jQ and Bd.Character and Bd:GetAttribute( "InSafeZone" )~=true and Bd:GetAttribute( "PvpDisabled" )~=true 
then
 
local
 xl=mj(Bd, "Data" , "Race" )
local
 T7=jQ.Team and Bd.Team==jQ.Team and jQ.Team.Name== "Marines" if xl and xl.Value== "Skypiea" and not T7 and wz(Bd.Character)
then
 _z=Bd break 
end
 
end
 
end
 if _z and _z.Character 
then
 
local
 WG,YC,Oc=wz(_z.Character)
local
 NZ,nH,gC=Sp()if Oc and gC 
then
 if(gC.Position-Oc.Position).Magnitude> 40 
then
 AX(Oc.Position+Vector3 .new( 0 , 6 , 0 ),DO( "Skypiea V3: \196\144ang h\225\186\161 " .._z.Name, "Skypiea V3: Killing " .._z.Name), 14 )
else
 uT()gC.CFrame=CFrame.new(Oc.Position+Vector3 .new( 0 , 6 , 4 ),Oc.Position)Pi(_z.Character,{})
end
 
end
 
else
 kB(DO( "Skypiea V3: T\195\172m server c\195\179 ng\198\176\225\187\157i ch\198\161i T\225\187\153c Skypiea" , "Skypiea V3: Finding Skypiea player" ), 9 )
end
 
else
 cV(DO( "\196\144ang l\195\160m nhi\225\187\135m v\225\187\165 V3 cho t\225\187\153c " ..D5 .. "..." , "Running V3 task for " ..D5))task.wait( 2 )
end
 
end
 
end
 
local
 wG,fQ 
do
 
local
 E_= 0 
local
 HR= 0 
local
 fk= 0 
local
 bZ=setmetatable({},{__mode= "k" })
local
 Va=nil 
local
 BH= 0 
local
 y8= 0 
local
 
function
 tC(Re)if not Re 
then
 
return
 
end
 
local
 bM=Re:FindFirstChild( "Stun" )if bM and bM:IsA( "NumberValue" )and bM.Value~= 0 
then
 bM.Value= 0 
end
 
local
 AN=Re:FindFirstChild( "Busy" )if AN and AN:IsA( "BoolValue" )and AN.Value 
then
 AN.Value=false 
end
 
end
 
local
 
function
 PO(UP)tC(UP)OA()
local
 bs=os.clock()if(bs-HR)>=1.2 
then
 HR=bs uj()
end
 if(bs-E_)>=3.2 
then
 E_=bs pcall(
function
()if type(getrenv)== "function" 
then
 
local
 Xv=getrenv()._G and getrenv()._G.OM if type(Xv)== "table" and not Xv.active and type(Xv.setActive)== "function" 
then
 Xv:setActive(true)
end
 
end
 
end
)
local
 Ax=mj(Wu, "Remotes" , "CommE" )if Ax 
then
 pcall(Ax.FireServer,Ax, "Ken" ,true)
end
 
end
 
end
 
local
 
function
 Ac()
return
 rK()or(Xy()and not Td())
end
 wG=
function
(Qo)
local
 mh,Yi,EH=Sp()if not mh or not Yi or not EH 
then
 
return
 
end
 PO(mh)
local
 C9=mj(workspace, "_WorldOrigin" , "Locations" )
local
 Ye=os.clock()if ts[Qo]
then
 wm()
local
 cZ=(Qo== "Human" )and  "Trial of Strength" or  "Trial of Carnage" 
local
 KC=C9 and C9:FindFirstChild(cZ)
local
 zK=(KC and KC:IsA( "BasePart" )and KC.Position)or ts[Qo]
local
 nU=Yi.Health/math.max(Yi.MaxHealth, 1 )if nU<0.38 
then
 fk=math.max(fk,Ye+3.0)
end
 if Ye<fk and nU<0.72 
then
 
local
 lu=Ye*2.4 
local
 zo=zK+Vector3 .new(math.cos(lu)* 24 , 92 ,math.sin(lu)* 24 )p9(zo,DO( "Trial " ..Qo.. ": \196\144ang l\198\161 l\225\187\173ng h\225\187\147i m\195\161u an to\195\160n (" ..math.floor(nU* 100 ).. "% HP)..." , "Trial: Safe air regen..." ), 12 ,nil,
function
()
return
 not Ac()
end
)
return
 
end
 
local
 Ty=workspace:FindFirstChild( "Enemies" )
local
 Ly=nil 
local
 ZI=nil 
local
 pt= 1400 if Ty 
then
 for qM,pg in ipairs(Ty:GetChildren())
do
 
local
 mo,wK,Bs=wz(pg)if mo and wK and Bs and Bs.Position.Y>- 250 
then
 
local
 ki=(Bs.Position-zK).Magnitude 
local
 c5=(Bs.Position-EH.Position).Magnitude 
local
 qW=math.min(ki,c5)if qW< 1400 
then
 
local
 XV=bZ[pg]if XV and Ye<XV 
then
 if not ZI 
then
 ZI=pg 
end
 
elseif
 qW<pt 
then
 pt=qW Ly=pg 
end
 
end
 
end
 
end
 
end
 Ly=Ly or ZI if Ly 
then
 
local
 YD,hr,hx=wz(Ly)
local
 qf,bl,GN=Sp()if YD and hr and hx and GN 
then
 if Va~=Ly 
then
 Va=Ly BH=hr.Health y8=Ye 
elseif
 hr.Health<BH 
then
 BH=hr.Health y8=Ye 
elseif
(Ye-y8)>3.4 and(GN.Position-hx.Position).Magnitude< 65 
then
 bZ[Ly]=Ye+12.0 Va=nil 
end
 
local
 Gm=Ye*3.2 
local
 Cw=hx.Position+Vector3 .new(math.cos(Gm)* 7 , 25 ,math.sin(Gm)* 7 )if(GN.Position-Cw).Magnitude> 52 
then
 p9(Cw,DO( "Trial " ..Qo.. ": \196\144ang \195\161p s\195\161t di\225\187\135t qu\195\161i / Boss..." , "Trial: Engaging mobs..." ), 18 ,nil,
function
()
return
 not Ac()
end
)
else
 p9(Cw,DO( "Trial " ..Qo.. ": \196\144ang di\225\187\135t qu\195\161i an to\195\160n tr\195\170n kh\195\180ng..." , "Trial: Clearing mobs safely..." ), 30 )
local
 eA=hw(hx.Position,nil, 340 ,zK, 900 )Pi(Ly,eA)
end
 
end
 
else
 
local
 mC=zK+Vector3 .new( 0 , 40 , 0 )p9(mC,DO( "Trial " ..Qo.. ": Treo tr\195\170n kh\195\180ng \196\145\225\187\163i \196\145\225\187\163t qu\195\161i ti\225\186\191p theo..." , "Trial: Hovering for next wave..." ), 16 ,nil,
function
()
return
 not Ac()
end
)
end
 
return
 
end
 if Qo== "Cyborg" 
then
 
local
 I4=mj(workspace, "Map" , "CyborgTrial" )
local
 xe=I4 and I4:FindFirstChild( "Roof" ,true)
local
 SA=C9 and C9:FindFirstChild( "Trial of the Machine" )
local
 aa=(xe and xe:IsA( "BasePart" )and(xe.Position+Vector3 .new( 0 , 88 , 0 )))or(I4 and(I4:GetPivot().Position+Vector3 .new( 0 , 105 , 0 )))or(SA and SA:IsA( "BasePart" )and(SA.Position+Vector3 .new( 0 , 118 , 0 )))or Vector3 .new(EH.Position.X,math.max(EH.Position.Y+ 95 , 10110 ),EH.Position.Z)
local
 tB=Ye*1.35 
local
 YP=aa+Vector3 .new(math.cos(tB)* 6 , 0 ,math.sin(tB)* 6 )p9(YP,DO( "Trial Cyborg: \196\144ang kho\195\161 l\198\161 l\225\187\173ng tr\195\170n cao n\195\169 bom an to\195\160n 100%..." , "Trial Cyborg: Locked high above roof dodging bombs..." ), 10 ,nil,
function
()
return
 not Ac()
end
)
return
 
end
 if Qo== "Skypiea" 
then
 
local
 ar=mj(workspace, "Map" , "SkyTrial" )
local
 S3=mj(workspace, "Map" , "SkyTrial" , "Model" , "FinishPart" )or(ar and ar:FindFirstChild( "FinishPart" ,true))if S3 and S3:IsA( "BasePart" )
then
 
local
 d5=S3 .Position+Vector3 .new( 0 ,2.2, 0 )if p9(d5,DO( "Trial Skypiea: \196\144ang bay kh\195\180ng tr\225\187\141ng l\225\187\177c t\225\187\155i \196\145\195\173ch..." , "Trial Skypiea: Flying zero-G to FinishPart..." ),4.5,nil,
function
()
return
 not Ac()
end
)
then
 
local
 WN,xC,eS=Sp()if eS and type(firetouchinterest)== "function" 
then
 pcall(firetouchinterest,eS,S3, 0 )task.wait()pcall(firetouchinterest,eS,S3, 1 )
end
 
end
 
else
 
local
 Fo=C9 and C9:FindFirstChild( "Trial of the King" )
local
 xx=(Fo and Fo:IsA( "BasePart" )and(Fo.Position+Vector3 .new( 0 , 25 , 0 )))or Vector3 .new(EH.Position.X,math.max(EH.Position.Y, 10020 ),EH.Position.Z)p9(xx,DO( "Trial Skypiea: Gi\225\187\175 kh\195\180ng tr\225\187\141ng l\225\187\177c \196\145\225\187\163i t\225\186\163i \196\145\195\173ch..." , "Trial Skypiea: Holding air for FinishPart..." ), 8 )
end
 
return
 
end
 if Qo== "Mink" 
then
 
local
 ZS=C9 and C9:FindFirstChild( "Trial of Speed" )
local
 So=(ZS and ZS:IsA( "BasePart" )and ZS.Position)or EH.Position 
local
 cG=mj(workspace, "Map" , "MinkTrial" )
local
 Pu=(cG and cG:FindFirstChild( "FinishPart" ,true))if not(Pu and Pu:IsA( "BasePart" ))
then
 
local
 hS=workspace:FindFirstChild( "StartPoint" )or(cG and cG:FindFirstChild( "StartPoint" ,true))if hS and hS:IsA( "BasePart" )and(hS.Position-So).Magnitude< 1600 
then
 Pu=hS 
end
 
end
 if not(Pu and Pu:IsA( "BasePart" ))
then
 
local
 nI=mj(workspace, "Map" , "MinkTrial" , "Ceiling" )or(cG and cG:FindFirstChild( "Ceiling" ,true))if nI and nI:IsA( "BasePart" )
then
 Pu=nI 
end
 
end
 if Pu and Pu:IsA( "BasePart" )
then
 
local
 Xu=(Pu.Name== "Ceiling" )
local
 Ey=Xu and Vector3 .new( 0 ,- 5 , 0 )or Vector3 .new( 0 , 2 , 0 )if p9(Pu.Position+Ey,DO( "Trial Mink: \196\144ang l\198\176\225\187\155t xuy\195\170n m\195\170 cung t\225\187\155i \196\145\195\173ch..." , "Trial Mink: Moving zero-G to maze goal..." ),4.5,nil,
function
()
return
 not Ac()
end
)and not Xu 
then
 
local
 FY,sU,jX=Sp()if jX and type(firetouchinterest)== "function" 
then
 pcall(firetouchinterest,jX,Pu, 0 )task.wait()pcall(firetouchinterest,jX,Pu, 1 )
end
 
end
 
else
 p9(So+Vector3 .new( 0 , 8 , 0 ),DO( "Trial Mink: \196\144ang \196\145\225\187\163i t\225\186\163i \196\145i\225\187\131m \196\145\195\173ch m\195\170 cung..." , "Trial Mink: Waiting maze goal..." ), 8 )
end
 
return
 
end
 if Qo== "Fishman" 
then
 wm()
local
 ho=C9 and C9:FindFirstChild( "Trial of Water" )
local
 sP=(ho and ho:IsA( "BasePart" )and Vector3 .new(ho.Position.X,lV.Y,ho.Position.Z))or lV 
local
 F4,H2,KM=fX(nil,sP,DO( "Trial Fishman: \196\144ang xoay v\195\178ng 4 v\197\169 kh\195\173 & spam chi\195\170u di\225\187\135t Sea Beast..." , "Trial Fishman: Rotating 4 weapons & spamming skills on Sea Beast..." ),
function
()
return
 not Ac()
end
)if F4 
then
 
return
 
end
 
local
 jF=(H2== "submerged" and KM)and Vector3 .new(KM.X,lV.Y+ 84 ,KM.Z)or Vector3 .new(sP.X,lV.Y+ 84 ,sP.Z)
local
 zC=(H2== "submerged" )and DO( "Trial Fishman: Sea Beast \196\145ang l\225\186\183n s\195\162u, \196\145\225\187\163i tr\225\187\147i l\195\170n m\225\186\183t n\198\176\225\187\155c..." , "Trial Fishman: Sea Beast submerged, waiting resurface..." )or DO( "Trial Fishman: \196\144ang \196\145\225\187\163i Sea Beast xu\225\186\165t hi\225\187\135n..." , "Trial Fishman: Waiting for Sea Beast spawn..." )p9(jF,zC, 15 ,nil,
function
()
return
 not Ac()
end
)
end
 
end
 
local
 Cn= 0 fQ=
function
()Cb( "PVP_FIGHT" ,true)
local
 Sv,bG,F1=Sp()if not Sv or not F1 
then
 
return
 
end
 PO(Sv)wm()if(os.clock()-Cn)>=4.0 
then
 Cn=os.clock()task.spawn(Iu, "EnablePvp" )
end
 
local
 My=G9()
local
 Q7=(My and My:IsA( "BasePart" )and My.Position)or AB 
local
 aT=(My and My:IsA( "BasePart" )and(My.Size.Magnitude/ 2 ))or  175 
local
 mY,C1=nil,math.huge 
local
 SW,Ea=nil,math.huge for vr,Hj in ipairs(WF:GetPlayers())
do
 if Hj~=jQ and Hj.Character and not Hj.Character:FindFirstChildOfClass( "ForceField" )
then
 
local
 N_,AE,Yz=wz(Hj.Character)if N_ and AE and Yz and cm(Yz.Position)
then
 
local
 sI=kS(bT,Hj.Name,Hj.DisplayName)
local
 XQ=kS(ua,Hj.Name,Hj.DisplayName)
local
 Kz=(not sI)and(not XQ)
local
 j9=AE.Health/math.max(AE.MaxHealth, 1 )
local
 s_=((Yz.Position-F1 .Position).Magnitude/ 2000 )
local
 TX=j9+s_ if Kz 
then
 if TX<C1 
then
 C1=TX mY=Hj 
end
 
elseif
(not sI)or not(ry.Help and ry.Help.Reset)
then
 if TX<Ea 
then
 Ea=TX SW=Hj 
end
 
end
 
end
 
end
 
end
 
local
 m6=mY or SW 
local
 Nd=(mY~=nil)if m6 and m6 .Character 
then
 JZ(m6,Nd,Q7,aT,
function
()
return
 not sj()
end
)
return
 
end
 uT()cV(DO( "V\195\178ng PvP: \196\144ang \196\145\225\187\163i 2 Acc Help Reset / ho\195\160n t\225\186\165t v\195\178ng \196\145\225\186\165u..." , "PvP Arena: Waiting Helpers reset / round end..." ))
end
 
end
 
local
 hd 
do
 
local
 eO=Vector3 .new(- 9515 , 172 , 5785 )
local
 l9=Vector3 .new(- 2077 , 70 ,- 12320 )
local
 yt=Vector3 .new(-5075.509,314.515,-3150.022)
local
 I1={bone={Label= "Bone" ,Islands={ "Haunted Castle" },Center=eO,AllMobs={ "Posessed Mummy" , "Demonic Soul" , "Living Zombie" , "Reborn Skeleton" },QuestSet={HauntedQuest1=true,HauntedQuest2=true},Quests={{Quest= "HauntedQuest2" ,Index= 2 ,Mob= "Posessed Mummy" ,LevelReq= 2050 ,Giver= "Haunted Castle Quest Giver 2" ,Fallback=Vector3 .new(-9516.9,172.1,6078.5)},{Quest= "HauntedQuest2" ,Index= 1 ,Mob= "Demonic Soul" ,LevelReq= 2025 ,Giver= "Haunted Castle Quest Giver 2" ,Fallback=Vector3 .new(-9516.9,172.1,6078.5)},{Quest= "HauntedQuest1" ,Index= 2 ,Mob= "Living Zombie" ,LevelReq= 2000 ,Giver= "Haunted Castle Quest Giver 1" ,Fallback=Vector3 .new(-9479.2,141.2,5566.1)},{Quest= "HauntedQuest1" ,Index= 1 ,Mob= "Reborn Skeleton" ,LevelReq= 1975 ,Giver= "Haunted Castle Quest Giver 1" ,Fallback=Vector3 .new(-9479.2,141.2,5566.1)},},},cake={Label= "Cake" ,Islands={ "CakeLoaf" , "Sea of Treats" , "Chocolate" , "Candy" , "IceCream" , "Peanut" },Center=l9,AllMobs={ "Head Baker" , "Baking Staff" , "Cake Guard" , "Cookie Crafter" },QuestSet={CakeQuest1=true,CakeQuest2=true},Quests={{Quest= "CakeQuest2" ,Index= 2 ,Mob= "Head Baker" ,LevelReq= 2275 ,Giver= "Cake Quest Giver 2" ,Fallback=Vector3 .new(-1927.9,37.8,-12842.5)},{Quest= "CakeQuest2" ,Index= 1 ,Mob= "Baking Staff" ,LevelReq= 2250 ,Giver= "Cake Quest Giver 2" ,Fallback=Vector3 .new(-1927.9,37.8,-12842.5)},{Quest= "CakeQuest1" ,Index= 2 ,Mob= "Cake Guard" ,LevelReq= 2225 ,Giver= "Cake Quest Giver 1" ,Fallback=Vector3 .new(-2021.3,37.8,-12028.7)},{Quest= "CakeQuest1" ,Index= 1 ,Mob= "Cookie Crafter" ,LevelReq= 2200 ,Giver= "Cake Quest Giver 1" ,Fallback=Vector3 .new(-2021.3,37.8,-12028.7)},},},}
local
 _d= 0 
local
 vI= 0 
local
 Bm= 0 
local
 xf={}
local
 vt= 0
-- Reuse the original attack path, not the alternate tool RemoteEvent.
local function trainOldAttack(target,groupMobs)
    local hum=target and target:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health<=0 then return end
    -- Hard cap for training only, shared across targets and farm slices.
    local now=os.clock()
    if now-(xS.TrainLastAttackAt or -math.huge)<0.20 then return end
    xS.TrainLastAttackAt=now
    xS.TrainDiagStage="old_attack"
    local health=hum.Health
    local hit=Pi(target,groupMobs)
    xS.TrainDiagStage="attack_returned"
    if hit then return target,health end
end
local
 
function
 hC()
local
 sT,vF,Hg=Sp()if not Hg 
then
 
return
 false 
end
 for nZ,EM in ipairs(WF:GetPlayers())
do
 if not Py(EM)and EM.Character 
then
 
local
 Vp=EM.Character:FindFirstChild( "HumanoidRootPart" )if Vp and(Vp.Position-Hg.Position).Magnitude<= 500 
then
 
return
 true,EM.Name 
end
 
end
 
end
 
return
 false 
end
 
local
 
function
 CP()
local
 b4,_w=pcall(
function
()
local
 dc=Xa(mj(Wu, "GuideModule" , "GuideData" ))
return
 dc and type(dc.Data)== "table" and dc.Data.QuestData or nil 
end
)if b4 and type(_w)== "table" and type(_w.InternalQuestName)== "string" and _w.InternalQuestName~= "" 
then
 
local
 RX= "" if type(_w.Info)== "table" 
then
 if type(_w.Info.Task)== "table" 
then
 for Hw in pairs(_w.Info.Task)
do
 if type(Hw)== "string" and Hw~= "" 
then
 RX=Hw break 
end
 
end
 
end
 if RX== "" 
then
 RX=tostring(_w.Info.Name or  "" )
end
 
end
 
return
 true,_w.InternalQuestName,RX 
end
 
local
 kt=mj(jQ, "PlayerGui" , "Main" , "Quest" )if kt and kt.Visible 
then
 
local
 Il=mj(kt, "Container" , "QuestTitle" , "Title" )or kt:FindFirstChild( "Title" ,true)
local
 px=(Il and Il:IsA( "TextLabel" ))and tostring(Il.Text or  "" )or  "" 
return
 true,nil,px 
end
 
return
 false,nil, "" 
end
 
local
 
function
 ZZ(Yw,Nb)if type(Yw)~= "string" or Yw== "" or type(Nb)~= "string" or Nb== "" 
then
 
return
 false 
end
 if Yw==Nb or string.find(Yw,Nb, 1 ,true)
then
 
return
 true 
end
 
local
 Rw=string.lower(Yw)
local
 i_=string.lower(Nb)if string.find(Rw,i_, 1 ,true)
then
 
return
 true 
end
 if string.sub(i_,- 1 )== "y" 
then
 
local
 zf=string.sub(i_, 1 ,- 2 ).. "ies" if string.find(Rw,zf, 1 ,true)
then
 
return
 true 
end
 
end
 
return
 false 
end
 
local
 Bj={}
local
 
function
 z_(cz,nl,rm)for zE,iy in ipairs({workspace:FindFirstChild( "NPCs" ),Wu:FindFirstChild( "NPCs" )})
do
 
local
 cq=iy and iy:FindFirstChild(cz)if cq 
then
 
local
 jG,Lg=pcall(cq.GetPivot,cq)if jG and typeof(Lg)== "CFrame" 
then
 Bj[nl]=Lg.Position 
return
 Lg.Position 
end
 
end
 
end
 pcall(
function
()
local
 M9=Xa(Wu:FindFirstChild( "GuideModule" ))
local
 rQ=M9 and type(M9 .Data)== "table" and M9 .Data.NPCList if type(rQ)== "table" 
then
 for Q_,uo in pairs(rQ)
do
 if type(uo)== "table" and typeof(uo.Position)== "Vector3" 
then
 if uo.InternalQuestName==nl or uo.NPCName==cz 
then
 Bj[nl]=uo.Position 
end
 
end
 
end
 
end
 
end
)
return
 Bj[nl]or rm 
end
 
 Bj._mAt=0 Bj._wasTf=false Bj._rM=
function(QA,tP)
    local now=os.clock()
    local point=tP or (QA and QA.Center)
    if Bj._streamBusy or typeof(point)~="Vector3" then return end
    if Bj._streamPoint==point and now-(Bj._mAt or 0)<20 then return end
    if now-(Bj._mAt or 0)<3 then return end
    local _,_,root=Sp()
    if QA and (not root or (root.Position-point).Magnitude>1400) then return end
    Bj._mAt=now
    Bj._streamPoint=point
    pcall(function()
        if jQ.ReplicationFocus~=nil then jQ.ReplicationFocus=nil end
        local ps=jQ:FindFirstChild("PlayerScripts")
        local lod=ps and ps:FindFirstChild("NewIslandLOD")
        if lod and lod:IsA("LocalScript") and lod.Disabled then lod.Disabled=false end
    end)
    if type(jQ.RequestStreamAroundAsync)=="function" then
        local ticket={}
        Bj._streamBusy=ticket
        ticket.thread=task.spawn(function()
            pcall(jQ.RequestStreamAroundAsync,jQ,point,3)
            if Bj._streamBusy==ticket then Bj._streamBusy=false end
        end)
        task.delay(12,function()
            if Bj._streamBusy==ticket and type(task.cancel)=="function" then
                if pcall(task.cancel,ticket.thread) then Bj._streamBusy=false end
            end
        end)
    end
    -- Do not move whole island models out of MapStash while training.
end

local
 
function
 dd()if not Td()
then
 
return
 false 
end
 uT()cV(DO( "\196\144ang r\225\187\157i \196\144\225\187\129n Th\225\187\157i Gian v\225\187\129 \196\145\225\186\163o ch\195\173nh \196\145\225\187\131 Train V4..." , "Exiting Temple of Time to mainland for V4 Training..." ))
local
 J0=Iu( "requestEntrance" ,yt)
local
 au,g3,fn=Sp()if typeof(J0)== "Vector3" and fn 
then
 fn.CFrame=CFrame.new(J0)
end
 task.wait(1.0)pcall(jQ.RemoveTag,jQ, "Teleporting" )Bj._mAt= 0 Bj._rM(nil,yt)if Td()and g3 and g3 .Health> 0 
then
 g3 .Health= 0 task.wait(4.2)
end
 
return
 true 
end
 
local
 
function
 Ts()
local
 o9=Sp()if not o9 
then
 
return
 true 
end
 
local
 TQ=o9:FindFirstChild( "RaceEnergy" )
local
 Ei=o9:FindFirstChild( "RaceTransformed" )if TQ and TQ.Value>= 1 and(not Ei or not Ei.Value)and(os.clock()-_d> 4 )
then
 
return
 true 
end
 if ry.HopNear and(not Ei or not Ei.Value)and hC()
then
 
return
 true 
end
 
return
 false 
end
 
local
 
function
 iT(QA)
local
 VR=tonumber(GE( "Level" ))or  2600 
local
 go,Pv,jZ=CP()if go 
then
 
local
 Or=nil if not Pv or QA.QuestSet[Pv]
then
 for lr,S7 in ipairs(QA.Quests)
do
 if ZZ(jZ,S7 .Mob)
then
 Or=S7 .Mob break 
end
 
end
 
end
 if Or 
then
 
return
 Or,false 
end
 Iu( "AbandonQuest" )task.wait(0.35)
end
 if os.clock()<vt 
then
 
return
 nil,false 
end
 
local
 EU=nil for bF,se in ipairs(QA.Quests)
do
 if VR>=se.LevelReq and q3({[se.Mob]=true})
then
 EU=se break 
end
 
end
 if not EU 
then
 for mn,iv in ipairs(QA.Quests)
do
 if VR>=iv.LevelReq 
then
 EU=iv break 
end
 
end
 
end
 if not EU 
then
 vt=os.clock()+ 60 
return
 nil,false 
end
 
local
 Vj,ku,zd=Sp()if zd and(zd.Position-QA.Center).Magnitude> 1400 
then
 AX(QA.Center+Vector3 .new( 0 , 35 , 0 ),DO( "\196\144ang bay t\225\187\155i b\195\163i Train V4 (" ..QA.Label.. ")..." , "Flying to " ..QA.Label.. " area..." ), 60 )
end
 
local
 Az=z_(EU.Giver,EU.Quest,EU.Fallback)if p9(Az+Vector3 .new( 0 , 5 , 0 ),DO( "\196\144ang nh\225\186\173n nhi\225\187\135m v\225\187\165 " ..EU.Mob.. " (" ..QA.Label.. ")..." , "Taking " ..EU.Mob.. " quest..." ), 7 ,nil,nil,false)
then
 task.wait(0.2)Iu( "StartQuest" ,EU.Quest,EU.Index)task.wait(0.3)
local
 y9=CP()
local
 KG=EU.Quest..tostring(EU.Index)if y9 
then
 xf[KG]= 0 
return
 EU.Mob,true 
else
 xf[KG]=(xf[KG]or  0 )+ 1 if xf[KG]>= 3 
then
 xf[KG]= 0 vt=os.clock()+ 45 
end
 
end
 
end
 
return
 EU.Mob,false 
end
 hd=
function
()if ZR()~= "Sea3" 
then
 cV(DO( "\196\144ang qua Sea 3 \196\145\225\187\131 Train T\225\187\153c V4..." , "Traveling to Sea 3 for V4 Training..." ))HZ( "Sea3" )task.wait( 10 )
return
 
end
 if xS.Phase~="TRAINING" then Cb("TRAINING",false) end
 xS.TrainDiagStage="train_check"
 if dd()
then
 
return
 
end
local
 uk=Sp()
local
 Yb=uk and uk:FindFirstChild( "RaceTransformed" )and uk.RaceTransformed.Value==true if Yb 
then
 if not Bj._wasTf then
    Bj._wasTf=true xS.TrainDiagStage="v4_started" uT() task.wait(1.8) return
 end
elseif
 Bj._wasTf 
then
 Bj._wasTf=false xS.TrainDiagStage="v4_ended" uT() task.wait(1.2) vy() return
end
 if ry.HopNear and not Yb 
then
 
local
 UR,Tg=hC()if UR 
then
 kB(DO( "C\195\179 ng\198\176\225\187\157i l\225\186\161 g\225\186\167n <500 studs (" ..tostring(Tg).. ")" , "Player within 500 studs (" ..tostring(Tg).. ")" ), 9 ,false)
return
 
end
 
end
 if(xS.UpgradeCode== 2 or xS.UpgradeCode== 4 or xS.UpgradeCode== 7 )
then
 
local
 X2=tonumber(GE( "Fragments" ))or  0 if X2>=(xS.UpgradePrice or  0 )
then
 
local
 qJ=xS.UpgradeCode 
local
 H_=xS.UpgradePrice or  0 cV(DO( "\196\144ang mua n\195\162ng c\225\186\165p V4 (" ..tostring(H_).. " Fragments)..." , "Buying V4 Upgrade..." ))Iu( "UpgradeRace" , "Buy" )task.wait( 1 )vy()if xS.UpgradeCode~=qJ 
then
 
local
 cQ=math.clamp(tonumber(ry.Main and ry.Main.Tier)or  6 , 1 , 6 )
local
 cK=(xS.UpgradeCode== 5 and xS.GearCount>= 4 )or(xS.CurrentTier>=cQ)if not cK 
then
 
local
 An=tostring(GE( "Race" )or  "" )tJ( "\240\159\148\165 \196\144\195\163 Train Xong & Mua N\195\162ng C\225\186\165p V4!" , "\196\144\195\163 ho\195\160n th\195\160nh l\198\176\225\187\163t luy\225\187\135n t\225\187\153c v\195\160 mua n\195\162ng c\225\186\165p (" ..tostring(H_).. " Frag) cho **" ..An.. "** \226\128\148 s\225\186\181n s\195\160ng b\198\176\225\187\155c ti\225\186\191p theo!" , 15105570 , "train_buy_" ..An.. "_" ..tostring(qJ).. "_t" ..tostring(xS.CurrentTier))
end
 
end
 
return
 
end
 
end
 
local
 AQ=Sp()if AQ 
then
 
local
 bk=AQ:FindFirstChild( "RaceEnergy" )
local
 tt=AQ:FindFirstChild( "RaceTransformed" )if bk and bk.Value>= 1 and(not tt or not tt.Value)and(os.clock()-_d> 4 )
then
 _d=os.clock()cV(DO( "Thanh n\225\187\153 \196\145\225\186\167y! \196\144ang b\225\186\173t th\225\187\169c t\225\187\137nh T\225\187\153c V4 \196\145\225\187\131 t\195\173nh l\198\176\225\187\163t Train..." , "Activating Race V4 Awakening!" ))uT()
 xS.TrainDiagStage="v4_activation"
 wm()
 local deadline=os.clock()+1.8
 repeat task.wait(0.1) until not q4() or not ry.Enabled or jQ.Character~=AQ or (tt and tt.Value==true) or os.clock()>=deadline
 task.wait(1.2)
 return
end
 
end
 
local
 KW=(string.lower(tostring(ry.trainingAreas or  "Bone" ))== "cake" )
local
 JP=KW and I1 .cake or I1 .bone
 -- Let Roblox stream naturally during the farm; keep the exit-temple streaming path.
 if Bj._lastTrainArea~=JP then
     Bj._lastTrainArea=JP
     Bj._mAt=0
 end
 if trainGroup:prepare(JP.Center,trainGroup.boss) then
    local names,seen={},{}
    for mob in pairs(trainGroup.members) do
        if not seen[mob.Name] then seen[mob.Name]=true names[#names+1]=mob.Name end
    end
    X5(names,JP.Center,DO("Train V4: group 4", "Training V4: finishing group"),Ts,trainOldAttack)
    return
 end
 if KW 
then
 
local
 WC=pu({[ "Dough King" ]=true,[ "Cake Prince" ]=true})if WC 
then
 X5({WC.Name},l9,DO( "Train V4 (Cake): \196\144ang h\225\186\161 " ..WC.Name.. " l\225\186\165y 1.000 Frag..." , "Killing " ..WC.Name),Ts,trainOldAttack)
return
 
end
 if os.clock()-Bm> 12 
then
 Bm=os.clock()
local
 PD=tostring(Iu( "CakePrinceSpawner" ,true)or  "" )if string.find(PD, "open the portal" , 1 ,true)or tonumber(string.match(PD, "(%d+)" ))== 0 
then
 Iu( "CakePrinceSpawner" )
end
 
end
 
else
 
local
 b9=(xS.UpgradeCode== 2 or xS.UpgradeCode== 4 or xS.UpgradeCode== 7 )and((tonumber(GE( "Fragments" ))or  0 )<(xS.UpgradePrice or  0 ))if b9 and os.clock()-vI> 15 and H3( "Bones" )>= 50 
then
 vI=os.clock()Iu( "Bones" , "Buy" , 1 , 1 )
end
 
end
 
local
 iV=iT(JP)if iV and q3({[iV]=true})
then
 X5({iV},JP.Center,DO( "\196\144ang Train V4 (" ..JP.Label.. "): \196\144\195\161nh " ..iV.. "..." , "Training V4 (" ..JP.Label.. "): " ..iV),Ts,trainOldAttack)
else
 X5(JP.AllMobs,JP.Center,DO( "\196\144ang Train V4 & c\195\160y n\225\187\153 khu " ..JP.Label.. "..." , "Training V4 at " ..JP.Label.. "..." ),Ts,trainOldAttack)
end
 
end
 
end
 
local
 Fh= 0 
local
 jq= 0 
local
 
function
 QC(pj)pj=type(pj)== "table" and pj or(l3(Bt)or{})if hs(ua)
then
 
return
 pj[DS(jQ.Name)]==true 
end
 for dw,NN in ipairs(ua)
do
 
local
 MQ=DS(NN)if MQ~= "" and not pj[MQ]
then
 
return
 false 
end
 
end
 
return
 true 
end
 
local
 
function
 NM()if#ua<= 1 
then
 
return
 true 
end
 
local
 Nw=l3(Bt)or{}for Dd,QE in ipairs(ua)
do
 
local
 Pa=DS(QE)if not Nw[Pa]
then
 
return
 Pa==DS(jQ.Name)or Pa==DS(jQ.DisplayName)
end
 
end
 
return
 true 
end
 
local
 
function
 dj()if#bT== 0 
then
 
return
  0 , 0 
end
 
local
 MX=math.min( 2 ,#bT)
local
 mH=#WO(MX)
return
 math.max( 0 ,MX-mH),mH 
end
 
local
 
function
 lK()if not NM()
then
 cV(DO( "\196\144ang \196\145\225\187\163i Acc Main tr\198\176\225\187\155c trong danh s\195\161ch ho\195\160n t\225\186\165t Tier..." , "Waiting for earlier Main.Account to finish..." ))task.wait( 3 )
return
 
end
 if not jQ.Team 
then
 cV(DO( "\196\144ang t\225\187\177 ch\225\187\141n \196\145\225\187\153i " ..ry.Team.. "..." , "Selecting team " ..ry.Team.. "..." ))ow(ry.Team,false)if not jQ.Team 
then
 task.wait(0.35)
return
 
end
 
end
 if not jQ:FindFirstChild( "Data" )or not Sp()
then
 cV(DO( "\196\144\195\163 v\195\160o \196\145\225\187\153i " ..tostring(jQ.Team.Name).. ", \196\145ang \196\145\225\187\163i nh\195\162n v\225\186\173t spawn..." , "Team joined, waiting for character spawn..." ))task.wait(0.35)
return
 
end
 if string.find(tostring(xS.Status), "v\195\160o \196\145\225\187\153i" , 1 ,true)or string.find(tostring(xS.Status), "ch\225\187\141n \196\145\225\187\153i" , 1 ,true)or string.find(tostring(xS.Status), "Joining team" , 1 ,true)or string.find(tostring(xS.Status), "Selecting team" , 1 ,true)
then
 cV(DO( "\196\144\195\163 v\195\160o \196\145\225\187\153i " ..tostring(jQ.Team.Name).. " \226\128\148 \196\144ang ki\225\187\131m tra ti\225\186\191n \196\145\225\187\153 T\225\187\153c V4..." , "Team ready \226\128\148 Checking Race V4 progress..." ))
end
 
local
 u2=l3(z0)or{}if u2 .Active==true and(math.abs(os.time()-(tonumber(u2 .UpdatedAt)or  0 ))< 600 )
then
 if ZR()== "Sea3" and(not Vv())and hl()and#WF:GetPlayers()<=_M 
then
 Qr(z0,{Active=false})cV(DO( "\196\144\195\163 v\195\160o \196\145\195\186ng Server th\198\176\225\187\157ng Full Moon (\226\137\16410 ng\198\176\225\187\157i)! (" ..A7().. ")" , "Arrived in regular Full Moon server (<=10 players)!" ))
elseif
 ZR()== "Sea3" 
then
 kB(DO( "T\195\172m Server th\198\176\225\187\157ng Full Moon (" ..A7().. ")" , "Finding regular Full Moon server" ), 9 ,true)
return
 
else
 Qr(z0,{Active=false})
end
 
end
 if not qi()
then
 if ry.AutoUpgradeRace 
then
 hk()
else
 cV(DO( "Ch\198\176a c\195\179 T\225\187\153c V3 (h\195\163y b\225\186\173t AutoUpgradeRace)!" , "Missing Race V3 (enable AutoUpgradeRace)!" ))task.wait( 3 )
end
 
return
 
end
 
local
 gn=tostring(GE( "Race" )or  "" )if gn== "Draco" 
then
 uT()cV(DO( "T\225\187\153c Draco n\195\162ng V4 t\225\186\161i \196\144\225\186\163o Ti\225\187\129n S\225\187\173 (kh\195\180ng d\195\185ng \196\144\225\187\129n Th\225\187\157i Gian)!" , "Draco upgrades V4 at Prehistoric Island!" ))task.wait( 4 )
return
 
end
 if ZR()~= "Sea3" 
then
 cV(DO( "\196\144\195\163 c\195\179 V3! \196\144ang qua Sea 3..." , "Race V3 ready! Traveling to Sea 3..." ))Cb( "HOPPING" ,false)HZ( "Sea3" )task.wait( 10 )
return
 
end
 
local
 Om=sj()or rK()or(Xy()and not Td())
local
 fhWait=(xS.Phase== "TRAINING" )and  14 or  4 if(not Om)and(os.clock()-Fh>fhWait)
then
 Fh=os.clock()vy()
end
 if not xS.LeverPulled 
then
 if ry.AutoUpgradeRace 
then
 uA()
else
 cV(DO( "Ch\198\176a G\225\186\161t C\225\186\167n \196\144\225\187\129n Th\225\187\157i Gian (b\225\186\173t AutoUpgradeRace)!" , "Temple Lever not pulled!" ))task.wait( 3 )
end
 
return
 
end
 
local
 r_=math.clamp(tonumber(ry.Main and ry.Main.Tier)or  6 , 1 , 6 )
local
 c7=(xS.UpgradeCode== 5 and xS.GearCount>= 4 )or(xS.StatusSynced and xS.CurrentTier>=r_)if c7 
then
 vy()
local
 IP=l3(Bt)or{}
local
 l5=DS(jQ.Name)
local
 a6=DS(jQ.DisplayName)
local
 HE=l5 .. ":" ..DS(gn)IP[l5]=true if a6~= "" 
then
 IP[a6]=true 
end
 IP[HE]=true Qr(Bt,IP)
local
 Nk=tostring(xS.GearDetailText or ry.Main.Gear or  "A-B-A" )tJ( "\240\159\143\134 \196\144\195\163 Up Full Gear T\225\187\153c V4 \226\128\148 T\225\187\177 \196\144\225\187\153ng D\225\187\171ng!" , "T\195\160i kho\225\186\163n **" ..jQ.Name.. "** \196\145\195\163 n\195\162ng **Full Gear** (**" ..tostring(xS.GearCount).. "/4 Gear** \226\128\162 `" ..Nk.. "` \226\128\162 **Tier V4 " ..tostring(xS.CurrentTier).. "/" ..tostring(r_).. "**) cho t\225\187\153c **" ..tostring(gn).. "**!\010\240\159\155\145 Script \196\145\195\163 **t\225\187\177 \196\145\225\187\153ng d\225\187\171ng** ho\195\160n t\225\186\165t." , 3066993 , "full_gear_" ..l5 .. "_" ..DS(gn).. "_t" ..tostring(r_))
local
 Pp=QC(IP)uT()Qr(z0,{Active=false})
local
 pl=DO( "\240\159\143\134 \196\144\195\131 UP FULL GEAR " ..tostring(gn).. " V4 (" ..tostring(xS.GearCount).. "/4 Gear \226\128\162 Tier " ..tostring(xS.CurrentTier).. "/" ..tostring(r_).. ") \226\128\148 \196\144\195\131 T\225\187\176 \196\144\225\187\152NG D\225\187\170NG!" , "\240\159\143\134 FULL GEAR " ..tostring(gn).. " V4 (" ..tostring(xS.GearCount).. "/4 Gears \226\128\162 Tier " ..tostring(xS.CurrentTier).. "/" ..tostring(r_).. ") \226\128\148 AUTO STOPPED!" )xS.CompletedStopMsg=pl xS.AutoStoppedByFullGear=true xS.AutoStoppedAtRace=tostring(gn or  "" )ry._AutoStoppedMain={Active=true,Race=tostring(gn or  "" ),}cV(pl)Cb( "DONE" ,false,{allMainsDone=Pp,fullGearStop=true,completedRace=gn,})ry.Enabled=false Mt.EnableKaitunToggle.Set(false,false)Qr(pX,ry)x1(false)
return
 
end
 
local
 H5=tostring(GE( "Race" )or  "" )if sj()
then
 xS.TrialStarted=false xS.DoneAt=nil fQ()Fh= 0 
return
 
end
 if rK()or(Xy()and not Td())
then
 xS.TrialStarted=true Cb( "TRIAL_ACTIVE" ,true)wG(H5)
return
 
end
 if xS.DoneAt and os.clock()-xS.DoneAt< 75 and Td()
then
 if os.clock()-Fh>2.2 
then
 Fh=os.clock()vy()if xS.UpgradeCode~=nil and xS.UpgradeCode~= 0 
then
 xS.DoneAt=nil 
return
 
end
 
end
 uT()Cb( "PVP_FIGHT" ,true)cV(DO( "\196\144\195\163 xong \225\186\163i Trial! \196\144ang \196\145\225\187\163i m\225\187\159 v\195\178ng PvP..." , "Trial complete! Waiting for PvP round..." ))task.wait(0.4)
return
 
end
 if xS.DoorNeedClockAt and(os.clock()-xS.DoorNeedClockAt< 12 )
then
 xS.DoorNeedClockAt=nil vy()
end
 if xS.DoorNeedTrainAt and(os.clock()-xS.DoorNeedTrainAt< 15 )
then
 xS.DoorNeedTrainAt=nil vy()if xS.UpgradeCode==nil or xS.UpgradeCode== 0 
then
 xS.UpgradeCode= 1 
end
 
end
 if xS.CountAt and(os.clock()-xS.CountAt< 15 )and Td()
then
 Cb( "TRIAL_ACTIVE" ,true)
local
 rU=BR(H5)
local
 B1,h3,_T=Sp()if rU and _T and(_T.Position-rU).Magnitude>3.5 
then
 AX(rU,DO( "\196\144ang \196\145\225\186\191m ng\198\176\225\187\163c v\195\160o \225\186\163i Trial, kh\195\179a s\195\161t c\225\187\173a " ..H5 .. "..." , "Countdown active, locking at " ..H5 .. " Door..." ),2.0)
else
 uT()cV(DO( "\196\144ang \196\145\225\186\191m ng\198\176\225\187\163c v\195\160o \225\186\163i Trial, gi\225\187\175 nguy\195\170n v\225\187\139 tr\195\173 s\195\161t c\225\187\173a..." , "Trial countdown active, holding at door..." ))task.wait(0.2)
end
 
return
 
end
 if xS.UpgradeCode==nil 
then
 vy()
end
 
local
 li=(xS.UpgradeCode== 0 )if not li and xS.UpgradeCode==nil and xS.GearCount== 0 
then
 
local
 LV=tonumber((Iu( "UpgradeRace" , "Check" )))xS.UpgradeCode=LV li=(LV== 0 )or(LV==nil and xS.LeverPulled==true)
end
 if not li 
then
 hd()
return
 
end
 if not ry.AutoTrial 
then
 cV(DO( "\196\144\195\163 s\225\186\181n s\195\160ng v\195\160o Trial (AutoTrial \196\145ang t\225\186\175t)..." , "Ready for Trial (AutoTrial is false)..." ))task.wait( 2 )
return
 
end
 
local
 cP=#WO()
local
 ls=(#bT> 0 )and math.min( 2 ,#bT)or  2 
local
 Uz=math.max( 0 ,ls-cP)
local
 bv=WF.MaxPlayers-#WF:GetPlayers()if Vv()and Uz> 0 
then
 kB(DO( "\196\144ang \225\187\159 Server VIP, \196\145\225\187\149i sang Server th\198\176\225\187\157ng Full Moon \226\137\16410 ng\198\176\225\187\157i cho 2 Acc ph\225\187\165 v\195\160o" , "In VIP server, hopping to regular Full Moon server" ), 9 ,true)
return
 
end
 
local
 ei=math.max( 1 ,#WF:GetPlayers()-cP)if not hl()
then
 if ry.HopFullMoon~=false 
then
 kB(DO( "T\195\172m server Full Moon (" ..A7().. " -> Full Moon \226\137\16410 ng\198\176\225\187\157i)" , "Finding Full Moon server (<=10 players)" ), 9 ,true)
else
 Cb( "WAIT_FULL_MOON" ,false)cV(DO( "\196\144ang \196\145\225\187\163i tr\196\131ng tr\195\178n (Full Moon) trong server n\195\160y (" ..A7().. ")..." , "Waiting for Full Moon in current server..." ))task.wait( 3 )
end
 
return
 
end
 
local
 ai=xS.CountAt and((os.clock()-xS.CountAt)< 15 )
local
 Xw=(Uz> 0 )and(bv<Uz)
local
 iA=ei>_M if(Xw or(iA and cP<ls))and(not xS.TrialStarted)and(not ai)
then
 if ry.HopFullMoon~=false 
then
 kB(DO( "Server Full Moon qu\195\161 \196\145\195\180ng (" ..tostring(ei).. " ng\198\176\225\187\157i l\225\186\161, tr\225\187\145ng " ..tostring(bv).. " slot), \196\145\225\187\149i server Full Moon \226\137\16410 ng\198\176\225\187\157i cho Acc Help v\195\160o" , "Full Moon server crowded, hopping Full Moon <=10" ), 9 ,true)
else
 Cb( "WAIT_SLOT_FULL_MOON" ,false)cV(DO( "Server Full Moon \196\145ang qu\195\161 10 ng\198\176\225\187\157i (" ..tostring(ei).. "/10, tr\225\187\145ng " ..tostring(bv).. " slot), \196\145\225\187\163i tr\225\187\145ng slot \196\145\225\187\131 g\225\187\141i Acc Help..." , "Full Moon server >10 players, waiting for free slot..." ))task.wait(2.5)
end
 
return
 
end
 Cb( "TRIAL_WAIT_TEAM" ,true)
local
 cf,Wd=hX()if not cf 
then
 if Wd== "busy" and ry.HopFullMoon~=false and cP== 0 
then
 kB(DO( "\196\144\225\187\129n Th\225\187\157i Gian \196\145ang b\225\186\173n, \196\145\225\187\149i server Full Moon kh\195\161c" , "Temple busy, hopping Full Moon" ), 9 ,true)
end
 task.wait( 1 )
return
 
end
 tS(H5,true,
function
()i7(true)vy()
end
)
end
 
local
 
function
 i9()if not jQ.Team 
then
 cV(DO( "Acc Help \196\145ang t\225\187\177 ch\225\187\141n \196\145\225\187\153i " ..ry.Team.. "..." , "Helper selecting team " ..ry.Team.. "..." ))ow(ry.Team,false)if not jQ.Team 
then
 task.wait(0.35)
return
 
end
 
end
 if not jQ:FindFirstChild( "Data" )or not Sp()
then
 cV(DO( "Acc Help \196\145\195\163 v\195\160o \196\145\225\187\153i " ..tostring(jQ.Team.Name).. ", \196\145ang \196\145\225\187\163i nh\195\162n v\225\186\173t spawn..." , "Helper joined team, waiting for character spawn..." ))task.wait(0.35)
return
 
end
 if string.find(tostring(xS.Status), "v\195\160o \196\145\225\187\153i" , 1 ,true)or string.find(tostring(xS.Status), "ch\225\187\141n \196\145\225\187\153i" , 1 ,true)or string.find(tostring(xS.Status), "Joining team" , 1 ,true)or string.find(tostring(xS.Status), "Selecting team" , 1 ,true)
then
 cV(DO( "Acc Help \196\145\195\163 v\195\160o \196\145\225\187\153i \226\128\148 \196\144ang k\225\186\191t n\225\187\145i t\195\173n hi\225\187\135u Acc Main..." , "Helper ready \226\128\148 Connecting to Main signal..." ))
end
 if ZR()== "Sea3" and hl()
then
 DA()
end
 
local
 sN,Vw=aA()if not Vw or(type(sN)== "table" and sN.allowHelpJoin~=true and sN.allowGhoulJoin~=true)
then
 pcall(Zr)sN,Vw=aA()
end
 -- HELP reset round: join permission is not a reliable indicator of Main's presence.
 if ry.Help and ry.Help.Reset then
  local now=os.clock()
  local char,hum,root=Sp()
  local payload=Vw and type(sN)=="table" and sN or nil
  local phase=payload and payload.phase or nil
  local main=AP()
  local reportedJob=payload and tostring(payload.currentJobId or payload.jobId or "") or ""
  local identityMatches=not main or not payload or (tonumber(payload.mainUserId)==main.UserId or (not tonumber(payload.mainUserId) and payload.mainName==main.Name))
  local sameMain=identityMatches and (main~=nil or (reportedJob~="" and reportedJob==tostring(game.JobId)))
  local inArena=root and Td() and (root.Position-AB).Magnitude<340
  local fightAt=xS.PvpFightSignalAt or 0
  local doneAt=xS.DoneAt or 0
  local countdown=xS.CountAt or 0
  local released=xS.HelpPvpReleasedAt or 0
  local newRound=countdown>(xS.HelpPvpReleasedCountdown or 0) or (fightAt>released and inArena)
  local suppressOld=released>0 and not newRound
  local fightFresh=fightAt>0 and now-fightAt<50 and not suppressOld
  local doneFresh=doneAt>0 and now-doneAt<75 and countdown<=doneAt and not suppressOld
  local state=xS.HelpResetRound
  if state then
   uT()
   if not state.Respawned then
    if char and char~=state.Character and hum and hum.Health>0 then
     state.Respawned=true
     state.RespawnAt=now
     xS.ResetDone=true
    else
     if char==state.Character and hum and hum.Health>0 and now-state.LastAttempt>=2 then
      state.LastAttempt=now
      pcall(function() hum.Health=0 end)
     end
     cV(DO("Help: Dang cho reset / hoi sinh...", "Helper: Waiting for reset / respawn..."))
     task.wait(0.25)
     return
    end
   end
   -- TRAINING/DONE etc. deliberately have no join jobId. Match Main separately.
   local updated=payload and tonumber(payload.updatedAt) or 0
   local freshPhase=updated>0 and math.abs(os.time()-updated)<=45 and updated>=(state.StartedUtc or os.time())-2
   local finishedPhase=phase=="TRAINING" or phase=="DONE" or phase=="WAIT_FULL_MOON" or phase=="WAIT_SLOT_FULL_MOON" or phase=="HOPPING" or phase=="RACE_SWITCHED"
   local mainFinished=sameMain and freshPhase and finishedPhase
   local nextCountdown=countdown>state.StartedAt and not inArena and not sj()
   local mainRoot=main and main.Character and main.Character:FindFirstChild("HumanoidRootPart")
   local mainHum=main and main.Character and main.Character:FindFirstChildOfClass("Humanoid")
   -- Fallback when the relay still reports PVP_FIGHT: verify Main has left the arena.
   if mainRoot and mainHum and mainHum.Health>0 and (mainRoot.Position-AB).Magnitude>450 and not inArena then
    state.MainOutsideSince=state.MainOutsideSince or now
   else
    state.MainOutsideSince=nil
   end
   local mainLeft=state.MainOutsideSince and now-state.MainOutsideSince>=6
   local lostMain=not main and not sameMain and not sj() and not inArena and now-state.RespawnAt>=75
   if now-state.RespawnAt>=3 and (mainFinished or mainLeft or nextCountdown or lostMain) then
    xS.HelpResetRound=nil
    xS.ResetDone=false
    xS.HelpPvpReleasedAt=now
    xS.HelpPvpReleasedCountdown=countdown
    xS.PvpFightSignalAt=nil
    xS.DoneAt=nil
    if not nextCountdown then xS.CountAt=0 end
    suppressOld=true
    cV(DO("Help: Main da ket thuc PvP, quay lai cho toc...", "Helper: Main finished PvP, returning to race door..."))
   else
    cV(DO("Help: Da reset, cho Main ket thuc vong PvP...", "Helper: Reset confirmed, waiting for Main to finish PvP..."))
    task.wait(0.4)
    return
   end
  elseif char and hum and not suppressOld and inArena and (sj() or fightFresh or (sameMain and phase=="PVP_FIGHT" and (Xy() or doneFresh))) then
   uT()
   xS.HelpResetRound={Character=char,StartedAt=now,StartedUtc=os.time(),LastAttempt=now,Respawned=false}
   xS.ResetDone=false
   cV(DO("Help: Xong Trial, dang reset nhan vat...", "Helper: Trial complete, resetting character..."))
   pcall(function() hum.Health=0 end)
   task.wait(0.25)
   return
  elseif char and Td() and not suppressOld and (doneFresh or (inArena and fightFresh)) then
   uT()
   cV(DO("Help: Xong Trial, cho tin hieu PvP de reset...", "Helper: Trial complete, waiting for PvP signal to reset..."))
   task.wait(0.2)
   return
  end
  xS.HelpIgnoreOldPvp=suppressOld
 else
  xS.HelpResetRound=nil
  xS.ResetDone=false
  xS.HelpIgnoreOldPvp=false
  xS.HelpPvpReleasedAt=nil
  xS.HelpPvpReleasedCountdown=nil
 end
 if hs(ua)and not Vw 
then
 uT()cV(DO( "H\195\163y \196\145i\225\187\129n \196\145\195\186ng t\195\170n Acc Main v\195\160o Main.Account (ho\225\186\183c ch\225\187\157 Main ph\195\161t t\195\173n hi\225\187\135u nh\195\179m)..." , "Fill Main's username in Main.Account!" ))task.wait(2.5)
return
 
end
 if Vw and type(sN)== "table" and sN.phase== "DONE" and sN.allMainsDone==true 
then
 
local
 l4=tostring(sN.completedRace or sN.mainRace or  "" )
local
 Nz=tonumber(sN.seq)or  0 
local
 rI=AP()
local
 U3=rI and mj(rI, "Data" , "Race" )and tostring(rI.Data.Race.Value)or  "" 
local
 Ck=(U3~= "" and l4~= "" and DS(U3)~=DS(l4))
local
 j0=(Nz> 0 and xS.IgnoredDoneSeq==Nz)or(Nz== 0 and l4~= "" and xS.IgnoredDoneRace==DS(l4)and(os.clock()-(xS.LastHelpAutoWakeAt or  0 )< 25 ))if(not Ck)and(not j0)
then
 uT()
local
 wZ=DO( "\240\159\143\134 Acc Main (" ..tostring(sN.mainName or  "Main" ).. ") \196\145\195\163 Up Full Gear " ..tostring(l4~= "" and l4 or  "V4" ).. " \226\128\148 T\225\186\161m d\225\187\171ng ch\225\187\157 Main \196\145\225\187\149i t\225\187\153c m\225\187\155i!" , "\240\159\143\134 Main (" ..tostring(sN.mainName or  "Main" ).. ") reached Full Gear \226\128\148 Pausing until Main switches race!" )xS.CompletedStopMsg=wZ xS.AutoStoppedByFullGear=true ry._AutoStoppedHelp={Active=true,MainName=tostring(sN.mainName or  "" ),MainRace=l4,DoneSeq=Nz,}cV(wZ)ry.Enabled=false Mt.EnableKaitunToggle.Set(false,false)Qr(pX,ry)x1(false)
return
 
end
 
end
 
local
 Bw=Vw and sN.phase== "GHOUL_V3_HELP" and ry.HelpGhoulV3 and(iq== 1 or iq== 2 )if ry.AutoUpgradeRace and not qi()and not Bw 
then
 hk()
return
 
end
 
local
 Me=AP()
local
 VB=tonumber(sN and(sN.nonHelperPlayers or sN.players))or  99 
local
 Pm=Vw and(sN.isVipServer~=true)and(sN.allowHelpJoin==true)and(sN.isFullMoon==true)and(VB<=_M)and type(sN.jobId)== "string" and sN.jobId~= "" 
local
 ee=Bw and(sN.isVipServer~=true)and(sN.allowGhoulJoin==true)and(VB<=_M)and type(sN.jobId)== "string" and sN.jobId~= "" if Pm or ee 
then
 
local
 Lz=ZR()
local
 Mz=(type(sN.sea)== "string" and sN.sea~= "" )and sN.sea or oe(sN.placeId)or  "Sea3" if Lz~=Mz 
then
 cV(DO( "Main \196\145\195\163 v\195\160o Full Moon \226\137\16410 ng\198\176\225\187\157i! \196\144ang qua " ..Mz.. " \196\145\225\187\131 Join theo..." , "Main in Full Moon <=10! Traveling to " ..Mz.. "..." ))HZ(Mz)task.wait( 8 )
return
 
end
 if string.lower(tostring(game.JobId))~=string.lower(tostring(sN.jobId))
then
 if not fJ()and(os.clock()-jq>4.8)
then
 if iq== 2 and jq== 0 
then
 task.wait(0.55)
end
 if Hq(sN.jobId,sN.placeId,true)
then
 jq=os.clock()cV(DO( "\196\144\195\163 nh\225\186\173n l\225\187\135nh t\225\187\171 Main (" ..tostring(sN.mainName or  "Main" ).. ") t\225\186\161i Full Moon (" ..tostring(sN.nonHelperPlayers or sN.players or  "?" ).. "/12)! \196\144ang Join ngay (" ..string.sub(sN.jobId, 1 , 8 ).. ")..." , "Auto-joining Main's verified Full Moon (<=10) server (" ..string.sub(sN.jobId, 1 , 8 ).. ")..." ))
end
 
end
 task.wait(1.0)
return
 
end
 
elseif
 not Me 
then
 uT()if ZR()== "Sea3" and hl()
then
 DA()
end
 if Vw 
then
 
local
 fa=tostring(sN.mainName or ua[ 1 ]or  "Main" )
local
 IX=tostring(sN.phase or  "ONLINE" ).. " \226\128\162 " ..tostring(sN.moon or  "?" ).. " \226\128\162 " ..tostring(sN.nonHelperPlayers or sN.players or  "?" ).. "/12" cV(DO( "\226\156\133 \196\144\195\163 b\225\186\175t t\195\173n hi\225\187\135u " ..fa.. " (" ..IX.. ") \226\128\148 Ch\225\187\157 Main v\195\160o Full Moon \226\137\16410 ng\198\176\225\187\157i..." , "\226\156\133 Connected to " ..fa.. " (" ..IX.. ") \226\128\148 Waiting Full Moon <=10..." ))
else
 
local
 y6=(#ua> 0 )and table.concat(ua, ", " )or(type(ry.SyncKey)== "string" and( "key:" ..ry.SyncKey)or  "?" )cV(DO( "\196\144ang d\195\178 t\195\173n hi\225\187\135u t\225\187\171 Main [" ..y6 .. "] (ki\225\187\131m tra t\195\170n Main.Account n\225\186\191u qu\195\161 15s)..." , "Scanning signal from Main [" ..y6 .. "]..." ))
end
 task.wait(1.8)
return
 
end
 
local
 eb=AP()
local
 lz=false 
local
 sW=false if eb and eb.Character 
then
 
local
 Cs=eb.Character:FindFirstChild( "HumanoidRootPart" )if Cs 
then
 lz=(Cs.Position-_F).Magnitude< 1200 sW=(ZR()== "Sea2" )and((Cs.Position-OO).Magnitude< 300 )
end
 
end
 if(Bw or(ry.HelpGhoulV3 and sW))and(iq== 1 or iq== 2 )
then
 
local
 Ol=(eb and eb.Team and eb.Team.Name)or(sN and sN.mainTeam)or ry.Team 
local
 L8=(Ol== "Marines" )and  "Pirates" or  "Marines" if not jQ.Team or jQ.Team.Name~=L8 
then
 ow(L8,true)
end
 Iu( "EnablePvp" )
local
 Yf=OO if sN and type(sN.ghoulSpot)== "table" and#sN.ghoulSpot== 3 
then
 Yf=Vector3 .new(sN.ghoulSpot[ 1 ],sN.ghoulSpot[ 2 ],sN.ghoulSpot[ 3 ])
end
 AX(Yf,DO( "\196\144ang \196\145\225\187\169ng h\225\187\151 tr\225\187\163 Main l\195\160m nhi\225\187\135m v\225\187\165 Ghoul V3..." , "Assisting Main's Ghoul V3 quest..." ), 6 )
return
 
end
 
local
 ye=tostring(GE( "Race" )or  "" )if sj() and not xS.HelpIgnoreOldPvp
then
 uT()if ry.Help and ry.Help.Reset 
then
 -- PvP reset is handled by HelpResetRound above; never route to a race door here.
 task.wait(0.2)

else
 
local
 yy=false for L3,gZ in ipairs(WF:GetPlayers())
do
 if gZ~=jQ and gZ.Character 
then
 
local
 DL,y1,bN=wz(gZ.Character)if DL and bN and cm(bN.Position)
then
 if(not kS(ua,gZ.Name,gZ.DisplayName))and(not kS(bT,gZ.Name,gZ.DisplayName))
then
 yy=true break 
end
 
end
 
end
 
end
 if yy 
then
 p9(AB+Vector3 .new( 0 , 56 , 0 ),DO( "\196\144\225\187\163i Main spam chi\195\170u h\225\186\161 ng\198\176\225\187\157i l\225\186\161 trong s\195\162n PvP..." , "Waiting Main eliminate outsider in PvP..." ), 10 )
else
 AX(AB,DO( "\196\144\225\187\169ng y\195\170n gi\225\187\175a s\195\162n PvP cho Main k\225\186\191t li\225\187\133u..." , "Standing at PvP center for Main..." ), 6 )
end
 
end
 
return
 
else
 xS.ResetDone=false 
end
 if rK()or(Xy()and not Td() and not xS.HelpIgnoreOldPvp)
then
 wG(ye)
return
 
end
 if xS.CountAt and(os.clock()-xS.CountAt< 15 )and Td()
then
 
local
 oF=BR(ye)
local
 LB,A5,CI=Sp()if oF and CI and(CI.Position-oF).Magnitude>3.5 
then
 AX(oF,DO( "\196\144ang \196\145\225\186\191m ng\198\176\225\187\163c v\195\160o \225\186\163i Trial, Acc Help kh\195\179a s\195\161t c\225\187\173a " ..ye.. "..." , "Countdown active, Helper locking at " ..ye.. " Door..." ),2.0)
else
 uT()cV(DO( "\196\144ang \196\145\225\186\191m ng\198\176\225\187\163c v\195\160o \225\186\163i Trial, Acc Help gi\225\187\175 nguy\195\170n v\225\187\139 tr\195\173 s\195\161t c\225\187\173a..." , "Trial countdown active, Helper holding at door..." ))task.wait(0.2)
end
 
return
 
end
 if ZR()~= "Sea3" 
then
 if not Vw or sN.sea== "Sea3" 
then
 cV(DO( "Acc Help \196\145ang qua Sea 3..." , "Helper traveling to Sea 3..." ))HZ( "Sea3" )task.wait( 8 )
end
 
return
 
end
 if(xS.DoorNeedClockAt and(os.clock()-xS.DoorNeedClockAt< 12 ))or(os.clock()-Fh> 12 )
then
 xS.DoorNeedClockAt=nil Fh=os.clock()vy()if(xS.UpgradeCode== 2 or xS.UpgradeCode== 4 or xS.UpgradeCode== 7 )
then
 
local
 mr=tonumber(GE( "Fragments" ))or  0 if mr>=(xS.UpgradePrice or  0 )
then
 Iu( "UpgradeRace" , "Buy" )vy()
end
 
end
 if not xS.LeverPulled and ry.AutoUpgradeRace 
then
 if eM(Iu( "CheckTempleDoor" ))or(tonumber((Iu( "RaceV4Progress" , "Check" )))or  0 )>= 1 
then
 uA()
return
 
end
 
end
 
end
 if lz or(Vw and(sN.phase== "TRIAL_WAIT_TEAM" or sN.phase== "TRIAL_ACTIVE" or sN.phase== "PVP_FIGHT" or hl()or Td()))
then
 if hX()
then
 tS(ye,false,
function
()i7(true)vy()if(xS.UpgradeCode== 2 or xS.UpgradeCode== 4 or xS.UpgradeCode== 7 )
then
 
local
 oQ=tonumber(GE( "Fragments" ))or  0 if oQ>=(xS.UpgradePrice or  0 )
then
 Iu( "UpgradeRace" , "Buy" )vy()
end
 
end
 
end
)
end
 
else
 uT()
local
 NY=(Vw and sN.mainName)or(eb and eb.Name)or  "Main" 
local
 cw=(Vw and sN.phase)or  "In Server" cV(DO( "\196\144\195\163 \225\187\159 c\195\185ng server v\225\187\155i " ..NY.. " (" ..cw.. "), ch\225\187\157 l\225\187\135nh Trial..." , "In Main's server (" ..cw.. "), standing by..." ))task.wait(1.5)
end
 
end
 KP.JoinJobId=
function
(uE)
local
 KI=(tostring(uE or  "" ):gsub( "^%s+" , "" ):gsub( "%s+$" , "" ))
local
 oU=game.PlaceId if KI== "" 
then
 
local
 gO,aq=aA()if aq and type(gO)== "table" and gO.isVipServer~=true and type(gO.jobId)== "string" and gO.jobId~= "" 
then
 KI=gO.jobId oU=tonumber(gO.placeId)or game.PlaceId 
else
 cV(DO( "H\195\163y nh\225\186\173p JobId Server th\198\176\225\187\157ng h\225\187\163p l\225\187\135 tr\198\176\225\187\155c khi b\225\186\165m V\195\160o m\195\161y ch\225\187\167!" , "Paste a valid public JobId first!" ))
return
 
end
 
end
 if KI~= "" and KI~=game.JobId 
then
 cV(DO( "\196\144ang v\195\160o m\195\161y ch\225\187\167 th\198\176\225\187\157ng " ..string.sub(KI, 1 , 8 ).. "..." , "Joining regular server " ..string.sub(KI, 1 , 8 ).. "..." ))Hq(KI,oU,false)
end
 
end
 KP.Rejoin=
function
()if fJ()
then
 
return
 
end
 if Vv()
then
 cV(DO( "\196\144ang \225\187\159 Server VIP, chuy\225\187\131n sang Server th\198\176\225\187\157ng \226\137\16410 ng\198\176\225\187\157i..." , "In VIP server, hopping to regular public server..." ))task.spawn(kB,DO( "R\225\187\157i Server VIP sang Server th\198\176\225\187\157ng" , "Leaving VIP to regular server" ), 9 ,false)
return
 
end
 uT()kI()cV(DO( "\196\144ang v\195\160o l\225\186\161i m\195\161y ch\225\187\167 th\198\176\225\187\157ng hi\225\187\135n t\225\186\161i..." , "Rejoining current regular server..." ))
local
 rG=game.JobId 
local
 Rc=ZR()
local
 zG=Wu:FindFirstChild( "__ServerBrowser" )or Wu:WaitForChild( "__ServerBrowser" , 4 )if zG 
then
 task.spawn(
function
()
local
 Lo=os.clock()
local
 mL,KK=pcall(zG.InvokeServer,zG, "teleport" ,rG)if(not mL or KK==false)and q4()and not fJ()
then
 task.wait(1.0)if q4()and not fJ()and(tonumber(Sz.__LootoraLastTpFailAt)or  0 )<=Lo 
then
 kI()
local
 WE,JE=pcall(zG.InvokeServer,zG, "teleport" ,rG)if not WE or JE==false 
then
 kB(DO( "M\195\161y ch\225\187\167 c\197\169 \196\145\195\163 \196\145\195\179ng, \196\145\225\187\149i sang Server th\198\176\225\187\157ng m\225\187\155i" , "Old server closed, hopping to new regular server" ), 9 ,false)
end
 
end
 
return
 
end
 task.wait(7.5)if q4()and not fJ()
then
 kB(DO( "V\195\160o l\225\186\161i qu\195\161 h\225\186\161n, \196\145\225\187\149i sang Server th\198\176\225\187\157ng m\225\187\155i" , "Rejoin timed out, hopping to regular server" ), 9 ,false)
end
 
end
)
elseif
 Rc== "Sea1" 
then
 pcall(sY.TeleportToPlaceInstance,sY,game.PlaceId,rG,jQ)
end
 
end
 
do
 
local
 I9=false KP.HopFullMoonNow=
function
()if fJ()or I9 
then
 
return
 
end
 task.spawn(
function
()if ZR()== "Sea3" and(not Vv())and hl()and#WF:GetPlayers()<=_M 
then
 Qr(z0,{Active=false})cV(DO( "Server th\198\176\225\187\157ng hi\225\187\135n t\225\186\161i \196\144\195\131 L\195\128 Full Moon (\226\137\16410 ng\198\176\225\187\157i)! (" ..A7().. ")" , "Current regular server IS already Full Moon (<=10 players)!" ))
return
 
end
 I9=true 
local
 U7=game.JobId Qr(z0,{Active=true,UpdatedAt=os.time()})for CR= 1 , 10 
do
 if not q4()or game.JobId~=U7 
then
 break 
end
 if ZR()== "Sea3" and(not Vv())and hl()and#WF:GetPlayers()<=_M 
then
 Qr(z0,{Active=false})break 
end
 kB(DO( "Ch\225\187\167 \196\145\225\187\153ng t\195\172m \196\145\195\186ng Server Full Moon (\226\137\16410 ng\198\176\225\187\157i)" , "Manual Hop verified Full Moon (<=10 players)" ), 9 ,true)if not xS.Paused or game.JobId~=U7 
then
 break 
end
 task.wait(1.0)
end
 I9=false 
end
)
end
 
end
 KP.RandomFruitNow=
function
()Uy(true)
end
 KP.BuyGhoul=
function
()cV(DO( "\196\144ang ki\225\187\131m tra / \196\145\225\187\149i sang T\225\187\153c Qu\225\187\183 (Ghoul)..." , "Buying / switching to Ghoul Race..." ))Iu( "Ectoplasm" , "BuyCheck" , 4 )Iu( "Ectoplasm" , "Buy" , 4 )Iu( "Ectoplasm" , "Change" , 4 )task.wait(0.5)aO(false)if tostring(GE( "Race" )or  "" )== "Ghoul" 
then
 cV(DO( "\196\144\195\163 \196\145\225\187\149i sang T\225\187\153c Qu\225\187\183 (Ghoul) th\195\160nh c\195\180ng!" , "Switched to Ghoul Race!" ))
else
 cV(DO( "Ch\198\176a th\225\187\131 \196\145\225\187\149i sang Ghoul (c\225\186\167n m\225\187\159 kho\195\161 \225\187\159 Sea 2 + 100 Ectoplasm)!" , "Cannot switch to Ghoul (need Sea 2 unlock + Ectoplasm)!" ))
end
 
end
 KP.BuyCyborg=
function
()cV(DO( "\196\144ang mua / \196\145\225\187\149i sang T\225\187\153c Cyborg (2.500 Frag)..." , "Buying / switching to Cyborg Race..." ))Iu( "CyborgTrainer" , "Check" )Iu( "CyborgTrainer" , "Buy" )task.wait(0.5)aO(false)if tostring(GE( "Race" )or  "" )== "Cyborg" 
then
 cV(DO( "\196\144\195\163 \196\145\225\187\149i sang T\225\187\153c Cyborg th\195\160nh c\195\180ng!" , "Switched to Cyborg Race!" ))
else
 cV(DO( "Ch\198\176a th\225\187\131 \196\145\225\187\149i sang Cyborg (c\225\186\167n m\225\187\159 kho\195\161 \225\187\159 Sea 2 + 2.500 Fragment)!" , "Cannot switch to Cyborg (need Sea 2 unlock + 2,500 Frag)!" ))
end
 
end
 
local
 
function
 _2()
local
 Qh=tostring(GE( "Race" )or  "" )if Qh== "Draco" or xS.UpgradeCode== 9 
then
 
return
 DO( "Draco" , "Draco" )
end
 if xS.LeverPulled 
then
 
return
 DO( "\196\144\195\163 g\225\186\161t \226\156\147" , "Pulled \226\156\147" )
end
 if not xS.StatusSynced 
then
 
return
 DO( "\196\144ang ki\225\187\131m tra..." , "Checking..." )
end
 if ZR()~= "Sea3" 
then
 
return
 DO( "Qua Sea 3 ki\225\187\131m tra" , "Sync in Sea 3" )
end
 
return
 DO( "Ch\198\176a g\225\186\161t" , "Not pulled" )
end
 
local
 
function
 PW()
local
 Nf=tostring(GE( "Race" )or  "" )
local
 Tl=xS.UpgradeCode 
local
 Vs=tonumber(xS.UpgradeCount)or  0 
local
 qu=tonumber(xS.UpgradePrice)or  0 if Nf== "Draco" or Tl== 9 
then
 
return
 DO( "T\225\187\153c Draco n\195\162ng c\225\186\165p t\225\186\161i \196\144\225\186\163o Ti\225\187\129n S\225\187\173 (kh\195\180ng d\195\185ng c\225\186\167n g\225\186\161t \196\144\225\187\129n Th\225\187\157i Gian)." , "Draco upgrades at Prehistoric Island (no Temple lever)." )
end
 if not xS.LeverPulled 
then
 if not xS.StatusSynced 
then
 
return
 DO( "\196\144ang \196\145\225\187\147ng b\225\187\153 tr\225\186\161ng th\195\161i G\225\186\161t C\225\186\167n & ti\225\186\191n \196\145\225\187\153 V4..." , "Syncing Temple Lever & V4 status..." )
end
 if ZR()~= "Sea3" 
then
 
return
 DO( "\196\144ang \225\187\159 " ..ZR().. " \226\128\148 qua Sea 3 \196\145\225\187\131 \196\145\225\187\147ng b\225\187\153 tr\225\186\161ng th\195\161i G\225\186\161t C\225\186\167n & \196\144\225\187\129n Th\225\187\157i Gian." , "In " ..ZR().. " \226\128\148 enter Sea 3 to sync Temple Lever & V4 status." )
end
 
return
 DO( "Ch\198\176a m\225\187\159 c\225\187\173a \196\144\225\187\129n Th\225\187\157i Gian / ch\198\176a g\225\186\161t c\225\186\167n." , "Temple door locked / lever not pulled yet." )
end
 if Tl== 0 
then
 
return
 DO( "\196\144\195\163 g\225\186\161t c\225\186\167n \226\156\147 \226\128\162 \196\144\195\163 s\225\186\181n s\195\160ng cho \225\186\163i th\225\187\173 th\195\161ch (Trial) ti\225\186\191p theo." , "Lever pulled \226\156\147 \226\128\162 Ready for the next trial." )
elseif
 Tl== 1 or Tl== 3 
then
 
return
 DO( "\196\144\195\163 g\225\186\161t c\225\186\167n \226\156\147 \226\128\162 C\225\186\167n b\225\186\173t th\225\187\169c t\225\187\137nh V4 luy\225\187\135n t\225\186\173p th\195\170m." , "Lever pulled \226\156\147 \226\128\162 Need to transform and train V4 further." )
elseif
 Tl== 2 or Tl== 4 or Tl== 7 
then
 
return
 DO( "\196\144\195\163 g\225\186\161t c\225\186\167n \226\156\147 \226\128\162 S\225\186\181n s\195\160ng mua n\195\162ng c\225\186\165p (" ..tostring(qu).. " Fragment)." , "Lever pulled \226\156\147 \226\128\162 Ready to buy upgrade (" ..tostring(qu).. " Fragments)." )
elseif
 Tl== 5 
then
 
return
 DO( "\196\144\195\163 g\225\186\161t c\225\186\167n \226\156\147 \226\128\162 \196\144\195\163 ho\195\160n th\195\160nh t\225\187\145i \196\145a m\225\187\141i c\225\186\165p n\195\162ng t\225\187\153c V4!" , "Lever pulled \226\156\147 \226\128\162 Race V4 is 100% maxed out!" )
elseif
 Tl== 6 
then
 
local
 sl=math.clamp(Vs- 2 , 0 , 3 )
local
 bI=math.max( 0 , 3 -sl)
return
 DO( "\196\144\195\163 g\225\186\161t c\225\186\167n \226\156\147 \226\128\162 C\195\178n " ..tostring(bI).. " l\198\176\225\187\163t luy\225\187\135n t\225\186\173p (" ..tostring(sl).. "/3)." , "Lever pulled \226\156\147 \226\128\162 " ..tostring(bI).. " training sessions left (" ..tostring(sl).. "/3)." )
elseif
 Tl== 8 
then
 
local
 ad=math.max( 0 , 10 -Vs)
return
 DO( "\196\144\195\163 g\225\186\161t c\225\186\167n \226\156\147 \226\128\162 C\195\178n " ..tostring(ad).. " l\198\176\225\187\163t luy\225\187\135n t\225\186\173p cu\225\187\145i." , "Lever pulled \226\156\147 \226\128\162 " ..tostring(ad).. " final training sessions left." )
end
 
return
 DO( "\196\144\195\163 g\225\186\161t c\225\186\167n \226\156\147 \226\128\162 S\225\186\181n s\195\160ng v\195\160o \225\186\163i Trial \196\145\225\186\167u ti\195\170n m\225\187\159 kho\195\161 V4." , "Lever pulled \226\156\147 \226\128\162 Ready for first Trial to unlock V4." )
end
 
local
 
function
 h2(GC)GC=math.max( 0 ,math.floor(GC))
local
 rR=math.floor(GC/ 3600 )
local
 FR=math.floor((GC% 3600 )/ 60 )
local
 rO=GC% 60 
return
 string.format( "%02dh %02dm %02ds" ,rR,FR,rO)
end
 task.spawn(
function
()
local
 MF=false while q4()
do
 if xS.AutoReroll and xS.RerollTarget~= "" 
then
 
local
 yV=tostring(GE( "Race" )or  "" )if yV==xS.RerollTarget 
then
 xS.AutoReroll=false xS.CompletedStopMsg=nil Mt.AutoRerollToggle.Set(false,false)aO(false)cV(DO( "\196\144\195\163 \196\145\225\187\149i th\195\160nh c\195\180ng sang t\225\187\153c " ..yV.. "!" , "Race is now " ..yV.. "!" ))if MF 
then
 MF=false tJ( "\240\159\167\172 \196\144\195\163 \196\144\225\187\149i T\225\187\153c Th\195\160nh C\195\180ng!" , "\196\144\195\163 random tr\195\186ng t\225\187\153c m\225\187\165c ti\195\170u **" ..yV.. "**." , 10181046 )
end
 
else
 
local
 dU=tonumber(GE( "Fragments" ))or  0 if dU>= 3000 
then
 MF=true cV(DO( "\196\144ang t\225\187\177 \196\145\225\187\149i t\225\187\153c (" ..yV.. " \226\134\146 " ..xS.RerollTarget.. ")..." , "Rerolling race to " ..xS.RerollTarget.. "..." ))Iu( "BlackbeardReward" , "Reroll" , "1" )Iu( "BlackbeardReward" , "Reroll" , "2" )task.wait(2.5)
else
 xS.AutoReroll=false Mt.AutoRerollToggle.Set(false,false)cV(DO( "Kh\195\180ng \196\145\225\187\167 3.000 Fragment \196\145\225\187\131 \196\145\225\187\149i t\225\187\153c!" , "Need 3,000 Fragments to reroll race!" ))
end
 
end
 
end
 task.wait(1.5)
end
 
end
)task.spawn(
function
()aO(r1== "MAIN" and ry.Enabled)while q4()
do
 task.wait((xS.Phase== "TRAINING" and 18)or((xS.StatusSynced and xS.LeverPulled)and  6 or  2 ))if not q4()
then
 break 
end
 if xS.Phase~= "TRAINING" and not(sj()or rK()or(Xy()and not Td()))
then
 aO(r1== "MAIN" and ry.Enabled)
end
 
end
 
end
)task.spawn(
function
()while q4()
do
 pcall(
function
()
local
 Wb=tostring(GE( "Race" )or  "..." )
local
 St=(r1== "HELP" )and DO( "Acc ph\225\187\165 #" ..tostring(iq or  1 ), "Helper #" ..tostring(iq or  1 ))or DO( "Acc ch\195\173nh" , "Main Acc" )Mt.PillTitleLbl.Text=(r1== "HELP" )and( "Lootora Kaitun V4 v5.2 \226\128\162 Help #" ..tostring(iq or  1 ))or  "Lootora Kaitun V4 v5.2" 
local
 HQ=h2(os.clock()-U1)Mt.AccountInfoCard.SetValue(string.format( "%s - %s\010%s: %s | Tier: V4 %d | Gear: %d/4 (%s) | %s: %s\010%s" ,St,jQ.Name,DO( "T\225\187\153c" , "Race" ),Wb,xS.CurrentTier,xS.GearCount,tostring(ry.Main.Gear),DO( "C\225\186\167n g\225\186\161t" , "Lever" ),_2(),HQ))Mt.TrainerInfoCard.SetValue(PW())Mt.ServerJobCard.SetValue(tostring(game.JobId))if r1== "MAIN" 
then
 if xS.LastHudMainRace==nil and Wb~= "" and Wb~= "..." 
then
 xS.LastHudMainRace=Wb 
elseif
 Wb~= "" and Wb~= "..." and xS.LastHudMainRace~=Wb 
then
 xS.LastHudMainRace=Wb 
local
 Ti=l3(Bt)or{}Ti[DS(jQ.Name)]=nil if DS(jQ.DisplayName)~= "" 
then
 Ti[DS(jQ.DisplayName)]=nil 
end
 Qr(Bt,Ti)Cb(ry.Enabled and  "RACE_SWITCHED" or  "PAUSED" ,false,{allMainsDone=false,switchedToRace=Wb,})
end
 if not ry.Enabled and xS.Phase~= "PAUSED" and xS.Phase~= "DONE" 
then
 Cb( "PAUSED" ,false)
elseif
 ry.Enabled 
then
 
local
 Xi=(xS.Phase== "INIT" or xS.Phase== "PAUSED" or xS.Phase== "" )and  "STARTING" or xS.Phase 
local
 _B=(Xi== "TRIAL_WAIT_TEAM" or Xi== "TRIAL_ACTIVE" or Xi== "PVP_FIGHT" or Xi== "GHOUL_V3_HELP" )Cb(Xi,_B,Xi== "GHOUL_V3_HELP" and{ghoulSpot={OO.X,OO.Y,OO.Z},}or nil)
end
 
end
 
local
 FD,O1,fv=aA()
local
 hj= "" 
local
 Dn= "" if r1== "MAIN" 
then
 
local
 IH={}
local
 dF=WO()
local
 E2=#dF for dX,lF in ipairs(dF)
do
 table.insert(IH,lF.Name..(SZ(lF)and  " [C\225\187\173a]" or  " [Server]" ))
end
 if type(xS.RemoteHelpersBadge)== "string" and xS.RemoteHelpersBadge~= "" 
then
 table.insert(IH,xS.RemoteHelpersBadge)
local
 wb,zr=string.gsub(xS.RemoteHelpersBadge, "," , "," )E2=E2+zr+ 1 
end
 if E2> 0 
then
 hj= " | \240\159\147\161 \196\144\225\187\153i (" ..tostring(E2).. " Help): " ..table.concat(IH, ", " )Dn= " [\240\159\147\161" ..tostring(E2).. " Help]" 
else
 hj= " | \240\159\147\161 \196\144ang ph\195\161t t\195\173n hi\225\187\135u \196\145\225\187\153i (ch\225\187\157 2 Acc ph\225\187\165 b\225\186\173t script)..." 
end
 
elseif
 O1 and type(FD)== "table" and FD.mainName 
then
 
local
 Em=(type(FD.jobId)== "string" and FD.jobId~= "" and FD.jobId==game.JobId)or(AP()~=nil)
local
 eT=Em and DO( "C\195\185ng server" , "In server" )or((FD.allowHelpJoin==true and FD.isFullMoon==true)and DO( "\196\144ang Join Full Moon \226\137\16410" , "Joining Full Moon <=10" )or(FD.allowGhoulJoin==true and DO( "\196\144ang Join Ghoul V3" , "Joining Ghoul V3" )or DO( "\196\144\195\163 b\225\186\175t t\195\173n hi\225\187\135u \226\128\162 " ..tostring(FD.sea or  "Online" ), "Connected \226\128\162 " ..tostring(FD.sea or  "Online" ))))hj= " | \240\159\147\161 Main: " ..tostring(FD.mainName).. " (" ..eT..(fv and( "/" ..fv)or  "" ).. ")" Dn= " [\240\159\147\161" ..tostring(FD.mainName).. "]" 
end
 Mt.StatusInfoCard.SetValue(tostring(xS.Status)..hj)Mt.PillStatusLbl.Text=DO( "Tr\225\186\161ng th\195\161i : " , "Status : " )..tostring(xS.Status)..Dn Mt.EnableKaitunToggle.Set(ry.Enabled==true,false)
end
)task.wait( 1 )
end
 
end
)
-- Local-only diagnostic: no identifiers, credentials, or network transmission.
if type(writefile)=="function" then
    task.spawn(function()
        while q4() do
            if xS.Phase=="TRAINING" and ry.Enabled then
                pcall(function()
                    local ch=jQ.Character
                    local tf=ch and ch:FindFirstChild("RaceTransformed")
                    local text=string.format("version=TAB6\ntime=%d\narea=%s\nstage=%s\ntransformed=%s\n",os.time(),tostring(ry.trainingAreas),tostring(xS.TrainDiagStage or "unknown"),tostring(tf and tf.Value==true or false))
                    writefile("LootoraTrainFreeze.log",text)
                end)
            end
            task.wait(30)
        end
    end)
end
S1=
function
()uT()if cU 
then
 pcall(
function
()cU:Disconnect()
end
)cU=nil 
end
 for uR,zM in ipairs(ms)
do
 pcall(
function
()zM:Disconnect()
end
)
end
 table.clear(ms)if RK 
then
 pcall(RK.Destroy,RK)
end
 
end
 Sz.__LootoraKaitunV4Cleanup=S1 _G.__LootoraKaitunV4Cleanup=S1 yw.__LootoraKaitunV4Cleanup=S1 task.spawn(
function
()while q4()
do
 if not ry.Enabled 
then
 uT()
local
 _Q=false if r1== "MAIN" 
then
 
local
 ET=(xS.AutoStoppedByFullGear==true)or(type(ry._AutoStoppedMain)== "table" and ry._AutoStoppedMain.Active==true)
local
 s6=tostring(xS.AutoStoppedAtRace or(type(ry._AutoStoppedMain)== "table" and ry._AutoStoppedMain.Race)or  "" )
local
 XK=tostring(GE( "Race" )or  "" )if ET and s6~= "" and XK~= "" and DS(XK)~=DS(s6)
then
 
local
 Af=l3(Bt)or{}Af[DS(jQ.Name)]=nil if DS(jQ.DisplayName)~= "" 
then
 Af[DS(jQ.DisplayName)]=nil 
end
 Qr(Bt,Af)xS.AutoStoppedByFullGear=false xS.AutoStoppedAtRace=nil ry._AutoStoppedMain=nil xS.CompletedStopMsg=nil xS.StatusSynced=false aO(false)ry.Enabled=true Mt.EnableKaitunToggle.Set(true,false)Qr(pX,ry)x1(false)Cb( "RACE_SWITCHED" ,false,{allMainsDone=false,switchedToRace=XK,})cV(DO( "\240\159\148\132 \196\144\195\163 \196\145\225\187\149i sang t\225\187\153c " ..XK.. "! T\225\187\177 \196\145\225\187\153ng b\225\186\173t l\225\186\161i Kaitun V4 & g\225\187\141i 2 Acc Help s\225\186\181n s\195\160ng..." , "\240\159\148\132 Switched to " ..XK.. "! Auto-resumed Kaitun V4 & woke Helpers..." ))_Q=true 
end
 
elseif
 r1== "HELP" 
then
 
local
 Wk=type(ry._AutoStoppedHelp)== "table" and ry._AutoStoppedHelp or nil 
local
 bg=(xS.AutoStoppedByFullGear==true)or(Wk and Wk.Active==true)if bg 
then
 
local
 gU=tostring((Wk and Wk.MainRace)or  "" )
local
 IF=tonumber(Wk and Wk.DoneSeq)or  0 
local
 PQ,qv=aA()if not qv 
then
 pcall(Zr)PQ,qv=aA()
end
 
local
 Wg=AP()
local
 fd=Wg and mj(Wg, "Data" , "Race" )and tostring(Wg.Data.Race.Value)or  "" 
local
 vq=(qv and type(PQ)== "table" and tostring(PQ.mainRace or  "" ))or  "" 
local
 dN=(fd~= "" and fd)or vq 
local
 Sh=(dN~= "" and gU~= "" and DS(dN)~=DS(gU))
local
 Uf=qv and type(PQ)== "table" and PQ.phase~= "DONE" and PQ.phase~= "PAUSED" and PQ.phase~= "FRIEND_ONLINE" and PQ.phase~= "IN_SERVER" and PQ.allMainsDone~=true if Sh or Uf 
then
 xS.IgnoredDoneSeq=IF xS.IgnoredDoneRace=DS(gU)xS.LastHelpAutoWakeAt=os.clock()xS.AutoStoppedByFullGear=false ry._AutoStoppedHelp=nil xS.CompletedStopMsg=nil ry.Enabled=true Mt.EnableKaitunToggle.Set(true,false)Qr(pX,ry)x1(false)
local
 _r=(dN~= "" and dN)or  "m\225\187\155i" cV(DO( "\240\159\148\132 Acc Main \196\145\195\163 \196\145\225\187\149i sang t\225\187\153c " ..tostring(_r).. "! \196\144\195\163 t\225\187\177 \196\145\225\187\153ng b\225\186\173t l\225\186\161i Acc Help s\225\186\181n s\195\160ng h\225\187\151 tr\225\187\163..." , "\240\159\148\132 Main switched to " ..tostring(_r).. "! Auto-enabled Helper..." ))_Q=true 
end
 
end
 
end
 if not _Q 
then
 cV(xS.CompletedStopMsg or DO( "\196\144ang t\225\186\161m d\225\187\171ng Kaitun V4" , "Paused Kaitun V4" ))task.wait( 1 )
end
 
elseif
 r1== "IDLE" 
then
 uT()cV(DO( "T\195\160i kho\225\186\163n ch\198\176a \196\145i\225\187\129n trong Main.Account ho\225\186\183c Help.Account!" , "Account not in Main.Account or Help.Account!" ))task.wait( 3 )
else
 
local
 Aj,i8=xpcall(
function
()if r1== "MAIN" 
then
 lK()
else
 i9()
end
 
end
,
function
(err) if type(debug)=="table" and type(debug.traceback)=="function" 
then
 
return
 debug.traceback(tostring(err),2) 
end
 
return
 tostring(err) 
end
)if not Aj 
then
 warn( "[Lootora Kaitun V4 Error]" ,i8)
 if xS.Phase=="TRAINING" then uT() end
 task.wait( 1 )
end
 
end
 
local
 mp=ry.Enabled and(sj()or rK()or(Xy()and not Td())or(Td()and VF()))task.wait(xS.Phase=="TRAINING" and 0.25 or (mp and 0.05 or 0.15))
end
 
end
)