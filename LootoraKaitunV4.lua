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
-- 5. FLUENT DARK-GLASS UI + TOP STATUS BANNER + LOOTORA "L" FLOATING ICON
-- ============================================================================
local State, UIActions, HudGui, SetStatus, SendWebhook, ResolveHttpRequest, SessionStartClock
local UI = {}
do
local LOOTORA_ICON_B64 = "iVBORw0KGgoAAAANSUhEUgAAAGAAAABgCAYAAADimHc4AAAumElEQVR42o2debBtd1XnP+u39xnu9PLG5L2MEJBAJkMYJISEQUCFMIUKAiJ2qd2t0NBqWZat3ZRtd6F/tFa3XQ6AqG0pIo0EITIE7QpzDBEhhkASMg/v5Q333fnec87+/Vb/sX/jPucmvqr73rv3nrPP3r9hre/6ru9aPxnOLamIoKqoKiICQPjZrD+qIOD/eqrXpp8LEt8TL9ReYOr9Gi8v/rtZF6e83pP8ae+xfZMgKJpdP3yCpsv5cWjfJO1HxZ8B4j/cj5lm96jq367En8f3dv7U+TfGmDhoswY0/ExEsjFpH0xF/D1JfKT2RmZ9sL+77HfhdWFMJRvjWe8VBTXiv9M0wU82Cf4vEUE0G1SluE4x7yLxumHi4uDHxRMurNldG8TsvnbCy+py9WrxSwkfkD9gfIowfgZFca5B3QRVl16n/ibCH9euHCE9nKrGS8b7EBCMf4MBBRfvgWJHKdpeNkydlOs6vksVlWzywirPNmXc2cVohKXsUAGoMKZuv9Tfcxh4Ff98EhdgvnhF0lSGO6tBSSYorMT2TrS7z/3IhYFHLdZtIVIz7O+nNzhEv3eQureAVHMgPcQIIgYEjAiKiePU3qpMmaZ2IhRVC7YdLZXwav9gqqCKAep4/QrjJ0bE+NeAc+30GW1XQTK3fhrDjCio2mIcBLBqcXaHptlgc3ySjdExRs0qDkWqPhU1qi7b9QT705q6bBcFMxiXxtz8Hs1t1WzjmibAiME5h7Xb9Ht7WVq6iOH803EMaJodJuMtJs0m1o5QZ9uVmdlOERNXgEq7aiRs62hvs381M8mqaQLCBdVPjAiCwUg0UohmS0g7vsRPcvnIyfDFPS9gpKZn5hn2Fhn0F+lVPaxusLp1H8ub9zB2W1TVEIN4C6DRImmyb+VHhJEdzi1pvkXSDMoMk21o7A693hL7919J3TvM9tYmG5uPszM6iXM7oA2IAwWTP47kljQsOI22uDU3mhvf7HXBLwTXKXEnhhU1bV41+QTtXmna1LejlZnYYNE6xgxq+maRxf6ZnDF/DsN6wNr4Po6t34HD0jN9UButxdStSendZBYKioMSn7W9TWd32Lv/B9m7/wWsrhxjefkuJs1pjAhC3w+yS9tMXeGEE1rwg6v5IKbHlDjAwT/tapm7z5P+6xdSF0skcKPR9OWvkTT/3icEE+p3pd+FTi2qhvn6TA6fcRnzwzkeWfl/rO48Rq8aAn4nzIZG0efFHVBCTPG2u31U6yzONhw+/Erq4QUcO/qP7Gw9gqnabZ92s0bnJk/q/jtrVUu0Kdmkx+0rGWAs3FIGAbVc11oALcnGIf2u+5rcWWoHoUW0iPH3I6g2OAt7h8/h/IOXc3LnVh47/S169Ryizk9cctIqmsCSSG6C/I0EWCbtzDt1qIUjR17DaGx54sRtGLGICM7Z1nRkF0xIQssNLx2bHsdYO5DUP7qLT+uthxYDng9K/HjVJ532PBYo45fk3JUWLESkFwYm38n5g3kHa62lJ/t5xllXs20f4KFTX6Guh9kkJJ8QfJS2kKTcmll8gcPhrHLk7Neytb3JsSe+1A6+glpHhhkzGOmtu2icfZUAFtufibQooEUO3uSEAfboRmlvXLQcZsX5gXMFdIwrVhXBZXYlRzhKmFkpgkRNPskvinC/4eeoQ5wiqjiPYkTTdYypsbLC3cdupmfO5rz9VzGxO4hU+QYoYHxYX+n5NFlYMYKdjDnrzFexvTPixMnbqKsKVHE4MN7GafkI7crWcpXHgQkD7Dwe9/ga1zou59qB9UhC8+8lX+safUxy3n71ZFC39SPtV3tv7XUlvMcvmPD7YKPVw1LVFqlpHi+rYkgLQ51mQY5BzIT7nvgiA3M+B+efxdhug1SZKRM/Pu2XKXa+pC3VNNvs3fs8xOzjxMnbqaqet9UJCrpsxQOIkXZK/UVdx/u1jr7F4ahLq8+5bA3vTmkkB+piOCNCu821hbwme7gwShomoouSxAdwfhuJfzYJsUG2cFx+ZxE1p0lUvztbrL7Dwydv48D88xjW+7HatPY/7rhE95jcPkY6QBv6vb0sLl3MseO3+hXjZ8ilrY4E85K2omq7ssNqV3Xt9zO5oifnSYxQDmRcsUXUVgxMi4ySzUVLaqPdIYl60Bw1FXRDWEcuLhrNqCBHdnFVxDn/jA6hZqzLHF+9n7OXXtQGlGKYCrUAM8VCiGDthL17n8/KykNMxif9VnOlbZSSGnBhNag3Hc62psNPinMurnrN/9YnpUoy4znj95JRG5ItjIze6FhYT55puelJI6uSkFkiJ8UjJsX6Z3cBewXPHXaSaxedkZrT2/eidsiBuWfS2FHrD8Iwt6sLkwcb7QqfMBichakOsb52D1VVxQ2YiKi0nTXCwWwCOqPaAREFC5lsezahoohJdl2x2XbPgyItCLgCcopMkXn5RGkGlJOr1chuJt+Q7i+CxAgUtFhMaWmFmMpxfP1eDixciqFCsVPEpulgRaxrWFy6iM2No1i7ldk45wejszpdMDkpImofwMykpHfnKcWbtJbMUyfT+0Ho4GoipZHNj0etGUqR9itiLi2WAEbEB5PpvSYiZI2LKyfW4wRL6bmCyQVHJYbN5jHGDewZnot14yLSb82sJjuqaqmqBer+YTY3H0GMlLFN5v3TWGjhjCKZV7rg6YTC7jbFr2Y/8a5lRgOHJJhix2o2wZoNkmrnDuIvXGe3aKLfMz+YhyAl8ioxCx6WMs2c+d1mWd1+nD1zT8vuM/NzYWWICOomDAdHmEwaJuMVRNooV12icJNddp5qSE5UOqt9Ksmi7JKAmb2Fg+3NgoHI2k5NWm62OqSXdHa5ZmYsx3Ex3zGTOZIprkmFwozlSRvxfqESYXN0goE5RG0WcJE11bjTEoLB0eufyWjnFIoNRHHC0TrN5qmmqHE276QdvKGdPFT2O8njET9JASrKLrsmd6hxRHQqNRMYU2V2pichQGXWSwI/K6SYQTuEXjB1ifZoXze26zinDOp9qDaeyteEgmJGRytMtYfxeCUjzlxx8eD5VXPYames6ALkeczeTrJmVGly0MktisSQxNtrg5EqRevS3QF+IYhEPxUcqtO01vOUawkGZKZVlC6NIYlEkACvOzDc+UA1Mh5qcG7MyG4x7O3z9E14CMEkOOgQU4HpYyfr8YaniEiXuPL21253p1oMf+6/QlKlzDmoBnYyyz+YisoIzWQTa12RzChiCPEmMadxpZM/i3SJZBlg7QSAMtPwlLFMtn91KqLwy9a1kNU//ajZoG/20mWrTFrFDjEDRGqcHfnArHMX2YSEOMAVt5qzf5ohC1dy85ohGBVQQ8noKKaqMAYmk9OMx2tcesmlLC3O+3hEZvgZIcSVJg8KM9OiKpnJDAGZ8e+TnAgvYXa29XSmV8gkBOI6YoJ2hMbNFr1qAeNBRKDKTE4li/Q8y+kIydwA50qMR4Ra5fYwheeKEWXmgUXyBZomX/12NqZGjNCMV2jGY156zSv464/+NTd/4dMcPLgH1UmRwC9BlOIClBX/CFJGAkb8EKjBhOFQ/P9MHGAVg2KyFU4WhyR4GoO6Ii+cUrcFPJVeSVZGVYRk8XgxtV7CoV1MoLtigwLtdK5ZBk0BW7fEX2UM1jns+BTG7OG1r3kT7373v+eVr7yWXt+wvLyGc5npyxQami1C0ZA5xhNnLQUnKt63SJnw6chRAk2cxAJ5biCQQAk1pUxiewOBHwt5Eol+1CWDpCkgrIv0D+2yiQ4FRaZ0OW42UZaWepbOK/mX/JNbMqyirgy2cUzGK/R6S1z/5nfwnvf8PNdc80LEwPbWxFPYEmUz08A1UyQInSRmMC0SkVD7O0NjLSIGY0xKdqrLTJHiNO7tLA2tMfdh8qSO5AtTs2nN8hBKkZyvZ2luNB/kIl2lKRmiXbSgiZuXTMykIYFiCulJVQnNZIJrNpmb28/1b/w3vPe9P8cLX/RcADY2xu0WrQ2VqVr7nSdSukAzuhjXSkc0EdBVGHipUDEYMYybhmc+4yLW19c5cfwJqrqHC3FN9iwVYDMY2oVhqp3/qBQ7S2NutBPUeZVHHdJw6Q2B+StDDMlWmpZuKvLwLS0she6lpeYznYxP5DbjdQ4ePMwNN/wM//Znf4rnXnlZO/DrI0CoKhN5BFVwLuURutY/mCMXJCAZ5Kriyjft7pYKU9XoeJtXv+oVfP++B/j8zZ9jUM3R2MbHH01BgUuG6aOhynK8KaeWhZIhq+jpmkAaRgznfUVNkU9tbabn6Ha185IFGhEHZ7ILZToXHVd+XWEnG7z1x9/Bb/32f+NpTzsbgM2NcYtjjIl4WqaYi8AxlTnfhCNSIKYeRCSKWaioEGoqUwM9XvnD17Jv334+f/PfY8wQY3dQGqwnIRKtne/olJfI9RtTg4+kCFw8YAmitUDlK9R5jlTDZAXSTcsEdxJlkWKE4FyVXYWa3QBIdcIb33gdT3va2aytblHXPYyRSAEHbkm8bXaa0c6FRNLbV2nhnIpgtGXkgy9rJ6zFO23GqsK5mn1nnMfzX3ApVVUj7EekRmTis29Vysrh/O4Oqx6cSgwq892dw88pOjwko7IFL9EJ64yQKfgqVz5s+0mtrVTJeBmVguBiSgelmQOEtbVVP4ntSnVOC11qrtbD+ZRk0DlmgolcSmHizhavS2pNj5EaqBBT06sHbG7DNVe/kHPO20/TPItzzrqA5ZWjGNPDWm8FxGZKEudzUeqFZEThgiI+rZoxqio+QdlhBwrk1j6bKWJXl0V0fsZj8js6lGJjFH5Ac0WZlpFqTGxgMrMiWOtwLn2pcz6c1yRRzLgcHz16p9pRLecRiYZ0R7vyq6rHoD9PVS3SWOFtb38t423hyJFDvPpHX8zWaJPhYJ66N6SSGhHPwKopaA8NOeWgsFC8b5HAznv06AO/LDYuUpkhJZl0mJ3JCtZepkXcJRqV8ndKV2ecDZCSawEClrauNTNOvRQ0M0XaoR66+lHJaOiMbMUZj8Z8wNc0ytr6hNXVET/5E2/iute8jGOPjTl93PHe9/wkF190KadWNxhtKUqNkV7mb0yG8KQIyoKuNOFEV1IYxbC6lNZ07fPVU2PnhayScecJjfoPkxThdocnqn9FZ8jFPRrBYEzVYmjSgBemygnO43+NO1OmfUpHAphYnhZFOWcxVY+DB8/ih174It75zjfx4he/kJWTlsbCzlbD/j1n8+kb/5hP3vRZbvzE5/nOd+5kY+MkpioELwXYKNFnu4DCzgy5iIigSFm0ImkH1OKdWJ75IUMOiXtwhdBVpYwc8vhHO+q1DoveUgLGFDmEwNUUoikv0FJTFkWEpM9UcJPLXwScgx+48Dm85YY38+brX8elF5/D6io8cP8WuFa5bUTYWm+Ym5/nPe96C+/62bdwyy3/zN/87af4zGc/y/GTj2KMJIl7HtlrmhqTFWvkDIJLWvgURWep1VqiskAilJuq+EAwavyK7NauaEFQiHR2VEyES6GPp7OCykRLm8Q3JgvklRmKbZd2T+RfWtdnUYwxPPTYw/zBB/+Mv7nxH7jyiit5w3U/xsUXXcGp42NsY1AHg4Fhz7zhEx/7Bp/45Ge487v/xOnTx1ldb3WvqrYYeMgHvyTl1I+lydaui3xRlgH2f9UpMOhStmWgM1UrkItM8xRcLrp02snPBRxfYa1meVwtzFB0My4zQarZPXrCUKVFZJkpirSIrylomh1WVk6yvLzCnd/9Dn/98Y/xjre9jXf9zC+xerw1G9Zs8J/e9zt86nOfYWQ3qJlgKutNrdcFBfJRtaPhztXUAS64RKnnMvkZFQCmUAaEwgRx2cC5jH6W6BSlAzFbK1UypzkXZDTnYtpgy1pfPKGtuUimKP3fufZralHkGapAgRfcvJcnqsMYR3+gLC3U1LXlw3/+B9x6+y3s3Vezb1/Fx2/6S/7v3/0pg4Flaa6i1wdjFNUmJptStJ3nx50fbBcLP/BsQL64QlCmmU8N1zDTSuXA9bhoYHIpXfpv+t6EWFBK8K/ZdnUBs3gn3CowyAY4mZMWkgb+vtxweT41hDXaEQYUHkct6ATbjBiPN4EGY/p87MaP0ZtzrG+s8OnP3USvXqSx24wnm1g3xrom0TJePtmKHjXbaaU6I0/y5LlyFxUdRQDja8ToBLFKQT9HAbOPBsvV3/7MCTEKjR5Bc3mKRATUipMqHGHV58mSBCPVlxPNrMCMXFUn6R8isQAFtV1jTltzouKwFgZ1j29+6xscP3mMB+59kPsfvpu5QY/G7aBMkoAsRq4Z14TG4DQyDSbzX5J8kmhOYuYCXI0WuXYZksvNSY7vI7UqaTJC1slJHvhoqZsJTlclRrEtDK08SggTINkqTkIHdVAZsoDGZdBLy4yYahz8VFeS6AKJENAiVc36xuPc8S+3c+9996Asg+wHbVB1rfhYNUay2hEhzwJ4caGoFts/VWEGqyJxJ0jYASUq0SxsyGfVJVsmwTSF8tSQ5UkRsEYBVMtCFlswoy5aX+2wVqPEUVQxlWBMNaOCMyf/ytIW0egCPS0NolVSOKtDsdQ6AUbc9q0v8vjRR4EG68Y+aZLJKQMPFLeTK7IhKaOX61yToCuv2NS8zlN3qRPOXbUUYVbi+1RKNWvKxEmWFwky7FxQ1aYDIxAVQ+XlZ862A69OPdpoDVcPh8NECXjC/xprB3bT3IlTnAHEIupTjSbQH2OEiq98/Ytsb28h0sO6ps0HhFUsNka2Jq9fKIbKFQWkOpUxzLbzdAIVxFCnSr4cSmmKfDM61kX9f8rPu5Dm01RzKyI4v/LbTFlFJam+Fmof3LQD73wpqXOlss34uMOpm6rjypVvSYYohDXqXUiqUqTyztLSAMb0ePSx+9vJNj0vmPI7X4KvC/R8J7CUpCZMlZgmsyBSBp4zayhaw153V3SMC0Sni8xykjTOV6ip0mjrNUm6gIqq6qNU7IwtS4NFkAYxBuegcS0+sk6JZQMCxoBVh3GSwdAsoz9j6TtJdK+oL/WOBRYuEoDi9UOmrjLQIUlmGCtzssSikSKlWgK+TlSQFT22tGxCa4kp8GlWCfRq0RuBOIDG6Uwtp3jHKzEhJlHyoEgs9KirHo1V5vr7ePPL3oHIAsjAF4Eo1rbIxFrFNrbA/eqgcUpjNQtsStohPqTkrFS+ADJ5owS8bj3banw1jSmK/XJyT8OOUDdbEdiJ6lVLqCmJDMrIxQSIzJTkQjv0U+ZITEdKnmtMNHO4we5Xdc2o2WKuXuJ/vvePee6l17I13gZTYZ1rB7dRnFVfodQWgattf9ZOhsN681SoMQqVRRogk1eiS7eMVVNg5O/VmLbK3dqd5K8ysVdL00tS4EWtTypDjX5SNJOvu8IMuULikzax6aYPowWNWFjL4odsfzhC/4UQk0rU3vTqPuPxDmfuO5s/e9/Hsabit//P+5gbGLAjrG3aOMAPtA0yQm2lHWHwnQuT4Ur7qt7/KIiamEZ1RRWLDw7Uxx9atf8aAVNh6iHNZEyv7nP2+c+N6ui8LCDWEoddkDPEJS+ajVtetBGWSYaCst1h8nrbllZ1RQViKgIptUGixL4MoYWB8SurZ4ZMGuWsg0/nj/7zx4Eh//F33s7OzgmwI9BNrLVxcqOVy6gIp+AssRbN5RWNmu/aVJEpapLKLgZ9pk2eiCBVmxUzVR9Qmp0VDp1zMW991wcYLh7CNTveh5VMb3DIZXpRiwg8ljEVSoikB1K/yLRTUW6Ki+bVvZ2KFglRbqc+Vvwqa4VPFXU1ZGIN+xbP4fd/9S8464xz+dU/+ndsjZ6gVxms3QYmLW4wBWHespja3qh1rk3UWNfK4+kmgAo5kKc7AgVgouRQjEFMH1MNqXpzSNWjGW1jpOba63+Fn/7Nz7K84bj/rlvoDc5oqYupuhB9sgKqTGQsSbKjblqXr4Wgu42ES+q5lH5IZ7MlCWNZWimeJTFUGCpGdoe3vuwXOcAz+Y0//EW+/9BtzM/vx7qGOsLQNg5o8xGp0CIwn0Gb6lQ61exlwR6xeC50XUm0hxqDSI2phtSDeUY7IwZze3n6xc/gBa/7Bc688AVsbWxz77c/x3DpIJPReiapScLaCPCU3bUi3Z4VkudS0vNJVissItSaETBC1ndHU3Fm0YIFk1HCIQvUbvfa9NkaLfMjz3831z3vBm766t9x822fYG5uP9Y6/7oa6GNMTWVMpmORiHzUR9vGKWp0uqIFLZP/gWeiRTViBJUKwVD150H67OzAhZdcw+t++pfYe85zWFmGydaIsw5VnHX2AR64cyfqgbKUSrcMIRMcTHfdSk1NklTRSCoQb2vEJCntNFfGSakwTqXHXqYi+Iiyq4IIKcY+25M1Ljryct54xa/w2NHTfOxLv0tdV6irvGA2cEIVRkxWI5DZVB+cGTGpkM1IykrF4XExIS+0yjlM5e19hal6QMVka4ulg0d41dt/hpe8/scR6bN+esSRgwNG4xE3fei/c/s//BWI9bbcJkvQbcY0w/p047PpYC3TDOWiXf/DmkLFkFjGVJjmCoGuZKKttnZLMFLT2BFLc2fy+st+k2o0zxfu/VMePvFPDAdn4XSc6SwTjFOXum4Z40thu30gVGcEXmWdZLsDWtlhVQ/A1DRbm/QG8zz31e/gh97w8+w5cj4nTjfsmZ9wwQUD7r7zbj7ye7/FsbtuoR7WuKZBXRMFVNMlNDpDFJCJFaQUiZDlxGPteqvlyQrexVMRkoLkoOoq0m4RLklh9wPKEFPRjEe89vJf4+D8sznRnORLd/45RoZYN/LqSkFxON0BtnBOaRpvwkzYeTU0TYtY/MpHwTYu1qTl1HZxP3UPU/VpRiOMOC656ke59oaf59CFL+DUqrJ8qmFxThnOG278yMf5wl99ALf1OL2FOex4PS6K1EaBFNyF3Z4TbMLuTQNDYbl0HXiiNcKd18h0WVGAXVN6h0Lx7EGn6bMz3uaKC67jivPfiOK47+SXOXrqQXrVIqrj1vx4L9aCg5Hn2sFUQl0ZjNG2LsBk/Rf8h00ax3gyxmnTTqb2IqEnpgIV7GgLqZRnXf4SXvT6n+Xws1/Bxthwelnp94X1U4+ycarhe7c/yOf+5P3U9Yi6cjTjTVStZ0pdUWCnGZ6f2YBQdgFGksGzKHfPKvBNMmk13eB2F56lFJ0E8q3CKcz15nnFJT/H1gTmFuGuR27xH2bbsD94fxWqUM5v2niorg39XkVjFdPYtiWah3C2aUVa8/PzIDXOjoERMEdVDVsd0XgNMXDhxVfzvFe/h6df+WomrmZ1DawoK8e+ywN3f5PFvUe46JLncPOn/wDjToHr0zQj0AniU4/dHhNFwZ+U/YZEEwNctHrUXLMkhSbIqZvSFtdln0iJbOZUF6WYeA5Qr5X87TRrvOjpN3BG7wpOb21gqzGPnbyjrZJyo5ggUZW2XYK2RHNdGera0e/V9GqDEcfYBaZSGA4HLMwNaazlvvvu46Mf/UtOHH+Cum79jbOb9Pt7eOaVr+XSl76TA09/GaNmjuVlGMxbjn3/i3z7Hz7M40cf59wr3szhc57JZz/065x44HaqnqGZbHo1dzA7ri06z0FNlJU7iioQyqKQQquUD5lKkVuPzTyyYqI6qKO6xc9SpAY7aRtfkehw9Os+P3jeW1lZtYxNxer6E2zuPIJgvW4yiymdREfbH/RZmDdsrNuYTxjOLXDGnj6I5YknHufmz32ZG2/8JF/+8ldZXX08rpqlpcNcdMX1XPzid3LgvOexvlOzsqogE1ZPfIXvfOVDPPTPN0M9x8HnXI9dfZSbP/BBJhvLVP0ertlBnEWdi72LRPMGUlk7tSm2Uzs4n5l10RJbcmbkXEcuJ606Okm9pEzITmsoJMk9KjGMm21+4PDlnLVwOcfXN5FejWqVlBX5jYacgpsgBv7kT/6cq69+PhdeeAHOwfr6mO997x6+8Y1b+eIXb+Hrt97GY4+e8FHzhEp6nHnkWTzjshs459K3Mdz/LAyOjU0Y2y1OPvxV7v7aH/LI925GrVAvnM/g0BVsHr2Dk8e/SdUfUPWHuGa75TiwsaQ1dbLSDqQP7XC6xYhZZWm3qlJ2M+EeaGT8jrYFGpQJZ7LuiWTdQoo6rGC9trnozJdS10tUgxVUHItzRzh7/5WcWv8kldmDcxP/IC0NrM5SSc0tt3yJl7zkR3j9615DYyfcc/d3+fa3v8Xa+il/R0OEAXNzBzly/pU8+8ob2P+0V7Pt9rO+PWG0ogx6Wxy9/zPc840/48RDt2KbDer+HqQ/B6ZidOKf0fEy9XCx3dmubbWGadsDJN1rah6WitIrv3kdztqsSaDmovHOppBOzVies45wsrAwtYRiBilr2A15XyDJ9KKh1YDFSM05Z1yOE0fVNzhgZ+K45vJf5dFT3+b0xqOI7GmrUpi0wY6PAwaDJZ54YoMPfPBDwFZMuBsD8/Nnc+DQ1Zz/jGs4csFLWDj4LHaccHrNoTJB7TKPPvB5Hrrjwyw/ejvWNqnua3waWANO+QIjgUmO6x3QZOrinK/erb/FAKHn0VDpFyXqYGd1CShVgppX+vqFXccG1HGApeCOJAe8QlaCNKE2wqDex7hpWo0JhlGzxWDuUn7iZTfytbt+lwdO/CNrmydo3GlgHG+wsVtUZon5uX3MDc9lfm4vi3su5NBZV7Pv8DUsHrgIxDButthYdZh+zWT7QR6591M8fvdHWT3+L7H57zOfeTFvuv4G9h84h83NHcQIvbpqv3o1xvhGfNLqkCZNE5V5RdTqI/HKtAUao8mYM5b6fOgDv8d3v3cXxsz5LrymbF5QdGDcpbZIdboKVbVFQa38L/VowH8v0hHLBmV0UMx6Ctg1Gk2WwTDa2WA4dyHXXfUBtu0xTq/dz8rWg4wmq1htEOnTH57BYOEQw8W99PqHmOhedpo5Jk5RGTPeHEPVZ6LK6eXbefT+T3D0wU+ztf5wfLjLL7+Kt73tp3jJK16DyB42Nnd8XrltklFXBlOLj9Y9Kx/FYC1NbERSftpLmtvCQGFxzxKTrQd4/3//NYzpdTixXD/VortuW5scpYZ8guSLWj0KaunePH3kMnuTNSyVZDErMYztDiN7kgPDmp3tpMeuKwO6w8bmiLp3gANLh9k7/xImto2JqRTtW+gpDY6t0YiNnRFWJwwX5hnML7I1epxH7vscD973MU4fv5XJeL31DMMlrrrqGl77urfz3Be8DFPN8cTxFcbjo9Smdf7BsUZBcN6IQ/LKz2TTJai1BXp9Q1UJ5xyZ4zfe/1ucPHWCqtqDc03W+l6KQpOyH+cM6lpBpEpxlncCdaRLhazjoRStZ0Tylo9tfa9vKMB3Hv8yz73gDaxtb7Tr3/eCqLRqG1VMGkZ2h51GaZyilWL6AljsxGFdhdMlhvUijZzi9PLXePjbN/H4o3/P+sq9HgXBoUPnct1r38Tr3/TjnHv+xZxesxw/fhrn1qh7FYN+5c1MRY7s2qBdMvtNLJBL7RiUqq7ahJJpxWCHD+/n0Yfv4uN/83GMGWJtk8VHgY0ymV8JgoS8uXI2VQJqTNGvzkfCUojZmMFdxNWfyVYcjp5Z5OsPfIorzv8RfuDgq3h0eQ1kEre7WocFmonFWr87+jX9/oDeYIBVWNte5vjKl3ns2Bc4dvwLrK58n6ZZ858/x+WXXcHr33A9b3jjm9l34HyOPrHO40eXmTQN/b4B7fkibkkxokqmttYpykA1mJ02KVSZClPhzVF7jYN75/kf7/99trbWqKqlNq7R1AM7byComkfJkklhsvMNRKZa74uC9AcL7aWcpaoWGS5dxdqp2xAdFVxI3nEEWv6/kgGKoZZ53nzFL3PFkbegLNFUjrE4xs4xboSJMygV1VAwgx1Gk+McP30HD564lfsf/wynVu7E2UkMzs85+2m8/OXX8mOvuZ7Lr3ghCwt7WF3b5PTKJta1tHZjfbYsqK5NEA14lOZyWWEaNI18FLFg3BhDXbe8lDrH/gN7eeKxu3jdda9kMknSydwXxuYkmUPO2zBo0Xzb0u+fy/z8OWysfwWp+pGkq4u8RpENcp0ET9A+Sqx7tTqmoqZhlb+4/Zf56v6PcMnhl3HOvsuYGx5ERRg1I9Z3VlgbH2V58xFOrt/DidX7Wdk8iqNlISsjnLHnTK655lre8IbXcc21L2fPGWeyurrD8ukNlk8fo9erWJirsFrFGivnSNWGkuQ1klfpqEbMHulGlzJYlQimEno9Q11XNM5y1qE5/uuv/y9Goy3qeg9NM8k1mskUdSt1isE3U6FbIU3081XnxdCxRjJ2Dc85juxAAlJ/USsOQ0W/WuCB5Tt4YPkOjAzpGcFIg9UdJnbsP7zXYmrTp6oG1KZi0izz0pf+MB/64IfZu/9MTG1YXdngieOnaRpHXUOv36MyQtU6mKiRss5LGqPIKfbgQfMKGqdF20r1ExiPKKmgVxtE4Mih/dz1L7dz001/izFzWN9PYor86fQeymkbEZ0uMJ9F6YikbilB3Rahkufvk2A2TxBoPGkCWgUbWHqmh5g6SgSttuKnqpoDej5lCNCg2tDYVqv/j7d9lY/81V/wC7/0y+yMGobDAYfPGni9TqsdRaAy4gvnUqPtvBCioFM6CobUEzSTuMfuv2AqQ1XBWYeG/If//XuMJzvU1SKNc51G4VkhCyaueNWsk4sU2dKkMin0s75GTLMMTp6KT4V2qVecziCeYhth38xU3CR7cSpmgHGnstBTE2LY3nL8l/f9CnfedRfvftfPUfcGVMb46nktaomT9DD1XNAphULWEsYXfLS3maC0yVocWNt+xsJ8n898+jt86lM3YsyQJjQo73RcL59fO5rV5JQlIq+sB1uU8njH3B8saDg7RcwC/aUXsXnqnxC2skhRd1FkSDx5olx5eVo7Ly910yk+by+r2tA0q9R1n36/F9vn4zU1sVol52x1mq2UWQFo0W5yWnYTYavAaNR4CsPM1P+XDHH43pS53pi18/Xyaun1z2Vu8Ty21r6EVP3oS1pZimgrv0NjS91SdTCdl4ktF3MTF854ycvxs3rjgJy1EKiatiiicdTVAqqO0Y6dhnEzivM7KbqMFNOy01GnbWXR5aMzY1U1aKWSmd4/P78gcEFh4MtKng5godvGs0lrT7KMWNvTp4VLQWBVqqw7tUOSqmVCTrlQBRSloxR9gjTuBCnC+dYUhPswncPWEhOZRLrT5eGxkbbvdyqZMiFneWPgRF4ZSqGH6ox7UQSS+p5qOpRIp8+1yXMpbQv75AskVMgkSsm01LFaxPTQxpV9f7LvQlepQo8ceCSdSo7OVDMUjZ4Ctgqy8Oi4CsxVPlC3c2JR5moiAiqi112axerMhqdSNtcIRXm7kG2xSdXMQ4UUYwY+Q1jmA0yEZeLrp2SCqeeys2CkaJRRBmR5Ykg9D+NS445cZZc1+RYpO3BNi21c0UN0+oit6UxUTJ5IqiXLa55zTuhfc/rh7H7XMn2rM5NXOsVDmd4iqttlFwLJ2lbiixhss4qpl0puXPKB73QAyWR8uVxQSFJtVc1WdGYnZ8ots1YAors2/p4SKEhe9Edhk59c1fnkgy+7nXMpeWZMss+dRenUVPU8drIWuaqgJTXdmiU7OYnUC0y3rtZUCiRdmUapGZrVOHhqxWadp6IZyU7xSMUOs4dQZ0XpT7mCy/fsdnDEk02M6nST11AXIEX/JGIvISMLiNSoXfFaqk7vaBPNTI2bnKCqa8QspGyYatEgSXfZxIldLM90lJn50dkPN92yoDQhsssVZ93L7MGbvu6siXmqCUoLyBWt8+MkREWFpeqfieoOzm16fSyxDqFo6qQiqN0Gt049PJxkFBlicDDVnkyk2/63bAmv0pVx61OalClX3W35RTfQ+9f/SeZKd905u5s+mdH/KM+bSKeECeq5s2nGR9tW9VrWHZtEUwRNTMVk+yHqhfMQBh7WMdVBJdm+LIWpWZKjS79mvXS6nR7ZxTVOT4p0rhfKoaZ3ylSjbpFdbfysxE1ZaNetC5aMdpAOeMgtgUWqQ0ivj915GKpeWXGZKmdDbwvFSA+dnATdppq/EKUpbzbvPIsWDienYdM21HQ2WJlsfpJBefI4cLYrfSqbPm1yClpB9SnQzQygkK34aXzWjlF/8dk0O/eDjmLBet6A1uRnoWjUXNXYjTvpL56PyJ6ObdaMvOvafsoEDjN6k2cr9KlMh2aIY/rcgvSqskG3zjwfOQ/MpsFAWeM8y/7PTrZnR/sWLTUNqmPq3nlUvSF2616oBjPRlMnVvrFNmdS45hR29BD9vZdMQeA4IUgHhmVt63WXk0r0X4M2ZsHCvICEklt6kqPXu9/rruiG1ChwZlW8djo1SqGfKnevRRgy3HMZk41vpryzTIuozbSz89yGGWA37gSxVAvP9v00DeWxB6muoFNBXBJkYpC8uZ92Tj+asvMywwlnVZjI1Gun0n2zkM1TOvypPHoWWUso9+4sDFecDhLAwnDPVTTj+7GTx1tmIZ7ClDOiPg7IBVghgd02Tq2w67dRDw9QDZ/ht6uJRdmu6BHYcZBxqPLDSqSku0m9g6SYuLxaR7L0X2wa2eGAJKtZpjjbpZTXyxRpNhPhZO0wJXbg7VLeugu0VubOuAbMFpOtb1OZ4QwzWT5heaR4cfKzQbC4ta/SXzyP3uIlBV6fZR8lJ6p2O5YwWj7XcV7lTtKpXdGZIJll7qTco2KK1+QtD3KOMSTXyzbJ4oMlnT79plB1tS2+lQELB16FqRvG61/DmMEu1tdDVlFkMFzUPENUdCh3wXNZ0Jr6jKtprNKsfgt1a219R5GgSM5s1mFuOsUNa+GOEo02PZnBXSV5jMwWEPvItIyi3QyzVt5H6naSV+FM+6Hpz/MCnf65DPe9EMYPMVr9uq9F7kjdybB/uMJguJhqUDU7/TujotuQ2qKuwSxcRjU4l8nWwzRbj4Jup5Wmku0enYm5p1ePTkXHRVO8LPfaJdeKa4eUn3bbXuiMWCIroMibxFAmeFKr5VyQq7H/D4Cp99FbejZmcBbN2jdxO/dgqmGnzjrXkEohbZfhcEmnzv6a5gkirle7jakPYBaegzML6GgZOzqGa9bBjf81VNeMwe+UmExjkF0GcbYIXJ8SbmW7CnbpgbUbb2oQGVD1D1DPn4vp78eOHqNZvwPYbgdf8/LZLO6JDHO26IIJynVX8eTQjgoiZZkb1Fqo91HNnUfVO4TSwzUbqN3C2W3UTVBtis45oQ/Z1IHn0u3YQqTD87xYLMxmujmp5s07sv6cMu3YUrSbc1syY3qz077FDDBmHtNr+09Dgx0dpdl+AG3WENNHqhpxLlMaZv4olPrmbe0JR5qng7DyA6iLdGDusYJsRXWCuglIH6n3YeozMNUeMANM1UdMXRx4FnkbV56qmmiFohllIvayMlnt5gM0K5c2JjvgRzoHCGkxlZk4KFOt+QUiUjQxV7uDOovaEc6u4SaruGYF0cYffFSlJRaCxvxEvewUbekcjR4nQMP56UX7YXmSxtl5axuNPkLzahryk+2ybNHUOYMl7pby+KHpY1NyXVS5THY9cG9WbiPFKUwfMVKc5EfhN8TUKW0bLml81xEjxbn3U6e9FqVLoW2l8S0n83Plja8bySrWi3PU8+M8wlEEpi05y3OmcXJJVUvayaWXyfM0GurBUalJSjqmkLQt9JgzcgjFWZIixXlo3UaPeaI+74GdJ9LDvBvpeKzKxFozo1nfitysdSicummayF2LyTr+OQrLNEWqqEtRoXagp5R9o6dXdmcXdK6fN53SGcdqlrhWpiTndIqqyT9SZxz2oflCyvSlebmW5Gg5s+NaLqTcj4ltF3Kcc5W89KhVxu3fv386Pu+qIALHLVoeZjaDZNGijXoX5TCzCLBo+p1VKxZQU2SqF7Xkh2o6LeaklGl0mm1keiXJet+F41AK1lM6JVvdXaTlqqYwO5nfyUFChpL+P5jKt7MoQJPFAAAAAElFTkSuQmCC"
local LOOTORA_ICON_PATH = WORK_FOLDER .. "/lootora_logo_v2.png"

