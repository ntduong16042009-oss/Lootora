-- Lootora Hub | Kaitun Auto Race V4 (Main + 2 Help Multi-Account Sync & Pull Lever)
getgenv().config = getgenv().config or {
    Language = "vi", -- "vi" / "en"
    Enabled = true,
    ["Auto Load"] = true, -- Reload script and restore this config after teleport.
    FPS = 60,
    TweenSpeed = 200, -- Maximum 200
    Team = "Marines",
    AutoTrial = true,
    AutoUpgradeRace = true,
    HelpGhoulV3 = false, -- Use the first two Help.Account usernames for Main's Ghoul V3 quest.
    Main = {
        Account = {""}, -- Usernames/tài khoản ex/ví dụ: {"ccc","lol"}
        Tier = 6,
        Gear = "A-B-A", -- A = Red, B = Blue
    },
    Help = { Account = {"", ""}, Reset = true }, -- Usernames/tài khoản ex/ví dụ: {"ccc","lol"}
    Fruit = { Random = false, Store = false },
    Webhook = { Enabled = false, Url = "", PingMode = "Không ping", UserId = "" },
    trainingAreas = "Bone", -- "Bone" or "Cake"
    HopNear = false, -- Hop when another player is within 500 studs during training
    HopFullMoon = true, -- Hop to a Full Moon server when ready for Trial
}

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local Lighting = game:GetService("Lighting")
local CollectionService = game:GetService("CollectionService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
while not LocalPlayer do
    Players.PlayerAdded:Wait()
    LocalPlayer = Players.LocalPlayer
end

local GENV = (type(getgenv) == "function" and getgenv()) or _G

-- Clean up previous execution if re-executed
if type(GENV.__LootoraKaitunV4Cleanup) == "function" then
    pcall(GENV.__LootoraKaitunV4Cleanup)
end

local RunToken = os.clock() + math.random()
GENV.__LootoraKaitunV4Token = RunToken
local Connections = {}
local function TrackConn(conn)
    if conn then
        table.insert(Connections, conn)
    end
    return conn
end

local function IsRunning()
    return GENV.__LootoraKaitunV4Token == RunToken
end

-- ============================================================================
-- 1. CONFIG NORMALIZATION & TRANSLATION
-- ============================================================================
local DEFAULT_LOADER_URL = "https://raw.githubusercontent.com/ntduong16042009-oss/Lootora/refs/heads/main/LootoraKaitunV4.lua"
local WORK_FOLDER = "LootoraKaitunV4"
local SYNC_FILE = WORK_FOLDER .. "/sync_state.json"
local DONE_MAINS_FILE = WORK_FOLDER .. "/done_mains.json"
local JOINED_SERVERS_FILE = WORK_FOLDER .. "/joined_servers_" .. tostring(LocalPlayer.Name) .. ".json"
local LEVER_FILE = WORK_FOLDER .. "/lever_" .. tostring(LocalPlayer.Name) .. ".json"
local SAVED_CFG_FILE = WORK_FOLDER .. "/config_" .. tostring(LocalPlayer.Name) .. ".json"
local SCRIPT_CACHE_FILE = WORK_FOLDER .. "/script_cache.lua"

local function DeepMergeConfig(rawCfg)
    local d = {
        Language = "vi",
        Enabled = true,
        ["Auto Load"] = true,
        FPS = 60,
        TweenSpeed = 200,
        Team = "Marines",
        AutoTrial = true,
        AutoUpgradeRace = true,
        HelpGhoulV3 = false,
        Main = { Account = {""}, Tier = 6, Gear = "A-B-A" },
        Help = { Account = {"", ""}, Reset = true },
        Fruit = { Random = false, Store = false },
        Webhook = { Enabled = false, Url = "", PingMode = "Không ping", UserId = "" },
        trainingAreas = "Bone",
        HopNear = false,
        HopFullMoon = true,
    }
    if type(rawCfg) ~= "table" then
        return d
    end
    for k, v in pairs(rawCfg) do
        if type(v) == "table" and type(d[k]) == "table" then
            for sk, sv in pairs(v) do
                d[k][sk] = sv
            end
        else
            d[k] = v
        end
    end
    d.TweenSpeed = math.clamp(tonumber(d.TweenSpeed) or 200, 50, 200)
    d.FPS = tonumber(d.FPS) or 60
    if d.Team ~= "Pirates" and d.Team ~= "Marines" then
        d.Team = "Marines"
    end
    d.Main.Tier = math.clamp(tonumber(d.Main.Tier) or 6, 1, 6)
    d.Main.Gear = tostring(d.Main.Gear or "A-B-A")
    return d
end

-- Restore saved config on teleport if getgenv().config wasn't re-injected yet
local function EnsureFolders()
    if type(isfolder) == "function" and type(makefolder) == "function" then
        if not isfolder(WORK_FOLDER) then
            pcall(makefolder, WORK_FOLDER)
        end
    end
end
EnsureFolders()

local function ReadJsonFile(path)
    if type(isfile) == "function" and type(readfile) == "function" and isfile(path) then
        local ok, raw = pcall(readfile, path)
        if ok and type(raw) == "string" and raw ~= "" then
            local dok, data = pcall(HttpService.JSONDecode, HttpService, raw)
            if dok and type(data) == "table" then
                return data
            end
        end
    end
    return nil
end

local function WriteJsonFile(path, tbl)
    if type(writefile) == "function" then
        EnsureFolders()
        local ok, enc = pcall(HttpService.JSONEncode, HttpService, tbl)
        if ok and type(enc) == "string" then
            pcall(writefile, path, enc)
            return true
        end
    end
    return false
end

if type(GENV.config) ~= "table" then
    local diskCfg = ReadJsonFile(SAVED_CFG_FILE)
    if diskCfg then
        GENV.config = diskCfg
    end
end
local Config = DeepMergeConfig(GENV.config)
GENV.config = Config
WriteJsonFile(SAVED_CFG_FILE, Config)

if type(setfpscap) == "function" and Config.FPS and Config.FPS > 0 then
    pcall(setfpscap, Config.FPS)
end

local function IsVi()
    return string.lower(tostring(Config.Language or "vi")) ~= "en"
end

local function Tr(viText, enText)
    return IsVi() and viText or enText
end

-- ============================================================================
-- 2. ALWAYS-ON MULTI-LAYER ANTI-AFK (NEVER GET 20-MIN IDLE KICKED)
-- ============================================================================
local MyIdleConn = nil
local function PulseAntiAfk()
    local okVu = false
    pcall(function()
        local vu = game:GetService("VirtualUser")
        if vu then
            vu:CaptureController()
            local cam = workspace.CurrentCamera
            local cf = (cam and cam.CFrame) or CFrame.identity
            pcall(vu.ClickButton2, vu, Vector2.zero, cf)
            pcall(vu.Button2Down, vu, Vector2.zero, cf)
            task.wait(0.1)
            local cam2 = workspace.CurrentCamera
            pcall(vu.Button2Up, vu, Vector2.zero, (cam2 and cam2.CFrame) or cf)
            okVu = true
        end
    end)
    if not okVu then
        pcall(function()
            local vim = game:GetService("VirtualInputManager")
            if vim and vim.SendMouseMoveEvent then
                vim:SendMouseMoveEvent(1, 1, game)
            end
        end)
    end
end

local function DisableNativeIdleConnections()
    if type(getconnections) ~= "function" then
        return
    end
    pcall(function()
        for _, ic in ipairs(getconnections(LocalPlayer.Idled)) do
            if ic ~= MyIdleConn then
                local isExec = false
                if type(isexecutorclosure) == "function" and type(ic.Function) == "function" then
                    local ok, res = pcall(isexecutorclosure, ic.Function)
                    isExec = (ok and res == true)
                end
                if not isExec then
                    if type(ic.Disable) == "function" then
                        pcall(ic.Disable, ic)
                    elseif type(ic.Disconnect) == "function" then
                        pcall(ic.Disconnect, ic)
                    end
                end
            end
        end
    end)
end

DisableNativeIdleConnections()
MyIdleConn = TrackConn(LocalPlayer.Idled:Connect(function()
    DisableNativeIdleConnections()
    task.spawn(PulseAntiAfk)
end))

task.spawn(function()
    while IsRunning() and LocalPlayer.Parent do
        task.wait(180)
        if not IsRunning() or not LocalPlayer.Parent then
            break
        end
        DisableNativeIdleConnections()
        PulseAntiAfk()
    end
end)

-- Finite throttled SimulationRadius (never math.huge to prevent Havok C++ NaN crashes)
local LastSimRadiusAt = 0
local function MaintainSimRadius()
    local now = os.clock()
    if now - LastSimRadiusAt < 18 then
        return
    end
    LastSimRadiusAt = now
    if type(sethiddenproperty) == "function" then
        pcall(sethiddenproperty, LocalPlayer, "SimulationRadius", 3000)
    elseif type(setsimulationradius) == "function" then
        pcall(setsimulationradius, 3000, 3000)
    end
end

-- ============================================================================
-- 3. AUTO LOAD ON TELEPORT (SERIALIZE CONFIG + QUEUE_ON_TELEPORT)
-- ============================================================================
local function SerializeLuaValue(val, depth)
    depth = depth or 0
    local tv = type(val)
    if tv == "string" then
        return string.format("%q", val)
    elseif tv == "number" or tv == "boolean" then
        return tostring(val)
    elseif tv == "table" and depth < 5 then
        local parts = {}
        local isArr = true
        local n = 0
        for k in pairs(val) do
            n = n + 1
            if type(k) ~= "number" or k < 1 or k % 1 ~= 0 then
                isArr = false
            end
        end
        if isArr and n == #val then
            for i = 1, n do
                table.insert(parts, SerializeLuaValue(val[i], depth + 1))
            end
        else
            for k, v in pairs(val) do
                local keyExpr
                if type(k) == "string" and string.match(k, "^[%a_][%w_]*$") then
                    keyExpr = k
                else
                    keyExpr = "[" .. SerializeLuaValue(k, depth + 1) .. "]"
                end
                table.insert(parts, keyExpr .. "=" .. SerializeLuaValue(v, depth + 1))
            end
        end
        return "{" .. table.concat(parts, ",") .. "}"
    end
    return "nil"
end

local QueuedTeleportOnce = false
local function QueueAutoLoad()
    if not Config["Auto Load"] then
        return
    end
    WriteJsonFile(SAVED_CFG_FILE, Config)
    local qfn = (syn and syn.queue_on_teleport)
        or (fluxus and fluxus.queue_on_teleport)
        or (delta and delta.queue_on_teleport)
        or (codex and codex.queue_on_teleport)
        or queue_on_teleport
        or queueonteleport
    if type(qfn) ~= "function" or QueuedTeleportOnce then
        return
    end
    local loaderUrl = tostring(GENV.LootoraKaitunV4Url or DEFAULT_LOADER_URL)
    local payload = string.format(
        "repeat task.wait() until game:IsLoaded(); getgenv().config = %s; getgenv().LootoraKaitunV4Url = %q; "
        .. "if type(isfile)=='function' and type(readfile)=='function' and isfile(%q) then "
        .. "loadstring(readfile(%q))() "
        .. "else loadstring(game:HttpGet(%q))() end",
        SerializeLuaValue(Config),
        loaderUrl,
        SCRIPT_CACHE_FILE,
        SCRIPT_CACHE_FILE,
        loaderUrl
    )
    if pcall(qfn, payload) then
        QueuedTeleportOnce = true
    end
end

QueueAutoLoad()
TrackConn(LocalPlayer.OnTeleport:Connect(function(st)
    if st == Enum.TeleportState.Started or st == Enum.TeleportState.InProgress then
        QueueAutoLoad()
    elseif st == Enum.TeleportState.Failed then
        QueuedTeleportOnce = false
    end
end))

-- ============================================================================
-- 4. ACCOUNT ROLE RESOLUTION (MAIN vs HELP #1 / HELP #2) & GEAR PLAN PARSER
-- ============================================================================
local function TrimLower(s)
    return string.lower((tostring(s or ""):gsub("^%s+", ""):gsub("%s+$", "")))
end

local function NormalizeNameList(list)
    local out = {}
    if type(list) == "table" then
        for _, v in ipairs(list) do
            local clean = (tostring(v or ""):gsub("^%s+", ""):gsub("%s+$", ""))
            if clean ~= "" then
                table.insert(out, clean)
            end
        end
    elseif type(list) == "string" and list ~= "" then
        table.insert(out, list)
    end
    return out
end

local MainAccounts = NormalizeNameList(Config.Main and Config.Main.Account)
local HelpAccounts = NormalizeNameList(Config.Help and Config.Help.Account)

local function ListContainsName(list, playerName, displayName)
    local pn = TrimLower(playerName)
    local dn = TrimLower(displayName)
    for idx, entry in ipairs(list) do
        local el = TrimLower(entry)
        if el ~= "" and (el == pn or (dn ~= "" and el == dn)) then
            return true, idx, entry
        end
    end
    return false, nil, nil
end

local IsHelper, HelperIndex = ListContainsName(HelpAccounts, LocalPlayer.Name, LocalPlayer.DisplayName)
local IsConfiguredMain, MainIndex = ListContainsName(MainAccounts, LocalPlayer.Name, LocalPlayer.DisplayName)

local Role = "IDLE"
if IsHelper then
    Role = "HELP"
elseif IsConfiguredMain then
    Role = "MAIN"
elseif #MainAccounts == 0 then
    -- Fallback when Main.Account is left {""} and LocalPlayer isn't a Helper
    Role = "MAIN"
    MainIndex = 1
end

local function IsAllyPlayer(plr)
    if not plr or plr == LocalPlayer then
        return true
    end
    if ListContainsName(MainAccounts, plr.Name, plr.DisplayName) then
        return true
    end
    if ListContainsName(HelpAccounts, plr.Name, plr.DisplayName) then
        return true
    end
    return false
end

local function ParseGearPlan(gearStr)
    -- Maps "A-B-A" (A = Alpha/Red, B = Omega/Blue) into Gear1..Gear4
    local letters = {}
    for ch in string.gmatch(string.upper(tostring(gearStr or "A-B-A")), "[AB]") do
        table.insert(letters, ch == "A" and "Alpha" or "Omega")
    end
    local plan = {
        Gear1 = "Omega",
        Gear2 = "Alpha",
        Gear3 = "Omega",
        Gear4 = "Alpha",
    }
    if #letters >= 4 then
        plan.Gear1 = letters[1]
        plan.Gear2 = letters[2]
        plan.Gear3 = letters[3]
        plan.Gear4 = letters[4]
    elseif #letters >= 1 then
        plan.Gear1 = "Omega"
        plan.Gear2 = letters[1] or "Alpha"
        plan.Gear3 = letters[2] or "Omega"
        plan.Gear4 = letters[3] or plan.Gear2
    end
    return plan
end

local GearPlan = ParseGearPlan(Config.Main and Config.Main.Gear)

-- ============================================================================
-- 5. COMPACT LOOTORA KAITUN V4 GLASS HUD & DISCORD WEBHOOK
-- ============================================================================
local State = {
    Status = Tr("Đang khởi tạo...", "Initializing..."),
    Phase = "INIT",
    CurrentTier = 0,
    GearCount = 0,
    LeverPulled = (ReadJsonFile(LEVER_FILE) or {}).Done == true,
    UpgradeCode = nil,
    UpgradeCount = 0,
    UpgradePrice = 0,
    TrialStarted = false,
    ResetDone = false,
    DoneAt = nil,
    FailAt = nil,
    CountAt = 0,
    MoonEndAt = nil,
    BlackScreen = false,
    LastWebhookAt = 0,
}

local function GetGuiParent()
    if type(gethui) == "function" then
        local ok, ui = pcall(gethui)
        if ok and ui then
            return ui
        end
    end
    local ok, cg = pcall(game.GetService, game, "CoreGui")
    if ok and cg then
        return cg
    end
    return LocalPlayer:WaitForChild("PlayerGui")
end

local HudGui = Instance.new("ScreenGui")
HudGui.Name = "LootoraKaitunV4_HUD"
HudGui.ResetOnSpawn = false
HudGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
HudGui.Parent = GetGuiParent()

local BlackFrame = Instance.new("Frame")
BlackFrame.Name = "BlackOverlay"
BlackFrame.Size = UDim2.fromScale(1, 1)
BlackFrame.BackgroundColor3 = Color3.fromRGB(5, 6, 10)
BlackFrame.BorderSizePixel = 0
BlackFrame.Visible = false
BlackFrame.ZIndex = 1
BlackFrame.Parent = HudGui

local MainCard = Instance.new("Frame")
MainCard.Name = "Card"
MainCard.Size = UDim2.fromOffset(360, 212)
MainCard.Position = UDim2.new(0.5, -180, 0, 18)
MainCard.BackgroundColor3 = Color3.fromRGB(12, 15, 26)
MainCard.BackgroundTransparency = 0.12
MainCard.BorderSizePixel = 0
MainCard.ZIndex = 10
MainCard.Parent = HudGui

local CardCorner = Instance.new("UICorner")
CardCorner.CornerRadius = UDim.new(0, 12)
CardCorner.Parent = MainCard

local CardStroke = Instance.new("UIStroke")
CardStroke.Color = Color3.fromRGB(138, 92, 255)
CardStroke.Thickness = 1.4
CardStroke.Transparency = 0.25
CardStroke.Parent = MainCard

local TitleLbl = Instance.new("TextLabel")
TitleLbl.Size = UDim2.new(1, -24, 0, 26)
TitleLbl.Position = UDim2.fromOffset(12, 8)
TitleLbl.BackgroundTransparency = 1
TitleLbl.Font = Enum.Font.GothamBold
TitleLbl.TextSize = 14
TitleLbl.TextColor3 = Color3.fromRGB(245, 247, 255)
TitleLbl.TextXAlignment = Enum.TextXAlignment.Left
TitleLbl.Text = "LOOTORA KAITUN V4  •  " .. (Role == "HELP" and ("HELP #" .. tostring(HelperIndex or 1)) or Role)
TitleLbl.ZIndex = 11
TitleLbl.Parent = MainCard

local SubInfoLbl = Instance.new("TextLabel")
SubInfoLbl.Size = UDim2.new(1, -24, 0, 18)
SubInfoLbl.Position = UDim2.fromOffset(12, 34)
SubInfoLbl.BackgroundTransparency = 1
SubInfoLbl.Font = Enum.Font.GothamMedium
SubInfoLbl.TextSize = 12
SubInfoLbl.TextColor3 = Color3.fromRGB(167, 139, 250)
SubInfoLbl.TextXAlignment = Enum.TextXAlignment.Left
SubInfoLbl.Text = LocalPlayer.Name .. "  |  Race: ..."
SubInfoLbl.ZIndex = 11
SubInfoLbl.Parent = MainCard

local StatsLbl = Instance.new("TextLabel")
StatsLbl.Size = UDim2.new(1, -24, 0, 38)
StatsLbl.Position = UDim2.fromOffset(12, 56)
StatsLbl.BackgroundTransparency = 1
StatsLbl.Font = Enum.Font.Gotham
StatsLbl.TextSize = 12
StatsLbl.TextColor3 = Color3.fromRGB(210, 220, 245)
StatsLbl.TextXAlignment = Enum.TextXAlignment.Left
StatsLbl.TextYAlignment = Enum.TextYAlignment.Top
StatsLbl.TextWrapped = true
StatsLbl.Text = "Tier: 0/6 | Gears: 0/4 | Lever: ...\nMoon: ... | Server: ..."
StatsLbl.ZIndex = 11
StatsLbl.Parent = MainCard

local SyncLbl = Instance.new("TextLabel")
SyncLbl.Size = UDim2.new(1, -24, 0, 20)
SyncLbl.Position = UDim2.fromOffset(12, 98)
SyncLbl.BackgroundTransparency = 1
SyncLbl.Font = Enum.Font.Gotham
SyncLbl.TextSize = 11
SyncLbl.TextColor3 = Color3.fromRGB(86, 220, 172)
SyncLbl.TextXAlignment = Enum.TextXAlignment.Left
SyncLbl.Text = "Sync: ..."
SyncLbl.ZIndex = 11
SyncLbl.Parent = MainCard

local StatusBox = Instance.new("Frame")
StatusBox.Size = UDim2.new(1, -24, 0, 36)
StatusBox.Position = UDim2.fromOffset(12, 122)
StatusBox.BackgroundColor3 = Color3.fromRGB(20, 25, 44)
StatusBox.BorderSizePixel = 0
StatusBox.ZIndex = 11
StatusBox.Parent = MainCard

local StatusCorner = Instance.new("UICorner")
StatusCorner.CornerRadius = UDim.new(0, 8)
StatusCorner.Parent = StatusBox

local StatusLbl = Instance.new("TextLabel")
StatusLbl.Size = UDim2.new(1, -16, 1, 0)
StatusLbl.Position = UDim2.fromOffset(8, 0)
StatusLbl.BackgroundTransparency = 1
StatusLbl.Font = Enum.Font.GothamMedium
StatusLbl.TextSize = 12
StatusLbl.TextColor3 = Color3.fromRGB(248, 250, 255)
StatusLbl.TextXAlignment = Enum.TextXAlignment.Left
StatusLbl.TextWrapped = true
StatusLbl.Text = State.Status
StatusLbl.ZIndex = 12
StatusLbl.Parent = StatusBox

local function MakeHudButton(text, xScale, widthScale, bgColor, onClick)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(widthScale, -8, 0, 28)
    btn.Position = UDim2.new(xScale, xScale == 0 and 12 or 4, 0, 168)
    btn.BackgroundColor3 = bgColor
    btn.BorderSizePixel = 0
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 11
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Text = text
    btn.ZIndex = 12
    btn.Parent = MainCard
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, 7)
    c.Parent = btn
    TrackConn(btn.MouseButton1Click:Connect(onClick))
    return btn
end

local ToggleRunBtn
ToggleRunBtn = MakeHudButton(
    Config.Enabled and Tr("ĐANG BẬT", "ENABLED") or Tr("ĐANG TẮT", "PAUSED"),
    0,
    0.34,
    Config.Enabled and Color3.fromRGB(46, 164, 118) or Color3.fromRGB(180, 62, 82),
    function()
        Config.Enabled = not Config.Enabled
        WriteJsonFile(SAVED_CFG_FILE, Config)
        ToggleRunBtn.Text = Config.Enabled and Tr("ĐANG BẬT", "ENABLED") or Tr("ĐANG TẮT", "PAUSED")
        ToggleRunBtn.BackgroundColor3 = Config.Enabled and Color3.fromRGB(46, 164, 118) or Color3.fromRGB(180, 62, 82)
    end
)

MakeHudButton(
    Tr("Copy JobId", "Copy JobId"),
    0.34,
    0.32,
    Color3.fromRGB(70, 88, 160),
    function()
        local cb = setclipboard or toclipboard
        if type(cb) == "function" then
            pcall(cb, tostring(game.JobId))
        end
    end
)

local BlackBtn
BlackBtn = MakeHudButton(
    Tr("Giảm Lag 3D", "3D Render"),
    0.66,
    0.33,
    Color3.fromRGB(58, 44, 110),
    function()
        State.BlackScreen = not State.BlackScreen
        BlackFrame.Visible = State.BlackScreen
        pcall(function()
            RunService:Set3dRenderingEnabled(not State.BlackScreen)
        end)
        BlackBtn.BackgroundColor3 = State.BlackScreen and Color3.fromRGB(138, 92, 255) or Color3.fromRGB(58, 44, 110)
    end
)

-- Draggable floating "L" toggle button
local FloatBtn = Instance.new("TextButton")
FloatBtn.Name = "LootoraToggle"
FloatBtn.Size = UDim2.fromOffset(42, 42)
FloatBtn.Position = UDim2.fromOffset(16, 140)
FloatBtn.BackgroundColor3 = Color3.fromRGB(18, 22, 38)
FloatBtn.BorderSizePixel = 0
FloatBtn.Font = Enum.Font.GothamBlack
FloatBtn.TextSize = 20
FloatBtn.TextColor3 = Color3.fromRGB(167, 139, 250)
FloatBtn.Text = "L"
FloatBtn.ZIndex = 20
FloatBtn.Parent = HudGui

local FloatCorner = Instance.new("UICorner")
FloatCorner.CornerRadius = UDim.new(1, 0)
FloatCorner.Parent = FloatBtn

local FloatStroke = Instance.new("UIStroke")
FloatStroke.Color = Color3.fromRGB(138, 92, 255)
FloatStroke.Thickness = 1.6
FloatStroke.Parent = FloatBtn

do
    local dragging, dragStart, startPos = false, nil, nil
    TrackConn(FloatBtn.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = inp.Position
            startPos = FloatBtn.Position
        end
    end))
    TrackConn(UserInputService.InputChanged:Connect(function(inp)
        if dragging and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
            local delta = inp.Position - dragStart
            FloatBtn.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end))
    TrackConn(UserInputService.InputEnded:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            if dragging and dragStart and (inp.Position - dragStart).Magnitude < 6 then
                MainCard.Visible = not MainCard.Visible
            end
            dragging = false
        end
    end))
