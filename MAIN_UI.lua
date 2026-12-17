-- RUM SCRIPT V9 Â· minimal UI: small window, text sidebar, EN/VI language switch, supported-games home.
-- RUM Script / Design Skills Redesign / Native client UI
-- Client-local UI. Anti AFK sends a supported input attempt where permitted; Roblox may still disconnect.
-- RUM SCRIPT V7 - approved image Home, native Player/Settings, integrated Debug
--[[
RUM SCRIPT V7 | ONE FILE, CLIENT-ONLY, INTEGRATED DEBUG
Scope: UI and local player preferences/visual settings. Not a Studio installer.
Intended for testing in an experience where you have permission to run custom code.
No remote events, server scripts, credential collection, or HTTP logging.

Brand imagery cannot be embedded as Roblox ImageLabels directly from a pasted PNG.
The original user-approved Home artwork is embedded below and displayed without Roblox Asset IDs
when the local client supports image assets. A native fallback appears otherwise.

Important limits: server-authoritative games can overwrite local movement/collision
values; no client script can guarantee cross-game support or automatic reconnect.
]]

local CONFIG = {
    LOGO_URL = "https://rumscript.com/uploads/img-261117-cb7d7c962b.png", -- user-provided image; PNG only
    LOGO_IMAGE_ID = 0,    -- Prefer an uploaded Roblox image asset ID if you have one
    MASCOT_IMAGE_ID = 0,  -- Optional different mascot Roblox image ID
    SAVE_FILE = "RUMScript_V4_Settings.json", -- preserve V4 saved settings
    -- AUTO EXECUTE: after a teleport/rejoin the hub must be re-run. Provide ONE source:
    --  (a) save this whole script as SCRIPT_FILE inside your executor workspace folder, or
    --  (b) host it and put the raw link in SCRIPT_URL.
    SCRIPT_FILE = "RUMScript.lua",
    SCRIPT_URL = "https://rumscript.com/RUMScript_Bridge.lua", -- Bridge cĂ´ng khai: dĂ¹ng Ä‘á»ƒ Auto Execute náº¡p láº¡i sau rejoin
    RECONNECT_DELAY = 3,     -- seconds to wait after a disconnect before rejoining
    RECONNECT_ATTEMPTS = 5,  -- rejoin tries before giving up
    -- Hieu ung: "Auto" = day du, tu chuyen Lite khi FPS thap | "Full" = luon day du | "Lite" = nhe nhat cho may yeu
    FX_MODE = "Auto",
}

-- ============================================================================
-- ANTI-BAN / SAFE LAYER (Lá»›p 1, 2, 3 - giáº£m rá»§i ro, KHĂ”NG Ä‘áº£m báº£o 100%)
-- TÆ°Æ¡ng thĂ­ch Delta & cĂ¡c executor phá»• biáº¿n. Script game con gá»i qua UI.Safe.
-- ============================================================================
repeat task.wait() until game:IsLoaded()
do
    local hb = 0
    local rs = game:GetService("RunService")
    local conn
    conn = rs.Heartbeat:Connect(function()
        hb += 1
        if hb >= 3 and conn then conn:Disconnect() end
    end)
    repeat task.wait() until hb >= 3
end

local Safe = {
    alive = true,
    enabled = true,      -- Báº­t/táº¯t tá»« Settings > Safe Mode
    autoRest = true,     -- Báº­t/táº¯t tá»« Settings > Auto Rest
    caps = {
        gethui = type(gethui) == "function",
        cloneref = type(cloneref) == "function",
        identifyexecutor = type(identifyexecutor) == "function",
        fireproximityprompt = type(fireproximityprompt) == "function",
    },
    lastCall = {},
    lastTeleport = 0,
    connections = {},
    startTime = os.clock(),
    minGap = 0.8,        -- Khoáº£ng cĂ¡ch tá»‘i thiá»ƒu giá»¯a cĂ¡c láº§n gá»i cĂ¹ng remote (s)
    tpCooldown = 2.0,    -- Cooldown teleport (s)
    maxRuntime = 3600,   -- Tá»± nghá»‰ sau 60 phĂºt cháº¡y liĂªn tá»¥c
}
do
    local ok, ex = pcall(function() return Safe.caps.identifyexecutor and identifyexecutor() or "unknown" end)
    Safe.executor = (ok and type(ex) == "string" and ex ~= "") and ex or "unknown"
end

-- Lá»›p 1.2: Táº¡o tĂªn ngáº«u nhiĂªn cho GUI (trĂ¡nh tĂªn cá»‘ Ä‘á»‹nh)
function Safe.RandomName()
    return tostring(math.random(100000000, 999999999))
end

-- Lá»›p 1.1: áº¨n GUI khá»i PlayerGui (gethui -> CoreGui -> PlayerGui)
function Safe.GuiParent()
    if Safe.caps.gethui then
        local ok, hui = pcall(gethui)
        if ok and typeof(hui) == "Instance" then return hui end
    end
    local ok, cg = pcall(function() return game:GetService("CoreGui") end)
    if ok and typeof(cg) == "Instance" then return cg end
    local lp = game:GetService("Players").LocalPlayer
    return lp and (lp:FindFirstChildOfClass("PlayerGui") or lp:WaitForChild("PlayerGui", 8)) or nil
end

-- Lá»›p 3.2: Kiá»ƒm tra nhĂ¢n váº­t Ä‘ang á»Ÿ tráº¡ng thĂ¡i an toĂ n trÆ°á»›c khi gá»­i remote
function Safe.IsSafeState()
    local lp = game:GetService("Players").LocalPlayer
    local char = lp and lp.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum or hum.Health <= 0 then return false end
    local st = hum:GetState()
    if st == Enum.HumanoidStateType.Dead or st == Enum.HumanoidStateType.FallingDown then
        return false
    end
    return true
end

-- Lá»›p 3.3: TĂ¬m Remote an toĂ n (Ä‘á»‡ quy cáº£ thÆ° má»¥c con + há»— trá»£ RemoteEvent/RemoteFunction/UnreliableRemoteEvent)
function Safe.FindRemote(parent, name)
    if typeof(parent) ~= "Instance" or type(name) ~= "string" then return nil end
    local remote = parent:FindFirstChild(name, true)
    if remote and (remote:IsA("RemoteEvent") or remote:IsA("RemoteFunction") or remote:IsA("UnreliableRemoteEvent")) then
        return remote
    end
    return nil
end

-- Lá»›p 2.1 + 3.2 + 3.3: Rate limit remote + kiá»ƒm tra state + kiá»ƒm tra tá»“n táº¡i (+ bĂ¡o Debug khi bá»‹ cháº·n)
local function safeDbg(level, detail, remoteObj)
    pcall(function()
        local env = (type(getgenv) == "function" and getgenv()) or _G
        local d = env and env.RUM_DEBUG
        if type(d) == "table" and d.active and not d.paused and type(d.Log) == "function" then
            local rName = (typeof(remoteObj) == "Instance" and remoteObj.Name) or tostring(remoteObj)
            d.Log(level, "Safe.Fire", detail, rName)
        end
    end)
end
local function safeFireCore(remote, customMinGap, ...)
    if typeof(remote) ~= "Instance" or not (remote:IsA("RemoteEvent") or remote:IsA("UnreliableRemoteEvent")) then
        safeDbg("WARN", "Blocked: remote is nil or not a RemoteEvent", remote)
        return false, "invalid_remote"
    end
    if Safe.enabled then
        if not Safe.IsSafeState() then
            safeDbg("WARN", "Blocked: character not in safe state (dead/falling)", remote)
            return false, "unsafe_state"
        end
        local now = os.clock()
        local baseGap = tonumber(customMinGap) or Safe.minGap or 0.8
        local gap = baseGap + (customMinGap and 0 or (math.random() * 0.4))
        local firstArg = select(1, ...)
        local t1 = type(firstArg)
        local key = (t1 == "string" or t1 == "number" or t1 == "boolean")
            and (tostring(remote:GetFullName()) .. "::" .. tostring(firstArg))
            or remote
        if Safe.lastCall[key] and (now - Safe.lastCall[key]) < gap then
            safeDbg("WARN", string.format("Rate-limited (%.2fs < %.2fs)", now - Safe.lastCall[key], gap), remote)
            return false, "rate_limited"
        end
        Safe.lastCall[key] = now
    end
    local ok, err = pcall(remote.FireServer, remote, ...)
    if not ok then
        safeDbg("ERROR", "FireServer error: " .. tostring(err), remote)
        return false, tostring(err)
    end
    return true
end

function Safe.Fire(remote, ...)
    return safeFireCore(remote, nil, ...)
end

function Safe.FireFast(remote, minGap, ...)
    return safeFireCore(remote, math.max(0.05, tonumber(minGap) or 0.1), ...)
end

local function safeInvokeCore(remote, customMinGap, ...)
    if typeof(remote) ~= "Instance" or not remote:IsA("RemoteFunction") then
        safeDbg("WARN", "Blocked: remote is nil or not a RemoteFunction", remote)
        return false, "invalid_remote"
    end
    if Safe.enabled then
        if not Safe.IsSafeState() then
            safeDbg("WARN", "Blocked: character not in safe state (dead/falling)", remote)
            return false, "unsafe_state"
        end
        local now = os.clock()
        local baseGap = tonumber(customMinGap) or Safe.minGap or 0.8
        local gap = baseGap + (customMinGap and 0 or (math.random() * 0.4))
        local firstArg = select(1, ...)
        local t1 = type(firstArg)
        local key = (t1 == "string" or t1 == "number" or t1 == "boolean")
            and (tostring(remote:GetFullName()) .. "::" .. tostring(firstArg))
            or remote
        if Safe.lastCall[key] and (now - Safe.lastCall[key]) < gap then
            safeDbg("WARN", string.format("Rate-limited (%.2fs < %.2fs)", now - Safe.lastCall[key], gap), remote)
            return false, "rate_limited"
        end
        Safe.lastCall[key] = now
    end
    local ok, res = pcall(remote.InvokeServer, remote, ...)
    if not ok then
        safeDbg("ERROR", "InvokeServer error: " .. tostring(res), remote)
        return false, tostring(res)
    end
    return true, res
end

function Safe.Invoke(remote, ...)
    return safeInvokeCore(remote, nil, ...)
end

function Safe.InvokeFast(remote, minGap, ...)
    return safeInvokeCore(remote, math.max(0.05, tonumber(minGap) or 0.1), ...)
end

-- Lá»›p 2.2: Delay ngáº«u nhiĂªn giá»‘ng ngÆ°á»i tháº­t
function Safe.HumanWait(base)
    base = tonumber(base) or 1
    if not Safe.enabled then return task.wait(base) end
    return task.wait(base + math.random() * base * 0.6)
end

-- Lá»›p 2.3: Teleport cĂ³ cooldown (trĂ¡nh dá»‹ch chuyá»ƒn liĂªn tá»¥c má»—i frame)
function Safe.Teleport(targetCFrame)
    if typeof(targetCFrame) ~= "CFrame" then return false, "Invalid CFrame" end
    if Safe.enabled and (os.clock() - Safe.lastTeleport) < Safe.tpCooldown then
        return false, "Teleport cooldown (2s)"
    end
    local lp = game:GetService("Players").LocalPlayer
    local char = lp and lp.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return false, "No character yet" end
    Safe.lastTeleport = os.clock()
    local ok, err = pcall(function() hrp.CFrame = targetCFrame end)
    if not ok then return false, tostring(err) end
    return true
end

-- Lá»›p 3.1: Kiá»ƒm tra khoáº£ng cĂ¡ch trÆ°á»›c khi gá»­i remote
function Safe.CanReach(targetPart, maxDist)
    local lp = game:GetService("Players").LocalPlayer
    local char = lp and lp.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp or typeof(targetPart) ~= "Instance" or not targetPart:IsA("BasePart") then
        return false
    end
    return (hrp.Position - targetPart.Position).Magnitude <= (maxDist or 10)
end

-- Lá»›p 3.1 (tiá»‡n Ă­ch): Náº¿u á»Ÿ xa thĂ¬ tá»± dá»‹ch chuyá»ƒn láº¡i gáº§n rá»“i kiá»ƒm tra láº¡i khoáº£ng cĂ¡ch
function Safe.MoveAndReach(targetPart, maxDist)
    if Safe.CanReach(targetPart, maxDist) then return true end
    if typeof(targetPart) ~= "Instance" or not targetPart:IsA("BasePart") then return false end
    local ok = Safe.Teleport(CFrame.new(targetPart.Position + Vector3.new(0, 3, 5)))
    if not ok then return false end
    Safe.HumanWait(1)
    return Safe.CanReach(targetPart, maxDist)
end

-- Lá»›p 2.4: Tá»± nghá»‰ ngÆ¡i 5-10 phĂºt sau má»—i 1 giá» cháº¡y liĂªn tá»¥c
function Safe.CheckRest()
    if not Safe.autoRest or not Safe.enabled then return false end
    if os.clock() - Safe.startTime > Safe.maxRuntime then
        local restSec = math.random(300, 600)
        print(string.format("[RUM Safe] Nghá»‰ ngÆ¡i %ds...", restSec))
        local endAt = os.clock() + restSec
        while Safe.alive and Safe.autoRest and Safe.enabled and os.clock() < endAt do
            task.wait(1)
        end
        Safe.startTime = os.clock()
        return true
    end
    return false
end