local function DecodeBase64(b64)
    local chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local lut = {}
    for i = 1, #chars do
        lut[string.byte(chars, i)] = i - 1
    end
    local out, nOut = {}, 0
    local buf, bits = 0, 0
    for i = 1, #b64 do
        local b = string.byte(b64, i)
        if b == 61 then
            break
        end
        local v = lut[b]
        if v ~= nil then
            buf = buf * 64 + v
            bits = bits + 6
            if bits >= 8 then
                bits = bits - 8
                local div = 2 ^ bits
                local byte = math.floor(buf / div) % 256
                buf = buf % div
                nOut = nOut + 1
                out[nOut] = string.char(byte)
            end
        end
    end
    return table.concat(out)
end

local function LoadLootoraIconAsset()
    local assetFn = getcustomasset or getsynasset
    if type(assetFn) == "function" and type(writefile) == "function" then
        EnsureFolders()
        local needWrite = true
        if type(isfile) == "function" and isfile(LOOTORA_ICON_PATH) and type(readfile) == "function" then
            local okR, raw = pcall(readfile, LOOTORA_ICON_PATH)
            if okR and type(raw) == "string" and #raw > 1000 then
                needWrite = false
            end
        end
        if needWrite then
            pcall(function()
                writefile(LOOTORA_ICON_PATH, DecodeBase64(LOOTORA_ICON_B64))
            end)
        end
        local okA, assetId = pcall(assetFn, LOOTORA_ICON_PATH)
        if okA and type(assetId) == "string" and assetId ~= "" then
            return assetId
        end
    end
    return nil