end

local function SetStatus(msg)
    msg = tostring(msg or "")
    if State.Status ~= msg then
        State.Status = msg
        StatusLbl.Text = msg
    end
end

-- Executor HTTP & Discord Webhook
local function ResolveHttpRequest()
    for _, fn in ipairs({
        request,
        http_request,
        syn and syn.request,
        http and http.request,
        fluxus and fluxus.request,
    }) do
        if type(fn) == "function" then
            return fn
        end
    end
    return nil
end

local function SendWebhook(title, desc, color)
    local wh = Config.Webhook
    if type(wh) ~= "table" or not wh.Enabled or type(wh.Url) ~= "string" or wh.Url == "" then
        return
    end
    local req = ResolveHttpRequest()
    if not req then
        return
    end
    local pingContent = ""
    local pm = TrimLower(wh.PingMode)
    if pm == "everyone" or pm == "@everyone" or string.find(pm, "everyone", 1, true) then
        pingContent = "@everyone"
    elseif wh.UserId and tostring(wh.UserId) ~= "" and pm ~= "không ping" and pm ~= "khong ping" and pm ~= "none" then
        pingContent = "<@" .. tostring(wh.UserId):gsub("%D", "") .. ">"
    end
    local raceVal = LocalPlayer:FindFirstChild("Data") and LocalPlayer.Data:FindFirstChild("Race") and LocalPlayer.Data.Race.Value or "?"
    local frags = LocalPlayer:FindFirstChild("Data") and LocalPlayer.Data:FindFirstChild("Fragments") and LocalPlayer.Data.Fragments.Value or 0
    local body = {
        content = pingContent,
        username = "Lootora Hub • Kaitun V4",
        embeds = {{
            title = title,
            description = desc,
            color = color or 9067775,
            fields = {
                { name = "Account", value = "`" .. LocalPlayer.Name .. "` (" .. Role .. ")", inline = true },
                { name = "Race / Tier", value = tostring(raceVal) .. " • Tier `" .. tostring(State.CurrentTier) .. "/" .. tostring(Config.Main.Tier) .. "`", inline = true },
                { name = "Gears / Fragments", value = "`" .. tostring(State.GearCount) .. "/4` • `" .. tostring(frags) .. "` Frag", inline = true },
            },
            footer = { text = "Lootora Kaitun Auto V4 • " .. os.date("%H:%M:%S") },
        }},
    }
    task.spawn(function()
        pcall(req, {
            Url = wh.Url,
            Method = "POST",
            Headers = { ["Content-Type"] = "application/json" },
            Body = HttpService:JSONEncode(body),
        })
    end)
end

-- ============================================================================
-- 6. BLOX FRUITS REMOTES, SEA DETECTION & GAME HELPERS
-- ============================================================================
local function Path(root, ...)
    local cur = root
    for _, name in ipairs({...}) do
        cur = cur and cur:FindFirstChild(name)
    end
    return cur
end

local function SafeRequire(mod)
    if not mod then
        return nil
    end
    local ok, res = pcall(require, mod)
    if ok then
        return res
    end
    if type(setthreadidentity) == "function" and type(getthreadidentity) == "function" then
        local prev = getthreadidentity()
        setthreadidentity(2)
        local ok2, res2 = pcall(require, mod)
        setthreadidentity(prev)
        if ok2 then
            return res2
        end
    end
    return nil