-- Quáº£n lĂ½ connection cá»§a script auto Ä‘á»ƒ tá»± dá»n khi Ä‘Ă³ng UI
function Safe.Track(conn)
    if conn then Safe.connections[#Safe.connections + 1] = conn end
    return conn
end

function Safe.IsAlive()
    return Safe.alive == true
end

function Safe.Unload()
    Safe.alive = false
    for _, c in ipairs(Safe.connections) do
        pcall(function() c:Disconnect() end)
    end
    table.clear(Safe.connections)
    table.clear(Safe.lastCall)
end

local function getService(name)
    return game:GetService(name)
end

local Players = getService("Players")
local UserInputService = getService("UserInputService")
local RunService = getService("RunService")
local Lighting = getService("Lighting")
local TweenService = getService("TweenService")
local HttpService = getService("HttpService")
local TeleportService = getService("TeleportService")
local LogService = getService("LogService")
local player = Players.LocalPlayer

-- Brand asset loader: do not execute anything from the linked site.
-- This script includes a compressed copy of the logo image supplied earlier by the user.
-- When a client supports local custom images it can display that PNG without Asset IDs.
-- Optional remote URL is checked as IMAGE BYTES only and is never used as script.
local imageStatus = "Waiting for image loader"
-- Fast base64: native executor decoder first, then a table-driven Lua fallback
-- (old version scanned the alphabet per character and was very slow on big images).
local B64 = {}
do
    local alpha = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    for i = 1, 64 do B64[alpha:byte(i)] = i - 1 end
end
local function nativeBase64()
    local candidates = {}
    pcall(function() if type(crypt) == "table" then table.insert(candidates, crypt.base64decode or crypt.base64_decode) end end)
    pcall(function() if type(base64_decode) == "function" then table.insert(candidates, base64_decode) end end)
    pcall(function() if type(base64) == "table" then table.insert(candidates, base64.decode) end end)
    return candidates
end
local function decodeBase64(data)
    data = data:gsub("[^%w%+/=]", "")
    for _, fn in ipairs(nativeBase64()) do
        if type(fn) == "function" then
            local ok, out = pcall(fn, data)
            if ok and type(out) == "string" and out:sub(1, 8) == "\137PNG\r\n\26\n" then return out end
        end
    end
    data = data:gsub("=", "")
    local out, n, len, i = {}, 0, #data, 1
    while i + 3 <= len do
        local a, b, c, d = data:byte(i, i + 3)
        local v = B64[a] * 262144 + B64[b] * 4096 + B64[c] * 64 + B64[d]
        n += 1
        out[n] = string.char(v // 65536, (v // 256) % 256, v % 256)
        i += 4
    end
    local rem = len - i + 1
    if rem == 2 then
        local a, b = data:byte(i, i + 1)
        n += 1; out[n] = string.char((B64[a] * 262144 + B64[b] * 4096) // 65536)
    elseif rem == 3 then
        local a, b, c = data:byte(i, i + 2)
        local v = B64[a] * 262144 + B64[b] * 4096 + B64[c] * 64
        n += 1; out[n] = string.char(v // 65536, (v // 256) % 256)
    end
    return table.concat(out)
end
local allConnections = {}
local noclipConnection = nil
local savedCollisions = setmetatable({}, {__mode = "k"})
local savedEffects = setmetatable({}, {__mode = "k"})
local originalMovement = setmetatable({}, {__mode = "k"})
local savedShadows = Lighting.GlobalShadows
local graphicsRevision = 0
local saveRevision = 0
local alive = true

local function connect(signal, fn, scope)
    local connection = signal:Connect(fn)
    table.insert(scope or allConnections, connection)
    return connection
end

-- Dispose previous V4/V5 instances when rerunning the pasted code.
local globalEnv = _G
if type(getgenv) == "function" then
    local ok, env = pcall(getgenv)
    if ok and type(env) == "table" then globalEnv = env end
end
for _, key in ipairs({"RUMScriptNative_Close", "RUMScriptV7_Close", "RUMScriptV6_Close", "RUMScriptV5_Close", "RUMScriptV4_Close"}) do
    if type(globalEnv[key])=="function" then pcall(globalEnv[key]) end
end

local defaults = {
    speed = 24, speedEnabled = false,
    jump = 60, jumpEnabled = false,
    noclip = false, antiAFK = false,
    antiLag = false, graphics = "High",
    fpsCap = "Default", autoSave = false,
    notifications = true, darkMode = true,
    autoReconnect = false, autoExecute = false,
    infJump = false, fly = false, flySpeed = 50, gravity = 196,
    fullbright = false, clickTP = false, showStats = false,
    lang = "en", debugConsole = true, debugOn = false,
    safeMode = true, autoRest = true, safeMinGap = 8,
}
local settings = table.clone(defaults)
local capability = {
    clipboard = type(setclipboard) == "function" or type(toclipboard) == "function",
    save = type(writefile) == "function" and type(readfile) == "function",
    delete = type(delfile) == "function",
    fps = type(setfpscap) == "function",
    studio = RunService:IsStudio(),
}
settings.autoSave = capability.save

local MAX_LOGS = 80
local logs = {}
local featureStatus = {
    ["UI"] = "Starting",
    ["Speed"] = "Off", ["Jump"] = "Off", ["Noclip"] = "Off",
    ["Idle alerts"] = "Off", ["Anti AFK"] = "Not implemented: Roblox idle timeout still applies", ["Graphics"] = "Default",
    ["FPS Cap"] = capability.fps and "Supported (not configured)" or "Unsupported by client",
    ["Auto Save"] = capability.save and "Available" or "Unsupported by client",
    ["Auto Execute"] = "Off",
    ["Auto Reconnect"] = "Off",
    ["Rejoin"] = "Untested",
    ["Safe Mode"] = "On (Executor: " .. Safe.executor .. ")",
    ["Auto Rest"] = "On (5-10m every 60m)",
}

local function stamp()
    return string.format("%.1fs", os.clock())
end
local function log(kind, key, message)
    kind = tostring(kind)
    message = tostring(message)
    if #message > 300 then message = message:sub(1, 300) .. "..." end
    table.insert(logs, {when = stamp(), kind = kind, key = key or "System", text = message})
    if #logs > MAX_LOGS then table.remove(logs, 1) end
end
-- Debug store: errors from game-script callbacks and (optionally) the executor console.
local dbg = {errors = {}, total = 0}
local function dbgAdd(source, text, noForward)
    if not settings.debugOn and source == "console" then return end
    text = tostring(text)
    if #text > 700 then text = text:sub(1, 700) .. "..." end
    dbg.total = dbg.total + 1
    table.insert(dbg.errors, {when = stamp(), source = tostring(source), text = text})
    if #dbg.errors > 200 then table.remove(dbg.errors, 1) end
    -- Also feed the standalone RUM Debug module (if loaded) so everything lands in one timeline.
    if source ~= "console" and not noForward then
        pcall(function()
            local d = globalEnv and globalEnv.RUM_DEBUG
            if type(d) == "table" and d.active and type(d.Log) == "function" then
                d.Log("ERROR", source, text, "UI callback")
            end
        end)
    end
end
local function status(key, description)
    featureStatus[key] = tostring(description)
    log("STATUS", key, description)
end
local function guarded(key, fn)
    local ok, a, b = xpcall(fn, function(err)
        return tostring(err) .. "\n" .. debug.traceback("", 2)
    end)
    if not ok then
        status(key, "ERROR")
        log("ERROR", key, a)
        return false, a
    end
    return true, a, b
end

local function sanitize(value)
    if type(value) == "string" or type(value) == "number" or type(value) == "boolean" then
        return value
    end
    return nil
end
local function loadSettings()
    if not capability.save then
        log("INFO", "Auto Save", "No readfile/writefile; settings apply for this session only")
        return
    end
    local ok, raw = pcall(readfile, CONFIG.SAVE_FILE)
    if not ok or type(raw) ~= "string" or raw == "" then
        log("INFO", "Auto Save", "No saved configuration found")
        return
    end
    local parseOK, data = pcall(function() return HttpService:JSONDecode(raw) end)
    if not parseOK or type(data) ~= "table" then
        log("ERROR", "Auto Save", "Saved JSON invalid; defaults applied")
        return
    end
    for key, expected in pairs(defaults) do
        if type(data[key]) == type(expected) and sanitize(data[key]) ~= nil then
            if key == "speed" then
                settings[key] = math.clamp(data[key], 0, 100)
            elseif key == "jump" then
                settings[key] = math.clamp(data[key], 0, 150)
            elseif key == "graphics" then
                if table.find({"Low", "Balanced", "High"}, data[key]) then settings[key] = data[key] end
            elseif key == "fpsCap" then
                if table.find({"Default", "30", "60", "120", "Unlimited"}, data[key]) then settings[key] = data[key] end
            else
                settings[key] = data[key]
            end
        end
    end
    if not capability.save then settings.autoSave = false end
    status("Auto Save", "Loaded saved preferences")
end
loadSettings()
settings.debugOn = false -- Debug always starts OFF
Safe.enabled = settings.safeMode ~= false
Safe.autoRest = settings.autoRest ~= false
Safe.minGap = math.clamp((tonumber(settings.safeMinGap) or 8) / 10, 0.1, 3.0)
featureStatus["Safe Mode"] = Safe.enabled and ("On (Executor: " .. Safe.executor .. ")") or "Off"
featureStatus["Auto Rest"] = Safe.autoRest and "On (5-10m every 60m)" or "Off"
-- Set by the queued loader after an auto-execute teleport so the chain keeps going
-- even when this client cannot save files.
do
    local resume = globalEnv.RUMScript_Resume
    if type(resume) == "table" then
        if resume.autoExecute == true then settings.autoExecute = true end
        if resume.autoReconnect == true then settings.autoReconnect = true end
        globalEnv.RUMScript_Resume = nil
    end
end

local function writeSettings()
    if not capability.save then return false, "Missing readfile/writefile API" end
    local ok, err = pcall(function()
        writefile(CONFIG.SAVE_FILE, HttpService:JSONEncode(settings))
    end)
    if ok then status("Auto Save", "Saved locally") return true end
    status("Auto Save", "ERROR: save failed")
    log("ERROR", "Auto Save", err)
    return false, tostring(err)
end
local pauseAfterDelete = false
local function queueSave()
    saveRevision += 1
    local this = saveRevision
    if not settings.autoSave or not capability.save or pauseAfterDelete then return end
    task.delay(0.7, function()
        if alive and this == saveRevision then writeSettings() end
    end)
end

local function getHumanoid()
    if not player then return nil, "LocalPlayer not available" end
    local char = player.Character
    if not char then return nil, "Character not spawned" end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return nil, "Character Humanoid missing" end
    return hum
end
local function captureMovement(hum)
    if not originalMovement[hum] then
        originalMovement[hum] = {
            speed = hum.WalkSpeed,
            power = hum.JumpPower,
            height = hum.JumpHeight,
            usePower = hum.UseJumpPower,
        }
    end
    return originalMovement[hum]
end
local function applyMovement(feature)
    local hum, reason = getHumanoid()
    if not hum then
        log("ERROR", feature or "Movement", reason)
        return false, reason
    end
    local base = captureMovement(hum)
    local ok, err = pcall(function()
        hum.WalkSpeed = settings.speedEnabled and settings.speed or base.speed
        if hum.UseJumpPower then
            hum.JumpPower = settings.jumpEnabled and settings.jump or base.power
        else
            -- JumpHeight and JumpPower are not interchangeable.
            hum.JumpHeight = settings.jumpEnabled and (base.height * settings.jump / 50) or base.height
        end
    end)
    if not ok then
        log("ERROR", feature or "Movement", err)
        return false, tostring(err)
    end
    featureStatus.Speed = settings.speedEnabled and ("Client WalkSpeed readback: " .. tostring(hum.WalkSpeed)) or "Off"
    local currentJump=hum.UseJumpPower and hum.JumpPower or hum.JumpHeight
    featureStatus.Jump = settings.jumpEnabled and ("Client jump readback: " .. tostring(currentJump)) or "Off"
    log("MEASURE", "Movement", "WalkSpeed="..tostring(hum.WalkSpeed).." Jump="..tostring(currentJump).." (client attributes only)")
    -- Diagnose game systems reverting client edits after application.
    task.delay(.7, function()
        if not alive or not hum.Parent then return end
        if settings.speedEnabled and math.abs(hum.WalkSpeed-settings.speed) > .1 then
            status("Speed", "Value reverted by game: " .. tostring(hum.WalkSpeed))
        end
        if settings.jumpEnabled then
            local expected = hum.UseJumpPower and settings.jump or (base.height*settings.jump/50)
            local observed = hum.UseJumpPower and hum.JumpPower or hum.JumpHeight
            if math.abs(observed-expected) > .1 then
                status("Jump", "Value reverted by game: " .. tostring(observed))
            end
        end
    end)
    return true
end
local function restoreCollisions()
    for part, original in pairs(savedCollisions) do
        if part and part.Parent then pcall(function() part.CanCollide = original end) end
    end
    savedCollisions = setmetatable({}, {__mode = "k"})
end
local function noclipStep()
    if not settings.noclip then return end
    if not player or not player.Character then return end
    for _, obj in ipairs(player.Character:GetDescendants()) do
        if obj:IsA("BasePart") then
            if savedCollisions[obj] == nil then savedCollisions[obj] = obj.CanCollide end
            obj.CanCollide = false
        end
    end
end
local function applyNoclip()
    if noclipConnection then noclipConnection:Disconnect() noclipConnection = nil end
    if settings.noclip then
        local ok, err = guarded("Noclip", function()
            noclipConnection = RunService.Stepped:Connect(noclipStep)
            noclipStep()
        end)
        if not ok then return false, err end
        status("Noclip", "Enabled locally; server may override")
    else
        restoreCollisions()
        status("Noclip", "Off")
    end
    return true
end

-- Anti AFK: the earlier implementation monitored Idled only and could not prevent the 20-minute timeout.
-- Try VirtualUser input on the real idle event; do not claim success until a live session passes 20 minutes.
-- Some clients block VirtualUser. Refuse to show an ON state when the service is not accessible.
local idleConnection = nil
local idleNotice = nil
local lastIdleWarningAt = -math.huge
local afkState = {lastActionAt=-math.huge,attempts=0,sent=0,failed=0,virtualUser=nil,disabledConns={},token=0}
function afkState.resolveVirtualUser()
    local ok, service = pcall(function() return game:GetService('VirtualUser') end)
    if ok and service then return service end
    return nil
end
function afkState.restoreIdledConns()
    for _, c in ipairs(afkState.disabledConns) do
        pcall(function()
            if type(c.Enable) == 'function' then c:Enable() end
        end)
    end
    table.clear(afkState.disabledConns)
end
function afkState.sendAntiAFKInput()
    local service=afkState.virtualUser or afkState.resolveVirtualUser()
    if not service then return false, 'VirtualUser service unavailable' end
    afkState.virtualUser=service
    local camera=workspace.CurrentCamera
    local cf=camera and camera.CFrame or CFrame.new()
    local at=Vector2.new(0,0)
    -- Prefer Button2Down + brief hold + Button2Up (more reliable than ClickButton2 on Delta/mobile).
    local ok,err=pcall(function()
        service:CaptureController()
        service:Button2Down(at,cf)
        task.wait(0.1)
        service:Button2Up(at,cf)
    end)
    if ok then return true,'VirtualUser:Button2Down/Up' end
    local second,another=pcall(function()
        service:CaptureController()
        service:ClickButton2(at,cf)
    end)
    if second then return true,'VirtualUser:ClickButton2' end
    return false,tostring(err)..' / '..tostring(another)
end
local function applyAntiAFK()
    afkState.token += 1
    local myToken = afkState.token
    if idleConnection then idleConnection:Disconnect();idleConnection=nil end
    afkState.restoreIdledConns()
    lastIdleWarningAt=-math.huge
    afkState.lastActionAt=-math.huge
    if not settings.antiAFK then
        status('Idle alerts','Off')
        status('Anti AFK','Off')
        return true
    end
    -- Disable default Roblox Idled listeners when executor supports getconnections.
    local disabledCount = 0
    if type(getconnections) == 'function' then
        pcall(function()
            for _, c in ipairs(getconnections(player.Idled)) do
                if type(c.Disable) == 'function' then
                    c:Disable()
                    table.insert(afkState.disabledConns, c)
                    disabledCount += 1
                end
            end
        end)
    end
    afkState.virtualUser=afkState.resolveVirtualUser()
    if not afkState.virtualUser and disabledCount == 0 then
        status('Anti AFK','Unavailable: no VirtualUser or getconnections')
        return false,'VirtualUser API unavailable in this client'
    end
    idleConnection=player.Idled:Connect(function(secondsIdle)
        if not alive or not settings.antiAFK or afkState.token ~= myToken then return end
        local elapsed=math.floor(tonumber(secondsIdle) or 0)
        local now=os.clock()
        if now-afkState.lastActionAt<30 then return end
        afkState.lastActionAt=now
        afkState.attempts=afkState.attempts+1
        local ok,method=afkState.sendAntiAFKInput()
        if ok then
            afkState.sent=afkState.sent+1
            status('Anti AFK','Input sent ('..tostring(method)..') | disabled='..tostring(disabledCount))
            log('ACTION','Anti AFK','VirtualUser input dispatched after '..tostring(elapsed)..'s idle')
        else
            afkState.failed=afkState.failed+1
            status('Anti AFK','FAILED to send input: '..tostring(method):sub(1,115))
            log('ERROR','Anti AFK',tostring(method))
            if idleNotice then idleNotice('Anti AFK input blocked; interact manually') end
        end
        if elapsed>=15*60 and elapsed-lastIdleWarningAt>=60 then
            lastIdleWarningAt=elapsed
            if idleNotice then idleNotice('Idle '..tostring(math.floor(elapsed/60))..' min; verify activity') end
        end
    end)
    -- Periodic keep-alive pulse every 10 minutes as a safety net on mobile/Delta.
    if afkState.virtualUser then
        task.spawn(function()
            while alive and settings.antiAFK and afkState.token == myToken do
                for _ = 1, 600 do
                    if not alive or not settings.antiAFK or afkState.token ~= myToken then return end
                    task.wait(1)
                end
                if not alive or not settings.antiAFK or afkState.token ~= myToken then return end
                afkState.attempts += 1
                local ok, method = afkState.sendAntiAFKInput()
                if ok then
                    afkState.sent += 1
                    afkState.lastActionAt = os.clock()
                    log('ACTION', 'Anti AFK', 'Periodic keep-alive sent (' .. tostring(method) .. ')')
                else
                    afkState.failed += 1
                    log('ERROR', 'Anti AFK', 'Periodic keep-alive failed: ' .. tostring(method))
                end
            end
        end)
    end
    status('Idle alerts','Connected to Player.Idled')
    status('Anti AFK','Armed (Button2Down/Up + 10m pulse | disabled='..tostring(disabledCount)..')')
    return true
end

local function rememberSet(obj, property, value)
    local entry = savedEffects[obj]
    if not entry then entry = {} savedEffects[obj] = entry end
    if entry[property] == nil then
        local ok, old = pcall(function() return obj[property] end)
        if not ok then return end
        entry[property] = old
    end
    pcall(function() obj[property] = value end)
end
local gfx = {conns = {}, fpsTouched = false}
local function restoreEffects()
    for _, c in ipairs(gfx.conns) do pcall(function() c:Disconnect() end) end
    gfx.conns = {}
    for obj, properties in pairs(savedEffects) do
        if obj then
            for property, value in pairs(properties) do
                pcall(function() obj[property] = value end)
            end
        end
    end
    savedEffects = setmetatable({}, {__mode = "k"})
    pcall(function() Lighting.GlobalShadows = savedShadows end)
end
-- Graphics levels: High = leave the game untouched.
-- Balanced = no post effects / global shadows / light shadows / terrain decoration.
-- Low (or Anti Lag) = Balanced + no particles, decals, reflections, part shadows, flat materials, quality level 1.
local function applyGraphics()
    graphicsRevision += 1
    local revision = graphicsRevision
    local level = settings.antiLag and "Low" or settings.graphics
    restoreEffects()
    if level ~= "Low" and level ~= "Balanced" then
        status("Graphics", "Default visual effects restored")
        return
    end
    local low = (level == "Low")
    local count = 0
    local function process(ob)
        local changed = false
        if ob:IsA("PostEffect") or ob:IsA("Atmosphere") and low then
            if ob:IsA("PostEffect") then rememberSet(ob, "Enabled", false) else rememberSet(ob, "Density", 0) end
            changed = true
        elseif ob:IsA("Light") then
            rememberSet(ob, "Shadows", false)
            changed = true
        elseif low then
            if ob:IsA("ParticleEmitter") or ob:IsA("Trail") or ob:IsA("Beam")
                or ob:IsA("Fire") or ob:IsA("Smoke") or ob:IsA("Sparkles") then
                rememberSet(ob, "Enabled", false)
                changed = true
            elseif ob:IsA("Decal") or ob:IsA("Texture") then
                rememberSet(ob, "Transparency", 1)
                changed = true
            elseif ob:IsA("BasePart") and not ob:IsA("Terrain") then
                rememberSet(ob, "Material", Enum.Material.SmoothPlastic)
                rememberSet(ob, "Reflectance", 0)
                rememberSet(ob, "CastShadow", false)
                changed = true
            end
        end
        if changed then count += 1 end
    end
    rememberSet(Lighting, "GlobalShadows", false)
    pcall(function()
        local terrain = workspace:FindFirstChildOfClass("Terrain")
        if terrain then
            rememberSet(terrain, "Decoration", false)
            if low then
                rememberSet(terrain, "WaterWaveSize", 0)
                rememberSet(terrain, "WaterWaveSpeed", 0)
                rememberSet(terrain, "WaterReflectance", 0)
            end
        end
    end)
    if low then
        pcall(function()
            local ugs = UserSettings():GetService("UserGameSettings")
            rememberSet(ugs, "SavedQualityLevel", Enum.SavedQualitySetting.QualityLevel1)
        end)
    end
    -- Objects the game creates later (maps, effects, NPCs) get the same treatment.
    for _, source in ipairs({Lighting, workspace}) do
        local ok, conn = pcall(function()
            return source.DescendantAdded:Connect(function(ob) pcall(process, ob) end)
        end)
        if ok then table.insert(gfx.conns, conn) end
    end
    task.spawn(function()
        local ok, err = guarded("Graphics", function()
            for _, source in ipairs({Lighting, workspace}) do
                for index, ob in ipairs(source:GetDescendants()) do
                    if not alive or revision ~= graphicsRevision then return end
                    pcall(process, ob)
                    if index % 400 == 0 then task.wait() end
                end
            end
            if revision == graphicsRevision then
                local detail = level .. ": changed " .. count .. " objects; GlobalShadows=" .. tostring(Lighting.GlobalShadows)
                if count == 0 then detail = detail .. " (nothing to change; FPS gain unverified)" end
                status("Graphics", detail)
            end
        end)
        if not ok then log("ERROR", "Graphics", err) end
    end)
end
local function applyFPSCap(value)
    if value == "Default" and not gfx.fpsTouched then
        status("FPS Cap", "Default (no override requested)")
        return true
    end
    if not capability.fps then
        status("FPS Cap", "Unsupported: setfpscap unavailable")
        return false, "This executor has no setfpscap"
    end
    local n
    if value == "Default" then n = 60
    elseif value == "Unlimited" then n = 0
    else n = tonumber(value) end
    local ok, err = pcall(function() setfpscap(n) end)
    if not ok then
        status("FPS Cap", "Failed to apply cap")
        log("ERROR", "FPS Cap", err)
        return false, tostring(err)
    end
    gfx.fpsTouched = (value ~= "Default")
    status("FPS Cap", "Requested " .. tostring(value) .. " (setfpscap " .. tostring(n) .. "; client-dependent)")
    return true
end

-- ===================== AUTO EXECUTE + AUTO RECONNECT =====================
-- Auto Execute: queue_on_teleport re-runs this script in the next server.
-- Auto Reconnect: watches for the disconnect prompt, then teleports back (same server first).
local autoExec = {queued = false, conn = nil, count = 0}
local reconnect = {conns = {}, busy = false, attempts = 0, token = 0}
local function getQueueFn()
    if type(queue_on_teleport) == "function" then return queue_on_teleport end
    if type(queueonteleport) == "function" then return queueonteleport end
    if type(syn) == "table" and type(syn.queue_on_teleport) == "function" then return syn.queue_on_teleport end
    if type(fluxus) == "table" and type(fluxus.queue_on_teleport) == "function" then return fluxus.queue_on_teleport end
    return nil
end
local function resumeBody()
    -- 1) Náº¡p láº¡i qua Bridge: tá»± chá»n Ä‘Ăºng script theo Place ID, dĂ¹ng key Ä‘Ă£ lÆ°u, háº¿t háº¡n thĂ¬ há»i láº¡i
    if CONFIG.SCRIPT_URL ~= "" then
        return "loadstring(game:HttpGet(" .. string.format("%q", CONFIG.SCRIPT_URL) .. "))()"
    end
    -- 2) Dá»± phĂ²ng: Bridge Ä‘Ă£ tá»± bĂ¡o cĂ¡ch gá»i láº¡i script báº±ng key Ä‘ang há»£p lá»‡
    if type(globalEnv.RUMScript_ResumeCode) == "string" and globalEnv.RUMScript_ResumeCode ~= "" then
        return globalEnv.RUMScript_ResumeCode
    end
    return nil
end
local function buildLoader()
    local body = resumeBody()
    if not body then return nil end
    return table.concat({
        "if not game:IsLoaded() then game.Loaded:Wait() end",
        "pcall(function() local g=(type(getgenv)=='function' and getgenv()) or _G; g.RUMScript_Resume={autoExecute=true,autoReconnect=" .. tostring(settings.autoReconnect == true) .. "} end)",
        body,
    }, "\n")
end
local function ensureQueued(reason)
    if not settings.autoExecute then return false end
    if autoExec.queued then return true end
    local queueFn = getQueueFn()
    if not queueFn then status("Auto Execute", "ERROR: client has no queue_on_teleport"); return false end
    local code = buildLoader()
    if not code then status("Auto Execute", "ERROR: no script source (SCRIPT_FILE / SCRIPT_URL)"); return false end
    local ok, err = pcall(queueFn, code)
    if not ok then status("Auto Execute", "ERROR: " .. tostring(err):sub(1, 100)); return false end
    autoExec.queued = true
    autoExec.count += 1
    status("Auto Execute", "Queued for next teleport (" .. tostring(reason) .. "); NOT verified until you arrive")
    return true
end
local function applyAutoExecute()
    if autoExec.conn then autoExec.conn:Disconnect(); autoExec.conn = nil end
    autoExec.queued = false
    if not settings.autoExecute then status("Auto Execute", "Off"); return true end
    if not getQueueFn() then
        status("Auto Execute", "Unavailable: client has no queue_on_teleport")
        return false, "This executor has no queue_on_teleport"
    end
    if not resumeBody() then
        status("Auto Execute", "Needs script source (SCRIPT_FILE / SCRIPT_URL)")
        return false, "Save this script as " .. CONFIG.SCRIPT_FILE .. " in your workspace folder (or set SCRIPT_URL), then turn it on"
    end
    autoExec.conn = player.OnTeleport:Connect(function(state)
        if state == Enum.TeleportState.Started or state == Enum.TeleportState.RequestedFromServer
            or state == Enum.TeleportState.WaitingForServer then
            ensureQueued("teleport started")
        end
    end)
    status("Auto Execute", "Armed: hub re-runs after teleport; NOT verified until a real teleport")
    return true
end
local function startReconnect(reason)
    if reconnect.busy or not alive or not settings.autoReconnect then return end
    reconnect.busy = true
    status("Auto Reconnect", "Disconnect detected (" .. tostring(reason) .. "); rejoining in " .. CONFIG.RECONNECT_DELAY .. "s")
    task.spawn(function()
        task.wait(CONFIG.RECONNECT_DELAY)
        for attempt = 1, CONFIG.RECONNECT_ATTEMPTS do
            if not alive or not settings.autoReconnect then break end
            reconnect.attempts += 1
            local sameServer = false -- server cÅ© thÆ°á»ng Ä‘Ă£ Ä‘á»©t (lá»—i 260), vĂ o tháº³ng server má»›i
            ensureQueued("reconnect")
            local ok, err = pcall(function()
                if sameServer then
                    TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, player)
                else
                    TeleportService:Teleport(game.PlaceId, player)
                end
            end)
            status("Auto Reconnect", "Attempt " .. attempt .. "/" .. CONFIG.RECONNECT_ATTEMPTS
                .. (sameServer and " (same server)" or " (new server)") .. (ok and " sent" or (" FAILED: " .. tostring(err):sub(1, 80))))
            task.wait(8 + attempt * 2)
        end
        reconnect.busy = false
        if alive then status("Auto Reconnect", "Gave up after " .. CONFIG.RECONNECT_ATTEMPTS .. " attempts") end
    end)
end
local function disarmRuntime()
    reconnect.token += 1
    for _, c in ipairs(reconnect.conns) do pcall(function() c:Disconnect() end) end
    table.clear(reconnect.conns)
    if autoExec.conn then pcall(function() autoExec.conn:Disconnect() end); autoExec.conn = nil end
end
local function applyAutoReconnect()
    reconnect.token += 1
    local token = reconnect.token
    for _, c in ipairs(reconnect.conns) do pcall(function() c:Disconnect() end) end
    table.clear(reconnect.conns)
    reconnect.busy = false
    if not settings.autoReconnect then status("Auto Reconnect", "Off"); return true end
    local guiService = getService("GuiService")
    table.insert(reconnect.conns, guiService.ErrorMessageChanged:Connect(function()
        local msg = ""
        pcall(function() msg = guiService:GetErrorMessage() end)
        if msg ~= "" then startReconnect("error message") end
    end))
    task.spawn(function()
        local ok, overlay = pcall(function()
            local gui = getService("CoreGui"):WaitForChild("RobloxPromptGui", 5)
            return gui and gui:WaitForChild("promptOverlay", 5)
        end)
        if not alive or token ~= reconnect.token then return end
        if not ok or not overlay then
            log("INFO", "Auto Reconnect", "CoreGui prompt not accessible; using GuiService only")
            return
        end
        table.insert(reconnect.conns, overlay.ChildAdded:Connect(function(child)
            if child.Name == "ErrorPrompt" then startReconnect("error prompt") end
        end))
        if overlay:FindFirstChild("ErrorPrompt") then startReconnect("error prompt present") end
    end)
    status("Auto Reconnect", "Armed: watching for disconnect; NOT verified until a real disconnect")
    return true
end

-- ===================== EXTRA TOOLS (Infinite Jump, Fly, Gravity, Fullbright, Click TP, Server Hop...) =====================
local extras = {conns = {}, fb = nil, fbToken = 0, flyObjs = {}, defaultGravity = 196.2}
pcall(function() extras.defaultGravity = workspace.Gravity end)
function extras.drop(name)
    local c = extras.conns[name]
    if c then pcall(function() c:Disconnect() end) extras.conns[name] = nil end
end
function extras.applyInfJump()
    extras.drop("infJump")
    if settings.infJump then
        extras.conns.infJump = UserInputService.JumpRequest:Connect(function()
            local hum = getHumanoid()
            if hum then pcall(function() hum:ChangeState(Enum.HumanoidStateType.Jumping) end) end
        end)
        status("Infinite Jump", "On (game may still block it)")
    else
        status("Infinite Jump", "Off")
    end
    return true
end
function extras.stopFly()
    extras.drop("fly")
    for _, o in pairs(extras.flyObjs) do pcall(function() o:Destroy() end) end
    extras.flyObjs = {}
    local hum = getHumanoid()
    if hum then pcall(function() hum.PlatformStand = false end) end
end
function extras.applyFly()
    extras.stopFly()
    if not settings.fly then status("Fly", "Off") return true end
    local hum = getHumanoid()
    local hrp = hum and hum.RootPart
    if not hrp then return false, "No character yet" end
    local bv = Instance.new("BodyVelocity")
    bv.MaxForce = Vector3.new(1e9, 1e9, 1e9)
    bv.Velocity = Vector3.new(0, 0, 0)
    bv.Parent = hrp
    local bg = Instance.new("BodyGyro")
    bg.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
    bg.P = 9e4
    bg.CFrame = hrp.CFrame
    bg.Parent = hrp
    extras.flyObjs = {bv, bg}
    hum.PlatformStand = true
    extras.conns.fly = RunService.RenderStepped:Connect(function()
        local cam = workspace.CurrentCamera
        if not cam or not bv.Parent then return end
        local move = Vector3.new(0, 0, 0)
        local md = hum.MoveDirection
        if md.Magnitude > 0 then
            local rel = cam.CFrame:VectorToObjectSpace(md)
            move = cam.CFrame.RightVector * rel.X + cam.CFrame.LookVector * (-rel.Z)
        end
        if UserInputService:IsKeyDown(Enum.KeyCode.Space) then move = move + Vector3.new(0, 1, 0) end
        if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then move = move - Vector3.new(0, 1, 0) end
        if move.Magnitude > 0 then bv.Velocity = move.Unit * settings.flySpeed else bv.Velocity = Vector3.new(0, 0, 0) end
        bg.CFrame = cam.CFrame
    end)
    status("Fly", "On: Space up, Ctrl down (PC); phone: push stick toward where the camera looks")
    return true
end
function extras.applyGravity()
    local g = tonumber(settings.gravity) or 196
    pcall(function() workspace.Gravity = (g == 196) and extras.defaultGravity or g end)
    status("Gravity", tostring(g))
    return true
end
function extras.applyFullbright()
    extras.fbToken = extras.fbToken + 1
    local token = extras.fbToken
    if not settings.fullbright then
        if extras.fb then
            for prop, value in pairs(extras.fb) do pcall(function() Lighting[prop] = value end) end
            extras.fb = nil
        end
        status("Fullbright", "Off")
        return true
    end
    if not extras.fb then
        extras.fb = {}
        for _, prop in ipairs({"Brightness", "ClockTime", "FogEnd", "FogStart", "GlobalShadows", "Ambient", "OutdoorAmbient"}) do
            pcall(function() extras.fb[prop] = Lighting[prop] end)
        end
    end
    task.spawn(function()
        while alive and extras.fbToken == token and settings.fullbright do
            pcall(function()
                Lighting.Brightness = 2
                Lighting.ClockTime = 14
                Lighting.FogStart = 0
                Lighting.FogEnd = 1e6
                Lighting.GlobalShadows = false
                Lighting.Ambient = Color3.fromRGB(178, 178, 178)
                Lighting.OutdoorAmbient = Color3.fromRGB(178, 178, 178)
            end)
            task.wait(1)
        end
    end)
    status("Fullbright", "On (re-applied every second)")
    return true
end
function extras.applyClickTP()
    extras.drop("clickTP")
    if settings.clickTP then
        extras.conns.clickTP = UserInputService.InputBegan:Connect(function(inp, processed)
            if processed or inp.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
            if not UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then return end
            local hum = getHumanoid()
            local hrp = hum and hum.RootPart
            local mouse = player:GetMouse()
            if hrp and mouse and mouse.Hit then
                Safe.Teleport(CFrame.new(mouse.Hit.Position + Vector3.new(0, 3, 0)))
            end
        end)
        status("Click Teleport", "On: hold Ctrl + click (PC only)")
    else
        status("Click Teleport", "Off")
    end
    return true
end
function extras.teleportTo(target)
    local hum = getHumanoid()
    local hrp = hum and hum.RootPart
    local tchar = target and target.Character
    local thrp = tchar and tchar:FindFirstChild("HumanoidRootPart")
    if not hrp then return false, "No character yet" end
    if not thrp then return false, "That player has no character yet" end
    return Safe.Teleport(thrp.CFrame * CFrame.new(0, 0, 3))
end
function extras.resetCharacter()
    local hum = getHumanoid()
    if not hum then return false, "No character yet" end
    hum.Health = 0
    return true
end
function extras.copyIds()
    local cb = type(setclipboard) == "function" and setclipboard or type(toclipboard) == "function" and toclipboard or nil
    if not cb then return false, "Clipboard is not supported by this executor" end
    local text = "PlaceId: " .. tostring(game.PlaceId) .. "\nJobId: " .. tostring(game.JobId)
    local ok = pcall(function() cb(text) end)
    return ok, ok and "Copied PlaceId and JobId" or "Copy failed"
end
-- mode "small" = server Ă­t ngÆ°á»i nháº¥t; otherwise a random other server.
function extras.serverHop(mode)
    local url = string.format("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100", game.PlaceId)
    local ok, body = pcall(function() return game:HttpGet(url) end)
    if not ok then return false, "Could not load the server list" end
    local ok2, data = pcall(function() return HttpService:JSONDecode(body) end)
    if not ok2 or type(data) ~= "table" or type(data.data) ~= "table" then
        return false, "Invalid server list (possibly rate-limited, try again later)"
    end
    local pool = {}
    for _, sv in ipairs(data.data) do
        if sv.id ~= game.JobId and type(sv.playing) == "number" and type(sv.maxPlayers) == "number"
            and sv.playing < sv.maxPlayers - 1 then
            table.insert(pool, sv)
        end
    end
    if #pool == 0 then return false, "No suitable server found" end
    local pick = (mode == "small") and pool[1] or pool[math.random(1, #pool)]
    local ok3, err = pcall(function() TeleportService:TeleportToPlaceInstance(game.PlaceId, pick.id, player) end)
    if not ok3 then return false, tostring(err) end
    return true, "Joining server " .. pick.playing .. "/" .. pick.maxPlayers
end
function extras.applyAll()
    extras.applyInfJump(); extras.applyFly(); extras.applyGravity()
    extras.applyFullbright(); extras.applyClickTP()
    if extras.statsHook then pcall(extras.statsHook) end
end
function extras.stopAll()
    extras.stopFly()
    extras.drop("infJump"); extras.drop("clickTP")
    settings.fullbright = false
    pcall(extras.applyFullbright)
    pcall(function() workspace.Gravity = extras.defaultGravity end)
end

local function setOption(key, value)
    log("ACTION", key, "Requested " .. tostring(value))
    local previous = settings[key]
    settings[key] = value
    local ok, message = true, nil
    if key == "speed" or key == "jump" or key == "speedEnabled" or key == "jumpEnabled" then
        ok, message = applyMovement(key)
    elseif key == "noclip" then
        ok, message = applyNoclip()
    elseif key == "antiAFK" then
        ok, message = applyAntiAFK()
    elseif key == "infJump" then
        ok, message = extras.applyInfJump()
    elseif key == "fly" then
        ok, message = extras.applyFly()
    elseif key == "gravity" then
        ok, message = extras.applyGravity()
    elseif key == "fullbright" then
        ok, message = extras.applyFullbright()
    elseif key == "clickTP" then
        ok, message = extras.applyClickTP()
    elseif key == "showStats" then
        if extras.statsHook then pcall(extras.statsHook) end
    elseif key == "autoReconnect" then
        ok, message = applyAutoReconnect()
    elseif key == "autoExecute" then
        ok, message = applyAutoExecute()
    elseif key == "antiLag" or key == "graphics" then
        applyGraphics()
    elseif key == "fpsCap" then
        ok, message = applyFPSCap(value)
    elseif key == "safeMode" then
        Safe.enabled = value == true
        status("Safe Mode", Safe.enabled and ("On (Executor: " .. Safe.executor .. ")") or "Off")
    elseif key == "autoRest" then
        Safe.autoRest = value == true
        if Safe.autoRest then Safe.startTime = os.clock() end
        status("Auto Rest", Safe.autoRest and "On (5-10m every 60m)" or "Off")
    elseif key == "safeMinGap" then
        local v = math.clamp(tonumber(value) or 8, 1, 30)
        settings.safeMinGap = v
        Safe.minGap = v / 10
        status("Safe Mode", string.format("MinGap=%.1fs (Executor: %s)", Safe.minGap, Safe.executor))
    elseif key == "autoSave" and value and not capability.save then
        ok, message = false, "This client cannot save files"
    end
    if not ok then
        settings[key] = previous
        log("ERROR", key, message or "Failed to apply setting")
        return false, message
    end
    pauseAfterDelete = false
    if key == "autoSave" and capability.save then
        -- Persist both ON and OFF once, otherwise disabling Auto Save gets lost on restart.
        writeSettings()
    else
        queueSave()
    end
    local note = "Client request accepted; gameplay effect NOT verified"
    if key=="autoSave" then note=capability.save and "Configuration write attempted; see Auto Save status" or "No save support" end
    if key=="fpsCap" then note="FPS cap request sent; actual FPS NOT verified" end
    if key=="antiLag" or key=="graphics" then note="Graphics scan started; check Graphics status for actual changes" end
    log("APPLIED_LOCAL",key,note)
    return true
end

local function makeReport()
    local lines = {
        "RUM SCRIPT NATIVE / DEBUG REPORT",
        "Generated locally. No data was sent automatically.",
        "Time: " .. stamp(),
        "Mode: " .. (capability.studio and "Studio" or "Roblox client"),
        "Executor: " .. tostring(Safe.executor) .. " | Safe Mode: " .. tostring(Safe.enabled) .. " | Auto Rest: " .. tostring(Safe.autoRest),
        "LocalPlayer: " .. tostring(player ~= nil),
        "Character/Humanoid: " .. tostring(getHumanoid() ~= nil),
        "File API: " .. tostring(capability.save),
        "Clipboard API: " .. tostring(capability.clipboard),
        "FPS API: " .. tostring(capability.fps),
        "Idle timeout prevention: VirtualUser attempt (20-min validation required)",
        "AFK input attempts / sent / failed: "..afkState.attempts.." / "..afkState.sent.." / "..afkState.failed,
        "Auto Execute API: queue_on_teleport " .. (getQueueFn() and "available" or "MISSING") .. " | script source " .. (resumeBody() and "found" or "MISSING") .. " | queued " .. autoExec.count .. "x",
        "Auto Reconnect attempts: " .. reconnect.attempts,
        "Captured errors: " .. tostring(#dbg.errors) .. " (total since start: " .. tostring(dbg.total) .. ")",
        "Brand image: " .. imageStatus,
        "Image URL: rumscript.com/uploads/... (PNG only; no code executed)",
        "Server features: NOT PROVIDED (client-only)",
        "",
        "FEATURE STATUS",
    }
    local keys = {}
    for key in pairs(featureStatus) do table.insert(keys, key) end
    table.sort(keys)
    for _, key in ipairs(keys) do table.insert(lines, key .. ": " .. featureStatus[key]) end
    table.insert(lines, "")
    table.insert(lines, "RECENT EVENTS")
    for _, entry in ipairs(logs) do
        table.insert(lines, string.format("[%s][%s][%s] %s", entry.when, entry.kind, entry.key, entry.text))
    end
    table.insert(lines, "")
    table.insert(lines, "Before sharing, remove any sensitive text you do not recognize.")
    return table.concat(lines, "\n")
end




local LOGO_DATA = [==[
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
]==]

local CHIBI_DATA = [==[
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
]==]
local LEAF_DATA = [==[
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
e/l/ARXthAMiS3fAAAAAAElFTkSuQmCC
]==]
-- ============================================================================
-- RUM Script UI Â· báº£n tá»‘i giáº£n (gá»n nháº¹)
-- Má»™t cá»­a sá»• nhá»: thanh trĂªn + sidebar chá»¯ + danh sĂ¡ch hĂ ng cĂ i Ä‘áº·t.
-- KhĂ´ng cĂ²n hiá»‡u á»©ng neon / lÆ°á»›i / terminal khá»Ÿi Ä‘á»™ng. Trang Home giá»¯ chibi.
-- API cĂ´ng khai giá»¯ nguyĂªn cho script game:
--   UI.AddToggle({ Name=..., Tab='Farm', Default=false, Callback=function(on) end })
--   UI.AddSlider({ Name=..., Tab='Farm', Min=0, Max=100, Default=50, Callback=function(v) end })
--   UI.AddDropdown({ Name=..., Tab='Farm', Options={'A','B'}, Default='A', Callback=function(v) end })
--   UI.AddButton({ Name=..., Tab='Farm', Callback=function() end })
-- Má»—i Tab má»›i tá»± sinh má»™t nĂºt trong sidebar. PhĂ­m RightShift: áº©n / hiá»‡n.
-- ============================================================================
local UI = {}
UI.Safe = Safe
UI.IsAlive = function() return Safe.alive == true end
UI.compactMode = false
UI.FeatureControls = {}
UI.FeatureTabs = {}
UI.placeId, UI.jobId = game.PlaceId, game.JobId
-- Re-running the loader replaces the UI, but a game script that is still alive keeps its callbacks.
-- Adopt the controls of the previous UI (same server only) so the tabs do not disappear.
do
 local prev = globalEnv.RUMScript_UI
 -- A UI from an older RUM version has no placeId/jobId: adopt it only while the gameplay script is still active.
 local sameServer = type(prev) == 'table' and ((prev.placeId == game.PlaceId and prev.jobId == game.JobId)
  or (prev.placeId == nil and globalEnv.RUM_V18_ACTIVE == true))
 if type(prev) == 'table' and prev ~= UI and sameServer and type(prev.FeatureControls) == 'table' then
  for _, e in ipairs(prev.FeatureControls) do e._adopted = true; table.insert(UI.FeatureControls, e) end
  for _, t in ipairs(prev.FeatureTabs or {}) do table.insert(UI.FeatureTabs, t) end
  UI.adopted = #UI.FeatureControls
  if type(prev.Safe) == 'table' then
   prev.Safe.alive = false
  end
 end
end
-- Optional manual fallback list ({name=..., placeId=...}); normally the list comes from the Key Hub.
UI.SupportedGames = {}
-- ===== Embedded RUM Advanced Debug V2: loaded on demand by UI.getDebug() (also standalone as RUM_DEBUG_V2.lua) =====
UI.DebugModule = function()
-- RUM ADVANCED DEBUG V2 | standalone, game-independent | v2.0
-- Replaces RUM_DEBUG_DEFAULT (V1) and keeps its API: Debug.Log / Trace / GetReport / Open / Close / Toggle /
-- CopyReport / BindToUI / Destroy, the RUM_DIAGNOSTIC_BUS and the F8 key. Nothing is hooked automatically:
-- the Remote scanner is OFF until you press "Remote scan" (or call Debug.Remotes.Start()).
-- New: action timeline (ActionId), before/after state snapshots, UI + click inspector, remote scanner,
-- live watchers, conflict detector, rule-based root-cause analysis, .txt/.json export.
-- It never claims success without evidence: an action is VERIFIED only when tracked state changed
-- or your own expect() check passed. SENT / RETURNED alone is shown as UNVERIFIED.

local Players = game:GetService('Players')
local UIS = game:GetService('UserInputService')
local LogService = game:GetService('LogService')
local RunService = game:GetService('RunService')
local GuiService = game:GetService('GuiService')
local LP = Players.LocalPlayer
local env = (type(getgenv) == 'function' and getgenv()) or _G

local prev = env.RUM_DEBUG
if type(prev) == 'table' and prev.active then
    if prev.version == 2 then return prev end
    pcall(function() prev.Destroy() end) -- V1: its Destroy keeps the shared bus untouched
end

local bus = env.RUM_DIAGNOSTIC_BUS
if type(bus) ~= 'table' or bus.protocol ~= 1 then
    bus = {protocol = 1, events = {}, traces = {}, eventLimit = 500, traceLimit = 240, seq = 0}
    env.RUM_DIAGNOSTIC_BUS = bus
end

local D = {
    active = true, version = 2, gui = nil, window = nil, textbox = nil, scroll = nil,
    connections = {}, console = {}, consoleLimit = 200, bound = {}, lastReport = '', focused = false,
    tab = 'Summary', actions = {}, actionById = {}, stack = {}, actionSeq = 0,
    conflicts = {}, uiLog = {}, watchLog = {}, watchers = {}, workers = {}, providers = {},
    baseline = nil, hitches = 0,
    remote = {enabled = false, hooked = false, log = {}, rate = {}, limit = 300, total = 0, filterOrigin = 'all', ignore = {}, ignoredCount = 0},
}
env.RUM_DEBUG = D
env.RUM_DEBUG_OVERLAY_OPEN = false

-- ------------------------------------------------------------------ helpers --
local function now() return os.clock() end
local function ts() return os.date('%H:%M:%S') end
local function push(list, item, limit)
    list[#list + 1] = item
    if #list > limit then table.remove(list, 1) end
end
local function value(v)
    if v == nil then return 'nil' end
    if type(v) == 'table' then return '<table>' end
    return tostring(v)
end
local function redact(s)
    s = tostring(s or '')
    s = s:gsub('([Tt][Oo][Kk][Ee][Nn]%s*[=:]%s*)[^%s,}]+', '%1<REDACTED>')
    s = s:gsub('([Pp][Aa][Ss][Ss][Ww][Oo][Rr][Dd]%s*[=:]%s*)[^%s,}]+', '%1<REDACTED>')
    s = s:gsub('([Aa][Uu][Tt][Hh][Oo][Rr][Ii][Zz][Aa][Tt][Ii][Oo][Nn]%s*[=:]%s*)[^%s,}]+', '%1<REDACTED>')
    s = s:gsub('([Cc][Oo][Oo][Kk][Ii][Ee]%s*[=:]%s*)[^%s,}]+', '%1<REDACTED>')
    s = s:gsub('([Kk][Ee][Yy]%s*[=:]%s*)[%w_%-]+', '%1<REDACTED>')
    return s
end
local function pathOf(o)
    if typeof and typeof(o) ~= 'Instance' then return tostring(o) end
    local ok, p = pcall(function() return o:GetFullName() end)
    return ok and p or tostring(o)
end
local function isInstance(o) return typeof and typeof(o) == 'Instance' or false end
-- compact, bounded value printer for remote arguments / state values
local function ser(v, depth)
    depth = depth or 0
    local t = typeof and typeof(v) or type(v)
    if t == 'string' then
        local s = v:gsub('%c', ' ')
        if #s > 80 then s = s:sub(1, 80) .. '...' end
        return '"' .. s .. '"'
    elseif t == 'number' or t == 'boolean' or t == 'nil' then
        return tostring(v)
    elseif t == 'Instance' then
        return '<' .. v.ClassName .. ' ' .. pathOf(v) .. '>'
    elseif t == 'table' then
        if depth >= 3 then return '{...}' end
        local parts, n = {}, 0
        for k, val in pairs(v) do
            n = n + 1
            if n > 8 then parts[#parts + 1] = '...'; break end
            parts[#parts + 1] = (type(k) == 'number' and '' or (tostring(k) .. '=')) .. ser(val, depth + 1)
        end
        return '{' .. table.concat(parts, ', ') .. '}'
    end
    return tostring(v)
end
local function typesOf(args)
    local out = {}
    for i = 1, args.n do out[#out + 1] = typeof and typeof(args[i]) or type(args[i]) end
    return table.concat(out, ',')
end
local function topAction()
    local id = D.stack[#D.stack]
    return id and D.actionById[id] or nil
end
local function touch() if type(D.onBusEvent) == 'function' then D.onBusEvent() end end

-- ------------------------------------------------------------- tiny JSON out --
local ESC = {['"'] = '\\"', ['\\'] = '\\\\', ['\n'] = '\\n', ['\r'] = '\\r', ['\t'] = '\\t'}
local function jenc(v, d)
    d = d or 0
    local t = type(v)
    if t == 'nil' then return 'null' end
    if t == 'boolean' then return tostring(v) end
    if t == 'number' then
        if v ~= v or v == math.huge or v == -math.huge then return 'null' end
        return tostring(v)
    end
    if t == 'string' then
        return '"' .. (v:gsub('[%c"\\]', function(c) return ESC[c] or string.format('\\u%04x', c:byte()) end)) .. '"'
    end
    if t == 'table' then
        if d > 8 then return '"<depth>"' end
        local out = {}
        if #v > 0 then
            for i = 1, #v do out[#out + 1] = jenc(v[i], d + 1) end
            return '[' .. table.concat(out, ',') .. ']'
        end
        local keys = {}
        for k in pairs(v) do keys[#keys + 1] = tostring(k) end
        table.sort(keys)
        for _, k in ipairs(keys) do
            local val = v[k]
            if val == nil then val = v[tonumber(k)] end
            out[#out + 1] = jenc(k) .. ':' .. jenc(val, d + 1)
        end
        return '{' .. table.concat(out, ',') .. '}'
    end
    return jenc(tostring(v))
end
D._jenc = jenc

-- ---------------------------------------------------------- public logging API --
function D.Log(level, feature, detail, remote)
    if not D.active or D.paused then return end
    local a = topAction()
    local item = {t = ts(), level = tostring(level or 'INFO'), feature = tostring(feature or 'CUSTOM'),
        remote = tostring(remote or '-'), detail = tostring(detail or ''), action = a and a.id or nil}
    push(bus.events, item, bus.eventLimit or 500)
    bus.seq = (bus.seq or 0) + 1
    if a then
        push(a.logs, item, 60)
        if item.level == 'ERROR' then a.errors[#a.errors + 1] = item.detail end
    end
    if type(bus.onUpdate) == 'function' then pcall(bus.onUpdate, 'event', item) end
end
function D.Trace(info)
    if not D.active or D.paused or type(info) ~= 'table' then return end
    push(bus.traces, info, bus.traceLimit or 240)
    bus.seq = (bus.seq or 0) + 1
    if type(bus.onUpdate) == 'function' then pcall(bus.onUpdate, 'trace', info) end
end

-- ------------------------------------------------------------- state snapshots --
-- Register your own game data: Debug.AddProvider('Pets', function() return {count = 12, equipped = 'Dog'} end)
function D.AddProvider(name, fn) D.providers[tostring(name)] = fn end
function D.Snapshot(label)
    local s = {label = label, time = now(), clock = ts(), values = {}}
    local v = s.values
    pcall(function()
        if not LP then return end
        for k, a in pairs(LP:GetAttributes()) do v['player.attr.' .. k] = ser(a) end
        local ls = LP:FindFirstChild('leaderstats')
        if ls then
            for _, c in ipairs(ls:GetChildren()) do
                if c:IsA('ValueBase') then v['leaderstats.' .. c.Name] = ser(c.Value) end
            end
        end
        local pgui = LP:FindFirstChildOfClass('PlayerGui')
        local n = 0
        for _, d in ipairs(LP:GetDescendants()) do -- Data / Stats folders built from ValueObjects
            n = n + 1
            if n > 500 then break end
            if d:IsA('ValueBase') and not (ls and d:IsDescendantOf(ls)) and not (pgui and d:IsDescendantOf(pgui)) then
                local parts, p = {}, d
                while p and p ~= LP do table.insert(parts, 1, p.Name); p = p.Parent end
                v['value.' .. table.concat(parts, '.')] = ser(d.Value)
            end
        end
        local bp = LP:FindFirstChildOfClass('Backpack')
        if bp then
            local names = {}
            for _, tool in ipairs(bp:GetChildren()) do names[#names + 1] = tool.Name end
            table.sort(names)
            v['backpack.count'] = tostring(#names)
            v['backpack.items'] = table.concat(names, ',')
        end
        local ch = LP.Character
        if ch then
            local hum = ch:FindFirstChildOfClass('Humanoid')
            if hum then
                v['character.health'] = tostring(math.floor(hum.Health))
                v['character.state'] = tostring(hum:GetState())
            end
            local tool = ch:FindFirstChildOfClass('Tool')
            v['character.tool'] = tool and tool.Name or 'none'
            local hrp = ch:FindFirstChild('HumanoidRootPart')
            if hrp then
                local p = hrp.Position
                s.position = p
                v['character.position'] = string.format('%d,%d,%d', p.X, p.Y, p.Z)
            end
        end
        local pg = LP:FindFirstChildOfClass('PlayerGui')
        if pg then
            local open = {}
            for _, g in ipairs(pg:GetChildren()) do
                if g:IsA('ScreenGui') and g.Enabled then open[#open + 1] = g.Name end
            end
            table.sort(open)
            v['gui.open'] = table.concat(open, ',')
        end
    end)
    for name, fn in pairs(D.providers) do
        local ok, data = pcall(fn)
        if ok and type(data) == 'table' then
            for k, val in pairs(data) do v['custom.' .. name .. '.' .. tostring(k)] = ser(val) end
        elseif not ok then
            v['custom.' .. name .. '.ERROR'] = tostring(data):sub(1, 80)
        end
    end
    return s
end
local NOISE = {['character.position'] = true, ['character.health'] = true, ['character.state'] = true}
-- returns list of {key, from, to, noise}
function D.Diff(a, b)
    local out = {}
    if not a or not b then return out end
    local keys = {}
    for k in pairs(a.values) do keys[k] = true end
    for k in pairs(b.values) do keys[k] = true end
    local sorted = {}
    for k in pairs(keys) do sorted[#sorted + 1] = k end
    table.sort(sorted)
    for _, k in ipairs(sorted) do
        local x, y = a.values[k], b.values[k]
        if x ~= y then
            local noise = NOISE[k] == true
            if k == 'character.position' and a.position and b.position then
                noise = (a.position - b.position).Magnitude < 3
            end
            out[#out + 1] = {key = k, from = x, to = y, noise = noise}
        end
    end
    return out
end
local function meaningful(diff)
    local n = 0
    for _, d in ipairs(diff) do if not d.noise then n = n + 1 end end
    return n
end
local function diffLines(diff, indent)
    local lines = {}
    for _, d in ipairs(diff) do
        lines[#lines + 1] = (indent or '') .. (d.noise and '~ ' or '* ') .. d.key .. ': ' .. value(d.from) .. ' -> ' .. value(d.to)
    end
    return lines
end

-- ---------------------------------------------------------------- UI inspector --
function D.FindGui(query)
    if isInstance(query) then return query end
    local pg = LP and LP:FindFirstChildOfClass('PlayerGui')
    if not pg then return nil end
    local q = tostring(query):lower()
    local best
    for _, o in ipairs(pg:GetDescendants()) do
        if o:IsA('GuiObject') then
            local hit = o.Name:lower() == q or pathOf(o):lower():sub(-#q) == q
            if not hit and (o:IsA('TextButton') or o:IsA('TextLabel')) then hit = (o.Text or ''):lower() == q end
            if hit then
                if o.Visible then return o end
                best = best or o
            end
        end
    end
    return best
end
function D.InspectGui(target)
    local obj = D.FindGui(target)
    if not obj then return {found = false, query = tostring(target)} end
    local info = {found = true, path = pathOf(obj), class = obj.ClassName}
    pcall(function() info.text = obj.Text end)
    pcall(function() info.active = obj.Active end)
    pcall(function() info.interactable = obj.Interactable end)
    pcall(function() info.zindex = obj.ZIndex end)
    local p = obj
    while p and p ~= game do
        if p:IsA('GuiObject') and not p.Visible then info.hiddenBy = pathOf(p); break end
        if p:IsA('ScreenGui') and not p.Enabled then info.hiddenBy = pathOf(p) .. ' (Enabled=false)'; break end
        p = p.Parent
    end
    info.visible = info.hiddenBy == nil
    pcall(function()
        local pos, size = obj.AbsolutePosition, obj.AbsoluteSize
        info.abs = string.format('%d,%d %dx%d', pos.X, pos.Y, size.X, size.Y)
        local cx, cy = pos.X + size.X / 2, pos.Y + size.Y / 2
        local cam = workspace.CurrentCamera
        local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
        local gui = obj:FindFirstAncestorOfClass('ScreenGui')
        local inset = GuiService:GetGuiInset()
        if gui and not gui.IgnoreGuiInset then cy = cy + inset.Y end
        info.onScreen = cx >= 0 and cy >= 0 and cx <= vp.X and cy <= vp.Y
        info.center = string.format('%d,%d', cx, cy)
        local pg = LP:FindFirstChildOfClass('PlayerGui')
        local over = {}
        for _, g in ipairs(pg:GetGuiObjectsAtPosition(cx, cy)) do
            if g == obj or g:IsDescendantOf(obj) then break end -- the list is front to back
            if g.Active or g:IsA('GuiButton') then over[#over + 1] = pathOf(g) end
            if #over >= 5 then break end
        end
        info.obstructions = over
    end)
    if type(getconnections) == 'function' then
        local c = {}
        for _, sig in ipairs({'Activated', 'MouseButton1Click', 'MouseButton1Down', 'MouseButton1Up'}) do
            pcall(function() c[#c + 1] = sig .. '=' .. #getconnections(obj[sig]) end)
        end
        info.connections = table.concat(c, ' ')
        info.handlerCount = 0
        for n in info.connections:gmatch('=(%d+)') do info.handlerCount = info.handlerCount + tonumber(n) end
    end
    push(D.uiLog, {t = ts(), info = info}, 60)
    return info
end
function D.ScanButtons(filter)
    local pg = LP and LP:FindFirstChildOfClass('PlayerGui')
    local out = {}
    if not pg then return out end
    local f = filter and tostring(filter):lower() or nil
    for _, o in ipairs(pg:GetDescendants()) do
        if o:IsA('GuiButton') then
            local label = ''
            pcall(function() label = o.Text or '' end)
            if label == '' then
                for _, c in ipairs(o:GetDescendants()) do
                    if c:IsA('TextLabel') and c.Text ~= '' then label = c.Text; break end
                end
            end
            if not f or o.Name:lower():find(f, 1, true) or label:lower():find(f, 1, true) then
                local vis, p = true, o
                while p and p ~= game do
                    if (p:IsA('GuiObject') and not p.Visible) or (p:IsA('ScreenGui') and not p.Enabled) then vis = false; break end
                    p = p.Parent
                end
                out[#out + 1] = {path = pathOf(o), text = label, visible = vis}
            end
        end
    end
    return out
end

-- -------------------------------------------------------------- remote scanner --
-- Opt-in. Uses hookmetamethod on __namecall. Anti-cheats MAY detect hooks: leave it off when not debugging remotes.
D.Remotes = {}
function D.Remotes.Start()
    local R = D.remote
    if R.hooked then R.enabled = true; return true end
    if type(hookmetamethod) ~= 'function' or type(getnamecallmethod) ~= 'function' then
        return false, 'hookmetamethod / getnamecallmethod are not available in this executor'
    end
    local old
    local function handler(self, ...)
        local method = getnamecallmethod()
        local entry
        if R.enabled and D.active and (method == 'FireServer' or method == 'InvokeServer') then
            local args = table.pack(...)
            pcall(function()
                local cls = self.ClassName -- property read: does not disturb the namecall method
                if cls ~= 'RemoteEvent' and cls ~= 'RemoteFunction' and cls ~= 'UnreliableRemoteEvent' then return end
                if R.ignore and R.ignore[self.Name] then
                    R.ignoredCount = (R.ignoredCount or 0) + 1
                    return
                end
                local a = topAction()
                entry = {t = ts(), clock = now(), remote = pathOf(self), name = self.Name, method = method,
                    origin = (type(checkcaller) == 'function' and checkcaller()) and 'executor' or 'game', args = redact(ser(args)),
                    types = typesOf(args), action = a and a.id or nil}
                pcall(function()
                    local src = debug.info(3, 's')
                    if src then entry.source = tostring(src):sub(-60) end
                end)
                R.total = R.total + 1
                push(R.log, entry, R.limit)
                if a then push(a.remotes, entry, 40) end
                local rk = entry.name
                local r = R.rate[rk]
                if not r or entry.clock - r.start > 1 then r = {start = entry.clock, n = 0, peak = r and r.peak or 0}; R.rate[rk] = r end
                r.n = r.n + 1
                if r.n > r.peak then r.peak = r.n end
                if r.n == 25 then D.AddConflict('Remote spam', rk .. ' fired 25+ times within 1s') end
            end)
            if type(setnamecallmethod) == 'function' then pcall(setnamecallmethod, method) end -- restore after our own calls
        end
        if entry and method == 'InvokeServer' then
            local t0 = now()
            local res = table.pack(old(self, ...))
            pcall(function()
                entry.ms = math.floor((now() - t0) * 1000)
                entry.response = redact(ser(res))
            end)
            return table.unpack(res, 1, res.n)
        end
        return old(self, ...)
    end
    local wrapped = (type(newcclosure) == 'function') and newcclosure(handler) or handler
    local ok, err = pcall(function() old = hookmetamethod(game, '__namecall', wrapped) end)
    if not ok or not old then return false, 'hook failed: ' .. tostring(err) end
    R.hooked = true
    R.enabled = true
    return true
end
function D.Remotes.Stop() D.remote.enabled = false; return true end
function D.Remotes.Clear()
    D.remote.log, D.remote.rate, D.remote.total, D.remote.ignoredCount = {}, {}, 0, 0
    touch()
    return true
end
function D.Remotes.SetFilter(origin)
    if origin == 'game' or origin == 'executor' then D.remote.filterOrigin = origin
    else D.remote.filterOrigin = 'all' end
    touch()
    return D.remote.filterOrigin
end
function D.Remotes.Ignore(name, state)
    if type(name) ~= 'string' or name == '' then return false end
    D.remote.ignore[name] = (state == false) and nil or true
    return true
end
function D.Remotes.ClearIgnore()
    table.clear(D.remote.ignore)
    D.remote.ignoredCount = 0
    return true
end

-- ----------------------------------------------------------- watchers / workers --
function D.Watch(inst, label)
    if not isInstance(inst) then return false end
    label = label or pathOf(inst)
    local function rec(what, detail)
        if D.paused then return end
        local a = topAction()
        push(D.watchLog, {t = ts(), label = label, what = what, detail = tostring(detail), action = a and a.id or nil}, 300)
        touch()
    end
    local c = D.connections
    pcall(function() c[#c + 1] = inst.AttributeChanged:Connect(function(n) rec('attribute ' .. n, ser(inst:GetAttribute(n))) end) end)
    pcall(function() c[#c + 1] = inst.ChildAdded:Connect(function(ch) rec('child +', ch.Name) end) end)
    pcall(function() c[#c + 1] = inst.ChildRemoved:Connect(function(ch) rec('child -', ch.Name) end) end)
    if inst:IsA('ValueBase') then c[#c + 1] = inst.Changed:Connect(function(v) rec('value', ser(v)) end) end
    if inst:IsA('Humanoid') then c[#c + 1] = inst.StateChanged:Connect(function(_, n) rec('state', tostring(n)) end) end
    if inst:IsA('GuiObject') then c[#c + 1] = inst:GetPropertyChangedSignal('Visible'):Connect(function() rec('Visible', inst.Visible) end) end
    D.watchers[#D.watchers + 1] = label
    return true
end
function D.StartWatchers()
    if D.watchStarted or not LP then return end
    D.watchStarted = true
    D.Watch(LP, 'Player')
    pcall(function()
        local ls = LP:FindFirstChild('leaderstats')
        if ls then
            D.Watch(ls, 'leaderstats')
            for _, v in ipairs(ls:GetChildren()) do D.Watch(v, 'leaderstats.' .. v.Name) end
        end
        local pg = LP:FindFirstChildOfClass('PlayerGui')
        if pg then D.Watch(pg, 'PlayerGui') end
        if LP.Character then
            local hum = LP.Character:FindFirstChildOfClass('Humanoid')
            if hum then D.Watch(hum, 'Humanoid') end
        end
    end)
end
-- Register a worker loop: Debug.RegisterWorker('AutoFarm', function() return toggleOn end, function() return threadAlive end)
function D.RegisterWorker(name, enabled, running)
    D.workers[tostring(name)] = {enabled = enabled, running = running}
end
function D.AddConflict(kind, detail)
    local a = topAction()
    push(D.conflicts, {t = ts(), kind = kind, detail = detail, action = a and a.id or nil}, 100)
end
function D.CheckConflicts()
    local found = {}
    for name, w in pairs(D.workers) do
        local ok1, en = pcall(w.enabled)
        local ok2, run = pcall(w.running or function() return false end)
        if ok1 and ok2 and not en and run then found[#found + 1] = 'Worker "' .. name .. '" still running after its toggle was turned off' end
    end
    if #D.stack > 3 then found[#found + 1] = #D.stack .. ' actions are active at the same time' end
    for _, f in ipairs(found) do D.AddConflict('Worker', f) end
    return found
end

-- ------------------------------------------------------- action timeline + RCA --
local function cause(list, text, evidence) list[#list + 1] = {text = text, evidence = evidence} end
function D.Diagnose(a)
    local c = {}
    local ti = a.targetInfo
    if ti then
        if not ti.found then
            cause(c, 'Target control was not found in PlayerGui', 'query "' .. value(ti.query) .. '"')
        else
            if not ti.visible then cause(c, 'Target control is hidden', 'hidden by ' .. value(ti.hiddenBy)) end
            if ti.onScreen == false then cause(c, 'Target center is outside the screen', 'center=' .. value(ti.center)) end
            if ti.obstructions and #ti.obstructions > 0 then
                cause(c, 'Another interactive control is on top of the target', table.concat(ti.obstructions, ' | '))
            end
            if ti.handlerCount == 0 then
                cause(c, 'No click handler found on the target (the game may read raw input or use a parent handler)', ti.connections)
            end
            if ti.interactable == false then cause(c, 'Target has Interactable=false', ti.path) end
        end
    end
    if a.failedStep then cause(c, 'Stopped at step: ' .. a.failedStep, 'step marked failed') end
    for _, e in ipairs(a.errors) do cause(c, 'Error raised during the action', tostring(e):match('^[^\n]*'):sub(1, 160)) end
    if a.runError then cause(c, 'Lua error in the action function', tostring(a.runError):match('^[^\n]*'):sub(1, 200)) end
    if D.remote.hooked and D.remote.enabled then
        if #a.remotes == 0 and a.opts.expectRemote then
            cause(c, 'No remote was fired during the action', 'scanner ON, 0 calls in the window')
        elseif #a.remotes > 0 and a.diffCount == 0 then
            cause(c, 'Remote fired but no tracked state changed', #a.remotes .. ' call(s); add a provider for the data this action should change')
        end
    elseif a.opts.expectRemote then
        cause(c, 'Remote activity unknown', 'Remote scanner is OFF')
    end
    for _, cf in ipairs(D.conflicts) do
        if cf.action == a.id then cause(c, 'Conflict: ' .. cf.kind, cf.detail) end
    end
    if #c == 0 and a.status == 'UNVERIFIED' then
        cause(c, 'Insufficient data to name a cause', 'enable the Remote scanner, pass opts.target / opts.expect, or register a state provider')
    end
    return c
end
function D.Begin(name, opts)
    if D.paused then return nil end
    opts = opts or {}
    D.actionSeq = D.actionSeq + 1
    local a = {id = string.format('#%04d', D.actionSeq), name = tostring(name), t0 = now(), clock = ts(), opts = opts,
        steps = {}, remotes = {}, logs = {}, errors = {}, status = 'RUNNING', controls = opts.controls, causes = {}, diffCount = 0}
    a.before = D.Snapshot('before ' .. a.id)
    if opts.target then a.targetInfo = D.InspectGui(opts.target) end
    if a.controls then
        for _, oid in ipairs(D.stack) do
            local oa = D.actionById[oid]
            if oa and oa.controls == a.controls then
                D.AddConflict('Shared control', a.id .. ' (' .. a.name .. ') and ' .. oa.id .. ' (' .. oa.name .. ') both drive "' .. tostring(a.controls) .. '"')
            end
        end
    end
    D.stack[#D.stack + 1] = a.id
    D.actionById[a.id] = a
    push(D.actions, a, 150)
    if #D.actions >= 150 then
        local keep = {}
        for _, x in ipairs(D.actions) do keep[x.id] = true end
        for id in pairs(D.actionById) do if not keep[id] then D.actionById[id] = nil end end
    end
    touch()
    return a.id
end
function D.Step(id, text, ok)
    local a = D.actionById[id]
    if not a then return end
    a.steps[#a.steps + 1] = {t = now() - a.t0, text = tostring(text), ok = ok}
    if ok == false and not a.failedStep then a.failedStep = tostring(text) end
end
function D.End(id, result, info)
    local a = D.actionById[id]
    if not a or a.t1 then return a end
    a.t1 = now()
    a.ms = math.floor((a.t1 - a.t0) * 1000)
    for i = #D.stack, 1, -1 do if D.stack[i] == id then table.remove(D.stack, i) break end end
    a.after = D.Snapshot('after ' .. id)
    a.diff = D.Diff(a.before, a.after)
    a.diffCount = meaningful(a.diff)
    -- remotes recorded in the time window without an owning action
    for _, e in ipairs(D.remote.log) do
        if not e.action and e.clock >= a.t0 and e.clock <= a.t1 + .3 then a.remotes[#a.remotes + 1] = e end
    end
    if info and info.error then a.runError = info.error end
    -- console errors in the window
    for _, e in ipairs(D.console) do
        if e.level == 'ERROR' and e.clock and e.clock >= a.t0 and e.clock <= a.t1 + .3 then a.errors[#a.errors + 1] = e.message:sub(1, 160) end
    end
    local verdict, why = 'UNVERIFIED', 'no tracked state changed and no expect() check'
    if a.runError or result == false then
        verdict, why = 'FAILED', a.runError and 'Lua error' or 'action reported failure'
    elseif type(a.opts.expect) == 'function' then
        local ok, res = pcall(a.opts.expect)
        if ok and res then verdict, why = 'VERIFIED', 'expect() returned true'
        else verdict, why = 'UNVERIFIED', ok and 'expect() returned false' or ('expect() errored: ' .. tostring(res)) end
    elseif a.diffCount > 0 then
        verdict, why = 'VERIFIED', a.diffCount .. ' tracked value(s) changed'
    end
    a.status, a.why = verdict, why
    a.causes = D.Diagnose(a)
    if verdict ~= 'VERIFIED' and not (a.opts.quiet and verdict ~= 'FAILED') then
        D.Log(verdict == 'FAILED' and 'ERROR' or 'WARN', a.name, a.id .. ' ' .. verdict .. ': ' .. why, '-')
    end
    touch()
    return a
end
-- Run fn inside an action: Debug.Run('Train x2', {target='BonusButton'}, function(id) ... end)
function D.Run(name, opts, fn, ...)
    if D.paused then local okp, resp = pcall(fn, nil, ...); return okp, resp end
    local id = D.Begin(name, opts)
    local args = table.pack(...)
    local ok, res = xpcall(function() return fn(id, table.unpack(args, 1, args.n)) end,
        function(e) return tostring(e) .. '\n' .. debug.traceback('', 2) end)
    local result = true
    if ok and res ~= nil then result = res end -- nil return = neutral, only an explicit false means failure
    D.End(id, ok and result or false, (not ok) and {error = res} or nil)
    return ok, res
end

-- ------------------------------------------------------------------ report text --
local function section(lines, heading) lines[#lines + 1] = ''; lines[#lines + 1] = '--- ' .. heading .. ' ---' end
local function counts()
    local c = {VERIFIED = 0, UNVERIFIED = 0, FAILED = 0, RUNNING = 0}
    for _, a in ipairs(D.actions) do c[a.status] = (c[a.status] or 0) + 1 end
    return c
end
local function actionText(a)
    local L = {}
    L[#L + 1] = string.format('ACTION %s  %s   [%s]  %s ms', a.id, a.name, a.status, tostring(a.ms or '?'))
    if a.why then L[#L + 1] = '  Verdict basis: ' .. a.why end
    local ti = a.targetInfo
    if ti then
        if ti.found then
            L[#L + 1] = '  Target: ' .. ti.path .. (ti.text and ti.text ~= '' and ('  "' .. ti.text .. '"') or '')
            L[#L + 1] = string.format('  GUI visible=%s | active=%s | interactable=%s | zindex=%s | abs=%s | onScreen=%s',
                value(ti.visible), value(ti.active), value(ti.interactable), value(ti.zindex), value(ti.abs), value(ti.onScreen))
            L[#L + 1] = '  Hit test: ' .. ((ti.obstructions and #ti.obstructions > 0) and ('covered by ' .. table.concat(ti.obstructions, ' | ')) or 'no overlapping control detected')
            if ti.connections then L[#L + 1] = '  Handlers: ' .. ti.connections end
        else
            L[#L + 1] = '  Target NOT FOUND: ' .. value(ti.query)
        end
    end
    for i, s in ipairs(a.steps) do
        L[#L + 1] = string.format('  step %d  +%.2fs  %s%s', i, s.t, s.ok == false and '[FAIL] ' or '', s.text)
    end
    if #a.remotes > 0 then
        for _, e in ipairs(a.remotes) do
            L[#L + 1] = string.format('  remote  %s %s | %s | args=%s | response=%s | %s ms', e.method, e.name, e.origin, e.args, e.response or '(none)', value(e.ms))
        end
    elseif D.remote.hooked and D.remote.enabled then
        L[#L + 1] = '  remote  none observed (scanner ON)'
    else
        L[#L + 1] = '  remote  unknown (scanner OFF)'
    end
    if a.diff then
        if #a.diff == 0 then L[#L + 1] = '  state   no tracked value changed'
        else for _, l in ipairs(diffLines(a.diff, '  state   ')) do L[#L + 1] = l end end
    end
    for _, e in ipairs(a.errors) do L[#L + 1] = '  error   ' .. redact(e) end
    for _, c in ipairs(a.causes) do L[#L + 1] = '  POSSIBLE CAUSE: ' .. c.text .. '   [evidence: ' .. value(c.evidence) .. ']' end
    return table.concat(L, '\n')
end
function D.ActionsText()
    if #D.actions == 0 then
        return 'No actions yet.\n\nWrap a step so it gets an ActionId:\n  local D = getgenv().RUM_DEBUG\n  D.Run("Train x2", {target = "BonusButton", expect = function() return bonusActive() end}, function(id)\n      D.Step(id, "click sent")\n  end)\n\nOr: local id = D.Begin(name, opts) ... D.Step(id, text, ok) ... D.End(id, result)'
    end
    local out = {}
    for i = #D.actions, 1, -1 do out[#out + 1] = actionText(D.actions[i]); out[#out + 1] = '' end
    return table.concat(out, '\n')
end
function D.RemotesText()
    local R = D.remote
    local filt = R.filterOrigin or 'all'
    local ignText = (R.ignoredCount and R.ignoredCount > 0) and ('   | ignored: ' .. R.ignoredCount) or ''
    local out = {'Remote scanner: ' .. (R.hooked and (R.enabled and 'ON' or 'PAUSED') or 'OFF') .. '   | recorded: ' .. R.total .. '   | filter: ' .. filt .. ignText}
    if not R.hooked then out[#out + 1] = 'Press "Remote scan" to start. Uses hookmetamethod; origin=executor means your script fired it, origin=game means the game did (manual play).' end
    local peaks = {}
    for n, r in pairs(R.rate) do peaks[#peaks + 1] = n .. ' peak ' .. r.peak .. '/s' end
    table.sort(peaks)
    if #peaks > 0 then out[#out + 1] = 'Rates: ' .. table.concat(peaks, ' | ') end
    out[#out + 1] = ''
    local shown = 0
    for i = #R.log, 1, -1 do
        local e = R.log[i]
        if filt == 'all' or e.origin == filt then
            shown = shown + 1
            out[#out + 1] = string.format('[%s] %s %s  origin=%s  action=%s  %s ms', e.t, e.method, e.remote, e.origin, value(e.action), value(e.ms))
            out[#out + 1] = '    args(' .. e.types .. ') = ' .. e.args
            if e.response then out[#out + 1] = '    response = ' .. e.response end
            if e.source then out[#out + 1] = '    caller = ' .. e.source end
        end
    end
    if shown == 0 and R.total > 0 then out[#out + 1] = '(No remotes match filter: ' .. filt .. ')' end
    return table.concat(out, '\n')
end
function D.UiText()
    local out = {'Use: Debug.InspectGui("ButtonName") or press "Scan UI" to list buttons.', ''}
    for i = #D.uiLog, 1, -1 do
        local u = D.uiLog[i]
        local x = u.info
        if x.found then
            out[#out + 1] = string.format('[%s] %s  visible=%s active=%s z=%s abs=%s onScreen=%s', u.t, x.path, value(x.visible), value(x.active), value(x.zindex), value(x.abs), value(x.onScreen))
            if x.hiddenBy then out[#out + 1] = '    hidden by ' .. x.hiddenBy end
            if x.obstructions and #x.obstructions > 0 then out[#out + 1] = '    covered by ' .. table.concat(x.obstructions, ' | ') end
            if x.connections then out[#out + 1] = '    handlers ' .. x.connections end
        else
            out[#out + 1] = '[' .. u.t .. '] NOT FOUND: ' .. value(x.query)
        end
    end
    if D.lastButtons then
        out[#out + 1] = ''
        out[#out + 1] = 'LAST BUTTON SCAN (' .. #D.lastButtons .. ')'
        for i, b in ipairs(D.lastButtons) do
            if i > 120 then out[#out + 1] = '...'; break end
            out[#out + 1] = (b.visible and '[visible] ' or '[hidden]  ') .. b.path .. (b.text ~= '' and ('  "' .. b.text .. '"') or '')
        end
    end
    return table.concat(out, '\n')
end
function D.StateText()
    local now_ = D.Snapshot('now')
    local out = {'Tracked values: ' .. (function() local n = 0 for _ in pairs(now_.values) do n = n + 1 end return n end)() .. '   (press "Snapshot" to set a baseline, then act, then Refresh)'}
    if D.baseline then
        out[#out + 1] = 'Changes since baseline (' .. D.baseline.clock .. '):  (* real, ~ noise)'
        local d = D.Diff(D.baseline, now_)
        if #d == 0 then out[#out + 1] = '  none' else for _, l in ipairs(diffLines(d, '  ')) do out[#out + 1] = l end end
    end
    out[#out + 1] = ''
    out[#out + 1] = 'WATCH LOG (' .. #D.watchLog .. ')' .. (D.watchStarted and '' or '  - watchers not started: Debug.StartWatchers()')
    for i = #D.watchLog, math.max(1, #D.watchLog - 80), -1 do
        local w = D.watchLog[i]
        out[#out + 1] = string.format('[%s] %s  %s  %s  action=%s', w.t, w.label, w.what, w.detail, value(w.action))
    end
    out[#out + 1] = ''
    out[#out + 1] = 'CURRENT VALUES'
    local keys = {}
    for k in pairs(now_.values) do keys[#keys + 1] = k end
    table.sort(keys)
    for _, k in ipairs(keys) do out[#out + 1] = '  ' .. k .. ' = ' .. now_.values[k] end
    return table.concat(out, '\n')
end
function D.ConflictsText()
    D.CheckConflicts()
    local out = {'Active actions: ' .. #D.stack .. '   | frame hitches (>250ms): ' .. D.hitches, ''}
    if #D.conflicts == 0 then out[#out + 1] = 'No conflicts detected.' end
    for i = #D.conflicts, 1, -1 do
        local c = D.conflicts[i]
        out[#out + 1] = string.format('[%s] %s: %s  (action %s)', c.t, c.kind, c.detail, value(c.action))
    end
    local n = 0
    for name in pairs(D.workers) do n = n + 1; out[#out + 1] = 'registered worker: ' .. name end
    if n == 0 then out[#out + 1] = '\nTip: Debug.RegisterWorker("AutoFarm", function() return toggleOn end, function() return thread ~= nil end) to detect loops that survive a toggle-off.' end
    return table.concat(out, '\n')
end
function D.ConsoleText()
    local out = {}
    for i = #D.console, 1, -1 do
        local e = D.console[i]
        out[#out + 1] = string.format('[%s] [%s] %s', e.t, e.level, redact(e.message))
    end
    return #out > 0 and table.concat(out, '\n') or 'No console warnings or errors captured.'
end
function D.SummaryText()
    local c = counts()
    local L = {
        'RUM ADVANCED DEBUG V2   |   ' .. os.date('%Y-%m-%d %H:%M:%S') .. '   |   PlaceId ' .. tostring(game.PlaceId),
        'WARNING: SENT or RETURNED is not proof the game applied the action. Only VERIFIED has evidence.',
        '',
        string.format('Actions: %d   VERIFIED %d | UNVERIFIED %d | FAILED %d | running %d', #D.actions, c.VERIFIED, c.UNVERIFIED, c.FAILED, c.RUNNING),
        'Remote scanner: ' .. (D.remote.hooked and (D.remote.enabled and 'ON' or 'PAUSED') or 'OFF') .. ' (' .. D.remote.total .. ' calls)',
        'Console errors/warnings: ' .. #D.console .. '   | conflicts: ' .. #D.conflicts .. '   | watchers: ' .. #D.watchers,
    }
    local groups, order = {}, {}
    for _, a in ipairs(D.actions) do
        if a.status ~= 'VERIFIED' and a.status ~= 'RUNNING' then
            for _, cs in ipairs(a.causes) do
                local g = groups[cs.text]
                if not g then g = {n = 0, ids = {}, ev = cs.evidence}; groups[cs.text] = g; order[#order + 1] = cs.text end
                g.n = g.n + 1
                if #g.ids < 4 then g.ids[#g.ids + 1] = a.id end
            end
        end
    end
    table.sort(order, function(x, y) return groups[x].n > groups[y].n end)
    section(L, 'ROOT CAUSE ANALYSIS (hypotheses with evidence, not conclusions)')
    if #order == 0 then L[#L + 1] = (#D.actions == 0) and 'No actions recorded yet.' or 'No unverified or failed actions.' end
    for _, text in ipairs(order) do
        local g = groups[text]
        L[#L + 1] = string.format('x%d  %s   [%s]   e.g. %s', g.n, text, value(g.ev), table.concat(g.ids, ' '))
    end
    section(L, 'RECENT ACTIONS')
    for i = #D.actions, math.max(1, #D.actions - 8), -1 do
        local a = D.actions[i]
        L[#L + 1] = string.format('%s  %-10s  %s  (%s ms)', a.id, a.status, a.name, value(a.ms))
    end
    return table.concat(L, '\n')
end
local function currentController()
    local c = env.RUM_FARM_REWARDS_EVENT
    return type(c) == 'table' and c.alive and c or nil
end
function D.GetReport()
    local L = {D.SummaryText()}
    local c = currentController()
    section(L, 'ACTIVE GAME CONTROLLER')
    if c then
        L[#L + 1] = 'Controller active=true | supportedPlace=' .. value(c.supportedPlace)
        for _, f in ipairs(c.features or {}) do
            local st = (c.stats or {})[f.id] or {}
            L[#L + 1] = string.format('%s | %s | %s | calls=%d | accepted=%d | denied=%d | errors=%d | %s', value(f.tab), value(f.name),
                c.enabled and c.enabled[f.id] and 'ON' or 'OFF', tonumber(st.calls) or 0, tonumber(st.accepted) or 0,
                tonumber(st.denied) or 0, tonumber(st.errors) or 0, value(st.last))
        end
    else
        L[#L + 1] = 'None attached.'
    end
    section(L, 'ACTION TIMELINE')
    for i = #D.actions, 1, -1 do L[#L + 1] = actionText(D.actions[i]); L[#L + 1] = '' end
    section(L, 'REMOTES'); L[#L + 1] = D.RemotesText()
    section(L, 'UI INSPECTOR'); L[#L + 1] = D.UiText()
    section(L, 'STATE'); L[#L + 1] = D.StateText()
    section(L, 'CONFLICTS'); L[#L + 1] = D.ConflictsText()
    section(L, 'DIAGNOSTIC BUS: ISSUES (WARN/ERROR grouped)')
    local grouped, keys = {}, {}
    for _, e in ipairs(bus.events or {}) do
        if e.level == 'WARN' or e.level == 'ERROR' then
            local reason = redact(e.detail):gsub('0x[%da-fA-F]+', '<address>')
            local key = value(e.feature) .. ' | ' .. value(e.remote) .. ' | ' .. reason
            if not grouped[key] then grouped[key] = {count = 0, first = e.t, last = e.t, level = e.level}; keys[#keys + 1] = key end
            grouped[key].count = grouped[key].count + 1
            grouped[key].last = e.t
        end
    end
    table.sort(keys, function(a, b) return grouped[a].count > grouped[b].count end)
    for i, key in ipairs(keys) do
        if i > 80 then L[#L + 1] = '... truncated'; break end
        local e = grouped[key]
        L[#L + 1] = string.format('[%s] x%d | %s (first=%s last=%s)', e.level, e.count, key, e.first, e.last)
    end
    section(L, 'DIAGNOSTIC BUS: TIMELINE')
    for _, e in ipairs(bus.events or {}) do
        L[#L + 1] = string.format('[%s] [%s] [%s] [%s]%s %s', value(e.t), value(e.level), value(e.feature), value(e.remote), e.action and (' {' .. e.action .. '}') or '', redact(e.detail))
    end
    for _, t in ipairs(bus.traces or {}) do
        L[#L + 1] = string.format('[trace][%s] %s %s | %s | %s ms | args=%s | response=%s', value(t.feature), value(t.method), value(t.remote), value(t.outcome), value(t.ms), redact(t.args), redact(t.response))
    end
    section(L, 'ROBLOX CONSOLE WARNINGS AND ERRORS'); L[#L + 1] = D.ConsoleText()
    section(L, 'END OF REPORT')
    L[#L + 1] = 'Remote hooks only run while the scanner is ON. No server action was replayed by this module.'
    return table.concat(L, '\n')
end

-- ----------------------------------------------------------------------- export --
function D.ExportTable()
    local acts = {}
    for _, a in ipairs(D.actions) do
        local rem = {}
        for _, e in ipairs(a.remotes) do rem[#rem + 1] = {t = e.t, remote = e.remote, method = e.method, origin = e.origin, args = e.args, response = e.response, ms = e.ms} end
        local diff = {}
        for _, d in ipairs(a.diff or {}) do diff[#diff + 1] = {key = d.key, from = d.from, to = d.to, noise = d.noise} end
        local causes = {}
        for _, c in ipairs(a.causes) do causes[#causes + 1] = {text = c.text, evidence = c.evidence} end
        local steps = {}
        for _, s in ipairs(a.steps) do steps[#steps + 1] = {t = s.t, text = s.text, ok = s.ok} end
        acts[#acts + 1] = {id = a.id, name = a.name, status = a.status, why = a.why, ms = a.ms, time = a.clock, target = a.targetInfo,
            steps = steps, remotes = rem, stateDiff = diff, errors = a.errors, causes = causes}
    end
    local evs = {}
    for i = math.max(1, #bus.events - 200), #bus.events do
        local e = bus.events[i]
        if e then evs[#evs + 1] = {t = e.t, level = e.level, feature = e.feature, remote = e.remote, detail = redact(e.detail), action = e.action} end
    end
    local con = {}
    for _, e in ipairs(D.console) do con[#con + 1] = {t = e.t, level = e.level, message = redact(e.message)} end
    local remotes = {}
    for _, e in ipairs(D.remote.log) do remotes[#remotes + 1] = {t = e.t, remote = e.remote, method = e.method, origin = e.origin, types = e.types, args = e.args, response = e.response, ms = e.ms, action = e.action} end
    return {version = 2, time = os.date('%Y-%m-%d %H:%M:%S'), placeId = game.PlaceId, counts = counts(),
        actions = acts, remotes = remotes, conflicts = D.conflicts, console = con, events = evs}
end
function D.Export()
    if type(writefile) ~= 'function' then return false, 'writefile is not available' end
    local stamp = os.date('%Y%m%d_%H%M%S')
    local txt = D.GetReport()
    if #txt > 400000 then txt = txt:sub(1, 400000) .. '\n... truncated' end
    local json = jenc(D.ExportTable())
    local ok1, e1 = pcall(writefile, 'RUM_DEBUG_' .. stamp .. '.txt', txt)
    local ok2, e2 = pcall(writefile, 'RUM_DEBUG_' .. stamp .. '.json', json)
    if ok1 and ok2 then return true, 'RUM_DEBUG_' .. stamp .. '.txt / .json' end
    return false, tostring(e1 or e2)
end
function D.CopyReport()
    local report = D.GetReport()
    local setter = (type(setclipboard) == 'function' and setclipboard) or (type(toclipboard) == 'function' and toclipboard)
    if setter then return pcall(setter, report) end
    return false, 'Clipboard API unavailable; click the report and use Ctrl+A then Ctrl+C.'
end
function D.Clear()
    bus.events, bus.traces = {}, {}
    bus.seq = (bus.seq or 0) + 1
    D.console, D.actions, D.actionById, D.stack = {}, {}, {}, {}
    D.conflicts, D.uiLog, D.watchLog, D.baseline, D.lastButtons = {}, {}, {}, nil, nil
    D.remote.log, D.remote.rate, D.remote.total = {}, {}, 0
    if D.gui and D.gui.Enabled then D.Refresh() end
end

-- ------------------------------------------------------------------------- window --
local function new(className, props, parent)
    local obj = Instance.new(className)
    for k, v in pairs(props) do obj[k] = v end
    obj.Parent = parent
    return obj
end
local TABS = {'Summary', 'Actions', 'Remotes', 'UI', 'State', 'Conflicts', 'Console', 'Full'}
local function tabText(name)
    if name == 'Summary' then return D.SummaryText()
    elseif name == 'Actions' then return D.ActionsText()
    elseif name == 'Remotes' then return D.RemotesText()
    elseif name == 'UI' then return D.UiText()
    elseif name == 'State' then return D.StateText()
    elseif name == 'Conflicts' then return D.ConflictsText()
    elseif name == 'Console' then return D.ConsoleText()
    end
    return D.GetReport()
end
local function ensureUI()
    if D.gui and D.gui.Parent then return true end
    local parent = Safe.GuiParent()
    if not parent then return false, 'No gethui / CoreGui / PlayerGui available' end
    for _, n in ipairs({'RUM_DEBUG_DEFAULT_WINDOW', 'RUM_DEBUG_V2_WINDOW'}) do
        local old = parent:FindFirstChild(n)
        if old then pcall(function() old:Destroy() end) end
    end
    local bg, surface = Color3.fromRGB(17, 17, 19), Color3.fromRGB(29, 29, 33)
    local light, dim, accent = Color3.fromRGB(236, 236, 240), Color3.fromRGB(139, 139, 150), Color3.fromRGB(132, 226, 56)
    local gui = new('ScreenGui', {Name = Safe.RandomName(), Enabled = false, ResetOnSpawn = false, IgnoreGuiInset = true,
        DisplayOrder = 999991, ZIndexBehavior = Enum.ZIndexBehavior.Sibling}, parent)
    D.gui = gui
    local backdrop = new('Frame', {Name = 'Backdrop', Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0),
        BackgroundTransparency = .5, BorderSizePixel = 0, Active = true}, gui)
    local cam = workspace.CurrentCamera
    local width = math.max(420, math.min(940, cam and cam.ViewportSize.X - 30 or 940))
    local height = math.max(360, math.min(620, cam and cam.ViewportSize.Y - 50 or 620))
    local frame = new('Frame', {Name = 'DebugWindow', AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5),
        Size = UDim2.fromOffset(width, height), BackgroundColor3 = bg, BackgroundTransparency = .08, BorderSizePixel = 0, Active = true}, backdrop)
    D.window = frame
    new('UICorner', {CornerRadius = UDim.new(0, 12)}, frame)
    new('UIStroke', {Thickness = 1, Color = Color3.fromRGB(46, 46, 52)}, frame)
    new('TextLabel', {BackgroundTransparency = 1, Position = UDim2.fromOffset(14, 8), Size = UDim2.new(1, -120, 0, 24), Font = Enum.Font.GothamBold,
        TextSize = 15, TextColor3 = light, TextXAlignment = Enum.TextXAlignment.Left, Text = 'RUM  /  ADVANCED DEBUG V2'}, frame)
    new('TextLabel', {BackgroundTransparency = 1, Position = UDim2.fromOffset(14, 30), Size = UDim2.new(1, -28, 0, 16), Font = Enum.Font.Gotham,
        TextSize = 11, TextColor3 = dim, TextXAlignment = Enum.TextXAlignment.Left,
        Text = 'F8 toggles | click the report then Ctrl+A / Ctrl+C | nothing is hooked until you press Remote scan'}, frame)
    local function button(text, x, y, w, onClick, anchorRight)
        local b = new('TextButton', {Position = anchorRight and UDim2.new(1, -x, 0, y) or UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, 26),
            BackgroundColor3 = surface, BorderSizePixel = 0, Text = text, Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = light, AutoButtonColor = true,
            AnchorPoint = anchorRight and Vector2.new(1, 0) or Vector2.new(0, 0)}, frame)
        new('UICorner', {CornerRadius = UDim.new(0, 6)}, b)
        D.connections[#D.connections + 1] = b.MouseButton1Click:Connect(function()
            local ok, err = pcall(onClick, b)
            if not ok then D.Log('ERROR', 'DebugUI', tostring(err)) end
        end)
        return b
    end
    D.tabButtons = {}
    local x = 14
    for _, name in ipairs(TABS) do
        local w = math.max(64, #name * 9 + 20)
        D.tabButtons[name] = button(name, x, 52, w, function() D.tab = name; D.Refresh(true) end)
        x = x + w + 6
    end
    button('CLOSE', 14 + 0, 8, 72, function() D.Close() end, true)
    local scroll = new('ScrollingFrame', {Name = 'DebugScroll', Position = UDim2.fromOffset(14, 84), Size = UDim2.new(1, -28, 1, -128),
        BackgroundColor3 = surface, BackgroundTransparency = .2, BorderSizePixel = 0, ScrollBarThickness = 6, CanvasSize = UDim2.fromOffset(0, 370)}, frame)
    new('UICorner', {CornerRadius = UDim.new(0, 7)}, scroll)
    local textbox = new('TextBox', {Name = 'SelectableALL', Position = UDim2.fromOffset(9, 8), Size = UDim2.new(1, -26, 0, 400), BackgroundTransparency = 1,
        Text = 'Debug ready.', Font = Enum.Font.Code, TextSize = 12, TextColor3 = light, TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Top, MultiLine = true, TextWrapped = true, TextEditable = true, ClearTextOnFocus = false}, scroll)
    D.textbox, D.scroll = textbox, scroll
    -- bottom toolbar
    local by = height - 36
    D.remoteBtn = button('Remote scan: OFF', 14, by, 140, function(b)
        if D.remote.hooked and D.remote.enabled then D.Remotes.Stop()
        else
            local ok, err = D.Remotes.Start()
            if not ok then D.Log('WARN', 'RemoteScan', tostring(err)) end
        end
        b.Text = 'Remote scan: ' .. ((D.remote.hooked and D.remote.enabled) and 'ON' or 'OFF')
        b.TextColor3 = (D.remote.hooked and D.remote.enabled) and accent or light
        D.tab = 'Remotes'; D.Refresh(true)
    end)
    button('Scan UI', 160, by, 80, function() D.lastButtons = D.ScanButtons(); D.tab = 'UI'; D.Refresh(true) end)
    button('Snapshot', 246, by, 84, function() D.baseline = D.Snapshot('baseline'); D.StartWatchers(); D.tab = 'State'; D.Refresh(true) end)
    button('Export', 336, by, 70, function()
        local ok, msg = D.Export()
        D.Log(ok and 'INFO' or 'WARN', 'Export', tostring(msg))
    end)
    button('Copy', 412, by, 64, function() local ok, err = D.CopyReport(); if not ok then D.Log('WARN', 'Copy', tostring(err)) end end)
    button('Refresh', 482, by, 76, function() D.Refresh(true) end)
    button('Clear', 564, by, 64, function() D.Clear() end)
    D.connections[#D.connections + 1] = textbox.Focused:Connect(function() D.focused = true end)
    D.connections[#D.connections + 1] = textbox.FocusLost:Connect(function()
        D.focused = false
        if D.gui and D.gui.Enabled then D.Refresh() end
    end)
    return true
end
function D.Refresh(force)
    if not D.active or (D.focused and not force) then return end
    if not D.gui or not D.gui.Enabled or not D.textbox then return end
    for name, b in pairs(D.tabButtons or {}) do
        b.BackgroundColor3 = (name == D.tab) and Color3.fromRGB(34, 50, 26) or Color3.fromRGB(29, 29, 33)
        b.TextColor3 = (name == D.tab) and Color3.fromRGB(132, 226, 56) or Color3.fromRGB(236, 236, 240)
    end
    local ok, report = pcall(tabText, D.tab)
    if not ok then report = 'Report error: ' .. tostring(report) end
    if #report > 190000 then report = report:sub(1, 190000) .. '\n... truncated (use Export for the full file)' end
    D.lastReport = report
    D.textbox.Text = report
    local rows = 0
    for line in (report .. '\n'):gmatch('(.-)\n') do rows = rows + math.max(1, math.ceil(#line / 94)) end
    local h = math.max(340, math.min(rows * 16 + 35, 260000))
    D.textbox.Size = UDim2.new(1, -26, 0, h)
    D.scroll.CanvasSize = UDim2.fromOffset(0, h + 16)
end
function D.Open()
    local ok, err = ensureUI()
    if not ok then warn('[RUM Debug] ' .. tostring(err)); return false end
    D.gui.Enabled = true
    env.RUM_DEBUG_OVERLAY_OPEN = true
    D.Refresh(true)
    return true
end
function D.Close()
    if D.gui then D.gui.Enabled = false end
    env.RUM_DEBUG_OVERLAY_OPEN = false
    return true
end
function D.Toggle()
    if D.gui and D.gui.Enabled then return D.Close() end
    return D.Open()
end
function D.BindToUI(ui, tab)
    if type(ui) ~= 'table' or type(ui.AddButton) ~= 'function' then return false, 'UI.AddButton is unavailable' end
    tab = tab or 'Settings'
    local id = tostring(ui) .. '|' .. tostring(tab)
    if D.bound[id] then return true end
    local ok, err = pcall(function() ui.AddButton({Name = 'Open Debug ALL', Tab = tab, Callback = function() D.Toggle() end}) end)
    if ok then D.bound[id] = true end
    return ok, err
end
function D.Destroy()
    D.active = false
    D.Close()
    D.remote.enabled = false -- a hookmetamethod hook cannot be removed safely; it turns into a pass-through
    if bus.onUpdate == D.onBusEvent then bus.onUpdate = nil end
    for _, conn in ipairs(D.connections) do pcall(function() conn:Disconnect() end) end
    D.connections = {}
    if D.gui then pcall(function() D.gui:Destroy() end) end
    D.gui = nil
    if env.RUM_DEBUG == D then env.RUM_DEBUG = nil end
end

-- ----------------------------------------------------------------- wiring/events --
D.refreshPending = false
D.onBusEvent = function()
    if not D.active or not D.gui or not D.gui.Enabled or D.focused or D.refreshPending then return end
    D.refreshPending = true
    task.delay(.7, function()
        D.refreshPending = false
        if D.active then D.Refresh() end
    end)
end
bus.onUpdate = D.onBusEvent

local function conn(c) if c then D.connections[#D.connections + 1] = c end end
conn(UIS.InputBegan:Connect(function(input, processed)
    if not D.active or processed or UIS:GetFocusedTextBox() then return end
    if input.KeyCode == Enum.KeyCode.F8 then D.Toggle() end
end))
conn(LogService.MessageOut:Connect(function(msg, msgType)
    if not D.active or D.paused then return end
    if msgType ~= Enum.MessageType.MessageError and msgType ~= Enum.MessageType.MessageWarning then return end
    local level = msgType == Enum.MessageType.MessageError and 'ERROR' or 'WARN'
    local a = topAction()
    local e = {t = ts(), clock = now(), level = level, message = tostring(msg):sub(1, 1000), action = a and a.id or nil}
    push(D.console, e, D.consoleLimit)
    if a and level == 'ERROR' then a.errors[#a.errors + 1] = e.message:sub(1, 160) end
    touch()
end))
conn(RunService.Heartbeat:Connect(function(dt)
    if D.active and not D.paused and dt > .25 then
        D.hitches = D.hitches + 1
        if D.hitches % 5 == 1 then D.AddConflict('Frame hitch', string.format('frame took %d ms', dt * 1000)) end
    end
end))
-- No UI opens on startup and nothing is added to any tab.
return D

end
-- Returns the Debug V2 object (loads it the first time; replaces an older RUM_DEBUG V1 if one is running).
function UI.peekDebug()
 local d = UI._debug or globalEnv.RUM_DEBUG
 if type(d) == 'table' and d.active and d.version == 2 then return d end
 return nil
end
function UI.getDebug()
 local d = UI.peekDebug()
 if d then return d end
 local ok, res = pcall(UI.DebugModule)
 if ok and type(res) == 'table' then UI._debug = res; return res end
 if not ok then warn('[RUM Script] Debug V2 failed to load: ' .. tostring(res)) end
 return nil
end

do
local W, H = 600, 392
local C = {
 bg = Color3.fromRGB(17,17,19),
 side = Color3.fromRGB(22,22,25),
 card = Color3.fromRGB(29,29,33),
 card2 = Color3.fromRGB(38,38,43),
 hover = Color3.fromRGB(48,48,54),
 line = Color3.fromRGB(46,46,52),
 text = Color3.fromRGB(236,236,240),
 sub = Color3.fromRGB(139,139,150),
 accent = Color3.fromRGB(132,226,56),
 accentBg = Color3.fromRGB(34,50,26),
 off = Color3.fromRGB(66,66,74),
 danger = Color3.fromRGB(235,104,104),
 dangerBg = Color3.fromRGB(74,34,36),
}
local ALPHA = .1 -- window background transparency (10%)
local FONT, FONT_B, FONT_M = Enum.Font.Gotham, Enum.Font.GothamBold, Enum.Font.GothamMedium
local navHandlers, pageHandlers, modalHandlers, navBtnHandlers = {}, {}, {}, {}
local aliveUI = true
local miniScale
local root, main, scaling, pageHost, navHost, toastBox, toastLabel, mini, modal, titleLabel
local currentPage = 'Home'
local navButtons = {}
local order = 0
local assets = {logo = '', chibi = ''}
local renderNav, paintNav
local VI = {
 ['This executor has no setfpscap'] = 'Executor nĂ y khĂ´ng cĂ³ setfpscap',
 ['No character yet'] = 'ChÆ°a cĂ³ nhĂ¢n váº­t',
 ['That player has no character yet'] = 'NgÆ°á»i chÆ¡i Ä‘Ă³ chÆ°a cĂ³ nhĂ¢n váº­t',
 ['Clipboard is not supported by this executor'] = 'Executor khĂ´ng há»— trá»£ clipboard',
 ['Copied PlaceId and JobId'] = 'ÄĂ£ sao chĂ©p PlaceId vĂ  JobId',
 ['Copy failed'] = 'Sao chĂ©p tháº¥t báº¡i',
 ['Could not load the server list'] = 'KhĂ´ng táº£i Ä‘Æ°á»£c danh sĂ¡ch server',
 ['Invalid server list (possibly rate-limited, try again later)'] = 'Danh sĂ¡ch server khĂ´ng há»£p lá»‡ (cĂ³ thá»ƒ bá»‹ giá»›i háº¡n táº§n suáº¥t, thá»­ láº¡i sau)',
 ['No suitable server found'] = 'KhĂ´ng cĂ³ server phĂ¹ há»£p',
 ['Joining server '] = 'Äang chuyá»ƒn tá»›i server ',
 ['ON'] = 'Báº¬T',
 ['OFF'] = 'Táº®T',
 ['Cancel'] = 'Huá»·',
 ['Confirm'] = 'XĂ¡c nháº­n',
 ['Refresh'] = 'LĂ m má»›i',
 ['Copy'] = 'Sao chĂ©p',
 ['Report copied'] = 'ÄĂ£ sao chĂ©p bĂ¡o cĂ¡o',
 ['Close'] = 'ÄĂ³ng',
 ['Select player'] = 'Chá»n ngÆ°á»i chÆ¡i',
 ['Teleported to '] = 'ÄĂ£ dá»‹ch chuyá»ƒn tá»›i ',
 ['No other players in this server'] = 'KhĂ´ng cĂ³ ngÆ°á»i chÆ¡i khĂ¡c trong server',
 ['Home'] = 'Trang chá»§',
 ['Player'] = 'NhĂ¢n váº­t',
 ['Settings'] = 'CĂ i Ä‘áº·t',
 ['Welcome to'] = 'ChĂ o má»«ng Ä‘áº¿n vá»›i',
 ['A clean, modern script hub for Roblox.'] = 'Script hub gá»n, hiá»‡n Ä‘áº¡i cho Roblox.',
 ['The game may override these values'] = 'Game cĂ³ thá»ƒ ghi Ä‘Ă¨ cĂ¡c giĂ¡ trá»‹ nĂ y',
 ['Walk speed'] = 'Tá»‘c Ä‘á»™ cháº¡y',
 ['Enable speed'] = 'Báº­t tá»‘c Ä‘á»™',
 ['Speed'] = 'Tá»‘c Ä‘á»™',
 ['Jump'] = 'Nháº£y',
 ['Enable jump'] = 'Báº­t nháº£y',
 ['Jump power'] = 'Lá»±c nháº£y',
 ['Jump repeatedly in mid-air'] = 'Nháº£y liĂªn tá»¥c trĂªn khĂ´ng',
 ['PC: Space = up, Ctrl = down'] = 'PC: Space bay lĂªn, Ctrl xuá»‘ng',
 ['Flight'] = 'Bay',
 ['Fly speed'] = 'Tá»‘c Ä‘á»™ bay',
 ['Gravity'] = 'Trá»ng lá»±c',
 ['Gravity (default 196)'] = 'Gravity (máº·c Ä‘á»‹nh 196)',
 ['Teleport'] = 'Dá»‹ch chuyá»ƒn',
 ['Hold Ctrl and click (PC only)'] = 'Giá»¯ Ctrl + báº¥m chuá»™t (chá»‰ PC)',
 ['Teleport to player'] = 'Tá»›i ngÆ°á»i chÆ¡i',
 ['Pick someone in this server'] = 'Chá»n má»™t ngÆ°á»i trong server',
 ['Select'] = 'Chá»n',
 ['Reset character'] = 'Reset nhĂ¢n váº­t',
 ['Kill and respawn your character'] = 'Cho nhĂ¢n váº­t cháº¿t vĂ  há»“i sinh',
 ['Character reset'] = 'ÄĂ£ reset nhĂ¢n váº­t',
 ['Other'] = 'KhĂ¡c',
 ['Walk through objects (game-dependent)'] = 'Äi xuyĂªn váº­t thá»ƒ (tuá»³ game)',
 ['Performance, connection and configuration'] = 'Hiá»‡u nÄƒng, káº¿t ná»‘i vĂ  cáº¥u hĂ¬nh',
 ['Performance'] = 'Hiá»‡u nÄƒng',
 ['Reduce visual effects'] = 'Giáº£m bá»›t hiá»‡u á»©ng hĂ¬nh áº£nh',
 ['Graphics level (High = unchanged, Low = strongest)'] = 'Má»©c Ä‘á»“ hoáº¡ (High = giá»¯ nguyĂªn, Low = giáº£m máº¡nh)',
 ['Bright map, no fog'] = 'SĂ¡ng toĂ n map, bá» sÆ°Æ¡ng mĂ¹',
 ['Show FPS and Ping'] = 'Hiá»‡n FPS vĂ  Ping',
 ['Shown at the top right of the screen'] = 'Hiá»‡n á»Ÿ gĂ³c trĂªn bĂªn pháº£i mĂ n hĂ¬nh',
 ['FPS cap'] = 'Giá»›i háº¡n FPS',
 ['Connection'] = 'Káº¿t ná»‘i',
 ['Prevents idle kick (error 278)'] = 'Chá»‘ng kick do Ä‘á»©ng yĂªn (lá»—i 278)',
 ['Rejoin automatically after a disconnect'] = 'Tá»± vĂ o láº¡i khi bá»‹ máº¥t káº¿t ná»‘i',
 ['Re-run the script after teleport'] = 'Tá»± cháº¡y láº¡i script sau khi teleport',
 ['Rejoin game'] = 'VĂ o láº¡i game',
 ['Teleport back to this place'] = 'Teleport láº¡i chĂ­nh map nĂ y',
 ['Rejoin game?'] = 'VĂ o láº¡i game?',
 ['Try to teleport back to the current place.'] = 'Thá»­ teleport vá» láº¡i map hiá»‡n táº¡i.',
 ['Teleport requested'] = 'ÄĂ£ gá»­i yĂªu cáº§u teleport',
 ['Rejoin failed: '] = 'Rejoin lá»—i: ',
 ['Other server'] = 'Server khĂ¡c',
 ['Switch to a random server'] = 'Chuyá»ƒn sang má»™t server ngáº«u nhiĂªn',
 ['Switch server?'] = 'Chuyá»ƒn server?',
 ['Leave this server and join another server of this game.'] = 'Rá»i server hiá»‡n táº¡i vĂ  vĂ o má»™t server khĂ¡c cá»§a game nĂ y.',
 ['Looking for a serverâ€¦'] = 'Äang tĂ¬m serverâ€¦',
 ['Done'] = 'Xong',
 ['Failed'] = 'Tháº¥t báº¡i',
 ['Switch'] = 'Chuyá»ƒn',
 ['Smallest server'] = 'Server Ă­t ngÆ°á»i',
 ['Join the emptiest server'] = 'VĂ o server cĂ³ Ă­t ngÆ°á»i nháº¥t',
 ['Leave this server and join the emptiest one with room.'] = 'Rá»i server hiá»‡n táº¡i vĂ  vĂ o server Ă­t ngÆ°á»i nháº¥t cĂ²n chá»—.',
 ['Copy server ID'] = 'Sao chĂ©p ID server',
 ['PlaceId and JobId to clipboard'] = 'PlaceId vĂ  JobId vĂ o clipboard',
 ['Configuration'] = 'Cáº¥u hĂ¬nh',
 ['Save settings to a file'] = 'LÆ°u cĂ i Ä‘áº·t vĂ o file',
 ['Notifications'] = 'ThĂ´ng bĂ¡o',
 ['Show small messages at the bottom of the window'] = 'Hiá»‡n thĂ´ng bĂ¡o nhá» á»Ÿ cuá»‘i cá»­a sá»•',
 ['Delete saved data'] = 'XoĂ¡ dá»¯ liá»‡u Ä‘Ă£ lÆ°u',
 ['Delete the settings file, keep this session'] = 'XoĂ¡ file cĂ i Ä‘áº·t, giá»¯ phiĂªn hiá»‡n táº¡i',
 ['Delete'] = 'XoĂ¡',
 ['Delete saved settings?'] = 'XoĂ¡ cĂ i Ä‘áº·t Ä‘Ă£ lÆ°u?',
 ['Delete the settings file in the executor. This session is unchanged.'] = 'XoĂ¡ file cĂ i Ä‘áº·t trong executor. PhiĂªn hiá»‡n táº¡i khĂ´ng Ä‘á»•i.',
 ['This executor cannot delete files'] = 'Executor khĂ´ng há»— trá»£ xoĂ¡ file',
 ['Saved settings deleted'] = 'ÄĂ£ xoĂ¡ cĂ i Ä‘áº·t Ä‘Ă£ lÆ°u',
 ['Delete failed: '] = 'XoĂ¡ tháº¥t báº¡i: ',
 ['Reset all'] = 'Äáº·t láº¡i táº¥t cáº£',
 ['Restore every option to default'] = 'ÄÆ°a má»i tuá»³ chá»n vá» máº·c Ä‘á»‹nh',
 ['Reset all?'] = 'Äáº·t láº¡i táº¥t cáº£?',
 ['Restore all RUM Script settings to default.'] = 'KhĂ´i phá»¥c toĂ n bá»™ cĂ i Ä‘áº·t RUM Script vá» máº·c Ä‘á»‹nh.',
 ['Settings reset'] = 'ÄĂ£ Ä‘áº·t láº¡i cĂ i Ä‘áº·t',
 ['Features of the running game'] = 'TĂ­nh nÄƒng cá»§a game Ä‘ang cháº¡y',
 ['Run'] = 'Cháº¡y',
 ['No features yet'] = 'ChÆ°a cĂ³ tĂ­nh nÄƒng nĂ o',
 ['They appear when a game script registers them via UI.AddToggle / AddSlider / AddDropdown / AddButton.'] = 'Sáº½ hiá»‡n khi script game Ä‘Äƒng kĂ½ qua UI.AddToggle / AddSlider / AddDropdown / AddButton.',
 ['Features'] = 'TĂ­nh nÄƒng',
 ['Close RUM Script?'] = 'ÄĂ³ng RUM Script?',
 ['Turns off the UI and running features. Run the script again to reopen.'] = 'Táº¯t giao diá»‡n vĂ  cĂ¡c chá»©c nÄƒng Ä‘ang cháº¡y. Cháº¡y láº¡i script Ä‘á»ƒ má»Ÿ láº¡i.',
}
local VI_PREFIX = {
 {'Teleported to ', 'ÄĂ£ dá»‹ch chuyá»ƒn tá»›i '}, {'Joining server ', 'Äang chuyá»ƒn tá»›i server '},
 {'Rejoin failed: ', 'Rejoin lá»—i: '}, {'Delete failed: ', 'XoĂ¡ tháº¥t báº¡i: '},
}
VI['Current game'] = 'Game hiá»‡n táº¡i'; VI['Supported'] = 'ÄÆ°á»£c há»— trá»£'; VI['This game is not supported yet'] = 'Game nĂ y chÆ°a Ä‘Æ°á»£c há»— trá»£'
VI['Loadingâ€¦'] = 'Äang táº£iâ€¦'; VI['No games listed yet'] = 'ChÆ°a cĂ³ game nĂ o'; VI['You are here'] = 'Báº¡n Ä‘ang á»Ÿ Ä‘Ă¢y'
VI['Player'] = 'NhĂ¢n váº­t'; VI['Home'] = 'Trang chá»§'; VI['Settings'] = 'CĂ i Ä‘áº·t'
VI['Loading interfaceâ€¦'] = 'Äang táº£i giao diá»‡nâ€¦'; VI['Loading featuresâ€¦'] = 'Äang táº£i chá»©c nÄƒngâ€¦'; VI['Ready'] = 'Sáºµn sĂ ng'
VI['Debug'] = 'Gá»¡ lá»—i'; VI['Game script error'] = 'Lá»—i script game'; VI['The game script failed to run'] = 'Script game cháº¡y bá»‹ lá»—i'; VI['Off by default. On = scan remotes, UI, state and errors'] = 'Máº·c Ä‘á»‹nh táº¯t. Báº­t = quĂ©t remote, UI, tráº¡ng thĂ¡i vĂ  lá»—i'; VI['Debug data'] = 'Dá»¯ liá»‡u debug'; VI['View'] = 'Xem'; VI['Copy all'] = 'Copy táº¥t cáº£'; VI['Summary'] = 'Tá»•ng quan'; VI['Actions'] = 'HĂ nh Ä‘á»™ng'; VI['Remotes'] = 'Remote'; VI['State'] = 'Tráº¡ng thĂ¡i'; VI['Conflicts'] = 'Xung Ä‘á»™t'; VI['Console'] = 'Console'; VI['Export'] = 'Xuáº¥t file'; VI['Scan UI'] = 'QuĂ©t UI'; VI['Snapshot'] = 'Chá»¥p tráº¡ng thĂ¡i'; VI['Scan: ON'] = 'QuĂ©t: Báº¬T'; VI['Scan: OFF'] = 'QuĂ©t: Táº®T'; VI['Open Debug ALL'] = 'Má»Ÿ Debug ALL'; VI['Actions, remotes, UI inspector, state, self-test (F8)'] = 'HĂ nh Ä‘á»™ng, remote, soi UI, tráº¡ng thĂ¡i, tá»± kiá»ƒm tra (F8)'
VI['Toggle'] = 'Báº­t/táº¯t'; VI['Script options'] = 'Tuá»³ chá»n script'; VI['Game'] = 'Game'; VI['Capture console errors'] = 'Ghi lá»—i tá»« console'
VI['Record script errors from the executor console'] = 'Ghi láº¡i lá»—i script in ra console cá»§a executor'
VI['Debug window'] = 'Cá»­a sá»• gá»¡ lá»—i'; VI['Open'] = 'Má»Ÿ'; VI['Copy debug report'] = 'Sao chĂ©p bĂ¡o cĂ¡o lá»—i'
VI['Send this to the developer to find the problem'] = 'Gá»­i cho ngÆ°á»i lĂ m script Ä‘á»ƒ tĂ¬m lá»—i'
VI['Report'] = 'BĂ¡o cĂ¡o'; VI['All'] = 'Táº¥t cáº£'; VI['Errors'] = 'Lá»—i'; VI['Features'] = 'TĂ­nh nÄƒng'; VI['Self-test'] = 'Tá»± kiá»ƒm tra'
VI['Clear'] = 'XoĂ¡'; VI['Run'] = 'Cháº¡y'; VI['Refresh'] = 'LĂ m má»›i'; VI['Report copied'] = 'ÄĂ£ sao chĂ©p bĂ¡o cĂ¡o'; VI['Copied'] = 'ÄĂ£ sao chĂ©p'
VI['Language'] = 'NgĂ´n ngá»¯'; VI['Interface language'] = 'NgĂ´n ngá»¯ giao diá»‡n'
VI['Safety'] = 'An toĂ n'; VI['Safe Mode'] = 'Cháº¿ Ä‘á»™ an toĂ n'
VI['Rate limit remotes, human delay, 2s TP cooldown & safe state checks'] = 'Giá»›i háº¡n táº§n suáº¥t remote, delay ngáº«u nhiĂªn, cooldown TP 2s & kiá»ƒm tra tráº¡ng thĂ¡i'
VI['Auto Rest'] = 'Tá»± nghá»‰ ngÆ¡i'; VI['Pause auto loops 5-10 min after 1 hour (via UI.Safe.CheckRest)'] = 'Tá»± nghá»‰ 5-10 phĂºt sau 1 giá» cháº¡y auto (qua UI.Safe.CheckRest)'
VI['Teleport cooldown (2s)'] = 'Äang chá» há»“i dá»‹ch chuyá»ƒn (2s)'
VI['Off by default. On = scan UI, state and errors (remote hook stays off)'] = 'Máº·c Ä‘á»‹nh táº¯t. Báº­t = soi UI, tráº¡ng thĂ¡i vĂ  lá»—i (khĂ´ng tá»± hook remote)'
VI['Debug ON: scanning UI, state and errors (remote hook stays OFF)'] = 'Debug Báº¬T: Ä‘ang soi UI, tráº¡ng thĂ¡i vĂ  lá»—i (hook remote váº«n Táº®T)'
VI['Remote Scanner'] = 'QuĂ©t Remote'
VI['Hook __namecall to record FireServer / InvokeServer calls'] = 'Hook __namecall Ä‘á»ƒ ghi láº¡i cĂ¡c lá»‡nh FireServer / InvokeServer'
VI['Filter: All'] = 'Lá»c: Táº¥t cáº£'
VI['Filter: Game'] = 'Lá»c: Game'
VI['Filter: Exec'] = 'Lá»c: Script'

-- Built-in glossary: works offline, used for game-script text until (or if) online translation answers.
local GLOSS = {
 farm='nĂ´ng tráº¡i', rewards='pháº§n thÆ°á»Ÿng', reward='pháº§n thÆ°á»Ÿng', event='sá»± kiá»‡n', events='sá»± kiá»‡n', config='cáº¥u hĂ¬nh',
 auto='tá»± Ä‘á»™ng', collect='thu tháº­p', claim='nháº­n', open='má»Ÿ', buy='mua', sell='bĂ¡n', upgrade='nĂ¢ng cáº¥p',
 start='báº¯t Ä‘áº§u', stop='dá»«ng', enable='báº­t', disable='táº¯t', speed='tá»‘c Ä‘á»™', delay='Ä‘á»™ trá»…', range='pháº¡m vi',
 target='má»¥c tiĂªu', select='chá»n', all='táº¥t cáº£', none='khĂ´ng', daily='háº±ng ngĂ y', weekly='háº±ng tuáº§n',
 quest='nhiá»‡m vá»¥', quests='nhiá»‡m vá»¥', boss='trĂ¹m', mob='quĂ¡i', mobs='quĂ¡i', enemy='káº» Ä‘á»‹ch', enemies='káº» Ä‘á»‹ch',
 egg='trá»©ng', eggs='trá»©ng', pet='thĂº cÆ°ng', pets='thĂº cÆ°ng', ant='kiáº¿n', ants='kiáº¿n', arrow='mÅ©i tĂªn', arrows='mÅ©i tĂªn',
 animal='Ä‘á»™ng váº­t', animals='Ä‘á»™ng váº­t', shoot='báº¯n', attack='táº¥n cĂ´ng', heal='há»“i mĂ¡u', health='mĂ¡u', damage='sĂ¡t thÆ°Æ¡ng',
 level='cáº¥p Ä‘á»™', coins='xu', coin='xu', gems='Ä‘Ă¡ quĂ½', gem='Ä‘Ă¡ quĂ½', cash='tiá»n', money='tiá»n', gold='vĂ ng',
 item='váº­t pháº©m', items='váº­t pháº©m', inventory='tĂºi Ä‘á»“', shop='cá»­a hĂ ng', store='cá»­a hĂ ng', chest='rÆ°Æ¡ng', chests='rÆ°Æ¡ng',
 teleport='dá»‹ch chuyá»ƒn', tp='dá»‹ch chuyá»ƒn', walk='Ä‘i bá»™', jump='nháº£y', fly='bay', noclip='xuyĂªn tÆ°á»ng',
 esp='ESP', aim='ngáº¯m', aimbot='tá»± ngáº¯m', kill='giáº¿t', farming='cĂ y', safe='an toĂ n', mode='cháº¿ Ä‘á»™', type='loáº¡i',
 time='thá»i gian', wave='Ä‘á»£t', waves='Ä‘á»£t', world='tháº¿ giá»›i', map='báº£n Ä‘á»“', island='Ä‘áº£o', hatch='ná»Ÿ', spin='quay',
 redeem='Ä‘á»•i mĂ£', code='mĂ£', codes='mĂ£', skip='bá» qua', fast='nhanh', slow='cháº­m', max='tá»‘i Ä‘a', min='tá»‘i thiá»ƒu',
 on='báº­t', off='táº¯t', status='tráº¡ng thĂ¡i', webhook='webhook', notify='thĂ´ng bĂ¡o', reset='Ä‘áº·t láº¡i', save='lÆ°u', load='táº£i',
}
local GLOSS_PHRASE = {
 ['RUM Config'] = 'Cáº¥u hĂ¬nh RUM', ['Kaitun'] = 'Kaitun', ['Farm'] = 'NĂ´ng tráº¡i', ['Rewards'] = 'Pháº§n thÆ°á»Ÿng', ['Event'] = 'Sá»± kiá»‡n',
}
local function glossTranslate(str)
 if GLOSS_PHRASE[str] then return GLOSS_PHRASE[str] end
 local hits, total = 0, 0
 local out = str:gsub('%a+', function(w)
  total = total + 1
  local g = GLOSS[w:lower()]
  if g then hits = hits + 1; return g end
  return w
 end)
 if hits == 0 then return nil end
 return out
end
-- Auto translation (Vietnamese): any text not in the VI table above (for example feature names
-- registered by a game script) is translated online once, cached in memory and in a file.
local TR = {cache = {}, queue = {}, seen = {}, running = false, dirty = false, failures = 0, relangAt = 0}
local TR_FILE = 'RUMScript_Translations_vi.json'
pcall(function()
 if capability.save and type(isfile) == 'function' and isfile(TR_FILE) then
  local data = HttpService:JSONDecode(readfile(TR_FILE))
  if type(data) == 'table' then
   for k, v in pairs(data) do if type(k) == 'string' and type(v) == 'string' then TR.cache[k] = v end end
  end
 end
end)
local function trSave()
 if not TR.dirty or not capability.save then return end
 TR.dirty = false
 pcall(function() writefile(TR_FILE, HttpService:JSONEncode(TR.cache)) end)
end
local function trHttp(url)
 local body
 local ok = pcall(function() body = game:HttpGet(url) end)
 if ok and type(body) == 'string' and body ~= '' then return body end
 local req = (syn and syn.request) or http_request or request or (http and http.request)
 if type(req) == 'function' then
  local ok2, res = pcall(req, {Url = url, Method = 'GET'})
  if ok2 and type(res) == 'table' and type(res.Body) == 'string' and res.Body ~= '' then return res.Body end
 end
 error('no response')
end
local function trWorker()
 if TR.running then return end
 TR.running = true
 task.spawn(function()
  while aliveUI and settings.lang == 'vi' and #TR.queue > 0 and TR.failures < 5 do
   local text = table.remove(TR.queue, 1)
   local ok, res = pcall(function()
    local url = 'https://translate.googleapis.com/translate_a/single?client=gtx&sl=en&tl=vi&dt=t&q='
     .. HttpService:UrlEncode(text)
    local data = HttpService:JSONDecode(trHttp(url))
    local out = {}
    for _, seg in ipairs(data[1]) do out[#out + 1] = seg[1] end
    return table.concat(out)
   end)
   if ok and type(res) == 'string' and res ~= '' then
    TR.cache[text] = res
    TR.dirty = true
    TR.failures = 0
    TR.relangAt = os.clock() + .6
    task.delay(.7, function()
     if aliveUI and settings.lang == 'vi' and os.clock() >= TR.relangAt and UI.relang then UI.relang() end
    end)
   else
    TR.failures = TR.failures + 1
    TR.seen[text] = nil
    if TR.failures == 1 then warn('[RUM] Online translation failed: ' .. tostring(res)) end
   end
   task.wait(.12)
  end
  TR.running = false
  trSave()
  -- Retry later if the network was the problem (items still waiting).
  if aliveUI and settings.lang == 'vi' and #TR.queue > 0 then
   task.delay(30, function() TR.failures = 0; trWorker() end)
  end
 end)
end
-- Called when the language switches to Vietnamese: forget old failures and start again.
function UI.trReset() TR.failures = 0; TR.seen = {}; TR.queue = {}; end
local function L(str, noAuto)
 str = tostring(str)
 if settings.lang ~= 'vi' then return str end
 local v = VI[str]
 if v then return v end
 for _, p in ipairs(VI_PREFIX) do
  if str:sub(1, #p[1]) == p[1] then return p[2] .. str:sub(#p[1] + 1) end
 end
 if TR.cache[str] then return TR.cache[str] end
 if not noAuto and #str <= 120 and str:match('%a%a') and not str:find('[<>{}\128-\255]') and not TR.seen[str] then
  TR.seen[str] = true
  table.insert(TR.queue, str)
  trWorker()
 end
 if not str:find('[<>{}\128-\255]') then
  local g = glossTranslate(str)
  if g then return g end
 end
 return str
end

local function new(class, parent, props)
 local o = Instance.new(class)
 for k, v in pairs(props or {}) do o[k] = v end
 o.Parent = parent
 return o
end
local function corner(o, r) new('UICorner', o, {CornerRadius = UDim.new(0, r)}); return o end
local function stroke(o, col, th, tr)
 new('UIStroke', o, {Color = col, Thickness = th or 1, Transparency = tr or 0,
  ApplyStrokeMode = Enum.ApplyStrokeMode.Border})
 return o
end
local function label(parent, str, size, color, bold, props)
 local p = {BackgroundTransparency = 1, BorderSizePixel = 0, Text = L(str),
  Font = bold and FONT_B or FONT, TextSize = size, TextColor3 = color or C.text,
  TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center,
  TextTruncate = Enum.TextTruncate.AtEnd}
 for k, v in pairs(props or {}) do p[k] = v end
 return new('TextLabel', parent, p)
end
local function tween(o, t, props)
 pcall(function()
  TweenService:Create(o, TweenInfo.new(t, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
 end)
end
local function hook(signal, fn, list)
 local c = signal:Connect(fn)
 table.insert(list or pageHandlers, c)
 return c
end
local function nextOrder() order = order + 1; return order end

-- ---------------------------------------------------------------- toast ----
local toastToken = 0
local function say(msg, err)
 log(err and 'ERROR' or 'INFO', 'UI', tostring(msg))
 if not err and settings.notifications == false then return end
 if not toastBox or not toastBox.Parent then return end
 toastLabel.Text = L(msg, true)
 toastLabel.TextColor3 = err and C.danger or C.text
 toastBox.Visible = true
 toastToken = toastToken + 1
 local mine = toastToken
 task.delay(2.4, function()
  if aliveUI and mine == toastToken and toastBox and toastBox.Parent then toastBox.Visible = false end
 end)
end
UI.notify = function(m) say(m) end
idleNotice = function(message) say(message, true) end

local function applySetting(key, value)
 if key == 'debugOn' then
  local okd, errd = UI.setDebug(value)
  if not okd then say(tostring(errd), true); return false end
  return true
 end
 local ok, err = setOption(key, value)
 if not ok then say(tostring(err), true); return false end
 return true
end

-- --------------------------------------------------------------- close -----
local function closeNative()
 aliveUI = false
 alive = false
 saveRevision = saveRevision + 1
 for _, list in ipairs({navHandlers, pageHandlers, modalHandlers, navBtnHandlers, allConnections}) do
  for _, c in ipairs(list) do pcall(function() c:Disconnect() end) end
 end
 if noclipConnection then pcall(function() noclipConnection:Disconnect() end); noclipConnection = nil end
 afkState.token += 1
 if idleConnection then pcall(function() idleConnection:Disconnect() end); idleConnection = nil end
 pcall(afkState.restoreIdledConns)
 pcall(disarmRuntime)
 pcall(extras.stopAll)
 pcall(function() local d = globalEnv.RUM_DEBUG; if type(d) == 'table' and d.Remotes then d.Remotes.Stop() end end)
 pcall(restoreCollisions)
 pcall(restoreEffects)
 pcall(Safe.Unload)
 if root and root.Parent then root:Destroy() end
 globalEnv.RUMScriptNative_Close = nil
 if globalEnv.RUMScript_Safe == Safe then globalEnv.RUMScript_Safe = nil end
end

-- ------------------------------------------------------------- artwork -----
local function loadAsset(name, b64)
 local loader = type(getcustomasset) == 'function' and getcustomasset
  or type(getsynasset) == 'function' and getsynasset or nil
 if type(writefile) ~= 'function' or not loader then
  status('Artwork', 'Image APIs not available: ' .. name)
  return ''
 end
 local success, ret = pcall(function()
  if type(b64) ~= 'string' or b64 == '' then return '' end
  local f = 'RUMScript_Native_' .. name .. '_lite.png'
  if type(isfile) == 'function' then
   local okFile, has = pcall(isfile, f)
   if okFile and has then
    local cached = loader(f)
    if type(cached) == 'string' and cached ~= '' then return cached end
   end
  end
  local bytes = decodeBase64(b64)
  if bytes:sub(1, 8) ~= '\137PNG\r\n\26\n' then error('Invalid PNG signature: ' .. name) end
  writefile(f, bytes)
  return loader(f)
 end)
 if not success or type(ret) ~= 'string' or ret == '' then
  log('ERROR', 'Artwork', 'Asset load failed: ' .. name .. ' ' .. tostring(ret))
  return ''
 end
 return ret
end

-- --------------------------------------------------------------- widgets ---
local function button(parent, text, w, h, fn, opts)
 opts = opts or {}
 local function getBase()
  if type(opts.getBg) == 'function' then return opts.getBg() end
  return opts.bg or C.card2
 end
 local b = new('TextButton', parent, {Size = UDim2.fromOffset(w, h), BackgroundColor3 = getBase(),
  AutoButtonColor = false, Text = L(text), Font = FONT_M, TextSize = opts.size or 12,
  TextColor3 = opts.color or C.text, BorderSizePixel = 0})
 corner(b, 6)
 hook(b.MouseEnter, function() tween(b, .12, {BackgroundColor3 = opts.hover or C.hover}) end, opts.list)
 hook(b.MouseLeave, function() tween(b, .12, {BackgroundColor3 = getBase()}) end, opts.list)
 hook(b.MouseButton1Click, function()
  local ok, err = guarded('UI/' .. tostring(text), fn)
  if not ok then log('ERROR', 'UI', tostring(err)) end
 end, opts.list)
 return b
end

local function row(h)
 local f = new('Frame', pageHost, {Size = UDim2.new(1, 0, 0, h or 44), BackgroundColor3 = C.card, BackgroundTransparency = ALPHA,
  BorderSizePixel = 0, LayoutOrder = nextOrder()})
 corner(f, 8)
 return f
end
local function rowTitle(f, title, desc, rightPad)
 local width = UDim2.new(1, -(rightPad + 24), 0, 18)
 if desc then
  label(f, title, 13, C.text, true, {Position = UDim2.fromOffset(12, 6), Size = width})
  label(f, desc, 11, C.sub, false, {Position = UDim2.fromOffset(12, 24), Size = UDim2.new(1, -(rightPad + 24), 0, 14)})
 else
  label(f, title, 13, C.text, true, {Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -(rightPad + 24), 1, 0)})
 end
end
local function heading(name, desc)
 local f = new('Frame', pageHost, {Size = UDim2.new(1, 0, 0, 42), BackgroundTransparency = 1, LayoutOrder = nextOrder()})
 label(f, name, 18, C.text, true, {Position = UDim2.fromOffset(2, 0), Size = UDim2.new(1, -4, 0, 24)})
 if desc then label(f, desc, 11, C.sub, false, {Position = UDim2.fromOffset(2, 25), Size = UDim2.new(1, -4, 0, 14)}) end
end
local function section(name)
 local f = new('Frame', pageHost, {Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1, LayoutOrder = nextOrder()})
 label(f, (settings.lang == 'vi') and name or string.upper(name), 10, C.sub, true, {Position = UDim2.fromOffset(2, 6), Size = UDim2.new(1, -4, 0, 14)})
end

-- CĂ´ng táº¯c. get() -> boolean; set(v) -> false náº¿u tháº¥t báº¡i.
local function toggleRow(title, desc, get, set)
 local f = row(44)
 rowTitle(f, title, desc, 50)
 local track = new('Frame', f, {AnchorPoint = Vector2.new(1, .5), Position = UDim2.new(1, -12, .5, 0),
  Size = UDim2.fromOffset(38, 20), BackgroundColor3 = C.off, BorderSizePixel = 0})
 corner(track, 10)
 local knob = new('Frame', track, {Size = UDim2.fromOffset(14, 14), Position = UDim2.fromOffset(3, 3),
  BackgroundColor3 = C.text, BorderSizePixel = 0})
 corner(knob, 7)
 local function paint(animate)
  local on = get() == true
  local p1 = {BackgroundColor3 = on and C.accent or C.off}
  local p2 = {Position = UDim2.fromOffset(on and 21 or 3, 3), BackgroundColor3 = on and C.bg or C.text}
  if animate then tween(track, .15, p1); tween(knob, .15, p2)
  else track.BackgroundColor3 = p1.BackgroundColor3; knob.Position = p2.Position; knob.BackgroundColor3 = p2.BackgroundColor3 end
 end
 paint(false)
 local hit = new('TextButton', f, {Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = '', ZIndex = 5})
 hook(hit.MouseButton1Click, function()
  local want = not (get() == true)
  if set(want) ~= false then
   paint(true)
   say(L(title) .. ' Â· ' .. L(get() and 'ON' or 'OFF'))
  end
 end)
 return f, paint
end

-- Thanh trÆ°á»£t. commit(v) cháº¡y khi tháº£ tay.
local function sliderRow(title, min, max, step, get, commit)
 local f = row(58)
 label(f, title, 13, C.text, true, {Position = UDim2.fromOffset(12, 6), Size = UDim2.new(1, -110, 0, 18)})
 local val = label(f, '', 13, C.accent, true, {Position = UDim2.new(1, -92, 0, 6), Size = UDim2.fromOffset(80, 18),
  TextXAlignment = Enum.TextXAlignment.Right})
 local track = new('Frame', f, {Position = UDim2.new(0, 12, 0, 38), Size = UDim2.new(1, -24, 0, 6),
  BackgroundColor3 = C.off, BorderSizePixel = 0})
 corner(track, 3)
 local fill = new('Frame', track, {Size = UDim2.fromScale(0, 1), BackgroundColor3 = C.accent, BorderSizePixel = 0})
 corner(fill, 3)
 local knob = new('Frame', track, {AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(0, .5),
  Size = UDim2.fromOffset(14, 14), BackgroundColor3 = C.text, BorderSizePixel = 0})
 corner(knob, 7)
 local function paint(v)
  local q = (max > min) and math.clamp((v - min) / (max - min), 0, 1) or 0
  fill.Size = UDim2.fromScale(q, 1)
  knob.Position = UDim2.fromScale(q, .5)
  val.Text = tostring(v)
 end
 local function fromX(x)
  local q = math.clamp((x - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X), 0, 1)
  local v = min + math.floor(q * (max - min) / step + .5) * step
  return math.clamp(v, min, max)
 end
 paint(get())
 local hit = new('TextButton', f, {Position = UDim2.fromOffset(0, 26), Size = UDim2.new(1, 0, 0, 30),
  BackgroundTransparency = 1, Text = '', ZIndex = 5})
 local dragging, preview = nil, nil
 hook(hit.InputBegan, function(inp)
  if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
   dragging = inp
   preview = fromX(inp.Position.X)
   paint(preview)
  end
 end)
 hook(UserInputService.InputChanged, function(inp)
  if not dragging then return end
  if inp == dragging or inp.UserInputType == Enum.UserInputType.MouseMovement then
   preview = fromX(inp.Position.X)
   paint(preview)
  end
 end)
 hook(UserInputService.InputEnded, function(inp)
  if not dragging then return end
  if inp == dragging or inp.UserInputType == Enum.UserInputType.MouseButton1 then
   dragging = nil
   local v = preview or get()
   preview = nil
   commit(v)
   paint(get())
  end
 end)
 return f
end

-- Chá»n má»™t trong nhiá»u giĂ¡ trá»‹. get() -> giĂ¡ trá»‹ hiá»‡n táº¡i; set(v).
local function segmentRow(title, options, get, set, cols)
 local n = math.max(#options, 1)
 cols = math.min(cols or 3, n)
 local rows = math.ceil(n / cols)
 local f = row(32 + rows * 26 + (rows - 1) * 6 + 8)
 label(f, title, 13, C.text, true, {Position = UDim2.fromOffset(12, 6), Size = UDim2.new(1, -24, 0, 18)})
 local holder = new('Frame', f, {Position = UDim2.fromOffset(12, 30), Size = UDim2.new(1, -24, 1, -38),
  BackgroundTransparency = 1})
 new('UIGridLayout', holder, {CellSize = UDim2.new(1 / cols, -(6 * (cols - 1)) / cols, 0, 26),
  CellPadding = UDim2.fromOffset(6, 6), SortOrder = Enum.SortOrder.LayoutOrder})
 local buttons = {}
 local function paint()
  for _, b in ipairs(buttons) do
   local on = tostring(get()) == b.val
   b.btn.BackgroundColor3 = on and C.accentBg or C.card2
   b.btn.TextColor3 = on and C.accent or C.sub
  end
 end
 for i, opt in ipairs(options) do
  local val = tostring(opt)
  local b = new('TextButton', holder, {BackgroundColor3 = C.card2, AutoButtonColor = false, Text = val,
   Font = FONT_M, TextSize = 12, TextColor3 = C.sub, BorderSizePixel = 0, LayoutOrder = i})
  corner(b, 6)
  table.insert(buttons, {btn = b, val = val})
  hook(b.MouseButton1Click, function()
   if set(opt) ~= false then paint() end
  end)
 end
 paint()
 return f
end

-- HĂ ng cĂ³ nĂºt báº¥m bĂªn pháº£i.
local function actionRow(title, desc, btnText, fn, danger)
 local f = row(44)
 rowTitle(f, title, desc, 96)
 local b = button(f, btnText, 80, 26, fn, {bg = danger and C.dangerBg or C.card2,
  color = danger and C.danger or C.text})
 b.AnchorPoint = Vector2.new(1, .5)
 b.Position = UDim2.new(1, -12, .5, 0)
 return f
end

-- --------------------------------------------------------------- modals ----
local function closeModal()
 for _, c in ipairs(modalHandlers) do pcall(function() c:Disconnect() end) end
 table.clear(modalHandlers)
 if modal then modal:Destroy(); modal = nil end
end
local function openModal(w, h)
 closeModal()
 modal = new('TextButton', main, {Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0),
  BackgroundTransparency = .45, Text = '', AutoButtonColor = false, BorderSizePixel = 0, ZIndex = 50})
 corner(modal, 12)
 local card = new('Frame', modal, {AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5),
  Size = UDim2.fromOffset(w, h), BackgroundColor3 = C.card, BorderSizePixel = 0})
 corner(card, 10)
 stroke(card, C.line, 1)
 return card
end
local function confirmAction(title, desc, fn, okText)
 local card = openModal(300, 148)
 label(card, title, 15, C.text, true, {Position = UDim2.fromOffset(16, 14), Size = UDim2.new(1, -32, 0, 20)})
 label(card, desc, 12, C.sub, false, {Position = UDim2.fromOffset(16, 42), Size = UDim2.new(1, -32, 0, 44),
  TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top, TextTruncate = Enum.TextTruncate.None})
 local no = button(card, 'Cancel', 126, 30, closeModal, {list = modalHandlers})
 no.Position = UDim2.new(0, 16, 1, -46)
 local yes = button(card, okText or 'Confirm', 126, 30, function() closeModal(); fn() end,
  {list = modalHandlers, bg = C.dangerBg, color = C.danger})
 yes.Position = UDim2.new(1, -142, 1, -46)
end
local function dbgErrorsText()
 if #dbg.errors == 0 then
  return 'No errors captured yet.\n\nRecorded here: errors thrown by game-script controls (toggle / slider / dropdown / button callbacks), '
   .. 'script errors printed to the executor console (when "Capture console errors" is on), and anything a script reports with UI.reportError(name, err).'
 end
 local out = {'Captured errors: ' .. #dbg.errors .. ' (newest first)', ''}
 for i = #dbg.errors, 1, -1 do
  local e = dbg.errors[i]
  out[#out + 1] = '[' .. e.when .. '][' .. e.source .. '] ' .. e.text
  out[#out + 1] = ''
 end
 return table.concat(out, '\n')
end
local function dbgFeaturesText()
 local out, bad = {}, 0
 for _, e in ipairs(UI.FeatureControls) do
  local v = e.kind == 'button' and '' or ('  value=' .. tostring(e.value))
  local line = '[' .. tostring(e.tab) .. '] ' .. tostring(e.name) .. '  (' .. e.kind .. ')' .. v .. '  calls=' .. tostring(e.calls or 0)
  if e.lastError then bad = bad + 1; line = line .. '\n    LAST ERROR: ' .. tostring(e.lastError):sub(1, 300) end
  out[#out + 1] = line
 end
 local head = 'Game-script controls: ' .. #UI.FeatureControls .. ' | with errors: ' .. bad
  .. '\nSaved file: ' .. tostring(UI.featureFile()) .. '\n'
 if #out == 0 then return head .. '\nNo controls registered by a game script yet.' end
 return head .. '\n' .. table.concat(out, '\n')
end
local function dbgGameText()
 local d = UI.peekDebug()
 if not d then return 'Debug V2 scan data: none (Debug is OFF).' end
 local ok, report = pcall(d.GetReport)
 return ok and tostring(report) or ('GetReport failed: ' .. tostring(report))
end
local function dbgSelfTest(done)
 task.spawn(function()
  local lines = {}
  local function add(name, ok, detail)
   local tag = ok == true and 'OK     ' or (ok == 'missing' and 'MISSING' or 'FAIL   ')
   lines[#lines + 1] = '[' .. tag .. '] ' .. name .. (detail and (' - ' .. tostring(detail)) or '')
  end
  local function test(name, fn)
   local ok, a, b = pcall(fn)
   if not ok then add(name, false, a) else add(name, a, b) end
  end
  local function fn_(f) return type(f) == 'function' end
  test('Bridge game entry', function() local e = globalEnv.RUMScript_BridgeEntry; return e ~= nil, e or 'none (UI was not started by the Bridge)' end)
  test('Last game-script error (Bridge)', function() local e = globalEnv.RUMScript_BridgeError; return e == nil, e and tostring(e):sub(1, 160) or 'none' end)
  test('Roblox client', function() return true, (capability.studio and 'Studio' or 'client') .. ' | PlaceId ' .. tostring(game.PlaceId) end)
  test('Character / Humanoid', function() return getHumanoid() ~= nil, getHumanoid() and 'found' or 'no character yet' end)
  test('Camera', function() return workspace.CurrentCamera ~= nil end)
  test('HttpGet', function() return fn_(game.HttpGet) or 'missing' end)
  test('request / http_request', function()
   return (fn_(request) or fn_(http_request) or (syn and fn_(syn.request))) and true or 'missing'
  end)
  test('Server rumscript.com', function()
   local body = game:HttpGet('https://rumscript.com/resolve_public.php?placeId=' .. tostring(game.PlaceId))
   return type(body) == 'string' and #body > 0, #tostring(body) .. ' bytes: ' .. tostring(body):sub(1, 80)
  end)
  test('Online translation', function()
   local body = game:HttpGet('https://translate.googleapis.com/translate_a/single?client=gtx&sl=en&tl=vi&dt=t&q=hello')
   local data = HttpService:JSONDecode(body)
   return type(data[1][1][1]) == 'string', 'hello -> ' .. tostring(data[1][1][1])
  end)
  test('File save / load', function()
   if not capability.save then return 'missing' end
   local f = 'RUMScript_selftest.tmp'
   writefile(f, 'ok')
   local same = readfile(f) == 'ok'
   if capability.delete then pcall(delfile, f) end
   return same, 'delete ' .. (capability.delete and 'supported' or 'not supported')
  end)
  test('Image API (getcustomasset)', function()
   return (fn_(getcustomasset) or fn_(getsynasset)) and true or 'missing',
    'logo ' .. (assets.logo ~= '' and 'loaded' or 'not loaded') .. ', chibi ' .. (assets.chibi ~= '' and 'loaded' or 'not loaded')
  end)
  test('Clipboard', function() return capability.clipboard or 'missing' end)
  test('queue_on_teleport (Auto Execute)', function() return getQueueFn() ~= nil or 'missing' end)
  test('Auto Execute script source', function() return resumeBody() ~= nil, resumeBody() and 'found' or 'NOT found (run through the Bridge)' end)
  test('setfpscap (FPS cap)', function() return capability.fps or 'missing' end)
  test('gethui', function() return fn_(gethui) or 'missing' end)
  test('VirtualUser (Anti AFK)', function() return game:GetService('VirtualUser') ~= nil end)
  test('Settings file', function()
   if not (capability.save and fn_(isfile)) then return 'missing' end
   return isfile(CONFIG.SAVE_FILE), CONFIG.SAVE_FILE
  end)
  test('Game-feature file', function()
   if not (capability.save and fn_(isfile)) then return 'missing' end
   return isfile(UI.featureFile()), UI.featureFile()
  end)
  test('Key cache (Bridge)', function()
   if not (capability.save and fn_(isfile)) then return 'missing' end
   return isfile('RUMScript_Bridge_Key.json')
  end)
  test('Translation cache', function() return TR.failures < 5, 'failures ' .. TR.failures .. ', cached ' .. (function() local n = 0 for _ in pairs(TR.cache) do n = n + 1 end return n end)() end)
  done(table.concat(lines, '\n'))
 end)
end

local debugCard
local function showDebug(startTab)
 local card = openModal(584, 384)
 debugCard = card
 label(card, 'Debug', 15, C.text, true, {Position = UDim2.fromOffset(16, 8), Size = UDim2.new(1, -32, 0, 20)})
 local names = {'All', 'Summary', 'Actions', 'Remotes', 'UI', 'State', 'Conflicts', 'Console', 'Errors', 'Features', 'Self-test', 'Report'}
 local cur = (type(startTab) == 'string' and table.find(names, startTab)) and startTab or 'All'
 local selfText
 local tabBtns = {}
 local function v2(fnName)
  local d = UI.peekDebug()
  if not d then
   return 'Debug is OFF. Turn on Settings > Debug to start scanning remotes, UI, state and errors.'
  end
  local ok, r = pcall(d[fnName])
  return ok and tostring(r) or ('error: ' .. tostring(r))
 end
 local sf = new('ScrollingFrame', card, {Position = UDim2.fromOffset(16, 94), Size = UDim2.new(1, -32, 1, -142),
  BackgroundColor3 = C.bg, BorderSizePixel = 0, ScrollBarThickness = 4, ScrollBarImageColor3 = C.off,
  CanvasSize = UDim2.fromOffset(0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y})
 corner(sf, 6)
 new('UIPadding', sf, {PaddingLeft = UDim.new(0, 8), PaddingTop = UDim.new(0, 6), PaddingRight = UDim.new(0, 8), PaddingBottom = UDim.new(0, 6)})
 local box = new('TextBox', sf, {Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
  BackgroundTransparency = 1, Text = '', Font = Enum.Font.Code, TextSize = 11, TextColor3 = C.text,
  TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, TextWrapped = true,
  MultiLine = true, ClearTextOnFocus = false, TextEditable = false})
 local actBtn, filterBtn, clearRemBtn
 local boxFocused = false
 hook(box.Focused, function() boxFocused = true end, modalHandlers)
 hook(box.FocusLost, function() boxFocused = false end, modalHandlers)
 local contentFor
 local function allText()
  local parts = {}
  for _, n in ipairs(names) do
   if n ~= 'All' and not (n == 'Self-test' and not selfText) then
    parts[#parts + 1] = '===== ' .. string.upper(n) .. ' =====\n' .. tostring(contentFor(n))
   end
  end
  parts[#parts + 1] = '===== GAME =====\n' .. tostring(dbgGameText())
  return table.concat(parts, '\n\n')
 end
 local function content() return contentFor(cur) end
 function contentFor(tabName)
  if tabName == 'All' then return allText()
  elseif tabName == 'Summary' then return v2('SummaryText')
  elseif tabName == 'Actions' then return v2('ActionsText')
  elseif tabName == 'Remotes' then return v2('RemotesText')
  elseif tabName == 'UI' then return v2('UiText')
  elseif tabName == 'State' then return v2('StateText')
  elseif tabName == 'Conflicts' then return v2('ConflictsText')
  elseif tabName == 'Console' then return v2('ConsoleText')
  elseif tabName == 'Errors' then return dbgErrorsText()
  elseif tabName == 'Features' then return dbgFeaturesText()
  elseif tabName == 'Report' then return makeReport()
  end
  return selfText or 'Press Run to test this executor and the hub (network, files, clipboard, auto execute...).'
 end
 local function isRemoteOn()
  local d = UI.peekDebug()
  return d ~= nil and d.remote ~= nil and d.remote.hooked == true and d.remote.enabled == true
 end
 local function actionLabel()
  if cur == 'Summary' or cur == 'All' then return 'Export'
  elseif cur == 'Actions' or cur == 'Console' or cur == 'Errors' then return 'Clear'
  elseif cur == 'Remotes' then return isRemoteOn() and 'Scan: ON' or 'Scan: OFF'
  elseif cur == 'UI' then return 'Scan UI'
  elseif cur == 'State' then return 'Snapshot'
  elseif cur == 'Self-test' then return 'Run'
  end
  return nil
 end
 local function filterLabel()
  local d = UI.peekDebug()
  local f = d and d.remote and d.remote.filterOrigin or 'all'
  if f == 'game' then return 'Filter: Game'
  elseif f == 'executor' then return 'Filter: Exec'
  end
  return 'Filter: All'
 end
 local function paint(keepScroll)
  for name, b in pairs(tabBtns) do
   local on = name == cur
   b.BackgroundColor3 = on and C.accentBg or C.card2
   b.TextColor3 = on and C.accent or C.text
  end
  local txt = content()
  if box.Text ~= txt then box.Text = txt end
  if not keepScroll then sf.CanvasPosition = Vector2.new(0, 0) end
  if actBtn then
   local l = actionLabel()
   actBtn.Visible = l ~= nil
   if l then
    actBtn.Text = L(l)
    local highlight = (cur == 'Remotes' and isRemoteOn())
    actBtn.BackgroundColor3 = highlight and C.accentBg or C.card2
    actBtn.TextColor3 = highlight and C.accent or C.text
   end
  end
  if filterBtn then
   filterBtn.Visible = (cur == 'Remotes')
   if filterBtn.Visible then filterBtn.Text = L(filterLabel()) end
  end
  if clearRemBtn then
   clearRemBtn.Visible = (cur == 'Remotes')
  end
 end
 for i, name in ipairs(names) do
  local row_, col = (i <= 6) and 0 or 1, (i <= 6) and (i - 1) or (i - 7)
  local b = button(card, name, 86, 24, function() cur = name; paint() end, {
   list = modalHandlers, size = 11,
   getBg = function() return (name == cur) and C.accentBg or C.card2 end,
  })
  b.Position = UDim2.fromOffset(16 + col * 92, 32 + row_ * 28)
  tabBtns[name] = b
 end
 local bl = button(card, 'Refresh', 68, 28, function() paint() end, {list = modalHandlers})
 bl.Position = UDim2.new(0, 16, 1, -40)
 local bc = button(card, 'Copy', 56, 28, function()
  local cb = type(setclipboard) == 'function' and setclipboard or type(toclipboard) == 'function' and toclipboard or nil
  if cb then
   local ok = pcall(function() cb(box.Text) end)
   if ok then say('Copied') else say('Copy failed', true) end
  else say('Clipboard is not supported by this executor', true) end
 end, {list = modalHandlers})
 bc.Position = UDim2.new(0, 90, 1, -40)
 local ba = button(card, 'Copy all', 68, 28, function()
  local cb = type(setclipboard) == 'function' and setclipboard or type(toclipboard) == 'function' and toclipboard or nil
  if not cb then say('Clipboard is not supported by this executor', true) return end
  local text = allText()
  local ok = pcall(function() cb(text) end)
  say(ok and 'Report copied' or 'Copy failed', not ok)
 end, {list = modalHandlers})
 ba.Position = UDim2.new(0, 152, 1, -40)
 actBtn = button(card, 'Run', 96, 28, function()
  if cur == 'Errors' then dbg.errors = {}; paint(); return end
  if cur == 'Self-test' then
   selfText = 'Running...'
   paint()
   dbgSelfTest(function(text)
    selfText = text
    if aliveUI and box.Parent and cur == 'Self-test' then paint() end
   end)
   return
  end
  if cur == 'Remotes' then
   if not settings.debugOn then
    local okDbg, errDbg = UI.setDebug(true)
    if not okDbg then say(tostring(errDbg), true); return end
   end
   local d = UI.getDebug()
   if d and d.Remotes then
    if isRemoteOn() then
     d.Remotes.Stop()
     say(L('Remote Scanner') .. ' Â· ' .. L('OFF'))
    else
     local ok, err = d.Remotes.Start()
     if not ok then say(tostring(err), true) else say(L('Remote Scanner') .. ' Â· ' .. L('ON')) end
    end
   end
   if UI._syncDebugToggles then UI._syncDebugToggles() end
   paint()
   return
  end
  local d = UI.peekDebug()
  if not d then say('Turn Debug on first (Settings > Debug)', true); return end
  if cur == 'Summary' or cur == 'All' then
   local ok, msg = d.Export()
   say(ok and ('Saved ' .. tostring(msg)) or ('Export failed: ' .. tostring(msg)), not ok)
  elseif cur == 'Actions' or cur == 'Console' then
   if cur == 'Console' then d.console = {} else d.Clear() end
  elseif cur == 'UI' then d.lastButtons = d.ScanButtons()
  elseif cur == 'State' then d.baseline = d.Snapshot('baseline'); d.StartWatchers()
  end
  paint()
 end, {
  list = modalHandlers,
  getBg = function() return (cur == 'Remotes' and isRemoteOn()) and C.accentBg or C.card2 end,
 })
 actBtn.Position = UDim2.new(0, 226, 1, -40)
 filterBtn = button(card, 'Filter: All', 92, 28, function()
  local d = UI.peekDebug()
  if not d or not d.Remotes then say('Turn Debug on first (Settings > Debug)', true); return end
  local f = d.remote.filterOrigin or 'all'
  local nxt = (f == 'all') and 'game' or ((f == 'game') and 'executor' or 'all')
  d.Remotes.SetFilter(nxt)
  paint()
 end, {list = modalHandlers, size = 11})
 filterBtn.Position = UDim2.new(0, 328, 1, -40)
 clearRemBtn = button(card, 'Clear', 62, 28, function()
  local d = UI.peekDebug()
  if d and d.Remotes then d.Remotes.Clear() end
  paint()
 end, {list = modalHandlers, size = 11})
 clearRemBtn.Position = UDim2.new(0, 426, 1, -40)
 local bx = button(card, 'Close', 64, 28, closeModal, {list = modalHandlers})
 bx.Position = UDim2.new(1, -80, 1, -40)
 paint()
 -- Live refresh nháº¹ má»—i 0.8s cho cĂ¡c tab realtime (táº¡m dá»«ng khi Ä‘ang bĂ´i Ä‘en copy)
 local liveTabs = {Remotes = true, Actions = true, Console = true, State = true, Conflicts = true, Summary = true}
 task.spawn(function()
  while aliveUI and debugCard == card and card.Parent do
   task.wait(0.8)
   if not (aliveUI and debugCard == card and card.Parent) then break end
   if not boxFocused and liveTabs[cur] then pcall(paint, true) end
  end
 end)
end
UI.showDebug = showDebug

-- Debug master switch: OFF by default. ON starts scanning (remotes, UI, state, console, actions); OFF pauses it.
function UI.setDebug(on)
 on = on == true
 if not on then
  settings.debugOn = false
  local d = UI.peekDebug()
  if d then
   d.paused = true
   pcall(function() d.Remotes.Stop() end)
  end
  return true
 end
 local d = UI.getDebug()
 if not d then return false, 'Debug V2 could not be loaded (see F9)' end
 settings.debugOn = true
 d.paused = false
 if not d._uiHooked then
  d._uiHooked = true
  -- One Debug window only: F8 / Open / Toggle all use the window in Settings > Debug.
  d.Open = function()
   if UI.isMinimized then UI.setMinimized(false) end
   showDebug()
   return true
  end
  d.Close = function() closeModal(); return true end
  d.Toggle = function()
   if debugCard and debugCard.Parent and modal then return d.Close() end
   return d.Open()
  end
  d.AddProvider('RUM', function()
   local hum = getHumanoid()
   return {fly = settings.fly, infJump = settings.infJump, noclip = settings.noclip, antiAFK = settings.antiAFK, fullbright = settings.fullbright,
    clickTP = settings.clickTP, graphics = settings.graphics, fpsCap = settings.fpsCap, gravity = workspace.Gravity,
    walkSpeed = hum and hum.WalkSpeed or 'n/a', jumpPower = hum and (hum.UseJumpPower and hum.JumpPower or hum.JumpHeight) or 'n/a'}
  end)
 end
 d.StartWatchers()
 pcall(function() d.baseline = d.Snapshot('baseline') end)
 pcall(function() d.lastButtons = d.ScanButtons() end)
 -- Lá»›p 1.3: KhĂ´ng tá»± Ä‘á»™ng hook __namecall khi báº­t Debug; ngÆ°á»i dĂ¹ng tá»± báº­t tay trong tab Remotes náº¿u cáº§n
 d.Log('INFO', 'Debug', 'Scanning started. Remote scanner stays OFF by default (Safe Mode).')
 say('Debug ON: scanning UI, state and errors (remote hook stays OFF)')
 return true
end
function UI.reportError(name, err) dbgAdd(tostring(name or 'script'), err) end

local function playerPicker()
 local card = openModal(300, 300)
 label(card, 'Select player', 15, C.text, true, {Position = UDim2.fromOffset(16, 12), Size = UDim2.new(1, -32, 0, 20)})
 local sf = new('ScrollingFrame', card, {Position = UDim2.fromOffset(12, 42), Size = UDim2.new(1, -24, 1, -92),
  BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = C.off,
  CanvasSize = UDim2.fromOffset(0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y})
 new('UIListLayout', sf, {Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder})
 local n = 0
 for _, pl in ipairs(Players:GetPlayers()) do
  if pl ~= player then
   n = n + 1
   button(sf, pl.DisplayName .. ' (@' .. pl.Name .. ')', 252, 30, function()
    closeModal()
    local ok, msg = extras.teleportTo(pl)
    if ok then say('Teleported to ' .. pl.DisplayName) else say(msg, true) end
   end, {list = modalHandlers})
  end
 end
 if n == 0 then
  label(sf, 'No other players in this server', 12, C.sub, false, {Size = UDim2.new(1, 0, 0, 24)})
 end
 local bx = button(card, 'Close', 80, 28, closeModal, {list = modalHandlers})
 bx.Position = UDim2.new(1, -96, 1, -40)
end

-- ---------------------------------------------------------------- pages ----
local pages = {}

-- Games list synced from the Key Hub (the same data the Bridge uses to pick a script).
-- current game : resolve_public.php?placeId=...  -> {supported, s, name}
-- game list    : games_public.php -> {"games":[{"name":"...","placeId":123,"note":"..."}]}
-- If games_public.php is missing or fails, UI.SupportedGames below is used instead.
UI.RESOLVE_URL = 'https://rumscript.com/resolve_public.php'
UI.GAMES_URL = 'https://rumscript.com/games_public.php'
local remote = {games = nil, current = nil, loading = false, at = 0}
local function fetchRemoteGames()
 if remote.loading or (remote.at > 0 and os.clock() - remote.at < 300) then return end
 remote.loading = true
 task.spawn(function()
  pcall(function()
   local body = game:HttpGet(UI.RESOLVE_URL .. '?placeId=' .. HttpService:UrlEncode(tostring(game.PlaceId)))
   local data = HttpService:JSONDecode(body)
   if type(data) == 'table' then remote.current = data end
  end)
  pcall(function()
   local body = game:HttpGet(UI.GAMES_URL)
   local data = HttpService:JSONDecode(body)
   local list = type(data) == 'table' and (data.games or data) or nil
   if type(list) == 'table' then
    local out = {}
    for _, g in ipairs(list) do
     if type(g) == 'table' and (g.name or g.title) then
      local pid = tonumber(g.placeId or g.place_id or g.PlaceId)
      table.insert(out, {name = tostring(g.name or g.title), placeId = pid,
       note = g.note or (pid and ('PlaceId ' .. tostring(pid)) or nil)})
     end
    end
    if #out > 0 then remote.games = out end
   end
  end)
  remote.loading = false
  remote.at = os.clock()
  if aliveUI and currentPage == 'Home' and pageHost and pageHost.Parent then UI.show('Home') end
 end)
end
local PAGE_TITLES = {Home = 'Home', Player = 'Player', Settings = 'Settings'}

local function settingToggle(title, desc, key)
 return toggleRow(title, desc, function() return settings[key] == true end,
  function(v) return applySetting(key, v) end)
end

function pages.Home()
 -- The chibi sits inside the card with its hands resting on the bottom edge.
 local CHIBI, HERO_H = 112, 104
 local hero = row(HERO_H)
 stroke(hero, C.accent, 1, .55)
 label(hero, 'Welcome to', 12, C.sub, false, {Position = UDim2.fromOffset(16, 14), Size = UDim2.new(1, -150, 0, 16)})
 label(hero, '<font color="#ECECF0">RUM</font><font color="#84E238">Script</font>', 28, C.text, true,
  {Position = UDim2.fromOffset(16, 34), Size = UDim2.new(1, -150, 0, 36), RichText = true})
 label(hero, 'A clean, modern script hub for Roblox.', 11, C.sub, false, {Position = UDim2.fromOffset(16, 74), Size = UDim2.new(1, -150, 0, 16)})
 if assets.chibi ~= '' then
  new('ImageLabel', hero, {Position = UDim2.new(1, -CHIBI - 14, 0, math.floor(HERO_H + 4 - CHIBI * .895)),
   Size = UDim2.fromOffset(CHIBI, CHIBI), BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Fit,
   Image = assets.chibi, ZIndex = 3})
 end
 local bridgeErr = globalEnv.RUMScript_BridgeError
 if bridgeErr then
  section('Game script error')
  local ef = row(76)
  stroke(ef, C.danger, 1, .5)
  label(ef, 'The game script failed to run', 13, C.danger, true, {Position = UDim2.fromOffset(12, 8), Size = UDim2.new(1, -110, 0, 18)})
  label(ef, tostring(bridgeErr):sub(1, 240), 11, C.sub, false, {Position = UDim2.fromOffset(12, 28), Size = UDim2.new(1, -110, 0, 42),
   TextWrapped = true, TextYAlignment = Enum.TextYAlignment.Top, TextTruncate = Enum.TextTruncate.None})
  local cb = button(ef, 'Copy', 70, 26, function()
   local c = type(setclipboard) == 'function' and setclipboard or type(toclipboard) == 'function' and toclipboard or nil
   if c then pcall(function() c(tostring(bridgeErr)) end); say('Copied') else say('Clipboard is not supported by this executor', true) end
  end)
  cb.AnchorPoint = Vector2.new(1, .5); cb.Position = UDim2.new(1, -12, .5, 0)
 end
 section('Language')
 segmentRow('Interface language', {'English', 'Tiáº¿ng Viá»‡t'},
  function() return settings.lang == 'vi' and 'Tiáº¿ng Viá»‡t' or 'English' end,
  function(v)
   settings.lang = (v == 'Tiáº¿ng Viá»‡t') and 'vi' or 'en'
   if settings.lang == 'vi' then pcall(UI.trReset) end
   pcall(function() if capability.save then writefile('RUMScript_Bridge_Lang.txt', settings.lang) end end)
   queueSave()
   task.defer(UI.relang)
   return true
  end, 2)
 fetchRemoteGames()
 if remote.current then
  local c = remote.current
  local f = row(44)
  if c.supported == false then
   rowTitle(f, 'Current game', 'This game is not supported yet', 12)
  else
   rowTitle(f, tostring(c.name or ('PlaceId ' .. tostring(game.PlaceId))), 'Current game', 90)
   label(f, 'Supported', 11, C.accent, true, {AnchorPoint = Vector2.new(1, .5), Position = UDim2.new(1, -12, .5, 0),
    Size = UDim2.fromOffset(80, 18), TextXAlignment = Enum.TextXAlignment.Right})
  end
 end
 local games = remote.games or UI.SupportedGames or {}
 if #games > 0 then
  section('Supported games')
  for _, g in ipairs(games) do
   local f = row(44)
   local current = g.placeId ~= nil and game.PlaceId == g.placeId
   rowTitle(f, g.name, g.note, current and 90 or 12)
   if current then
    label(f, 'You are here', 11, C.accent, true, {AnchorPoint = Vector2.new(1, .5), Position = UDim2.new(1, -12, .5, 0),
     Size = UDim2.fromOffset(80, 18), TextXAlignment = Enum.TextXAlignment.Right})
   end
  end
 end
end

function pages.Player()
 heading('Player', 'The game may override these values')
 section('Walk speed')
 settingToggle('Enable speed', nil, 'speedEnabled')
 sliderRow('Speed', 0, 100, 1, function() return settings.speed end,
  function(v) applySetting('speed', v) end)
 section('Jump')
 settingToggle('Enable jump', nil, 'jumpEnabled')
 sliderRow('Jump power', 0, 150, 5, function() return settings.jump end,
  function(v) applySetting('jump', v) end)
 settingToggle('Infinite Jump', 'Jump repeatedly in mid-air', 'infJump')
 section('Flight')
 settingToggle('Fly', 'PC: Space = up, Ctrl = down', 'fly')
 sliderRow('Fly speed', 10, 200, 5, function() return settings.flySpeed end,
  function(v) applySetting('flySpeed', v) end)
 section('Gravity')
 sliderRow('Gravity (default 196)', 0, 400, 4, function() return settings.gravity end,
  function(v) applySetting('gravity', v) end)
 section('Teleport')
 settingToggle('Click Teleport', 'Hold Ctrl and click (PC only)', 'clickTP')
 actionRow('Teleport to player', 'Pick someone in this server', 'Select', playerPicker)
 actionRow('Reset character', 'Kill and respawn your character', 'Reset', function()
  local ok, msg = extras.resetCharacter()
  if ok then say('Character reset') else say(msg, true) end
 end)
 section('Other')
 settingToggle('Noclip', 'Walk through objects (game-dependent)', 'noclip')
end

function pages.Settings()
 heading('Settings', 'Performance, connection and configuration')
 section('Configuration')
 settingToggle('Auto Save', 'Save settings to a file', 'autoSave')
 settingToggle('Notifications', 'Show small messages at the bottom of the window', 'notifications')
 actionRow('Delete saved data', 'Delete the settings file, keep this session', 'Delete', function()
  confirmAction('Delete saved settings?', 'Delete the settings file in the executor. This session is unchanged.', function()
   if not capability.delete then say('This executor cannot delete files', true); return end
   local ok, err = pcall(function() delfile(CONFIG.SAVE_FILE) end)
   pcall(function() if isfile(UI.featureFile()) then delfile(UI.featureFile()) end end)
   if ok then
    saveRevision = saveRevision + 1
    pauseAfterDelete = true
    status('Auto Save', 'Local file deleted')
    say('Saved settings deleted')
   else say('Delete failed: ' .. tostring(err), true) end
  end, 'Delete')
 end, true)
 actionRow('Reset all', 'Restore every option to default', 'Reset', function()
  confirmAction('Reset all?', 'Restore all RUM Script settings to default.', function()
   pcall(UI.setDebug, false)
   for k, v in pairs(defaults) do settings[k] = v end
   settings.autoSave = capability.save
   Safe.enabled = settings.safeMode ~= false; Safe.autoRest = settings.autoRest ~= false; Safe.startTime = os.clock()
   restoreCollisions(); applyNoclip(); applyAntiAFK(); applyMovement('Reset')
   applyGraphics(); applyFPSCap('Default'); applyAutoReconnect(); applyAutoExecute(); extras.applyAll()
   if settings.autoSave then writeSettings() end
   UI.show('Settings')
   say('Settings reset')
  end, 'Reset')
 end, true)
 section('Performance')
 settingToggle('Anti Lag', 'Reduce visual effects', 'antiLag')
 segmentRow('Graphics level (High = unchanged, Low = strongest)', {'Low', 'Balanced', 'High'}, function() return settings.graphics end,
  function(v) return applySetting('graphics', v) end, 3)
 settingToggle('Fullbright', 'Bright map, no fog', 'fullbright')
 settingToggle('Show FPS and Ping', 'Shown at the top right of the screen', 'showStats')
 segmentRow('FPS cap', {'Default', '60', '120', 'Unlimited'}, function() return settings.fpsCap end,
  function(v) return applySetting('fpsCap', tostring(v)) end, 4)
 section('Connection')
 settingToggle('Anti AFK', 'Prevents idle kick (error 278)', 'antiAFK')
 settingToggle('Auto Reconnect', 'Rejoin automatically after a disconnect', 'autoReconnect')
 settingToggle('Auto Execute', 'Re-run the script after teleport', 'autoExecute')
 actionRow('Rejoin game', 'Teleport back to this place', 'Rejoin', function()
  confirmAction('Rejoin game?', 'Try to teleport back to the current place.', function()
   local ok, err = pcall(function() TeleportService:Teleport(game.PlaceId, player) end)
   if ok then say('Teleport requested') else say('Rejoin failed: ' .. tostring(err), true) end
  end, 'Rejoin')
 end)
 actionRow('Other server', 'Switch to a random server', 'Hop', function()
  confirmAction('Switch server?', 'Leave this server and join another server of this game.', function()
   say('Looking for a serverâ€¦')
   task.spawn(function()
    local ok, msg = extras.serverHop('random')
    say(msg or (ok and 'Done' or 'Failed'), not ok)
   end)
  end, 'Switch')
 end)
 actionRow('Smallest server', 'Join the emptiest server', 'Hop', function()
  confirmAction('Switch server?', 'Leave this server and join the emptiest one with room.', function()
   say('Looking for a serverâ€¦')
   task.spawn(function()
    local ok, msg = extras.serverHop('small')
    say(msg or (ok and 'Done' or 'Failed'), not ok)
   end)
  end, 'Switch')
 end)
 actionRow('Copy server ID', 'PlaceId and JobId to clipboard', 'Copy', function()
  local ok, msg = extras.copyIds()
  say(msg, not ok)
 end)
 section('Safety')
 settingToggle('Safe Mode', 'Rate limit remotes, human delay, 2s TP cooldown & safe state checks', 'safeMode')
 settingToggle('Auto Rest', 'Pause auto loops 5-10 min after 1 hour (via UI.Safe.CheckRest)', 'autoRest')
 sliderRow('Safe Min Gap (x0.1s)', 1, 30, 1, function() return settings.safeMinGap end,
  function(v) applySetting('safeMinGap', v) end)
 actionRow('Stop All Features', 'Turn off every active game-script toggle immediately', 'Stop All', function()
  local n = UI.StopAllFeatures()
  say('Stopped ' .. tostring(n) .. ' active feature(s)')
 end, true)
 section('Debug')
 local paintDebugToggle, paintRemoteToggle
 local function syncDebugToggles()
  if paintDebugToggle then pcall(paintDebugToggle, true) end
  if paintRemoteToggle then pcall(paintRemoteToggle, true) end
 end
 UI._syncDebugToggles = syncDebugToggles
 _, paintDebugToggle = toggleRow('Debug', 'Off by default. On = scan UI, state and errors (remote hook stays off)',
  function() return settings.debugOn == true end,
  function(v)
   local ok = applySetting('debugOn', v)
   if ok then syncDebugToggles() end
   return ok
  end)
 _, paintRemoteToggle = toggleRow('Remote Scanner', 'Hook __namecall to record FireServer / InvokeServer calls',
  function()
   local d = UI.peekDebug()
   return d ~= nil and d.remote ~= nil and d.remote.hooked == true and d.remote.enabled == true
  end,
  function(v)
   if v then
    if not settings.debugOn then
     local okDbg, errDbg = UI.setDebug(true)
     if not okDbg then say(tostring(errDbg), true); return false end
    end
    local d = UI.getDebug()
    if not d or not d.Remotes then say('Debug V2 unavailable', true); return false end
    local ok, err = d.Remotes.Start()
    if not ok then say(tostring(err), true); return false end
    syncDebugToggles()
    return true
   else
    local d = UI.peekDebug()
    if d and d.Remotes then d.Remotes.Stop() end
    syncDebugToggles()
    return true
   end
  end)
 settingToggle('Capture console errors', 'Record script errors from the executor console', 'debugConsole')
 actionRow('Debug data', #dbg.errors .. ' error(s) captured. View and copy what was collected', 'View', function() showDebug() end)
end

local featChanged
local function runCb(entry, ...)
 if not entry.callback then return true end
 entry.calls = (entry.calls or 0) + 1
 local src = '[' .. tostring(entry.tab) .. '] ' .. tostring(entry.name)
 -- Toggles / buttons / dropdowns run as a Debug V2 action (ActionId, state diff, remotes). Sliders fire too often.
 local d = (settings.debugOn and entry.kind ~= 'slider') and UI.getDebug() or nil
 if d then
  local args = table.pack(...)
  local ok, res = d.Run(src, {quiet = true}, function(_, ...) entry.callback(...) end, table.unpack(args, 1, args.n))
  if not ok then
   entry.lastError = tostring(res)
   dbgAdd(src, res, true)
   say('Error: ' .. tostring(entry.name) .. ' (open Debug > Errors)', true)
  end
  return ok
 end
 local ok, err = xpcall(entry.callback, function(e) return tostring(e) .. '\n' .. debug.traceback('', 2) end, ...)
 if not ok then
  entry.lastError = tostring(err)
  dbgAdd(src, err)
  say('Error: ' .. tostring(entry.name) .. ' (open Debug > Errors)', true)
 end
 return ok
end
local function renderControls(tabName)
 local count = 0
 for _, entry in ipairs(UI.FeatureControls) do
  if entry.tab == tabName then
   count = count + 1
   if entry.kind == 'toggle' then
    toggleRow(entry.name, nil, function() return entry.value == true end, function(v)
     entry.value = v
     featChanged(entry)
     runCb(entry, v)
     return true
    end)
   elseif entry.kind == 'button' then
    actionRow(entry.name, nil, 'Run', function()
     runCb(entry)
    end)
   elseif entry.kind == 'dropdown' then
    segmentRow(entry.name, entry.options or {}, function() return entry.value end, function(v)
     entry.value = v
     featChanged(entry)
     runCb(entry, v)
     return true
    end, 3)
   elseif entry.kind == 'slider' then
    sliderRow(entry.name, entry.min, entry.max, 1, function() return entry.value end, function(v)
     entry.value = v
     featChanged(entry)
     runCb(entry, v)
    end)
   end
  end
 end
 return count
end
local function featurePage(tabName)
 heading(tabName, 'Features of the running game')
 local count = renderControls(tabName)
 if count == 0 then
  local f = row(56)
  label(f, 'No features yet', 13, C.text, true, {Position = UDim2.fromOffset(12, 8), Size = UDim2.new(1, -24, 0, 18)})
  label(f, 'They appear when a game script registers them via UI.AddToggle / AddSlider / AddDropdown / AddButton.', 11, C.sub, false,
   {Position = UDim2.fromOffset(12, 28), Size = UDim2.new(1, -24, 0, 22), TextWrapped = true,
    TextYAlignment = Enum.TextYAlignment.Top, TextTruncate = Enum.TextTruncate.None})
 end
end

local function clearPage()
 UI._syncDebugToggles = nil
 for _, c in ipairs(pageHandlers) do pcall(function() c:Disconnect() end) end
 table.clear(pageHandlers)
 for _, it in ipairs(pageHost:GetChildren()) do
  if not (it:IsA('UIListLayout') or it:IsA('UIPadding')) then it:Destroy() end
 end
 order = 0
end

function UI.isFeatureTab(name)
 for _, t in ipairs(UI.FeatureTabs) do if t == name then return true end end
 return false
end

function UI.show(page)
 currentPage = page
 if not pageHost or not pageHost.Parent then return end
 clearPage()
 if pages[page] then
  pages[page]()
  -- controls that a script registered on a built-in page (e.g. Tab = 'Home') are listed at its end
  local extra = 0
  for _, e in ipairs(UI.FeatureControls) do if e.tab == page then extra = extra + 1 end end
  if extra > 0 then section('Script options'); renderControls(page) end
 elseif UI.isFeatureTab(page) then featurePage(page)
 else currentPage = 'Home'; pages.Home() end
 pageHost.CanvasPosition = Vector2.new(0, 0)
 paintNav()
 if titleLabel then titleLabel.Text = L(PAGE_TITLES[currentPage] or currentPage) end
 status('UI', 'Minimal ' .. currentPage .. ' loaded')
end

function UI.relang()
 if not aliveUI then return end
 pcall(renderNav)
 UI.show(currentPage)
end

-- -------------------------------------------------------------- sidebar ----
function paintNav()
 for name, item in pairs(navButtons) do
  local on = (name == currentPage)
  item.btn.BackgroundColor3 = on and C.accentBg or C.side
  item.btn.BackgroundTransparency = on and .1 or 1
  item.btn.TextColor3 = on and C.accent or C.sub
  item.bar.Visible = on
 end
end
function renderNav()
 if not navHost or not navHost.Parent then return end
 for _, c in ipairs(navBtnHandlers) do pcall(function() c:Disconnect() end) end
 table.clear(navBtnHandlers)
 for _, it in ipairs(navHost:GetChildren()) do
  if not it:IsA('UIListLayout') then it:Destroy() end
 end
 table.clear(navButtons)
 local names = {'Home'}
 for _, t in ipairs(UI.FeatureTabs) do table.insert(names, t) end
 table.insert(names, 'Player')
 table.insert(names, 'Settings')
 for i, name in ipairs(names) do
  local b = new('TextButton', navHost, {Size = UDim2.new(1, 0, 0, 32), BackgroundColor3 = C.side, BackgroundTransparency = 1,
   AutoButtonColor = false, Text = L(PAGE_TITLES[name] or name), Font = FONT_M, TextSize = 13,
   TextColor3 = C.sub, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
   BorderSizePixel = 0, LayoutOrder = i})
  corner(b, 6)
  new('UIPadding', b, {PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 6)})
  local bar = new('Frame', b, {Position = UDim2.fromOffset(-10, 8), Size = UDim2.fromOffset(3, 16),
   BackgroundColor3 = C.accent, BorderSizePixel = 0, Visible = false})
  corner(bar, 2)
  navButtons[name] = {btn = b, bar = bar}
  hook(b.MouseEnter, function()
   if name ~= currentPage then tween(b, .1, {BackgroundColor3 = C.card, BackgroundTransparency = ALPHA}) end
  end, navBtnHandlers)
  hook(b.MouseLeave, function()
   if name ~= currentPage then tween(b, .1, {BackgroundColor3 = C.side, BackgroundTransparency = 1}) end
  end, navBtnHandlers)
  hook(b.MouseButton1Click, function() UI.show(name) end, navBtnHandlers)
 end
 paintNav()
end

-- ------------------------------------------------- feature registry (API) --
-- Saved values of the features that game scripts register (toggle / slider / dropdown).
-- Stored per game in the executor workspace; only used while Auto Save is on.
local featStore = {data = nil, rev = 0}
local function featFile() return 'RUMScript_Features_' .. tostring(game.PlaceId) .. '.json' end
local function featLoad()
 if featStore.data then return featStore.data end
 featStore.data = {}
 pcall(function()
  if capability.save and type(isfile) == 'function' and isfile(featFile()) then
   local data = HttpService:JSONDecode(readfile(featFile()))
   if type(data) == 'table' then featStore.data = data end
  end
 end)
 return featStore.data
end
local function featKey(entry) return entry.kind .. '|' .. entry.tab .. '|' .. entry.name end
local function featSaved(entry)
 if not (capability.save and settings.autoSave) then return nil end
 return featLoad()[featKey(entry)]
end
featChanged = function(entry)
 if not (capability.save and settings.autoSave) then return end
 featLoad()[featKey(entry)] = entry.value
 featStore.rev = featStore.rev + 1
 local mine = featStore.rev
 task.delay(.7, function()
  if mine == featStore.rev then
   pcall(function() writefile(featFile(), HttpService:JSONEncode(featLoad())) end)
  end
 end)
end
UI.featureFile = featFile
-- A control registered again with the same kind / tab / name replaces the old one (no duplicates).
local function registerEntry(entry)
 for i, e in ipairs(UI.FeatureControls) do
  if e.kind == entry.kind and e.tab == entry.tab and e.name == entry.name then
   local wasAdopted = (e._adopted == true)
   UI.FeatureControls[i] = entry
   return true, wasAdopted
  end
 end
 table.insert(UI.FeatureControls, entry)
 return false, false
end

function UI.StopAllFeatures()
 local stopped = 0
 for _, e in ipairs(UI.FeatureControls) do
  if e.kind == 'toggle' and e.value == true then
   e.value = false
   stopped = stopped + 1
   pcall(featChanged, e)
   pcall(runCb, e, false)
  end
 end
 if UI.isFeatureTab(currentPage) then pcall(UI.show, currentPage) end
 return stopped
end
local function ensureFeatureTab(tabName)
 if pages[tabName] then return false end -- built-in page: no extra sidebar tab
 if UI.isFeatureTab(tabName) then return false end
 table.insert(UI.FeatureTabs, tabName)
 return true
end
local pendingNavRefresh, pendingPageRefresh = false, nil
local function onFeatureRegistered(entry)
 local isNew = ensureFeatureTab(entry.tab)
 if isNew and not pendingNavRefresh then
  pendingNavRefresh = true
  task.defer(function()
   pendingNavRefresh = false
   if aliveUI then pcall(renderNav) end
  end)
 end
 if currentPage == entry.tab and pendingPageRefresh ~= entry.tab then
  pendingPageRefresh = entry.tab
  task.defer(function()
   local tab = pendingPageRefresh
   pendingPageRefresh = nil
   if aliveUI and currentPage == tab then UI.show(tab) end
  end)
 end
end
function UI.AddToggle(opts)
 opts = opts or {}
 local entry = {kind = 'toggle', tab = opts.Tab or 'Features', name = opts.Name or 'Toggle',
  value = opts.Default == true, callback = opts.Callback}
 local replaced, wasAdopted = registerEntry(entry)
 local saved = featSaved(entry)
 if type(saved) == 'boolean' then entry.value = saved end
 if entry.value and entry.callback and not (replaced and wasAdopted) then
  task.defer(function() runCb(entry, true) end)
 end
 onFeatureRegistered(entry)
 return entry
end
function UI.AddSlider(opts)
 opts = opts or {}
 local min, max = opts.Min or 0, opts.Max or 100
 local entry = {kind = 'slider', tab = opts.Tab or 'Features', name = opts.Name or 'Slider', min = min, max = max,
  value = math.clamp(opts.Default or min, min, max), callback = opts.Callback}
 registerEntry(entry)
 local saved = featSaved(entry)
 if type(saved) == 'number' then
  entry.value = math.clamp(saved, min, max)
  if entry.callback then task.defer(function() runCb(entry, entry.value) end) end
 end
 onFeatureRegistered(entry)
 return entry
end
function UI.AddDropdown(opts)
 opts = opts or {}
 local options = opts.Options or {}
 local entry = {kind = 'dropdown', tab = opts.Tab or 'Features', name = opts.Name or 'Dropdown',
  options = options, value = opts.Default or options[1], callback = opts.Callback}
 registerEntry(entry)
 local saved = featSaved(entry)
 if saved ~= nil then
  for _, opt in ipairs(options) do
   if tostring(opt) == tostring(saved) then
    entry.value = opt
    if entry.callback then task.defer(function() runCb(entry, opt) end) end
    break
   end
  end
 end
 onFeatureRegistered(entry)
 return entry
end
function UI.AddButton(opts)
 opts = opts or {}
 -- The standalone debug button lives at the end of Settings > Debug; do not duplicate it elsewhere.
 if tostring(opts.Name) == 'Open Debug ALL' then return {kind = 'button', tab = 'Settings', name = 'Open Debug ALL', builtin = true} end
 local entry = {kind = 'button', tab = opts.Tab or 'Features', name = opts.Name or 'Button', callback = opts.Callback}
 registerEntry(entry)
 onFeatureRegistered(entry)
 return entry
end

-- --------------------------------------------------------------- startup ---
local fitScale = 1
local anim = {token = 0, busy = false, home = nil}
local function tw(o, t, props, style, dir)
 pcall(function()
  TweenService:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out), props):Play()
 end)
end
-- small burst of sparks from the centre of the collapsed icon
local function burst(center)
 if not root or not root.Parent then return end
 for i = 1, 8 do
  local ang = (i / 8) * math.pi * 2 + math.random() * .4
  local d = new('Frame', root, {AnchorPoint = Vector2.new(.5, .5), Position = center, Size = UDim2.fromOffset(5, 5),
   BackgroundColor3 = Color3.fromRGB(225, 255, 190), BorderSizePixel = 0, ZIndex = 25})
  corner(d, 3)
  local dist = 30 + math.random() * 14
  tw(d, .5, {Position = UDim2.new(center.X.Scale, center.X.Offset + math.cos(ang) * dist,
   center.Y.Scale, center.Y.Offset + math.sin(ang) * dist), Size = UDim2.fromOffset(1, 1), BackgroundTransparency = 1})
  task.delay(.55, function() pcall(function() d:Destroy() end) end)
 end
end
local function setMinimized(on)
 on = on and true or false
 if not main or not mini or UI.booting then return end
 if UI.isMinimized == on and (main.Visible ~= on) then return end
 UI.isMinimized = on
 anim.token = anim.token + 1
 local tk = anim.token
 local center = mini.Position -- the icon is centre-anchored
 if on then
  anim.home = anim.home or main.Position
  anim.home = main.Position
  anim.busy = true
  tw(main, .26, {Position = center}, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
  tw(scaling, .26, {Scale = .04}, Enum.EasingStyle.Quint, Enum.EasingDirection.In)
  task.delay(.27, function()
   if anim.token ~= tk or not aliveUI then return end
   main.Visible = false
   main.Position = anim.home
   scaling.Scale = fitScale
   anim.busy = false
   mini.Visible = true
   if miniScale then
    miniScale.Scale = .2
    tw(miniScale, .35, {Scale = 1}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
   end
   burst(center)
  end)
 else
  mini.Visible = false
  anim.busy = true
  main.Position = center
  scaling.Scale = .04
  main.Visible = true
  tw(main, .34, {Position = anim.home or UDim2.fromScale(.5, .5)}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
  tw(scaling, .34, {Scale = fitScale}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
  task.delay(.36, function()
   if anim.token ~= tk or not aliveUI then return end
   anim.busy = false
   scaling.Scale = fitScale
  end)
 end
end
UI.setMinimized = setMinimized

local function startNative()
 assert(player, 'LocalPlayer unavailable')
 local parent = Safe.GuiParent()
 assert(parent, 'Gui parent unavailable')
 for _, name in ipairs({'RUMScript_V7', 'RUMScript_V6', 'RUMScript_V5', 'RUMScript_V4', 'RUMScript_Native'}) do
  local old = parent:FindFirstChild(name)
  if old then old:Destroy() end
 end
 root = new('ScreenGui', parent, {Name = Safe.RandomName(), IgnoreGuiInset = false, ResetOnSpawn = false,
  ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 90})

 assets.logo = loadAsset('logo', LOGO_DATA)
 assets.chibi = loadAsset('chibi', CHIBI_DATA)
 imageStatus = assets.logo ~= '' and 'Embedded logo assigned (render unverified)' or 'Embedded logo unavailable; fallback text'
 status('Artwork', 'Logo URI=' .. tostring(assets.logo ~= ''))

 -- Cá»­a sá»• chĂ­nh
 main = new('Frame', root, {Name = 'Window', AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5),
  Size = UDim2.fromOffset(W, H), BackgroundColor3 = C.bg, BackgroundTransparency = ALPHA, BorderSizePixel = 0})
 corner(main, 12)
 stroke(main, C.line, 1)
 scaling = new('UIScale', main, {Scale = 1})

 -- Thanh trĂªn (kĂ©o Ä‘á»ƒ di chuyá»ƒn)
 local bar = new('Frame', main, {Size = UDim2.new(1, 0, 0, 40), BackgroundColor3 = C.side, BackgroundTransparency = 1, BorderSizePixel = 0, Active = true})
 corner(bar, 12)
 new('Frame', main, {Position = UDim2.fromOffset(0, 40), Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = C.line, BorderSizePixel = 0})
 local logo = new('ImageLabel', bar, {Position = UDim2.fromOffset(12, 8), Size = UDim2.fromOffset(24, 24),
  BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Fit, Image = assets.logo})
 UI.logoImage = logo
 if assets.logo == '' then
  label(bar, 'R', 15, C.accent, true, {Position = UDim2.fromOffset(12, 8), Size = UDim2.fromOffset(24, 24),
   TextXAlignment = Enum.TextXAlignment.Center})
 end
 local brand = label(bar, '<font color="#ECECF0">RUM</font><font color="#84E238">Script</font>', 14, C.text, true,
  {Position = UDim2.fromOffset(44, 0), Size = UDim2.fromOffset(100, 40), RichText = true})
 titleLabel = label(bar, 'Home', 12, C.sub, false, {Position = UDim2.fromOffset(142, 0), Size = UDim2.new(1, -250, 1, 0)})
 local bMin = button(bar, 'â€“', 28, 24, function() setMinimized(true) end, {size = 14, list = navHandlers})
 bMin.AnchorPoint = Vector2.new(1, .5); bMin.Position = UDim2.new(1, -56, .5, 0)
 local bClose = button(bar, 'X', 28, 24, function()
  confirmAction('Close RUM Script?', 'Turns off the UI and running features. Run the script again to reopen.', closeNative, 'Close')
 end, {size = 12, color = C.danger, list = navHandlers})
 bClose.AnchorPoint = Vector2.new(1, .5); bClose.Position = UDim2.new(1, -20, .5, 0)

 -- Sidebar
 local side = new('Frame', main, {Position = UDim2.fromOffset(0, 41), Size = UDim2.new(0, 132, 1, -41),
  BackgroundColor3 = C.side, BackgroundTransparency = 1, BorderSizePixel = 0})
 -- Same translucency everywhere: the sidebar has no fill of its own, only a thin divider line.
 new('Frame', main, {Position = UDim2.fromOffset(132, 41), Size = UDim2.new(0, 1, 1, -41), BackgroundColor3 = C.line, BorderSizePixel = 0})
 navHost = new('ScrollingFrame', side, {Position = UDim2.fromOffset(10, 10), Size = UDim2.new(1, -20, 1, -40),
  BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 0, CanvasSize = UDim2.fromOffset(0, 0),
  AutomaticCanvasSize = Enum.AutomaticSize.Y})
 new('UIListLayout', navHost, {Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder})
 label(side, 'rumscript.com', 10, C.off, false, {Position = UDim2.new(0, 14, 1, -24), Size = UDim2.new(1, -28, 0, 14)})

 -- Khu ná»™i dung
 pageHost = new('ScrollingFrame', main, {Position = UDim2.fromOffset(132, 41), Size = UDim2.new(1, -132, 1, -41),
  BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 3, ScrollBarImageColor3 = C.off,
  CanvasSize = UDim2.fromOffset(0, 0), AutomaticCanvasSize = Enum.AutomaticSize.Y})
 new('UIPadding', pageHost, {PaddingLeft = UDim.new(0, 12), PaddingTop = UDim.new(0, 10),
  PaddingRight = UDim.new(0, 14), PaddingBottom = UDim.new(0, 14)})
 new('UIListLayout', pageHost, {Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder})

 -- ThĂ´ng bĂ¡o nhá»
 toastBox = new('Frame', main, {AnchorPoint = Vector2.new(.5, 1), Position = UDim2.new(.5, 66, 1, -10),
  Size = UDim2.fromOffset(280, 30), BackgroundColor3 = C.card2, BorderSizePixel = 0, Visible = false, ZIndex = 40})
 corner(toastBox, 8)
 stroke(toastBox, C.line, 1)
 toastLabel = label(toastBox, '', 12, C.text, false, {Position = UDim2.fromOffset(12, 0), Size = UDim2.new(1, -24, 1, 0), ZIndex = 41})

 -- Logo thu nhá» (khi thu gá»n cá»­a sá»•): kĂ©o Ä‘Æ°á»£c, báº¥m Ä‘á»ƒ má»Ÿ láº¡i
 assets.leaf = loadAsset('leaf', LEAF_DATA)
 local leafImage = assets.leaf ~= '' and assets.leaf or assets.logo
 mini = new('ImageButton', root, {Name = Safe.RandomName(), AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(42, 42),
  Size = UDim2.fromOffset(44, 44), BackgroundTransparency = 1, AutoButtonColor = false, BorderSizePixel = 0,
  Visible = false, ZIndex = 20, Image = ''})
 miniScale = new('UIScale', mini, {Scale = 1})
 -- Soft breathing glow behind the leaf
 for i, cfg in ipairs({{76, .93}, {60, .88}}) do
  local g = new('Frame', mini, {AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(22, 22),
   Size = UDim2.fromOffset(cfg[1], cfg[1]), BackgroundColor3 = C.accent, BackgroundTransparency = cfg[2],
   BorderSizePixel = 0, Active = false, ZIndex = 20})
  corner(g, math.ceil(cfg[1] / 2))
  pcall(function()
   TweenService:Create(g, TweenInfo.new(1.6 + i * .5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true),
    {BackgroundTransparency = math.min(.99, cfg[2] + .06)}):Play()
  end)
 end
 local miniImg = new('ImageLabel', mini, {Position = UDim2.fromOffset(2, 2), Size = UDim2.fromOffset(40, 40),
  BackgroundTransparency = 1, ScaleType = Enum.ScaleType.Fit, Image = leafImage, ZIndex = 22, Active = false})
 UI.miniAvatar = miniImg
 if leafImage == '' then
  label(mini, 'R', 20, C.accent, true, {Size = UDim2.fromScale(1, 1), TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 22})
 end
 -- Little sparks orbiting the leaf
 local sparks = {}
 for i = 1, 3 do
  local size = (i == 1) and 5 or 4
  local d = new('Frame', mini, {AnchorPoint = Vector2.new(.5, .5), Size = UDim2.fromOffset(size, size),
   BackgroundColor3 = Color3.fromRGB(225, 255, 190), BorderSizePixel = 0, Active = false, ZIndex = 23})
  corner(d, 3)
  sparks[i] = {frame = d, speed = (i % 2 == 0) and -1.5 or 1.9, phase = (i - 1) * 2.094, rx = 28 + i * 1.5, ry = 24 + i * 1.2}
 end
 hook(RunService.RenderStepped, function()
  if not mini or not mini.Visible then return end
  local t = os.clock()
  for _, sp in ipairs(sparks) do
   local ang = t * sp.speed + sp.phase
   sp.frame.Position = UDim2.fromOffset(22 + math.cos(ang) * sp.rx, 22 + math.sin(ang) * sp.ry)
   sp.frame.BackgroundTransparency = .25 + .45 * (.5 + .5 * math.sin(t * 2 + sp.phase))
  end
 end, navHandlers)

 -- KĂ©o cá»­a sá»• báº±ng thanh trĂªn
 local dragging, dragStart, dragOrigin
 hook(bar.InputBegan, function(inp)
  if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
   dragging = inp; dragStart = inp.Position; dragOrigin = main.Position
  end
 end, navHandlers)
 hook(UserInputService.InputChanged, function(inp)
  if dragging and (inp == dragging or inp.UserInputType == Enum.UserInputType.MouseMovement) then
   local d = inp.Position - dragStart
   main.Position = UDim2.new(dragOrigin.X.Scale, dragOrigin.X.Offset + d.X, dragOrigin.Y.Scale, dragOrigin.Y.Offset + d.Y)
  end
 end, navHandlers)
 hook(UserInputService.InputEnded, function(inp)
  if dragging and (inp == dragging or inp.UserInputType == Enum.UserInputType.MouseButton1) then dragging = nil end
 end, navHandlers)

 -- KĂ©o logo thu nhá» (khĂ´ng má»Ÿ nháº§m khi kĂ©o)
 local mDrag, mStart, mOrigin, mMoved, mSuppress = nil, nil, nil, false, 0
 hook(mini.InputBegan, function(inp)
  if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
   mDrag = inp; mStart = inp.Position; mOrigin = mini.Position; mMoved = false
  end
 end, navHandlers)
 hook(UserInputService.InputChanged, function(inp)
  if not mDrag then return end
  if inp == mDrag or inp.UserInputType == Enum.UserInputType.MouseMovement then
   local d = inp.Position - mStart
   if math.abs(d.X) + math.abs(d.Y) > 5 then mMoved = true end
   if mMoved then
    local cam = workspace.CurrentCamera
    local v = cam and cam.ViewportSize or Vector2.new(1280, 720)
    mini.Position = UDim2.fromOffset(math.clamp(mOrigin.X.Offset + d.X, 22, math.max(22, v.X - 22)),
     math.clamp(mOrigin.Y.Offset + d.Y, 22, math.max(22, v.Y - 22)))
   end
  end
 end, navHandlers)
 hook(UserInputService.InputEnded, function(inp)
  if not mDrag then return end
  if inp == mDrag or inp.UserInputType == Enum.UserInputType.MouseButton1 then
   if mMoved then mSuppress = os.clock() + .3 end
   mDrag = nil; mStart = nil; mOrigin = nil; mMoved = false
  end
 end, navHandlers)
 hook(mini.MouseButton1Click, function()
  if os.clock() < mSuppress then return end
  setMinimized(false)
 end, navHandlers)


 -- Hiá»‡n FPS / Ping
 local statsLabel = label(root, '', 12, C.text, true, {AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -12, 0, 8),
  Size = UDim2.fromOffset(150, 22), BackgroundTransparency = .25, BackgroundColor3 = C.bg,
  TextXAlignment = Enum.TextXAlignment.Center, Visible = false, ZIndex = 30})
 corner(statsLabel, 6)
 extras.statsHook = function() statsLabel.Visible = settings.showStats == true end
 local frames, lastT = 0, os.clock()
 hook(RunService.RenderStepped, function()
  if not settings.showStats then return end
  frames = frames + 1
  local now = os.clock()
  if now - lastT >= .5 then
   local fps = math.floor(frames / (now - lastT) + .5)
   frames = 0; lastT = now
   local ping = '?'
   local okp, v = pcall(function() return game:GetService('Stats').Network.ServerStatsItem['Data Ping']:GetValue() end)
   if okp and type(v) == 'number' then ping = tostring(math.floor(v + .5))
   else
    local ok2, p = pcall(function() return player:GetNetworkPing() end)
    if ok2 and type(p) == 'number' then ping = tostring(math.floor(p * 1000 + .5)) end
   end
   statsLabel.Text = fps .. ' FPS Â· ' .. ping .. ' ms'
  end
 end, navHandlers)

 -- Console error capture (Debug)
 pcall(function()
  hook(LogService.MessageOut, function(msg, typ)
   if (settings.debugOn or settings.debugConsole) and typ == Enum.MessageType.MessageError then
    dbg.total = dbg.total + 1
    table.insert(dbg.errors, {when = stamp(), source = 'console', text = tostring(msg):sub(1, 700)})
    if #dbg.errors > 200 then table.remove(dbg.errors, 1) end
   end
  end, navHandlers)
 end)

 -- RightShift: áº©n / hiá»‡n
 hook(UserInputService.InputBegan, function(inp, processed)
  if not processed and inp.KeyCode == Enum.KeyCode.RightShift then setMinimized(not UI.isMinimized) end
 end, navHandlers)

 -- Co giĂ£n theo mĂ n hĂ¬nh
 local function fit()
  local cam = workspace.CurrentCamera
  if not cam or not scaling then return end
  local v = cam.ViewportSize
  fitScale = math.max(.45, math.min(1, (v.X - 24) / W, (v.Y - 60) / H))
  if not anim.busy then scaling.Scale = fitScale end
 end
 fit()
 if workspace.CurrentCamera then
  hook(workspace.CurrentCamera:GetPropertyChangedSignal('ViewportSize'), fit, navHandlers)
 end

 renderNav()
 UI.show('Home')

 -- Boot splash, then the window pops open
 UI.booting = true
 main.Visible = false
 pcall(function() -- remove the loader shown by the Bridge while the key was being checked
  for _, host in ipairs({type(gethui) == 'function' and gethui() or nil, game:GetService('CoreGui')}) do
   local ld = host and host:FindFirstChild('RUMScript_Loader')
   if ld then ld:Destroy() end
  end
 end)
 local function openWindow()
  UI.booting = false
  if not aliveUI or not main then return end
  UI.isMinimized = false
  anim.busy = true
  main.Position = UDim2.fromScale(.5, .5)
  scaling.Scale = fitScale * .86
  main.Visible = true
  tw(scaling, .38, {Scale = fitScale}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
  task.delay(.4, function() anim.busy = false; if scaling then scaling.Scale = fitScale end end)
 end
 local splash = new('Frame', root, {Name = 'Splash', AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5),
  Size = UDim2.fromOffset(264, 112), BackgroundColor3 = C.bg, BorderSizePixel = 0, ZIndex = 60})
 corner(splash, 12)
 stroke(splash, C.accent, 1, .55)
 local splashScale = new('UIScale', splash, {Scale = .9})
 if assets.logo ~= '' then
  new('ImageLabel', splash, {Position = UDim2.fromOffset(18, 16), Size = UDim2.fromOffset(40, 40), BackgroundTransparency = 1,
   ScaleType = Enum.ScaleType.Fit, Image = assets.logo, ZIndex = 61})
 else
  label(splash, 'R', 26, C.accent, true, {Position = UDim2.fromOffset(18, 16), Size = UDim2.fromOffset(40, 40),
   TextXAlignment = Enum.TextXAlignment.Center, ZIndex = 61})
 end
 label(splash, '<font color="#ECECF0">RUM</font><font color="#84E238">Script</font>', 18, C.text, true,
  {Position = UDim2.fromOffset(68, 16), Size = UDim2.new(1, -86, 0, 22), RichText = true, ZIndex = 61})
 local splashText = label(splash, 'Loading interfaceâ€¦', 12, C.sub, false,
  {Position = UDim2.fromOffset(68, 40), Size = UDim2.new(1, -86, 0, 16), ZIndex = 61})
 local track = new('Frame', splash, {Position = UDim2.fromOffset(18, 82), Size = UDim2.new(1, -36, 0, 5),
  BackgroundColor3 = C.card2, BorderSizePixel = 0, ZIndex = 61})
 corner(track, 3)
 local fill = new('Frame', track, {Size = UDim2.fromScale(0, 1), BackgroundColor3 = C.accent, BorderSizePixel = 0, ZIndex = 62})
 corner(fill, 3)
 tw(splashScale, .3, {Scale = 1}, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
 task.spawn(function()
  local ok = pcall(function()
   for _, step in ipairs({{'Loading interfaceâ€¦', .4}, {'Loading featuresâ€¦', .78}, {'Ready', 1}}) do
    if not aliveUI then return end
    splashText.Text = L(step[1])
    tw(fill, .24, {Size = UDim2.fromScale(step[2], 1)}, Enum.EasingStyle.Quad)
    task.wait(.26)
   end
   task.wait(.12)
   tw(splashScale, .22, {Scale = .92}, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
   task.wait(.2)
  end)
  pcall(function() splash:Destroy() end)
  openWindow()
 end)

 -- KhĂ´i phá»¥c cĂ¡c chá»©c nÄƒng Ä‘Ă£ lÆ°u
 if settings.antiAFK then
  local armed, why = applyAntiAFK()
  if not armed then
   settings.antiAFK = false
   log('ERROR', 'Anti AFK', 'Saved ON could not arm: ' .. tostring(why))
  end
 end
 settings.fly = false
 pcall(extras.applyAll)
 if settings.antiLag or settings.graphics ~= 'High' then applyGraphics() end
 if settings.fpsCap ~= 'Default' then pcall(applyFPSCap, settings.fpsCap) end
 if settings.autoReconnect then applyAutoReconnect() end
 if settings.autoExecute then
  local armed, why = applyAutoExecute()
  if not armed then
   settings.autoExecute = false
   log('ERROR', 'Auto Execute', 'Saved ON could not arm: ' .. tostring(why))
  end
 end
 hook(player.CharacterAdded, function()
  task.wait(.3)
  if aliveUI then applyMovement('Respawn'); applyNoclip(); if settings.fly then pcall(extras.applyFly) end end
 end, navHandlers)
 globalEnv.RUMScriptNative_Close = closeNative
 print('[RUM Script] UI started.')
end

local ok, err = guarded('Native UI startup', startNative)
if not ok then
 warn('[RUM Script] UI startup failed: ' .. tostring(err))
 pcall(function()
  if root and root.Parent then
   local failure = Instance.new('TextLabel')
   failure.Name = 'RUMScript_Startup_Error'
   failure.Size = UDim2.fromOffset(540, 86)
   failure.Position = UDim2.new(.5, -270, .5, -43)
   failure.BackgroundColor3 = Color3.fromRGB(16, 16, 16)
   failure.TextColor3 = Color3.fromRGB(240, 95, 95)
   failure.TextWrapped = true
   failure.TextSize = 15
   failure.Font = Enum.Font.Code
   failure.Text = 'RUM Script load error (copy F9 log): ' .. tostring(err):sub(1, 350)
   failure.ZIndex = 100
   failure.Parent = root
  end
 end)
end
end -- do

-- Expose UI theo 2 cĂ¡ch: giĂ¡ trá»‹ return (Key Hub "Tá»± Ä‘á»™ng náº¡p UI") vĂ  biáº¿n global.
globalEnv.RUMScript_UI = UI
globalEnv.RUMScript_Safe = Safe
-- Aliases that gameplay scripts look for (locateSharedUI: env.UI / env.RUM_UI).
pcall(function() globalEnv.UI = UI globalEnv.RUM_UI = UI end)
-- A new UI instance replaced the old one: drop stale "already running / stale controls" registries
-- so a re-run of the gameplay script can bind its controls to this UI.
pcall(function()
 for _, k in ipairs({'RUM_V15_UI_REGISTRY', 'RUM_V16_UI_REGISTRY', 'RUM_V17_UI_REGISTRY', 'RUM_V18_UI_REGISTRY'}) do
  local r = globalEnv[k]
  if type(r) == 'table' and r.ui ~= UI then globalEnv[k] = nil end
 end
 local c = globalEnv.RUM_FARM_REWARDS_EVENT
 if type(c) == 'table' and c.alive and type(c.AttachUI) == 'function' then
  task.defer(function() pcall(c.AttachUI, c, UI) end)
 else
  globalEnv.RUM_V18_ACTIVE = nil
 end
end)
return UI