end

local LootoraLogoAsset = LoadLootoraIconAsset()
SessionStartClock = os.clock()

State = {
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
    WebhookStatus = (Config.Webhook and Config.Webhook.Enabled and Config.Webhook.Url ~= "")
        and Tr("Đang bật chờ gửi thông báo", "Enabled, waiting to send")
        or Tr("Chưa gửi thông báo", "No notification sent yet"),
    RerollTarget = "",
    AutoReroll = false,
    InputJobId = "",
}

UIActions = {
    JoinJobId = function(_) end,
    Rejoin = function() end,
    RandomFruitNow = function() end,
    BuyGhoul = function() end,
    BuyCyborg = function() end,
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

HudGui = Instance.new("ScreenGui")
HudGui.Name = "LootoraKaitunV4_UI"
HudGui.ResetOnSpawn = false
HudGui.IgnoreGuiInset = true
HudGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
HudGui.Parent = GetGuiParent()

local function MakeInst(className, props, parent)
    local inst = Instance.new(className)
    for k, v in pairs(props or {}) do
        inst[k] = v
    end
    if parent then
        inst.Parent = parent
    end
    return inst
end

local function AddCorner(parent, radius)
    return MakeInst("UICorner", { CornerRadius = UDim.new(0, radius or 8) }, parent)
end

local function AddStroke(parent, color, thickness, transparency)
    return MakeInst("UIStroke", {
        Color = color or Color3.fromRGB(72, 78, 94),
        Thickness = thickness or 1,
        Transparency = transparency or 0.45,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    }, parent)
end

local function AttachLogoBadge(container, zIdx, cornerRadius)
    if LootoraLogoAsset then
        local img = MakeInst("ImageLabel", {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Image = LootoraLogoAsset,
            ScaleType = Enum.ScaleType.Fit,
            ZIndex = zIdx,
        }, container)
        AddCorner(img, cornerRadius or 10)
        return img
    else
        local fallback = MakeInst("TextLabel", {
            Size = UDim2.fromScale(1, 1),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBlack,
            Text = "L",
            TextSize = 20,
            TextColor3 = Color3.fromRGB(235, 242, 255),
            ZIndex = zIdx,
        }, container)
        local sp = MakeInst("TextLabel", {
            Size = UDim2.fromOffset(14, 14),
            Position = UDim2.new(1, -15, 0, 2),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            Text = "✦",
            TextSize = 11,
            TextColor3 = Color3.fromRGB(167, 139, 250),
            ZIndex = zIdx + 1,
        }, container)
        return fallback, sp
    end
end

local function MakeDraggable(handle, targetFrame, onTapCallback)
    local dragging = false
    local dragInput = nil
    local dragStart = nil
    local startPos = nil
    TrackConn(handle.InputBegan:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = inp.Position
            startPos = targetFrame.Position
            inp.Changed:Connect(function()
                if inp.UserInputState == Enum.UserInputState.End then
                    if dragging and onTapCallback and dragStart and (inp.Position - dragStart).Magnitude < 8 then
                        onTapCallback()
                    end
                    dragging = false
                end
            end)
        end
    end))
    TrackConn(handle.InputChanged:Connect(function(inp)
        if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
            dragInput = inp
        end
    end))
    TrackConn(UserInputService.InputChanged:Connect(function(inp)
        if dragging and inp == dragInput and dragStart and startPos then
            local delta = inp.Position - dragStart
            targetFrame.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end))