end

local function InvokeCommF(...)
    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
    local commF = remotes and remotes:FindFirstChild("CommF_")
    if not commF then
        return nil
    end
    local args = table.pack(...)
    local done = nil
    local started = os.clock()
    task.spawn(function()
        done = table.pack(pcall(commF.InvokeServer, commF, table.unpack(args, 1, args.n)))
    end)
    while not done and os.clock() - started < 10 do
        task.wait(0.05)
    end
    if done and done[1] then
        return table.unpack(done, 2, done.n)
    end
    return nil
end

local function GetSea()
    local mapAttr = tonumber(string.match(tostring(workspace:GetAttribute("MAP")), "%d"))
    if mapAttr == 1 then
        return "Sea1"
    elseif mapAttr == 2 then
        return "Sea2"
    elseif mapAttr == 3 then
        return "Sea3"
    end
    local ok, realmSea = pcall(function()
        local realm = SafeRequire(Path(ReplicatedStorage, "Util", "Realm"))
        return realm and realm.getCurrentSeaAsync()
    end)
    if ok and type(realmSea) == "string" then
        return realmSea
    end
    local pid = game.PlaceId
    if pid == 2753915549 then
        return "Sea1"
    elseif pid == 4442272183 then
        return "Sea2"
    end
    return "Sea3"
end

local TravelRemotes = {
    Sea1 = "TravelMain",
    Sea2 = "TravelDressrosa",
    Sea3 = "TravelZou",
}

local function GetBody()
    local ch = LocalPlayer.Character
    if not ch then
        return nil, nil, nil
    end
    local hum = ch:FindFirstChildOfClass("Humanoid")
    local hrp = ch:FindFirstChild("HumanoidRootPart")
    if hum and hrp and hum.Health > 0 then
        return ch, hum, hrp
    end
    return nil, nil, nil
end

local function IsAliveModel(m)
    if typeof(m) ~= "Instance" or not m.Parent then
        return false, nil, nil
    end
    local hum = m:FindFirstChildOfClass("Humanoid")
    local hrp = m:FindFirstChild("HumanoidRootPart")
    if hum and hrp and hum.Health > 0 then
        return true, hum, hrp
    end
    return false, nil, nil
end

local function GetData(key)
    local d = LocalPlayer:FindFirstChild("Data")
    local item = d and d:FindFirstChild(key)
    return item and item.Value or nil
end

local InventoryCache = { At = 0, Map = {} }
local function GetInventory(force)
    if not force and os.clock() - InventoryCache.At < 5 then
        return InventoryCache.Map
    end
    local list = InvokeCommF("getInventory")
    if type(list) == "table" then
        local map = {}
        for _, entry in pairs(list) do
            if type(entry) == "table" and type(entry.Name) == "string" then
                map[entry.Name] = entry
            end
        end
        InventoryCache.Map = map
        InventoryCache.At = os.clock()
    end
    return InventoryCache.Map
end

local function HasItem(itemName)
    if GetInventory()[itemName] ~= nil then
        return true
    end
    local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
    if bp and bp:FindFirstChild(itemName) then
        return true
    end
    local ch = LocalPlayer.Character
    if ch and ch:FindFirstChild(itemName) then
        return true
    end
    return false
end

local function CountMaterial(matName)
    local entry = GetInventory()[matName]
    return (entry and tonumber(entry.Count)) or 0
end

local function FindTool(nameOrType, byWeaponType)
    local containers = { LocalPlayer.Character, LocalPlayer:FindFirstChildOfClass("Backpack") }
    for _, ct in ipairs(containers) do
        if ct then
            for _, item in ipairs(ct:GetChildren()) do
                if item:IsA("Tool") then
                    if byWeaponType then
                        if item:GetAttribute("WeaponType") == nameOrType or item.ToolTip == nameOrType then
                            return item
                        end
                    elseif item.Name == nameOrType then
                        return item
                    end
                end
            end
        end
    end
    return nil
end

local function EquipTool(tool)
    local ch, hum = GetBody()
    if not ch or not hum or not tool then
        return false
    end
    if tool.Parent == ch then
        return true
    end
    pcall(hum.EquipTool, hum, tool)
    return tool.Parent == ch
end

local function EnsureTeam(targetTeam)
    targetTeam = targetTeam or Config.Team
    if LocalPlayer.Team and LocalPlayer.Team.Name == targetTeam then
        return true
    end
    if LocalPlayer:GetAttribute("LoadComplete") == true or not LocalPlayer.Team then
        InvokeCommF("SetTeam2", targetTeam)
        if not LocalPlayer.Team or LocalPlayer.Team.Name ~= targetTeam then
            InvokeCommF("SetTeam", targetTeam)
        end
    end
    return LocalPlayer.Team ~= nil and LocalPlayer.Team.Name == targetTeam
end

-- Wait until game & character spawn ready
do
    SetStatus(Tr("Đang vào đội " .. Config.Team .. "...", "Joining team " .. Config.Team .. "..."))
    local waitStart = os.clock()
    while IsRunning() and (not LocalPlayer.Team or not GetBody()) do
        EnsureTeam(Config.Team)
        if os.clock() - waitStart > 25 and LocalPlayer.Team then
            break
        end
        task.wait(0.5)
    end
end

-- ============================================================================
-- 7. ZERO-ALLOC NOCLIP & SMOOTH TWEEN MOVER (CLAMPED TO TweenSpeed <= 200)
-- ============================================================================
local CachedCharParts = {}
local function RebuildCharParts(ch)
    table.clear(CachedCharParts)
    if not ch then
        return
    end
    for _, inst in ipairs(ch:GetDescendants()) do
        if inst:IsA("BasePart") then
            table.insert(CachedCharParts, inst)
        end
    end
end

if LocalPlayer.Character then
    RebuildCharParts(LocalPlayer.Character)
end
TrackConn(LocalPlayer.CharacterAdded:Connect(function(ch)
    task.wait(0.2)
    RebuildCharParts(ch)
    TrackConn(ch.DescendantAdded:Connect(function(inst)
        if inst:IsA("BasePart") then
            table.insert(CachedCharParts, inst)
        end
    end))
end))

local MoverTarget = nil
local MoverSpeed = Config.TweenSpeed

local function StopTween()
    MoverTarget = nil
end

TrackConn(RunService.Stepped:Connect(function(_, dt)
    if not IsRunning() or not Config.Enabled or not MoverTarget then
        return
    end
    local ch, hum, hrp = GetBody()
    if not ch or not hum or not hrp then
        return
    end
    for i = 1, #CachedCharParts do
        local p = CachedCharParts[i]
        if p and p.Parent and p.CanCollide then
            p.CanCollide = false
        end
    end
    if hum.Sit then
        hum.Sit = false
    end
    hrp.AssemblyLinearVelocity = Vector3.zero
    hrp.AssemblyAngularVelocity = Vector3.zero
    local cur = hrp.Position
    local diff = MoverTarget - cur
    local dist = diff.Magnitude
    local step = math.clamp(MoverSpeed, 50, 200) * math.clamp(dt, 0.005, 0.1)
    if dist <= math.max(step, 1.5) then
        hrp.CFrame = CFrame.new(MoverTarget)
    else
        -- Cruise slightly elevated over long distances to avoid water/terrain rubberband
        local nextPos = cur + diff.Unit * step
        if dist > 350 and math.abs(MoverTarget.Y - cur.Y) < 400 and cur.Y < 180 then
            nextPos = Vector3.new(nextPos.X, math.max(nextPos.Y, 185), nextPos.Z)
        end
        hrp.CFrame = CFrame.new(nextPos)
    end
end))

local function MoveTo(goalPos, label, reachDist, shouldAbort)
    reachDist = reachDist or 8
    MoverSpeed = math.clamp(tonumber(Config.TweenSpeed) or 200, 50, 200)
    if label then
        SetStatus(label)
    end
    local _, _, hrp0 = GetBody()
    if not hrp0 then
        StopTween()
        return false
    end
    if (hrp0.Position - goalPos).Magnitude <= reachDist then
        StopTween()
        return true
    end
    MoverTarget = goalPos
    local timeoutAt = os.clock() + 140
    while IsRunning() and Config.Enabled and os.clock() < timeoutAt do
        if shouldAbort and shouldAbort() then
            StopTween()
            return false
        end
        local _, _, hrp = GetBody()
        if not hrp then
            StopTween()
            return false
        end
        if (hrp.Position - goalPos).Magnitude <= reachDist then
            StopTween()
            hrp.AssemblyLinearVelocity = Vector3.zero
            return true
        end
        task.wait(0.08)
    end
    StopTween()
    return false
end

-- ============================================================================
-- 8. FAST ATTACK M1, BUSO/V3/V4 ACTIVATION & SKILL CASTING
-- ============================================================================
local CombatState = {
    Combo = 0,
    HitSender = nil,
    RegisterAttack = nil,
    RegisterHit = nil,
}

local function ResolveNetRemotes()
    local netFolder = Path(ReplicatedStorage, "Modules", "Net")
    if not netFolder then
        return
    end
    local netMod = SafeRequire(netFolder)
    if netMod and type(netMod.RemoteEvent) == "function" then
        pcall(function()
            CombatState.RegisterAttack = CombatState.RegisterAttack or netMod:RemoteEvent("RegisterAttack", true)
            CombatState.RegisterHit = CombatState.RegisterHit or netMod:RemoteEvent("RegisterHit", true)
        end)
    end
    CombatState.RegisterAttack = CombatState.RegisterAttack or netFolder:FindFirstChild("RE/RegisterAttack")
    CombatState.RegisterHit = CombatState.RegisterHit or netFolder:FindFirstChild("RE/RegisterHit")
    if CombatState.HitSender == nil then
        CombatState.HitSender = false
        pcall(function()
            local gMod = SafeRequire(ReplicatedStorage:FindFirstChild("Global"))
            if gMod and type(gMod.SendHitsToServer) == "function" then
                CombatState.HitSender = gMod.SendHitsToServer
                return
            end
            local envFn = getsenv or getmenv
            if type(envFn) == "function" then
                CombatState.HitSender = envFn(netFolder)._G.SendHitsToServer or false
            end
        end)
    end
end

local function HitPartOf(model)
    if not model then
        return nil
    end
    return model:FindFirstChild("Head")
        or model:FindFirstChild("UpperTorso")
        or model:FindFirstChild("HumanoidRootPart")
        or model:FindFirstChildWhichIsA("BasePart")
end

local function ChooseFarmWeapon()
    local stats = Path(LocalPlayer, "Data", "Stats")
    local meleeLv = (stats and Path(stats, "Melee", "Level") and stats.Melee.Level.Value) or 0
    local swordLv = (stats and Path(stats, "Sword", "Level") and stats.Sword.Level.Value) or 0
    local pref = (swordLv > meleeLv) and "Sword" or "Melee"
    return FindTool(pref, true) or FindTool("Melee", true) or FindTool("Sword", true) or FindTool("Blox Fruit", true)
end

local function EnsureBuso()
    local ch = GetBody()
    if ch and not ch:FindFirstChild("HasBuso") then
        task.spawn(InvokeCommF, "Buso")
    end
end

local function ActivateV3()
    local commE = Path(ReplicatedStorage, "Remotes", "CommE")
    if commE then
        pcall(commE.FireServer, commE, "ActivateAbility")
    end
end

local function ActivateV4()
    local ch = GetBody()
    if not ch then
        return false
    end
    local energy = ch:FindFirstChild("RaceEnergy")
    local transformed = ch:FindFirstChild("RaceTransformed")
    if not energy or energy.Value < 1 or (transformed and transformed.Value) then
        return false
    end
    local awk = FindTool("Awakening")
    local rf = awk and awk:FindFirstChild("RemoteFunction")
    if rf then
        pcall(rf.InvokeServer, rf, true)
        return true
    end
    return false
end

local function FastAttackTarget(primaryModel, extraModels)
    MaintainSimRadius()
    EnsureBuso()
    local tool = ChooseFarmWeapon()
    if tool then
        EquipTool(tool)
    end
    ResolveNetRemotes()
    local mainPart = HitPartOf(primaryModel)
    if not mainPart then
        return
    end
    CombatState.Combo = (CombatState.Combo % 3) + 1
    if CombatState.RegisterAttack then
        pcall(CombatState.RegisterAttack.FireServer, CombatState.RegisterAttack, 0.4, CombatState.Combo)
    end
    local extra = {}
    for _, m in ipairs(extraModels or {}) do
        if m ~= primaryModel then
            local ok, _, hrp = IsAliveModel(m)
            if ok and hrp and (hrp.Position - mainPart.Position).Magnitude < 65 then
                local hp = HitPartOf(m)
                if hp then
                    table.insert(extra, { m, hp })
                end
            end
        end
    end
    if type(CombatState.HitSender) == "function" then
        if pcall(CombatState.HitSender, mainPart, extra) then
            return
        end
    end
    if CombatState.RegisterHit then
        pcall(CombatState.RegisterHit.FireServer, CombatState.RegisterHit, mainPart, extra)
    end
end

local LastKeyTapAt = 0
local function CastPvpKey(keyCode, aimPos)
    if os.clock() - LastKeyTapAt < 0.45 then
        return
    end
    LastKeyTapAt = os.clock()
    pcall(function()
        if aimPos then
            local mouse = LocalPlayer:GetMouse()
            if mouse then
                mouse.Hit = CFrame.new(aimPos)
            end
        end
        local vim = game:GetService("VirtualInputManager")
        vim:SendKeyEvent(true, keyCode, false, game)
        task.wait(0.08)
        vim:SendKeyEvent(false, keyCode, false, game)
    end)
end

-- Bring nearby same-area mobs tightly under hover point
local function BringNearbyMobs(anchorPos, allowedNames)
    local enemies = workspace:FindFirstChild("Enemies")
    if not enemies then
        return {}
    end
    local list = {}
    for _, mob in ipairs(enemies:GetChildren()) do
        if not allowedNames or allowedNames[mob.Name] then
            local ok, hum, hrp = IsAliveModel(mob)
            if ok and hrp and (hrp.Position - anchorPos).Magnitude < 320 then
                pcall(function()
                    hrp.CanCollide = false
                    hrp.AssemblyLinearVelocity = Vector3.zero
                    if (hrp.Position - anchorPos).Magnitude > 6 then
                        hrp.CFrame = CFrame.new(anchorPos)
                    end
                    hum.WalkSpeed = 0
                    hum.JumpPower = 0
                end)
                table.insert(list, mob)
            end
        end
    end
    return list