end

-- ============================================================================
-- 5A. TOP FLOATING STATUS PILL ("Lootora Kaitun V4" + Discord + Live Status)
-- ============================================================================
local TopPill = MakeInst("Frame", {
    Name = "LootoraStatusBanner",
    AnchorPoint = Vector2.new(0.5, 0),
    Position = UDim2.new(0.5, 0, 0, 10),
    Size = UDim2.fromOffset(304, 62),
    BackgroundColor3 = Color3.fromRGB(9, 13, 22),
    BackgroundTransparency = 0.08,
    BorderSizePixel = 0,
    ZIndex = 30,
}, HudGui)
AddCorner(TopPill, 12)
AddStroke(TopPill, Color3.fromRGB(56, 172, 255), 1.4, 0.15)

local PillTitleLbl = MakeInst("TextLabel", {
    Position = UDim2.fromOffset(14, 7),
    Size = UDim2.new(1, -72, 0, 16),
    BackgroundTransparency = 1,
    Font = Enum.Font.GothamBold,
    TextSize = 13,
    TextColor3 = Color3.fromRGB(76, 194, 255),
    TextXAlignment = Enum.TextXAlignment.Left,
    Text = "Lootora Kaitun V4",
    ZIndex = 31,
}, TopPill)

local PillDiscordLbl = MakeInst("TextButton", {
    Position = UDim2.fromOffset(14, 23),
    Size = UDim2.new(1, -72, 0, 14),
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Font = Enum.Font.GothamBold,
    TextSize = 10,
    TextColor3 = Color3.fromRGB(115, 162, 220),
    TextXAlignment = Enum.TextXAlignment.Left,
    Text = "https://discord.gg/bwZ5H67KSv",
    ZIndex = 32,
}, TopPill)
TrackConn(PillDiscordLbl.MouseButton1Click:Connect(function()
    local cb = setclipboard or toclipboard
    if type(cb) == "function" then
        pcall(cb, "https://discord.gg/bwZ5H67KSv")
    end
end))

local PillStatusLbl = MakeInst("TextLabel", {
    Position = UDim2.fromOffset(14, 38),
    Size = UDim2.new(1, -72, 0, 17),
    BackgroundTransparency = 1,
    Font = Enum.Font.GothamBold,
    TextSize = 12,
    TextColor3 = Color3.fromRGB(244, 247, 255),
    TextXAlignment = Enum.TextXAlignment.Left,
    TextTruncate = Enum.TextTruncate.AtEnd,
    Text = Tr("Trạng thái : ", "Status : ") .. State.Status,
    ZIndex = 31,
}, TopPill)

local PillLogoBox = MakeInst("Frame", {
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -11, 0.5, 0),
    Size = UDim2.fromOffset(40, 40),
    BackgroundColor3 = Color3.fromRGB(13, 18, 32),
    BorderSizePixel = 0,
    ZIndex = 31,
}, TopPill)
AddCorner(PillLogoBox, 10)
AddStroke(PillLogoBox, Color3.fromRGB(76, 194, 255), 1.3, 0.15)
AttachLogoBadge(PillLogoBox, 32, 10)
MakeDraggable(TopPill, TopPill, nil)

-- ============================================================================
-- 5B. FLUENT DARK-GLASS MAIN WINDOW ("Lootora Kaitun V4  by Lootora")
-- ============================================================================
local AccentColor = Color3.fromRGB(76, 194, 255)
local WindowBaseSize = Vector2.new(576, 344)
local WindowExpandedSize = Vector2.new(650, 392)
local IsWindowExpanded = false

local MainWin = MakeInst("Frame", {
    Name = "LootoraMainWindow",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.new(0.5, 0, 0.53, 0),
    Size = UDim2.fromOffset(WindowBaseSize.X, WindowBaseSize.Y),
    BackgroundColor3 = Color3.fromRGB(23, 25, 31),
    BackgroundTransparency = 0.08,
    BorderSizePixel = 0,
    ZIndex = 15,
}, HudGui)
AddCorner(MainWin, 10)
AddStroke(MainWin, Color3.fromRGB(75, 82, 98), 1, 0.35)

local WinScale = MakeInst("UIScale", { Scale = 1 }, MainWin)
local TopScale = MakeInst("UIScale", { Scale = 1 }, TopPill)

local function UpdateViewportScale()
    local cam = workspace.CurrentCamera
    local vp = (cam and cam.ViewportSize) or Vector2.new(1280, 720)
    local targetW = IsWindowExpanded and WindowExpandedSize.X or WindowBaseSize.X
    local targetH = IsWindowExpanded and WindowExpandedSize.Y or WindowBaseSize.Y
    local sx = (vp.X - 32) / math.max(targetW, 1)
    local sy = (vp.Y - 76) / math.max(targetH, 1)
    WinScale.Scale = math.clamp(math.min(sx, sy, 1), 0.65, 1)
    TopScale.Scale = math.clamp(vp.X / 800, 0.78, 1)
end
UpdateViewportScale()
if workspace.CurrentCamera then
    TrackConn(workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(UpdateViewportScale))
end

-- Title Bar
local TitleBar = MakeInst("Frame", {
    Size = UDim2.new(1, 0, 0, 38),
    BackgroundTransparency = 1,
    ZIndex = 16,
}, MainWin)

local MiniLogoBox = MakeInst("Frame", {
    Position = UDim2.fromOffset(12, 10),
    Size = UDim2.fromOffset(18, 18),
    BackgroundColor3 = Color3.fromRGB(14, 18, 30),
    BorderSizePixel = 0,
    ZIndex = 17,
}, TitleBar)
AddCorner(MiniLogoBox, 5)
AttachLogoBadge(MiniLogoBox, 18, 5)

local WinTitleLbl = MakeInst("TextLabel", {
    Position = UDim2.fromOffset(36, 0),
    Size = UDim2.new(1, -150, 1, 0),
    BackgroundTransparency = 1,
    Font = Enum.Font.GothamMedium,
    RichText = true,
    TextSize = 13,
    TextColor3 = Color3.fromRGB(242, 245, 250),
    TextXAlignment = Enum.TextXAlignment.Left,
    Text = 'Lootora Kaitun V4  <font color="#8C95A8">by Lootora</font>',
    ZIndex = 17,
}, TitleBar)

MakeDraggable(TitleBar, MainWin, nil)

local function MakeWindowCtrlBtn(symbol, rightOffset, textSize, onClick)
    local b = MakeInst("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -rightOffset, 0.5, 0),
        Size = UDim2.fromOffset(30, 26),
        BackgroundColor3 = Color3.fromRGB(45, 49, 60),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Font = Enum.Font.GothamMedium,
        TextSize = textSize or 13,
        TextColor3 = Color3.fromRGB(205, 212, 226),
        Text = symbol,
        ZIndex = 18,
    }, TitleBar)
    AddCorner(b, 6)
    TrackConn(b.MouseEnter:Connect(function()
        b.BackgroundTransparency = 0.35
    end))
    TrackConn(b.MouseLeave:Connect(function()
        b.BackgroundTransparency = 1
    end))
    TrackConn(b.MouseButton1Click:Connect(onClick))
    return b
end

-- Minimize (—), Maximize (□), Close (✕)
MakeWindowCtrlBtn("—", 72, 13, function()
    MainWin.Visible = false
end)

MakeWindowCtrlBtn("□", 40, 13, function()
    IsWindowExpanded = not IsWindowExpanded
    local sz = IsWindowExpanded and WindowExpandedSize or WindowBaseSize
    TweenService:Create(MainWin, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.fromOffset(sz.X, sz.Y),
    }):Play()
    UpdateViewportScale()
end)

MakeWindowCtrlBtn("✕", 8, 13, function()
    MainWin.Visible = false
end)

-- ============================================================================
-- 5C. DRAGGABLE FLOATING LOOTORA "L" TOGGLE ICON BUTTON
-- ============================================================================
local FloatBtn = MakeInst("TextButton", {
    Name = "LootoraMenuToggleIcon",
    Position = UDim2.fromOffset(16, 76),
    Size = UDim2.fromOffset(48, 48),
    BackgroundColor3 = Color3.fromRGB(10, 13, 24),
    BorderSizePixel = 0,
    Text = "",
    AutoButtonColor = true,
    ZIndex = 40,
}, HudGui)
AddCorner(FloatBtn, 12)
local FloatStroke = AddStroke(FloatBtn, Color3.fromRGB(112, 128, 255), 1.7, 0.12)
AttachLogoBadge(FloatBtn, 41, 12)

local function ToggleMainMenu()
    MainWin.Visible = not MainWin.Visible
    FloatStroke.Color = MainWin.Visible and Color3.fromRGB(76, 194, 255) or Color3.fromRGB(138, 92, 255)
end
MakeDraggable(FloatBtn, FloatBtn, ToggleMainMenu)

-- ============================================================================
-- 5D. LEFT SIDEBAR NAVIGATION & RIGHT TAB PAGES (EXACT FLUENT DESIGN)
-- ============================================================================
local Sidebar = MakeInst("Frame", {
    Position = UDim2.fromOffset(8, 42),
    Size = UDim2.new(0, 156, 1, -50),
    BackgroundTransparency = 1,
    ZIndex = 16,
}, MainWin)

MakeInst("UIListLayout", {
    Padding = UDim.new(0, 4),
    SortOrder = Enum.SortOrder.LayoutOrder,
}, Sidebar)

local ContentArea = MakeInst("Frame", {
    Position = UDim2.fromOffset(174, 40),
    Size = UDim2.new(1, -186, 1, -48),
    BackgroundTransparency = 1,
    ZIndex = 16,
}, MainWin)

local PageHeaderLbl = MakeInst("TextLabel", {
    Position = UDim2.fromOffset(2, 0),
    Size = UDim2.new(1, -4, 0, 28),
    BackgroundTransparency = 1,
    Font = Enum.Font.GothamBold,
    TextSize = 20,
    TextColor3 = Color3.fromRGB(245, 247, 252),
    TextXAlignment = Enum.TextXAlignment.Left,
    Text = "",
    ZIndex = 17,
}, ContentArea)

-- Crisp procedural vector icons for the 4 sidebar tabs (never missing on mobile!)
local function DrawSidebarIcon(kind, parent)
    local box = MakeInst("Frame", {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 11, 0.5, 0),
        Size = UDim2.fromOffset(16, 16),
        BackgroundTransparency = 1,
        ZIndex = 18,
    }, parent)
    local col = Color3.fromRGB(215, 222, 236)
    if kind == "pulse" then
        -- Waveform pulse icon (~)
        for _, seg in ipairs({
            { 0, 8, 4, 2, 0 },
            { 3, 5, 6, 2, -55 },
            { 6, 8, 7, 2, 60 },
            { 10, 6, 5, 2, -50 },
            { 12, 8, 4, 2, 0 },
        }) do
            local ln = MakeInst("Frame", {
                Position = UDim2.fromOffset(seg[1], seg[2]),
                Size = UDim2.fromOffset(seg[3], seg[4]),
                Rotation = seg[5],
                BackgroundColor3 = col,
                BorderSizePixel = 0,
                ZIndex = 19,
            }, box)
            AddCorner(ln, 1)
        end
    elseif kind == "server" then
        for idx, yPos in ipairs({ 2, 9 }) do
            local rack = MakeInst("Frame", {
                Position = UDim2.fromOffset(1, yPos),
                Size = UDim2.fromOffset(14, 5),
                BackgroundTransparency = 1,
                ZIndex = 19,
            }, box)
            AddCorner(rack, 2)
            AddStroke(rack, col, 1.3, 0.05)
            local dot = MakeInst("Frame", {
                Position = UDim2.fromOffset(3, 2),
                Size = UDim2.fromOffset(2, 2),
                BackgroundColor3 = (idx == 1) and AccentColor or col,
                BorderSizePixel = 0,
                ZIndex = 20,
            }, rack)
            AddCorner(dot, 1)
        end
    elseif kind == "bell" then
        local body = MakeInst("Frame", {
            Position = UDim2.fromOffset(3, 2),
            Size = UDim2.fromOffset(10, 9),
            BackgroundTransparency = 1,
            ZIndex = 19,
        }, box)
        AddCorner(body, 5)
        AddStroke(body, col, 1.3, 0.05)
        MakeInst("Frame", {
            Position = UDim2.fromOffset(1, 11),
            Size = UDim2.fromOffset(14, 1.5),
            BackgroundColor3 = col,
            BorderSizePixel = 0,
            ZIndex = 19,
        }, box)
        local clapper = MakeInst("Frame", {
            Position = UDim2.fromOffset(6, 13),
            Size = UDim2.fromOffset(4, 2),
            BackgroundColor3 = col,
            BorderSizePixel = 0,
            ZIndex = 19,
        }, box)
        AddCorner(clapper, 1)
    elseif kind == "fruit" then
        local apple = MakeInst("Frame", {
            Position = UDim2.fromOffset(2, 4),
            Size = UDim2.fromOffset(12, 11),
            BackgroundTransparency = 1,
            ZIndex = 19,
        }, box)
        AddCorner(apple, 5)
        AddStroke(apple, col, 1.3, 0.05)
        local leaf = MakeInst("Frame", {
            Position = UDim2.fromOffset(8, 1),
            Size = UDim2.fromOffset(4, 3),
            Rotation = -28,
            BackgroundColor3 = col,
            BorderSizePixel = 0,
            ZIndex = 19,
        }, box)
        AddCorner(leaf, 2)
    end
    return box
end

local Tabs = {}
local Translatables = {}
local ActiveTabKey = nil

local function RegisterText(lbl, viStr, enStr)
    table.insert(Translatables, { Label = lbl, Vi = viStr, En = enStr })
    lbl.Text = IsVi() and viStr or enStr
end

local function CreateTab(key, order, iconKind, viName, enName)
    local navBtn = MakeInst("TextButton", {
        LayoutOrder = order,
        Size = UDim2.new(1, 0, 0, 34),
        BackgroundColor3 = Color3.fromRGB(45, 50, 62),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
        ZIndex = 17,
    }, Sidebar)
    AddCorner(navBtn, 7)

    local activeBar = MakeInst("Frame", {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 2, 0.5, 0),
        Size = UDim2.fromOffset(3, 16),
        BackgroundColor3 = AccentColor,
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 19,
    }, navBtn)
    AddCorner(activeBar, 2)

    DrawSidebarIcon(iconKind, navBtn)

    local navLbl = MakeInst("TextLabel", {
        Position = UDim2.fromOffset(34, 0),
        Size = UDim2.new(1, -38, 1, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamMedium,
        TextSize = 12,
        TextColor3 = Color3.fromRGB(186, 194, 210),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        ZIndex = 18,
    }, navBtn)
    RegisterText(navLbl, viName, enName)

    local page = MakeInst("ScrollingFrame", {
        Position = UDim2.fromOffset(0, 34),
        Size = UDim2.new(1, 0, 1, -34),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = Color3.fromRGB(92, 102, 124),
        CanvasSize = UDim2.fromOffset(0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        Visible = false,
        ZIndex = 17,
    }, ContentArea)

    MakeInst("UIListLayout", {
        Padding = UDim.new(0, 6),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, page)

    MakeInst("UIPadding", {
        PaddingTop = UDim.new(0, 2),
        PaddingBottom = UDim.new(0, 10),
        PaddingLeft = UDim.new(0, 2),
        PaddingRight = UDim.new(0, 6),
    }, page)

    local tabObj = {
        Key = key,
        Vi = viName,
        En = enName,
        Btn = navBtn,
        Bar = activeBar,
        Label = navLbl,
        Page = page,
        NextOrder = 0,
    }
    Tabs[key] = tabObj

    TrackConn(navBtn.MouseButton1Click:Connect(function()
        ActiveTabKey = key
        for k, t in pairs(Tabs) do
            local on = (k == key)
            t.Page.Visible = on
            t.Bar.Visible = on
            t.Btn.BackgroundTransparency = on and 0.28 or 1
            t.Label.TextColor3 = on and Color3.fromRGB(246, 248, 255) or Color3.fromRGB(182, 190, 206)
        end
        PageHeaderLbl.Text = IsVi() and tabObj.Vi or tabObj.En
    end))

    return tabObj
end

-- Card Builders (Fluent Dark Acrylic Cards)
local function MakeBaseCard(tabObj, minHeight)
    tabObj.NextOrder = tabObj.NextOrder + 1
    local card = MakeInst("Frame", {
        LayoutOrder = tabObj.NextOrder,
        Size = UDim2.new(1, 0, 0, minHeight or 46),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = Color3.fromRGB(37, 40, 49),
        BackgroundTransparency = 0.16,
        BorderSizePixel = 0,
        ZIndex = 18,
    }, tabObj.Page)
    AddCorner(card, 7)
    AddStroke(card, Color3.fromRGB(78, 85, 102), 1, 0.55)
    MakeInst("UIPadding", {
        PaddingTop = UDim.new(0, 10),
        PaddingBottom = UDim.new(0, 10),
        PaddingLeft = UDim.new(0, 14),
        PaddingRight = UDim.new(0, 14),
    }, card)
    return card
end

local function AddInfoCard(tabObj, viTitle, enTitle, initialValue)
    local card = MakeBaseCard(tabObj, 54)
    local title = MakeInst("TextLabel", {
        Size = UDim2.new(1, 0, 0, 17),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamMedium,
        TextSize = 13,
        TextColor3 = Color3.fromRGB(242, 245, 250),
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 19,
    }, card)
    RegisterText(title, viTitle, enTitle)

    local sub = MakeInst("TextLabel", {
        Position = UDim2.fromOffset(0, 20),
        Size = UDim2.new(1, 0, 0, 16),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        TextSize = 12,
        LineHeight = 1.18,
        TextColor3 = Color3.fromRGB(164, 172, 188),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top,
        TextWrapped = true,
        Text = tostring(initialValue or "..."),
        ZIndex = 19,
    }, card)

    return {
        Card = card,
        SetValue = function(txt)
            sub.Text = tostring(txt or "")
        end,
    }
end

local function AddToggleCard(tabObj, viTitle, enTitle, defaultState, callback)
    local card = MakeBaseCard(tabObj, 44)
    local title = MakeInst("TextLabel", {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.new(1, -64, 0, 20),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamMedium,
        TextSize = 13,
        TextColor3 = Color3.fromRGB(242, 245, 250),
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 19,
    }, card)
    RegisterText(title, viTitle, enTitle)

    local state = (defaultState == true)
    local pill = MakeInst("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.fromOffset(42, 21),
        BackgroundColor3 = state and AccentColor or Color3.fromRGB(30, 33, 41),
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
        ZIndex = 19,
    }, card)
    AddCorner(pill, 11)
    local pillStroke = AddStroke(pill, Color3.fromRGB(142, 150, 168), 1.2, state and 1 or 0.25)

    local knob = MakeInst("Frame", {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = state and UDim2.new(1, -18, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
        Size = UDim2.fromOffset(15, 15),
        BackgroundColor3 = state and Color3.fromRGB(14, 18, 26) or Color3.fromRGB(190, 197, 212),
        BorderSizePixel = 0,
        ZIndex = 20,
    }, pill)
    AddCorner(knob, 8)

    local function applyVisual(newVal, fire)
        state = (newVal == true)
        TweenService:Create(pill, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundColor3 = state and AccentColor or Color3.fromRGB(30, 33, 41),
        }):Play()
        pillStroke.Transparency = state and 1 or 0.25
        TweenService:Create(knob, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Position = state and UDim2.new(1, -18, 0.5, 0) or UDim2.new(0, 3, 0.5, 0),
            BackgroundColor3 = state and Color3.fromRGB(14, 18, 26) or Color3.fromRGB(190, 197, 212),
        }):Play()
        if fire and callback then
            task.spawn(callback, state)
        end
    end

    TrackConn(pill.MouseButton1Click:Connect(function()
        applyVisual(not state, true)
    end))

    return {
        Set = function(v, fire)
            applyVisual(v, fire)
        end,
        Get = function()
            return state
        end,
    }
end

local function AddActionCard(tabObj, viTitle, enTitle, onClick)
    local card = MakeBaseCard(tabObj, 44)
    local hit = MakeInst("TextButton", {
        Position = UDim2.fromOffset(-14, -10),
        Size = UDim2.new(1, 28, 1, 20),
        BackgroundTransparency = 1,
        Text = "",
        ZIndex = 21,
    }, card)

    local title = MakeInst("TextLabel", {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.new(1, -34, 0, 20),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamMedium,
        TextSize = 13,
        TextColor3 = Color3.fromRGB(242, 245, 250),
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 19,
    }, card)
    RegisterText(title, viTitle, enTitle)

    MakeInst("TextLabel", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.fromOffset(20, 20),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 15,
        TextColor3 = Color3.fromRGB(195, 202, 218),
        Text = "›",
        ZIndex = 19,
    }, card)

    TrackConn(hit.MouseButton1Click:Connect(function()
        TweenService:Create(card, TweenInfo.new(0.1), { BackgroundColor3 = Color3.fromRGB(54, 60, 74) }):Play()
        task.delay(0.14, function()
            if card and card.Parent then
                TweenService:Create(card, TweenInfo.new(0.15), { BackgroundColor3 = Color3.fromRGB(37, 40, 49) }):Play()
            end
        end)
        if onClick then
            task.spawn(onClick)
        end
    end))
    return card