end

-- ============================================================================
-- 9. PUBLIC SERVER SCANNER & HOPPER (PREFERS FREE SLOTS FOR 2 HELP ACCOUNTS)
-- ============================================================================
local JoinedServers = ReadJsonFile(JOINED_SERVERS_FILE) or {}
do
    local now = os.time()
    for jid, ts in pairs(JoinedServers) do
        if type(ts) ~= "number" or now - ts > 1800 then
            JoinedServers[jid] = nil
        end
    end
end

local function ScanPublicServers()
    local out = {}
    local seen = {}
    -- 1. Roblox Public Servers HTTP API
    local req = ResolveHttpRequest()
    if req then
        local url = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&excludeFullGames=true&limit=100"):format(game.PlaceId)
        local ok, resp = pcall(req, { Url = url, Method = "GET" })
        if ok and type(resp) == "table" and type(resp.Body) == "string" then
            local dok, decoded = pcall(HttpService.JSONDecode, HttpService, resp.Body)
            if dok and type(decoded) == "table" and type(decoded.data) == "table" then
                for _, sv in ipairs(decoded.data) do
                    local jid = tostring(sv.id or "")
                    local pl = tonumber(sv.playing) or 0
                    local mx = tonumber(sv.maxPlayers) or 12
                    if jid ~= "" and jid ~= game.JobId and pl < mx and not seen[jid] then
                        seen[jid] = true
                        table.insert(out, { jobId = jid, players = pl, maxPlayers = mx })
                    end
                end
            end
        end
    end
    -- 2. In-game __ServerBrowser fallback
    if #out == 0 then
        local sb = ReplicatedStorage:FindFirstChild("__ServerBrowser")
        if sb then
            for page = 1, 4 do
                local ok, list = pcall(sb.InvokeServer, sb, page)
                if ok and type(list) == "table" then
                    for jid, info in pairs(list) do
                        if type(jid) == "string" and jid ~= game.JobId and type(info) == "table" and not seen[jid] then
                            local pl = tonumber(info.Count) or 0
                            local mx = 12
                            if pl < mx then
                                seen[jid] = true
                                table.insert(out, { jobId = jid, players = pl, maxPlayers = mx })
                            end
                        end
                    end
                end
                if #out >= 25 then
                    break
                end
            end
        end
    end
    return out
end

local function TeleportToJobId(jobId, placeId)
    if type(jobId) ~= "string" or jobId == "" or jobId == game.JobId then
        return false
    end
    StopTween()
    QueueAutoLoad()
    JoinedServers[game.JobId] = os.time()
    JoinedServers[jobId] = os.time()
    WriteJsonFile(JOINED_SERVERS_FILE, JoinedServers)

    local targetPlace = tonumber(placeId) or game.PlaceId
    if targetPlace == game.PlaceId then
        local sb = ReplicatedStorage:FindFirstChild("__ServerBrowser")
        if sb then
            task.spawn(pcall, sb.InvokeServer, sb, "teleport", jobId)
        end
    end
    task.spawn(function()
        pcall(TeleportService.TeleportToPlaceInstance, TeleportService, targetPlace, jobId, LocalPlayer)
    end)
    return true
end

local function PublishMainSync(phase, needHelp, extra)
    if Role ~= "MAIN" then
        return
    end
    local sky = Lighting:FindFirstChildOfClass("Sky")
    local moonLabel = "Normal"
    if (sky and string.find(sky.MoonTextureId, "9709149431", 1, true)) or Lighting:GetAttribute("MoonPhase") == 5 then
        moonLabel = "Full Moon"
    elseif (sky and string.find(sky.MoonTextureId, "9709149052", 1, true)) or Lighting:GetAttribute("MoonPhase") == 4 then
        moonLabel = "Near Full Moon"
    end
    local payload = {
        mainName = LocalPlayer.Name,
        mainUserId = LocalPlayer.UserId,
        mainTeam = (LocalPlayer.Team and LocalPlayer.Team.Name) or Config.Team,
        mainRace = tostring(GetData("Race") or ""),
        sea = GetSea(),
        placeId = game.PlaceId,
        jobId = (phase == "HOPPING") and "" or game.JobId,
        phase = phase,
        needHelp = needHelp == true,
        tier = State.CurrentTier,
        gears = State.GearCount,
        moon = moonLabel,
        players = #Players:GetPlayers(),
        maxPlayers = Players.MaxPlayers,
        updatedAt = os.time(),
    }
    if type(extra) == "table" then
        for k, v in pairs(extra) do
            payload[k] = v
        end
    end
    State.Phase = phase
    WriteJsonFile(SYNC_FILE, payload)
end

local function HopRandomServer(reason, maxPreferredPlayers)
    maxPreferredPlayers = maxPreferredPlayers or 9
    SetStatus(Tr("Đang đổi server: ", "Hopping server: ") .. tostring(reason or ""))
    PublishMainSync("HOPPING", false)
    local servers = ScanPublicServers()
    table.sort(servers, function(a, b)
        local aFit = (a.players >= 3 and a.players <= maxPreferredPlayers) and 0 or 1
        local bFit = (b.players >= 3 and b.players <= maxPreferredPlayers) and 0 or 1
        if aFit ~= bFit then
            return aFit < bFit
        end
        return a.players < b.players
    end)
    local fired = 0
    for _, sv in ipairs(servers) do
        if not JoinedServers[sv.jobId] then
            TeleportToJobId(sv.jobId, game.PlaceId)
            fired = fired + 1
            task.wait(0.2)
            if fired >= 4 then
                break
            end
        end
    end
    if fired == 0 then
        -- Clear history if all servers were visited
        table.clear(JoinedServers)
        WriteJsonFile(JOINED_SERVERS_FILE, JoinedServers)
        QueueAutoLoad()
        pcall(TeleportService.Teleport, TeleportService, game.PlaceId, LocalPlayer)
    end
    task.wait(12)
end

-- ============================================================================
-- 10. FRUIT RANDOM & AUTO STORE BACKGROUND LOOP
-- ============================================================================
local HoldFruitForCyborgV3 = false

task.spawn(function()
    local nextGachaAt = 0
    local storedSkip = setmetatable({}, { __mode = "k" })
    while IsRunning() do
        if Config.Enabled and type(Config.Fruit) == "table" then
            if Config.Fruit.Random and os.clock() >= nextGachaAt then
                pcall(InvokeCommF, "Cousin", "Buy")
                nextGachaAt = os.clock() + 120
            end
            if Config.Fruit.Store and not HoldFruitForCyborgV3 then
                local containers = { LocalPlayer.Character, LocalPlayer:FindFirstChildOfClass("Backpack") }
                for _, ct in ipairs(containers) do
                    if ct then
                        for _, tool in ipairs(ct:GetChildren()) do
                            if tool:IsA("Tool") and not storedSkip[tool] and (tool:FindFirstChild("EatRemote", true) or string.find(tool.Name, "Fruit", 1, true)) then
                                local orig = tool:GetAttribute("OriginalName")
                                if type(orig) == "string" and orig ~= "" then
                                    local res = InvokeCommF("StoreFruit", orig, tool)
                                    if res ~= true then
                                        storedSkip[tool] = true
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
        task.wait(3)
    end
end)

-- ============================================================================
-- 11. BLOX FRUITS V2, V3, GHOUL V3 HELP, MIRAGE BLUE GEAR, LEVER & V4 TRIAL
-- ============================================================================
local Doors = {
    Human = Vector3.new(29236.645, 14890.664, -206.42139),
    Mink = Vector3.new(29021.082, 14890.664, -379.87592),
    Fishman = Vector3.new(28224.113, 14890.664, -211.6206),
    Skypiea = Vector3.new(28968.242, 14919.313, 234.31606),
    Cyborg = Vector3.new(28492.775, 14895.664, -422.77484),
    Ghoul = Vector3.new(28673.205, 14890.365, 454.80374),
}

local TrialCenters = {
    Human = Vector3.new(10044.15, 10019.37, 89.04),
    Ghoul = Vector3.new(-11693.02, 10011.22, 85.4),
}

local FightCenter = Vector3.new(28700.875, 14889.656, -154.111)
local WaterCenter = Vector3.new(25029.346, -4.25, 12478.964)
local TempleCenter = Vector3.new(28750, 14900, 0)
local LeverPos = Vector3.new(28575.182, 14936.628, 72.31637)
local MysteriousForcePos = Vector3.new(3032.78, 2280.85, -7325.48)
local TreeSide = Vector3.new(3740, 0, -8032)
local ArowePos = Vector3.new(-1992, 125, -73)
local AlchemistPos = Vector3.new(-2777.6, 73, -3571.4)
local GhoulHelpSpot = Vector3.new(-355, 73, 295)

local V3Tools = {
    "Last Resort",
    "Agility",
    "Water Body",
    "Heavenly Blood",
    "Energy Core",
    "Heightened Senses",
}

local TrialLocationNames = {
    "Trial of the Machine",
    "Trial of Speed",
    "Trial of Strength",
    "Trial of Water",
    "Trial of the King",
    "Trial of Carnage",
    "Trial of Flames",
}

-- Listen to Blox Fruits NotificationStack for Trial Complete / Fail / Full Moon Ends
task.spawn(function()
    local pg = LocalPlayer:WaitForChild("PlayerGui", 20)
    local notif = pg and pg:WaitForChild("Notifications", 20)
    local stack = notif and notif:WaitForChild("NotificationStack", 20)
    if not stack then
        return
    end
    local seen = setmetatable({}, { __mode = "k" })
    local function inspectLabel(lbl)
        if not lbl:IsA("TextLabel") then
            return
        end
        local function readText()
            if not lbl.Visible then
                return
            end
            local clean = (lbl.Text:gsub("<[^>]*>", ""):gsub("&lt;", "<"):gsub("&gt;", ">"))
            if clean == "" then
                return
            end
            if seen[lbl] == clean then
                return
            end
            seen[lbl] = clean
            if tonumber(clean) or clean == "GO!" or string.find(clean, "^<Trial of") then
                State.CountAt = os.clock()
                return
            end
            local low = string.lower(clean)
            if string.find(low, "completed your trial", 1, true) or string.find(low, "all trials have been completed", 1, true) then
                State.DoneAt = os.clock()
                StopTween()
            elseif string.find(low, "failed a trial", 1, true) then
                State.DoneAt = nil
                State.CountAt = 0
                State.FailAt = os.clock()
                StopTween()
            elseif string.find(low, "full moon ends", 1, true) then
                State.MoonEndAt = os.clock()
            end
        end
        TrackConn(lbl:GetPropertyChangedSignal("Text"):Connect(readText))
        TrackConn(lbl:GetPropertyChangedSignal("Visible"):Connect(function()
            task.delay(0.1, readText)
        end))
        readText()
    end
    for _, ch in ipairs(stack:GetChildren()) do
        inspectLabel(ch)
    end
    TrackConn(stack.ChildAdded:Connect(inspectLabel))
end)

local function HasV3()
    for _, tName in ipairs(V3Tools) do
        if FindTool(tName) then
            return true
        end
    end
    return false
end

local function IsFullMoon()
    local sky = Lighting:FindFirstChildOfClass("Sky")
    if sky and string.find(sky.MoonTextureId, "9709149431", 1, true) then
        return true
    end
    return Lighting:GetAttribute("MoonPhase") == 5
end

local function IsNearFullMoon()
    local sky = Lighting:FindFirstChildOfClass("Sky")
    if sky and string.find(sky.MoonTextureId, "9709149052", 1, true) then
        return true
    end
    return Lighting:GetAttribute("MoonPhase") == 4
end

local function IsMoonReadyForTrial()
    local ct = Lighting.ClockTime
    if IsFullMoon() then
        return not (ct > 5 and ct < 12)
    end
    -- If MoonPhase 4 (Near Full Moon) and ClockTime >= 16.5, Full Moon rises at 18:00 (~90s)
    if IsNearFullMoon() and ct >= 16.5 then
        return true
    end
    return false
end

local function RaidTimerVisible()
    local rt = Path(LocalPlayer, "PlayerGui", "Main", "TopHUDList", "RaidTimer")
    return rt ~= nil and rt.Visible
end

local function InTemple()
    local _, _, hrp = GetBody()
    return hrp ~= nil and (hrp.Position - TempleCenter).Magnitude < 1200
end

local function NearTrialRoom()
    local _, _, hrp = GetBody()
    local locs = Path(workspace, "_WorldOrigin", "Locations")
    if not hrp or not locs then
        return false
    end
    for _, p in ipairs(locs:GetChildren()) do
        if p:IsA("BasePart") and table.find(TrialLocationNames, p.Name) and (p.Position - hrp.Position).Magnitude < 1500 then
            return true
        end
    end
    return false
end

local function ArenaForcefield()
    return Path(workspace, "Map", "Temple of Time", "FFABorder", "Forcefield")
end

local function InPvpFight()
    local ff = ArenaForcefield()
    return InTemple() and ff ~= nil and ff:IsA("BasePart") and ff.Transparency ~= 1 and RaidTimerVisible()
end

local function InPvpArena(pos)
    local ff = ArenaForcefield()
    if ff and ff:IsA("BasePart") then
        return (pos - ff.Position).Magnitude < (ff.Size.Magnitude / 2)
    end
    return (pos - FightCenter).Magnitude < 350
end

local function LoadTempleModel()
    local map = workspace:FindFirstChild("Map")
    if not map then
        return nil
    end
    local existing = map:FindFirstChild("Temple of Time")
    if existing then
        return existing
    end
    for _, stash in ipairs({ ReplicatedStorage:FindFirstChild("MapStash"), ReplicatedStorage }) do
        local tm = stash and stash:FindFirstChild("Temple of Time")
        if tm and tm:IsA("Model") then
            pcall(function()
                tm.Parent = map
            end)
            return tm
        end
    end
    return nil
end