end

local function AddInputCard(tabObj, viTitle, enTitle, initialText, placeholderVi, placeholderEn, onChanged)
    local card = MakeBaseCard(tabObj, 46)
    local title = MakeInst("TextLabel", {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.new(0.45, -8, 0, 20),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamMedium,
        TextSize = 13,
        TextColor3 = Color3.fromRGB(242, 245, 250),
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 19,
    }, card)
    RegisterText(title, viTitle, enTitle)

    local boxWrap = MakeInst("Frame", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.new(0.55, 0, 0, 28),
        BackgroundColor3 = Color3.fromRGB(48, 52, 64),
        BorderSizePixel = 0,
        ZIndex = 19,
    }, card)
    AddCorner(boxWrap, 6)
    AddStroke(boxWrap, Color3.fromRGB(88, 96, 114), 1, 0.45)

    local tb = MakeInst("TextBox", {
        Position = UDim2.fromOffset(9, 0),
        Size = UDim2.new(1, -18, 1, 0),
        BackgroundTransparency = 1,
        ClearTextOnFocus = false,
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextColor3 = Color3.fromRGB(238, 242, 250),
        PlaceholderColor3 = Color3.fromRGB(134, 142, 158),
        PlaceholderText = IsVi() and (placeholderVi or "") or (placeholderEn or ""),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Text = tostring(initialText or ""),
        ZIndex = 20,
    }, boxWrap)

    TrackConn(tb.FocusLost:Connect(function()
        if onChanged then
            onChanged(tb.Text)
        end
    end))

    return {
        Box = tb,
        Set = function(v)
            tb.Text = tostring(v or "")
        end,
    }
end

local function AddDropdownCard(tabObj, viTitle, enTitle, options, defaultVal, placeholderVi, placeholderEn, onSelect)
    local card = MakeBaseCard(tabObj, 46)
    local headerRow = MakeInst("Frame", {
        Size = UDim2.new(1, 0, 0, 28),
        BackgroundTransparency = 1,
        ZIndex = 19,
    }, card)

    local title = MakeInst("TextLabel", {
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 0, 0.5, 0),
        Size = UDim2.new(0.46, -8, 0, 20),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamMedium,
        TextSize = 13,
        TextColor3 = Color3.fromRGB(242, 245, 250),
        TextXAlignment = Enum.TextXAlignment.Left,
        ZIndex = 20,
    }, headerRow)
    RegisterText(title, viTitle, enTitle)

    local selBtn = MakeInst("TextButton", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.new(0.54, 0, 0, 28),
        BackgroundColor3 = Color3.fromRGB(48, 52, 64),
        BorderSizePixel = 0,
        Text = "",
        AutoButtonColor = false,
        ZIndex = 20,
    }, headerRow)
    AddCorner(selBtn, 6)
    AddStroke(selBtn, Color3.fromRGB(88, 96, 114), 1, 0.45)

    local currentVal = tostring(defaultVal or "")
    local selLbl = MakeInst("TextLabel", {
        Position = UDim2.fromOffset(10, 0),
        Size = UDim2.new(1, -28, 1, 0),
        BackgroundTransparency = 1,
        Font = Enum.Font.Gotham,
        TextSize = 12,
        TextColor3 = (currentVal ~= "") and Color3.fromRGB(238, 242, 250) or Color3.fromRGB(160, 168, 184),
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Text = (currentVal ~= "") and currentVal or (IsVi() and (placeholderVi or "Chọn...") or (placeholderEn or "Select...")),
        ZIndex = 21,
    }, selBtn)

    local arrowLbl = MakeInst("TextLabel", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -8, 0.5, 0),
        Size = UDim2.fromOffset(16, 16),
        BackgroundTransparency = 1,
        Font = Enum.Font.GothamBold,
        TextSize = 11,
        TextColor3 = Color3.fromRGB(185, 192, 208),
        Text = "⌄",
        ZIndex = 21,
    }, selBtn)

    local listHolder = MakeInst("Frame", {
        Position = UDim2.fromOffset(0, 34),
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = Color3.fromRGB(29, 32, 40),
        BorderSizePixel = 0,
        Visible = false,
        ZIndex = 22,
    }, card)
    AddCorner(listHolder, 6)
    AddStroke(listHolder, Color3.fromRGB(78, 86, 104), 1, 0.4)
    MakeInst("UIListLayout", {
        Padding = UDim.new(0, 2),
        SortOrder = Enum.SortOrder.LayoutOrder,
    }, listHolder)
    MakeInst("UIPadding", {
        PaddingTop = UDim.new(0, 4),
        PaddingBottom = UDim.new(0, 4),
        PaddingLeft = UDim.new(0, 4),
        PaddingRight = UDim.new(0, 4),
    }, listHolder)

    local open = false
    local optButtons = {}

    local function selectOption(opt, fire)
        currentVal = tostring(opt or "")
        selLbl.Text = (currentVal ~= "") and currentVal or (IsVi() and (placeholderVi or "Chọn...") or (placeholderEn or "Select..."))
        selLbl.TextColor3 = (currentVal ~= "") and Color3.fromRGB(238, 242, 250) or Color3.fromRGB(160, 168, 184)
        for val, b in pairs(optButtons) do
            b.BackgroundTransparency = (val == currentVal) and 0.35 or 1
            b.TextColor3 = (val == currentVal) and AccentColor or Color3.fromRGB(224, 230, 242)
        end
        open = false
        listHolder.Visible = false
        arrowLbl.Text = "⌄"
        if fire and onSelect then
            task.spawn(onSelect, currentVal)
        end
    end

    for idx, opt in ipairs(options) do
        local ob = MakeInst("TextButton", {
            LayoutOrder = idx,
            Size = UDim2.new(1, 0, 0, 26),
            BackgroundColor3 = Color3.fromRGB(52, 58, 74),
            BackgroundTransparency = (opt == currentVal) and 0.35 or 1,
            BorderSizePixel = 0,
            Font = Enum.Font.GothamMedium,
            TextSize = 12,
            TextColor3 = (opt == currentVal) and AccentColor or Color3.fromRGB(224, 230, 242),
            TextXAlignment = Enum.TextXAlignment.Left,
            Text = "   " .. tostring(opt),
            ZIndex = 23,
        }, listHolder)
        AddCorner(ob, 5)
        optButtons[opt] = ob
        TrackConn(ob.MouseButton1Click:Connect(function()
            selectOption(opt, true)
        end))
    end

    TrackConn(selBtn.MouseButton1Click:Connect(function()
        open = not open
        listHolder.Visible = open
        arrowLbl.Text = open and "⌃" or "⌄"
    end))

    return {
        Set = selectOption,
        RefreshPlaceholder = function()
            if currentVal == "" then
                selLbl.Text = IsVi() and (placeholderVi or "Chọn...") or (placeholderEn or "Select...")
            end
        end,
    }
end

-- ============================================================================
-- 5E. POPULATE ALL 4 TABS MATCHING REFERENCE SCREENSHOTS 1-TO-1
-- ============================================================================
local TabV4 = CreateTab("V4", 1, "pulse", "Trạng thái nâng V4", "V4 Upgrade Status")
local TabServer = CreateTab("Server", 2, "server", "Máy chủ", "Server")
local TabWebhook = CreateTab("Webhook", 3, "bell", "Webhook Discord", "Discord Webhook")
local TabFruit = CreateTab("Fruit", 4, "fruit", "Trái ác quỷ", "Devil Fruit")

local RefreshLanguageUI

-- TAB 1: Trạng thái nâng V4
local StatusInfoCard = AddInfoCard(TabV4, "Trạng thái", "Status", State.Status)
local AccountInfoCard = AddInfoCard(
    TabV4,
    "Tài khoản",
    "Account",
    (Role == "HELP" and ("Acc phụ #" .. tostring(HelperIndex or 1)) or "Acc chính") .. " - " .. LocalPlayer.Name .. "\nTộc: ... | Tier: V4 0\n00h 00m 00s"
)
local TrainerInfoCard = AddInfoCard(TabV4, "Trạng thái nâng tộc", "Race Trainer Status", Tr("Đang kiểm tra tiến độ...", "Checking trainer progress..."))

local EnableKaitunToggle = AddToggleCard(TabV4, "Tự động chạy Kaitun V4", "Enable Auto Kaitun V4", Config.Enabled, function(v)
    Config.Enabled = v
    WriteJsonFile(SAVED_CFG_FILE, Config)
end)

local LangDropdown = AddDropdownCard(
    TabV4,
    "Ngôn ngữ",
    "Language",
    { "Tiếng Việt", "English" },
    IsVi() and "Tiếng Việt" or "English",
    "Chọn ngôn ngữ",
    "Select language",
    function(choice)
        Config.Language = (choice == "English") and "en" or "vi"
        WriteJsonFile(SAVED_CFG_FILE, Config)
        if RefreshLanguageUI then
            RefreshLanguageUI()
        end
    end
)

local RerollRaceDropdown = AddDropdownCard(
    TabV4,
    "Tộc muốn đổi",
    "Target Race",
    { "Human", "Mink", "Fishman", "Skypiea" },
    "",
    "Chọn tộc muốn đổi",
    "Select target race",
    function(choice)
        State.RerollTarget = choice
    end
)

local AutoRerollToggle = AddToggleCard(TabV4, "Tự đổi tộc", "Auto Reroll Race", false, function(v)
    State.AutoReroll = v
end)

AddActionCard(TabV4, "Mua tộc Quỷ", "Buy / Switch Ghoul Race", function()
    UIActions.BuyGhoul()
end)

AddActionCard(TabV4, "Mua tộc Cyborg (2.500 fragment)", "Buy / Switch Cyborg Race (2,500 Frag)", function()
    UIActions.BuyCyborg()
end)

-- TAB 2: Máy chủ
local ServerJobCard = AddInfoCard(TabServer, "Máy chủ", "Current Server", tostring(game.JobId))

AddInputCard(TabServer, "JobId", "JobId", "", "Nhập JobId...", "Paste JobId...", function(txt)
    State.InputJobId = (tostring(txt or ""):gsub("^%s+", ""):gsub("%s+$", ""))
end)

AddActionCard(TabServer, "Vào máy chủ", "Join Server", function()
    UIActions.JoinJobId(State.InputJobId)
end)

AddActionCard(TabServer, "Sao chép JobId", "Copy JobId", function()
    local cb = setclipboard or toclipboard
    if type(cb) == "function" then
        pcall(cb, tostring(game.JobId))
    end
end)

AddActionCard(TabServer, "Vào lại máy chủ", "Rejoin Server", function()
    UIActions.Rejoin()
end)

-- TAB 3: Webhook Discord
local WebhookInfoCard = AddInfoCard(TabWebhook, "Trạng thái webhook", "Webhook Status", State.WebhookStatus)

local function MapPingModeDisplay(pm)
    local low = TrimLower(pm)
    if string.find(low, "everyone", 1, true) then
        return "Everyone"
    elseif string.find(low, "id", 1, true) or string.find(low, "user", 1, true) then
        return "ID Discord"
    end
    return "Không ping"
end

AddInputCard(
    TabWebhook,
    "URL webhook",
    "Webhook URL",
    (Config.Webhook and Config.Webhook.Url) or "",
    "https://discord.com/api/webhooks/...",
    "https://discord.com/api/webhooks/...",
    function(txt)
        Config.Webhook = Config.Webhook or {}
        Config.Webhook.Url = (tostring(txt or ""):gsub("^%s+", ""):gsub("%s+$", ""))
        WriteJsonFile(SAVED_CFG_FILE, Config)
    end
)

AddDropdownCard(
    TabWebhook,
    "Chế độ ping Discord",
    "Discord Ping Mode",
    { "Không ping", "ID Discord", "Everyone" },
    MapPingModeDisplay(Config.Webhook and Config.Webhook.PingMode),
    "Chọn chế độ ping",
    "Select ping mode",
    function(choice)
        Config.Webhook = Config.Webhook or {}
        Config.Webhook.PingMode = choice
        WriteJsonFile(SAVED_CFG_FILE, Config)
    end
)

AddInputCard(
    TabWebhook,
    "ID người dùng Discord",
    "Discord User ID",
    (Config.Webhook and Config.Webhook.UserId) or "",
    "Nhập ID Discord...",
    "Enter Discord User ID...",
    function(txt)
        Config.Webhook = Config.Webhook or {}
        Config.Webhook.UserId = (tostring(txt or ""):gsub("%D", ""))
        WriteJsonFile(SAVED_CFG_FILE, Config)
    end
)

AddToggleCard(
    TabWebhook,
    "Báo tiến độ nâng tộc",
    "Report Race Upgrade Progress",
    Config.Webhook and Config.Webhook.Enabled == true,
    function(v)
        Config.Webhook = Config.Webhook or {}
        Config.Webhook.Enabled = v
        WriteJsonFile(SAVED_CFG_FILE, Config)
        if v and type(Config.Webhook.Url) == "string" and Config.Webhook.Url ~= "" then
            SendWebhook("🔔 Đã Bật Báo Cáo Lootora Kaitun V4", "Kết nối Webhook thành công! Trạng thái: **" .. tostring(State.Status) .. "**", 5814783)
        else
            State.WebhookStatus = v and Tr("Thiếu URL webhook", "Missing Webhook URL") or Tr("Đã tắt báo cáo", "Webhook disabled")
            WebhookInfoCard.SetValue(State.WebhookStatus)
        end
    end
)

-- TAB 4: Trái ác quỷ
AddActionCard(TabFruit, "Random trái ngay", "Random Fruit Now", function()
    UIActions.RandomFruitNow()
end)

AddToggleCard(TabFruit, "Tự random trái", "Auto Random Fruit", Config.Fruit and Config.Fruit.Random == true, function(v)
    Config.Fruit = Config.Fruit or {}
    Config.Fruit.Random = v
    WriteJsonFile(SAVED_CFG_FILE, Config)
end)

AddToggleCard(TabFruit, "Tự lưu trái", "Auto Store Fruit", Config.Fruit and Config.Fruit.Store == true, function(v)
    Config.Fruit = Config.Fruit or {}
    Config.Fruit.Store = v
    WriteJsonFile(SAVED_CFG_FILE, Config)
end)

-- Activate Default Tab ("Trạng thái nâng V4")
do
    ActiveTabKey = "V4"
    TabV4.Page.Visible = true
    TabV4.Bar.Visible = true
    TabV4.Btn.BackgroundTransparency = 0.28
    TabV4.Label.TextColor3 = Color3.fromRGB(246, 248, 255)
    PageHeaderLbl.Text = IsVi() and TabV4.Vi or TabV4.En
end

RefreshLanguageUI = function()
    for _, item in ipairs(Translatables) do
        item.Label.Text = IsVi() and item.Vi or item.En
    end
    if ActiveTabKey and Tabs[ActiveTabKey] then
        local t = Tabs[ActiveTabKey]
        PageHeaderLbl.Text = IsVi() and t.Vi or t.En
    end
    RerollRaceDropdown.RefreshPlaceholder()
    LangDropdown.RefreshPlaceholder()
    PillStatusLbl.Text = Tr("Trạng thái : ", "Status : ") .. State.Status
end

SetStatus = function(msg)
    msg = tostring(msg or "")
    if State.Status ~= msg then
        State.Status = msg
        StatusInfoCard.SetValue(msg)
        PillStatusLbl.Text = Tr("Trạng thái : ", "Status : ") .. msg
    end
end

-- Executor HTTP & Discord Webhook
ResolveHttpRequest = function()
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

SendWebhook = function(title, desc, color)
    local wh = Config.Webhook
    if type(wh) ~= "table" or not wh.Enabled or type(wh.Url) ~= "string" or wh.Url == "" then
        return
    end
    local req = ResolveHttpRequest()
    if not req then
        State.WebhookStatus = Tr("Executor không hỗ trợ HTTP", "Executor lacks HTTP")
        WebhookInfoCard.SetValue(State.WebhookStatus)
        return
    end
    local pingContent = ""
    local pm = TrimLower(wh.PingMode)
    if pm == "everyone" or pm == "@everyone" or string.find(pm, "everyone", 1, true) then
        pingContent = "@everyone"
    elseif wh.UserId and tostring(wh.UserId) ~= "" and (string.find(pm, "id", 1, true) or string.find(pm, "user", 1, true) or (pm ~= "không ping" and pm ~= "khong ping" and pm ~= "none")) then
        local cleanId = tostring(wh.UserId):gsub("%D", "")
        if cleanId ~= "" then
            pingContent = "<@" .. cleanId .. ">"
        end
    end
    local raceVal = LocalPlayer:FindFirstChild("Data") and LocalPlayer.Data:FindFirstChild("Race") and LocalPlayer.Data.Race.Value or "?"
    local frags = LocalPlayer:FindFirstChild("Data") and LocalPlayer.Data:FindFirstChild("Fragments") and LocalPlayer.Data.Fragments.Value or 0
    local body = {
        content = pingContent,
        username = "Lootora Kaitun V4",
        embeds = {{
            title = title,
            description = desc,
            color = color or 5030655,
            fields = {
                { name = "Tài khoản", value = "`" .. LocalPlayer.Name .. "` (" .. Role .. ")", inline = true },
                { name = "Tộc / Tier", value = tostring(raceVal) .. " • Tier `V4 " .. tostring(State.CurrentTier) .. "/" .. tostring(Config.Main.Tier) .. "`", inline = true },
                { name = "Gears / Fragment", value = "`" .. tostring(State.GearCount) .. "/4` • `" .. tostring(frags) .. "` Frag", inline = true },
            },
            footer = { text = "Lootora Kaitun V4 • https://discord.gg/bwZ5H67KSv • " .. os.date("%H:%M:%S") },
        }},
    }
    task.spawn(function()
        local ok, resp = pcall(req, {
            Url = wh.Url,
            Method = "POST",
            Headers = { ["Content-Type"] = "application/json" },
            Body = HttpService:JSONEncode(body),
        })
        if ok and (type(resp) ~= "table" or not resp.StatusCode or (resp.StatusCode >= 200 and resp.StatusCode < 300)) then
            State.WebhookStatus = Tr("Đã gửi thông báo", "Notification sent")
        else
            State.WebhookStatus = Tr("Lỗi gửi thông báo (kiểm tra URL)", "Send failed (check URL)")
        end
        WebhookInfoCard.SetValue(State.WebhookStatus)
    end)
end

UI.PillTitleLbl = PillTitleLbl
UI.PillStatusLbl = PillStatusLbl
UI.AccountInfoCard = AccountInfoCard
UI.TrainerInfoCard = TrainerInfoCard
UI.ServerJobCard = ServerJobCard
UI.StatusInfoCard = StatusInfoCard
UI.EnableKaitunToggle = EnableKaitunToggle
UI.AutoRerollToggle = AutoRerollToggle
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
-- 10. FRUIT RANDOM (GachaClient v30+ & Spinner Auto-Close) & AUTO STORE LOOP
-- ============================================================================
local HoldFruitForCyborgV3 = false
local GachaBoxes = { "Halloween26Gacha", "ZiolesGacha" }
local StoredSkipTools = setmetatable({}, { __mode = "k" })
local GachaRolling = false

local function GetHeldPhysicalFruits()
    local list = {}
    for _, ct in ipairs({ LocalPlayer.Character, LocalPlayer:FindFirstChildOfClass("Backpack") }) do
        if ct then
            for _, item in ipairs(ct:GetChildren()) do
                if item:IsA("Tool") and (item:FindFirstChild("EatRemote", true) or string.find(item.Name, "Fruit", 1, true)) then
                    table.insert(list, item)
                end
            end
        end
    end
    return list
end

local function StorePhysicalFruitTool(tool)
    if not tool or not tool.Parent or StoredSkipTools[tool] or HoldFruitForCyborgV3 then
        return false
    end
    local orig = tool:GetAttribute("OriginalName")
    if type(orig) ~= "string" or orig == "" then
        -- Wait briefly in case newly rolled fruit attribute is still replicating
        local t0 = os.clock()
        while (type(orig) ~= "string" or orig == "") and os.clock() - t0 < 0.4 do
            task.wait(0.1)
            orig = tool:GetAttribute("OriginalName")
        end
    end
    if type(orig) ~= "string" or orig == "" then
        local base = (tool.Name:gsub("%s*Fruit%s*$", ""))
        if base ~= "" then
            orig = base .. "-" .. base
        end
    end
    if type(orig) == "string" and orig ~= "" then
        local res = InvokeCommF("StoreFruit", orig, tool)
        if res == true then
            InventoryCache.At = 0
            return true
        else
            StoredSkipTools[tool] = true
        end
    end
    return false
end

local function WaitAndCloseGachaSpinner()
    local controllers = ReplicatedStorage:FindFirstChild("Controllers")
    local uiFolder = controllers and controllers:FindFirstChild("UI")
    local spinnerMod = uiFolder and uiFolder:FindFirstChild("Spinner")
    local utilMod = spinnerMod and spinnerMod:FindFirstChild("SpinnerUtil")
    local Spinner = SafeRequire(spinnerMod)
    local SpinnerUtil = SafeRequire(utilMod)
    if type(Spinner) ~= "table" or type(Spinner.IsOpen) ~= "function" then
        task.wait(1.2)
        return
    end
    local tOpen = os.clock()
    while not Spinner:IsOpen() and os.clock() - tOpen < 8 do
        task.wait(0.2)
    end
    if Spinner:IsOpen() then
        local tSpin = os.clock()
        while Spinner:IsOpen() and os.clock() - tSpin < 45 do
            local okBtn, closeBtn = pcall(function()
                return SpinnerUtil.Window.Navigation.Frame:FindFirstChild("CloseButton")
            end)
            if okBtn and closeBtn and closeBtn.Visible then
                break
            end
            task.wait(0.2)
        end
        if Spinner:IsOpen() and type(Spinner.Close) == "function" then
            pcall(Spinner.Close, Spinner)
        end
    end
end

local function FormatCooldownShort(sec)
    sec = math.max(0, math.floor(tonumber(sec) or 0))
    local h = math.floor(sec / 3600)
    local m = math.floor((sec % 3600) / 60)
    local s = sec % 60
    if h > 0 then
        return string.format("%dh %02dm %02ds", h, m, s)
    elseif m > 0 then
        return string.format("%dm %02ds", m, s)
    end
    return string.format("%ds", s)
end