local function EnterTempleOfTime()
    if InTemple() then
        return true
    end
    LoadTempleModel()
    local npc = Path(workspace, "NPCs", "Mysterious Force")
    local forcePos = (npc and npc:GetPivot().Position) or MysteriousForcePos
    local _, _, hrp = GetBody()
    if not hrp then
        return false
    end
    if hrp.Position.Y <= forcePos.Y - 300 then
        local base2d = Vector3.new(forcePos.X, 0, forcePos.Z)
        local dirVec = Vector3.new(hrp.Position.X, 0, hrp.Position.Z) - base2d
        local dir = (dirVec.Magnitude > 1) and dirVec.Unit or (TreeSide - base2d).Unit
        local sidePt = base2d + dir * (TreeSide - base2d).Magnitude
        if (Vector3.new(hrp.Position.X, 0, hrp.Position.Z) - sidePt).Magnitude > 60 then
            if not MoveTo(sidePt + Vector3.new(0, 60, 0), Tr("Bay ra sườn Đại Thụ...", "Flying to Great Tree side..."), 60) then
                return false
            end
        end
        if not MoveTo(Vector3.new(sidePt.X, forcePos.Y + 50, sidePt.Z), Tr("Bay lên đỉnh Đại Thụ...", "Climbing Great Tree..."), 35) then
            return false
        end
    end
    if not MoveTo(forcePos, Tr("Vào Đền Thời Gian (Mysterious Force)...", "Entering Temple of Time..."), 7) then
        return false
    end
    for _ = 1, 3 do
        StopTween()
        LoadTempleModel()
        local reply = InvokeCommF("RaceV4Progress", "Teleport")
        local waitEnd = os.clock() + 3
        while os.clock() < waitEnd and not InTemple() do
            task.wait(0.1)
        end
        if InTemple() then
            return true
        end
        local msg = string.lower(tostring(type(reply) == "table" and reply[1] or reply))
        if string.find(msg, "strong force", 1, true) or string.find(msg, "come back later", 1, true) then
            SetStatus(Tr("Đền đang vướng vòng Trial khác, đợi hoặc đổi server...", "Temple busy (strong force)..."))
            return false, "busy"
        end
        MoveTo(forcePos, nil, 7)
    end
    return InTemple()
end

local function GetDoorSpot(raceName)
    local part = Path(workspace, "Map", "Temple of Time", tostring(raceName) .. "Corridor", "Door", "Door", "RightDoor", "Union")
    if part and part:IsA("BasePart") then
        return part.Position
    end
    return Doors[raceName]
end

local function PlayerAtAnyDoor(plr)
    if not plr or not plr.Character then
        return false
    end
    local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
    if not hrp then
        return false
    end
    for _, dPos in pairs(Doors) do
        if (hrp.Position - dPos).Magnitude < 28 then
            return true
        end
    end
    return false
end

local function CountDistinctRacesAtDoors()
    local races = {}
    local count = 0
    for _, plr in ipairs(Players:GetPlayers()) do
        if PlayerAtAnyDoor(plr) then
            local r = Path(plr, "Data", "Race")
            local rv = r and tostring(r.Value) or plr.Name
            if not races[rv] then
                races[rv] = true
                count = count + 1
            end
        end
    end
    return count
end

-- ============================================================================
-- 12. GEAR SPENDING ("A-B-A") & TIER / TRAINER STATUS CHECK
-- ============================================================================
local BlockedGearCombos = {
    AAB = "Gear4",
    BBA = "Gear4",
    ABB = "Gear4 Gear2",
    BAB = "Gear4 Gear3",
    BAA = "Gear4 Gear2",
    ABA = "Gear4 Gear3",
}

local function NextGearSlot(clockInfo)
    if type(clockInfo) ~= "table" or type(clockInfo.RaceDetails) ~= "table" then
        return nil
    end
    local lv = tonumber(clockInfo.RaceLevel) or 0
    if lv < 2 then
        return "Gear1"
    end
    if not clockInfo.HadPoint then
        return nil
    end
    local rd = clockInfo.RaceDetails
    local totalAB = (tonumber(rd.A) or 0) + (tonumber(rd.B) or 0)
    if totalAB <= 2 then
        return "Gear" .. tostring(totalAB + 2)
    end
    local g = rd.Gears or {}
    local blocked = BlockedGearCombos[tostring(g[1]) .. tostring(g[2]) .. tostring(g[3])] or ""
    for _, slot in ipairs({ "Gear2", "Gear3", "Gear4" }) do
        if not string.find(blocked, slot, 1, true) then
            return slot
        end
    end
    return nil
end

local function RefreshTierAndSpendGear()
    if GetSea() ~= "Sea3" then
        return
    end
    local clock = InvokeCommF("TempleClock", "Check")
    if type(clock) == "table" and type(clock.RaceDetails) == "table" then
        local rd = clock.RaceDetails
        local lv = tonumber(clock.RaceLevel) or 0
        if lv >= 1 then
            if not State.LeverPulled then
                State.LeverPulled = true
                WriteJsonFile(LEVER_FILE, { Done = true })
            end
        end
        if clock.HadPoint then
            local slot = NextGearSlot(clock)
            if slot then
                local choice = GearPlan[slot] or "Omega"
                SetStatus(Tr("Đang gắn Gear ", "Spending Gear ") .. slot .. " (" .. choice .. ")...")
                InvokeCommF("TempleClock", "SpendPoint", slot, choice)
                clock = InvokeCommF("TempleClock", "Check") or clock
                if type(clock) == "table" and clock.HadPoint and NextGearSlot(clock) == slot then
                    local alt = (choice == "Alpha") and "Omega" or "Alpha"
                    InvokeCommF("TempleClock", "SpendPoint", slot, alt)
                    clock = InvokeCommF("TempleClock", "Check") or clock
                end
                SendWebhook(
                    "⚙️ Đã Mở Khoá & Gắn Gear Mới!",
                    "Đã gắn **" .. tostring(slot) .. "** theo cấu hình `" .. tostring(Config.Main.Gear) .. "`.",
                    5814783
                )
            end
        end
        rd = clock.RaceDetails or rd
        lv = tonumber(clock.RaceLevel) or lv
        local base = (lv >= 2) and 1 or 0
        State.GearCount = math.min(base + (tonumber(rd.A) or 0) + (tonumber(rd.B) or 0), 4)
    end

    local code, cnt, price = InvokeCommF("UpgradeRace", "Check")
    State.UpgradeCode = tonumber(code)
    State.UpgradeCount = tonumber(cnt) or 0
    State.UpgradePrice = tonumber(price) or 0
    if State.UpgradeCode ~= nil and not State.LeverPulled then
        State.LeverPulled = true
        WriteJsonFile(LEVER_FILE, { Done = true })
    end

    -- Compute Tier 0..6
    if State.UpgradeCode == 5 and State.GearCount >= 4 then
        State.CurrentTier = 6
    elseif State.UpgradeCode == 8 and State.GearCount >= 4 then
        State.CurrentTier = 5
    else
        State.CurrentTier = State.GearCount
    end
end

-- ============================================================================
-- 13. PULL LEVER ("GẠT CẦN" - MIRAGE BLUE GEAR + TEMPLE LEVER)
-- ============================================================================
local function FindMirageGear(mirageModel)
    for _, d in ipairs(mirageModel:GetDescendants()) do
        if d:IsA("MeshPart") and d.Transparency < 1 then
            if d.Name == "Part" or string.find(d.MeshId, "10153114969", 1, true) then
                return d
            end
        end
    end
    return nil
end

local function FindMiragePeak(mirageModel)
    for _, d in ipairs(mirageModel:GetDescendants()) do
        if d:IsA("MeshPart") and string.find(d.MeshId, "6745037796", 1, true) then
            return d
        end
    end
    return nil
end

local function RunPullLeverStep()
    if GetSea() ~= "Sea3" then
        SetStatus(Tr("Đang qua Sea 3 để Gạt Cần...", "Traveling to Sea 3 for Lever..."))
        InvokeCommF("TravelZou")
        task.wait(10)
        return
    end
    if not HasItem("Mirror Fractal") or not HasItem("Valkyrie Helm") then
        SetStatus(Tr("Thiếu Mirror Fractal hoặc Valkyrie Helm để Gạt Cần!", "Missing Mirror Fractal or Valkyrie Helm!"))
        task.wait(5)
        return
    end

    PublishMainSync("PULL_LEVER", false)
    local prog = InvokeCommF("RaceV4Progress", "Check")
    if prog == 1 then
        SetStatus(Tr("Bắt đầu nhiệm vụ Đền Thời Gian...", "Starting Race V4 Temple quest..."))
        InvokeCommF("RaceV4Progress", "Begin")
        task.wait(1)
        return
    elseif prog == 2 then
        SetStatus(Tr("Vào Đền Thời Gian lần đầu...", "Entering Temple of Time..."))
        EnterTempleOfTime()
        task.wait(1)
        return
    elseif prog == 3 then
        SetStatus(Tr("Nói chuyện hoàn tất mở phong ấn...", "Continuing RaceV4Progress..."))
        InvokeCommF("RaceV4Progress", "Continue")
        task.wait(1)
        return
    end

    if InvokeCommF("CheckTempleDoor") then
        if EnterTempleOfTime() then
            local leverModel = Path(workspace, "Map", "Temple of Time", "Lever")
            local part = leverModel and leverModel:FindFirstChild("Part")
            local pos = (part and part:IsA("BasePart") and part.Position) or LeverPos
            if MoveTo(pos, Tr("Đang bay tới Gạt Cần Đền Thời Gian...", "Moving to Temple Lever..."), 7) then
                local prompt = (leverModel and leverModel:FindFirstChildWhichIsA("ProximityPrompt", true))
                if prompt and type(fireproximityprompt) == "function" then
                    pcall(fireproximityprompt, prompt, 1)
                end
                task.wait(2)
                State.LeverPulled = true
                WriteJsonFile(LEVER_FILE, { Done = true })
                SendWebhook("🔓 Đã Gạt Cần Thành Công!", "Tài khoản đã mở cửa Đền Thời Gian và gạt cần hoàn tất.", 3447003)
                SetStatus(Tr("Đã Gạt Cần xong! Chuyển sang Trial / Train V4...", "Lever Pulled! Moving to Trial..."))
            end
        end
        return
    end

    -- Need Blue Gear from Mirage Island
    local mirage = Path(workspace, "Map", "MysticIsland")
    if not mirage then
        HopRandomServer(Tr("Tìm Đảo Bí Ẩn (Mirage Island) lấy Bánh Răng Xanh", "Finding Mirage Island for Blue Gear"), 10)
        return
    end

    local gear = FindMirageGear(mirage)
    if gear then
        if MoveTo(gear.Position, Tr("Đang nhặt Bánh Răng Xanh (Blue Gear)!", "Collecting Blue Gear!"), 4) then
            task.wait(2)
            InvokeCommF("GetTempleDoorState")
        end
        return
    end

    local peak = FindMiragePeak(mirage)
    if peak then
        local standPos = (peak.CFrame * CFrame.new(0, 211.88, 0)).Position
        if MoveTo(standPos, Tr("Đang lên đỉnh Mirage nhìn Trăng...", "Moving to Mirage Peak..."), 10) then
            if Lighting.ClockTime > 6 and Lighting.ClockTime < 18 then
                SetStatus(Tr("Đang đợi trời tối trên đảo Mirage...", "Waiting for Night on Mirage..."))
                task.wait(3)
                return
            end
            local _, _, hrp = GetBody()
            local cam = workspace.CurrentCamera
            if hrp and cam then
                StopTween()
                local moonDir = Lighting:GetMoonDirection()
                hrp.CFrame = CFrame.new(hrp.Position, hrp.Position + moonDir)
                cam.CFrame = CFrame.new(cam.CFrame.Position, cam.CFrame.Position + moonDir)
                SetStatus(Tr("Đang nhìn Trăng & bật Tộc V3 cộng hưởng...", "Looking at Moon & activating V3..."))
                ActivateV3()
                task.wait(2.5)
                InvokeCommF("GetTempleDoorState")
            end
        end
        return
    end

    MoveTo(mirage:GetPivot().Position + Vector3.new(0, 280, 0), Tr("Đang bay tới Đảo Mirage...", "Flying to Mirage Island..."), 150)
end

-- ============================================================================
-- 14. RACE V2 & V3 UPGRADE (INCLUDING HelpGhoulV3 WITH 2 HELP ACCOUNTS)
-- ============================================================================
local HumanBosses = {
    { Name = "Diamond", Pos = Vector3.new(-1576.71, 198.59, 13.72) },
    { Name = "Jeremy", Pos = Vector3.new(2006.92, 448.95, 853.98) },
    { Name = "Orbitus", Pos = Vector3.new(-2172.73, 103.32, -4015.02) },
}
local KilledHumanBosses = {}

local function FindEnemyByName(namesMap)
    local enemies = workspace:FindFirstChild("Enemies")
    if enemies then
        for _, m in ipairs(enemies:GetChildren()) do
            if namesMap[m.Name] and IsAliveModel(m) then
                return m
            end
        end
    end
    for _, m in ipairs(ReplicatedStorage:GetChildren()) do
        if namesMap[m.Name] and IsAliveModel(m) then
            return m
        end
    end
    return nil
end

local function KillMobAt(mobNamesList, fallbackPos, statusText)
    local map = {}
    for _, n in ipairs(mobNamesList) do
        map[n] = true
    end
    local mob = FindEnemyByName(map)
    if mob then
        local ok, _, mHrp = IsAliveModel(mob)
        if ok and mHrp then
            local hover = mHrp.Position + Vector3.new(0, 20, 0)
            local _, _, myHrp = GetBody()
            if myHrp and (myHrp.Position - hover).Magnitude > 45 then
                MoveTo(hover, statusText, 18)
            else
                StopTween()
                if myHrp then
                    myHrp.AssemblyLinearVelocity = Vector3.zero
                    myHrp.CFrame = CFrame.new(hover)
                end
                local cluster = BringNearbyMobs(mHrp.Position, map)
                FastAttackTarget(mob, cluster)
            end
            return true
        end
    end
    if fallbackPos then
        MoveTo(fallbackPos + Vector3.new(0, 25, 0), statusText, 25)
    end
    return false
end

local function RunUpgradeV2V3Step()
    if GetSea() ~= "Sea2" then
        SetStatus(Tr("Đang qua Sea 2 để nâng Tộc V2 / V3...", "Traveling to Sea 2 for Race V2/V3..."))
        InvokeCommF("TravelDressrosa")
        task.wait(10)
        return
    end

    -- 1. Check Race V2
    local evolved = Path(LocalPlayer, "Data", "Race", "Evolved")
    local v2State = (not evolved) and InvokeCommF("Alchemist", "1") or -2
    if not evolved and v2State ~= -2 then
        if v2State == 0 then
            if MoveTo(AlchemistPos, Tr("Nhận nhiệm vụ Tộc V2 (Alchemist)...", "Taking Race V2 quest..."), 8) then
                InvokeCommF("Alchemist", "2")
            end
            return
        elseif v2State == 2 then
            if MoveTo(AlchemistPos, Tr("Trả nhiệm vụ lên Tộc V2...", "Completing Race V2..."), 8) then
                InvokeCommF("Alchemist", "3")
            end
            return
        elseif v2State == 1 then
            local f2 = workspace:FindFirstChild("Flower2")
            local f1 = workspace:FindFirstChild("Flower1")
            if not FindTool("Flower 2") and f2 and f2.Transparency < 1 then
                MoveTo(f2.Position, Tr("Đang nhặt Hoa Đỏ (Flower 2)...", "Picking Flower 2..."), 3)
                return
            end
            if not FindTool("Flower 3") then
                KillMobAt({ "Swan Pirate" }, Vector3.new(967.17, 72.97, 1180.76), Tr("Đang đánh Swan Pirate lấy Hoa Vàng...", "Farming Flower 3..."))
                return
            end
            if not FindTool("Flower 1") then
                if f1 and f1.Transparency < 1 then
                    MoveTo(f1.Position, Tr("Đang nhặt Hoa Xanh (Flower 1)...", "Picking Flower 1..."), 3)
                else
                    MoveTo(Vector3.new(-382, 73, 290), Tr("Đợi ban đêm để mọc Hoa Xanh (Flower 1)...", "Waiting Night for Flower 1..."), 20)
                    task.wait(3)
                end
                return
            end
            return
        else
            -- Bartilo prerequisite
            local bp = InvokeCommF("BartiloQuestProgress")
            if type(bp) == "table" and not bp.DidPlates then
                if bp.KilledSpring then
                    local plates = Path(workspace, "Map", "Dressrosa", "BartiloPlates")
                    if plates then
                        for i = 1, 8 do
                            local pl = plates:FindFirstChild("Plate" .. i)
                            if pl then
                                MoveTo(pl:GetPivot().Position, Tr("Giẫm ô Bartilo " .. i .. "/8...", "Stepping Bartilo plate " .. i), 3)
                                task.wait(0.25)
                            end
                        end
                    else
                        MoveTo(Vector3.new(-1837.7, 11, 1667.96), Tr("Bay tới khu ô chữ Bartilo...", "Moving to Bartilo Plates..."), 25)
                    end
                elseif bp.KilledBandits then
                    KillMobAt({ "Jeremy" }, Vector3.new(2006.92, 448.95, 853.98), Tr("Đang hạ Boss Jeremy (Bartilo)...", "Killing Jeremy..."))
                else
                    if MoveTo(Vector3.new(-461.5, 72.3, 300.3), Tr("Nhận nhiệm vụ Bartilo...", "Taking Bartilo quest..."), 10) then
                        InvokeCommF("StartQuest", "BartiloQuest", 1)
                    end
                    KillMobAt({ "Swan Pirate" }, Vector3.new(967.17, 72.97, 1180.76), Tr("Đánh 50 Swan Pirate (Bartilo)...", "Farming Swan Pirates..."))
                end
                return
            end
        end
    end

    -- 2. Check Race V3 (Wenlocktoad / Arowe)
    local v3State = InvokeCommF("Wenlocktoad", "1")
    if v3State == -2 then
        return
    elseif v3State == 0 then
        table.clear(KilledHumanBosses)
        if MoveTo(ArowePos, Tr("Nhận nhiệm vụ Tộc V3 (Arowe)...", "Taking Race V3 quest (Arowe)..."), 8) then
            InvokeCommF("Wenlocktoad", "2")
        end
        return
    elseif v3State == 2 then
        HoldFruitForCyborgV3 = false
        if MoveTo(ArowePos, Tr("Trả nhiệm vụ mở khoá Tộc V3!", "Unlocking Race V3!"), 8) then
            InvokeCommF("Wenlocktoad", "3")
        end
        return
    elseif v3State == 1 then
        local race = tostring(GetData("Race") or "")
        if race == "Human" then
            for _, b in ipairs(HumanBosses) do
                if not KilledHumanBosses[b.Name] and FindEnemyByName({ [b.Name] = true }) then
                    KillMobAt({ b.Name }, b.Pos, Tr("Nhiệm vụ Human V3: Hạ " .. b.Name, "Human V3: Killing " .. b.Name))
                    if not FindEnemyByName({ [b.Name] = true }) then
                        KilledHumanBosses[b.Name] = true
                    end
                    return
                end
            end
            SetStatus(Tr("Đang đợi Boss Diamond / Jeremy / Orbitus hồi sinh...", "Waiting Human V3 bosses..."))
            task.wait(3)
        elseif race == "Mink" then
            local _, _, hrp = GetBody()
            if hrp then
                local best, bestDist = nil, math.huge
                for _, ch in ipairs(CollectionService:GetTagged("_ChestTagged")) do
                    if ch:IsA("BasePart") and ch.Parent then
                        local d = (ch.Position - hrp.Position).Magnitude
                        if d < bestDist then
                            best, bestDist = ch, d
                        end
                    end
                end
                if best and MoveTo(best.Position, Tr("Nhiệm vụ Mink V3: Nhặt Rương...", "Mink V3: Collecting Chests..."), 3) then
                    if type(firetouchinterest) == "function" then
                        pcall(firetouchinterest, hrp, best, 0)
                        task.wait()
                        pcall(firetouchinterest, hrp, best, 1)
                    end
                end
            end
        elseif race == "Cyborg" then
            HoldFruitForCyborgV3 = true
            local held = nil
            for _, ct in ipairs({ LocalPlayer.Character, LocalPlayer:FindFirstChildOfClass("Backpack") }) do
                if ct then
                    for _, tl in ipairs(ct:GetChildren()) do
                        if tl:IsA("Tool") and string.find(tl.Name, "Fruit", 1, true) then
                            held = tl
                            break
                        end
                    end
                end
            end
            if not held then
                for name, entry in pairs(GetInventory(true)) do
                    if entry.Type == "Blox Fruit" or entry.Type == "PhysicalMoveset" then
                        InvokeCommF("LoadFruit", name)
                        task.wait(1)
                        break
                    end
                end
            else
                EquipTool(held)
                if MoveTo(ArowePos, Tr("Đang nộp Trái Ác Quỷ cho Arowe (Cyborg V3)...", "Delivering fruit to Arowe..."), 8) then
                    InvokeCommF("Wenlocktoad", "3")
                    HoldFruitForCyborgV3 = false
                end
            end
        elseif race == "Ghoul" and Role == "MAIN" and Config.HelpGhoulV3 then
            PublishMainSync("GHOUL_V3_HELP", true, {
                ghoulSpot = { GhoulHelpSpot.X, GhoulHelpSpot.Y, GhoulHelpSpot.Z },
            })
            InvokeCommF("EnablePvp")
            local targetHelper = nil
            for i = 1, math.min(2, #HelpAccounts) do
                local hp = Players:FindFirstChild(HelpAccounts[i])
                if hp and hp.Character then
                    local ok, _, hHrp = IsAliveModel(hp.Character)
                    if ok and hHrp and hp:GetAttribute("InSafeZone") ~= true and (hHrp.Position - GhoulHelpSpot).Magnitude < 250 then
                        targetHelper = hp
                        break
                    end
                end
            end
            if targetHelper and targetHelper.Character then
                local _, _, tHrp = IsAliveModel(targetHelper.Character)
                if tHrp then
                    SetStatus(Tr("Ghoul V3: Đang hạ Acc Help " .. targetHelper.Name .. "...", "Ghoul V3: Killing helper " .. targetHelper.Name))
                    local _, _, myHrp = GetBody()
                    if myHrp and (myHrp.Position - tHrp.Position).Magnitude > 35 then
                        MoveTo(tHrp.Position + Vector3.new(0, 6, 0), nil, 12)
                    else
                        StopTween()
                        if myHrp then
                            myHrp.CFrame = CFrame.new(tHrp.Position + Vector3.new(0, 5, 4), tHrp.Position)
                        end
                        FastAttackTarget(targetHelper.Character, {})
                    end
                end
            else
                MoveTo(GhoulHelpSpot, Tr("Ghoul V3: Đang đợi 2 Acc Help vào Sea 2 hỗ trợ...", "Ghoul V3: Waiting for 2 Helpers at Rose..."), 10)
            end
        elseif race == "Fishman" then
            local sbFolder = workspace:FindFirstChild("SeaBeasts")
            local foundSb = nil
            if sbFolder then
                for _, sb in ipairs(sbFolder:GetChildren()) do
                    local hrp = sb:FindFirstChild("HumanoidRootPart")
                    local hp = sb:FindFirstChild("Health")
                    if hrp and hp and hp.Value > 0 then
                        foundSb = sb
                        break
                    end
                end
            end
            if foundSb and foundSb:FindFirstChild("HumanoidRootPart") then
                local sbPos = foundSb.HumanoidRootPart.Position
                if sbPos.Y > -175 then
                    MoveTo(sbPos + Vector3.new(0, 38, 25), Tr("Fishman V3: Đang hạ Sea Beast...", "Fishman V3: Killing Sea Beast..."), 20)
                    EnsureBuso()
                    local ft = FindTool("Blox Fruit", true) or ChooseFarmWeapon()
                    if ft then
                        EquipTool(ft)
                        for _, kc in ipairs({ Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C, Enum.KeyCode.V }) do
                            CastPvpKey(kc, sbPos)
                        end
                    end
                end
            else
                local seaSpots = {
                    Vector3.new(-7550, 25, -5200),
                    Vector3.new(-9200, 25, -6800),
                    Vector3.new(-10800, 25, -4500),
                }
                State.SeaSpotIdx = ((State.SeaSpotIdx or 0) % #seaSpots) + 1
                MoveTo(seaSpots[State.SeaSpotIdx], Tr("Fishman V3: Bay ra biển tìm Sea Beast...", "Fishman V3: Searching Sea Beast..."), 40)
                task.wait(2)
            end
        elseif race == "Skypiea" then
            InvokeCommF("EnablePvp")
            local victim = nil
            for _, plr in ipairs(Players:GetPlayers()) do
                if plr ~= LocalPlayer and plr.Character and plr:GetAttribute("InSafeZone") ~= true and plr:GetAttribute("PvpDisabled") ~= true then
                    local pr = Path(plr, "Data", "Race")
                    local sameMarine = LocalPlayer.Team and plr.Team == LocalPlayer.Team and LocalPlayer.Team.Name == "Marines"
                    if pr and pr.Value == "Skypiea" and not sameMarine and IsAliveModel(plr.Character) then
                        victim = plr
                        break
                    end
                end
            end
            if victim and victim.Character then
                local _, _, vHrp = IsAliveModel(victim.Character)
                local _, _, myHrp = GetBody()
                if vHrp and myHrp then
                    if (myHrp.Position - vHrp.Position).Magnitude > 40 then
                        MoveTo(vHrp.Position + Vector3.new(0, 6, 0), Tr("Skypiea V3: Đang hạ " .. victim.Name, "Skypiea V3: Killing " .. victim.Name), 14)
                    else
                        StopTween()
                        myHrp.CFrame = CFrame.new(vHrp.Position + Vector3.new(0, 6, 4), vHrp.Position)
                        FastAttackTarget(victim.Character, {})
                    end
                end
            else
                HopRandomServer(Tr("Skypiea V3: Tìm server có người chơi Tộc Skypiea", "Skypiea V3: Finding Skypiea player"), 11)
            end
        else
            SetStatus(Tr("Đang làm nhiệm vụ V3 cho tộc " .. race .. "...", "Running V3 task for " .. race))
            task.wait(2)
        end
    end
end

-- ============================================================================
-- 15. RACE TRIAL SOLVERS (ALL RACES) & PVP ARENA COMBAT
-- ============================================================================
local function SolveCurrentRaceTrial(race)
    if TrialCenters[race] then
        -- Human / Ghoul wave kill
        local center = TrialCenters[race]
        local enemies = workspace:FindFirstChild("Enemies")
        local target = nil
        local bestDist = 1000
        if enemies then
            for _, m in ipairs(enemies:GetChildren()) do
                local ok, _, mHrp = IsAliveModel(m)
                if ok and mHrp then
                    local d = (mHrp.Position - center).Magnitude
                    if d < bestDist then
                        bestDist = d
                        target = m
                    end
                end
            end
        end
        if target then
            local _, _, mHrp = IsAliveModel(target)
            local _, _, myHrp = GetBody()
            if mHrp and myHrp then
                local hover = mHrp.Position + Vector3.new(0, 18, 0)
                if (myHrp.Position - hover).Magnitude > 50 then
                    MoveTo(hover, Tr("Trial " .. race .. ": Đang diệt quái...", "Trial: Killing mobs..."), 15)
                else
                    StopTween()
                    myHrp.AssemblyLinearVelocity = Vector3.zero
                    myHrp.CFrame = CFrame.new(hover)
                    local cluster = BringNearbyMobs(mHrp.Position, nil)
                    FastAttackTarget(target, cluster)
                end
            end
        else
            MoveTo(center + Vector3.new(0, 20, 0), Tr("Trial " .. race .. ": Đợi đợt quái...", "Trial: Waiting mob wave..."), 20)
        end
        return
    end

    if race == "Skypiea" then
        local fin = Path(workspace, "Map", "SkyTrial", "Model", "FinishPart")
        if fin then
            MoveTo(fin.Position, Tr("Trial Skypiea: Bay tới đích...", "Trial Skypiea: Flying to FinishPart..."), 4)
        end
    elseif race == "Mink" then
        local sp = workspace:FindFirstChild("StartPoint") or Path(workspace, "Map", "MinkTrial", "Ceiling")
        if sp then
            local offset = (sp.Name == "StartPoint") and Vector3.new(0, 2, 0) or Vector3.new(0, -5, 0)
            MoveTo(sp.Position + offset, Tr("Trial Mink: Đang chạy tới đích mê cung...", "Trial Mink: Moving to goal..."), 4)
        end
    elseif race == "Cyborg" then
        local roof = Path(workspace, "Map", "CyborgTrial", "Roof")
        if roof then
            MoveTo(roof.Position + Vector3.new(0, 50, 0), Tr("Trial Cyborg: Đang né bom trên mái...", "Trial Cyborg: Dodging bombs..."), 6)
        end
    elseif race == "Fishman" then
        local sbFolder = workspace:FindFirstChild("SeaBeasts")
        local bestSb = nil
        if sbFolder then
            for _, sb in ipairs(sbFolder:GetChildren()) do
                local hrp = sb:FindFirstChild("HumanoidRootPart")
                local hp = sb:FindFirstChild("Health")
                if hrp and hp and hp.Value > 0 and (hrp.Position - WaterCenter).Magnitude < 1200 then
                    bestSb = sb
                    break
                end
            end
        end
        if bestSb and bestSb:FindFirstChild("HumanoidRootPart") then
            local sbPos = bestSb.HumanoidRootPart.Position
            if sbPos.Y > -175 then
                local stand = sbPos + Vector3.new(0, 35, 25)
                MoveTo(stand, Tr("Trial Fishman: Đang đánh Sea Beast...", "Trial Fishman: Fighting Sea Beast..."), 18)
                EnsureBuso()
                ActivateV3()
                local fruitTool = FindTool("Blox Fruit", true) or ChooseFarmWeapon()
                if fruitTool then
                    EquipTool(fruitTool)
                    for _, kc in ipairs({ Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C }) do
                        CastPvpKey(kc, sbPos)
                    end
                end
            end
        else
            SetStatus(Tr("Trial Fishman: Đợi Sea Beast xuất hiện...", "Trial Fishman: Waiting Sea Beast..."))
        end
    end
end

local function FightPvpArenaAsMain()
    PublishMainSync("PVP_FIGHT", true)
    EnsureBuso()
    ActivateV4()
    ActivateV3()
    local bestFoe, bestHpRatio = nil, math.huge
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local ok, hum, hrp = IsAliveModel(plr.Character)
            if ok and hrp and InPvpArena(hrp.Position) then
                -- Attack non-allies first; also attack Helpers if Help.Reset is false
                local isHelp = ListContainsName(HelpAccounts, plr.Name, plr.DisplayName)
                if not isHelp or not (Config.Help and Config.Help.Reset) then
                    local ratio = hum.Health / math.max(hum.MaxHealth, 1)
                    if ratio < bestHpRatio then
                        bestHpRatio = ratio
                        bestFoe = plr
                    end
                end
            end
        end
    end

    if bestFoe and bestFoe.Character then
        local _, _, fHrp = IsAliveModel(bestFoe.Character)
        local _, _, myHrp = GetBody()
        if fHrp and myHrp then
            SetStatus(Tr("Vòng PvP: Đang hạ " .. bestFoe.Name .. " lấy điểm Gear...", "PvP Arena: Eliminating " .. bestFoe.Name))
            StopTween()
            myHrp.AssemblyLinearVelocity = Vector3.zero
            myHrp.CFrame = CFrame.new(fHrp.Position + Vector3.new(0, 6, 4), fHrp.Position)
            FastAttackTarget(bestFoe.Character, {})
            for _, kc in ipairs({ Enum.KeyCode.Z, Enum.KeyCode.X, Enum.KeyCode.C }) do
                CastPvpKey(kc, fHrp.Position)
            end
            return
        end
    end
    SetStatus(Tr("Vòng PvP: Đang đợi 2 Acc Help Reset / kết thúc vòng...", "PvP Arena: Waiting Helpers reset..."))
end

-- ============================================================================
-- 16. V4 TRAINING & FRAGMENT FARM ("Bone" OR "Cake" + HopNear 500 STUDS)
-- ============================================================================
local BoneMobNames = {
    ["Reborn Skeleton"] = true,
    ["Living Zombie"] = true,
    ["Demonic Soul"] = true,
    ["Posessed Mummy"] = true,
}
local BoneCenter = Vector3.new(-9515, 172, 5785)
local BoneQuestPos = Vector3.new(-9516.9, 172.1, 6078.5)

local CakeMobNames = {
    ["Cookie Crafter"] = true,
    ["Cake Guard"] = true,
    ["Baking Staff"] = true,
    ["Head Baker"] = true,
}
local CakeCenter = Vector3.new(-2077, 70, -12320)
local CakeQuestPos = Vector3.new(-2021.3, 37.8, -12028.7)

local LastV4TrainTry = 0
local LastBoneRollAt = 0
local LastPortalCheckAt = 0

local function HasStrangerWithin500()
    local _, _, myHrp = GetBody()
    if not myHrp then
        return false
    end
    for _, plr in ipairs(Players:GetPlayers()) do
        if not IsAllyPlayer(plr) and plr.Character then
            local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
            if hrp and (hrp.Position - myHrp.Position).Magnitude <= 500 then
                return true, plr.Name
            end
        end
    end
    return false
end

local function QuestGuiVisible()
    local q = Path(LocalPlayer, "PlayerGui", "Main", "Quest")
    return q ~= nil and q.Visible
end

local function RunV4TrainingStep()
    if GetSea() ~= "Sea3" then
        SetStatus(Tr("Đang qua Sea 3 để Train Tộc V4...", "Traveling to Sea 3 for V4 Training..."))
        InvokeCommF("TravelZou")
        task.wait(10)
        return
    end

    PublishMainSync("TRAINING", false)

    if Config.HopNear then
        local near, who = HasStrangerWithin500()
        if near then
            HopRandomServer(Tr("Có người lạ gần <500 studs (" .. tostring(who) .. ")", "Player within 500 studs (" .. tostring(who) .. ")"), 9)
            return
        end
    end

    -- Auto buy trainer upgrade whenever ready & affordable
    if (State.UpgradeCode == 2 or State.UpgradeCode == 4 or State.UpgradeCode == 7) then
        local frags = tonumber(GetData("Fragments")) or 0
        if frags >= (State.UpgradePrice or 0) then
            SetStatus(Tr("Đang mua nâng cấp V4 (" .. tostring(State.UpgradePrice) .. " Fragments)...", "Buying V4 Upgrade..."))
            InvokeCommF("UpgradeRace", "Buy")
            task.wait(1)
            RefreshTierAndSpendGear()
            return
        end
    end

    -- Trigger V4 Transformation whenever meter is full
    local ch = GetBody()
    if ch then
        local energy = ch:FindFirstChild("RaceEnergy")
        local transformed = ch:FindFirstChild("RaceTransformed")
        if energy and energy.Value >= 1 and (not transformed or not transformed.Value) and os.clock() - LastV4TrainTry > 6 then
            LastV4TrainTry = os.clock()
            SetStatus(Tr("Thanh nộ đầy! Đang bật thức tỉnh Tộc V4 để tính lượt Train...", "Activating Race V4 Awakening!"))
            ActivateV4()
        end
    end

    local area = string.lower(tostring(Config.trainingAreas or "Bone"))
    if area == "cake" then
        -- Check Cake Prince / Dough King boss first for +1,000 Fragments!
        local boss = FindEnemyByName({ ["Dough King"] = true, ["Cake Prince"] = true })
        if boss then
            KillMobAt({ boss.Name }, CakeCenter, Tr("Train V4 (Cake): Đang hạ " .. boss.Name .. " lấy 1.000 Frag...", "Killing " .. boss.Name))
            return
        end
        if os.clock() - LastPortalCheckAt > 12 then
            LastPortalCheckAt = os.clock()
            local sp = tostring(InvokeCommF("CakePrinceSpawner", true) or "")
            if string.find(sp, "open the portal", 1, true) or tonumber(string.match(sp, "(%d+)")) == 0 then
                InvokeCommF("CakePrinceSpawner")
            end
        end
        if not QuestGuiVisible() then
            if MoveTo(CakeQuestPos, Tr("Nhận nhiệm vụ khu Cake...", "Taking Cake quest..."), 10) then
                InvokeCommF("StartQuest", "CakeQuest2", 2)
            end
        end
        KillMobAt(
            { "Cookie Crafter", "Cake Guard", "Baking Staff", "Head Baker" },
            CakeCenter,
            Tr("Đang Train V4 & cày nộ khu Cake...", "Training V4 at Cake Land...")
        )
    else
        -- Bone Area + Auto Random Bone at Death King if Fragments needed
        local needFrags = (State.UpgradeCode == 2 or State.UpgradeCode == 4 or State.UpgradeCode == 7)
            and ((tonumber(GetData("Fragments")) or 0) < (State.UpgradePrice or 0))
        if needFrags and os.clock() - LastBoneRollAt > 15 and CountMaterial("Bones") >= 50 then
            LastBoneRollAt = os.clock()
            InvokeCommF("Bones", "Buy", 1, 1)
        end
        if not QuestGuiVisible() then
            if MoveTo(BoneQuestPos, Tr("Nhận nhiệm vụ khu Bone...", "Taking Haunted Castle quest..."), 10) then
                InvokeCommF("StartQuest", "HauntedQuest2", 2)
            end
        end
        KillMobAt(
            { "Reborn Skeleton", "Living Zombie", "Demonic Soul", "Posessed Mummy" },
            BoneCenter,
            Tr("Đang Train V4 & cày nộ khu Bone...", "Training V4 at Haunted Castle...")
        )
    end
end

-- ============================================================================
-- 17. MAIN ACCOUNT ORCHESTRATOR & HELPER AUTO-JOIN / ASSIST ORCHESTRATOR
-- ============================================================================
local LastTierCheckAt = 0
local LastHelperTeleportAt = 0

local function IsMyMainTurn()
    if #MainAccounts <= 1 then
        return true
    end
    local doneMap = ReadJsonFile(DONE_MAINS_FILE) or {}
    for _, accName in ipairs(MainAccounts) do
        local key = TrimLower(accName)
        if not doneMap[key] then
            return key == TrimLower(LocalPlayer.Name) or key == TrimLower(LocalPlayer.DisplayName)
        end
    end
    return true
end

local function RunMainStep()
    if not IsMyMainTurn() then
        SetStatus(Tr("Đang đợi Acc Main trước trong danh sách hoàn tất Tier...", "Waiting for earlier Main.Account to finish..."))
        task.wait(3)
        return
    end

    -- Step 1: Ensure Race V3 (and V2)
    if not HasV3() then
        if Config.AutoUpgradeRace then
            RunUpgradeV2V3Step()
        else
            SetStatus(Tr("Chưa có Tộc V3 (hãy bật AutoUpgradeRace)!", "Missing Race V3 (enable AutoUpgradeRace)!"))
            task.wait(3)
        end
        return
    end

    -- Ensure team matches Config.Team in Sea 3
    if LocalPlayer.Team and LocalPlayer.Team.Name ~= Config.Team then
        EnsureTeam(Config.Team)
    end

    if GetSea() ~= "Sea3" then
        SetStatus(Tr("Đã có V3! Đang qua Sea 3...", "Race V3 ready! Traveling to Sea 3..."))
        PublishMainSync("HOPPING", false)
        InvokeCommF("TravelZou")
        task.wait(10)
        return
    end

    -- Refresh Gear & Tier periodically
    if os.clock() - LastTierCheckAt > 4 then
        LastTierCheckAt = os.clock()
        RefreshTierAndSpendGear()
    end

    -- Step 2: Pull Lever ("Gạt Cần") if not yet pulled
    if not State.LeverPulled then
        if Config.AutoUpgradeRace then
            RunPullLeverStep()
        else
            SetStatus(Tr("Chưa Gạt Cần Đền Thời Gian (bật AutoUpgradeRace)!", "Temple Lever not pulled!"))
            task.wait(3)
        end
        return
    end

    -- Step 3: Check if Target Tier reached
    if State.CurrentTier >= Config.Main.Tier then
        local doneMap = ReadJsonFile(DONE_MAINS_FILE) or {}
        local myKey = TrimLower(LocalPlayer.Name)
        if not doneMap[myKey] then
            doneMap[myKey] = true
            WriteJsonFile(DONE_MAINS_FILE, doneMap)
            SendWebhook(
                "🏆 Hoàn Tất Kaitun Race V4!",
                "Tài khoản **" .. LocalPlayer.Name .. "** đã đạt **Tier " .. tostring(State.CurrentTier) .. "/" .. tostring(Config.Main.Tier) .. "** hoàn chỉnh!",
                3066993
            )
        end
        PublishMainSync("DONE", false)
        StopTween()
        SetStatus(Tr("ĐÃ HOÀN TẤT KAITUN V4 (Tier " .. State.CurrentTier .. "/" .. Config.Main.Tier .. ")!", "COMPLETED KAITUN V4!"))
        task.wait(5)
        return
    end

    -- Step 4: Active Trial / PvP Arena handling (highest priority once started)
    local race = tostring(GetData("Race") or "")
    if InPvpFight() then
        State.TrialStarted = false
        FightPvpArenaAsMain()
        LastTierCheckAt = 0
        return
    end

    if NearTrialRoom() or (RaidTimerVisible() and not InTemple()) then
        State.TrialStarted = true
        PublishMainSync("TRIAL_ACTIVE", true)
        SolveCurrentRaceTrial(race)
        return
    end

    if State.DoneAt and os.clock() - State.DoneAt < 90 and InTemple() then
        StopTween()
        PublishMainSync("PVP_FIGHT", true)
        SetStatus(Tr("Đã xong ải Trial! Đang đợi mở vòng PvP...", "Trial complete! Waiting for PvP round..."))
        task.wait(0.5)
        return
    end

    -- Step 5: Decide between V4 Training vs Full Moon Trial
    local readyForTrial = (State.UpgradeCode == 0) or (State.UpgradeCode == nil and State.GearCount == 0)
    if not readyForTrial then
        RunV4TrainingStep()
        return
    end

    if not Config.AutoTrial then
        SetStatus(Tr("Đã sẵn sàng vào Trial (AutoTrial đang tắt)...", "Ready for Trial (AutoTrial is false)..."))
        task.wait(2)
        return
    end

    -- Step 6: Ready for Trial -> Find Full Moon Server with free slots for 2 Helpers!
    local helpersInServer = 0
    for _, hName in ipairs(HelpAccounts) do
        if Players:FindFirstChild(hName) then
            helpersInServer = helpersInServer + 1
        end
    end
    local neededSlots = math.max(0, math.min(2, #HelpAccounts) - helpersInServer)
    local freeSlots = Players.MaxPlayers - #Players:GetPlayers()

    if not IsMoonReadyForTrial() then
        if Config.HopFullMoon then
            HopRandomServer(Tr("Tìm server Full Moon cho ải Trial", "Finding Full Moon server for Trial"), 12 - math.max(neededSlots, 2))
        else
            PublishMainSync("TRIAL_WAIT_TEAM", true)
            SetStatus(Tr("Đang đợi trăng tròn (Full Moon) trong server này...", "Waiting for Full Moon in current server..."))
            task.wait(3)
        end
        return
    end

    if neededSlots > 0 and freeSlots < neededSlots and Config.HopFullMoon and not InTemple() then
        HopRandomServer(Tr("Server Full Moon đầy chỗ cho 2 Acc Help, tìm server khác", "Server full for Helpers, hopping"), 9)
        return
    end

    -- Broadcast to 2 Help accounts to join this exact JobId & come to Temple Doors!
    PublishMainSync("TRIAL_WAIT_TEAM", true)

    local entered, reason = EnterTempleOfTime()
    if not entered then
        if reason == "busy" and Config.HopFullMoon and helpersInServer == 0 then
            HopRandomServer(Tr("Đền Thời Gian đang bận, đổi server Full Moon khác", "Temple busy, hopping"), 9)
        end
        task.wait(1)
        return
    end

    local doorPos = GetDoorSpot(race)
    if not doorPos then
        SetStatus(Tr("Tộc " .. race .. " không dùng cửa Đền Thời Gian!", "No Temple door for race " .. race))
        task.wait(3)
        return
    end

    if MoveTo(doorPos, Tr("Đang đứng trước cửa Tộc " .. race .. "...", "Moving to " .. race .. " Door..."), 5) then
        local racesAtDoors = CountDistinctRacesAtDoors()
        if not IsFullMoon() then
            SetStatus(Tr("Đợi Full Moon mọc lúc 18:00 trước cửa (" .. racesAtDoors .. "/3 Tộc)...", "Waiting Full Moon rise at door (" .. racesAtDoors .. "/3)..."))
            task.wait(0.5)
            return
        end
        if racesAtDoors >= 3 then
            SetStatus(Tr("Đủ 3 Tộc trước cửa (" .. racesAtDoors .. "/3)! Đang bật Tộc V3 mở ải Trial!", "3/3 Races at doors! Activating V3!"))
            ActivateV3()
            task.wait(0.5)
        else
            SetStatus(Tr("Đang đợi 2 Acc Help vào đứng trước cửa (" .. racesAtDoors .. "/3 Tộc)...", "Waiting for 2 Helpers at doors (" .. racesAtDoors .. "/3)..."))
            task.wait(0.6)
        end
    end
end

local function RunHelperStep()
    local sync = ReadJsonFile(SYNC_FILE)
    local syncFresh = type(sync) == "table"
        and type(sync.mainName) == "string"
        and sync.mainName ~= ""
        and (os.time() - (tonumber(sync.updatedAt) or 0)) < 75

    -- 1. If Main is hopping right now, wait patiently for Main's new JobId
    if syncFresh and sync.phase == "HOPPING" then
        StopTween()
        SetStatus(Tr("Acc Main (" .. sync.mainName .. ") đang tìm server mới, đợi tín hiệu...", "Main (" .. sync.mainName .. ") is hopping, waiting..."))
        task.wait(1.5)
        return
    end

    -- 2. Auto-travel Sea & Auto-Join Main's exact JobId whenever Main publishes a server!
    if syncFresh and type(sync.jobId) == "string" and sync.jobId ~= "" then
        local curSea = GetSea()
        if type(sync.sea) == "string" and sync.sea ~= "" and curSea ~= sync.sea then
            local rem = TravelRemotes[sync.sea]
            if rem then
                SetStatus(Tr("Đang chuyển sang " .. sync.sea .. " theo Acc Main...", "Traveling to " .. sync.sea .. " to join Main..."))
                QueueAutoLoad()
                InvokeCommF(rem)
                task.wait(8)
                return
            end
        end
        if game.JobId ~= sync.jobId then
            if os.clock() - LastHelperTeleportAt > 7 then
                LastHelperTeleportAt = os.clock()
                SetStatus(Tr("Đang tự Join vào server của Acc Main (" .. string.sub(sync.jobId, 1, 8) .. ")...", "Joining Main's server (" .. string.sub(sync.jobId, 1, 8) .. ")..."))
                TeleportToJobId(sync.jobId, sync.placeId)
            end
            task.wait(1.5)
            return
        end
    end

    -- 3. In the same server as Main -> check active Assist Mode!
    if syncFresh and sync.phase == "GHOUL_V3_HELP" and Config.HelpGhoulV3 and (HelperIndex == 1 or HelperIndex == 2) then
        local oppTeam = (sync.mainTeam == "Marines") and "Pirates" or "Marines"
        if not LocalPlayer.Team or LocalPlayer.Team.Name ~= oppTeam then
            EnsureTeam(oppTeam)
        end
        InvokeCommF("EnablePvp")
        local spot = GhoulHelpSpot
        if type(sync.ghoulSpot) == "table" and #sync.ghoulSpot == 3 then
            spot = Vector3.new(sync.ghoulSpot[1], sync.ghoulSpot[2], sync.ghoulSpot[3])
        end
        MoveTo(spot, Tr("Đang đứng hỗ trợ Main làm nhiệm vụ Ghoul V3...", "Assisting Main's Ghoul V3 quest..."), 6)
        return
    end

    -- Restore configured Team if previously switched for Ghoul V3
    if LocalPlayer.Team and LocalPlayer.Team.Name ~= Config.Team then
        EnsureTeam(Config.Team)
    end

    local race = tostring(GetData("Race") or "")

    -- 4. Inside FFA PvP Arena -> Auto Reset so Main wins immediately!
    if InPvpFight() then
        StopTween()
        if Config.Help and Config.Help.Reset then
            if not State.ResetDone then
                local _, hum = GetBody()
                if hum and hum.Health > 0 then
                    State.ResetDone = true
                    SetStatus(Tr("Xong ải Trial! Tự Reset nhân vật nhường Main thắng PvP!", "Trial complete! Resetting for Main!"))
                    hum.Health = 0
                    task.wait(3)
                    return
                end
            end
        else
            MoveTo(FightCenter, Tr("Đứng yên giữa sân PvP cho Main kết liễu...", "Standing at PvP center for Main..."), 6)
        end
        return
    end

    -- 5. Inside Trial Room -> Solve Helper's own Race Trial so all 3 doors pass!
    if NearTrialRoom() or (RaidTimerVisible() and not InTemple()) then
        State.ResetDone = false
        SolveCurrentRaceTrial(race)
        return
    end

    -- 6. Self-upgrade V2/V3/Lever if Helper isn't ready yet and Main doesn't urgently need door right now
    if Config.AutoUpgradeRace and not HasV3() then
        RunUpgradeV2V3Step()
        return
    end

    if GetSea() ~= "Sea3" then
        if not syncFresh or sync.sea == "Sea3" then
            SetStatus(Tr("Acc Help đang qua Sea 3...", "Helper traveling to Sea 3..."))
            InvokeCommF("TravelZou")
            task.wait(8)
        end
        return
    end

    if not State.LeverPulled and os.clock() - LastTierCheckAt > 8 then
        LastTierCheckAt = os.clock()
        RefreshTierAndSpendGear()
        if not State.LeverPulled and Config.AutoUpgradeRace and InvokeCommF("CheckTempleDoor") then
            RunPullLeverStep()
            return
        end
    end

    -- 7. Go inside Temple of Time & stand at Helper's Race Door ready for Main!
    if syncFresh and (sync.phase == "TRIAL_WAIT_TEAM" or sync.phase == "TRIAL_ACTIVE" or sync.phase == "PVP_FIGHT" or IsMoonReadyForTrial() or InTemple()) then
        if EnterTempleOfTime() then
            local doorPos = GetDoorSpot(race)
            if doorPos and MoveTo(doorPos, Tr("Acc Help đứng trực tại cửa Tộc " .. race .. "...", "Helper standing at " .. race .. " Door..."), 5) then
                local racesAtDoors = CountDistinctRacesAtDoors()
                if IsFullMoon() and racesAtDoors >= 3 then
                    SetStatus(Tr("Đủ 3 Tộc (" .. racesAtDoors .. "/3)! Acc Help bật Tộc V3 mở cửa!", "3/3 Races ready! Activating Helper V3!"))
                    ActivateV3()
                    task.wait(0.5)
                else
                    SetStatus(Tr("Đã đứng đúng cửa " .. race .. " (" .. racesAtDoors .. "/3 Tộc), đợi Main...", "At " .. race .. " Door (" .. racesAtDoors .. "/3), waiting..."))
                    task.wait(0.5)
                end
            end
        end
    else
        StopTween()
        local mainLabel = (syncFresh and sync.mainName) or "Main"
        local mainPhase = (syncFresh and sync.phase) or "Idle"
        SetStatus(Tr("Đã ở cùng server với " .. mainLabel .. " (" .. mainPhase .. "), chờ lệnh Trial...", "In Main's server (" .. mainPhase .. "), standing by..."))
        task.wait(1.5)
    end
end

-- ============================================================================
-- 18. HUD LIVE TELEMETRY, 1.5s SYNC HEARTBEAT & MAIN LOOP
-- ============================================================================
task.spawn(function()
    while IsRunning() do
        pcall(function()
            local race = tostring(GetData("Race") or "...")
            local sea = GetSea()
            local frags = tonumber(GetData("Fragments")) or 0
            local sky = Lighting:FindFirstChildOfClass("Sky")
            local moonTxt = "Normal"
            if IsFullMoon() then
                moonTxt = "Full Moon 🌕"
            elseif IsNearFullMoon() then
                moonTxt = "Near Full (4/5)"
            elseif sky then
                moonTxt = "Phase " .. tostring(Lighting:GetAttribute("MoonPhase") or "?")
            end
            SubInfoLbl.Text = string.format("%s  |  %s  |  %s  |  %d Frag", LocalPlayer.Name, race, sea, frags)
            StatsLbl.Text = string.format(
                "Tier: %d/%d  |  Gears: %d/4 (%s)  |  %s: %s\nMoon: %s (%.1fh)  |  Players: %d/%d",
                State.CurrentTier,
                Config.Main.Tier,
                State.GearCount,
                tostring(Config.Main.Gear),
                Tr("Gạt Cần", "Lever"),
                State.LeverPulled and Tr("Đã Xong ✓", "Done ✓") or Tr("Chưa", "Pending"),
                moonTxt,
                Lighting.ClockTime,
                #Players:GetPlayers(),
                Players.MaxPlayers
            )
            if Role == "MAIN" and Config.Enabled and State.Phase ~= "INIT" and State.Phase ~= "HOPPING" then
                local needH = (State.Phase == "TRIAL_WAIT_TEAM" or State.Phase == "TRIAL_ACTIVE" or State.Phase == "PVP_FIGHT" or State.Phase == "GHOUL_V3_HELP")
                PublishMainSync(State.Phase, needH, State.Phase == "GHOUL_V3_HELP" and {
                    ghoulSpot = { GhoulHelpSpot.X, GhoulHelpSpot.Y, GhoulHelpSpot.Z },
                } or nil)
            end
            local sync = ReadJsonFile(SYNC_FILE)
            if Role == "MAIN" then
                local presentHelpers = {}
                for _, hn in ipairs(HelpAccounts) do
                    if Players:FindFirstChild(hn) then
                        table.insert(presentHelpers, hn .. (PlayerAtAnyDoor(Players[hn]) and " [Door]" or " [In]"))
                    end
                end
                SyncLbl.Text = "Help Sync: " .. (#presentHelpers > 0 and table.concat(presentHelpers, ", ") or Tr("Đang chờ Help vào...", "Waiting Helpers..."))
            elseif type(sync) == "table" and sync.mainName then
                local same = (sync.jobId == game.JobId) and "✓ Cùng Server" or "↻ Khác Server"
                SyncLbl.Text = string.format("Main: %s (%s) • %s", tostring(sync.mainName), tostring(sync.phase), same)
            else
                SyncLbl.Text = Tr("Sync: Chưa thấy tín hiệu từ Acc Main", "Sync: Waiting for Main signal")
            end

            -- Periodic 5-minute Discord status report for Main
            if Role == "MAIN" and os.clock() - State.LastWebhookAt >= 300 then
                State.LastWebhookAt = os.clock()
                SendWebhook("📊 Báo Cáo Tiến Độ Kaitun V4 (5 Phút)", "Trạng thái hiện tại: **" .. tostring(State.Status) .. "**", 9067775)
            end
        end)
        task.wait(1.5)
    end
end)

GENV.__LootoraKaitunV4Cleanup = function()
    GENV.__LootoraKaitunV4Token = nil
    StopTween()
    if State.BlackScreen then
        pcall(function()
            RunService:Set3dRenderingEnabled(true)
        end)
    end
    for _, cn in ipairs(Connections) do
        pcall(function()
            cn:Disconnect()
        end)
    end
    table.clear(Connections)
    if HudGui and HudGui.Parent then
        pcall(HudGui.Destroy, HudGui)
    end
end

task.spawn(function()
    while IsRunning() do
        if not Config.Enabled then
            StopTween()
            SetStatus(Tr("Đang tạm dừng (Enabled = false)", "Paused (Enabled = false)"))
            task.wait(1)
        elseif Role == "IDLE" then
            StopTween()
            SetStatus(Tr("Tài khoản không nằm trong Main.Account hoặc Help.Account!", "Account not in Main.Account or Help.Account!"))
            task.wait(3)
        else
            local ok, err = pcall(function()
                if Role == "MAIN" then
                    RunMainStep()
                else
                    RunHelperStep()
                end
            end)
            if not ok then
                warn("[Lootora Kaitun V4 Error]", err)
                task.wait(1)
            end
        end
        task.wait(0.15)
    end
end)