local function RollRandomFruitGacha(isManual)
    if GachaRolling then
        return 10
    end
    GachaRolling = true
    local waitNext = 60
    local okRun, errRun = pcall(function()
        local beforeMap = {}
        for _, tl in ipairs(GetHeldPhysicalFruits()) do
            beforeMap[tl] = true
        end

        local gachaMod = Path(ReplicatedStorage, "Controllers", "GachaClient")
        local GachaClient = SafeRequire(gachaMod)

        if type(GachaClient) == "table" and type(GachaClient.PurchaseGachaAsync) == "function" then
            local lastReason = nil
            local rolledAny = false
            for _, boxName in ipairs(GachaBoxes) do
                local canRoll = false
                if type(GachaClient.CheckGachaAsync) == "function" then
                    local okChk, info = pcall(GachaClient.CheckGachaAsync, boxName, "Blox Fruit Gacha")
                    if okChk and type(info) == "table" then
                        local cd = info.Cooldown or {}
                        local pr = info.Price or {}
                        if cd.RequirementMet and pr.RequirementMet then
                            canRoll = true
                        elseif not cd.RequirementMet then
                            local rem = (type(cd.TimeEnds) == "number") and math.max(0, math.floor(cd.TimeEnds - os.time())) or 60
                            waitNext = math.min(waitNext, math.clamp(rem, 10, 60))
                            if boxName == "ZiolesGacha" or not lastReason then
                                lastReason = Tr("Đang hồi chiêu Random trái (" .. FormatCooldownShort(rem) .. ")", "Random Fruit cooldown (" .. FormatCooldownShort(rem) .. ")")
                            end
                        elseif not pr.RequirementMet then
                            waitNext = math.min(waitNext, 20)
                            if boxName == "ZiolesGacha" or not lastReason then
                                local pVal = tostring(pr.Value or "?")
                                local pCur = tostring(pr.DisplayName or "Beli")
                                lastReason = Tr("Chưa đủ " .. pCur .. " để Random (" .. pVal .. ")", "Not enough " .. pCur .. " (" .. pVal .. ")")
                            end
                        end
                    elseif isManual and boxName == "ZiolesGacha" then
                        -- If CheckGachaAsync signature changed, still attempt direct PurchaseGachaAsync on manual click
                        canRoll = true
                    end
                else
                    canRoll = true
                end

                if canRoll then
                    if isManual then
                        SetStatus(Tr("Đang quay Random Trái Ác Quỷ...", "Rolling Blox Fruit Gacha..."))
                    end
                    local okBuy, bought, buyErr = pcall(GachaClient.PurchaseGachaAsync, boxName)
                    if okBuy and bought then
                        rolledAny = true
                        waitNext = 15
                        pcall(WaitAndCloseGachaSpinner)
                        local gotNames = {}
                        for _, tl in ipairs(GetHeldPhysicalFruits()) do
                            if not beforeMap[tl] then
                                table.insert(gotNames, tl.Name)
                                if Config.Fruit and Config.Fruit.Store and not HoldFruitForCyborgV3 then
                                    StorePhysicalFruitTool(tl)
                                end
                            end
                        end
                        local fruitLabel = (#gotNames > 0) and table.concat(gotNames, ", ") or Tr("Trái mới", "New Fruit")
                        SetStatus(Tr("Đã Random được: " .. fruitLabel .. "!", "Rolled Fruit: " .. fruitLabel .. "!"))
                        SendWebhook("🍎 Đã Random Trái Ác Quỷ!", "Quay thành công nhận được: **" .. fruitLabel .. "**", 16753920)
                        break
                    elseif isManual and boxName == "ZiolesGacha" then
                        local errMsg = (type(buyErr) == "table" and buyErr.ErrorMessage) or tostring(buyErr or "Cooldown / Beli")
                        lastReason = Tr("Không thể Random lúc này: ", "Gacha refused: ") .. tostring(errMsg)
                    end
                end
            end
            if not rolledAny and isManual and lastReason then
                SetStatus(lastReason)
            end
        else
            -- Legacy fallback if GachaClient controller is absent
            local res = InvokeCommF("Cousin", "Buy")
            local gotNames = {}
            for _, tl in ipairs(GetHeldPhysicalFruits()) do
                if not beforeMap[tl] then
                    table.insert(gotNames, tl.Name)
                    if Config.Fruit and Config.Fruit.Store and not HoldFruitForCyborgV3 then
                        StorePhysicalFruitTool(tl)
                    end
                end
            end
            if #gotNames > 0 then
                SetStatus(Tr("Đã Random được: " .. table.concat(gotNames, ", ") .. "!", "Rolled: " .. table.concat(gotNames, ", ") .. "!"))
            elseif isManual then
                SetStatus(Tr("Kết quả Random: " .. tostring(res or "Đang hồi chiêu / Thiếu Beli"), "Random result: " .. tostring(res or "Cooldown")))
            end
        end
    end)
    if not okRun and isManual then
        SetStatus(Tr("Lỗi Random trái: ", "Gacha error: ") .. tostring(errRun))
    end
    GachaRolling = false
    return waitNext
end

task.spawn(function()
    local nextGachaAt = 0
    while IsRunning() do
        if type(Config.Fruit) == "table" then
            if Config.Fruit.Random and os.clock() >= nextGachaAt then
                local delaySec = RollRandomFruitGacha(false)
                nextGachaAt = os.clock() + (tonumber(delaySec) or 30)
            end
            if Config.Fruit.Store and not HoldFruitForCyborgV3 then
                for _, tool in ipairs(GetHeldPhysicalFruits()) do
                    StorePhysicalFruitTool(tool)
                end
            end
        end
        task.wait(2)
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
-- 18. UI ACTION WIRING, LIVE TELEMETRY, AUTO REROLL & MAIN KAITUN LOOP
-- ============================================================================
UIActions.JoinJobId = function(jid)
    local target = tostring(jid or "")
    if target == "" then
        local sync = ReadJsonFile(SYNC_FILE)
        if type(sync) == "table" and type(sync.jobId) == "string" and sync.jobId ~= "" then
            target = sync.jobId
        end
    end
    if target ~= "" and target ~= game.JobId then
        SetStatus(Tr("Đang vào máy chủ " .. string.sub(target, 1, 8) .. "...", "Joining server " .. string.sub(target, 1, 8) .. "..."))
        TeleportToJobId(target, game.PlaceId)
    end
end

UIActions.Rejoin = function()
    StopTween()
    QueueAutoLoad()
    SetStatus(Tr("Đang vào lại máy chủ hiện tại...", "Rejoining current server..."))
    pcall(TeleportService.TeleportToPlaceInstance, TeleportService, game.PlaceId, game.JobId, LocalPlayer)
end

UIActions.RandomFruitNow = function()
    RollRandomFruitGacha(true)
end

UIActions.BuyGhoul = function()
    SetStatus(Tr("Đang kiểm tra / đổi sang Tộc Quỷ (Ghoul)...", "Buying / switching to Ghoul Race..."))
    InvokeCommF("Ectoplasm", "BuyCheck", 4)
    InvokeCommF("Ectoplasm", "Buy", 4)
    InvokeCommF("Ectoplasm", "Change", 4)
end

UIActions.BuyCyborg = function()
    SetStatus(Tr("Đang mua / đổi sang Tộc Cyborg (2.500 Frag)...", "Buying / switching to Cyborg Race..."))
    InvokeCommF("CyborgTrainer", "Check")
    InvokeCommF("CyborgTrainer", "Buy")
end

local function FormatTrainerDiagnosis()
    local c = State.UpgradeCode
    local cnt = tonumber(State.UpgradeCount) or 0
    local price = tonumber(State.UpgradePrice) or 0
    if not State.LeverPulled then
        return Tr("Chưa mở cửa Đền Thời Gian / chưa gạt cần.", "Temple door locked / lever not pulled yet.")
    end
    if c == 0 then
        return Tr("Đã sẵn sàng cho ải thử thách (Trial) tiếp theo.", "Ready for the next trial.")
    elseif c == 1 or c == 3 then
        return Tr("Cần bật thức tỉnh V4 luyện tập thêm.", "Need to transform and train V4 further.")
    elseif c == 2 or c == 4 or c == 7 then
        return Tr("Sẵn sàng mua nâng cấp (" .. tostring(price) .. " Fragment).", "Ready to buy upgrade (" .. tostring(price) .. " Fragments).")
    elseif c == 5 then
        return Tr("Đã hoàn thành tối đa mọi cấp nâng tộc V4!", "Race V4 is 100% maxed out!")
    elseif c == 6 then
        local done = math.clamp(cnt - 2, 0, 3)
        local rem = math.max(0, 3 - done)
        return Tr("Còn " .. tostring(rem) .. " lượt luyện tập (" .. tostring(done) .. "/3).", tostring(rem) .. " training sessions left (" .. tostring(done) .. "/3).")
    elseif c == 8 then
        local rem = math.max(0, 10 - cnt)
        return Tr("Còn " .. tostring(rem) .. " lượt luyện tập cuối.", tostring(rem) .. " final training sessions left.")
    end
    return Tr("Sẵn sàng vào ải Trial đầu tiên mở khoá V4.", "Ready for first Trial to unlock V4.")
end

local function FormatElapsed(sec)
    sec = math.max(0, math.floor(sec))
    local h = math.floor(sec / 3600)
    local m = math.floor((sec % 3600) / 60)
    local s = sec % 60
    return string.format("%02dh %02dm %02ds", h, m, s)
end

-- Auto Reroll Race background handler (Tab 1 "Tự đổi tộc")
task.spawn(function()
    while IsRunning() do
        if State.AutoReroll and State.RerollTarget ~= "" then
            local curRace = tostring(GetData("Race") or "")
            if curRace == State.RerollTarget then
                State.AutoReroll = false
                UI.AutoRerollToggle.Set(false, false)
                SetStatus(Tr("Đã đổi thành công sang tộc " .. curRace .. "!", "Race is now " .. curRace .. "!"))
            else
                local frags = tonumber(GetData("Fragments")) or 0
                if frags >= 3000 then
                    SetStatus(Tr("Đang tự đổi tộc (" .. curRace .. " → " .. State.RerollTarget .. ")...", "Rerolling race to " .. State.RerollTarget .. "..."))
                    InvokeCommF("BlackbeardReward", "Reroll", "1")
                    InvokeCommF("BlackbeardReward", "Reroll", "2")
                    task.wait(2.5)
                else
                    State.AutoReroll = false
                    UI.AutoRerollToggle.Set(false, false)
                    SetStatus(Tr("Không đủ 3.000 Fragment để đổi tộc!", "Need 3,000 Fragments to reroll race!"))
                end
            end
        end
        task.wait(1.5)
    end
end)

-- Live 1s HUD & 1.5s Sync Telemetry Updater
task.spawn(function()
    while IsRunning() do
        pcall(function()
            local race = tostring(GetData("Race") or "...")
            local roleTitle = (Role == "HELP")
                and Tr("Acc phụ #" .. tostring(HelperIndex or 1), "Helper #" .. tostring(HelperIndex or 1))
                or Tr("Acc chính", "Main Acc")

            UI.PillTitleLbl.Text = (Role == "HELP")
                and ("Lootora Kaitun V4 • Help #" .. tostring(HelperIndex or 1))
                or "Lootora Kaitun V4"

            local elapsedStr = FormatElapsed(os.clock() - SessionStartClock)
            UI.AccountInfoCard.SetValue(string.format(
                "%s - %s\n%s: %s | Tier: V4 %d | Gear: %d/4 (%s)\n%s",
                roleTitle,
                LocalPlayer.Name,
                Tr("Tộc", "Race"),
                race,
                State.CurrentTier,
                State.GearCount,
                tostring(Config.Main.Gear),
                elapsedStr
            ))

            UI.TrainerInfoCard.SetValue(FormatTrainerDiagnosis())
            UI.ServerJobCard.SetValue(tostring(game.JobId))

            if Role == "MAIN" and Config.Enabled and State.Phase ~= "INIT" and State.Phase ~= "HOPPING" then
                local needH = (State.Phase == "TRIAL_WAIT_TEAM" or State.Phase == "TRIAL_ACTIVE" or State.Phase == "PVP_FIGHT" or State.Phase == "GHOUL_V3_HELP")
                PublishMainSync(State.Phase, needH, State.Phase == "GHOUL_V3_HELP" and {{
                    ghoulSpot = {{ GhoulHelpSpot.X, GhoulHelpSpot.Y, GhoulHelpSpot.Z }},
                }} or nil)
            end

            local sync = ReadJsonFile(SYNC_FILE)
            local syncNote = ""
            if Role == "MAIN" then
                local presentHelpers = {{}}
                for _, hn in ipairs(HelpAccounts) do
                    if Players:FindFirstChild(hn) then
                        table.insert(presentHelpers, hn .. (PlayerAtAnyDoor(Players[hn]) and " [Cửa]" or " [Server]"))
                    end
                end
                if #presentHelpers > 0 then
                    syncNote = " | Help: " .. table.concat(presentHelpers, ", ")
                end
            elseif type(sync) == "table" and sync.mainName then
                local same = (sync.jobId == game.JobId) and Tr("Cùng server", "In server") or Tr("Đang tìm theo Main", "Following Main")
                syncNote = " | Main: " .. tostring(sync.mainName) .. " (" .. same .. ")"
            end

            UI.StatusInfoCard.SetValue(tostring(State.Status) .. syncNote)
            UI.PillStatusLbl.Text = Tr("Trạng thái : ", "Status : ") .. tostring(State.Status)
            UI.EnableKaitunToggle.Set(Config.Enabled == true, false)

            -- Periodic 5-minute Discord status report for Main
            if Role == "MAIN" and os.clock() - State.LastWebhookAt >= 300 then
                State.LastWebhookAt = os.clock()
                SendWebhook("📊 Báo Cáo Tiến Độ Lootora Kaitun V4", "Trạng thái hiện tại: **" .. tostring(State.Status) .. "**", 5030655)
            end
        end)
        task.wait(1)
    end
end)

GENV.__LootoraKaitunV4Cleanup = function()
    GENV.__LootoraKaitunV4Token = nil
    StopTween()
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
            SetStatus(Tr("Đang tạm dừng Kaitun V4", "Paused Kaitun V4"))
            task.wait(1)
        elseif Role == "IDLE" then
            StopTween()
            SetStatus(Tr("Tài khoản chưa điền trong Main.Account hoặc Help.Account!", "Account not in Main.Account or Help.Account!"))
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
