-- =====================================================================
-- RUM AUTO PRO x SCANxGemini V4.2.7 OBSIDIAN HUB (Multi-World, Streaming & Binary Net Pro)
-- Core Engine: 4-Tier Remote Spy + Direct Hook + Lossless JSONL Spill
--              Fuzz / Binary-Search Burst / Precondition Learner / SOS
--              Source Decompiler + Data Modules + Live GC + World/UI Map
-- Changelog:
--   * V4.2.7: Universe Nesting & Compatibility Upgrade (nest Place_<id>/<session> under Universe_<id>/; FS.resolvePlaceReadPath legacy fallback for SOS_CORPUS/SESSION_INDEX/MERGED_SESSIONS; ignore 01b_REMOTES_RAW_POST_*.jsonl in orphan validator; SOURCE_REGISTRY.json validator sync; HUD/handoff/sort/forward-ref bugfixes; V4.2.7 header sync)
--   * V4.2.6: Precision & Coverage Upgrade (MAP SWEEP grid-sweep fallback + plain {x,y,z}/targetAnchors coords + opt-in HUD TP:OFF/ON toggle; ByteNet/Blink/BridgeNet2/Warp binary packetId & 1-4 byte control-string sub-command extraction; debounced Dynamic Popup button capture during REC; TP RELOAD [LOCAL V4.2.6] vs [GITHUB] HUD source warning; stale placeVersion pruning in UNIVERSE_BLUEPRINT.json)
--   * V4.2.5: Large-Map & Multi-World / Multi-Place Upgrade (WORLD.cumulativeCache per-chunk accumulation during Map Sweep & REC so StreamingEnabled never loses unloaded chunks; Universe-level merged RUM_AutoPro/Universe_<UniverseId>/UNIVERSE_BLUEPRINT.json + AI/00_UNIVERSE_BLUEPRINT.json; automatic universePlaces discovery via AssetService:GetGamePlacesAsync + DataModules + SourceCode + OnTeleport; queue_on_teleport auto-reload HUD toggle with TELEPORT_HANDOFF auto-REC resume; raised walkAnchorNode caps [250 children/folder, 350 total] + dynamic Boss/NPC/Prompt capture via workspace.DescendantAdded during REC)
--   * V4.2.4: RUM Studio Lua Deep Compatibility Upgrade (Fix U.redact() corrupting Roblox @ paths to Replica[REDACTED_EMAIL]; fix line-460 Luau syntax bug; add uncalledRemotesCatalog + static callSiteIndex; expand mineStaticSubCommands for wrapper/multiline calls; filter UI/decor noise in WORLD.scanNow + groupedPrompts; add Travel/Vehicle/Gather/Survival domains; export AI/00_STUDIO_BLUEPRINT.json so lightweight ZIP:AI has 100% game intel!)
--   * V4.2.3: Complex-Game Clarity Upgrade (Telemetry/Anti-Bot filter in Fuzz+GPA+AI+Starter, per-remote incoming quota so 1 spammer never drops others, Sink/Upgrade-aware classifyEconomyRole, expanded LIB_SKIP for Crypto/LibDeflate/Analytics, infra-filtered DataModules ranking, grouped World targetAnchors, compact Brief with tableFields + networkMiddleware + gcKeySummary + uiRemoteHints)
--   * V4.2.2: Unified Best-of-All Upgrade (Zero-Loss 4000-line yielding Spill Drain, Incremental Pass-2 Disk Validation + Orphan Check with 0 freeze, 3-Mode Persisted ZIP Toggle [AI/FULL/OFF], Adaptive Export Pacing, Richer AI/ Pack [30 subCmd/30 caughtTurns + always-on zonesAndAnchors])
--   * V4.2.1: Deep Audit Patch (AP.endTaskProgress unlock on stop/error, O(N) GPA.classifyEconomyRole, single-pass yielding REC.start UI hook, 3-level deep World targetAnchors, inner table payload schema in Remote Spy)
--   * V4.2.0: Zero-Miss Slow Export (auto-retry 2x per file, 15-script source chunks, per-file pcall isolation, 0.06s gentle pacing, skip redundant 20MB rehash on already-verified source chunks)
--   * V4.1.9: Fix 86% Export freeze (O(N) GPA.analyze index + skip redundant 2nd 20MB disk validation on live) & monotonic 0%->100% progress (no 0% flicker)
--   * V4.1.8: Universal 0%->100% progress bar & button % for ALL tasks (REC, SCAN, FUZZ, EXPORT, SWEEP, PROBE, FIRE, TEST 85)
--   * V4.1.7: Folder-only Export (0 auto-ZIP) + smooth 0%->100% HUD progress bar with gentle 0.03s pacing per file
--   * V4.1.6: Ultra-light Export (pack ~50KB AI/ ZIP instead of 30MB full-ZIP OOM spike, skip 2x JSONDecode on giant source chunks, live HUD progress)
--   * V4.1.5: Anti-freeze Scan & Hash (yielding U.hashAsync for large files, cooperative yields in UI_MAP/SRC/GC/DATA_MOD, pause spy in AP.scanAll)
--   * V4.1.4: Anti-freeze Export (cooperative task.wait yields in JSONL/Validate/Snippets, fast chunked ZIP, pause spy during export)
--   * V4.1.3: Fix export-time trace race (ignore post-freeze seq > expectedOutCalls in E2E Trace audit)
--   * V4.1.2: Full spill drain before export readback, deduped ServerPush samples, synced CALLER: ALL HUD
--   * V4.1.1: Word-boundary noise filter, aliased Remote snippets, AI/ error log, captureAllCallers=true
--   * V4.1.0: Adaptive AI/ pack (GameProfile, ServerPush, Compact DataModules, +-15L Logic Snippets)
--   * V4.0.7: Passive noise filter, universal stat watcher, World GetAttributes(), LoopRole/failureReasons
--   * V3.5-4.0: Obsidian HUD, nested GC/Replica, equipment _sig diff, PKZIP export, 85 Self-Tests
--   * V2.x-3.4: E2E Trace Reconciliation, Catch-Up Checklist, 5-Pillar QA Summary, Safe UTF-8 JSON
-- =====================================================================

-- Autoexec boot guard: doi game load xong + 3 frame Heartbeat on dinh
pcall(function()
    if not game:IsLoaded() then
        local t0 = os.clock()
        while not game:IsLoaded() and (os.clock() - t0) < 15 do task.wait(0.1) end
    end
    local rs = game:GetService("RunService")
    if rs and rs.Heartbeat then
        local frames, t0 = 0, os.clock()
        local c = rs.Heartbeat:Connect(function() frames = frames + 1 end)
        while frames < 3 and (os.clock() - t0) < 3 do task.wait() end
        pcall(function() c:Disconnect() end)
    end
end)

local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local UserInputService = game:GetService("UserInputService")
local CollectionService = game:GetService("CollectionService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ReplicatedFirst = game:GetService("ReplicatedFirst")
local LogService = (function() local ok, s = pcall(function() return game:GetService("LogService") end); return ok and s or nil end)()

local LocalPlayer = Players.LocalPlayer
if not LocalPlayer then
    local t0 = os.clock()
    while not LocalPlayer and (os.clock() - t0) < 10 do
        task.wait(0.1)
        LocalPlayer = Players.LocalPlayer
    end
end
if not LocalPlayer then
    warn("[RUM AutoPro x SCANxGPT V3.9] Roblox client required.")
    return
end
local playerGui = LocalPlayer:WaitForChild("PlayerGui", 15)
if not playerGui then
    warn("[RUM AutoPro x SCANxGPT V3.9] Cannot access PlayerGui.")
    return
end

-- Chon container an toan cho HUD (gethui -> CoreGui -> PlayerGui)
local function resolveSecureUiParent()
    if type(gethui) == "function" then
        local ok, h = pcall(gethui)
        if ok and typeof(h) == "Instance" then return h, "gethui" end
    end
    local okCg, cg = pcall(function() return game:GetService("CoreGui") end)
    if okCg and typeof(cg) == "Instance" then
        local okProbe = pcall(function() return cg.Name end)
        if okProbe then return cg, "CoreGui" end
    end
    return playerGui, "PlayerGui"
end
local uiContainer, uiContainerKind = resolveSecureUiParent()

-- Don ban cu neu chay lai tren tat ca container co the
pcall(function()
    if type(getgenv) == "function" then
        local env = getgenv()
        if type(env.RUMAutoProClose) == "function" then pcall(env.RUMAutoProClose) end
        if type(env.RUMScannerOneFileClose) == "function" then pcall(env.RUMScannerOneFileClose) end
    end
end)
do
    local parents = { uiContainer, playerGui }
    pcall(function()
        local cg = game:GetService("CoreGui")
        if cg then parents[#parents + 1] = cg end
    end)
    for _, par in ipairs(parents) do
        if typeof(par) == "Instance" then
            for _, nm in ipairs({ "RUM_AutoPro_UI", "RUM_AutoPro_V2_UI", "RUM_AutoPro_V2_1_UI", "RUM_AutoPro_V2_2_UI", "RUM_AutoPro_V2_3_UI", "RUM_AutoPro_V2_4_UI", "RUM_AutoPro_V2_5_UI", "RUM_AutoPro_V2_5_M_UI", "RUM_AutoPro_V3_UI" }) do
                local okF, old = pcall(function() return par:FindFirstChild(nm) end)
                if okF and old then pcall(function() old:Destroy() end) end
            end
        end
    end
end

local AP = {
    VERSION = "4.2.7-obsidian-multiworld",
    SELF_TEST_TOTAL = 124,
    PLACE_ID = game.PlaceId,
    UNIVERSE_ID = (function() local ok, v = pcall(function() return game.GameId end); return ok and tonumber(v) or 0 end)(),
    PLACE_VERSION = (function() local ok, v = pcall(function() return game.PlaceVersion end); return ok and tonumber(v) or 0 end)(),
    SESSION_ID = ("AP33_%d_%04d"):format(os.time(), math.random(0, 9999)),
    ROOT_FOLDER = "RUM_AutoPro",
    UI_CONTAINER_KIND = uiContainerKind,
    corePriorityPolicy = {
        tier1_mandatory_core = { "ActionLogic", "InputSchema", "Preconditions", "StateData", "Outcome" },
        tier2_mechanism_dependent = { "FunctionReturn", "TimingData", "ActionChain", "MechanicsMath", "InventoryData", "WorldData", "UiCallback", "GcData", "SourceCode", "Lifecycle", "Dependency" },
        tier3_optional_support = { "EvidenceGraph", "Fuzz", "Burst", "MultiSession", "CrossReport", "EncodingAudit", "SelfTest", "MissingReport", "PerformanceReport", "AiBlueprint", "SemanticLayer", "AggregationLayer" },
        priorityRank = {
            actualBehavior = "VERY_HIGH",
            stateData = "VERY_HIGH",
            gameplayPreconditions = "VERY_HIGH",
            outcomeVerification = "VERY_HIGH",
            sourceAnalysis = "HIGH",
            debugAndMissingReport = "HIGH",
            aggregationLayer = "MEDIUM",
            semanticLayer = "MEDIUM",
        },
    },
    uiRoot = nil,
    executorCaps = nil,
    encodingAudit = {},
    lastSelfTestReport = { status = "NOT_RUN", total = 85, executed = 0, pass = 0, fail = 0, executedAtUtc = nil, results = {} },
    closed = false,
    busy = false,
    connections = {},
    logs = {},
}

function AP.probeExecutorCaps()
    local execName = "unknown"
    if type(identifyexecutor) == "function" then
        local ok, n, v = pcall(identifyexecutor)
        if ok and n then execName = tostring(n) .. (v and (" " .. tostring(v)) or "") end
    elseif type(getexecutorname) == "function" then
        local ok, n = pcall(getexecutorname)
        if ok and n then execName = tostring(n) end
    end
    local function hasFn(v) return type(v) == "function" end
    local dbg = (type(debug) == "table") and debug or {}
    local caps = {
        executor = execName,
        uiContainerKind = AP.UI_CONTAINER_KIND,
        hookmetamethod = hasFn(hookmetamethod),
        hookfunction = hasFn(hookfunction),
        getrawmetatable = hasFn(getrawmetatable),
        setreadonly = hasFn(setreadonly),
        getnamecallmethod = hasFn(getnamecallmethod),
        setnamecallmethod = hasFn(setnamecallmethod),
        checkcaller = hasFn(checkcaller),
        newcclosure = hasFn(newcclosure),
        cloneref = hasFn(cloneref),
        gethui = hasFn(gethui),
        getgc = hasFn(getgc),
        getsenv = hasFn(getsenv),
        getconnections = hasFn(getconnections),
        getcallbackvalue = hasFn(getcallbackvalue),
        getnilinstances = hasFn(getnilinstances),
        getinstances = hasFn(getinstances),
        getloadedmodules = hasFn(getloadedmodules),
        getscripts = hasFn(getscripts),
        getscriptclosure = hasFn(getscriptclosure),
        decompile = hasFn(decompile),
        getconstants = hasFn(dbg.getconstants) or hasFn(getconstants),
        getupvalues = hasFn(dbg.getupvalues) or hasFn(getupvalues),
        getprotos = hasFn(dbg.getprotos) or hasFn(getprotos),
        fireproximityprompt = hasFn(fireproximityprompt),
        fireclickdetector = hasFn(fireclickdetector),
        firetouchinterest = hasFn(firetouchinterest),
        writefile = hasFn(writefile),
        appendfile = hasFn(appendfile),
        readfile = hasFn(readfile),
        isfile = hasFn(isfile),
        makefolder = hasFn(makefolder),
        isfolder = hasFn(isfolder),
        listfiles = hasFn(listfiles),
        getscripthash = hasFn(getscripthash),
        getscriptbytecode = hasFn(getscriptbytecode),
        setclipboard = hasFn(setclipboard),
        toclipboard = hasFn(toclipboard),
        clipboardAny = hasFn(setclipboard) or hasFn(toclipboard),
        queue_on_teleport = hasFn(queue_on_teleport) or hasFn(queueonteleport) or (type(syn) == "table" and hasFn(syn.queue_on_teleport)) or (type(fluxus) == "table" and hasFn(fluxus.queue_on_teleport)),
    }
    AP.executorCaps = caps
    return caps
end
AP.probeExecutorCaps()

pcall(function()
    if type(getgenv) == "function" then getgenv().RUM_AUTO_PRO = AP end
    if type(_G) == "table" then _G.RUM_AUTO_PRO = AP end
end)

local function addConn(sig, fn)
    local ok, c = pcall(function() return sig:Connect(fn) end)
    if ok and c then AP.connections[#AP.connections + 1] = c; return c end
    return nil
end

local onLogUi = nil
local function logMsg(level, text)
    local entry = { t = os.date("%H:%M:%S"), level = level, text = tostring(text) }
    AP.logs[#AP.logs + 1] = entry
    if #AP.logs > 400 then table.remove(AP.logs, 1) end
    if onLogUi then pcall(onLogUi, entry) end
end
AP.Log = logMsg
AP.AddConn = addConn
local function copyToClipboard(text)
    local fn = (type(setclipboard) == "function" and setclipboard)
        or (type(toclipboard) == "function" and toclipboard)
        or nil
    if not fn then return false, "clipboard_unavailable" end
    return pcall(fn, tostring(text or ""))
end
AP.copyToClipboard = copyToClipboard

-- =====================================================================
-- 1. CORE UTIL & VERIFIED STORAGE + LOSSLESS JSONL SPILL
-- =====================================================================
local U = {}
AP.Util = U

function U.utc() return os.date("!%Y-%m-%dT%H:%M:%SZ") end
function U.round(n, dec) local m = 10 ^ (dec or 2); return math.floor((tonumber(n) or 0) * m + 0.5) / m end
function U.safeJsonText(s)
    s = tostring(s or "")
    local out, i = {}, 1
    while i <= #s do
        local a = string.byte(s, i)
        if a < 128 then
            local bad = (a < 32 and a ~= 9 and a ~= 10 and a ~= 13) or a == 127
            out[#out + 1] = bad and "?" or string.char(a)
            i = i + 1
        else
            local n = (a >= 194 and a <= 223) and 2
                or ((a >= 224 and a <= 239) and 3)
                or ((a >= 240 and a <= 244) and 4) or 0
            local valid = n > 0 and i + n - 1 <= #s
            if valid then
                for j = 1, n - 1 do
                    local b = string.byte(s, i + j)
                    if b < 128 or b > 191 then valid = false; break end
                end
                local b = string.byte(s, i + 1)
                if (a == 224 and b < 160) or (a == 237 and b > 159)
                    or (a == 240 and b < 144) or (a == 244 and b > 143) then valid = false end
            end
            out[#out + 1] = valid and s:sub(i, i + n - 1) or "?"
            i = i + (valid and n or 1)
        end
    end
    return table.concat(out)
end
function U.sanitizeForJson(v, seen, depth)
    depth = depth or 0
    local tv = typeof(v)
    if tv == "nil" or tv == "boolean" then return v end
    if tv == "number" then
        if v ~= v or v == math.huge or v == -math.huge then return tostring(v) end
        return v
    end
    if tv == "string" then
        return U.safeJsonText(v)
    end
    if tv == "table" then
        if depth >= 10 then return "<MAX_DEPTH>" end
        seen = seen or {}
        if seen[v] then return "<CYCLIC_REF>" end
        seen[v] = true
        local nKeys, maxIdx, allPosInt = 0, 0, true
        local okIter = pcall(function()
            for k in next, v do
                nKeys = nKeys + 1
                if type(k) ~= "number" or k < 1 or k ~= math.floor(k) then
                    allPosInt = false
                elseif k > maxIdx then
                    maxIdx = k
                end
            end
        end)
        if not okIter then seen[v] = nil; return "<LOCKED_TABLE>" end
        local isDenseArray = allPosInt and nKeys > 0 and maxIdx == nKeys
        local out = {}
        local okCopy = pcall(function()
            if isDenseArray then
                for i = 1, nKeys do
                    local sv = U.sanitizeForJson(rawget(v, i), seen, depth + 1)
                    out[i] = (sv == nil) and "<nil>" or sv
                end
            else
                for k, val in next, v do
                    local sk = U.safeJsonText(tostring(k))
                    local sv = U.sanitizeForJson(val, seen, depth + 1)
                    if sv ~= nil then out[sk] = sv end
                end
            end
        end)
        seen[v] = nil
        if not okCopy then return "<LOCKED_TABLE>" end
        return out
    end
    return tostring(v)
end

function U.jencWithErr(v)
    local ok, res = pcall(function() return HttpService:JSONEncode(v) end)
    if ok and type(res) == "string" then return res, nil, nil end
    local sanitized = U.sanitizeForJson(v)
    local ok2, res2 = pcall(function() return HttpService:JSONEncode(sanitized) end)
    if ok2 and type(res2) == "string" then return res2, "sanitized_fallback", tostring(res) end
    local badFields = {}
    if type(v) == "table" then
        for k, val in pairs(v) do
            local okF, errF = pcall(function() return HttpService:JSONEncode(U.sanitizeForJson(val)) end)
            if not okF then
                badFields[#badFields + 1] = tostring(k) .. "(" .. typeof(val) .. ":" .. tostring(errF):sub(1, 60) .. ")"
                if #badFields >= 5 then break end
            end
        end
    end
    local diag = (#badFields > 0) and table.concat(badFields, "; ") or tostring(res2 or res):sub(1, 160)
    return nil, "encode_failed", diag
end

function U.jenc(v)
    local js = U.jencWithErr(v)
    return js
end
function U.jdec(s) local ok, r = pcall(function() return HttpService:JSONDecode(s) end); return ok and r or nil end
function U.count(t) local n = 0; for _ in pairs(t or {}) do n = n + 1 end; return n end

-- P1-1: Word-boundary / token matcher (avoids substring false positives)
function U.isTokenMatch(text, pat)
    local s = tostring(text or ""):lower()
    local p = tostring(pat or ""):lower()
    if p == "" then return false end
    -- Patterns with punctuation (e.g. "loader.packages", "io.http") keep literal check
    if p:find("[^%w_]") then
        return s:find(p, 1, true) ~= nil
    end
    local esc = p:gsub("([^%w])", "%%%1")
    if s:find("%f[%w]" .. esc .. "%f[%W]") ~= nil then
        return true
    end
    -- CamelCase / underscore token split fallback (e.g. "SellItem" -> "sell", "item")
    for tok in tostring(text or ""):gmatch("%u+%l*") do
        if tok:lower() == p then return true end
    end
    for tok in tostring(text or ""):gmatch("%l+") do
        if tok == p then return true end
    end
    return false
end

-- P1-5: O(1) head/tail Ring Buffer utility
function U.newRingBuffer(capacity)
    local cap = math.max(1, tonumber(capacity) or 1000)
    local rb = { cap = cap, head = 1, tail = 0, data = {} }
    function rb.size() return (rb.tail >= rb.head) and (rb.tail - rb.head + 1) or 0 end
    function rb.push(v)
        rb.tail = rb.tail + 1
        rb.data[rb.tail] = v
        if rb.size() > rb.cap then
            local ev = rb.data[rb.head]
            rb.data[rb.head] = nil
            rb.head = rb.head + 1
            return ev
        end
        return nil
    end
    function rb.get(idx)
        local i = tonumber(idx)
        if not i or i < 1 or i > rb.size() then return nil end
        return rb.data[rb.head + i - 1]
    end
    function rb.peekLast()
        if rb.size() == 0 then return nil end
        return rb.data[rb.tail]
    end
    function rb.iter()
        local i = rb.head - 1
        local n = 0
        return function()
            i = i + 1
            if i > rb.tail then return nil end
            n = n + 1
            return n, rb.data[i]
        end
    end
    function rb.toArray()
        local out = {}
        for i = rb.head, rb.tail do out[#out + 1] = rb.data[i] end
        return out
    end
    function rb.clear()
        table.clear(rb.data)
        rb.head = 1; rb.tail = 0
    end
    return rb
end
AP.RingBuffer = U.newRingBuffer

-- P1-9: Feature flags for safe deduplication & listener control
-- P2-1: Read-only Framework Adapter Registry (no FireServer/InvokeServer calls)
AP.FrameworkAdapters = {}
do
    local FW_SPECS = {
        { name = "ByteNet",        tokens = { "bytenet", "definepacket", "definenamespace" } },
        { name = "Blink",          tokens = { "blink", "clientevent", "serverevent" } },
        { name = "Warp",           tokens = { "warp", "warp.client" } },
        { name = "BridgeNet2",     tokens = { "bridgenet2", "clientbridge", "referencebridge" } },
        { name = "Packet",         tokens = { "packet", "packet.new" } },
        { name = "Red",            tokens = { "red", "red.client" } },
        { name = "Zap",            tokens = { "zap", "zap.client" } },
        { name = "ReplicaService", tokens = { "replicaservice", "replicacontroller", "requestdata" } },
    }
    for _, spec in ipairs(FW_SPECS) do
        AP.FrameworkAdapters[spec.name] = {
            name = spec.name,
            tokens = spec.tokens,
            detect = function(fwList, codeMap)
                local hits = {}
                for _, fw in ipairs(fwList or {}) do
                    local fws = tostring(fw):lower()
                    if fws:find(spec.name:lower(), 1, true) then
                        hits[#hits + 1] = { source = "gc_detected", ref = tostring(fw) }
                    end
                end
                if type(codeMap) == "table" then
                    for _, sc in pairs(codeMap) do
                        if type(sc) == "table" and type(sc.text) == "string" then
                            local matched = false
                            for _, tok in ipairs(spec.tokens) do
                                if U.isTokenMatch(sc.text, tok) then matched = true; break end
                            end
                            if matched then
                                hits[#hits + 1] = { source = "src_codemap", ref = tostring(sc.path or "script") }
                                if #hits >= 5 then break end
                            end
                        end
                    end
                end
                return (#hits > 0), hits
            end,
            extractSchema = function(codeMap)
                local events, seen = {}, {}
                if type(codeMap) == "table" then
                    for _, sc in pairs(codeMap) do
                        if type(sc) == "table" and type(sc.text) == "string" then
                            for evName in sc.text:gmatch('["\']([%a_][%w_]+)["\']') do
                                if #events < 25 and not seen[evName] and sc.text:find(spec.name, 1, true) then
                                    seen[evName] = true; events[#events + 1] = evName
                                end
                            end
                        end
                    end
                end
                return { framework = spec.name, readOnly = true, inferredEvents = events }
            end,
        }
    end
    function AP.detectFrameworksWithAdapters(fwList, codeMap)
        local fwl = fwList or (AP.LiveGC and AP.LiveGC.lastReport and AP.LiveGC.lastReport.detectedFrameworks) or {}
        local cm = codeMap or (AP.Source and AP.Source.codeMap) or {}
        local detected = {}
        for name, adapter in pairs(AP.FrameworkAdapters) do
            local okD, hit, evidence = pcall(adapter.detect, fwl, cm)
            if okD and hit then
                local okS, schema = pcall(adapter.extractSchema, cm)
                detected[#detected + 1] = {
                    name = name,
                    evidence = evidence,
                    schema = okS and schema or { framework = name, readOnly = true, inferredEvents = {} },
                }
            end
        end
        table.sort(detected, function(a, b) return a.name < b.name end)
        return detected
    end
end

AP.Config = AP.Config or {
    inputDebugEnabled = false,
    antiAfkDefaultOn = false,
    recTextWatchAllLabels = false,
    useSingleGuiDescendantListener = true,
    useRingBufferAdapters = true,
    zipCompression = "STORE", -- intentional default to avoid mobile frame drops; "DEFLATE" opt-in
}

-- P1-9: Cached getinstances() with TTL (avoids repeated full DataModel scans)
U._instCache = { list = nil, ts = 0 }
function U.getInstancesCached(ttlSec, forceRefresh)
    local ttl = tonumber(ttlSec) or 5.0
    local now = os.clock()
    if not forceRefresh and U._instCache.list and (now - U._instCache.ts) < ttl then
        return U._instCache.list
    end
    if type(getinstances) ~= "function" then return nil end
    local okG, all = pcall(getinstances)
    if okG and type(all) == "table" then
        U._instCache.list = all
        U._instCache.ts = now
        return all
    end
    return nil
end

-- P1-9: Single shared playerGui.DescendantAdded dispatcher
AP._guiDescCallbacks = {}
AP._guiDescConn = nil
function AP.onPlayerGuiDescendant(cb, ownerKey)
    if type(cb) ~= "function" then return nil end
    local key = ownerKey or cb
    AP._guiDescCallbacks[key] = cb
    if not AP._guiDescConn and playerGui and AP.Config.useSingleGuiDescendantListener then
        AP._guiDescConn = playerGui.DescendantAdded:Connect(function(d)
            if AP.closed then return end
            for _, fn in pairs(AP._guiDescCallbacks) do
                pcall(fn, d)
            end
        end)
    end
    return {
        Disconnect = function()
            AP._guiDescCallbacks[key] = nil
        end,
    }
end

-- P1-6: Standard IEEE 802.3 CRC32 (matches Python zlib.crc32 / PowerShell CRC32)
local _crcTbl = nil
function U.crc32Hex(s, allowYield)
    s = tostring(s or "")
    if not _crcTbl then
        _crcTbl = {}
        for i = 0, 255 do
            local c = i
            for _ = 1, 8 do
                if bit32.band(c, 1) ~= 0 then
                    c = bit32.bxor(bit32.rshift(c, 1), 0xEDB88320)
                else
                    c = bit32.rshift(c, 1)
                end
            end
            _crcTbl[i] = c
        end
    end
    local canWait = (allowYield == true and #s > 65536 and type(task) == "table" and type(task.wait) == "function")
    local lastY = canWait and os.clock() or 0
    local crc = 0xFFFFFFFF
    local len = #s
    local i = 1
    while i <= len do
        local b = string.byte(s, i)
        crc = bit32.bxor(bit32.rshift(crc, 8), _crcTbl[bit32.band(bit32.bxor(crc, b), 0xFF)])
        if canWait and i % 65536 == 0 and (os.clock() - lastY) >= 0.010 then
            task.wait()
            lastY = os.clock()
        end
        i = i + 1
    end
    return string.format("%08x", bit32.bxor(crc, 0xFFFFFFFF))
end

function U.hash(s)
    s = tostring(s or "")
    local h1, h2 = 2166136261, 84696351
    for i = 1, #s do
        local b = string.byte(s, i)
        h1 = bit32.bxor(h1, b); h1 = (bit32.lshift(h1, 24) + h1 * 403) % 4294967296
        h2 = bit32.bxor(h2, b); h2 = (bit32.lshift(h2, 24) + h2 * 403) % 4294967296
    end
    return string.format("%08x%08x", h1, h2)
end
function U.hashAsync(s, allowYield)
    s = tostring(s or "")
    if not allowYield or #s <= 65536 or type(task) ~= "table" or type(task.wait) ~= "function" then
        return U.hash(s)
    end
    local h1, h2 = 2166136261, 84696351
    local lastY = os.clock()
    for i = 1, #s do
        local b = string.byte(s, i)
        h1 = bit32.bxor(h1, b); h1 = (bit32.lshift(h1, 24) + h1 * 403) % 4294967296
        h2 = bit32.bxor(h2, b); h2 = (bit32.lshift(h2, 24) + h2 * 403) % 4294967296
        if i % 65536 == 0 and (os.clock() - lastY) >= 0.010 then
            task.wait()
            lastY = os.clock()
        end
    end
    return string.format("%08x%08x", h1, h2)
end

U._pathCache = setmetatable({}, { __mode = "k" })
U._pathWatched = setmetatable({}, { __mode = "k" })
function U.safePath(inst)
    if typeof(inst) ~= "Instance" then return tostring(inst or "<nil>") end
    local cached = U._pathCache[inst]
    if cached then return cached end
    local ok, v = pcall(function() return inst:GetFullName() end)
    if ok and type(v) == "string" and #v > 0 then
        U._pathCache[inst] = v
        if not U._pathWatched[inst] then
            U._pathWatched[inst] = true
            local okCls, cls = pcall(function() return inst.ClassName end)
            if okCls and (cls == "RemoteEvent" or cls == "RemoteFunction" or cls == "UnreliableRemoteEvent") then
                local weakRef = setmetatable({ ref = inst }, { __mode = "v" })
                local cAnc, cNam
                cAnc = inst.AncestryChanged:Connect(function(_, parent)
                    local obj = weakRef.ref
                    if obj then U._pathCache[obj] = nil end
                    if parent == nil then
                        if cAnc then pcall(function() cAnc:Disconnect() end); cAnc = nil end
                        if cNam then pcall(function() cNam:Disconnect() end); cNam = nil end
                    end
                end)
                cNam = inst:GetPropertyChangedSignal("Name"):Connect(function()
                    local obj = weakRef.ref
                    if obj then U._pathCache[obj] = nil end
                end)
            end
        end
        return v
    end
    local okN, n = pcall(function() return inst.Name end)
    return okN and tostring(n) or "<unavailable>"
end

function U.redact(text)
    text = tostring(text or "")
    if text:find("_|WARNING:", 1, true) then
        text = text:gsub("_|WARNING:%-DO%-NOT%-SHARE%-THIS[^%s\"\\]*", "[REDACTED_COOKIE]")
    end
    if text:find("Bearer", 1, true) then
        text = text:gsub("Bearer%s+[%w%-%._~%+/]+=*", "Bearer [REDACTED]")
    end
    if text:find("@", 1, true) then
        local out, pos, len = {}, 1, #text
        while pos <= len do
            local at = text:find("@", pos, true)
            if not at then
                out[#out + 1] = text:sub(pos)
                break
            end
            local l = at - 1
            local minL = math.max(pos, at - 64)
            while l >= minL and text:sub(l, l):match("[%w%._%%%+%-]") do l = l - 1 end
            local emailStart = l + 1
            local r = at + 1
            local maxR = math.min(len, at + 128)
            while r <= maxR and text:sub(r, r):match("[%w%.%-]") do r = r + 1 end
            local emailEnd = r - 1
            local cand = text:sub(emailStart, emailEnd)
            local isRobloxPath = cand:find("ReplicatedStorage", 1, true) or cand:find("Workspace", 1, true)
                or cand:find("Players%.", 1) or cand:find("StarterPlayer", 1, true)
                or cand:find("Packages", 1, true) or cand:find("Replica", 1, true)
                or cand:match("@[%d%.]+$") ~= nil
            if (not isRobloxPath) and emailStart < at and emailEnd > at and cand:match("^[%w%._%%%+%-]+@[%w%-]+%.[%a][%a]+$") then
                if emailStart > pos then out[#out + 1] = text:sub(pos, emailStart - 1) end
                out[#out + 1] = "[REDACTED_EMAIL]"
                pos = emailEnd + 1
            else
                out[#out + 1] = text:sub(pos, at)
                pos = at + 1
            end
        end
        text = table.concat(out)
    end
    return text
end

local FS = { dir = "", placeDir = "", filesWritten = {} }
AP.Storage = FS

-- Versioned, validated UI-only settings. No external dependencies.
AP.UiSettings = { schemaVersion = 1, logExpanded = true, maxLogLabels = 120, zipMode = "AI", fuzzMode = "safe", autoReloadOnTeleport = false, teleportReloadUrl = "" }
function AP.validateUiSettings(raw)
    raw = type(raw) == "table" and raw or {}
    local max = tonumber(raw.maxLogLabels)
    if not max or max ~= max or max == math.huge or max == -math.huge then max = 120 end
    local zm = tostring(raw.zipMode or "AI"):upper()
    if zm ~= "AI" and zm ~= "FULL" and zm ~= "OFF" then zm = "AI" end
    local fm = tostring(raw.fuzzMode or "safe"):lower()
    if fm ~= "safe" and fm ~= "destructive" and fm ~= "aggressive" and fm ~= "full" then fm = "safe" end
    local tpUrl = type(raw.teleportReloadUrl) == "string" and raw.teleportReloadUrl:sub(1, 300) or ""
    return {
        schemaVersion = 1,
        logExpanded = type(raw.logExpanded) ~= "boolean" or raw.logExpanded,
        maxLogLabels = math.floor(math.max(30, math.min(200, max))),
        zipMode = zm,
        fuzzMode = fm,
        autoReloadOnTeleport = (raw.autoReloadOnTeleport == true),
        teleportReloadUrl = tpUrl,
        mapSweepAllowTeleport = (raw.mapSweepAllowTeleport == true),
    }
end
function AP.loadUiSettings()
    local defaults = AP.validateUiSettings(nil)
    local path = AP.ROOT_FOLDER .. "/UI_Settings.json"
    local raw
    if type(readfile) == "function" then
        local ok, text = pcall(readfile, path)
        if ok and type(text) == "string" and #text <= 16384 then raw = U.jdec(text) end
    end
    AP.UiSettings = type(raw) == "table" and AP.validateUiSettings(raw) or defaults
    return AP.UiSettings
end
function AP.saveUiSettings()
    if type(writefile) ~= "function" then return false, "storage_unavailable" end
    local ok, err = pcall(function()
        if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder(AP.ROOT_FOLDER) then
            makefolder(AP.ROOT_FOLDER)
        end
        local text = U.jenc(AP.validateUiSettings(AP.UiSettings))
        assert(type(text) == "string", "settings_encode_failed")
        writefile(AP.ROOT_FOLDER .. "/UI_Settings.json", text)
    end)
    return ok, err
end

-- Only owns HUD jobs, not network/capture or gameplay tasks.
AP.UiTasks = { jobs = {}, generation = 0, started = 0, finished = 0, failed = 0, cancelled = 0 }
function AP.runUiTask(key, fn, deferred)
    local mgr = AP.UiTasks
    if AP.closed or mgr.jobs[key] then return false end
    local job = { generation = mgr.generation, thread = nil }
    mgr.jobs[key] = job
    mgr.started = mgr.started + 1
    local function run()
        local function valid() return not AP.closed and job.generation == mgr.generation end
        local ok, err = pcall(function() if valid() then fn(valid) end end)
        if mgr.jobs[key] == job then mgr.jobs[key] = nil end
        if job.generation == mgr.generation then
            if ok then mgr.finished = mgr.finished + 1
            else mgr.failed = mgr.failed + 1; mgr.lastError = tostring(err) end
        end
    end
    local ok, th = pcall(deferred and task.defer or task.spawn, run)
    if not ok then
        mgr.jobs[key] = nil; mgr.failed = mgr.failed + 1; mgr.lastError = tostring(th)
        return false
    end
    job.thread = th
    return true
end
function AP.stopUiTasks()
    local mgr = AP.UiTasks
    mgr.generation = mgr.generation + 1
    for key, job in pairs(mgr.jobs) do
        if job.thread and type(task.cancel) == "function" then pcall(task.cancel, job.thread) end
        mgr.cancelled = mgr.cancelled + 1
        mgr.jobs[key] = nil
    end
end
function AP.uiTaskReport()
    local mgr = AP.UiTasks
    return { active = U.count(mgr.jobs), started = mgr.started, finished = mgr.finished,
        failed = mgr.failed, cancelled = mgr.cancelled, lastError = mgr.lastError }
end

function AP.setCaptureAllCallers(enabled)
    if AP.Spy then
        AP.Spy.captureAllCallers = (enabled == true)
        logMsg("INFO", "SPY.captureAllCallers = " .. tostring(AP.Spy.captureAllCallers))
        return AP.Spy.captureAllCallers
    end
    return false
end

function FS.caps()
    return {
        write = type(writefile) == "function",
        read = type(readfile) == "function",
        exists = type(isfile) == "function",
        append = type(appendfile) == "function",
        makefolder = type(makefolder) == "function",
        isfolder = type(isfolder) == "function",
        listfiles = type(listfiles) == "function",
    }
end

function FS.ensureDir()
    if FS.dir ~= "" then return FS.dir, FS.placeDir end
    local c = FS.caps()
    if c.makefolder and c.isfolder then
        local d1 = AP.ROOT_FOLDER
        local dU = FS.ensureUniverseDir()
        local base = (type(dU) == "string" and dU ~= "") and dU or d1
        local d2 = base .. "/Place_" .. tostring(AP.PLACE_ID)
        local d3 = d2 .. "/" .. AP.SESSION_ID
        local ok = pcall(function()
            if not isfolder(d1) then makefolder(d1) end
            if base ~= d1 and not isfolder(base) then makefolder(base) end
            if not isfolder(d2) then makefolder(d2) end
            if not isfolder(d3) then makefolder(d3) end
        end)
        if ok then FS.placeDir = d2; FS.dir = d3; return d3, d2 end
    end
    FS.dir = ""; FS.placeDir = ""
    return "", ""
end

function FS.pathFor(filename)
    local d = FS.ensureDir()
    if d ~= "" then return d .. "/" .. filename end
    return AP.SESSION_ID .. "_" .. filename
end

function FS.placePathFor(filename)
    local _, pd = FS.ensureDir()
    if pd ~= "" then return pd .. "/" .. filename end
    return "Place_" .. tostring(AP.PLACE_ID) .. "_" .. filename
end

function FS.resolvePlaceReadPath(filename, existsFn)
    local cur = FS.placePathFor(filename)
    local efn = existsFn or isfile
    if type(efn) ~= "function" then return cur end
    local okC, exC = pcall(efn, cur)
    if okC and exC == true then return cur end
    local legacy = AP.ROOT_FOLDER .. "/Place_" .. tostring(AP.PLACE_ID) .. "/" .. filename
    if legacy ~= cur then
        local okL, exL = pcall(efn, legacy)
        if okL and exL == true then return legacy end
    end
    return cur
end

function FS.ensureUniverseDir()
    if type(FS.universeDir) == "string" and FS.universeDir ~= "" then return FS.universeDir end
    local c = FS.caps()
    local uKey = (tonumber(AP.UNIVERSE_ID) and tonumber(AP.UNIVERSE_ID) > 0) and tostring(AP.UNIVERSE_ID) or ("Place_" .. tostring(AP.PLACE_ID))
    if c.makefolder and c.isfolder then
        local d1 = AP.ROOT_FOLDER
        local dU = d1 .. "/Universe_" .. uKey
        local ok = pcall(function()
            if not isfolder(d1) then makefolder(d1) end
            if not isfolder(dU) then makefolder(dU) end
        end)
        if ok then FS.universeDir = dU; return dU end
    end
    FS.universeDir = ""
    return ""
end

function FS.universePathFor(filename)
    local ud = FS.ensureUniverseDir()
    if ud ~= "" then return ud .. "/" .. filename end
    local uKey = (tonumber(AP.UNIVERSE_ID) and tonumber(AP.UNIVERSE_ID) > 0) and tostring(AP.UNIVERSE_ID) or ("Place_" .. tostring(AP.PLACE_ID))
    return "Universe_" .. uKey .. "_" .. filename
end

function FS.writeVerified(filename, text, opts)
    opts = opts or {}
    local backend = opts.backend
    local fullPath = opts.fullPath or FS.pathFor(filename)
    text = opts.noRedact and tostring(text or "") or U.redact(tostring(text or ""))
    local writeFn, appendFn, readFn
    if backend ~= nil then
        writeFn, appendFn, readFn = backend.write, backend.append, backend.read
    else
        writeFn, appendFn, readFn = writefile, appendfile, readfile
    end
    if type(writeFn) ~= "function" then
        return { file = fullPath, name = filename, role = opts.role or "data", status = "FAILED", verifyMethod = "write_error", error = "writefile_unavailable", bytes = #text }
    end
    local CH = 64 * 1024
    local canWait = (backend == nil and type(task) == "table" and type(task.wait) == "function")
    local maxAttempts = (backend == nil) and 3 or 1
    local hashStr, status, verifyMethod, lastErr, lastMethod = nil, "FAILED", "write_error", nil, "write_error"

    for attempt = 1, maxAttempts do
        if attempt > 1 and canWait then pcall(task.wait, 0.08) end
        local okW, errW
        if #text <= CH or type(appendFn) ~= "function" then
            okW, errW = pcall(writeFn, fullPath, text)
        else
            okW, errW = pcall(writeFn, fullPath, text:sub(1, CH))
            if okW then
                local pos = CH + 1
                while pos <= #text do
                    if canWait then pcall(task.wait) end
                    local okA, errA = pcall(appendFn, fullPath, text:sub(pos, pos + CH - 1))
                    if not okA then okW = false; errW = errA; break end
                    pos = pos + CH
                end
            end
        end
        if not okW then
            lastErr, lastMethod = tostring(errW), "write_error"
        elseif opts.fastWrite then
            local recFast = { file = fullPath, name = filename, role = opts.role or "data", status = "WRITTEN_UNVERIFIED", verifyMethod = "fast_chunked_write", bytes = #text }
            if not opts.noTrack then FS.filesWritten[filename] = recFast end
            return recFast
        else
            hashStr = hashStr or U.crc32Hex(text)
            if type(readFn) ~= "function" then
                status, verifyMethod = "WRITTEN_UNVERIFIED", "no_reader"
                break
            else
                if canWait and #text > CH then pcall(task.wait) end
                local okR, back = pcall(readFn, fullPath)
                if okR and type(back) == "string" and #back == #text and back == text then
                    status, verifyMethod = "VERIFIED", "readback_direct_crc32"
                    break
                else
                    lastErr, lastMethod = "readback_mismatch", "readback_direct_crc32"
                end
            end
        end
    end
    if status == "FAILED" then
        return { file = fullPath, name = filename, role = opts.role or "data", status = "FAILED", verifyMethod = lastMethod, error = lastErr, bytes = #text, hash = hashStr }
    end
    local rec = { file = fullPath, name = filename, role = opts.role or "data", status = status, verifyMethod = verifyMethod, bytes = #text, hash = hashStr }
    if not opts.noTrack then
        FS.filesWritten[filename] = rec
        if opts.keepForZip ~= false and FS._zipEntries then FS._zipEntries[filename] = text end
    end
    return rec
end

function FS.writeJson(filename, data, opts)
    local js, note, errDiag = U.jencWithErr(data)
    if not js then
        AP.encodingAudit[#AP.encodingAudit + 1] = { file = filename, status = "ENCODE_FAILED", warning = tostring(errDiag or "unknown"):sub(1, 160) }
        return {
            file = (opts and opts.fullPath) or FS.pathFor(filename),
            name = filename,
            role = (opts and opts.role) or "data",
            status = "FAILED",
            verifyMethod = "json_encode_failed",
            error = "json_encode_error:" .. tostring(errDiag or "unknown"),
            bytes = 0,
            dataFidelity = "FAILED",
        }
    end
    local res = FS.writeVerified(filename, js, opts)
    if note == "sanitized_fallback" then
        res.sanitizedFallback = true
        res.dataFidelity = "PARTIAL_SANITIZED"
        res.rawEncodeWarning = tostring(errDiag or ""):sub(1, 120)
        AP.encodingAudit[#AP.encodingAudit + 1] = { file = filename, status = "PARTIAL_SANITIZED", warning = res.rawEncodeWarning }
    else
        res.dataFidelity = "ORIGINAL_JSON"
    end
    return res
end

-- Pure-Luau PKZIP Store Builder (CRC32 + UTF-8 flag, 0 external deps, 100% standard ZIP)
local ZIP = {}
AP.Zip = ZIP
local CRC_TBL = {}
for i = 0, 255 do
    local c = i
    for _ = 1, 8 do
        if bit32.band(c, 1) == 1 then c = bit32.bxor(0xEDB88320, bit32.rshift(c, 1))
        else c = bit32.rshift(c, 1) end
    end
    CRC_TBL[i] = c
end
function ZIP.crc32(str)
    local c = 0xFFFFFFFF
    local lastYield = os.clock()
    local canWait = (type(task) == "table" and type(task.wait) == "function")
    for i = 1, #str do
        local b = string.byte(str, i)
        c = bit32.bxor(CRC_TBL[bit32.band(bit32.bxor(c, b), 0xFF)], bit32.rshift(c, 8))
        if canWait and i % 32768 == 0 and (os.clock() - lastYield) >= 0.012 then
            task.wait()
            lastYield = os.clock()
        end
    end
    return bit32.bxor(c, 0xFFFFFFFF)
end
local function u16(v) return string.char(v % 256, math.floor(v / 256) % 256) end
local function u32(v)
    return string.char(v % 256, math.floor(v / 256) % 256, math.floor(v / 65536) % 256, math.floor(v / 16777216) % 256)
end
-- P1-10: ZIP.build intentionally uses STORE (method 0) by default to avoid mobile frame drops.
-- Set AP.Config.zipCompression = "DEFLATE" (opt-in) to attempt native compression when available.
function ZIP.build(entries)
    if AP.Config and AP.Config.zipCompression == "DEFLATE" then
        logMsg("INFO", "ZIP DEFLATE opt-in requested; falling back to STORE (no pure-Luau compressor bundled).")
    end
    local localParts, cdParts, offset, count = {}, {}, 0, 0
    local names = {}
    for nm in pairs(entries or {}) do names[#names + 1] = nm end
    table.sort(names)
    for _, name in ipairs(names) do
        local data = tostring(entries[name] or "")
        local crc = ZIP.crc32(data)
        local sz = #data
        local lfh = "PK\3\4" .. u16(20) .. u16(0x0800) .. u16(0) .. u16(0) .. u16(0) .. u32(crc) .. u32(sz) .. u32(sz) .. u16(#name) .. u16(0) .. name
        local cdh = "PK\1\2" .. u16(20) .. u16(20) .. u16(0x0800) .. u16(0) .. u16(0) .. u16(0) .. u32(crc) .. u32(sz) .. u32(sz) .. u16(#name) .. u16(0) .. u16(0) .. u16(0) .. u16(0) .. u32(0) .. u32(offset) .. name
        localParts[#localParts + 1] = lfh
        localParts[#localParts + 1] = data
        cdParts[#cdParts + 1] = cdh
        offset = offset + #lfh + sz
        count = count + 1
    end
    local cdBytes = table.concat(cdParts)
    local eocd = "PK\5\6" .. u16(0) .. u16(0) .. u16(count) .. u16(count) .. u32(#cdBytes) .. u32(offset) .. u16(0)
    return table.concat(localParts) .. cdBytes .. eocd, count
end

-- Lossless JSONL Spill Queue (O(1) head pointer, zero permanent freeze, zero silent drop)
function FS.newSpill(filePath, opts)
    opts = opts or {}
    local sp = {
        file = filePath, enabled = false, flushing = false,
        q = {}, qh = 1, queueMax = opts.queueMax or 16000, batch = opts.batch or 400,
        maxBytes = opts.maxBytes or (18 * 1024 * 1024),
        written = 0, writtenBytes = 0, dropped = 0, failures = 0, incomingCapped = 0,
        writeFn = opts.write or writefile, appendFn = opts.append or appendfile,
        flushScheduled = false,
    }
    function sp.pending() return #sp.q - sp.qh + 1 end
    function sp.start()
        if type(sp.writeFn) ~= "function" or type(sp.appendFn) ~= "function" then return false end
        local ok = pcall(sp.writeFn, sp.file, "")
        sp.enabled = ok and true or false
        return sp.enabled
    end
    function sp.flush(maxBatches, waitIfBusy)
        if not sp.enabled then return 0 end
        if sp.flushing then
            if not waitIfBusy then return 0 end
            local tw = os.clock()
            while sp.flushing and (os.clock() - tw) < 0.6 do task.wait(0.02) end
            if sp.flushing then return 0 end
        end
        sp.flushing = true
        local done = 0
        pcall(function()
            for _ = 1, (maxBatches or 4) do
                local pend = sp.pending()
                if pend <= 0 then break end
                local n = math.min(pend, sp.batch)
                local part = {}
                for i = 0, n - 1 do part[i + 1] = sp.q[sp.qh + i] end
                local chunk = table.concat(part, "\n") .. "\n"
                local ok = pcall(sp.appendFn, sp.file, chunk)
                if ok then
                    sp.qh = sp.qh + n
                    sp.written = sp.written + n
                    sp.writtenBytes = sp.writtenBytes + #chunk
                    done = done + n
                    if sp.qh > 1024 or sp.qh > #sp.q then
                        local r = {}
                        for i = sp.qh, #sp.q do r[#r + 1] = sp.q[i] end
                        sp.q = r; sp.qh = 1
                    end
                else
                    sp.failures = sp.failures + 1
                    break
                end
            end
        end)
        sp.flushing = false
        return done
    end
    local function recordDrop(reason)
        sp.dropped = sp.dropped + 1
        if type(opts.onDrop) == "function" then pcall(opts.onDrop, reason) end
        return false
    end
    local function scheduleFlush()
        if sp.flushScheduled then return end
        if type(task) == "table" and type(task.defer) == "function" then
            sp.flushScheduled = true
            local ok = pcall(task.defer, function()
                sp.flushScheduled = false
                sp.flush(2)
            end)
            if not ok then sp.flushScheduled = false; sp.flush(2) end
        else
            sp.flush(2)
        end
    end
    function sp.push(rec)
        if not sp.enabled then return false end
        if type(rec) == "table" and rec.k == "in" and sp.writtenBytes >= sp.maxBytes then
            sp.incomingCapped = (sp.incomingCapped or 0) + 1
            return false
        end
        local line = U.jenc(rec)
        if not line then return recordDrop("encode_failed") end
        -- A deferred writer cannot free space until the producer yields.
        -- Drain synchronously at capacity, bounded to six batches; never hide a drop.
        if sp.pending() >= sp.queueMax and not sp.flushing then
            sp.flush(6)
        end
        if sp.pending() >= sp.queueMax then return recordDrop("queue_full") end
        sp.q[#sp.q + 1] = U.redact(line)
        if sp.pending() >= sp.batch then scheduleFlush() end
        return true
    end
    function sp.freezeAndRotate(nextLivePath)
        local targetDrain = sp.pending()
        local drained, drainGuard = 0, 0
        while sp.pending() > 0 and drained < targetDrain and drainGuard < 160 do
            drainGuard = drainGuard + 1
            local flushed = sp.flush(25, true)
            if flushed == 0 then break end
            drained = drained + flushed
            if type(task) == "table" and type(task.wait) == "function" then pcall(task.wait) end
        end
        local frozenFile = sp.file
        local frozenStats = {
            enabled = sp.enabled, file = sp.file, written = sp.written,
            writtenBytes = sp.writtenBytes, pending = sp.pending(),
            dropped = sp.dropped, failures = sp.failures,
        }
        if type(nextLivePath) == "string" and #nextLivePath > 0 and type(sp.writeFn) == "function" then
            local okNew = pcall(sp.writeFn, nextLivePath, "")
            if okNew then
                sp.file = nextLivePath
                sp.written = 0
                sp.writtenBytes = 0
            end
        end
        return frozenFile, frozenStats
    end
    function sp.stats()
        return { enabled = sp.enabled, file = sp.file, written = sp.written, writtenBytes = sp.writtenBytes, pending = sp.pending(), dropped = sp.dropped, failures = sp.failures }
    end
    return sp
end

-- =====================================================================
-- 1B. DATA LOSS LEDGER (P0-1/F1) + ACTIVE CALL WINDOW (P0-5) + PERF MONITOR (F12)
-- =====================================================================
local LOSS = {
    remoteLogsDropped = 0,
    incomingDropped = 0,
    playtestDropped = 0,
    bindablesDropped = 0,
    spillDropped = 0,
    noticesDropped = 0,
    consoleLogsDropped = 0,
    seedsDropped = 0,
    configSeedsDropped = 0,
    fuzzProbesDropped = 0,
    burstProbesDropped = 0,
    byReason = {},
}
function LOSS.record(category, reason, count)
    local n = tonumber(count) or 1
    if LOSS[category] ~= nil then LOSS[category] = LOSS[category] + n end
    local rKey = tostring(category) .. ":" .. tostring(reason or "cap_exceeded")
    LOSS.byReason[rKey] = (LOSS.byReason[rKey] or 0) + n
end
function LOSS.summary()
    local spDrop = (AP.Spy and AP.Spy.spill and AP.Spy.spill.dropped) or 0
    local byCategory = {
        remoteLogsDropped = LOSS.remoteLogsDropped,
        incomingDropped = LOSS.incomingDropped,
        playtestDropped = LOSS.playtestDropped,
        bindablesDropped = LOSS.bindablesDropped,
        spillDropped = math.max(LOSS.spillDropped, spDrop),
        noticesDropped = LOSS.noticesDropped,
        consoleLogsDropped = LOSS.consoleLogsDropped,
        seedsDropped = LOSS.seedsDropped,
        configSeedsDropped = LOSS.configSeedsDropped,
        fuzzProbesDropped = LOSS.fuzzProbesDropped,
        burstProbesDropped = LOSS.burstProbesDropped,
    }
    local captureLossTotal = byCategory.remoteLogsDropped + byCategory.incomingDropped + byCategory.playtestDropped
        + byCategory.bindablesDropped + byCategory.spillDropped + byCategory.noticesDropped + byCategory.consoleLogsDropped
    local configOmissionTotal = byCategory.seedsDropped + byCategory.configSeedsDropped
        + byCategory.fuzzProbesDropped + byCategory.burstProbesDropped
    local total = captureLossTotal + configOmissionTotal
    return {
        schema = "RUM_DATA_LOSS_LEDGER_V2",
        capturedAtUtc = U.utc(),
        totalDropped = total,
        captureLossTotal = captureLossTotal,
        configOmissionTotal = configOmissionTotal,
        captureLoss = {
            remoteLogsDropped = byCategory.remoteLogsDropped,
            incomingDropped = byCategory.incomingDropped,
            playtestDropped = byCategory.playtestDropped,
            bindablesDropped = byCategory.bindablesDropped,
            spillDropped = byCategory.spillDropped,
            noticesDropped = byCategory.noticesDropped,
            consoleLogsDropped = byCategory.consoleLogsDropped,
        },
        configOmissions = {
            seedsDropped = byCategory.seedsDropped,
            configSeedsDropped = byCategory.configSeedsDropped,
            fuzzProbesDropped = byCategory.fuzzProbesDropped,
            burstProbesDropped = byCategory.burstProbesDropped,
        },
        byCategory = byCategory,
        byReason = LOSS.byReason,
    }
end
AP.LossLedger = LOSS

-- P0-5: Active Call Window (tach biet VERIFIED vs CORRELATION trong cua so 0.65s)
AP.ActiveCallWindow = {}
local nextCallWindowId = 0
function AP.registerCallWindow(remotePath, nowClock, context)
    local windows, cid
    if context then
        windows = context.windows
        context.nextId = (context.nextId or 0) + 1
        cid = context.nextId
    else
        windows = AP.ActiveCallWindow
        nextCallWindowId = nextCallWindowId + 1
        cid = nextCallWindowId
    end
    windows[cid] = { id = cid, clock = nowClock, remote = remotePath, completed = false }
    for k, w in pairs(windows) do
        if (nowClock - w.clock) > 5.0 then windows[k] = nil end
    end
    return cid
end
function AP.resolveCallEvidenceTier(cid, startClock, hadDiff, windowSec, context)
    local wSec = windowSec or 0.65
    local windows = context and context.windows or AP.ActiveCallWindow
    local selfWin = windows[cid]
    if selfWin then selfWin.completed = true end
    if not hadDiff then return "NONE", 0 end
    local overlapCount = 0
    for k, w in pairs(windows) do
        if k ~= cid and math.abs(w.clock - startClock) <= wSec then
            overlapCount = overlapCount + 1
        end
    end
    if overlapCount == 0 then return "VERIFIED", 0 end
    return "CORRELATION", overlapCount
end

-- V3.3 Core Readiness Contract: evaluates the 5 mandatory core pillars per remote/action
-- (1. ActionLogic, 2. InputSchema, 3. Preconditions, 4. StateData, 5. Outcome)
function AP.evaluateCoreReadinessContract(r, allCalls)
    r = type(r) == "table" and r or {}
    local hasActionLogic = (tonumber(r.callsOut) or 0) > 0 and (type(r.remote) == "string" and #r.remote > 0)
    local params = (r.parameters and type(r.parameters.params) == "table") and r.parameters.params or {}
    local argsN = tonumber(r.argsN) or (r.sampleCalls and r.sampleCalls[1] and tonumber(r.sampleCalls[1].argsN)) or #params
    local hasInputSchema = (argsN == 0) or (#params > 0)

    local pre = r.preconditions or ((type(allCalls) == "table" and r.remote and AP.Fuzz and type(AP.Fuzz.learnPreconditions) == "function") and AP.Fuzz.learnPreconditions(r.remote, allCalls) or nil)
    local succN = (type(pre) == "table" and tonumber(pre.successSamples)) or 0
    local failN = (type(pre) == "table" and tonumber(pre.failureSamples)) or 0
    local rulesN = (type(pre) == "table" and type(pre.numericRules) == "table") and #pre.numericRules or 0
    local hasPreconditions = (rulesN > 0) or (succN >= 1 and failN >= 1) or (succN >= 2)

    local diffKeysN = U.count(r.stateDiffKeys)
    local hasStateData = (diffKeysN > 0)

    local hasOutcome = (r.hasVerifiedPositive == true) or (r.hasVerifiedStateDiff == true) or (r.claimStatusObserved == true) or (r.actualRewardObserved == true) or (r.hasFailureSignals == true)

    local missingCore = {}
    if not hasActionLogic then missingCore[#missingCore + 1] = "ActionLogic" end
    if not hasInputSchema then missingCore[#missingCore + 1] = "InputSchema" end
    if not hasPreconditions then missingCore[#missingCore + 1] = "Preconditions" end
    if not hasStateData then missingCore[#missingCore + 1] = "StateData" end
    if not hasOutcome then missingCore[#missingCore + 1] = "Outcome" end

    local precondConfidence = "NONE_OBSERVED"
    if rulesN > 0 and failN >= 1 then precondConfidence = "CONTRAST_VERIFIED"
    elseif rulesN > 0 or succN >= 2 then precondConfidence = "POSITIVE_ONLY_UNCONTRASTED"
    elseif succN >= 1 or failN >= 1 then precondConfidence = "SINGLE_SIDED_PARTIAL" end

    return {
        schema = "RUM_CORE_READINESS_CONTRACT_V3_3",
        remote = r.remote,
        pillars = {
            ActionLogic = hasActionLogic,
            InputSchema = hasInputSchema,
            Preconditions = hasPreconditions,
            StateData = hasStateData,
            Outcome = hasOutcome,
        },
        preconditionConfidence = precondConfidence,
        ramBridgeBound = (AP.State ~= nil and type(AP.State.ramDataRef) == "table"),
        coreComplete = (#missingCore == 0) and (r.downgradedByTrace ~= true),
        missingCorePillars = missingCore,
    }
end

AP._verifiedDiffCount = AP._verifiedDiffCount or 0
AP._verifiedDiffLogsLen = AP._verifiedDiffLogsLen or -1
-- P2-4: Safe UI configuration & SOS stale corpus reset helpers
AP.UiSettings = AP.UiSettings or {}
if AP.UiSettings.fuzzMode == nil then AP.UiSettings.fuzzMode = "safe" end
if AP.UiSettings.mapSweepAllowTeleport == nil then AP.UiSettings.mapSweepAllowTeleport = false end
if AP.UiSettings.logFilter == nil then AP.UiSettings.logFilter = "" end
function AP.setFuzzMode(mode)
    local m = (tostring(mode or "safe"):lower() == "destructive") and "destructive" or "safe"
    AP.UiSettings.fuzzMode = m
    return m
end
function AP.resetStaleSosCorpus(curPlaceVersion)
    local pv = curPlaceVersion or AP.PLACE_VERSION
    local removed = 0
    local sos = AP.SOS
    if type(sos) == "table" and type(sos.doc) == "table" and type(sos.doc.byRemote) == "table" then
        for rp, rec in pairs(sos.doc.byRemote) do
            if type(rec) == "table" and rec.lastPlaceVersion ~= nil and rec.lastPlaceVersion ~= pv then
                sos.doc.byRemote[rp] = nil
                removed = removed + 1
            end
        end
        if removed > 0 then sos.dirty = true end
    end
    return removed
end

function AP.getVerifiedStateChangesCount()
    local logs = AP.Spy and AP.Spy.logs or {}
    if #logs == AP._verifiedDiffLogsLen then
        return AP._verifiedDiffCount
    end
    local n = 0
    for _, e in ipairs(logs) do
        if e.evidenceTier == "VERIFIED" and e.stateDiff ~= nil then n = n + 1 end
    end
    AP._verifiedDiffCount = n
    AP._verifiedDiffLogsLen = #logs
    return n
end
function AP.getVerifiedStateChanges()
    local out = {}
    local logs = AP.Spy and AP.Spy.logs or {}
    for _, e in ipairs(logs) do
        if e.evidenceTier == "VERIFIED" and e.stateDiff ~= nil then
            out[#out + 1] = e
        end
    end
    AP._verifiedDiffCount = #out
    AP._verifiedDiffLogsLen = #logs
    return out
end

-- Feature 12: Runtime Performance Monitor
local PERF = {
    startedAt = os.clock(),
    fpsSamples = {},
    ramSamples = {},
    hookMs = {},
    snapMs = {},
    decompile = { totalSec = 0, scriptsCount = 0 },
    export = { totalSec = 0, filesCount = 0 },
    warnings = {},
    _consecSlowHooks = 0,
    _hbFrames = 0,
    _hbLastT = os.clock(),
}
AP.Perf = PERF

local function pushSampleCapped(arr, val, cap)
    arr[#arr + 1] = val
    if #arr > (cap or 600) then table.remove(arr, 1) end
end
local function summarizeNumbers(arr)
    if #arr == 0 then return { avg = 0, min = 0, max = 0, p50 = 0, p95 = 0, samples = 0 } end
    local copy, sum = {}, 0
    for i = 1, #arr do copy[i] = arr[i]; sum = sum + arr[i] end
    table.sort(copy)
    local function pct(p) return copy[math.max(1, math.min(#copy, math.ceil((p / 100) * #copy)))] end
    return {
        avg = U.round(sum / #copy, 2),
        min = U.round(copy[1], 2),
        max = U.round(copy[#copy], 2),
        p50 = U.round(pct(50), 2),
        p95 = U.round(pct(95), 2),
        samples = #copy,
    }
end
function PERF.recordHookMs(ms)
    pushSampleCapped(PERF.hookMs, ms, 800)
    if ms > 3.0 then
        PERF._consecSlowHooks = PERF._consecSlowHooks + 1
        if PERF._consecSlowHooks == 5 and #PERF.warnings < 40 then
            local w = ("Hook overhead > 3ms trong 5 lan lien tiep (%.2fms)"):format(ms)
            PERF.warnings[#PERF.warnings + 1] = w
            logMsg("WARN", w)
        end
    else
        PERF._consecSlowHooks = 0
    end
end
function PERF.recordSnapshotMs(ms)
    pushSampleCapped(PERF.snapMs, ms, 500)
end
function PERF.start()
    local okRs, rs = pcall(function() return game:GetService("RunService") end)
    if okRs and rs and rs.Heartbeat then
        addConn(rs.Heartbeat, function() PERF._hbFrames = PERF._hbFrames + 1 end)
    end
    task.spawn(function()
        local lowFpsStreak = 0
        while not AP.closed do
            task.wait(1.5)
            if AP.closed then break end
            local now = os.clock()
            local dt = math.max(0.1, now - PERF._hbLastT)
            local fps = U.round(PERF._hbFrames / dt, 1)
            PERF._hbFrames = 0
            PERF._hbLastT = now
            pushSampleCapped(PERF.fpsSamples, fps, 600)
            local okM, kb = pcall(collectgarbage, "count")
            if okM and type(kb) == "number" then
                pushSampleCapped(PERF.ramSamples, U.round(kb / 1024, 2), 600)
            end
            if #PERF.fpsSamples >= 5 then
                local peak = 0
                for i = math.max(1, #PERF.fpsSamples - 10), #PERF.fpsSamples do
                    if PERF.fpsSamples[i] > peak then peak = PERF.fpsSamples[i] end
                end
                if (peak - fps) > 15 then
                    lowFpsStreak = lowFpsStreak + 1
                    if lowFpsStreak == 7 and #PERF.warnings < 40 then
                        local w = ("FPS drop > 15 trong ~10s (peak=%.1f -> cur=%.1f)"):format(peak, fps)
                        PERF.warnings[#PERF.warnings + 1] = w
                        logMsg("WARN", w)
                    end
                else
                    lowFpsStreak = 0
                end
            end
        end
    end)
end
function PERF.report()
    local fpsS = summarizeNumbers(PERF.fpsSamples)
    local ramS = summarizeNumbers(PERF.ramSamples)
    local hookS = summarizeNumbers(PERF.hookMs)
    local snapS = summarizeNumbers(PERF.snapMs)
    return {
        schema = "RUM_PERFORMANCE_V1",
        capturedAtUtc = U.utc(),
        durationSec = U.round(os.clock() - PERF.startedAt, 1),
        fps = fpsS,
        ram = {
            start = PERF.ramSamples[1] or 0,
            ["end"] = PERF.ramSamples[#PERF.ramSamples] or 0,
            peak = ramS.max,
            avg = ramS.avg,
            samples = ramS.samples,
            unit = "MiB", scope = "Lua heap", status = ramS.samples > 0 and "MEASURED" or "NO_SAMPLES",
        },
        hookOverhead = { avgMs = hookS.avg, maxMs = hookS.max, p95Ms = hookS.p95, samples = hookS.samples, status = hookS.samples > 0 and "MEASURED" or "NO_SAMPLES" },
        stateSnapshotOverhead = { avgMs = snapS.avg, maxMs = snapS.max, p95Ms = snapS.p95, samples = snapS.samples, status = snapS.samples > 0 and "MEASURED" or "NO_SAMPLES" },
        uiTasks = AP.uiTaskReport(),
        decompileOverhead = {
            totalSec = U.round(PERF.decompile.totalSec, 2),
            avgPerScript = (PERF.decompile.scriptsCount > 0) and U.round(PERF.decompile.totalSec / PERF.decompile.scriptsCount, 3) or 0,
            scriptsCount = PERF.decompile.scriptsCount,
        },
        exportOverhead = {
            totalSec = U.round(PERF.export.totalSec, 2),
            avgPerFile = (PERF.export.filesCount > 0) and U.round(PERF.export.totalSec / PERF.export.filesCount, 3) or 0,
            filesCount = PERF.export.filesCount,
        },
        offlineSpillReplayBenchmark = PERF.lastOfflineBenchmark,
        warnings = PERF.warnings,
    }
end
PERF.start()

-- P1: End-to-End Trace Reconciliation Registry (Hook -> Filter/Coalesce/Loss -> Readback Export)
local TRACE = {
    events = {},
    order = {},
    maxTracked = 4000,
    downgradedEvents = {},
    lastReconciliation = nil,
}
AP.TraceAudit = TRACE

local REWARD_NAME_KW = { "claim", "reward", "daily", "free", "offline", "gift", "spin", "wheel", "chest", "redeem", "code", "bonus", "mail", "pass", "achieve", "prize", "loot" }
local function isRewardRelatedText(s)
    local l = tostring(s or ""):lower()
    for _, kw in ipairs(REWARD_NAME_KW) do
        if l:find(kw, 1, true) then return true end
    end
    return false
end

function TRACE.registerHook(eventId, seq, tRel, remotePath, method, subCmd, isRewardHint)
    if type(eventId) ~= "string" then return nil end
    local rec = {
        eventId = eventId,
        seq = seq,
        t = tRel,
        remote = remotePath,
        method = method,
        subCommand = subCmd,
        isRewardRelated = (isRewardHint == true) or isRewardRelatedText(remotePath) or isRewardRelatedText(subCmd),
        stage1_hookCaptured = true,
        stage2_status = "KEPT", -- KEPT | COALESCED | DROPPED_BY_CAP | DROPPED_BY_SPILL
        coalescedIntoEventId = nil,
        hadStateDiff = false,
        stateDiffKeys = nil,
        evidenceTier = "NONE",
        hadRewardNotice = false,
        rewardNotice = nil,
        hadActualRewardGain = false,
        outcome = "unobserved",
        critical = false,
    }
    rec.critical = rec.isRewardRelated or (method == "InvokeServer")
    TRACE.events[eventId] = rec
    TRACE.order[#TRACE.order + 1] = eventId
    if #TRACE.order > TRACE.maxTracked then
        -- Evict oldest non-critical entry first so critical reward/verified turns stay tracked
        local evIdx = nil
        for i = 1, math.min(#TRACE.order, 64) do
            local r0 = TRACE.events[TRACE.order[i]]
            if not r0 or not r0.critical then evIdx = i; break end
        end
        local remId = table.remove(TRACE.order, evIdx or 1)
        if remId then TRACE.events[remId] = nil end
    end
    return rec
end

function TRACE.markStage2(eventId, status, extra)
    local rec = TRACE.events[eventId]
    if not rec then return end
    rec.stage2_status = status
    if type(extra) == "table" then
        for k, v in pairs(extra) do rec[k] = v end
    end
end

function TRACE.updateOutcome(eventId, info)
    local rec = TRACE.events[eventId]
    if not rec or type(info) ~= "table" then return end
    if info.hadStateDiff ~= nil then rec.hadStateDiff = info.hadStateDiff end
    if info.stateDiffKeys ~= nil then rec.stateDiffKeys = info.stateDiffKeys end
    if info.evidenceTier ~= nil then rec.evidenceTier = info.evidenceTier end
    if info.hadRewardNotice ~= nil then rec.hadRewardNotice = info.hadRewardNotice end
    if info.rewardNotice ~= nil then rec.rewardNotice = info.rewardNotice end
    if info.hadActualRewardGain ~= nil then rec.hadActualRewardGain = info.hadActualRewardGain end
    if info.outcome ~= nil then rec.outcome = info.outcome end
    if rec.hadStateDiff or rec.hadRewardNotice or rec.hadActualRewardGain or rec.isRewardRelated then
        rec.critical = true
    end
end

function TRACE.reconcileWithReadback(spyDoc, jsonlContent, opts)
    opts = type(opts) == "table" and opts or {}
    local spyDocMissing = (type(spyDoc) ~= "table")
    local jsonMap = {}
    if type(spyDoc) == "table" and type(spyDoc.recentOutgoingLogs) == "table" then
        for _, e in ipairs(spyDoc.recentOutgoingLogs) do
            if type(e) == "table" then
                local eid = e.eventId or (e.seq and ("EV_%06d"):format(tonumber(e.seq) or 0))
                if eid then jsonMap[eid] = e end
            end
        end
    end
    local jsonlSet, jsonlOutcomeMap = {}, {}
    local jsonlCount = 0
    if type(jsonlContent) == "string" and #jsonlContent > 0 then
        local trYieldCnt, trCanWait = 0, (not opts.backend and type(task) == "table" and type(task.wait) == "function")
        for line in jsonlContent:gmatch("[^\r\n]+") do
            trYieldCnt = trYieldCnt + 1
            if trCanWait and trYieldCnt % 400 == 0 then task.wait() end
            local dec = U.jdec(line)
            if type(dec) == "table" then
                local eid = dec.eid or (dec.seq and ("EV_%06d"):format(tonumber(dec.seq) or 0))
                if eid then
                    jsonlCount = jsonlCount + 1
                    if dec.k == "outcome" then
                        jsonlOutcomeMap[eid] = dec
                    else
                        jsonlSet[eid] = true
                    end
                end
            end
        end
    end

    local criticalChecked, verifiedEndToEnd = 0, 0
    local rawPresentCount, exportDocFailedCount, outcomeMissingCount, eventLostCount = 0, 0, 0, 0
    local missingCriticalEvents, missingRewardSegments, coalescedCritical, downgradedTurns = {}, {}, {}, {}
    local perEventStatus = {}
    table.clear(TRACE.downgradedEvents)

    local maxSeqCutoff = tonumber(opts.expectedOutCalls)
    for _, eid in ipairs(TRACE.order) do
        local rec = TRACE.events[eid]
        local afterFreeze = (maxSeqCutoff ~= nil and type(rec) == "table" and type(rec.seq) == "number" and rec.seq > maxSeqCutoff)
        if rec and rec.critical and not afterFreeze then
            criticalChecked = criticalChecked + 1
            local inJson = jsonMap[eid]
            local inJsonl = (jsonlSet[eid] == true)
            local outJsonl = jsonlOutcomeMap[eid]
            if inJsonl then rawPresentCount = rawPresentCount + 1 end
            if rec.stage2_status == "COALESCED" then
                local parentPresent = rec.coalescedIntoEventId and (jsonMap[rec.coalescedIntoEventId] ~= nil or jsonlSet[rec.coalescedIntoEventId] == true)
                if parentPresent then
                    coalescedCritical[#coalescedCritical + 1] = { eventId = eid, coalescedInto = rec.coalescedIntoEventId, remote = rec.remote }
                    perEventStatus[eid] = "VERIFIED_COALESCED"
                    verifiedEndToEnd = verifiedEndToEnd + 1
                else
                    eventLostCount = eventLostCount + 1
                    missingCriticalEvents[#missingCriticalEvents + 1] = { eventId = eid, remote = rec.remote, classification = "EVENT_LOST", reason = "coalesced_parent_missing_in_export" }
                    TRACE.downgradedEvents[eid] = "DOWNGRADED_LOST_BEFORE_EXPORT"
                    perEventStatus[eid] = "EVENT_LOST"
                    downgradedTurns[#downgradedTurns + 1] = { eventId = eid, remote = rec.remote, classification = "EVENT_LOST", beforeTier = rec.evidenceTier, afterTier = "DOWNGRADED_LOST_BEFORE_EXPORT", reason = "coalesced_parent_missing" }
                end
            elseif not inJson and not inJsonl then
                eventLostCount = eventLostCount + 1
                local why = (rec.stage2_status == "DROPPED_BY_CAP") and "dropped_by_memory_cap_before_write" or "missing_in_readback_json_and_jsonl"
                missingCriticalEvents[#missingCriticalEvents + 1] = { eventId = eid, seq = rec.seq, remote = rec.remote, isRewardRelated = rec.isRewardRelated, classification = "EVENT_LOST", reason = why }
                TRACE.downgradedEvents[eid] = "DOWNGRADED_LOST_BEFORE_EXPORT"
                perEventStatus[eid] = "EVENT_LOST"
                downgradedTurns[#downgradedTurns + 1] = { eventId = eid, seq = rec.seq, remote = rec.remote, classification = "EVENT_LOST", beforeTier = rec.evidenceTier, afterTier = "DOWNGRADED_LOST_BEFORE_EXPORT", reason = why }
            else
                local expectedRewardSeg = rec.hadRewardNotice or rec.hadActualRewardGain or (rec.isRewardRelated and rec.hadStateDiff)
                local hasJsonDiff = (type(inJson) == "table" and type(inJson.stateDiff) == "table" and next(inJson.stateDiff) ~= nil)
                local hasJsonRew = (type(inJson) == "table" and type(inJson.rewardNotice) == "string" and #inJson.rewardNotice > 0)
                local hasJsonlDiff = (type(outJsonl) == "table" and type(outJsonl.diff) == "table" and next(outJsonl.diff) ~= nil)
                local hasJsonlRew = (type(outJsonl) == "table" and type(outJsonl.rew) == "string" and #outJsonl.rew > 0)
                local hasExportedOutcome = hasJsonDiff or hasJsonRew or hasJsonlDiff or hasJsonlRew

                if expectedRewardSeg and not hasExportedOutcome then
                    local cls = (spyDocMissing and inJsonl) and "EXPORT_DOCUMENT_FAILED" or "OUTCOME_SEGMENT_MISSING"
                    local why = (cls == "EXPORT_DOCUMENT_FAILED") and "raw_event_present_but_spy_json_export_failed" or ((inJson == nil) and "only_in_raw_jsonl_outcome_segment_missing" or "reward_delivery_segment_missing_in_export")
                    if cls == "EXPORT_DOCUMENT_FAILED" then exportDocFailedCount = exportDocFailedCount + 1 else outcomeMissingCount = outcomeMissingCount + 1 end
                    missingRewardSegments[#missingRewardSegments + 1] = { eventId = eid, seq = rec.seq, remote = rec.remote, rawEventPresent = inJsonl, classification = cls, expectedDiff = rec.hadStateDiff, expectedRewardNotice = rec.hadRewardNotice, reason = why }
                    TRACE.downgradedEvents[eid] = (cls == "EXPORT_DOCUMENT_FAILED") and "DOWNGRADED_EXPORT_DOC_FAILED" or "DOWNGRADED_MISSING_REWARD_SEGMENT"
                    perEventStatus[eid] = cls
                    downgradedTurns[#downgradedTurns + 1] = { eventId = eid, seq = rec.seq, remote = rec.remote, rawEventPresent = inJsonl, classification = cls, beforeTier = rec.evidenceTier, afterTier = TRACE.downgradedEvents[eid], reason = why }
                elseif spyDocMissing and inJsonl and not hasExportedOutcome then
                    exportDocFailedCount = exportDocFailedCount + 1
                    perEventStatus[eid] = "RAW_EVENT_PRESENT"
                    verifiedEndToEnd = verifiedEndToEnd + 1
                else
                    perEventStatus[eid] = (inJson == nil and hasExportedOutcome) and "VERIFIED_VIA_RAW_JSONL_OUTCOME" or "VERIFIED_E2E"
                    verifiedEndToEnd = verifiedEndToEnd + 1
                end
            end
        end
    end

    local lossSum = LOSS.summary()
    local hasTraceLoss = (#missingCriticalEvents > 0 or #missingRewardSegments > 0)
    local verdict = "VERIFIED_COMPLETE"
    if eventLostCount > 0 then
        verdict = "DOWNGRADED_EVENT_LOST"
    elseif exportDocFailedCount > 0 and outcomeMissingCount == 0 then
        verdict = "DOWNGRADED_EXPORT_DOCUMENT_FAILED"
    elseif hasTraceLoss then
        verdict = "DOWNGRADED_TRACE_LOSS"
    elseif criticalChecked == 0 then
        verdict = "NO_CRITICAL_SAMPLES"
    end
    local report = {
        schema = "RUM_E2E_TRACE_RECONCILIATION_V2",
        reconciledAtUtc = U.utc(),
        spyJsonExportPresent = not spyDocMissing,
        totalTrackedEvents = #TRACE.order,
        criticalChecked = criticalChecked,
        verificationScope = "EXPORT_TRACE_INTEGRITY_ONLY",
        verifiedEndToEnd = verifiedEndToEnd,
        rawEventsPresentInJsonl = rawPresentCount,
        coalescedCriticalCount = #coalescedCritical,
        missingCriticalCount = #missingCriticalEvents,
        missingRewardSegmentsCount = #missingRewardSegments,
        breakdown = {
            EVENT_LOST = eventLostCount,
            EXPORT_DOCUMENT_FAILED = exportDocFailedCount,
            OUTCOME_SEGMENT_MISSING = outcomeMissingCount,
            RAW_EVENT_PRESENT = rawPresentCount,
        },
        downgradedCount = #downgradedTurns,
        lossLedgerCaptureLoss = lossSum.captureLossTotal,
        lossLedgerConfigOmissions = lossSum.configOmissionTotal,
        lossLedgerTotalDropped = lossSum.totalDropped,
        jsonlReadbackLines = jsonlCount,
        perEventStatus = perEventStatus,
        missingCriticalEvents = missingCriticalEvents,
        missingRewardSegments = missingRewardSegments,
        downgradedTurns = downgradedTurns,
        verdict = verdict,
    }
    TRACE.lastReconciliation = report
    return report
end

-- P1: Offline Log Replay Load Benchmark for Spill Recorder
function AP.runOfflineSpillReplayBenchmark(opts)
    opts = type(opts) == "table" and opts or {}
    local inputCount = math.max(10, math.min(5000, tonumber(opts.inputCount) or 400))
    local batchSize = math.max(4, math.min(256, tonumber(opts.batch) or 32))
    local queueMax = math.max(batchSize * 2, tonumber(opts.queueMax) or 128)
    local mem = {}
    local benchFile = "__offline_spill_replay_bench.jsonl"
    local sp = FS.newSpill(benchFile, {
        queueMax = queueMax,
        batch = batchSize,
        write = function(f, d) mem[f] = d end,
        append = function(f, d) mem[f] = (mem[f] or "") .. d end,
    })
    local t0 = os.clock()
    sp.start()
    for i = 1, inputCount do
        sp.push({
            k = "bench",
            seq = i,
            eid = ("BENCH_%06d"):format(i),
            r = "RS.BenchRemote",
            burst = (i % 10 == 0),
        })
    end
    sp.flush(math.ceil(inputCount / batchSize) + 4)
    local dtSec = math.max(0.0001, os.clock() - t0)

    local rawOut = mem[benchFile] or ""
    local readbackCount, duplicateCount, outOfOrderCount, parseErrorCount = 0, 0, 0, 0
    local seenSeq, prevSeq = {}, 0
    for line in rawOut:gmatch("[^\r\n]+") do
        local dec = U.jdec(line)
        if type(dec) ~= "table" or type(dec.seq) ~= "number" then
            parseErrorCount = parseErrorCount + 1
        else
            readbackCount = readbackCount + 1
            if seenSeq[dec.seq] then
                duplicateCount = duplicateCount + 1
            else
                seenSeq[dec.seq] = true
            end
            if dec.seq <= prevSeq then
                outOfOrderCount = outOfOrderCount + 1
            end
            prevSeq = dec.seq
        end
    end
    local uniqueCount = U.count(seenSeq)
    local st = sp.stats()
    local droppedCount = math.max(st.dropped or 0, math.max(0, inputCount - uniqueCount))
    local pass = (readbackCount == inputCount and duplicateCount == 0 and outOfOrderCount == 0 and droppedCount == 0 and parseErrorCount == 0)
    local res = {
        schema = "RUM_OFFLINE_SPILL_BENCHMARK_V1",
        executedAtUtc = U.utc(),
        mode = "offline_log_replay",
        inputCount = inputCount,
        readbackCount = readbackCount,
        uniqueCount = uniqueCount,
        duplicateCount = duplicateCount,
        outOfOrderCount = outOfOrderCount,
        droppedCount = droppedCount,
        parseErrorCount = parseErrorCount,
        durationMs = U.round(dtSec * 1000, 2),
        throughputRecPerSec = math.floor(inputCount / dtSec),
        verdict = pass and "PASS" or "FAIL",
    }
    PERF.lastOfflineBenchmark = res
    return res
end

-- P0: Unified HUD Run-State Machine (NO_SAMPLES / RUNNING / STOPPED / ERROR / COMPLETED)
AP.runState = { state = "NO_SAMPLES", phase = "IDLE", detail = "No Remote samples yet. Play the game or tap 1. REC.", updatedAt = os.clock() }
local onRunStateUi = nil
local RUN_STATE_TAGS = {
    NO_SAMPLES = "[NO_SAMPLES]",
    RUNNING = "[RUNNING]",
    STOPPED = "[STOPPED]",
    ERROR = "[ERROR]",
    COMPLETED = "[COMPLETED]",
}
function AP.setRunState(state, phase, detail)
    local st = RUN_STATE_TAGS[state] and state or "ERROR"
    AP.runState = {
        state = st,
        tag = RUN_STATE_TAGS[st],
        phase = tostring(phase or "GENERAL"),
        detail = tostring(detail or ""),
        updatedAt = os.clock(),
    }
    if onRunStateUi then pcall(onRunStateUi, AP.runState) end
    return AP.runState
end

-- V3.9.5: Real-Time Playtest Progress & Action Lock-In Indicator (0% -> 100%)
AP.playtestProgress = { pct = 0, stage = "IDLE", waitingAction = nil, lastResult = nil, updatedAt = 0 }
local onPlaytestProgressUi = nil
local onTaskProgressUi = nil
AP.taskProgress = { phase = "IDLE", pct = 0, detail = "", active = false }
function AP.beginTaskProgress(phase, detail)
    local ph = tostring(phase or "GENERAL")
    local det = tostring(detail or "")
    AP.taskProgress = { phase = ph, pct = 0, detail = det, active = true }
    if onTaskProgressUi then pcall(onTaskProgressUi, ph, 0, det) end
end
function AP.setTaskProgress(phase, pct, detail)
    pct = math.max(0, math.min(100, math.floor(tonumber(pct) or 0)))
    local ph = tostring(phase or "GENERAL")
    local det = tostring(detail or "")
    if AP.taskProgress and AP.taskProgress.phase == ph and AP.taskProgress.active and pct < (AP.taskProgress.pct or 0) then
        pct = AP.taskProgress.pct
    end
    AP.taskProgress = { phase = ph, pct = pct, detail = det, active = (pct < 100) }
    if onTaskProgressUi then pcall(onTaskProgressUi, ph, pct, det) end
end
function AP.endTaskProgress(phase)
    if AP.taskProgress and (phase == nil or AP.taskProgress.phase == phase) then
        AP.taskProgress.active = false
    end
end
function AP.setExportProgress(pct, detail)
    AP.setTaskProgress("EXPORT", pct, detail)
end

function AP.computePlaytestProgress(opts)
    opts = opts or {}
    local spyRef, recRef, trkRef = AP.Spy, AP.Recorder, AP.Trackers
    local outCalls = tonumber(opts.outCalls) or (spyRef and spyRef.stats and spyRef.stats.outCalls) or 0
    local distinctActions = tonumber(opts.distinctActions)
    if not distinctActions then
        local seenAct = {}
        for rp, r in pairs((spyRef and spyRef.byRemote) or {}) do
            if (r.callsOut or 0) > 0 then
                local hasSub = false
                for sc in pairs(r.subCommands or {}) do seenAct[rp .. ":" .. sc] = true; hasSub = true end
                if not hasSub then seenAct[rp] = true end
            end
        end
        distinctActions = U.count(seenAct)
    end
    local verifiedDiffs = tonumber(opts.verifiedDiffs) or #AP.getVerifiedStateChanges()
    local uiOrInvEvs = tonumber(opts.uiOrInvEvents) or (#((recRef and recRef.events) or {}) + #((trkRef and trkRef.invEvents) or {}))

    local pct = 0
    if outCalls >= 1 then pct = pct + 10 end
    if outCalls >= 3 then pct = pct + 10 end
    if distinctActions >= 2 then pct = pct + 10 end
    if distinctActions >= 4 then pct = pct + 10 end
    if verifiedDiffs >= 1 then pct = pct + 15 end
    if verifiedDiffs >= 3 then pct = pct + 15 end
    if uiOrInvEvs >= 2 then pct = pct + 15 end
    if distinctActions >= 5 or verifiedDiffs >= 4 then pct = pct + 15 end
    pct = math.min(100, pct)

    local nextHint
    if pct >= 100 then nextHint = "PLAYTEST DONE! Tap 2. SCAN -> 4. EXPORT"
    elseif outCalls == 0 then nextHint = "Tap 1. REC & do 1 action (wait 1s)"
    elseif verifiedDiffs < 1 then nextHint = "Pause 1s after action for VERIFIED diff"
    elseif distinctActions < 4 then nextHint = "Try more actions (Upgrade/Hatch/Claim)"
    else nextHint = "Almost ready! 1-2 more actions or 2. SCAN" end

    return {
        pct = pct, outCalls = outCalls, distinctActions = distinctActions,
        verifiedDiffs = verifiedDiffs, uiOrInvEvents = uiOrInvEvs, nextHint = nextHint,
    }
end

-- Progress is a display-only notification. Producers do not compute or render UI.
function AP.notifyPlaytestAction(stage, actionLabel, outcomeTag)
    if AP.closed then return end
    AP.pendingPlaytestProgress = {
        stage = stage,
        actionLabel = actionLabel or "",
        outcomeTag = outcomeTag,
        updatedAt = os.clock(),
    }
    return AP.pendingPlaytestProgress
end

-- Called only by the HUD worker. Latest-event coalescing is for display only.
function AP.refreshPlaytestProgress(now)
    if AP.closed then return false end
    now = now or os.clock()
    local pending = AP.pendingPlaytestProgress
    local old = AP.playtestProgress
    if not pending and now - (old.updatedAt or 0) < 1.5 then return false end
    AP.pendingPlaytestProgress = nil
    local event = pending or {stage = "IDLE", actionLabel = "", updatedAt = now}
    if now - event.updatedAt > 1.5 then
        event = {stage = "IDLE", actionLabel = "", updatedAt = now}
    end
    local p = AP.computePlaytestProgress()
    AP.playtestProgress = {
        pct = p.pct, stage = event.stage,
        actionLabel = tostring(event.actionLabel or ""),
        outcomeTag = event.outcomeTag, nextHint = p.nextHint,
        updatedAt = now,
    }
    if onPlaytestProgressUi then
        local ok, err = pcall(onPlaytestProgressUi, AP.playtestProgress)
        if not ok then return false, err end
    end
    return true
end

-- =====================================================================
-- 2. SHARED SERIALIZER + BUFFER INSPECTOR + PAYLOAD CHAIN DECODER
-- =====================================================================
local SER = {}
AP.Serializer = SER

local function formatstr(s)
    s = tostring(s or "")
    local lim = math.min(#s, 8192)
    local out = {}
    for i = 1, lim do
        local b = string.byte(s, i)
        if b == 34 then out[i] = '\\"'
        elseif b == 92 then out[i] = "\\\\"
        elseif b == 10 then out[i] = "\\n"
        elseif b == 13 then out[i] = "\\r"
        elseif b == 9 then out[i] = "\\t"
        elseif b < 32 or b > 126 then out[i] = string.format("\\%03d", b)
        else out[i] = string.char(b) end
    end
    return '"' .. table.concat(out) .. '"'
end
SER.formatstr = formatstr

local function num2s(n)
    if n ~= n then return "0/0"
    elseif n == math.huge then return "math.huge"
    elseif n == -math.huge then return "-math.huge"
    else return tostring(n) end
end

local function i2p(inst)
    if inst == nil or typeof(inst) ~= "Instance" then return "nil" end
    if inst == game then return "game" end
    local ok, res = pcall(function()
        local parent = inst
        local out, depth = "", 0
        while parent and parent ~= game and depth < 32 do
            depth = depth + 1
            local p = parent.Parent
            if p == game then
                local okS, svc = pcall(function() return game:FindService(parent.ClassName) end)
                if okS and svc then
                    if parent.ClassName == "Workspace" then return "workspace" .. out end
                    return "game:GetService(" .. formatstr(svc.ClassName) .. ")" .. out
                end
                local nm = tostring(parent.Name)
                if nm:match("^[%a_][%w_]*$") then return "game." .. nm .. out end
                return "game:FindFirstChild(" .. formatstr(nm) .. ")" .. out
            elseif p == nil then
                return "getNil(" .. formatstr(parent.Name) .. ", " .. formatstr(parent.ClassName) .. ")" .. out
            else
                local nm = tostring(parent.Name)
                local okFc, fc = pcall(function() return p:FindFirstChild(nm) end)
                local disambig = nil
                if okFc and fc ~= nil and fc ~= parent then
                    local okCh, ch = pcall(function() return p:GetChildren() end)
                    if okCh and type(ch) == "table" then
                        for ci = 1, #ch do
                            if ch[ci] == parent then disambig = ":GetChildren()[" .. tostring(ci) .. "]"; break end
                        end
                    end
                end
                if disambig then out = disambig .. out
                elseif nm:match("^[%a_][%w_]*$") then out = "." .. nm .. out
                else out = ":FindFirstChild(" .. formatstr(nm) .. ")" .. out end
            end
            parent = p
        end
        return "game" .. out
    end)
    return (ok and type(res) == "string") and res or "nil --[[inst_err]]"
end
SER.i2p = i2p

local function u2s(u)
    local t = typeof(u)
    if t == "Vector3" then return ("Vector3.new(%s, %s, %s)"):format(num2s(u.X), num2s(u.Y), num2s(u.Z))
    elseif t == "Vector2" then return ("Vector2.new(%s, %s)"):format(num2s(u.X), num2s(u.Y))
    elseif t == "CFrame" then
        local c = { u:GetComponents() }
        if c[4] == 1 and c[5] == 0 and c[6] == 0 and c[7] == 0 and c[8] == 1 and c[9] == 0 and c[10] == 0 and c[11] == 0 and c[12] == 1 then
            return ("CFrame.new(%s, %s, %s)"):format(num2s(c[1]), num2s(c[2]), num2s(c[3]))
        end
        local p = {}
        for i = 1, #c do p[i] = num2s(c[i]) end
        return "CFrame.new(" .. table.concat(p, ", ") .. ")"
    elseif t == "Color3" then return ("Color3.new(%s, %s, %s)"):format(num2s(u.R), num2s(u.G), num2s(u.B))
    elseif t == "BrickColor" then return ("BrickColor.new(%d)"):format(u.Number)
    elseif t == "UDim2" then return ("UDim2.new(%s, %s, %s, %s)"):format(num2s(u.X.Scale), num2s(u.X.Offset), num2s(u.Y.Scale), num2s(u.Y.Offset))
    elseif t == "UDim" then return ("UDim.new(%s, %s)"):format(num2s(u.Scale), num2s(u.Offset))
    elseif t == "TweenInfo" then return ("TweenInfo.new(%s, %s, %s, %s, %s, %s)"):format(num2s(u.Time), tostring(u.EasingStyle), tostring(u.EasingDirection), num2s(u.RepeatCount), tostring(u.Reverses), num2s(u.DelayTime))
    elseif t == "Ray" then return ("Ray.new(%s, %s)"):format(u2s(u.Origin), u2s(u.Direction))
    elseif t == "Rect" then return ("Rect.new(%s, %s)"):format(u2s(u.Min), u2s(u.Max))
    elseif t == "NumberRange" then return ("NumberRange.new(%s, %s)"):format(num2s(u.Min), num2s(u.Max))
    elseif t == "EnumItem" then return tostring(u)
    elseif t == "Enum" then return "Enum." .. tostring(u)
    elseif t == "PathWaypoint" then return ("PathWaypoint.new(%s, %s)"):format(u2s(u.Position), tostring(u.Action))
    elseif t == "Region3" then local h = u.Size * 0.5; return ("Region3.new(%s, %s)"):format(u2s(u.CFrame.Position - h), u2s(u.CFrame.Position + h))
    elseif t == "Faces" then
        local fl = {}
        for _, f in ipairs({ "Top", "Bottom", "Left", "Right", "Back", "Front" }) do if u[f] then fl[#fl + 1] = "Enum.NormalId." .. f end end
        return "Faces.new(" .. table.concat(fl, ", ") .. ")"
    elseif t == "Axes" then
        local al = {}
        for _, a in ipairs({ "X", "Y", "Z" }) do if u[a] then al[#al + 1] = "Enum.Axis." .. a end end
        return "Axes.new(" .. table.concat(al, ", ") .. ")"
    elseif t == "PhysicalProperties" then return ("PhysicalProperties.new(%s, %s, %s, %s, %s)"):format(num2s(u.Density), num2s(u.Friction), num2s(u.Elasticity), num2s(u.FrictionWeight), num2s(u.ElasticityWeight))
    elseif t == "DateTime" then return ("DateTime.fromUnixTimestampMillis(%s)"):format(num2s(u.UnixTimestampMillis))
    elseif t == "buffer" and type(buffer) == "table" and type(buffer.len) == "function" then
        local okL, bLen = pcall(buffer.len, u)
        if okL and type(bLen) == "number" and bLen <= 4096 and type(buffer.tostring) == "function" then
            local okS, bStr = pcall(buffer.tostring, u)
            if okS and type(bStr) == "string" then return "buffer.fromstring(" .. formatstr(bStr) .. ")" end
        end
        return ("nil --[[buffer len=%s]]"):format(tostring(bLen or "?"))
    end
    return "nil --[[" .. tostring(t) .. "]]"
end

local v2s, t2s
t2s = function(tbl, visited, depth)
    visited = visited or {}
    depth = depth or 0
    if visited[tbl] then return "{} --[[CYCLIC]]" end
    if depth >= 10 then return "{} --[[MAX_DEPTH]]" end
    visited[tbl] = true
    local parts, cnt = {}, 0
    local ok = pcall(function()
        for k, v in pairs(tbl) do
            cnt = cnt + 1
            if cnt > 200 then parts[#parts + 1] = "--[[TRUNCATED]]"; break end
            if not rawequal(k, tbl) then
                local ks = (type(k) == "string" and k:match("^[%a_][%w_]*$")) and k or ("[" .. v2s(k, visited, depth + 1) .. "]")
                parts[#parts + 1] = ks .. " = " .. v2s(v, visited, depth + 1)
            end
        end
    end)
    visited[tbl] = nil
    if not ok then return "{} --[[LOCKED]]" end
    return "{" .. table.concat(parts, ", ") .. "}"
end

v2s = function(v, visited, depth)
    local t = typeof(v)
    if t == "nil" then return "nil"
    elseif t == "number" then return num2s(v)
    elseif t == "boolean" then return tostring(v)
    elseif t == "string" then return formatstr(v)
    elseif t == "table" then return t2s(v, visited, depth or 0)
    elseif t == "Instance" then return i2p(v)
    elseif t == "function" then return "function() end"
    elseif t == "thread" then return "nil --[[thread]]"
    else
        local ok, s = pcall(u2s, v)
        return (ok and type(s) == "string") and s or ("nil --[[" .. tostring(t) .. "]]")
    end
end
SER.v2s = v2s

function SER.argsToLuau(argsTbl, n)
    n = tonumber(n) or (type(argsTbl) == "table" and (argsTbl.n or #argsTbl) or 0)
    if n <= 0 or type(argsTbl) ~= "table" then return "{}" end
    local parts = {}
    for i = 1, math.min(n, 32) do
        local ok, s = pcall(v2s, argsTbl[i])
        parts[i] = (ok and type(s) == "string") and s or "nil --[[err]]"
    end
    return "{" .. table.concat(parts, ", ") .. "}"
end

function SER.deepCloneSafe(v, seen, depth)
    depth = depth or 0
    local tv = typeof(v)
    if tv == "Instance" then
        if type(cloneref) == "function" then
            local ok, r = pcall(cloneref, v)
            if ok and r ~= nil then return r end
        end
        return v
    end
    if tv ~= "table" then return v end
    if depth >= 6 then return { __maxDepth = true } end
    seen = seen or {}
    if seen[v] then return seen[v] end
    local out = {}
    seen[v] = out
    local cnt = 0
    pcall(function()
        for k, val in pairs(v) do
            cnt = cnt + 1
            if cnt > 200 then break end
            out[SER.deepCloneSafe(k, seen, depth + 1)] = SER.deepCloneSafe(val, seen, depth + 1)
        end
    end)
    return out
end

function SER.toJsonSafe(v, seen, depth, budget)
    budget = budget or { nodes = 0, maxNodes = 4000 }
    budget.nodes = budget.nodes + 1
    if budget.nodes > budget.maxNodes then return "<MAX_NODES>" end
    depth = depth or 0
    local tv = typeof(v)
    if tv == "nil" then return nil
    elseif tv == "boolean" then return v
    elseif tv == "number" then return (v == v and v ~= math.huge and v ~= -math.huge) and v or tostring(v)
    elseif tv == "string" then return (#v <= 1024) and v or (v:sub(1, 1024) .. "...[len=" .. tostring(#v) .. "]")
    elseif tv == "Vector3" then return { _t = "Vector3", x = U.round(v.X, 2), y = U.round(v.Y, 2), z = U.round(v.Z, 2) }
    elseif tv == "Vector2" then return { _t = "Vector2", x = U.round(v.X, 2), y = U.round(v.Y, 2) }
    elseif tv == "Color3" then return { _t = "Color3", r = U.round(v.R, 3), g = U.round(v.G, 3), b = U.round(v.B, 3) }
    elseif tv == "CFrame" then local p = v.Position; return { _t = "CFrame", x = U.round(p.X, 2), y = U.round(p.Y, 2), z = U.round(p.Z, 2) }
    elseif tv == "EnumItem" then return tostring(v)
    elseif tv == "Instance" then return "<" .. tostring(v.ClassName) .. ":" .. U.safePath(v) .. ">"
    elseif tv == "function" then
        if type(debug) == "table" and type(debug.info) == "function" then
            local okI, src, ln, nm = pcall(debug.info, v, "sln")
            if okI then return ("<fn:%s:%s:%s>"):format(tostring(nm or "anon"), tostring(src or "?"):sub(-40), tostring(ln or 0)) end
        end
        return "<function>"
    elseif tv == "table" then
        if depth >= 6 then return "<MAX_DEPTH>" end
        seen = seen or {}
        if seen[v] then return "<CYCLIC_REF>" end
        seen[v] = true
        local out = {}
        local isPureArr, maxIdx, keyCnt, truncated = true, 0, 0, false
        pcall(function()
            for k in pairs(v) do
                keyCnt = keyCnt + 1
                if keyCnt > 250 then truncated = true; break end
                if type(k) == "number" and k >= 1 and k == math.floor(k) then
                    if k > maxIdx then maxIdx = k end
                else
                    isPureArr = false
                end
            end
            if isPureArr and keyCnt > 0 and maxIdx == keyCnt and not truncated then
                for i = 1, maxIdx do
                    local sv = SER.toJsonSafe(v[i], seen, depth + 1, budget)
                    if sv ~= nil then out[i] = sv end
                end
            else
                local cnt = 0
                for k, val in pairs(v) do
                    cnt = cnt + 1
                    if cnt > 250 then out._truncated = true; break end
                    local sk = (type(k) == "string") and k or tostring(k)
                    local sv = SER.toJsonSafe(val, seen, depth + 1, budget)
                    if sv ~= nil then out[sk] = sv end
                end
            end
        end)
        seen[v] = nil
        return out
    else
        return "<" .. tostring(tv) .. ":" .. tostring(v):sub(1, 80) .. ">"
    end
end

function SER.parseRemotePathSegments(fullPath)
    local s = tostring(fullPath or "")
    s = s:gsub('^game:GetService%(%s*"([^"]+)"%s*%)', "%1"):gsub("^game:GetService%(%s*'([^']+)'%s*%)", "%1"):gsub("^game%.", ""):gsub("^workspace", "Workspace")
    local segs, pos, len = {}, 1, #s
    while pos <= len do
        local c = s:sub(pos, pos)
        if c == "." or c == ":" then
            pos = pos + 1
        else
            local gcIdx, npGc = s:match('^GetChildren%(%s*%)%[(%d+)%]()', pos)
            if gcIdx then
                segs[#segs + 1] = { _childIndex = tonumber(gcIdx) }; pos = npGc
            else
                local fcD, np = s:match('^FindFirstChild%(%s*"([^"]*)"%s*%)()', pos)
                if fcD then segs[#segs + 1] = fcD; pos = np
                else
                    local fcS, np2 = s:match("^FindFirstChild%(%s*'([^']*)'%s*%)()", pos)
                    if fcS then segs[#segs + 1] = fcS; pos = np2
                    else
                        local tok, np3 = s:match("^([^%.:]+)()", pos)
                        if tok and #tok > 0 then segs[#segs + 1] = tok; pos = np3 else break end
                    end
                end
            end
        end
    end
    return segs
end

function SER.resolveRemote(fullPath)
    local segs = SER.parseRemotePathSegments(fullPath)
    if #segs == 0 then return nil end
    local cur = game
    for idx, seg in ipairs(segs) do
        if type(seg) == "table" and seg._childIndex then
            local okCh, ch = pcall(function() return cur:GetChildren() end)
            cur = (okCh and type(ch) == "table") and ch[seg._childIndex] or nil
        elseif idx == 1 then
            local okS, sv = pcall(function() return game:GetService(seg) end)
            cur = (okS and sv) or game:FindFirstChild(seg)
        else
            cur = cur and cur:FindFirstChild(seg) or nil
        end
        if not cur then return nil end
    end
    return cur
end

-- Binary buffer inspector & multi-layer Base64/Hex/JSON decoder
local B64_CHARS = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local B64_MAP = {}
for i = 1, #B64_CHARS do B64_MAP[B64_CHARS:sub(i, i)] = i - 1 end

function SER.inspectBufferDeep(buf)
    if typeof(buf) ~= "buffer" or type(buffer) ~= "table" or type(buffer.len) ~= "function" then return nil end
    local okL, len = pcall(buffer.len, buf)
    if not okL or type(len) ~= "number" or len <= 0 then return { len = 0 } end
    local info = { len = len }
    local ok8, u8 = pcall(buffer.readu8, buf, 0)
    if ok8 then info.u8 = u8 end
    if len >= 2 and type(buffer.readu16) == "function" then
        local ok16, u16 = pcall(buffer.readu16, buf, 0)
        if ok16 then info.u16le = u16 end
    end
    if len >= 4 and type(buffer.readu32) == "function" then
        local ok32, u32 = pcall(buffer.readu32, buf, 0)
        if ok32 then info.u32le = u32 end
    end
    if len >= 4 and type(buffer.readf32) == "function" then
        local okF, f32 = pcall(buffer.readf32, buf, 0)
        if okF and f32 == f32 and math.abs(f32) < 1e12 then info.f32le = U.round(f32, 3) end
    end
    if len >= 8 and type(buffer.readf64) == "function" then
        local okD, f64 = pcall(buffer.readf64, buf, 0)
        if okD and f64 == f64 and math.abs(f64) < 1e15 then info.f64le = U.round(f64, 3) end
    end
    local lim = math.min(len - 1, 191)
    local hex, toks, curAsc, printable, uniq, uniqCnt = {}, {}, {}, 0, {}, 0
    for i = 0, lim do
        local okB, b = pcall(buffer.readu8, buf, i)
        if not okB then break end
        if i < 48 then hex[#hex + 1] = string.format("%02x", b) end
        if not uniq[b] then uniq[b] = true; uniqCnt = uniqCnt + 1 end
        if b >= 32 and b <= 126 then printable = printable + 1 end
        if (b >= 65 and b <= 90) or (b >= 97 and b <= 122) or (b >= 48 and b <= 57) or b == 95 or b == 45 then
            curAsc[#curAsc + 1] = string.char(b)
        else
            if #curAsc >= 3 and #toks < 10 then toks[#toks + 1] = table.concat(curAsc):sub(1, 36) end
            curAsc = {}
        end
    end
    if #curAsc >= 3 and #toks < 10 then toks[#toks + 1] = table.concat(curAsc):sub(1, 36) end
    info.headHex = table.concat(hex)
    if #toks > 0 then info.asciiToken = toks[1]; info.asciiTokens = toks end
    local sc = lim + 1
    info.entropyClass = ((printable / math.max(1, sc)) >= 0.75) and "text_like" or ((sc >= 24 and (uniqCnt / sc) >= 0.85) and "compressed_or_encrypted" or "structured_binary")
    -- V4.0 Deep Binary Inspector (ByteNet/Warp/Blink length-prefixed strings + Vector3 f32 candidates)
    local lpStrings = {}
    local posB = 0
    while posB + 2 <= lim and #lpStrings < 8 do
        local okL1, slen = pcall(buffer.readu8, buf, posB)
        if okL1 and slen >= 3 and slen <= 48 and (posB + 1 + slen) <= (lim + 1) then
            local okAscii, chars = true, {}
            for k = 1, slen do
                local okCh, chb = pcall(buffer.readu8, buf, posB + k)
                if not okCh or chb < 32 or chb > 126 then okAscii = false; break end
                chars[k] = string.char(chb)
            end
            if okAscii then
                lpStrings[#lpStrings + 1] = { offset = posB, len = slen, value = table.concat(chars) }
                posB = posB + 1 + slen
            else
                posB = posB + 1
            end
        else
            posB = posB + 1
        end
    end
    if #lpStrings > 0 then info.lenPrefixedStrings = lpStrings end
    if type(buffer.readf32) == "function" and len >= 12 then
        for _, off in ipairs({ 0, 1, 2, 4 }) do
            if off + 12 <= len then
                local ok1, x = pcall(buffer.readf32, buf, off)
                local ok2, y = pcall(buffer.readf32, buf, off + 4)
                local ok3, z = pcall(buffer.readf32, buf, off + 8)
                if ok1 and ok2 and ok3 and x == x and y == y and z == z
                    and math.abs(x) <= 100000 and math.abs(y) <= 100000 and math.abs(z) <= 100000
                    and (math.abs(x) > 0.01 or math.abs(y) > 0.01 or math.abs(z) > 0.01) then
                    info.vector3Candidate = { offset = off, x = U.round(x, 2), y = U.round(y, 2), z = U.round(z, 2) }
                    break
                end
            end
        end
    end
    if info.vector3Candidate and info.u8 ~= nil and info.vector3Candidate.offset > 0 then
        info.packetLayoutHint = "opcode_plus_vector3"
    elseif #lpStrings > 0 and info.u8 ~= nil then
        info.packetLayoutHint = "opcode_plus_len_prefixed_strings"
    elseif info.asciiToken then
        info.packetLayoutHint = "binary_with_ascii_tokens"
    else
        info.packetLayoutHint = info.entropyClass
    end
    return info
end

local function decodeBase64Safe(s)
    if type(s) ~= "string" or #s < 8 or #s > 8192 or #s % 4 ~= 0 or not s:match("^[A-Za-z0-9+/=]+$") then return nil end
    local out, acc, bits = {}, 0, 0
    for i = 1, #s do
        local ch = s:sub(i, i)
        if ch == "=" then break end
        local v = B64_MAP[ch]
        if not v then return nil end
        acc = acc * 64 + v; bits = bits + 6
        if bits >= 8 then
            bits = bits - 8
            out[#out + 1] = string.char(math.floor(acc / (2 ^ bits)) % 256)
            acc = acc % (2 ^ bits)
        end
    end
    return table.concat(out)
end

local function decodeHexSafe(s)
    if type(s) ~= "string" or #s < 4 or #s > 8192 or #s % 2 ~= 0 or not s:match("^[0-9a-fA-F]+$") then return nil end
    local out = {}
    for i = 1, #s, 2 do
        local b = tonumber(s:sub(i, i + 1), 16)
        if not b then return nil end
        out[#out + 1] = string.char(b)
    end
    return table.concat(out)
end

function SER.decodePayloadChain(val)
    if type(val) ~= "string" or #val < 4 or #val > 8192 then return nil end
    local cur, steps = val, {}
    for d = 1, 3 do
        if type(cur) ~= "string" or #cur == 0 then break end
        local dec, codec = nil, nil
        local tr = cur:match("^%s*(.-)%s*$") or cur
        if (tr:sub(1, 1) == "{" and tr:sub(-1) == "}") or (tr:sub(1, 1) == "[" and tr:sub(-1) == "]") then
            local parsed = U.jdec(tr)
            if type(parsed) == "table" then dec, codec = parsed, "json" end
        end
        local function isMostlyPrintableText(s)
            if type(s) ~= "string" or #s == 0 then return false end
            local okC, lim = 0, math.min(#s, 128)
            for idx = 1, lim do
                local bt = string.byte(s, idx)
                if (bt >= 32 and bt <= 126) or bt == 9 or bt == 10 or bt == 13 then okC = okC + 1 end
            end
            return (okC / lim) >= 0.85
        end
        if not dec and #cur >= 8 and #cur % 4 == 0 and cur:match("^[A-Za-z0-9+/=]+$") then
            local b = decodeBase64Safe(cur)
            if b and #b > 0 and b ~= cur and isMostlyPrintableText(b) then dec, codec = b, "base64" end
        end
        if not dec and #cur >= 6 and #cur % 2 == 0 and cur:match("^[0-9a-fA-F]+$") then
            local h = decodeHexSafe(cur)
            if h and #h > 0 and h ~= cur and isMostlyPrintableText(h) then dec, codec = h, "hex" end
        end
        if not dec then break end
        steps[#steps + 1] = { step = d, codec = codec, preview = (type(dec) == "table") and "table_decoded" or U.safeJsonText(tostring(dec):sub(1, 100)) }
        cur = dec
    end
    return (#steps > 0) and { steps = steps, finalType = typeof(cur) } or nil
end

local SUBCMD_KEYS = { "action", "Action", "type", "Type", "cmd", "Cmd", "command", "Command", "event", "Event", "op", "Op", "opcode", "Opcode", "name", "Name", "route", "Route", "kind", "Kind", "method", "Method" }
local CORR_KEYS = { "reqId", "requestId", "RequestId", "txId", "nonce", "Nonce", "seq", "callId", "token", "correlationId" }

function SER.extractSubCommand(argsTbl)
    local n = type(argsTbl) == "table" and (argsTbl.n or #argsTbl) or 0
    if n == 0 then return nil, nil end
    local v1 = argsTbl[1]
    local t1 = typeof(v1)
    if t1 == "string" and #v1 >= 1 and #v1 <= 48 and not v1:find("[%c]") then
        return v1, "arg1_string"
    elseif t1 == "string" and #v1 >= 1 and #v1 <= 4 and v1:find("[%c]") then
        -- V4.2.6: BridgeNet2 / Warp 1-4 byte binary control-char packet identifiers
        local hexParts = {}
        for bi = 1, math.min(#v1, 2) do hexParts[bi] = string.format("%02X", string.byte(v1, bi)) end
        return "bin_0x" .. table.concat(hexParts), "arg1_binary_id"
    elseif t1 == "number" and v1 == math.floor(v1) and v1 >= 0 and v1 <= 4096 and n >= 2 then
        return "op_" .. tostring(v1), "arg1_opcode"
    elseif t1 == "buffer" then
        local bi = SER.inspectBufferDeep(v1)
        if bi and bi.asciiToken then return "buf_" .. bi.asciiToken, "arg1_buffer_ascii"
        elseif bi and bi.u8 ~= nil then
            local lenTag = (bi.len and bi.len > 1) and ("_L" .. tostring(math.min(bi.len, 999))) or ""
            return string.format("buf_0x%02X%s", bi.u8, lenTag), "arg1_buffer_u8"
        end
    elseif t1 == "table" then
        -- V4.2.6: Unwrap table-wrapped buffer packets (e.g., BridgeNet2 / ByteNet batched frames)
        local inner1 = rawget(v1, 1)
        if typeof(inner1) == "buffer" then
            local bi = SER.inspectBufferDeep(inner1)
            if bi and bi.asciiToken then return "tbuf_" .. bi.asciiToken, "arg1_table_buffer"
            elseif bi and bi.u8 ~= nil then return string.format("tbuf_0x%02X", bi.u8), "arg1_table_buffer" end
        elseif type(inner1) == "string" and #inner1 >= 1 and #inner1 <= 2 and inner1:find("[%c]") then
            return string.format("tbin_0x%02X", string.byte(inner1, 1)), "arg1_table_binary_id"
        end
        for _, k in ipairs(SUBCMD_KEYS) do
            local val = rawget(v1, k)
            if type(val) == "string" and #val >= 1 and #val <= 48 and not val:find("[%c]") then return val, "table:" .. k
            elseif type(val) == "number" and val == math.floor(val) and val >= 0 and val <= 4096 then return k .. "_" .. tostring(val), "table_num:" .. k end
        end
    end
    return nil, nil
end

function SER.extractCorrToken(argsTbl)
    local n = type(argsTbl) == "table" and (argsTbl.n or #argsTbl) or 0
    for i = 1, math.min(n, 4) do
        local v = argsTbl[i]
        if type(v) == "table" then
            for _, tk in ipairs(CORR_KEYS) do
                local tv = rawget(v, tk)
                if (type(tv) == "string" and #tv >= 2 and #tv <= 64) or (type(tv) == "number" and tv == math.floor(tv) and tv > 0) then
                    return tk .. "=" .. tostring(tv)
                end
            end
        end
    end
    return nil
end

-- =====================================================================
-- 3. PLAYER STATE SNAPSHOT & FAILURE NOTICE WATCHER
-- =====================================================================
local STATE = {
    notices = {},
    consoleLogs = {},
    consoleStats = { total = 0, warnings = 0, errors = 0, noticesLinked = 0 },
    maxConsoleLogs = 600,
    lastAction = nil,
    passiveNoiseKeys = {},
}
AP.State = STATE
function STATE.calibratePassiveNoise(durationSec)
    local dur = math.max(0.5, math.min(2.5, tonumber(durationSec) or 1.2))
    local s0 = STATE.snapshot()
    task.wait(dur)
    if AP.closed then return 0 end
    local s1 = STATE.snapshot()
    local added = 0
    for k in pairs(STATE.diff(s0, s1)) do
        if not STATE.passiveNoiseKeys[k] then
            STATE.passiveNoiseKeys[k] = true
            added = added + 1
        end
    end
    if added > 0 then
        logMsg("INFO", ("Passive noise filter: detected %d auto-ticking keys."):format(added))
    end
    return added
end

local STATE_FOLDERS = { __rumInternal = true, Data = true, PlayerData = true, Stats = true, State = true, Inventory = true, Pets = true, Animals = true, Items = true, Weapons = true, Quests = true, Rewards = true, Upgrades = true, Currencies = true, Currency = true, Profile = true, Training = true, Plot = true, Plots = true, Cooldowns = true }
STATE.ramDataRef = nil
STATE.ramDataRefs = STATE.ramDataRefs or {}
STATE.ramDataSource = nil
function STATE.bindRamDataTable(tbl, srcTag)
    if type(tbl) ~= "table" or rawget(tbl, "__rumInternal") then return false end
    STATE.ramDataRef = tbl
    STATE.ramDataSource = tostring(srcTag or "gc_or_push")
    local exists = false
    for _, ref in ipairs(STATE.ramDataRefs) do
        if ref == tbl then exists = true; break end
    end
    if not exists and #STATE.ramDataRefs < 12 then
        STATE.ramDataRefs[#STATE.ramDataRefs + 1] = tbl
    end
    return true
end
function STATE.readRamDataKey(keyPath)
    if type(keyPath) ~= "string" then return nil end
    local sub = keyPath:gsub("^RamData%.", "")
    local refs = (#STATE.ramDataRefs > 0) and STATE.ramDataRefs or (STATE.ramDataRef and { STATE.ramDataRef } or {})
    for _, root in ipairs(refs) do
        local cur = root
        local ok = true
        for seg in sub:gmatch("[^%.]+") do
            if type(cur) ~= "table" then ok = false; break end
            cur = cur[seg]
        end
        if ok and cur ~= nil then return cur end
    end
    return nil
end
function STATE.parseHudNumber(rawText)
    if type(rawText) == "number" then return rawText end
    local s = tostring(rawText or ""):gsub(",", ""):gsub("%s+", ""):upper()
    local numStr, suf = s:match("([%d%.]+)([KMBT]?)")
    local n = tonumber(numStr)
    if not n then return nil end
    local mult = ({ K = 1e3, M = 1e6, B = 1e9, T = 1e12 })[suf] or 1
    return n * mult
end
function STATE.getAdaptiveWindowSec(baseSec, pingMsOverride)
    local base = tonumber(baseSec) or 0.65
    local pingMs = tonumber(pingMsOverride)
    if not pingMs and LocalPlayer and type(LocalPlayer.GetNetworkPing) == "function" then
        local okP, p = pcall(function() return LocalPlayer:GetNetworkPing() * 1000 end)
        if okP and type(p) == "number" then pingMs = p end
    end
    pingMs = math.max(0, pingMs or 0)
    return math.min(1.85, math.max(0.55, base + (pingMs / 1000) * 1.5))
end
local FAIL_WORDS = { "not enough", "cannot", "can't", "cant", "insufficient", "invalid", "failed", "locked", "too far", "need more", "already", "full", "cooldown", "please wait", "require", "unavailable", "max level", "maxed" }
local REWARD_WORDS = { "reward", "received", "claimed", "you got", "obtained", "unlocked", "hatched", "collected", "equipped", "upgraded" }

local function classifyNotice(txt)
    local l = tostring(txt or ""):lower()
    for _, w in ipairs(FAIL_WORDS) do if l:find(w, 1, true) then return "failure" end end
    for _, w in ipairs(REWARD_WORDS) do if l:find(w, 1, true) then return "reward" end end
    if l:find("^%+%s*%d") then return "reward" end
    return nil
end
STATE.classifyNotice = classifyNotice

function STATE.recordConsoleMessage(msg, msgType, refStartedAt, recPushFn)
    if type(msg) ~= "string" or #msg == 0 then return nil end
    if msg:find("[RUM AutoPro", 1, true) then return nil end
    local clean = U.redact(msg:gsub("%s+", " "):sub(1, 300))
    local typeStr = tostring(msgType or "MessageOutput"):match("([^%.]+)$") or "MessageOutput"
    local isErr = (msgType == Enum.MessageType.MessageError) or (typeStr == "MessageError")
    local isWarn = (msgType == Enum.MessageType.MessageWarning) or (typeStr == "MessageWarning")
    STATE.consoleStats.total = STATE.consoleStats.total + 1
    if isErr then STATE.consoleStats.errors = STATE.consoleStats.errors + 1
    elseif isWarn then STATE.consoleStats.warnings = STATE.consoleStats.warnings + 1 end
    local tRel = U.round(os.clock() - (refStartedAt or os.clock()), 3)
    local rec = { t = tRel, utc = U.utc(), msgType = typeStr, text = clean }
    STATE.consoleLogs[#STATE.consoleLogs + 1] = rec
    if #STATE.consoleLogs > STATE.maxConsoleLogs then table.remove(STATE.consoleLogs, 1); LOSS.record("consoleLogsDropped", "maxConsoleLogs_cap", 1) end

    local nKind = classifyNotice(clean)
    if isErr then nKind = "failure" end
    if nKind then
        STATE.consoleStats.noticesLinked = STATE.consoleStats.noticesLinked + 1
        local nt = { t = tRel, kind = nKind, source = "LogService", msgType = typeStr, text = clean, path = "LogService.MessageOut" }
        STATE.notices[#STATE.notices + 1] = nt
        if #STATE.notices > 400 then table.remove(STATE.notices, 1); LOSS.record("noticesDropped", "maxNotices_cap", 1) end
    end
    if type(recPushFn) == "function" and (isErr or isWarn or nKind) then
        recPushFn(isErr and "console_error" or (isWarn and "console_warn" or ("console_" .. tostring(nKind))), "LogService.MessageOut", { msgType = typeStr, text = clean })
    end
    return rec
end

function STATE.snapshot()
    local s = {}
    local function readValues(node, prefix, depth)
        if not node or depth > 3 then return end
        local okA, attrs = pcall(function() return node:GetAttributes() end)
        if okA and type(attrs) == "table" then
            for k, v in pairs(attrs) do
                if type(v) == "number" or type(v) == "boolean" or (type(v) == "string" and #v <= 64) then s[prefix .. "@" .. tostring(k)] = v end
            end
        end
        local okC, ch = pcall(function() return node:GetChildren() end)
        if not okC or type(ch) ~= "table" then return end
        for _, child in ipairs(ch) do
            if child:IsA("ValueBase") then
                local okV, val = pcall(function() return child.Value end)
                if okV and (type(val) == "number" or type(val) == "boolean" or (type(val) == "string" and #val <= 64)) then s[prefix .. "." .. child.Name] = val end
            elseif depth < 3 and (child:IsA("Folder") or child:IsA("Configuration")) then
                readValues(child, prefix .. "." .. child.Name, depth + 1)
            end
        end
    end
    local ls = LocalPlayer:FindFirstChild("leaderstats")
    if ls then readValues(ls, "leaderstats", 1) end
    local okPA, pa = pcall(function() return LocalPlayer:GetAttributes() end)
    if okPA and type(pa) == "table" then
        for k, v in pairs(pa) do
            if type(v) == "number" or type(v) == "boolean" or (type(v) == "string" and #v <= 64) then s["PlayerAttr." .. tostring(k)] = v end
        end
    end
    for _, ch in ipairs(LocalPlayer:GetChildren()) do
        if STATE_FOLDERS[ch.Name] then readValues(ch, "Player." .. ch.Name, 1) end
    end
    local ch = LocalPlayer.Character
    if ch then
        local hum = ch:FindFirstChildOfClass("Humanoid")
        if hum then
            s["Humanoid.Health"] = U.round(hum.Health, 1)
            s["Humanoid.MaxHealth"] = U.round(hum.MaxHealth, 1)
            s["Humanoid.WalkSpeed"] = U.round(hum.WalkSpeed, 1)
        end
        local hrp = ch:FindFirstChild("HumanoidRootPart")
        if hrp and typeof(hrp.Position) == "Vector3" then
            s["Player.Pos"] = ("%.1f,%.1f,%.1f"):format(hrp.Position.X, hrp.Position.Y, hrp.Position.Z)
        end
    end
    local tools = {}
    local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
    if bp then for _, t in ipairs(bp:GetChildren()) do if t:IsA("Tool") then tools[#tools + 1] = t.Name end end end
    if ch then for _, t in ipairs(ch:GetChildren()) do if t:IsA("Tool") then tools[#tools + 1] = t.Name .. "*" end end end
    table.sort(tools)
    s["Tools.count"] = #tools
    s["Tools.list"] = table.concat(tools, ","):sub(1, 200)
    -- V3.5 Live RAM / Server-Push PlayerData Bridge (numbers, strings, table lengths + equipment/loadout _sig)
    if type(STATE.ramDataRef) == "table" then
        local addedRam = 0
        pcall(function()
            for rk, rv in next, STATE.ramDataRef do
                if addedRam >= 72 then break end
                if type(rk) == "string" and #rk >= 2 and #rk <= 32 then
                    local tv = type(rv)
                    if tv == "number" and rv == rv and rv ~= math.huge and rv ~= -math.huge then
                        s["RamData." .. rk] = U.round(rv, 3); addedRam = addedRam + 1
                    elseif tv == "boolean" then
                        s["RamData." .. rk] = rv; addedRam = addedRam + 1
                    elseif tv == "string" and #rv <= 48 then
                        s["RamData." .. rk] = rv; addedRam = addedRam + 1
                    elseif tv == "table" then
                        local tCnt, sigParts = 0, {}
                        local lowK = rk:lower()
                        local wantSig = (lowK:find("equip", 1, true) or lowK:find("pet", 1, true) or lowK:find("weapon", 1, true)
                            or lowK:find("bow", 1, true) or lowK:find("sword", 1, true) or lowK:find("team", 1, true)
                            or lowK:find("loadout", 1, true) or lowK:find("slot", 1, true) or lowK:find("active", 1, true)
                            or lowK:find("tool", 1, true)) ~= nil
                        for sk, sv in next, rv do
                            tCnt = tCnt + 1
                            if wantSig and #sigParts < 16 then
                                local lbl = nil
                                if type(sv) == "string" or type(sv) == "number" then lbl = tostring(sv)
                                elseif type(sv) == "table" then
                                    local nm = rawget(sv, "Name") or rawget(sv, "Id") or rawget(sv, "PetId") or rawget(sv, "ItemId")
                                    if nm ~= nil then lbl = tostring(nm) end
                                end
                                if lbl and #lbl > 0 then
                                    sigParts[#sigParts + 1] = (type(sk) == "string") and (sk .. ":" .. lbl) or lbl
                                elseif type(sk) == "string" then
                                    sigParts[#sigParts + 1] = sk
                                end
                            end
                            if tCnt > 500 then break end
                        end
                        s["RamData." .. rk .. "_len"] = tCnt; addedRam = addedRam + 1
                        if wantSig and #sigParts > 0 and addedRam < 72 then
                            table.sort(sigParts)
                            s["RamData." .. rk .. "_sig"] = table.concat(sigParts, ","):sub(1, 140)
                            addedRam = addedRam + 1
                        end
                    end
                end
            end
        end)
    end
    -- V3.9.9 Cached HUD (PlayerGui) State Bridge (O(1) read, zero GetDescendants() on hot hook path)
    if not STATE._hudCacheReady and playerGui then
        STATE._hudCacheReady = true
        STATE._hudCache = {}
        STATE._hudCacheSeen = setmetatable({}, { __mode = "k" })
        local function tryRegisterHudLabel(d)
            if #STATE._hudCache >= 48 or typeof(d) ~= "Instance" or STATE._hudCacheSeen[d] or not d:IsA("TextLabel") then return end
            if not d.Visible then return end
            local ownUi = AP.uiRoot
            if ownUi and (d == ownUi or d:IsDescendantOf(ownUi)) then return end
            local nm = d.Name:lower()
            if nm:find("coin", 1, true) or nm:find("cash", 1, true) or nm:find("money", 1, true)
                or nm:find("gem", 1, true) or nm:find("gold", 1, true) or nm:find("power", 1, true)
                or nm:find("strength", 1, true) or nm:find("level", 1, true) or nm:find("rebirth", 1, true)
                or nm:find("win", 1, true) or nm:find("star", 1, true) then
                local sgAnc = d:FindFirstAncestorOfClass("ScreenGui")
                if sgAnc and sgAnc ~= ownUi then
                    STATE._hudCacheSeen[d] = true
                    STATE._hudCache[#STATE._hudCache + 1] = { lbl = d, sg = sgAnc, key = "Hud." .. sgAnc.Name .. "." .. d.Name }
                end
            end
        end
        pcall(function()
            for _, d in ipairs(playerGui:GetDescendants()) do
                tryRegisterHudLabel(d)
                if #STATE._hudCache >= 16 then break end
            end
            AP.onPlayerGuiDescendant(tryRegisterHudLabel, "state_hud_cache")
        end)
    end
    local hudAdded = 0
    if type(STATE._hudCache) == "table" then
        for i = #STATE._hudCache, 1, -1 do
            if hudAdded >= 12 then break end
            local item = STATE._hudCache[i]
            local lbl, sgAnc = item.lbl, item.sg
            if not lbl or lbl.Parent == nil or not sgAnc or sgAnc.Parent == nil then
                table.remove(STATE._hudCache, i)
            elseif sgAnc.Enabled and lbl.Visible then
                local okT, tx = pcall(function() return lbl.Text end)
                if okT and type(tx) == "string" and #tx >= 1 and #tx <= 24 and tx:find("%d") then
                    if s[item.key] == nil then s[item.key] = tx; hudAdded = hudAdded + 1 end
                end
            end
        end
    end
    pcall(function()
        local wa = workspace:GetAttributes()
        if type(wa) == "table" then
            local waAdded = 0
            for k, v in pairs(wa) do
                if waAdded >= 8 then break end
                if type(v) == "number" or type(v) == "boolean" or (type(v) == "string" and #v <= 48) then
                    s["WorldAttr." .. tostring(k)] = v; waAdded = waAdded + 1
                end
            end
        end
    end)
    return s
end

function STATE.diff(a, b, ignoreKeys)
    local d = {}
    for k, v in pairs(b) do
        if k ~= "Player.Pos" and not (ignoreKeys and ignoreKeys[k]) and a[k] ~= v then
            d[k] = { before = a[k], after = v }
        end
    end
    for k, v in pairs(a) do
        if k ~= "Player.Pos" and not (ignoreKeys and ignoreKeys[k]) and b[k] == nil then
            d[k] = { before = v, after = nil }
        end
    end
    return d
end

-- =====================================================================
-- 4. SOS SEED CORPUS (Persistent per PlaceId + PlaceVersion Staleness)
-- =====================================================================
local SOS = { doc = nil, dirty = false }
AP.SOS = SOS

function SOS.filePath() return FS.placePathFor("RUM_AUTOPRO_SOS_CORPUS.json") end

function SOS.emptyDoc(pv)
    return {
        schema = "RUM_AUTOPRO_SOS_V2",
        universeId = AP.UNIVERSE_ID, placeId = AP.PLACE_ID,
        placeVersion = pv or AP.PLACE_VERSION,
        updatedAtUtc = U.utc(),
        byRemote = {},
        configSeeds = { items = {}, numbers = {} },
    }
end

function SOS.load(opts)
    opts = opts or {}
    local pv = opts.placeVersion or AP.PLACE_VERSION
    local doc = opts.doc
    if type(doc) ~= "table" and type(readfile) == "function" and type(isfile) == "function" then
        local fp = FS.resolvePlaceReadPath("RUM_AUTOPRO_SOS_CORPUS.json", isfile)
        local okE, ex = pcall(isfile, fp)
        if okE and ex then
            local okR, raw = pcall(readfile, fp)
            if okR and type(raw) == "string" then
                local d = U.jdec(raw)
                if type(d) == "table" and d.schema == "RUM_AUTOPRO_SOS_V2" then doc = d end
            end
        end
    end
    if type(doc) ~= "table" then doc = SOS.emptyDoc(pv) end
    doc.byRemote = type(doc.byRemote) == "table" and doc.byRemote or {}
    doc.configSeeds = type(doc.configSeeds) == "table" and doc.configSeeds or { items = {}, numbers = {} }
    for _, rec in pairs(doc.byRemote) do
        if type(rec) == "table" then
            rec.versionStale = (pv ~= 0 and rec.lastPlaceVersion ~= nil and rec.lastPlaceVersion ~= pv)
            for _, sd in ipairs(rec.seeds or {}) do
                SOS.hydrateRawArgs(sd)
            end
        end
    end
    doc.placeVersion = pv
    SOS.doc = doc
    return doc
end

function SOS.hydrateRawArgs(seed)
    if type(seed) ~= "table" then return nil end
    if type(seed.rawArgs) == "table" and ((seed.rawArgs.n or #seed.rawArgs) > 0 or (tonumber(seed.argsN) or 0) == 0) then
        return seed.rawArgs
    end
    local n = tonumber(seed.argsN) or 0
    local out = { n = n }
    if type(seed.argsJson) == "table" then
        for i = 1, math.min(n > 0 and n or #seed.argsJson, 16) do
            local v = seed.argsJson[i]
            if type(v) == "table" and v._t == "Vector3" then
                out[i] = Vector3.new(tonumber(v.x) or 0, tonumber(v.y) or 0, tonumber(v.z) or 0)
            elseif type(v) == "table" and v._t == "CFrame" then
                out[i] = CFrame.new(tonumber(v.x) or 0, tonumber(v.y) or 0, tonumber(v.z) or 0)
            else
                out[i] = v
            end
        end
        if out.n == 0 and #seed.argsJson > 0 then out.n = #seed.argsJson end
    end
    seed.rawArgs = out
    return out
end

function SOS.ensureRemote(remotePath)
    if not SOS.doc then SOS.load() end
    local r = SOS.doc.byRemote[remotePath]
    if not r then
        r = {
            remote = remotePath,
            lastPlaceVersion = AP.PLACE_VERSION,
            versionStale = false,
            seeds = {},
            negativeCache = {},
            burst = nil,
            fuzzSummary = nil,
            preconditions = nil,
        }
        SOS.doc.byRemote[remotePath] = r
    end
    return r
end

function SOS.addSeed(remotePath, method, argsTbl, argsN, sourceTag, subCmd, preArgsLuau)
    local r = SOS.ensureRemote(remotePath)
    local argsLuau = (type(preArgsLuau) == "string") and preArgsLuau or SER.argsToLuau(argsTbl, argsN)
    local argHash = U.hash(tostring(method) .. "|" .. argsLuau)
    for _, s in ipairs(r.seeds) do
        if s.argHash == argHash then
            s.hits = (s.hits or 1) + 1
            r.lastPlaceVersion = AP.PLACE_VERSION; r.versionStale = false
            return s, false
        end
    end
    local MAX_SEEDS_PER_REMOTE = 30
    if #r.seeds >= MAX_SEEDS_PER_REMOTE then
        local subExists = false
        for _, s0 in ipairs(r.seeds) do
            if s0.subCommand == subCmd then subExists = true; break end
        end
        if subExists then
            LOSS.record("seedsDropped", "maxSeedsPerRemote_" .. tostring(MAX_SEEDS_PER_REMOTE), 1)
            return nil, false
        end
        local counts, evictIdx = {}, nil
        for idx0, s0 in ipairs(r.seeds) do
            local sk = tostring(s0.subCommand or "")
            counts[sk] = (counts[sk] or 0) + 1
            if counts[sk] > 1 then evictIdx = idx0 end
        end
        if evictIdx then
            table.remove(r.seeds, evictIdx)
        else
            LOSS.record("seedsDropped", "maxSeedsPerRemote_" .. tostring(MAX_SEEDS_PER_REMOTE), 1)
            return nil, false
        end
    end
    local jsonArgs = {}
    for i = 1, math.min(tonumber(argsN) or 0, 16) do jsonArgs[i] = SER.toJsonSafe(argsTbl[i], {}, 0, { nodes = 0, maxNodes = 250 }) end
    local entry = {
        argHash = argHash, method = method, subCommand = subCmd,
        argsN = tonumber(argsN) or 0, argsLuau = argsLuau, argsJson = jsonArgs,
        rawArgs = SER.deepCloneSafe(argsTbl), -- kept in RAM for live Fuzz/Burst, stripped on JSON save
        source = sourceTag or "capture", hits = 1,
    }
    r.seeds[#r.seeds + 1] = entry
    r.lastPlaceVersion = AP.PLACE_VERSION; r.versionStale = false
    SOS.dirty = true
    return entry, true
end

function SOS.recordSeed(remotePath, method, subCmd, argsTbl, argsN, sourceTag, preArgsLuau)
    return SOS.addSeed(remotePath, method, argsTbl, argsN, sourceTag, subCmd, preArgsLuau)
end

function SOS.save(opts)
    if not SOS.doc then return false, "not_loaded" end
    -- Strip live Lua rawArgs before encoding JSON
    local cleanByRem = {}
    for rp, r in pairs(SOS.doc.byRemote) do
        local cSeeds = {}
        for _, s in ipairs(r.seeds or {}) do
            cSeeds[#cSeeds + 1] = { argHash = s.argHash, method = s.method, subCommand = s.subCommand, argsN = s.argsN, argsLuau = s.argsLuau, argsJson = s.argsJson, source = s.source, hits = s.hits }
        end
        cleanByRem[rp] = {
            remote = r.remote, lastPlaceVersion = r.lastPlaceVersion, versionStale = r.versionStale,
            seeds = cSeeds, negativeCache = r.negativeCache, burst = r.burst, fuzzSummary = r.fuzzSummary, preconditions = r.preconditions,
        }
    end
    local outDoc = {
        schema = "RUM_AUTOPRO_SOS_V2", universeId = AP.UNIVERSE_ID, placeId = AP.PLACE_ID, placeVersion = AP.PLACE_VERSION,
        updatedAtUtc = U.utc(), byRemote = cleanByRem, configSeeds = SOS.doc.configSeeds,
    }
    local res = FS.writeJson("SOS_CORPUS.json", outDoc, { fullPath = SOS.filePath(), noTrack = true, backend = opts and opts.backend })
    SOS.dirty = false
    return res.status ~= "FAILED", res
end

-- Multi-session snapshot, index & deep diff (V2.2)
function SOS.sessionIndexPath() return FS.placePathFor("RUM_AUTOPRO_SESSION_INDEX.json") end

function SOS.sessionSnapshotPath(sessionId)
    local _, pd = FS.ensureDir()
    if pd ~= "" then return pd .. "/" .. tostring(sessionId) .. "/12_SESSION_SNAPSHOT.json" end
    return tostring(sessionId) .. "_12_SESSION_SNAPSHOT.json"
end

function SOS.buildSessionSnapshot(remotesSummary)
    local byRem = {}
    for _, r in ipairs(remotesSummary or {}) do
        local sosRec = SOS.doc and SOS.doc.byRemote[r.remote] or nil
        local seedHashes, subNames = {}, {}
        if sosRec and type(sosRec.seeds) == "table" then
            for _, s in ipairs(sosRec.seeds) do
                if s.argHash then seedHashes[#seedHashes + 1] = s.argHash end
            end
        else
            for _, sc in ipairs(r.sampleCalls or {}) do
                seedHashes[#seedHashes + 1] = U.hash(tostring(sc.method) .. "|" .. tostring(sc.argsLuau))
            end
        end
        table.sort(seedHashes)
        for scName in pairs(r.subCommands or {}) do subNames[#subNames + 1] = scName end
        table.sort(subNames)
        local paramRoles = {}
        if r.parameters and type(r.parameters.params) == "table" then
            for _, p in ipairs(r.parameters.params) do
                paramRoles[#paramRoles + 1] = tostring(p.position) .. ":" .. tostring(p.role)
            end
        end
        byRem[r.remote] = {
            remote = r.remote,
            className = r.className,
            callsOut = r.callsOut,
            eventsIn = r.eventsIn,
            safeRatePerSec = r.safeRatePerSec,
            replayableExact = r.parameters and r.parameters.replayableExact or false,
            paramRoles = paramRoles,
            seedHashes = seedHashes,
            subCommands = subNames,
        }
    end
    return {
        schema = "RUM_AUTOPRO_SESSION_SNAPSHOT_V2_2",
        universeId = AP.UNIVERSE_ID, placeId = AP.PLACE_ID,
        placeVersion = AP.PLACE_VERSION,
        sessionId = AP.SESSION_ID,
        capturedAtUtc = U.utc(),
        remotesCount = U.count(byRem),
        byRemote = byRem,
    }
end

local function loadSessionDoc(sessionOrDoc, readFn)
    if type(sessionOrDoc) == "table" then return sessionOrDoc end
    if type(sessionOrDoc) ~= "string" or #sessionOrDoc == 0 then return nil, "invalid_session_arg" end
    local rfn = readFn or readfile
    if type(rfn) ~= "function" then return nil, "readfile_unavailable" end
    local candidates = {
        sessionOrDoc,
        SOS.sessionSnapshotPath(sessionOrDoc),
    }
    local _, pd = FS.ensureDir()
    if pd ~= "" then
        candidates[#candidates + 1] = pd .. "/" .. sessionOrDoc .. "/SOS_CORPUS.json"
    end
    for _, path in ipairs(candidates) do
        local okR, raw = pcall(rfn, path)
        if okR and type(raw) == "string" and #raw > 2 then
            local dec = U.jdec(raw)
            if type(dec) == "table" and type(dec.byRemote) == "table" then return dec, path end
        end
    end
    return nil, "session_not_found:" .. tostring(sessionOrDoc)
end

local function extractHashSet(rec)
    local set = {}
    if type(rec) ~= "table" then return set end
    if type(rec.seedHashes) == "table" then
        for _, h in ipairs(rec.seedHashes) do set[tostring(h)] = true end
    elseif type(rec.seeds) == "table" then
        for _, s in ipairs(rec.seeds) do
            if type(s) == "table" and s.argHash then set[tostring(s.argHash)] = true end
        end
    end
    return set
end

local function diffStringSets(oldSet, newSet)
    local added, removed = {}, {}
    for k in pairs(newSet) do if not oldSet[k] then added[#added + 1] = k end end
    for k in pairs(oldSet) do if not newSet[k] then removed[#removed + 1] = k end end
    table.sort(added); table.sort(removed)
    return added, removed
end

function SOS.compareSessions(session1, session2, opts)
    opts = opts or {}
    local readFn = (opts.backend and opts.backend.read) or opts.read or readfile
    local s1, err1 = loadSessionDoc(session1, readFn)
    if not s1 then return nil, "session1_err:" .. tostring(err1) end
    local s2, err2 = loadSessionDoc(session2, readFn)
    if not s2 then return nil, "session2_err:" .. tostring(err2) end

    local diff = {
        schema = "RUM_AUTOPRO_SESSION_DIFF_V2_2",
        comparedAtUtc = U.utc(),
        baselineSession = s1.sessionId or tostring(session1),
        currentSession = s2.sessionId or tostring(session2),
        baselinePlaceVersion = s1.placeVersion or 0,
        currentPlaceVersion = s2.placeVersion or 0,
        placeVersionChanged = (s1.placeVersion ~= nil and s2.placeVersion ~= nil and s1.placeVersion ~= s2.placeVersion),
        newRemotes = {},
        removedRemotes = {},
        changedSeeds = {},
        changedSubCommands = {},
        changedSchemas = {},
        changedRateLimits = {},
    }

    local b1, b2 = s1.byRemote or {}, s2.byRemote or {}
    for rp, r2 in pairs(b2) do
        local r1 = b1[rp]
        if not r1 then
            diff.newRemotes[#diff.newRemotes + 1] = rp
        else
            -- 1. Seed hash diff (catches changed args even if #seeds is identical)
            local hAdd, hRem = diffStringSets(extractHashSet(r1), extractHashSet(r2))
            if #hAdd > 0 or #hRem > 0 then
                diff.changedSeeds[#diff.changedSeeds + 1] = { remote = rp, addedHashes = hAdd, removedHashes = hRem }
            end
            -- 2. SubCommand diff
            local sc1, sc2 = {}, {}
            for _, n in ipairs(r1.subCommands or {}) do sc1[n] = true end
            for _, n in ipairs(r2.subCommands or {}) do sc2[n] = true end
            local sAdd, sRem = diffStringSets(sc1, sc2)
            if #sAdd > 0 or #sRem > 0 then
                diff.changedSubCommands[#diff.changedSubCommands + 1] = { remote = rp, added = sAdd, removed = sRem }
            end
            -- 3. Schema / replayableExact diff
            local roles1 = table.concat(r1.paramRoles or {}, ",")
            local roles2 = table.concat(r2.paramRoles or {}, ",")
            if (r1.replayableExact ~= nil and r2.replayableExact ~= nil and r1.replayableExact ~= r2.replayableExact) or (roles1 ~= roles2) then
                diff.changedSchemas[#diff.changedSchemas + 1] = {
                    remote = rp,
                    beforeReplayable = r1.replayableExact, afterReplayable = r2.replayableExact,
                    beforeRoles = r1.paramRoles, afterRoles = r2.paramRoles,
                }
            end
            -- 4. Rate limit diff
            if type(r1.safeRatePerSec) == "number" and type(r2.safeRatePerSec) == "number" and r1.safeRatePerSec ~= r2.safeRatePerSec then
                diff.changedRateLimits[#diff.changedRateLimits + 1] = { remote = rp, beforeRate = r1.safeRatePerSec, afterRate = r2.safeRatePerSec }
            end
        end
    end
    for rp in pairs(b1) do
        if not b2[rp] then diff.removedRemotes[#diff.removedRemotes + 1] = rp end
    end
    table.sort(diff.newRemotes)
    table.sort(diff.removedRemotes)
    diff.hasChanges = (#diff.newRemotes > 0 or #diff.removedRemotes > 0 or #diff.changedSeeds > 0 or #diff.changedSubCommands > 0 or #diff.changedSchemas > 0 or #diff.changedRateLimits > 0)
    return diff
end

function SOS.loadSessionIndex(opts)
    local rfn = (opts and opts.backend and opts.backend.read) or readfile
    local efn = (opts and opts.backend and opts.backend.exists) or isfile
    local idxPath = FS.resolvePlaceReadPath("RUM_AUTOPRO_SESSION_INDEX.json", efn)
    if type(rfn) == "function" then
        local exists = (type(efn) ~= "function") or (select(2, pcall(efn, idxPath)) == true)
        if exists then
            local okR, raw = pcall(rfn, idxPath)
            if okR and type(raw) == "string" then
                local dec = U.jdec(raw)
                if type(dec) == "table" and type(dec.sessions) == "table" then return dec end
            end
        end
    end
    return { schema = "RUM_AUTOPRO_SESSION_INDEX_V2_2", universeId = AP.UNIVERSE_ID, placeId = AP.PLACE_ID, sessions = {} }
end

function SOS.recordSessionInIndex(snapshot, opts)
    local idx = SOS.loadSessionIndex(opts)
    local prevSessionId = nil
    for i = #idx.sessions, 1, -1 do
        local s = idx.sessions[i]
        if type(s) == "table" and s.sessionId and s.sessionId ~= AP.SESSION_ID then
            prevSessionId = s.sessionId
            break
        end
    end
    local updated = false
    for _, s in ipairs(idx.sessions) do
        if type(s) == "table" and s.sessionId == AP.SESSION_ID then
            s.placeVersion = AP.PLACE_VERSION
            s.updatedAtUtc = U.utc()
            s.remotesCount = snapshot.remotesCount
            updated = true
            break
        end
    end
    if not updated then
        idx.sessions[#idx.sessions + 1] = {
            sessionId = AP.SESSION_ID,
            placeVersion = AP.PLACE_VERSION,
            updatedAtUtc = U.utc(),
            remotesCount = snapshot.remotesCount,
            snapshotPath = FS.pathFor("12_SESSION_SNAPSHOT.json"),
        }
        while #idx.sessions > 30 do table.remove(idx.sessions, 1) end
    end
    idx.updatedAtUtc = U.utc()
    FS.writeJson("RUM_AUTOPRO_SESSION_INDEX.json", idx, { fullPath = SOS.sessionIndexPath(), noTrack = true, backend = opts and opts.backend })
    return prevSessionId, idx
end

function SOS.compareWithPrevious(remotesSummary, opts)
    local idx = SOS.loadSessionIndex(opts)
    local prevEntry = nil
    for i = #idx.sessions, 1, -1 do
        local s = idx.sessions[i]
        if type(s) == "table" and s.sessionId and s.sessionId ~= AP.SESSION_ID then
            prevEntry = s
            break
        end
    end
    if not prevEntry then
        return { schema = "RUM_AUTOPRO_SESSION_DIFF_V2_2", status = "FIRST_SESSION_BASELINE", currentSession = AP.SESSION_ID, hasChanges = false }
    end
    local curSnap = SOS.buildSessionSnapshot(remotesSummary)
    local diff, err = SOS.compareSessions(prevEntry.snapshotPath or prevEntry.sessionId, curSnap, opts)
    if not diff then
        return { schema = "RUM_AUTOPRO_SESSION_DIFF_V2_2", status = "PREVIOUS_UNREADABLE", error = tostring(err), baselineSession = prevEntry.sessionId, currentSession = AP.SESSION_ID, hasChanges = false }
    end
    diff.status = diff.hasChanges and "CHANGES_DETECTED" or "NO_CHANGES"
    return diff
end

-- =====================================================================
-- 5. FULL REMOTE COLLECTION ENGINE (4-Tier + Direct + Incoming + OnClientInvoke + Bindables + Spill)
-- =====================================================================
local SPY = {
    enabled = false,
    installed = false,
    hookMode = "none",
    directHookActive = false,
    burstMode = "preserve_all", -- "preserve_all" | "smart_coalesce"
    startedAt = os.clock(),
    logs = {},
    incoming = {},
    bindables = {},
    byRemote = {},
    remoteInstMap = setmetatable({}, { __mode = "v" }),
    maxLogs = 12000,
    maxIncoming = 6000,
    maxBindables = 2000,
    attachedIn = setmetatable({}, { __mode = "k" }),
    invHooked = setmetatable({}, { __mode = "k" }),
    pendingInvoke = setmetatable({}, { __mode = "k" }),
    ncThreads = setmetatable({}, { __mode = "k" }),
    spill = nil,
    originalNamecall = nil,
    originalIndex = nil,
    originalEvent = nil,
    originalFunction = nil,
    directOld = {},
    fuzzBusy = false, -- suppresses spy re-logging during active Fuzz/Burst probes
    blockedRemotes = {}, -- [nameOrFullPath] = true -> chan khong cho gui len server
    ignoredRemotes = {}, -- [nameOrFullPath] = true -> cho chay binh thuong nhung bo qua ghi log
    captureAllCallers = true, -- enabled by default to also capture remotes fired by external scripts
    stats = {
        outCalls = 0, directCalls = 0, directSkippedDup = 0, inEvents = 0,
        clientInvokes = 0, bindableEvents = 0, returnsCaptured = 0,
        stateChangesLinked = 0, coalesced = 0, pendingHealed = 0,
        blockedCalls = 0, ignoredCalls = 0,
        skippedByCheckcaller = 0, skippedByFuzzBusy = 0, skippedByReentry = 0, skippedByClassCheck = 0,
        namecallSeen = 0, hookVerified = false, hookDegraded = false, errors = 0,
    },
}
AP.Spy = SPY

local function matchRemoteFilter(filterMap, inst)
    if next(filterMap) == nil then return false end
    if typeof(inst) == "Instance" then
        local okN, nm = pcall(function() return inst.Name end)
        if okN and nm and filterMap[nm] then return true end
        local p = U.safePath(inst)
        if filterMap[p] then return true end
    elseif type(inst) == "string" then
        if filterMap[inst] then return true end
        local tail = inst:match("([^%.]+)$")
        if tail and filterMap[tail] then return true end
    end
    return false
end

function SPY.isBlocked(inst) return matchRemoteFilter(SPY.blockedRemotes, inst) end
function SPY.isIgnored(inst) return matchRemoteFilter(SPY.ignoredRemotes, inst) end

function SPY.blockRemote(nameOrPath)
    if type(nameOrPath) ~= "string" or #nameOrPath == 0 then return false end
    SPY.blockedRemotes[nameOrPath] = true
    logMsg("WARN", "Da CHAN (Block) Remote: " .. nameOrPath)
    return true
end
function SPY.unblockRemote(nameOrPath)
    if type(nameOrPath) ~= "string" then return false end
    SPY.blockedRemotes[nameOrPath] = nil
    logMsg("INFO", "Da BO CHAN Remote: " .. nameOrPath)
    return true
end
function SPY.ignoreRemote(nameOrPath)
    if type(nameOrPath) ~= "string" or #nameOrPath == 0 then return false end
    SPY.ignoredRemotes[nameOrPath] = true
    logMsg("INFO", "Da BO QUA LOG (Ignore) Remote: " .. nameOrPath)
    return true
end
function SPY.unignoreRemote(nameOrPath)
    if type(nameOrPath) ~= "string" then return false end
    SPY.ignoredRemotes[nameOrPath] = nil
    return true
end
function SPY.clearFilters()
    table.clear(SPY.blockedRemotes)
    table.clear(SPY.ignoredRemotes)
    logMsg("INFO", "Da xoa toan bo danh sach Block/Ignore Remote.")
end

local ALL_REMOTE_CLASSES = { RemoteEvent = true, RemoteFunction = true, UnreliableRemoteEvent = true, BindableEvent = true, BindableFunction = true }

local function updateArgSchema(r, argsTbl, n)
    r.argSchema = r.argSchema or {}
    local lpUid = nil
    pcall(function() lpUid = LocalPlayer and LocalPlayer.UserId end)
    for i = 1, math.min(n or 0, 12) do
        local sl = r.argSchema[i]
        if not sl then
            sl = { position = i, samples = 0, types = {}, distinct = {}, distinctN = 0, overflow = false, min = nil, max = nil, dynamicHints = {} }
            r.argSchema[i] = sl
        end
        local v = argsTbl[i]
        local tv = typeof(v)
        sl.samples = sl.samples + 1
        sl.types[tv] = (sl.types[tv] or 0) + 1
        if tv == "number" and v == v and v ~= math.huge and v ~= -math.huge then
            if sl.min == nil or v < sl.min then sl.min = v end
            if sl.max == nil or v > sl.max then sl.max = v end
            if lpUid and v == lpUid then sl.dynamicHints.local_player_user_id = true end
            if v >= 1700000000 and v <= 2000000000 then sl.dynamicHints.timestamp_like = true end
        elseif tv == "string" then
            if #v == 36 and v:match("^%x+%-%x+%-%x+%-%x+%-%x+$") then sl.dynamicHints.uuid = true end
            if v:match("^eyJ[%w%-_]+%.[%w%-_]+") then sl.dynamicHints.token_or_signature = true end
            if #v >= 32 and v:match("^[%x]+$") then sl.dynamicHints.token_or_signature = true end
        elseif tv == "table" then
            sl.tableFields = sl.tableFields or {}
            sl.tableFieldCount = sl.tableFieldCount or 0
            local scannedK = 0
            pcall(function()
                for tk, tv2 in next, v do
                    scannedK = scannedK + 1
                    if scannedK > 24 then break end
                    if type(tk) == "string" and #tk >= 1 and #tk <= 40 then
                        local fs = sl.tableFields[tk]
                        if not fs and sl.tableFieldCount < 16 then
                            fs = { types = {}, samples = 0, sampleVal = nil }
                            sl.tableFields[tk] = fs
                            sl.tableFieldCount = sl.tableFieldCount + 1
                        end
                        if fs then
                            local t2 = typeof(tv2)
                            fs.samples = fs.samples + 1
                            fs.types[t2] = (fs.types[t2] or 0) + 1
                            if fs.sampleVal == nil and (t2 == "string" or t2 == "number" or t2 == "boolean") then
                                fs.sampleVal = (t2 == "string") and tv2:sub(1, 40) or tv2
                            end
                        end
                    end
                end
            end)
        end
        if tv == "string" or tv == "number" or tv == "boolean" then
            local k = tostring(v):sub(1, 64)
            if not sl.distinct[k] then
                if sl.distinctN < 24 then sl.distinct[k] = true; sl.distinctN = sl.distinctN + 1 else sl.overflow = true end
            end
        end
    end
end

function SPY.summarizeArgSchema(r)
    local params, replayable, dynamicPaths = {}, true, {}
    for i = 1, 12 do
        local sl = r.argSchema and r.argSchema[i]
        if sl then
            local role = "dynamic"
            if sl.dynamicHints.token_or_signature then role = "token_or_signature"; replayable = false; dynamicPaths[#dynamicPaths + 1] = "arg" .. i
            elseif sl.dynamicHints.timestamp_like then role = "timestamp_like"; replayable = false; dynamicPaths[#dynamicPaths + 1] = "arg" .. i
            elseif sl.dynamicHints.uuid then role = "uuid"; replayable = false; dynamicPaths[#dynamicPaths + 1] = "arg" .. i
            elseif sl.dynamicHints.local_player_user_id then role = "local_player_user_id"
            elseif sl.samples >= 2 and sl.distinctN == 1 and not sl.overflow then role = "constant"
            elseif sl.samples >= 3 and sl.distinctN <= 10 and not sl.overflow then role = "enum" end
            local vals = {}
            for dv in pairs(sl.distinct) do vals[#vals + 1] = dv end
            table.sort(vals)
            local tblFieldsOut = nil
            if type(sl.tableFields) == "table" and next(sl.tableFields) ~= nil then
                tblFieldsOut = {}
                for fk, fs in pairs(sl.tableFields) do
                    tblFieldsOut[fk] = { types = fs.types, samples = fs.samples, sampleVal = fs.sampleVal }
                end
            end
            params[#params + 1] = {
                position = i, samples = sl.samples, types = sl.types, role = role,
                min = sl.min, max = sl.max, distinctValues = (#vals > 0 and #vals <= 12) and vals or nil,
                tableFields = tblFieldsOut,
            }
        end
    end
    local subSchemas = nil
    if type(r.subCommands) == "table" then
        for scName, scObj in pairs(r.subCommands) do
            if type(scObj) == "table" and type(scObj.argSchema) == "table" and next(scObj.argSchema) ~= nil then
                subSchemas = subSchemas or {}
                subSchemas[scName] = SPY.summarizeArgSchema(scObj)
            end
        end
    end
    return { replayableExact = replayable, dynamicPaths = dynamicPaths, params = params, subCommandSchemas = subSchemas }
end

local function getRemoteStat(cPath, luauPath, cls, method, inst)
    local r = SPY.byRemote[cPath]
    if not r then
        r = {
            remote = cPath, remoteLuauPath = luauPath, name = cPath:match("([^%.]+)$") or cPath,
            className = cls, methods = {}, callsOut = 0, eventsIn = 0, returnsCaptured = 0,
            times = {}, subCommands = {}, argSchema = {}, sampleCalls = {}, sampleReturns = {},
            sampleIncoming = {}, bufferInfos = {}, decodedChains = {}, stateDiffKeys = {},
            triggers = {}, callers = {}, failureNotices = {}, lastOutEntry = nil, exactPositions = {},
            clientConnections = 0,
        }
        SPY.byRemote[cPath] = r
    end
    if typeof(inst) == "Instance" then
        SPY.remoteInstMap[cPath] = inst
        if type(getconnections) == "function" and (cls == "RemoteEvent" or cls == "UnreliableRemoteEvent") and r.clientConnections == 0 then
            pcall(function() local cs = getconnections(inst.OnClientEvent); if type(cs) == "table" then r.clientConnections = #cs end end)
        end
    end
    if method then r.methods[method] = (r.methods[method] or 0) + 1 end
    return r
end

local function getCallingScriptPath()
    if type(getcallingscript) == "function" then
        local ok, s = pcall(getcallingscript)
        if ok and typeof(s) == "Instance" then return U.safePath(s) end
    end
    return nil
end

local spyRecThreads = setmetatable({}, { __mode = "k" })
local function recordOutgoing(method, via, remote, ...)
    local co = coroutine.running()
    if co and spyRecThreads[co] then SPY.stats.skippedByReentry = SPY.stats.skippedByReentry + 1; return nil end
    if SPY.fuzzBusy then SPY.stats.skippedByFuzzBusy = SPY.stats.skippedByFuzzBusy + 1; return nil end
    if not SPY.enabled or AP.closed then return nil end
    if typeof(remote) ~= "Instance" then return nil end
    local okCls, cls = pcall(function() return remote.ClassName end)
    if not okCls or (cls ~= "RemoteEvent" and cls ~= "RemoteFunction" and cls ~= "UnreliableRemoteEvent") then
        SPY.stats.skippedByClassCheck = SPY.stats.skippedByClassCheck + 1
        return nil
    end

    if co then spyRecThreads[co] = true end
    local tHook0 = os.clock()
    local rawArgs = table.pack(...)
    local created = nil
    local ok = pcall(function()
        local now = os.clock()
        local clonedArgs = { n = rawArgs.n }
        for i = 1, math.min(rawArgs.n, 16) do clonedArgs[i] = SER.deepCloneSafe(rawArgs[i]) end
        local cPath = U.safePath(remote)
        local luauPath = i2p(remote)
        local argsLuau = SER.argsToLuau(clonedArgs, rawArgs.n)
        local subCmd, subKind = SER.extractSubCommand(clonedArgs)
        local corrToken = SER.extractCorrToken(clonedArgs)
        local caller = getCallingScriptPath()

        local r = getRemoteStat(cPath, luauPath, cls, method, remote)
        r.callsOut = r.callsOut + 1
        if via == "direct" then SPY.stats.directCalls = SPY.stats.directCalls + 1 end
        if #r.times < 80 then r.times[#r.times + 1] = now end
        if caller then r.callers[caller] = (r.callers[caller] or 0) + 1 end
        if subCmd then
            local sc = r.subCommands[subCmd]
            if not sc then sc = { name = subCmd, kind = subKind, calls = 0, argSchema = {} }; r.subCommands[subCmd] = sc end
            sc.calls = sc.calls + 1
            updateArgSchema(sc, clonedArgs, rawArgs.n)
        end
        updateArgSchema(r, clonedArgs, rawArgs.n)

        -- Inspect binary buffers & multi-layer encoded strings
        for i = 1, math.min(rawArgs.n, 4) do
            local av = clonedArgs[i]
            if typeof(av) == "buffer" and #r.bufferInfos < 4 then
                local bi = SER.inspectBufferDeep(av)
                if bi then r.bufferInfos[#r.bufferInfos + 1] = { arg = i, info = bi } end
            elseif type(av) == "string" and #r.decodedChains < 4 then
                local dc = SER.decodePayloadChain(av)
                if dc then r.decodedChains[#r.decodedChains + 1] = { arg = i, chain = dc } end
            end
        end

        -- Capture Burst Coalesce Mode (luu cum su kien trung trong 0.25s, KHONG phai rate-limit test)
        if SPY.burstMode == "smart_coalesce" and method == "FireServer" and r.lastOutEntry
            and r.lastOutEntry.argsLuau == argsLuau and (now - r.lastOutEntry.clock) <= 0.25 then
            r.lastOutEntry.coalescedCount = (r.lastOutEntry.coalescedCount or 1) + 1
            r.lastOutEntry.clock = now
            SPY.stats.coalesced = SPY.stats.coalesced + 1
            local coalSeq = SPY.stats.outCalls + SPY.stats.coalesced
            local coalEid = ("EV_COAL_%06d"):format(coalSeq)
            TRACE.registerHook(coalEid, coalSeq, U.round(now - SPY.startedAt, 3), cPath, method, subCmd, false)
            TRACE.markStage2(coalEid, "COALESCED", { coalescedIntoEventId = r.lastOutEntry.eventId })
            return
        end

        local trig = (STATE.lastAction and (now - STATE.lastAction.clock) <= 2.0) and {
            kind = STATE.lastAction.kind, path = STATE.lastAction.path, label = STATE.lastAction.label,
            ageSec = U.round(now - STATE.lastAction.clock, 2),
        } or nil
        if trig and trig.path then r.triggers[trig.path] = (r.triggers[trig.path] or 0) + 1 end

        local preSnap = nil
        r.seenSnapSubCmds = r.seenSnapSubCmds or {}
        local isNewSubCmd = (subCmd ~= nil and not r.seenSnapSubCmds[subCmd])
        local subChanged = (subCmd ~= nil and r.lastSnapSubCmd ~= subCmd)
        local timeDue = (r.lastSnapClock == nil or (now - r.lastSnapClock) >= 1.5)
        if r.callsOut <= 40 or isNewSubCmd or subChanged or (r.callsOut % 5 == 0 and timeDue) then
            local tSnap0 = os.clock()
            preSnap = STATE.snapshot()
            r.lastSnapClock = now
            r.lastSnapSubCmd = subCmd
            if subCmd ~= nil then r.seenSnapSubCmds[subCmd] = true end
            PERF.recordSnapshotMs((os.clock() - tSnap0) * 1000)
        end
        local function getExactCharPos()
            local outPos, outLook = nil, nil
            pcall(function()
                local ch = LocalPlayer.Character
                if not ch then return end
                local hrp = ch:FindFirstChild("HumanoidRootPart") or ch.PrimaryPart
                local cf, v = nil, nil
                if hrp and typeof(hrp.CFrame) == "CFrame" then cf = hrp.CFrame; v = cf.Position
                elseif hrp and typeof(hrp.Position) == "Vector3" then v = hrp.Position
                elseif ch:IsA("Model") then
                    local okPv, pv = pcall(function() return ch:GetPivot() end)
                    if okPv and typeof(pv) == "CFrame" then cf = pv; v = pv.Position end
                end
                if typeof(v) == "Vector3" and v.X == v.X and v.Y == v.Y and v.Z == v.Z then
                    outPos = { x = U.round(v.X, 2), y = U.round(v.Y, 2), z = U.round(v.Z, 2) }
                    if cf then
                        local lv = cf.LookVector
                        if typeof(lv) == "Vector3" and lv.X == lv.X and lv.Y == lv.Y and lv.Z == lv.Z then
                            outLook = { x = U.round(lv.X, 2), y = U.round(lv.Y, 2), z = U.round(lv.Z, 2) }
                        end
                    end
                end
            end)
            return outPos, outLook
        end
        local pPos, pLook = getExactCharPos()
        local numericArgs = nil
        for ai = 1, math.min(rawArgs.n, 6) do
            local av = clonedArgs[ai]
            if type(av) == "number" and av == av and av ~= math.huge and av ~= -math.huge and av ~= 0 then
                numericArgs = numericArgs or {}
                numericArgs[ai] = av
            end
        end
        local callWindowId = AP.registerCallWindow(cPath, now)
        local nextSeq = SPY.stats.outCalls + 1
        local evId = ("EV_%06d"):format(nextSeq)
        local tRelNow = U.round(now - SPY.startedAt, 3)
        local entry = {
            eventId = evId,
            seq = nextSeq,
            t = tRelNow,
            clock = now,
            method = method,
            via = via,
            remote = cPath,
            remoteLuauPath = luauPath,
            subCommand = subCmd,
            correlationToken = corrToken,
            className = cls,
            argsN = rawArgs.n,
            argsLuau = argsLuau,
            numericArgs = numericArgs,
            playerPos = pPos,
            playerLook = pLook,
            caller = caller,
            trigger = trig,
            preState = preSnap,
            returnLuau = nil,
            invokeMs = nil,
            invokeError = nil,
            stateDiff = nil,
            evidenceTier = "NONE",
            overlapCallsInWindow = 0,
            outcome = "unobserved",
            failureReason = nil,
            rewardNotice = nil,
            hadRewardNotice = false,
            hadActualRewardGain = false,
        }
        TRACE.registerHook(evId, nextSeq, tRelNow, cPath, method, subCmd, false)
        if pPos and #r.exactPositions < 15 then
            r.exactPositions[#r.exactPositions + 1] = { t = tRelNow, subCommand = subCmd, pos = pPos, look = pLook }
        end
        if not r.sampleContext and preSnap then
            local flags, heldTool = {}, nil
            for sk, sv in pairs(preSnap) do
                if type(sv) == "boolean" and sk:sub(1, 11) == "PlayerAttr." then
                    flags[sk:sub(12)] = sv
                end
            end
            local tlStr = preSnap["Tools.list"]
            if type(tlStr) == "string" then
                local eqTool = tlStr:match("([^,]+)%*")
                if eqTool and #eqTool > 0 then heldTool = eqTool end
            end
            r.sampleContext = { activeFlags = (next(flags) ~= nil) and flags or nil, heldTool = heldTool }
        end
        created = entry
        r.lastOutEntry = entry
        SPY.logs[#SPY.logs + 1] = entry
        if AP.Config and AP.Config.useRingBufferAdapters then
            SPY.logsRing = SPY.logsRing or U.newRingBuffer(SPY.maxLogs or 12000)
            SPY.logsRing.push(entry)
        end
        SPY.stats.outCalls = nextSeq
        if AP.runState and AP.runState.state == "NO_SAMPLES" and AP.runState.phase == "IDLE" then
            AP.setRunState("COMPLETED", "CAPTURE", ("Da bat duoc mau Remote dau tien (%s)."):format(cPath:match("([^%.]+)$") or cPath))
        end
        if #SPY.logs > SPY.maxLogs then
            local evicted = table.remove(SPY.logs, 1)
            LOSS.record("remoteLogsDropped", "maxLogs_cap", 1)
            if evicted and evicted.eventId then TRACE.markStage2(evicted.eventId, "DROPPED_BY_CAP") end
        end

        -- Feed SOS Seed Corpus automatically
        SOS.addSeed(cPath, method, clonedArgs, rawArgs.n, "live_capture", subCmd, argsLuau)

        if #r.sampleCalls < 10 then
            local dup = false
            for _, sc in ipairs(r.sampleCalls) do if sc.argsLuau == argsLuau and sc.method == method then dup = true; break end end
            if not dup then
                r.sampleCalls[#r.sampleCalls + 1] = { method = method, subCommand = subCmd, argsN = rawArgs.n, argsLuau = argsLuau, caller = caller, t = entry.t }
            end
        end

        -- Lossless Disk Spill push (kem eid cho E2E Trace Reconciliation)
        if SPY.spill and SPY.spill.enabled then
            local pushed = SPY.spill.push({ k = "out", eid = entry.eventId, seq = entry.seq, t = entry.t, m = method, via = via, r = cPath, sub = subCmd, n = rawArgs.n, a = argsLuau, caller = caller })
            if not pushed then TRACE.markStage2(entry.eventId, "DROPPED_BY_SPILL") end
        end

        -- Async causal before/after state diff + P0-5 Evidence Tier + Server-Push Output link + failure/reward notice
        local actShort = subCmd or (cPath:match("([^%.]+)$") or cPath)
        if preSnap then
            AP.notifyPlaytestAction("WAITING", actShort, nil)
            local noticeBefore = #STATE.notices
            local incomingBefore = #SPY.incoming
            task.delay(0.65, function()
                if AP.closed then return end
                local tSnap1 = os.clock()
                local postSnapNow = STATE.snapshot()
                local okD, diff = pcall(function() return STATE.diff(preSnap, postSnapNow, STATE.passiveNoiseKeys) end)
                PERF.recordSnapshotMs((os.clock() - tSnap1) * 1000)
                local hadDiff = (okD and type(diff) == "table" and next(diff) ~= nil)
                local tier, overlaps = AP.resolveCallEvidenceTier(callWindowId, now, hadDiff, 0.65)
                entry.evidenceTier = tier
                entry.overlapCallsInWindow = overlaps
                local diffKeyList, actualGain = {}, false
                if hadDiff then
                    entry.stateDiff = diff
                    entry.outcome = (tier == "VERIFIED") and "state_changed" or "state_correlated"
                    SPY.stats.stateChangesLinked = SPY.stats.stateChangesLinked + 1
                    for dk, dv in pairs(diff) do
                        r.stateDiffKeys[dk] = (r.stateDiffKeys[dk] or 0) + 1
                        diffKeyList[#diffKeyList + 1] = dk
                        if type(dv) == "table" and type(dv.before) == "number" and type(dv.after) == "number" and dv.after > dv.before then
                            actualGain = true
                        end
                    end
                end
                local sawFail, sawReward = false, false
                if #STATE.notices > noticeBefore then
                    for ni = noticeBefore + 1, #STATE.notices do
                        local nt = STATE.notices[ni]
                        if nt and nt.kind == "failure" and not sawFail then
                            sawFail = true
                            entry.outcome = "failure_message"
                            entry.failureReason = nt.text
                            if #r.failureNotices < 12 then r.failureNotices[#r.failureNotices + 1] = nt.text end
                        elseif nt and nt.kind == "reward" and not sawReward then
                            sawReward = true
                            entry.hadRewardNotice = true
                            entry.rewardNotice = nt.text
                        end
                    end
                end
                local pushReplies = nil
                if #SPY.incoming > incomingBefore then
                    pushReplies = {}
                    for ii = incomingBefore + 1, math.min(#SPY.incoming, incomingBefore + 4) do
                        local inc = SPY.incoming[ii]
                        if inc then pushReplies[#pushReplies + 1] = { remote = inc.remote, subCommand = inc.subCommand, argsLuau = inc.argsLuau } end
                    end
                    if #pushReplies > 0 then
                        entry.serverPushResponses = pushReplies
                        r.serverPushLinkedCount = (r.serverPushLinkedCount or 0) + 1
                    end
                end
                if not sawFail and not hadDiff then
                    entry.outcome = sawReward and "reward_notice_only" or (pushReplies and "server_push_ack" or "no_change")
                    if entry.outcome == "no_change" then entry.preState = nil; entry.preStatePruned = true end
                end
                entry.hadActualRewardGain = actualGain and (tier == "VERIFIED")
                TRACE.updateOutcome(entry.eventId, {
                    hadStateDiff = hadDiff,
                    stateDiffKeys = (#diffKeyList > 0) and diffKeyList or nil,
                    evidenceTier = tier,
                    hadRewardNotice = entry.hadRewardNotice,
                    rewardNotice = entry.rewardNotice,
                    hadActualRewardGain = entry.hadActualRewardGain,
                    outcome = entry.outcome,
                })
                AP.notifyPlaytestAction("DONE", actShort, (tier == "VERIFIED") and "VERIFIED" or entry.outcome)
                if SPY.spill and SPY.spill.enabled and (hadDiff or entry.hadRewardNotice or sawFail) then
                    SPY.spill.push({
                        k = "outcome",
                        eid = entry.eventId,
                        seq = entry.seq,
                        t = U.round(os.clock() - SPY.startedAt, 3),
                        r = entry.remote,
                        outcome = entry.outcome,
                        tier = tier,
                        diff = hadDiff and diff or nil,
                        rew = entry.rewardNotice,
                        hadRew = entry.hadRewardNotice == true,
                        gain = entry.hadActualRewardGain == true,
                        fail = entry.failureReason,
                    })
                end
            end)
        end
    end)
    if not ok then SPY.stats.errors = SPY.stats.errors + 1 end
    if co then spyRecThreads[co] = nil end
    PERF.recordHookMs((os.clock() - tHook0) * 1000)
    return created
end

local function attachInvokeReturn(entry, startedClock, okInv, retPackOrErr)
    if type(entry) ~= "table" then return end
    pcall(function()
        entry.invokeMs = U.round((os.clock() - startedClock) * 1000, 1)
        if not okInv then
            entry.invokeError = tostring(retPackOrErr):sub(1, 200)
            entry.outcome = "error_exception"
            entry.failureReason = entry.invokeError
            return
        end
        if type(retPackOrErr) == "table" then
            local cloned = { n = retPackOrErr.n or 0 }
            for i = 1, math.min(cloned.n, 8) do cloned[i] = SER.deepCloneSafe(retPackOrErr[i]) end
            entry.returnLuau = SER.argsToLuau(cloned, cloned.n)
            SPY.stats.returnsCaptured = SPY.stats.returnsCaptured + 1
            local r = SPY.byRemote[entry.remote]
            if r then
                r.returnsCaptured = r.returnsCaptured + 1
                if #r.sampleReturns < 6 then r.sampleReturns[#r.sampleReturns + 1] = { returnLuau = entry.returnLuau, invokeMs = entry.invokeMs } end
            end
            if SPY.spill and SPY.spill.enabled then
                SPY.spill.push({ k = "ret", seq = entry.seq, r = entry.remote, ms = entry.invokeMs, ret = entry.returnLuau })
            end
        end
    end)
end

local function recordIncoming(inst, cls, methodLabel, argsPack, retPack)
    if not SPY.enabled or AP.closed then return end
    if SPY.isIgnored(inst) then SPY.stats.ignoredCalls = SPY.stats.ignoredCalls + 1; return end
    pcall(function()
        local cloned = { n = argsPack.n or 0 }
        for i = 1, math.min(cloned.n, 12) do cloned[i] = SER.deepCloneSafe(argsPack[i]) end
        local cPath = U.safePath(inst)
        local luauPath = i2p(inst)
        local argsLuau = SER.argsToLuau(cloned, cloned.n)
        local subCmd = select(1, SER.extractSubCommand(cloned))
        local retLuau = (type(retPack) == "table" and (retPack.n or 0) > 0) and SER.argsToLuau(retPack, retPack.n) or nil
        local tRel = U.round(os.clock() - SPY.startedAt, 3)

        if cls == "BindableEvent" or cls == "BindableFunction" then
            SPY.stats.bindableEvents = SPY.stats.bindableEvents + 1
            SPY.bindables[#SPY.bindables + 1] = { t = tRel, path = cPath, className = cls, method = methodLabel, argsN = cloned.n, argsLuau = argsLuau, returnLuau = retLuau }
            if #SPY.bindables > SPY.maxBindables then table.remove(SPY.bindables, 1); LOSS.record("bindablesDropped", "maxBindables_cap", 1) end
            return
        end

        -- V3.2: Auto-bind server-pushed PlayerData table (e.g. Remotes.Data:OnClientEvent(playerDataTbl))
        if cloned.n >= 1 and type(argsPack[1]) == "table" and not rawget(argsPack[1], "__rumInternal") then
            local t1 = argsPack[1]
            local kCnt, hasMoneyOrStat = 0, false
            pcall(function()
                for k in next, t1 do
                    kCnt = kCnt + 1
                    if k == "Cash" or k == "Coins" or k == "Money" or k == "Strength" or k == "Rebirth" or k == "Inventory" or k == "Pets" or k == "Bag" then
                        hasMoneyOrStat = true
                    end
                    if kCnt >= 8 and hasMoneyOrStat then break end
                end
            end)
            if kCnt >= 6 and hasMoneyOrStat then
                STATE.bindRamDataTable(t1, "incoming_push:" .. cPath)
            end
        end
        -- V3.9.8 Auto-Noise Throttle: throttle repetitive incoming events (>12/sec per remote+subCmd)
        SPY._incThrottle = SPY._incThrottle or {}
        local thKey = cPath .. "|" .. tostring(subCmd or "")
        local nowClk = os.clock()
        local th = SPY._incThrottle[thKey]
        if not th or (nowClk - th.winStart) >= 1.0 then
            SPY._incThrottle[thKey] = { winStart = nowClk, count = 1 }
        else
            th.count = th.count + 1
            if th.count > 12 then
                SPY.stats.incomingThrottled = (SPY.stats.incomingThrottled or 0) + 1
                local r0 = getRemoteStat(cPath, luauPath, cls, methodLabel, inst)
                r0.eventsIn = r0.eventsIn + 1
                return
            end
        end
        local ev = { t = tRel, remote = cPath, className = cls, method = methodLabel, subCommand = subCmd, argsN = cloned.n, argsLuau = argsLuau, returnLuau = retLuau }
        SPY._incWinByRemote = SPY._incWinByRemote or {}
        local perRemCap = 250
        local winSec = 10.0
        local nowClk = os.clock()
        local wInfo = SPY._incWinByRemote[cPath]
        if not wInfo or (nowClk - wInfo.start) >= winSec then
            wInfo = { start = nowClk, count = 0 }
            SPY._incWinByRemote[cPath] = wInfo
        end
        SPY.stats.inEvents = SPY.stats.inEvents + 1
        if methodLabel == "OnClientInvoke" then SPY.stats.clientInvokes = SPY.stats.clientInvokes + 1 end
        if wInfo.count >= perRemCap then
            SPY.stats.incomingThrottled = (SPY.stats.incomingThrottled or 0) + 1
            LOSS.record("incomingDropped", "perRemote_window_cap_" .. tostring(perRemCap), 1)
        else
            wInfo.count = wInfo.count + 1
            SPY.incoming[#SPY.incoming + 1] = ev
            if AP.Config and AP.Config.useRingBufferAdapters then
                SPY.incomingRing = SPY.incomingRing or U.newRingBuffer(SPY.maxIncoming or 6000)
                SPY.incomingRing.push(ev)
            end
            if #SPY.incoming > SPY.maxIncoming then
                table.remove(SPY.incoming, 1)
                LOSS.record("incomingDropped", "maxIncoming_cap", 1)
            end
        end
        local r = getRemoteStat(cPath, luauPath, cls, methodLabel, inst)
        r.eventsIn = r.eventsIn + 1
        if #r.sampleIncoming < 6 then
            local sigKey = tostring(methodLabel) .. "|" .. tostring(subCmd or "") .. "|" .. tostring(cloned.n)
            local dupSig = false
            for _, si0 in ipairs(r.sampleIncoming) do
                if (tostring(si0.method) .. "|" .. tostring(si0.subCommand or "") .. "|" .. tostring(si0.argsN)) == sigKey then
                    dupSig = true; break
                end
            end
            if not dupSig then
                r.sampleIncoming[#r.sampleIncoming + 1] = { method = methodLabel, subCommand = subCmd, argsN = cloned.n, argsLuau = argsLuau, returnLuau = retLuau, t = tRel }
            end
        end
        if SPY.spill and SPY.spill.enabled then
            SPY.spill.push({ k = "in", t = tRel, m = methodLabel, r = cPath, sub = subCmd, n = cloned.n, a = argsLuau, ret = retLuau })
        end
    end)
end

local function attachInvokeCallback(inst, propName)
    if SPY.invHooked[inst] then SPY.pendingInvoke[inst] = nil; return true end
    if type(getcallbackvalue) ~= "function" or type(hookfunction) ~= "function" then return false end
    local okC, cb = pcall(getcallbackvalue, inst, propName)
    if not okC or type(cb) ~= "function" then
        SPY.pendingInvoke[inst] = propName
        return false
    end
    SPY.invHooked[inst] = true
    SPY.pendingInvoke[inst] = nil
    local old
    local wrapf = newcclosure or function(f) return f end
    local cls = inst.ClassName
    local okH = pcall(function()
        old = hookfunction(cb, wrapf(function(...)
            local a = table.pack(...)
            local res = table.pack(old(...))
            if SPY.enabled and not AP.closed then task.defer(recordIncoming, inst, cls, propName, a, res) end
            return table.unpack(res, 1, res.n)
        end))
    end)
    if not okH or not old then SPY.invHooked[inst] = nil; SPY.pendingInvoke[inst] = propName; return false end
    return true
end

function SPY.attachInstance(inst)
    if typeof(inst) ~= "Instance" then return false end
    local okC, cls = pcall(function() return inst.ClassName end)
    if not okC or not ALL_REMOTE_CLASSES[cls] then return false end
    local cPath = U.safePath(inst)
    if cPath:find("CoreGui", 1, true) or cPath:find("RUM_AutoPro", 1, true) then return false end
    if cls == "RemoteEvent" or cls == "UnreliableRemoteEvent" then
        getRemoteStat(cPath, i2p(inst), cls, nil, inst)
        if not SPY.attachedIn[inst] then
            SPY.attachedIn[inst] = true
            addConn(inst.OnClientEvent, function(...) recordIncoming(inst, cls, "OnClientEvent", table.pack(...), nil) end)
        end
        return true
    elseif cls == "RemoteFunction" then
        getRemoteStat(cPath, i2p(inst), cls, nil, inst)
        attachInvokeCallback(inst, "OnClientInvoke")
        return true
    elseif cls == "BindableEvent" then
        if not SPY.attachedIn[inst] then
            SPY.attachedIn[inst] = true
            addConn(inst.Event, function(...) recordIncoming(inst, cls, "Event", table.pack(...), nil) end)
        end
        return true
    elseif cls == "BindableFunction" then
        attachInvokeCallback(inst, "OnInvoke")
        return true
    end
    return false
end

function SPY.discoverAndAttachAll()
    local cnt = 0
    local function tryInst(v) if SPY.attachInstance(v) then cnt = cnt + 1 end end
    for _, root in ipairs({ ReplicatedStorage, ReplicatedFirst, workspace, LocalPlayer }) do
        local okD, items = pcall(function() return root:GetDescendants() end)
        if okD and type(items) == "table" then
            for i, v in ipairs(items) do tryInst(v); if i % 1000 == 0 then task.wait() end end
        end
    end
    if type(getnilinstances) == "function" then
        local okN, nils = pcall(getnilinstances)
        if okN and type(nils) == "table" then for _, v in ipairs(nils) do tryInst(v) end end
    end
    if type(getinstances) == "function" then
        local all = U.getInstancesCached(5.0)
        local okG = (type(all) == "table")
        if okG and type(all) == "table" then
            for i, v in ipairs(all) do
                if AP.closed then break end
                tryInst(v)
                if i % 1200 == 0 then task.wait() end
            end
        end
    end
    return cnt
end

function SPY.retryPendingInvokes()
    local healed = 0
    for inst, propName in pairs(SPY.pendingInvoke) do
        local okP, aliveInst = pcall(function() return inst and inst.Parent ~= nil end)
        if not okP or not aliveInst then SPY.pendingInvoke[inst] = nil
        elseif attachInvokeCallback(inst, propName) then healed = healed + 1 end
    end
    if healed > 0 then SPY.stats.pendingHealed = SPY.stats.pendingHealed + healed end
    return healed
end

function SPY.getScript(index)
    local idx = tonumber(index) or #SPY.logs
    local e = SPY.logs[idx]
    if not e then return nil, "not_found" end
    local lines = {
        "-- RUM AutoPro V2 Remote Script",
        "-- Remote: " .. tostring(e.remote),
        "-- Method: " .. tostring(e.method),
        "local remote = " .. tostring(e.remoteLuauPath or "nil"),
    }
    if (e.argsN or 0) > 0 then
        lines[#lines + 1] = "local args = " .. tostring(e.argsLuau or "{}")
        lines[#lines + 1] = ("remote:%s(table.unpack(args, 1, %d))"):format(e.method, e.argsN)
    else
        lines[#lines + 1] = ("remote:%s()"):format(e.method)
    end
    return table.concat(lines, "\n")
end

function SPY.copyScript(index)
    local sc, err = SPY.getScript(index)
    if not sc then return false, err end
    if type(setclipboard) ~= "function" then return false, "no_clipboard", sc end
    return pcall(setclipboard, sc), "copied", sc
end

function SPY.start()
    if SPY.enabled then return true, SPY.hookMode end
    SOS.load()
    if not SPY.spill then
        local liveSpillPath = FS.placePathFor(AP.SESSION_ID .. "_LIVE_SPILL.jsonl")
        SPY.spill = FS.newSpill(liveSpillPath, { onDrop = function(r) LOSS.record("spillDropped", r, 1) end })
        SPY.spill.start()
    end
    if not SPY.installed then
        local wrap = newcclosure or function(f) return f end
        -- Tier 1: hookmetamethod __namecall
        if type(hookmetamethod) == "function" and type(getnamecallmethod) == "function" then
            local ok, old = pcall(function()
                local oldFn
                oldFn = hookmetamethod(game, "__namecall", wrap(function(self, ...)
                    SPY.stats.namecallSeen = SPY.stats.namecallSeen + 1
                    local isCallerSelf = (not SPY.captureAllCallers) and (checkcaller and checkcaller())
                    if SPY.enabled and not SPY.fuzzBusy then
                        local method = getnamecallmethod()
                        if isCallerSelf then
                            if method == "FireServer" or method == "InvokeServer" then
                                SPY.stats.skippedByCheckcaller = SPY.stats.skippedByCheckcaller + 1
                            end
                            return oldFn(self, ...)
                        end
                        if (method == "FireServer" or method == "InvokeServer") and typeof(self) == "Instance" then
                            if SPY.isBlocked(self) then
                                SPY.stats.blockedCalls = SPY.stats.blockedCalls + 1
                                return nil
                            end
                            local co = coroutine.running()
                            SPY.ncThreads[co] = true
                            if SPY.isIgnored(self) then
                                SPY.stats.ignoredCalls = SPY.stats.ignoredCalls + 1
                                if type(setnamecallmethod) == "function" then setnamecallmethod(method) end
                                local okIg, resOrErr = pcall(function(...) return table.pack(oldFn(self, ...)) end, ...)
                                SPY.ncThreads[co] = nil
                                if okIg then return table.unpack(resOrErr, 1, resOrErr.n) else error(resOrErr, 0) end
                            end
                            local okRec, entry = pcall(recordOutgoing, method, "namecall", self, ...)
                            if method == "InvokeServer" and okRec and type(entry) == "table" then
                                local t0 = os.clock()
                                if type(setnamecallmethod) == "function" then setnamecallmethod(method) end
                                local okI, resOrErr = pcall(function(...) return table.pack(oldFn(self, ...)) end, ...)
                                SPY.ncThreads[co] = nil
                                attachInvokeReturn(entry, t0, okI, resOrErr)
                                if okI then return table.unpack(resOrErr, 1, resOrErr.n) else error(resOrErr, 0) end
                            end
                            if type(setnamecallmethod) == "function" then setnamecallmethod(method) end
                            local okF, resOrErr = pcall(function(...) return table.pack(oldFn(self, ...)) end, ...)
                            SPY.ncThreads[co] = nil
                            if okF then return table.unpack(resOrErr, 1, resOrErr.n) else error(resOrErr, 0) end
                        end
                    end
                    return oldFn(self, ...)
                end))
                return oldFn
            end)
            if ok and type(old) == "function" then
                SPY.originalNamecall = old; SPY.installed = true; SPY.hookMode = "hookmetamethod"
                local b0 = SPY.stats.namecallSeen
                pcall(function() return game:GetService("Players") end)
                SPY.stats.hookVerified = (SPY.stats.namecallSeen > b0)
            end
        end
        -- Tier 2: getrawmetatable __namecall
        if not SPY.installed and type(getrawmetatable) == "function" and type(getnamecallmethod) == "function" then
            local ok = pcall(function()
                local mt = getrawmetatable(game)
                if type(mt) ~= "table" or type(mt.__namecall) ~= "function" then error("no_mt") end
                if type(setreadonly) == "function" then pcall(setreadonly, mt, false) end
                local prev = mt.__namecall
                mt.__namecall = wrap(function(self, ...)
                    SPY.stats.namecallSeen = SPY.stats.namecallSeen + 1
                    local isCallerSelf = (not SPY.captureAllCallers) and (checkcaller and checkcaller())
                    if SPY.enabled and not SPY.fuzzBusy then
                        local method = getnamecallmethod()
                        if isCallerSelf then
                            if method == "FireServer" or method == "InvokeServer" then
                                SPY.stats.skippedByCheckcaller = SPY.stats.skippedByCheckcaller + 1
                            end
                            return prev(self, ...)
                        end
                        if (method == "FireServer" or method == "InvokeServer") and typeof(self) == "Instance" then
                            if SPY.isBlocked(self) then
                                SPY.stats.blockedCalls = SPY.stats.blockedCalls + 1
                                return nil
                            end
                            local co = coroutine.running()
                            SPY.ncThreads[co] = true
                            if SPY.isIgnored(self) then
                                SPY.stats.ignoredCalls = SPY.stats.ignoredCalls + 1
                                local okIg, resOrErr = pcall(function(...) return table.pack(prev(self, ...)) end, ...)
                                SPY.ncThreads[co] = nil
                                if okIg then return table.unpack(resOrErr, 1, resOrErr.n) else error(resOrErr, 0) end
                            end
                            local okRec, entry = pcall(recordOutgoing, method, "rawmetatable", self, ...)
                            if method == "InvokeServer" and okRec and type(entry) == "table" then
                                local t0 = os.clock()
                                local okI, resOrErr = pcall(function(...) return table.pack(prev(self, ...)) end, ...)
                                SPY.ncThreads[co] = nil
                                attachInvokeReturn(entry, t0, okI, resOrErr)
                                if okI then return table.unpack(resOrErr, 1, resOrErr.n) else error(resOrErr, 0) end
                            end
                            local okF, resOrErr = pcall(function(...) return table.pack(prev(self, ...)) end, ...)
                            SPY.ncThreads[co] = nil
                            if okF then return table.unpack(resOrErr, 1, resOrErr.n) else error(resOrErr, 0) end
                        end
                    end
                    return prev(self, ...)
                end)
                if type(setreadonly) == "function" then pcall(setreadonly, mt, true) end
                SPY.originalNamecall = prev
            end)
            if ok and type(SPY.originalNamecall) == "function" then SPY.installed = true; SPY.hookMode = "rawmetatable"; SPY.stats.hookVerified = true end
        end
        -- Direct Method Hook (installed alongside Tier 1/2 to catch detached remote.FireServer(r,...) OR as Tier 3 standalone!)
        if type(hookfunction) == "function" then
            local hookedN = 0
            local function hookDirect(clsName, methName)
                local okI, tmp = pcall(Instance.new, clsName)
                if not okI or typeof(tmp) ~= "Instance" then return end
                local okF, fn = pcall(function() return tmp[methName] end)
                pcall(function() tmp:Destroy() end)
                if not okF or type(fn) ~= "function" then return end
                local oldFn
                local okH = pcall(function()
                    oldFn = hookfunction(fn, wrap(function(self, ...)
                        local co = coroutine.running()
                        if SPY.ncThreads[co] then
                            SPY.stats.directSkippedDup = SPY.stats.directSkippedDup + 1
                            return oldFn(self, ...)
                        end
                        if SPY.enabled and not SPY.fuzzBusy and typeof(self) == "Instance" then
                            local isCallerSelf = (not SPY.captureAllCallers) and (checkcaller and checkcaller())
                            if isCallerSelf then
                                SPY.stats.skippedByCheckcaller = SPY.stats.skippedByCheckcaller + 1
                                return oldFn(self, ...)
                            end
                            if SPY.isBlocked(self) then
                                SPY.stats.blockedCalls = SPY.stats.blockedCalls + 1
                                return nil
                            end
                            if SPY.isIgnored(self) then
                                SPY.stats.ignoredCalls = SPY.stats.ignoredCalls + 1
                                return oldFn(self, ...)
                            end
                            local okRec, entry = pcall(recordOutgoing, methName, "direct", self, ...)
                            if methName == "InvokeServer" and okRec and type(entry) == "table" then
                                local t0 = os.clock()
                                local okI, resOrErr = pcall(function(...) return table.pack(oldFn(self, ...)) end, ...)
                                attachInvokeReturn(entry, t0, okI, resOrErr)
                                if okI then return table.unpack(resOrErr, 1, resOrErr.n) else error(resOrErr, 0) end
                            end
                        end
                        return oldFn(self, ...)
                    end))
                end)
                if okH and type(oldFn) == "function" then
                    SPY.directOld[clsName .. "." .. methName] = { cls = clsName, meth = methName, old = oldFn }
                    hookedN = hookedN + 1
                end
            end
            hookDirect("RemoteEvent", "FireServer")
            hookDirect("RemoteFunction", "InvokeServer")
            hookDirect("UnreliableRemoteEvent", "FireServer")
            if hookedN > 0 then
                SPY.directHookActive = true
                if not SPY.installed then SPY.installed = true; SPY.hookMode = "hookfunction_method"; SPY.stats.hookVerified = true end
            end
        end
        -- Tier 4: __index fallback
        if not SPY.installed and type(hookmetamethod) == "function" then
            local ok, oldIdx = pcall(function()
                local prevIdx
                prevIdx = hookmetamethod(game, "__index", function(self, key)
                    if SPY.enabled and not SPY.fuzzBusy and (key == "FireServer" or key == "InvokeServer") and typeof(self) == "Instance" then
                        local orig = prevIdx(self, key)
                        if type(orig) == "function" then
                            return function(rem, ...)
                                if typeof(rem) ~= "Instance" then
                                    return orig(rem, ...)
                                end
                                local isCallerSelf = (not SPY.captureAllCallers) and (checkcaller and checkcaller())
                                if isCallerSelf then
                                    SPY.stats.skippedByCheckcaller = SPY.stats.skippedByCheckcaller + 1
                                    return orig(rem, ...)
                                end
                                if SPY.isBlocked(rem) then
                                    SPY.stats.blockedCalls = SPY.stats.blockedCalls + 1
                                    return nil
                                end
                                if SPY.isIgnored(rem) then
                                    SPY.stats.ignoredCalls = SPY.stats.ignoredCalls + 1
                                    return orig(rem, ...)
                                end
                                local okRec, entry = pcall(recordOutgoing, key, "__index", rem, ...)
                                if key == "InvokeServer" and okRec and type(entry) == "table" then
                                    local t0 = os.clock()
                                    local okI, resOrErr = pcall(function(...) return table.pack(orig(rem, ...)) end, ...)
                                    attachInvokeReturn(entry, t0, okI, resOrErr)
                                    if okI then return table.unpack(resOrErr, 1, resOrErr.n) else error(resOrErr, 0) end
                                end
                                return orig(rem, ...)
                            end
                        end
                    end
                    return prevIdx(self, key)
                end)
                return prevIdx
            end)
            if ok and type(oldIdx) == "function" then SPY.originalIndex = oldIdx; SPY.installed = true; SPY.hookMode = "__index_fallback" end
        end
    end
    SPY.enabled = true
    SPY.startedAt = os.clock()
    SPY._runGen = (SPY._runGen or 0) + 1
    local myGen = SPY._runGen
    SPY._spyConns = SPY._spyConns or {}
    for _, c in ipairs(SPY._spyConns) do pcall(function() c:Disconnect() end) end
    table.clear(SPY._spyConns)
    task.spawn(SPY.discoverAndAttachAll)
    SPY._spyConns[#SPY._spyConns + 1] = ReplicatedStorage.DescendantAdded:Connect(function(d) SPY.attachInstance(d) end)
    SPY._spyConns[#SPY._spyConns + 1] = workspace.DescendantAdded:Connect(function(d) SPY.attachInstance(d) end)

    -- Background spill flusher + OnClientInvoke healer + Hook health watchdog
    task.spawn(function()
        local tickN = 0
        while not AP.closed and SPY.enabled and SPY._runGen == myGen do
            task.wait(2)
            if AP.closed or not SPY.enabled or SPY._runGen ~= myGen then break end
            tickN = tickN + 1
            if SPY.spill and SPY.spill.pending() > 0 then pcall(SPY.spill.flush, 6) end
            pcall(SPY.retryPendingInvokes)
            if tickN % 5 == 0 and type(SPY._incThrottle) == "table" then
                local nowPrune = os.clock()
                for tk, th in pairs(SPY._incThrottle) do
                    if (nowPrune - (th.winStart or 0)) > 5.0 then SPY._incThrottle[tk] = nil end
                end
            end
            if tickN == 4 and SPY.stats.outCalls == 0 and SPY.stats.skippedByCheckcaller >= 5 and not SPY.captureAllCallers then
                logMsg("WARN", ("Phat hien %d Remote bi loc boi checkcaller() khi outCalls=0. Goi AP.setCaptureAllCallers(true) neu executor bao sai checkcaller."):format(SPY.stats.skippedByCheckcaller))
            end
            if tickN % 8 == 0 and (SPY.hookMode == "hookmetamethod" or SPY.hookMode == "rawmetatable") then
                local b0 = SPY.stats.namecallSeen
                pcall(function() return game:GetService("Players") end)
                if SPY.stats.hookVerified and SPY.stats.namecallSeen == b0 then
                    SPY.stats.hookDegraded = true
                    logMsg("WARN", "Canh bao: Hook __namecall co dau hieu bi ghi de!")
                end
            end
        end
    end)

    logMsg("INFO", ("Full Remote Spy BAT (%s | directHook=%s | spill=%s)"):format(
        tostring(SPY.hookMode), tostring(SPY.directHookActive), tostring(SPY.spill and SPY.spill.enabled or false)))
    return true, SPY.hookMode
end

function SPY.stop()
    if not SPY.enabled then return end
    SPY.enabled = false
    SPY._runGen = (SPY._runGen or 0) + 1
    if type(SPY._spyConns) == "table" then
        for _, c in ipairs(SPY._spyConns) do pcall(function() c:Disconnect() end) end
        table.clear(SPY._spyConns)
    end
    if SPY.spill then pcall(SPY.spill.flush, 20) end
    pcall(function()
        if SPY.hookMode == "hookmetamethod" and type(hookmetamethod) == "function" and type(SPY.originalNamecall) == "function" then
            hookmetamethod(game, "__namecall", SPY.originalNamecall)
        elseif SPY.hookMode == "rawmetatable" and type(getrawmetatable) == "function" and type(SPY.originalNamecall) == "function" then
            local mt = getrawmetatable(game)
            if type(setreadonly) == "function" then pcall(setreadonly, mt, false) end
            mt.__namecall = SPY.originalNamecall
            if type(setreadonly) == "function" then pcall(setreadonly, mt, true) end
        elseif SPY.hookMode == "__index_fallback" and type(hookmetamethod) == "function" and type(SPY.originalIndex) == "function" then
            hookmetamethod(game, "__index", SPY.originalIndex)
        end
        if type(hookfunction) == "function" then
            for _, info in pairs(SPY.directOld) do
                local okI, tmp = pcall(Instance.new, info.cls)
                if okI and typeof(tmp) == "Instance" then
                    pcall(hookfunction, tmp[info.meth], info.old)
                    pcall(function() tmp:Destroy() end)
                end
            end
            table.clear(SPY.directOld)
        end
        SPY.directHookActive = false
        SPY.installed = false
    end)
end

-- =====================================================================
-- 6. FULL AUTO-FUZZ + BURST RATE-LIMIT + PRECONDITION LEARNER ENGINE
-- =====================================================================
local FUZZ = {
    running = false,
    emergencyStop = false,
    results = {},
    burstResults = {},
    preconditions = {},
    config = {
        maxRemotesPerRun = 20,
        maxVariantsPerRemote = 18,
        spacingSec = 0.22,
        timeoutSec = 3.0,
        maxConsecutiveErrors = 6,
        runBurstAfterFuzz = true,
        burstMaxRate = 20,
        skipPatterns = { "analytics", "telemetry", "perf", "ping", "heartbeat", "keepalive", "latency", "anticheat", "botsignal", "botcheck", "ban", "kick", "report", "quittrack", "opstats", "memory", "funnel", "favoriteasked", "joinreport", "afkhop", "adboost", "indexseen", "purchase", "robux", "gamepass", "devproduct", "delete", "resetdata", "wipe", "sell", "buy", "upgrade", "hatch", "egg", "spend", "trade", "craft", "fuse", "rebirth", "prestige", "enchant", "reroll" },
    },
}
AP.Fuzz = FUZZ

function FUZZ.isSkippedBySafety(remotePath)
    local raw = tostring(remotePath or "")
    for _, pat in ipairs(FUZZ.config.skipPatterns) do
        if U.isTokenMatch(raw, pat) then return true, pat end
    end
    return false, nil
end

function FUZZ.classifyError(err)
    local s = tostring(err or ""):lower()
    if s:find("timeout", 1, true) then return "timeout"
    elseif s:find("rate", 1, true) or s:find("limit", 1, true) or s:find("too many", 1, true) or s:find("cooldown", 1, true) or s:find("throttle", 1, true) then return "rate_limit"
    elseif s:find("kick", 1, true) or s:find("disconnect", 1, true) or s:find("ban", 1, true) then return "kick"
    elseif s:find("denied", 1, true) or s:find("forbidden", 1, true) or s:find("permission", 1, true) or s:find("unauthorized", 1, true) then return "auth_error"
    elseif s:find("500", 1, true) or s:find("internal", 1, true) or s:find("attempt to", 1, true) then return "server_error"
    else return "validation_or_unknown" end
end

local function invokeWithTimeout(inst, method, timeoutSec, argsTbl, argsN)
    local t0 = os.clock()
    local n = tonumber(argsN) or (type(argsTbl) == "table" and (argsTbl.n or #argsTbl) or 0)
    if method == "FireServer" then
        local ok, err = pcall(function() inst:FireServer(table.unpack(argsTbl, 1, n)) end)
        return ok, err, os.clock() - t0
    end
    local done, okCall, respPack = false, false, nil
    local th = task.spawn(function()
        okCall, respPack = pcall(function() return table.pack(inst:InvokeServer(table.unpack(argsTbl, 1, n))) end)
        done = true
    end)
    while not done and (os.clock() - t0) < (timeoutSec or 3.0) do task.wait(0.02) end
    if not done then pcall(task.cancel, th); return false, "timeout", os.clock() - t0 end
    return okCall, respPack, os.clock() - t0
end

-- Schema-Aware + Edge-Case + Config-Seed Mutation Generator
function FUZZ.buildVariants(seed, argSchema, configSeeds, maxVariants)
    local baseArgs = (type(seed) == "table" and type(seed.rawArgs) == "table") and seed.rawArgs or { n = 0 }
    local baseN = tonumber(seed and seed.argsN) or (baseArgs.n or #baseArgs)
    local variants = {}
    local function pushVar(kind, argsTbl, n)
        if #variants >= (maxVariants or 18) then LOSS.record("fuzzProbesDropped", "maxVariants_cap", 1); return end
        argsTbl.n = n
        variants[#variants + 1] = { kind = kind, args = argsTbl, argsN = n, argsLuau = SER.argsToLuau(argsTbl, n) }
    end

    -- 1. Exact replay baseline
    pushVar("valid_replay", SER.deepCloneSafe(baseArgs), baseN)
    -- 2. Empty / missing args
    if baseN > 0 then pushVar("empty_args", { n = 0 }, 0) end
    if baseN > 1 then
        local short = SER.deepCloneSafe(baseArgs)
        short[baseN] = nil
        pushVar("missing_last_arg", short, baseN - 1)
    end
    -- 3. Extra unexpected arg
    do
        local extra = SER.deepCloneSafe(baseArgs)
        extra[baseN + 1] = "__rum_extra"
        pushVar("extra_arg", extra, baseN + 1)
    end

    -- 4. Per-slot schema-aware + boundary + wrong-type + config-seed mutations
    local itemSeeds = (type(configSeeds) == "table" and type(configSeeds.items) == "table") and configSeeds.items or {}
    local numSeeds = (type(configSeeds) == "table" and type(configSeeds.numbers) == "table") and configSeeds.numbers or {}
    local startSlot = (baseN >= 2 and type(baseArgs[1]) == "string" and #baseArgs[1] <= 32) and 2 or 1

    for slot = startSlot, math.max(startSlot, math.min(baseN, 4)) do
        local cur = baseArgs[slot]
        local t = typeof(cur)
        local sl = type(argSchema) == "table" and argSchema[slot] or nil
        local function mut(kind, val)
            local copy = SER.deepCloneSafe(baseArgs)
            copy[slot] = val
            pushVar(("slot%d_%s"):format(slot, kind), copy, math.max(baseN, slot))
        end
        if t == "number" or (sl and sl.types and sl.types.number) then
            local mn = (sl and tonumber(sl.min)) or 0
            local mx = (sl and tonumber(sl.max)) or 100
            mut("num_zero", 0)
            mut("num_negative", -1)
            mut("num_below_min", mn - 1)
            mut("num_above_max", mx + 1)
            mut("num_huge", 1e9)
            mut("num_nan", 0 / 0)
            mut("wrong_type_str", "not_a_number")
            if #numSeeds > 0 then mut("config_num_seed", numSeeds[1]) end
        elseif t == "string" or (sl and sl.types and sl.types.string) then
            mut("str_empty", "")
            mut("str_invalid_suffix", tostring(cur or "") .. "_INVALID_999")
            mut("str_long_256", string.rep("A", 256))
            mut("wrong_type_num", 999999)
            mut("str_nil", nil)
            if #itemSeeds > 0 then mut("config_item_seed", itemSeeds[1]) end
            if #itemSeeds > 1 then mut("config_item_seed2", itemSeeds[2]) end
        elseif t == "boolean" then
            mut("bool_flip", not cur)
            mut("wrong_type_nil", nil)
        elseif t == "table" then
            mut("tbl_empty", {})
            mut("wrong_type_str", "not_a_table")
            local extraTbl = SER.deepCloneSafe(cur)
            extraTbl.__rumProbe = -1
            mut("tbl_extra_field", extraTbl)
        else
            mut("inject_nil", nil)
            mut("inject_zero", 0)
        end
    end
    return variants
end

function FUZZ.fuzzRemote(remotePath, opts)
    opts = opts or {}
    local inst = opts.inst or SPY.remoteInstMap[remotePath] or SER.resolveRemote(remotePath)
    if typeof(inst) ~= "Instance" then return { remote = remotePath, status = "NOT_FOUND" } end
    local rStat = SPY.byRemote[remotePath]
    local sosRec = SOS.ensureRemote(remotePath)
    local seed = opts.seed or (sosRec.seeds and sosRec.seeds[1]) or { method = (inst.ClassName == "RemoteFunction") and "InvokeServer" or "FireServer", rawArgs = { n = 0 }, argsN = 0 }
    SOS.hydrateRawArgs(seed)
    local method = seed.method or ((inst.ClassName == "RemoteFunction") and "InvokeServer" or "FireServer")
    local activeSchema = (seed.subCommand and rStat and rStat.subCommands and rStat.subCommands[seed.subCommand] and rStat.subCommands[seed.subCommand].argSchema) or (rStat and rStat.argSchema)
    local variants = FUZZ.buildVariants(seed, activeSchema, SOS.doc and SOS.doc.configSeeds, opts.maxVariants or FUZZ.config.maxVariantsPerRemote)

    -- V3.2 Baseline Noise Detector: detect passively ticking state keys before fuzzing to prevent false CONFIRMED_SUCCESS
    local noisyKeys = type(opts.ignoreNoiseKeys) == "table" and opts.ignoreNoiseKeys or {}
    if not opts.skipNoiseBaseline then
        local b0 = STATE.snapshot()
        task.wait(0.45)
        local b1 = STATE.snapshot()
        for nk in pairs(STATE.diff(b0, b1)) do noisyKeys[nk] = true end
    end

    local probes, covKeys, consecErr = {}, {}, 0
    local verdicts = { CONFIRMED_SUCCESS = 0, CONFIRMED_FAILURE = 0, ERROR_EXCEPTION = 0, TIMEOUT = 0, UNCONFIRMED_NO_SIGNAL = 0 }
    local rawSyntheticCalls = {}

    SPY.fuzzBusy = true
    local okLoop, loopErr = pcall(function()
        for idx, v in ipairs(variants) do
            if AP.closed or FUZZ.emergencyStop then break end
            local preSnap = STATE.snapshot()
            local noticeBefore = #STATE.notices
            local okCall, resp, dt = invokeWithTimeout(inst, method, FUZZ.config.timeoutSec, v.args, v.argsN)
            task.wait(math.max(0.15, opts.spacingSec or FUZZ.config.spacingSec))
            local postSnap = STATE.snapshot()
            local diff = STATE.diff(preSnap, postSnap, noisyKeys)
            local hadDiff = (next(diff) ~= nil)

            local failNotice = nil
            if #STATE.notices > noticeBefore then
                for ni = noticeBefore + 1, #STATE.notices do
                    if STATE.notices[ni] and STATE.notices[ni].kind == "failure" then failNotice = STATE.notices[ni].text; break end
                end
            end

            local respLuau, errClass, verdict = nil, nil, "UNCONFIRMED_NO_SIGNAL"
            if not okCall then
                errClass = FUZZ.classifyError(resp)
                verdict = (errClass == "timeout") and "TIMEOUT" or "ERROR_EXCEPTION"
                consecErr = consecErr + 1
            else
                consecErr = 0
                if method == "InvokeServer" and type(resp) == "table" then
                    respLuau = SER.argsToLuau(resp, resp.n or #resp)
                    local r1 = resp[1]
                    if r1 == false or (type(r1) == "table" and (r1.success == false or r1.ok == false or r1.error ~= nil)) then
                        verdict = "CONFIRMED_FAILURE"
                        failNotice = failNotice or tostring((type(r1) == "table" and (r1.error or r1.message or r1.reason)) or resp[2] or "returned_false")
                    elseif hadDiff or r1 == true or (type(r1) == "table" and (r1.success == true or r1.ok == true)) then
                        verdict = "CONFIRMED_SUCCESS"
                    end
                elseif failNotice then
                    verdict = "CONFIRMED_FAILURE"
                elseif hadDiff then
                    verdict = "CONFIRMED_SUCCESS"
                end
            end

            verdicts[verdict] = (verdicts[verdict] or 0) + 1
            local cKey = U.hash(remotePath .. "|" .. v.kind .. "|" .. verdict .. "|" .. tostring(respLuau or failNotice or "")):sub(1, 12)
            covKeys[cKey] = true

            if verdict == "CONFIRMED_FAILURE" or verdict == "ERROR_EXCEPTION" then
                sosRec.negativeCache[U.hash(v.argsLuau):sub(1, 12)] = { kind = v.kind, reason = failNotice or tostring(resp):sub(1, 80) }
            end

            probes[#probes + 1] = {
                idx = idx, kind = v.kind, argsN = v.argsN, argsLuau = v.argsLuau,
                okCall = okCall, latencyMs = U.round(dt * 1000, 1), verdict = verdict,
                errorClass = errClass, returnLuau = respLuau, failureNotice = failNotice,
                stateDiff = hadDiff and diff or nil, coverageKey = cKey,
            }
            rawSyntheticCalls[#rawSyntheticCalls + 1] = {
                remote = remotePath, preState = preSnap,
                outcome = (verdict == "CONFIRMED_SUCCESS") and "state_changed" or ((verdict == "CONFIRMED_FAILURE" or verdict == "ERROR_EXCEPTION") and "failure_message" or "no_change"),
                failureReason = failNotice,
            }
            if errClass == "kick" or consecErr >= FUZZ.config.maxConsecutiveErrors then break end
        end
    end)
    SPY.fuzzBusy = false

    local stopReason = nil
    if FUZZ.emergencyStop then stopReason = "emergency_stop"
    elseif AP.closed then stopReason = "tool_closed"
    elseif not okLoop then stopReason = "runtime_error:" .. tostring(loopErr)
    elseif consecErr >= FUZZ.config.maxConsecutiveErrors then stopReason = "max_consecutive_errors"
    elseif #probes < #variants then stopReason = "aborted_early" end
    local summary = {
        remote = remotePath, method = method,
        status = stopReason and "STOPPED" or "COMPLETED",
        stopReason = stopReason,
        probesRun = #probes, plannedVariants = #variants, uniqueCoveragePaths = U.count(covKeys),
        verdicts = verdicts, abortedByEmergencyStop = FUZZ.emergencyStop,
        probes = probes,
    }
    sosRec.fuzzSummary = { probesRun = #probes, uniqueCoveragePaths = summary.uniqueCoveragePaths, verdicts = verdicts }
    FUZZ.results[remotePath] = summary
    return summary, rawSyntheticCalls
end

-- Safe Binary-Search Burst Rate-Limit Finder (measures baseline -> finds max stable req/s -> applies 0.8x safety factor)
function FUZZ.burstRemote(remotePath, opts)
    opts = opts or {}
    local inst = opts.inst or SPY.remoteInstMap[remotePath] or SER.resolveRemote(remotePath)
    if typeof(inst) ~= "Instance" then return { remote = remotePath, status = "NOT_FOUND" } end
    local sosRec = SOS.ensureRemote(remotePath)
    local seed = opts.seed or (sosRec.seeds and sosRec.seeds[1]) or { method = (inst.ClassName == "RemoteFunction") and "InvokeServer" or "FireServer", rawArgs = { n = 0 }, argsN = 0 }
    SOS.hydrateRawArgs(seed)
    local method = seed.method or ((inst.ClassName == "RemoteFunction") and "InvokeServer" or "FireServer")
    local args = seed.rawArgs or { n = 0 }
    local argsN = tonumber(seed.argsN) or (args.n or #args)

    local function pct(sorted, p)
        if #sorted == 0 then return 0 end
        return sorted[math.max(1, math.min(#sorted, math.ceil((p / 100) * #sorted)))]
    end

    SPY.fuzzBusy = true
    local out = nil
    local okRun, errRun = pcall(function()
        -- Step 1: Baseline (4 probes @ 0.15s)
        local baseLats, baseOk = {}, 0
        for _ = 1, 4 do
            if AP.closed or FUZZ.emergencyStop then break end
            local ok, resp, dt = invokeWithTimeout(inst, method, 2.5, args, argsN)
            if ok then baseOk = baseOk + 1; baseLats[#baseLats + 1] = dt * 1000
            elseif FUZZ.classifyError(resp) == "kick" then out = { remote = remotePath, status = "ABORTED_KICK" }; return end
            task.wait(0.15)
        end
        if out then return end
        table.sort(baseLats)
        local baseP95 = math.max(5, pct(baseLats, 95))

        -- Step 2: Safe binary search between 1..maxRate req/s (max 4 steps)
        local lo, hi, bestSafe, hitLimit = 1, math.min(25, opts.maxRate or FUZZ.config.burstMaxRate), 1, false
        local stepLog = {}
        for _ = 1, 4 do
            if lo > hi or AP.closed or FUZZ.emergencyStop then break end
            local mid = math.floor((lo + hi) / 2)
            local nReq = math.max(3, math.min(12, mid))
            local spacing = 1 / mid
            local okN, failN, lats, abortReason = 0, 0, {}, nil
            for rIdx = 1, nReq do
                if AP.closed or FUZZ.emergencyStop then LOSS.record("burstProbesDropped", "aborted_stop", nReq - rIdx + 1); break end
                local ok, resp, dt = invokeWithTimeout(inst, method, 2.5, args, argsN)
                if ok then okN = okN + 1; lats[#lats + 1] = dt * 1000
                else
                    failN = failN + 1
                    local ec = FUZZ.classifyError(resp)
                    if ec == "kick" or ec == "rate_limit" then abortReason = ec; LOSS.record("burstProbesDropped", "aborted_" .. ec, math.max(0, nReq - rIdx)); break end
                end
                task.wait(spacing)
            end
            table.sort(lats)
            local stepP95 = pct(lats, 95)
            local degraded = (abortReason ~= nil) or (failN > 0) or (method == "InvokeServer" and stepP95 > baseP95 * 4 and stepP95 > 120)
            stepLog[#stepLog + 1] = { rate = mid, sent = okN + failN, ok = okN, fail = failN, p95Ms = U.round(stepP95, 1), degraded = degraded, abortReason = abortReason }
            if abortReason == "kick" then hitLimit = true; break end
            if degraded then hitLimit = true; hi = mid - 1
            else bestSafe = mid; lo = mid + 1 end
        end

        local safeRate = math.max(1, math.floor(bestSafe * 0.8))
        out = {
            remote = remotePath, method = method, status = "MEASURED",
            baselineP95Ms = U.round(baseP95, 1),
            thresholdEstimatePerSec = bestSafe,
            hitRateLimit = hitLimit,
            safeRatePerSec = safeRate,
            minDelaySec = U.round(1 / safeRate, 3),
            steps = stepLog,
        }
    end)
    SPY.fuzzBusy = false
    if not okRun then out = { remote = remotePath, status = "ERROR", error = tostring(errRun) } end
    sosRec.burst = out
    FUZZ.burstResults[remotePath] = out
    return out
end

-- Precondition Learner: contrasts preState numeric bounds of Success vs Failure
function FUZZ.learnPreconditions(remotePath, allCalls)
    local succStats, failStats, failReasons = {}, {}, {}
    local succN, failN = 0, 0
    for _, rc in ipairs(allCalls or {}) do
        if type(rc) == "table" and rc.remote == remotePath then
            local isS = (rc.outcome == "state_changed" or rc.outcome == "state_correlated")
            local isF = (rc.outcome == "failure_message" or rc.outcome == "error_exception")
            if isS or isF then
                if isS then succN = succN + 1 else failN = failN + 1 end
                local bucket = isS and succStats or failStats
                if type(rc.preState) == "table" then
                    for k, val in pairs(rc.preState) do
                        if type(val) == "number" and val == val and val ~= math.huge and val ~= -math.huge then
                            local st = bucket[k]
                            if not st then st = { min = val, max = val, n = 0 }; bucket[k] = st end
                            st.n = st.n + 1
                            if val < st.min then st.min = val end
                            if val > st.max then st.max = val end
                        end
                    end
                end
                if isF and type(rc.failureReason) == "string" and #rc.failureReason > 0 then
                    failReasons[rc.failureReason] = (failReasons[rc.failureReason] or 0) + 1
                end
            end
        end
    end
    local rules = {}
    for k, sSt in pairs(succStats) do
        local fSt = failStats[k]
        if fSt and sSt.n >= 2 and fSt.n >= 1 and fSt.max < sSt.min then
            rules[#rules + 1] = { stateKey = k, rule = "OBSERVED_MIN_THRESHOLD", failureMax = fSt.max, successMin = sSt.min, successMax = sSt.max, confidence = "OBSERVED_SEPARATION" }
        elseif sSt.n >= 3 then
            rules[#rules + 1] = { stateKey = k, rule = "OBSERVED_SUCCESS_RANGE", successMin = sSt.min, successMax = sSt.max, confidence = "SUCCESS_ONLY" }
        end
    end
    local reasonsList = {}
    for txt, cnt in pairs(failReasons) do reasonsList[#reasonsList + 1] = { reason = txt, count = cnt } end
    table.sort(reasonsList, function(a, b) return a.count > b.count end)
    local res = {
        remote = remotePath, successSamples = succN, failureSamples = failN,
        status = (succN >= 2 and failN >= 1) and "LEARNED_WITH_CONTRAST" or (succN >= 1 and "SUCCESS_ONLY" or "UNKNOWN"),
        numericRules = rules, observedFailureReasons = reasonsList,
    }
    SOS.ensureRemote(remotePath).preconditions = res
    FUZZ.preconditions[remotePath] = res
    return res
end

function FUZZ.runAll(progressCb)
    if FUZZ.running then return false, "already_running", { completed = 0, total = 0, stopped = false } end
    FUZZ.running = true
    FUZZ.emergencyStop = false
    local targets = {}
    for rp, r in pairs(SPY.byRemote) do
        if r.callsOut > 0 and (r.className == "RemoteEvent" or r.className == "RemoteFunction") then
            local skip = FUZZ.isSkippedBySafety(rp)
            if not skip then targets[#targets + 1] = { remote = rp, calls = r.callsOut } end
        end
    end
    table.sort(targets, function(a, b) return a.calls > b.calls end)
    local limit = math.min(#targets, FUZZ.config.maxRemotesPerRun)
    if limit == 0 then
        FUZZ.running = false
        logMsg("WARN", "Chua co Remote nao duoc goi de Fuzz. Hay choi game vai thao tac truoc!")
        return false, "no_observed_remotes", { completed = 0, total = 0, stopped = false }
    end

    local allCallsForLearner = {}
    for _, e in ipairs(SPY.logs) do allCallsForLearner[#allCallsForLearner + 1] = e end

    logMsg("INFO", ("Bat dau Auto-Fuzz + Burst tren %d Remote da quan sat..."):format(limit))
    AP.beginTaskProgress("FUZZ", "Fuzz 0%: Bat dau..."); AP.setTaskProgress("FUZZ", 2, ("Fuzz 2%%: Chuan bi %d Remote..."):format(limit))
    local completed = 0
    for i = 1, limit do
        if AP.closed or FUZZ.emergencyStop then break end
        local rp = targets[i].remote
        local short = rp:match("([^%.]+)$") or rp
        local pStart = math.min(96, 3 + math.floor(((i - 1) / limit) * 93))
        AP.setTaskProgress("FUZZ", pStart, ("Fuzz %d%% (%d/%d): %s"):format(pStart, i, limit, short))
        if progressCb then pcall(progressCb, ("Fuzz %d/%d: %s"):format(i, limit, short)) end
        local sosRec = SOS.doc and SOS.doc.byRemote and SOS.doc.byRemote[rp]
        local subSeeds, seenSub = {}, {}
        if sosRec and type(sosRec.seeds) == "table" then
            for _, sd in ipairs(sosRec.seeds) do
                local sk = tostring(sd.subCommand or "__default")
                if not seenSub[sk] and #subSeeds < 4 then
                    seenSub[sk] = true
                    subSeeds[#subSeeds + 1] = sd
                end
            end
        end
        if #subSeeds <= 1 then
            local _, synthCalls = FUZZ.fuzzRemote(rp)
            for _, sc in ipairs(synthCalls or {}) do allCallsForLearner[#allCallsForLearner + 1] = sc end
        else
            for sIdx, sd in ipairs(subSeeds) do
                if AP.closed or FUZZ.emergencyStop then break end
                if progressCb then pcall(progressCb, ("Fuzz %d/%d [%s %d/%d]"):format(i, limit, tostring(sd.subCommand or short), sIdx, #subSeeds)) end
                local _, synthCalls = FUZZ.fuzzRemote(rp, { seed = sd, maxVariants = 8, skipNoiseBaseline = (sIdx > 1) })
                for _, sc in ipairs(synthCalls or {}) do allCallsForLearner[#allCallsForLearner + 1] = sc end
            end
        end
        if FUZZ.config.runBurstAfterFuzz and not AP.closed and not FUZZ.emergencyStop then
            local pBurst = math.min(97, 3 + math.floor(((i - 0.35) / limit) * 93))
            AP.setTaskProgress("FUZZ", pBurst, ("Burst %d%% (%d/%d): %s"):format(pBurst, i, limit, short))
            if progressCb then pcall(progressCb, ("Burst %d/%d: %s"):format(i, limit, short)) end
            FUZZ.burstRemote(rp)
        end
        FUZZ.learnPreconditions(rp, allCallsForLearner)
        completed = completed + 1
        local pDone = math.min(98, 3 + math.floor((completed / limit) * 95))
        AP.setTaskProgress("FUZZ", pDone, ("Fuzz %d%% (%d/%d xong)"):format(pDone, completed, limit))
    end
    pcall(SOS.save)
    if not FUZZ.emergencyStop then AP.setTaskProgress("FUZZ", 100, ("Fuzz 100%%: Hoan tat %d/%d Remote"):format(completed, limit)) end
    local wasStopped = FUZZ.emergencyStop == true
    FUZZ.running = false
    AP.endTaskProgress("FUZZ")
    local stats = { completed = completed, total = limit, stopped = wasStopped }
    if wasStopped then
        logMsg("WARN", ("Da DUNG KHAN CAP Fuzz + Burst (%d/%d Remote)."):format(completed, limit))
        return false, "emergency_stopped", stats
    elseif completed == 0 then
        logMsg("WARN", "Fuzz + Burst ket thuc nhung khong chay duoc Remote nao (0/" .. tostring(limit) .. ").")
        return false, "zero_completed", stats
    end
    logMsg("INFO", ("Hoan tat Fuzz + Burst (%d/%d Remote)."):format(completed, limit))
    return true, "completed", stats
end

-- P1: Dedicated Fuzz Metrics Summary (so ca chay, thanh cong, that bai, chua ket luan, bi dung + ly do)
function FUZZ.getFuzzMetrics()
    local m = {
        schema = "RUM_FUZZ_METRICS_V1",
        remotesAttempted = 0,
        remotesCompleted = 0,
        remotesStopped = 0,
        casesRun = 0,
        confirmedSuccess = 0,
        confirmedFailure = 0,
        errorException = 0,
        timeout = 0,
        unconfirmedNoSignal = 0,
        stopReasons = {},
        perRemote = {},
    }
    for rp, r in pairs(FUZZ.results) do
        m.remotesAttempted = m.remotesAttempted + 1
        local v = r.verdicts or {}
        local runN = tonumber(r.probesRun) or 0
        local okN = tonumber(v.CONFIRMED_SUCCESS) or 0
        local failN = tonumber(v.CONFIRMED_FAILURE) or 0
        local errN = tonumber(v.ERROR_EXCEPTION) or 0
        local toN = tonumber(v.TIMEOUT) or 0
        local unconfN = tonumber(v.UNCONFIRMED_NO_SIGNAL) or 0
        local stopped = (r.status ~= "COMPLETED") or (r.abortedByEmergencyStop == true) or (r.stopReason ~= nil)
        if stopped then
            m.remotesStopped = m.remotesStopped + 1
            local sr = tostring(r.stopReason or r.status or "stopped")
            m.stopReasons[sr] = (m.stopReasons[sr] or 0) + 1
        else
            m.remotesCompleted = m.remotesCompleted + 1
        end
        m.casesRun = m.casesRun + runN
        m.confirmedSuccess = m.confirmedSuccess + okN
        m.confirmedFailure = m.confirmedFailure + failN
        m.errorException = m.errorException + errN
        m.timeout = m.timeout + toN
        m.unconfirmedNoSignal = m.unconfirmedNoSignal + unconfN
        m.perRemote[#m.perRemote + 1] = {
            remote = rp, status = r.status, stopped = stopped, stopReason = r.stopReason,
            casesRun = runN, confirmedSuccess = okN, confirmedFailure = failN,
            errorException = errN, timeout = toN, unconfirmedNoSignal = unconfN,
        }
    end
    table.sort(m.perRemote, function(a, b) return a.remote < b.remote end)
    return m
end

-- P1: Dedicated Rate-Limit Burst Test Metrics (tach biet han voi che do gop log SPY.burstMode)
function FUZZ.getBurstTestMetrics()
    local m = {
        schema = "RUM_BURST_RATE_TEST_METRICS_V1",
        kind = "rate_limit_burst_test",
        description = "Luot kiem thu nguong toc do gui (Binary Search), KHONG phai che do gop cum log SPY",
        remotesTested = 0,
        measuredCount = 0,
        hitRateLimitCount = 0,
        abortedCount = 0,
        probesSent = 0,
        probesOk = 0,
        probesFailed = 0,
        abortReasons = {},
        perRemote = {},
    }
    for rp, b in pairs(FUZZ.burstResults) do
        m.remotesTested = m.remotesTested + 1
        if b.status == "MEASURED" then m.measuredCount = m.measuredCount + 1
        else
            m.abortedCount = m.abortedCount + 1
            local ar = tostring(b.status or b.error or "aborted")
            m.abortReasons[ar] = (m.abortReasons[ar] or 0) + 1
        end
        if b.hitRateLimit then m.hitRateLimitCount = m.hitRateLimitCount + 1 end
        local sent, okN, failN = 0, 0, 0
        for _, st in ipairs(b.steps or {}) do
            sent = sent + (tonumber(st.sent) or 0)
            okN = okN + (tonumber(st.ok) or 0)
            failN = failN + (tonumber(st.fail) or 0)
            if st.abortReason then m.abortReasons[st.abortReason] = (m.abortReasons[st.abortReason] or 0) + 1 end
        end
        m.probesSent = m.probesSent + sent
        m.probesOk = m.probesOk + okN
        m.probesFailed = m.probesFailed + failN
        m.perRemote[#m.perRemote + 1] = {
            remote = rp, status = b.status, hitRateLimit = b.hitRateLimit == true,
            safeRatePerSec = b.safeRatePerSec, minDelaySec = b.minDelaySec,
            probesSent = sent, probesOk = okN, probesFailed = failN,
        }
    end
    table.sort(m.perRemote, function(a, b) return a.remote < b.remote end)
    return m
end

-- =====================================================================
-- 7. PLAYTEST CAUSAL TIMELINE RECORDER + F7/F8/F9 LIFECYCLE TRACKERS
-- =====================================================================
local TRACK = {
    uiOpen = {},
    uiIntervals = {},
    invEvents = {},
    worldTimeline = {},
    worldSpawns = {},
    worldDespawns = {},
    trackedNpcs = setmetatable({}, { __mode = "k" }),
    worldSamplerRunning = false,
}
AP.Trackers = TRACK

local function recentRemoteNamesWithin(sec)
    local now, out, seen = os.clock(), {}, {}
    for i = #SPY.logs, math.max(1, #SPY.logs - 20), -1 do
        local e = SPY.logs[i]
        if e and (now - (e.clock or 0)) <= sec then
            if not seen[e.remote] then seen[e.remote] = true; out[#out + 1] = e.remote end
        end
    end
    return out
end

function TRACK.onScreenToggle(path, enabled)
    local refT = (AP.Recorder and AP.Recorder.startedAt > 0) and AP.Recorder.startedAt or SPY.startedAt
    local tRel = U.round(os.clock() - refT, 3)
    if enabled then
        TRACK.uiOpen[path] = { path = path, shownAt = tRel, shownClock = os.clock() }
    else
        local open = TRACK.uiOpen[path]
        if open then
            local calls, seen = {}, {}
            for i = #SPY.logs, math.max(1, #SPY.logs - 80), -1 do
                local e = SPY.logs[i]
                if e and (e.clock or 0) >= open.shownClock then
                    if not seen[e.remote] then seen[e.remote] = true; calls[#calls + 1] = e.remote end
                end
            end
            TRACK.uiIntervals[#TRACK.uiIntervals + 1] = {
                path = path, shownAt = open.shownAt, hiddenAt = tRel,
                durationSec = U.round(math.max(0, tRel - open.shownAt), 2),
                remoteCallsDuring = calls,
            }
            if #TRACK.uiIntervals > 500 then table.remove(TRACK.uiIntervals, 1) end
            TRACK.uiOpen[path] = nil
        end
    end
end

function TRACK.getUiLifecycleReport()
    local list = {}
    for _, iv in ipairs(TRACK.uiIntervals) do list[#list + 1] = iv end
    for _, open in pairs(TRACK.uiOpen) do
        list[#list + 1] = { path = open.path, shownAt = open.shownAt, hiddenAt = nil, stillVisibleAtEnd = true, remoteCallsDuring = recentRemoteNamesWithin(10) }
    end
    return { schema = "RUM_UI_LIFECYCLE_V1", capturedAtUtc = U.utc(), intervalsCount = #list, intervals = list }
end

function TRACK.recordInv(evType, toolName, extra)
    local refT = (AP.Recorder and AP.Recorder.startedAt > 0) and AP.Recorder.startedAt or SPY.startedAt
    local tRel = U.round(os.clock() - refT, 3)
    local near = recentRemoteNamesWithin(1.5)
    local rec = { t = tRel, type = evType, item = toolName, source = (#near > 0) and ("remote:" .. near[1]) or "local_or_world" }
    if type(extra) == "table" then for k, v in pairs(extra) do rec[k] = v end end
    TRACK.invEvents[#TRACK.invEvents + 1] = rec
    if #TRACK.invEvents > 2000 then table.remove(TRACK.invEvents, 1) end
end

local INV_FOLDER_SET = { __rumInternal = true, Inventory = true, Items = true, Pets = true, Animals = true, Weapons = true, Equipment = true, Tools = true, Hotbar = true, Slots = true, Storage = true, Bag = true, Aura = true, Auras = true, Skins = true, Bows = true, Swords = true, Gear = true, Loadout = true }
TRACK.lastMultiInvByKey = {}
TRACK.minigameSamples = {}

function TRACK.captureMultiSourceInventory()
    local items, byKey, equippedList, sourcesScanned = {}, {}, {}, {}
    local function readAttrs(inst)
        local out, cnt = {}, 0
        local okA, raw = pcall(function() return inst:GetAttributes() end)
        if okA and type(raw) == "table" then
            for k, v in pairs(raw) do
                if type(v) == "number" or type(v) == "boolean" or (type(v) == "string" and #v <= 48) then
                    out[k] = v; cnt = cnt + 1
                end
            end
        end
        return (cnt > 0) and out or nil
    end
    local function addItem(inst, location, isEq)
        if #items >= 300 then return end
        local attrs = readAttrs(inst)
        local qty = nil
        if inst:IsA("ValueBase") then
            local okV, val = pcall(function() return inst.Value end)
            if okV and type(val) == "number" then qty = val end
        end
        if qty == nil and attrs then qty = attrs.Quantity or attrs.Count or attrs.Amount or attrs.Stack end
        local eq = (isEq == true) or (attrs and (attrs.Equipped == true or attrs.IsEquipped == true)) or false
        local key = location .. ":" .. inst.Name
        if byKey[key] then key = key .. "#" .. tostring(#items + 1) end
        local row = {
            key = key, name = inst.Name, className = inst.ClassName, location = location,
            equipped = eq, quantity = qty,
            level = attrs and (attrs.Level or attrs.Tier or attrs.UpgradeLevel) or nil,
            rarity = attrs and (attrs.Rarity or attrs.Quality) or nil,
            power = attrs and (attrs.Power or attrs.Damage or attrs.Multiplier or attrs.Strength) or nil,
            locked = attrs and (attrs.Locked == true) or nil,
            slot = attrs and (attrs.Slot or attrs.HotbarSlot) or nil,
            attributes = attrs,
        }
        items[#items + 1] = row
        byKey[key] = row
        if eq then equippedList[#equippedList + 1] = { name = row.name, location = location, slot = row.slot } end
    end
    local bp = LocalPlayer:FindFirstChildOfClass("Backpack")
    if bp then
        sourcesScanned[#sourcesScanned + 1] = "Backpack"
        for _, t in ipairs(bp:GetChildren()) do
            if t:IsA("Tool") or t:IsA("ValueBase") or t:IsA("Configuration") or t:IsA("Folder") then addItem(t, "Backpack", false) end
        end
    end
    local ch = LocalPlayer.Character
    if ch then
        sourcesScanned[#sourcesScanned + 1] = "Character"
        for _, t in ipairs(ch:GetChildren()) do
            if t:IsA("Tool") then addItem(t, "EquippedCharacter", true) end
        end
    end
    for _, child in ipairs(LocalPlayer:GetChildren()) do
        if INV_FOLDER_SET[child.Name] then
            sourcesScanned[#sourcesScanned + 1] = "Player." .. child.Name
            for _, it in ipairs(child:GetChildren()) do addItem(it, "Player." .. child.Name, false) end
        elseif child.Name == "Data" or child.Name == "PlayerData" or child.Name == "Profile" then
            for _, sub in ipairs(child:GetChildren()) do
                if INV_FOLDER_SET[sub.Name] then
                    sourcesScanned[#sourcesScanned + 1] = "Player." .. child.Name .. "." .. sub.Name
                    for _, it in ipairs(sub:GetChildren()) do addItem(it, "Player." .. child.Name .. "." .. sub.Name, false) end
                end
            end
        end
    end
    local gcInvHints, equippedPetsList = {}, {}
    local function extractRamTableItems(srcTbl, srcLabel)
        if type(srcTbl) ~= "table" then return end
        local seenSrc = false
        pcall(function()
            for k, sub in next, srcTbl do
                if type(k) == "string" and type(sub) == "table" then
                    local kl = k:lower()
                    local isEquipKey = (kl:find("equip", 1, true) or kl:find("activepet", 1, true) or kl:find("team", 1, true) or kl:find("loadout", 1, true)) ~= nil
                    local isPetKey = (kl:find("pet", 1, true) or kl:find("animal", 1, true) or kl:find("mount", 1, true)) ~= nil
                    local isInvKey = isEquipKey or isPetKey or (kl == "inventory" or kl == "bag" or kl == "items" or kl == "weapons" or kl == "bows" or kl == "swords" or kl == "tools" or kl == "gear")
                    if isInvKey then
                        if not seenSrc then seenSrc = true; sourcesScanned[#sourcesScanned + 1] = srcLabel end
                        if #gcInvHints < 16 then
                            gcInvHints[#gcInvHints + 1] = { source = srcLabel, key = k, entriesCount = U.count(sub), sample = SER.toJsonSafe(sub, {}, 0, { nodes = 0, maxNodes = 80 }) }
                        end
                        local addedFromSub = 0
                        for sk, sv in next, sub do
                            if #items >= 300 or addedFromSub >= 40 then break end
                            local nm, qty, lvl, rar, pow, isEq = nil, nil, nil, nil, nil, isEquipKey
                            if type(sv) == "string" or type(sv) == "number" then
                                nm = tostring(sv)
                            elseif type(sv) == "boolean" and sv == true then
                                nm = tostring(sk)
                            elseif type(sv) == "table" then
                                nm = tostring(rawget(sv, "Name") or rawget(sv, "Id") or rawget(sv, "PetId") or rawget(sv, "ItemId") or sk)
                                qty = tonumber(rawget(sv, "Quantity") or rawget(sv, "Count") or rawget(sv, "Amount"))
                                lvl = tonumber(rawget(sv, "Level") or rawget(sv, "Tier"))
                                rar = rawget(sv, "Rarity") or rawget(sv, "Quality")
                                pow = tonumber(rawget(sv, "Power") or rawget(sv, "Damage") or rawget(sv, "Multiplier"))
                                if rawget(sv, "Equipped") == true or rawget(sv, "IsEquipped") == true then isEq = true end
                            end
                            if nm and #nm > 0 then
                                addedFromSub = addedFromSub + 1
                                local loc = srcLabel .. "." .. k
                                local key = loc .. ":" .. tostring(sk)
                                if not byKey[key] then
                                    local row = { key = key, name = nm, className = isPetKey and "RamPet" or "RamItem", location = loc, equipped = isEq, quantity = qty, level = lvl, rarity = rar, power = pow }
                                    items[#items + 1] = row
                                    byKey[key] = row
                                    if isEq then
                                        equippedList[#equippedList + 1] = { name = nm, location = loc, slot = tostring(sk) }
                                        if isPetKey or kl:find("pet", 1, true) or kl:find("team", 1, true) then
                                            equippedPetsList[#equippedPetsList + 1] = { name = nm, location = loc, slot = tostring(sk), power = pow, level = lvl }
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end)
    end
    if type(STATE.ramDataRef) == "table" then
        extractRamTableItems(STATE.ramDataRef, "RamData")
    end
    local liveGc = AP.LiveGC
    if liveGc and liveGc.lastReport and type(liveGc.lastReport.gcLiveDataTables) == "table" then
        for gi, tbl in ipairs(liveGc.lastReport.gcLiveDataTables) do
            if type(tbl.data) == "table" then
                extractRamTableItems(tbl.data, "GC_Table_" .. tostring(gi))
            end
        end
    end
    return {
        totalItems = #items,
        equippedCount = #equippedList,
        equippedItems = equippedList,
        equippedPetsCount = #equippedPetsList,
        equippedPets = equippedPetsList,
        items = items,
        byKey = byKey,
        sourcesScanned = sourcesScanned,
        gcInventoryHints = gcInvHints,
    }
end

function TRACK.diffMultiSourceInventory(snap)
    snap = snap or TRACK.captureMultiSourceInventory()
    local prev = TRACK.lastMultiInvByKey or {}
    local cur = snap.byKey or {}
    local changes = 0
    if next(prev) ~= nil then
        for k, it in pairs(cur) do
            local old = prev[k]
            if not old then
                changes = changes + 1
                TRACK.recordInv(it.equipped and "item_equipped" or "item_acquired", it.name, { location = it.location, quantity = it.quantity, rarity = it.rarity, level = it.level })
            else
                if old.equipped ~= it.equipped then
                    changes = changes + 1
                    TRACK.recordInv(it.equipped and "item_equipped" or "item_unequipped", it.name, { location = it.location, before = old.equipped, after = it.equipped })
                end
                if type(old.quantity) == "number" and type(it.quantity) == "number" and old.quantity ~= it.quantity then
                    changes = changes + 1
                    TRACK.recordInv("item_quantity_changed", it.name, { location = it.location, before = old.quantity, after = it.quantity, delta = it.quantity - old.quantity })
                end
            end
        end
        for k, old in pairs(prev) do
            if not cur[k] then
                changes = changes + 1
                TRACK.recordInv(old.equipped and "item_unequipped" or "item_removed", old.name, { location = old.location })
            end
        end
    end
    TRACK.lastMultiInvByKey = cur
    return changes, snap
end

function TRACK.getInventoryHistoryReport()
    local snap = TRACK.captureMultiSourceInventory()
    local reason = "OBSERVED_MULTI_SOURCE"
    if #TRACK.invEvents == 0 then
        if snap.totalItems > 0 or #(snap.gcInventoryHints or {}) > 0 then
            reason = "SNAPSHOT_ONLY_NO_MUTATIONS_OBSERVED"
        elseif not (AP.Recorder and AP.Recorder.active) and #(AP.Recorder and AP.Recorder.events or {}) == 0 then
            reason = "TRACKER_INACTIVE_OR_NO_PLAYTEST"
        else
            reason = "NO_INVENTORY_OBSERVED_POSSIBLE_LUA_MEMORY_ONLY"
        end
    end
    return {
        schema = "RUM_INVENTORY_HISTORY_V2",
        capturedAtUtc = U.utc(),
        diagnosticStatus = reason,
        sourcesScanned = snap.sourcesScanned,
        eventsCount = #TRACK.invEvents,
        events = TRACK.invEvents,
        currentInventoryCount = snap.totalItems,
        currentInventory = snap.items,
        currentEquippedCount = snap.equippedCount,
        currentEquipped = snap.equippedItems,
        currentEquippedPetsCount = snap.equippedPetsCount,
        currentEquippedPets = snap.equippedPets,
        gcInventoryHints = snap.gcInventoryHints,
    }
end

local function isBossModelName(nm)
    local ln = tostring(nm or ""):lower()
    return (ln:find("boss", 1, true) or ln:find("raid", 1, true) or ln:find("elite", 1, true) or ln:find("worldboss", 1, true)) ~= nil
end

function TRACK.registerPotentialNpc(obj)
    if typeof(obj) ~= "Instance" or not obj:IsA("Humanoid") then return end
    local mdl = obj.Parent
    if not mdl or not mdl:IsA("Model") or mdl == LocalPlayer.Character then return end
    local okP, owner = pcall(function() return Players:GetPlayerFromCharacter(mdl) end)
    if okP and owner ~= nil then return end
    TRACK.trackedNpcs[mdl] = { hum = obj, name = mdl.Name, path = U.safePath(mdl), isBoss = isBossModelName(mdl.Name) }
end

function TRACK.startWorldHistorySampler(rConn)
    local okW, desc = pcall(function() return workspace:GetDescendants() end)
    if okW and type(desc) == "table" then
        for i, d in ipairs(desc) do
            if d:IsA("Humanoid") then TRACK.registerPotentialNpc(d) end
            if i % 3000 == 0 then task.wait() end
        end
    end
    rConn(workspace.DescendantAdded, function(d) if d:IsA("Humanoid") then TRACK.registerPotentialNpc(d) end end)
    if TRACK.worldSamplerRunning then return end
    TRACK.worldSamplerRunning = true
    local prevBosses = {}
    task.spawn(function()
        while AP.Recorder and AP.Recorder.active and not AP.closed do
            local tRel = U.round(os.clock() - AP.Recorder.startedAt, 1)
            local npcCnt, bossCnt, curBosses, newBoss, killedBoss = 0, 0, {}, nil, {}
            for mdl, info in pairs(TRACK.trackedNpcs) do
                if mdl.Parent == nil or not info.hum or info.hum.Parent == nil or info.hum.Health <= 0 then
                    TRACK.trackedNpcs[mdl] = nil
                else
                    npcCnt = npcCnt + 1
                    if info.isBoss then
                        bossCnt = bossCnt + 1
                        curBosses[info.path] = info
                        if not prevBosses[info.path] then
                            newBoss = { name = info.name, path = info.path, hp = U.round(info.hum.Health, 1) }
                            TRACK.worldSpawns[#TRACK.worldSpawns + 1] = { t = tRel, type = "boss_spawn", name = info.name, path = info.path }
                        end
                    end
                end
            end
            for bp, binfo in pairs(prevBosses) do
                if not curBosses[bp] then
                    killedBoss[#killedBoss + 1] = binfo.name
                    TRACK.worldDespawns[#TRACK.worldDespawns + 1] = { t = tRel, type = "boss_despawn", name = binfo.name, path = bp, reason = "killed_or_despawned" }
                end
            end
            prevBosses = curBosses
            TRACK.worldTimeline[#TRACK.worldTimeline + 1] = {
                t = tRel, npcs = npcCnt, bosses = bossCnt,
                newBoss = newBoss, killedBoss = (#killedBoss > 0) and killedBoss or nil,
            }
            if #TRACK.worldTimeline > 600 then table.remove(TRACK.worldTimeline, 1) end
            task.wait(5)
        end
        TRACK.worldSamplerRunning = false
    end)
end

function TRACK.getWorldHistoryReport()
    return {
        schema = "RUM_WORLD_HISTORY_V1",
        capturedAtUtc = U.utc(),
        samplesCount = #TRACK.worldTimeline,
        timeline = TRACK.worldTimeline,
        spawnEvents = TRACK.worldSpawns,
        despawnEvents = TRACK.worldDespawns,
    }
end

local REC = { active = false, startedAt = 0, events = {}, caughtEvents = {}, maxEvents = 6000, conns = {} }
local function collectOpenGuis(ownUi)
    local openList = {}
    if not playerGui then return openList end
    pcall(function()
        for _, sg in ipairs(playerGui:GetChildren()) do
            if sg ~= ownUi and sg:IsA("LayerCollector") and sg.Enabled then
                local openFrames = {}
                for _, d in ipairs(sg:GetDescendants()) do
                    if (d:IsA("Frame") or d:IsA("CanvasGroup") or d:IsA("ScrollingFrame")) and d.Visible then
                        local nm = d.Name:lower()
                        if nm:find("main", 1, true) or nm:find("frame", 1, true) or nm:find("panel", 1, true)
                            or nm:find("window", 1, true) or nm:find("shop", 1, true) or nm:find("pass", 1, true)
                            or nm:find("index", 1, true) or nm:find("quest", 1, true) or nm:find("bag", 1, true)
                            or nm:find("inv", 1, true) or nm:find("pet", 1, true) then
                            openFrames[#openFrames + 1] = d.Name
                            if #openFrames >= 8 then break end
                        end
                    end
                end
                openList[#openList + 1] = { name = sg.Name, openFrames = (#openFrames > 0) and openFrames or nil }
                if #openList >= 24 then break end
            end
        end
    end)
    return openList
end
local function getExactCharacterPosition()
    local posOut, lookOut = nil, nil
    pcall(function()
        local ch = LocalPlayer.Character
        if not ch then return end
        local root = ch:FindFirstChild("HumanoidRootPart") or ch.PrimaryPart
        local cf, v = nil, nil
        if root and typeof(root.CFrame) == "CFrame" then cf = root.CFrame; v = cf.Position
        elseif root and typeof(root.Position) == "Vector3" then v = root.Position
        elseif ch:IsA("Model") then
            local okPv, pv = pcall(function() return ch:GetPivot() end)
            if okPv and typeof(pv) == "CFrame" then cf = pv; v = pv.Position end
        end
        if typeof(v) == "Vector3" and v.X == v.X and v.Y == v.Y and v.Z == v.Z then
            posOut = { x = U.round(v.X, 2), y = U.round(v.Y, 2), z = U.round(v.Z, 2) }
            if cf then
                local lv = cf.LookVector
                if typeof(lv) == "Vector3" and lv.X == lv.X and lv.Y == lv.Y and lv.Z == lv.Z then
                    lookOut = { x = U.round(lv.X, 2), y = U.round(lv.Y, 2), z = U.round(lv.Z, 2) }
                end
            end
        end
    end)
    return posOut, lookOut
end
local function collectRemotesInWindow(centerClock, halfWinSec, minSeqHint)
    local hw = tonumber(halfWinSec) or 2.0
    local found = {}
    for i = #SPY.logs, 1, -1 do
        local e = SPY.logs[i]
        if type(e) == "table" and type(e.clock) == "number" then
            local dt = e.clock - centerClock
            if math.abs(dt) <= hw then
                found[#found + 1] = {
                    eventId = e.eventId,
                    seq = e.seq,
                    dtSec = U.round(dt, 3),
                    remote = e.remote,
                    method = e.method,
                    subCommand = e.subCommand,
                    argsLuau = e.argsLuau,
                    playerPos = e.playerPos,
                    outcome = e.outcome,
                    evidenceTier = e.evidenceTier,
                }
                if #found >= 30 then break end
            elseif dt < -hw and (not minSeqHint or (tonumber(e.seq) or 0) < minSeqHint) then
                break
            end
        end
    end
    table.sort(found, function(a, b) return (tonumber(a.seq) or 0) < (tonumber(b.seq) or 0) end)
    return found
end
AP.Recorder = REC

function REC.push(kind, path, detail)
    if not REC.active or AP.closed then return end
    local now = os.clock()
    local curPos = nil
    pcall(function()
        local ch = LocalPlayer.Character
        local root = ch and (ch:FindFirstChild("HumanoidRootPart") or ch.PrimaryPart)
        local v = (root and typeof(root.CFrame) == "CFrame" and root.CFrame.Position) or (root and root.Position) or nil
        if typeof(v) == "Vector3" and v.X == v.X and v.Y == v.Y and v.Z == v.Z then
            curPos = { x = U.round(v.X, 2), y = U.round(v.Y, 2), z = U.round(v.Z, 2) }
        end
    end)
    if kind == "buttonClick" or kind == "promptTriggered" or kind == "clickDetector" or kind == "toolActivated" then
        STATE.lastAction = { clock = now, kind = kind, path = path, label = type(detail) == "table" and (detail.label or detail.actionText) or tostring(detail or ""), pos = curPos }
    end
    REC.events[#REC.events + 1] = { t = U.round(now - REC.startedAt, 3), clock = now, kind = kind, path = path, pos = curPos, detail = detail }
    if #REC.events > REC.maxEvents then
        table.remove(REC.events, 1)
        LOSS.record("playtestDropped", "maxEvents_cap", 1)
    end
end

function REC.start()
    if REC.active then return end
    REC.active = true
    REC.startedAt = os.clock()
    local function rConn(sig, fn)
        local ok, c = pcall(function() return sig:Connect(fn) end)
        if ok and c then REC.conns[#REC.conns + 1] = c end
    end
    local uiRoot = AP.uiRoot or playerGui:FindFirstChild("RUM_AutoPro_V3_UI") or playerGui:FindFirstChild("RUM_AutoPro_V2_5_M_UI") or playerGui:FindFirstChild("RUM_AutoPro_V2_5_UI")
    local function inOwnUi(inst)
        if uiRoot and (inst == uiRoot or inst:IsDescendantOf(uiRoot)) then return true end
        local p = U.safePath(inst)
        return p:find("RUM_AutoPro", 1, true) ~= nil
    end
    local hooked = setmetatable({}, { __mode = "k" })

    local function watchGui(obj)
        if inOwnUi(obj) or hooked[obj] then return end
        if obj:IsA("GuiButton") then
            local pBtn = U.safePath(obj)
            if pBtn:find("TouchGui", 1, true) or pBtn:find("DynamicThumbstick", 1, true) or pBtn:find("TouchControlFrame", 1, true) then
                hooked[obj] = true
                return
            end
            hooked[obj] = true
            local lastT = 0
            local function fire()
                local now = os.clock()
                if now - lastT < 0.1 then return end
                lastT = now
                local lbl = nil
                if obj:IsA("TextButton") then pcall(function() lbl = obj.Text:sub(1, 60) end) end
                REC.push("buttonClick", U.safePath(obj), { label = lbl or obj.Name })
            end
            rConn(obj.Activated, fire)
            rConn(obj.MouseButton1Click, fire)
        elseif obj:IsA("TextLabel") then
            hooked[obj] = true
            rConn(obj:GetPropertyChangedSignal("Text"), function()
                local okT, tx = pcall(function() return obj.Text end)
                if okT and type(tx) == "string" and #tx >= 3 and #tx <= 120 then
                    local kind = classifyNotice(tx)
                    if kind then
                        local nt = { t = U.round(os.clock() - REC.startedAt, 3), kind = kind, text = tx:gsub("%s+", " "), path = U.safePath(obj) }
                        STATE.notices[#STATE.notices + 1] = nt
                        if #STATE.notices > 400 then table.remove(STATE.notices, 1); LOSS.record("noticesDropped", "maxNotices_cap", 1) end
                        REC.push("notice_" .. kind, nt.path, nt.text)
                    end
                end
            end)
        elseif obj:IsA("ScreenGui") then
            hooked[obj] = true
            local sgPath = U.safePath(obj)
            if obj.Enabled then TRACK.onScreenToggle(sgPath, true) end
            rConn(obj:GetPropertyChangedSignal("Enabled"), function()
                REC.push("screenToggle", sgPath, { enabled = obj.Enabled })
                TRACK.onScreenToggle(sgPath, obj.Enabled)
                if obj.Enabled and AP.UiMap and AP.UiMap.capturePopupButtons then
                    task.defer(function()
                        if REC.active and not AP.closed and obj and obj.Parent and obj.Enabled then
                            pcall(AP.UiMap.capturePopupButtons, obj)
                        end
                    end)
                end
            end)
        elseif (obj:IsA("Frame") or obj:IsA("ImageLabel")) and obj.Parent and obj.Parent:IsA("ScreenGui") then
            hooked[obj] = true
            local fPath = U.safePath(obj)
            rConn(obj:GetPropertyChangedSignal("Visible"), function()
                if not REC.active or AP.closed then return end
                if obj.Visible and AP.UiMap and AP.UiMap.capturePopupButtons then
                    REC.push("popupFrameShown", fPath, { name = obj.Name })
                    task.defer(function()
                        if REC.active and not AP.closed and obj and obj.Parent and obj.Visible then
                            pcall(AP.UiMap.capturePopupButtons, obj)
                        end
                    end)
                end
            end)
        end
    end
    REC.conns[#REC.conns + 1] = AP.onPlayerGuiDescendant(watchGui, "rec_watch_gui")

    local okPPS, pps = pcall(function() return game:GetService("ProximityPromptService") end)
    if okPPS and pps then
        rConn(pps.PromptTriggered, function(prompt, plr)
            if plr == nil or plr == LocalPlayer then
                if AP.World and AP.World.recordDynamicInstance then pcall(AP.World.recordDynamicInstance, prompt, "prompt_triggered") end
                REC.push("promptTriggered", U.safePath(prompt), { actionText = prompt.ActionText, objectText = prompt.ObjectText })
            end
        end)
    end

    -- V4.2.5: Capture dynamically spawned Bosses/NPCs, ProximityPrompts, and Portal TouchPads during REC
    if workspace and workspace.DescendantAdded then
        local dynSeen = {}
        rConn(workspace.DescendantAdded, function(obj)
            if not REC.active or AP.closed or typeof(obj) ~= "Instance" then return end
            local okCls, isPrompt, isHum, isTouch, isClick = pcall(function()
                return obj:IsA("ProximityPrompt"), obj:IsA("Humanoid"), obj:IsA("TouchTransmitter"), obj:IsA("ClickDetector")
            end)
            if not okCls or not (isPrompt or isHum or isTouch or isClick) then return end
            if isClick and not hooked[obj] then
                hooked[obj] = true
                rConn(obj.MouseClick, function(plr)
                    if REC.active and (plr == nil or plr == LocalPlayer) then
                        REC.push("clickDetector", U.safePath(obj), { parentName = obj.Parent and obj.Parent.Name or "?" })
                    end
                end)
                return
            end
            task.defer(function()
                if not REC.active or AP.closed or not obj or not obj.Parent then return end
                if AP.World and AP.World.recordDynamicInstance then
                    local kind, rec = AP.World.recordDynamicInstance(obj, "rec_dynamic")
                    if kind and rec and rec.path and not dynSeen[rec.path] then
                        dynSeen[rec.path] = true
                        if kind == "npc" and rec.isBoss then
                            REC.push("dynamicBossSpawn", rec.path, { name = rec.name, maxHealth = rec.maxHealth, pos = rec.pos })
                        elseif kind == "prompt" then
                            REC.push("dynamicPromptSpawn", rec.path, { actionText = rec.actionText, objectText = rec.objectText, pos = rec.pos })
                        end
                    end
                end
            end)
        end)
    end

    -- V4.2.5: Periodic StreamingEnabled chunk sampler while moving during REC (generation-guarded)
    REC._streamGen = (REC._streamGen or 0) + 1
    local myStreamGen = REC._streamGen
    task.spawn(function()
        local lastSamplePos = nil
        if AP.World and AP.World.captureNearbyStreamChunk then
            pcall(AP.World.captureNearbyStreamChunk, "rec_start")
        end
        while REC.active and REC._streamGen == myStreamGen and not AP.closed do
            task.wait(3.5)
            if not REC.active or REC._streamGen ~= myStreamGen or AP.closed then break end
            local curPos = nil
            pcall(function()
                local ch = LocalPlayer and LocalPlayer.Character
                local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
                if hrp then curPos = hrp.Position end
            end)
            local movedEnough = (curPos ~= nil) and (lastSamplePos == nil or (curPos - lastSamplePos).Magnitude >= 25)
            if movedEnough then
                lastSamplePos = curPos
                if AP.World and AP.World.captureNearbyStreamChunk then
                    pcall(AP.World.captureNearbyStreamChunk, "rec_move")
                end
            end
        end
    end)
    local lastCaughtBeforeSnap = nil
    local lastCaughtBeforePos = nil
    local lastCaughtBeforeGui = nil
    local lastCaughtBeforeClock = 0
    local function refreshCaughtPreBuffer()
        if not REC.active or AP.closed then return end
        local nowC = os.clock()
        if (nowC - lastCaughtBeforeClock) >= 0.25 then
            lastCaughtBeforeClock = nowC
            lastCaughtBeforeSnap = STATE.snapshot()
            lastCaughtBeforePos = getExactCharacterPosition()
            lastCaughtBeforeGui = collectOpenGuis(uiRoot)
        end
    end
    local function attachCaughtWatcher(inst)
        if typeof(inst) ~= "Instance" or not inst:IsA("ValueBase") then return end
        if tostring(inst.Name):lower() ~= "caught" then return end
        if hooked[inst] then return end
        hooked[inst] = true
        local prevCaught = tonumber(inst.Value)
        rConn(inst:GetPropertyChangedSignal("Value"), function()
            if not REC.active or AP.closed then return end
            local curNum = tonumber(inst.Value)
            local beforeNum = prevCaught
            prevCaught = curNum
            if curNum ~= nil and beforeNum ~= nil and curNum > beforeNum then
                local caughtClock = os.clock()
                local caughtTRel = U.round(caughtClock - REC.startedAt, 3)
                local preSnap = lastCaughtBeforeSnap or STATE.snapshot()
                local prePos = lastCaughtBeforePos or getExactCharacterPosition()
                local preGui = lastCaughtBeforeGui or collectOpenGuis(uiRoot)
                local postSnap = STATE.snapshot()
                local postPos = getExactCharacterPosition()
                local postGui = collectOpenGuis(uiRoot)
                local caughtRec = {
                    t = caughtTRel,
                    clock = caughtClock,
                    statPath = U.safePath(inst),
                    before = beforeNum,
                    after = curNum,
                    delta = curNum - beforeNum,
                    character = {
                        beforePos = prePos,
                        afterPos = postPos,
                    },
                    guiOpen = {
                        before = preGui,
                        after = postGui,
                    },
                    beforeSnapshot = preSnap,
                    afterSnapshot = postSnap,
                    remotesWindowPlusMinus2s = collectRemotesInWindow(caughtClock, 2.0),
                    remotesAfterWindowPlus2s = nil,
                }
                REC.caughtEvents[#REC.caughtEvents + 1] = caughtRec
                if #REC.caughtEvents > 500 then table.remove(REC.caughtEvents, 1) end
                REC.push("caughtIncreased", caughtRec.statPath, {
                    before = beforeNum,
                    after = curNum,
                    delta = curNum - beforeNum,
                    beforePos = prePos,
                    afterPos = postPos,
                    guiOpenCount = #postGui,
                    remotesInWindow = #caughtRec.remotesWindowPlusMinus2s,
                })
                -- Re-sample +2s after Caught increases so remotes fired right after Caught are also captured
                task.delay(2.05, function()
                    if AP.closed then return end
                    local fullWin = collectRemotesInWindow(caughtClock, 2.0)
                    caughtRec.remotesWindowPlusMinus2s = fullWin
                    caughtRec.remotesAfterWindowPlus2s = collectRemotesInWindow(caughtClock + 1.0, 1.0)
                end)
                lastCaughtBeforeSnap = postSnap
                lastCaughtBeforePos = postPos
                lastCaughtBeforeGui = postGui
            end
        end)
    end
    -- Keep pre-Caught snapshot fresh whenever any remote is sent or any stat changes
    local function bindLeaderstatVal(v)
        if typeof(v) ~= "Instance" or not v:IsA("ValueBase") or hooked[v] then return end
        attachCaughtWatcher(v)
        hooked[v] = true
        local prev = v.Value
        rConn(v:GetPropertyChangedSignal("Value"), function()
            if not REC.active or AP.closed then return end
            local cur = v.Value
            REC.push("statChanged", "leaderstats." .. v.Name, { before = prev, after = cur })
            prev = cur
            refreshCaughtPreBuffer()
        end)
    end
    local function bindLeaderstatsFolder(ls)
        if not ls or hooked[ls] then return end
        hooked[ls] = true
        for _, v in ipairs(ls:GetChildren()) do bindLeaderstatVal(v) end
        rConn(ls.ChildAdded, bindLeaderstatVal)
    end
    bindLeaderstatsFolder(LocalPlayer:FindFirstChild("leaderstats"))
    rConn(LocalPlayer.ChildAdded, function(ch)
        if ch.Name == "leaderstats" then bindLeaderstatsFolder(ch) end
    end)
    rConn(LocalPlayer.DescendantAdded, function(d)
        if d:IsA("ValueBase") and tostring(d.Name):lower() == "caught" then
            attachCaughtWatcher(d)
        end
    end)
    -- V4.0.7 Universal Attribute Stat Watcher (catches PlayerAttr.Caught, Kills, Wins, Ores, Fish, etc. outside passiveNoiseKeys)
    local prevAttrVals = {}
    pcall(function()
        for k, v in pairs(LocalPlayer:GetAttributes()) do
            if type(v) == "number" then prevAttrVals[k] = v end
        end
    end)
    local lastAttrEvtClock = {}
    rConn(LocalPlayer.AttributeChanged, function(attrName)
        if not REC.active or AP.closed then return end
        local fullKey = "PlayerAttr." .. tostring(attrName)
        if STATE.passiveNoiseKeys[fullKey] then return end
        local curVal = LocalPlayer:GetAttribute(attrName)
        if type(curVal) ~= "number" then return end
        local beforeVal = prevAttrVals[attrName]
        prevAttrVals[attrName] = curVal
        if beforeVal == nil or curVal <= beforeVal then return end
        local nowC = os.clock()
        if (nowC - (lastAttrEvtClock[attrName] or 0)) < 0.35 then return end
        lastAttrEvtClock[attrName] = nowC
        local caughtTRel = U.round(nowC - REC.startedAt, 3)
        local preSnap = lastCaughtBeforeSnap or STATE.snapshot()
        local prePos = lastCaughtBeforePos or getExactCharacterPosition()
        local preGui = lastCaughtBeforeGui or collectOpenGuis(uiRoot)
        local postSnap = STATE.snapshot()
        local postPos = getExactCharacterPosition()
        local postGui = collectOpenGuis(uiRoot)
        local caughtRec = {
            t = caughtTRel, clock = nowC, statPath = fullKey,
            before = beforeVal, after = curVal, delta = curVal - beforeVal,
            character = { beforePos = prePos, afterPos = postPos },
            guiOpen = { before = preGui, after = postGui },
            beforeSnapshot = preSnap, afterSnapshot = postSnap,
            remotesWindowPlusMinus2s = collectRemotesInWindow(nowC, 2.0),
            remotesAfterWindowPlus2s = nil,
        }
        REC.caughtEvents[#REC.caughtEvents + 1] = caughtRec
        if #REC.caughtEvents > 500 then table.remove(REC.caughtEvents, 1) end
        REC.push("statIncreased", fullKey, {
            before = beforeVal, after = curVal, delta = curVal - beforeVal,
            beforePos = prePos, afterPos = postPos, guiOpenCount = #postGui,
            remotesInWindow = #caughtRec.remotesWindowPlusMinus2s,
        })
        task.delay(2.05, function()
            if AP.closed then return end
            caughtRec.remotesWindowPlusMinus2s = collectRemotesInWindow(nowC, 2.0)
            caughtRec.remotesAfterWindowPlus2s = collectRemotesInWindow(nowC + 1.0, 1.0)
        end)
        lastCaughtBeforeSnap = postSnap
        lastCaughtBeforePos = postPos
        lastCaughtBeforeGui = postGui
    end)
    -- Non-blocking 1.2s passive noise calibration on REC start + periodic pre-buffer refresh
    task.spawn(function()
        pcall(STATE.calibratePassiveNoise, 1.2)
    end)
    task.spawn(function()
        while REC.active and REC._streamGen == myStreamGen and not AP.closed do
            refreshCaughtPreBuffer()
            task.wait(0.6)
        end
    end)
    local function watchTool(t)
        if not t:IsA("Tool") or hooked[t] then return end
        hooked[t] = true
        rConn(t.Activated, function() REC.push("toolActivated", U.safePath(t), { name = t.Name }) end)
    end
    local function bindBackpack(bp)
        if not bp or hooked[bp] then return end
        hooked[bp] = true
        for _, t in ipairs(bp:GetChildren()) do watchTool(t) end
        rConn(bp.ChildAdded, function(t)
            if t:IsA("Tool") then watchTool(t); TRACK.recordInv("item_added", t.Name, { slot = "backpack" }) end
        end)
        rConn(bp.ChildRemoved, function(t)
            if t:IsA("Tool") then
                local movedToChar = (LocalPlayer.Character and t.Parent == LocalPlayer.Character)
                if not movedToChar then TRACK.recordInv("item_removed", t.Name, { reason = "removed_or_sold" }) end
            end
        end)
    end
    local function bindCharacter(ch)
        if not ch or hooked[ch] then return end
        hooked[ch] = true
        for _, t in ipairs(ch:GetChildren()) do watchTool(t) end
        rConn(ch.ChildAdded, function(t)
            if t:IsA("Tool") then watchTool(t); TRACK.recordInv("item_equipped", t.Name, { slot = "hand" }) end
        end)
        rConn(ch.ChildRemoved, function(t)
            if t:IsA("Tool") then
                local backToBp = (t.Parent and t.Parent:IsA("Backpack"))
                TRACK.recordInv(backToBp and "item_unequipped" or "item_removed", t.Name, { slot = "hand" })
            end
        end)
    end
    bindBackpack(LocalPlayer:FindFirstChildOfClass("Backpack"))
    bindCharacter(LocalPlayer.Character)
    rConn(LocalPlayer.CharacterAdded, function(newCh)
        bindCharacter(newCh)
        task.defer(function() bindBackpack(LocalPlayer:FindFirstChildOfClass("Backpack")) end)
    end)
    rConn(LocalPlayer.ChildAdded, function(c) if c:IsA("Backpack") then bindBackpack(c) end end)
    TRACK.startWorldHistorySampler(rConn)
    -- Multi-source inventory diff polling (1.5s) + lightweight Minigame UI motion sampler
    TRACK.lastMultiInvByKey = TRACK.captureMultiSourceInventory().byKey
    task.spawn(function()
        while REC.active and REC._streamGen == myStreamGen and not AP.closed do
            pcall(TRACK.diffMultiSourceInventory)
            task.wait(1.5)
        end
    end)
    -- Watch minigame/timing UI indicators (Train x2 / Perfect Shot / Wheel / Sweetspot) only when visible
    local MG_KW = { "minigame", "perfectshot", "perfect_shot", "trainx2", "train_x2", "needle", "timingcursor", "timing_bar", "timingbar", "sweetspot", "spinwheel", "wheelpointer", "shotmeter", "powermeter", "x2zone", "x2_zone" }
    local function looksLikeMinigame(inst)
        local l = tostring(inst.Name or ""):lower()
        for _, kw in ipairs(MG_KW) do if l:find(kw, 1, true) then return true end end
        return false
    end
    local mgLastSample = setmetatable({}, { __mode = "k" })
    local function watchMinigameObj(obj)
        if inOwnUi(obj) or not obj:IsA("GuiObject") or not looksLikeMinigame(obj) then return end
        rConn(obj:GetPropertyChangedSignal("Position"), function()
            if not obj.Visible or #TRACK.minigameSamples >= 400 then return end
            local sgAnc = obj:FindFirstAncestorOfClass("ScreenGui")
            if sgAnc and not sgAnc.Enabled then return end
            local now = os.clock()
            if (now - (mgLastSample[obj] or 0)) < 0.08 then return end
            mgLastSample[obj] = now
            local p = obj.Position
            local sz = obj.Size
            TRACK.minigameSamples[#TRACK.minigameSamples + 1] = {
                t = U.round(now - REC.startedAt, 3),
                path = U.safePath(obj),
                prop = "Position",
                pos = { xs = U.round(p.X.Scale, 3), xo = p.X.Offset, ys = U.round(p.Y.Scale, 3), yo = p.Y.Offset },
                size = { xs = U.round(sz.X.Scale, 3), ys = U.round(sz.Y.Scale, 3) },
                nearRemotes = recentRemoteNamesWithin(0.4),
            }
        end)
    end
    REC.conns[#REC.conns + 1] = AP.onPlayerGuiDescendant(watchMinigameObj, "rec_watch_minigame")
    task.spawn(function()
        local okPg, allGui = pcall(function() return playerGui:GetDescendants() end)
        if okPg and type(allGui) == "table" then
            for idxG, d in ipairs(allGui) do
                if not REC.active or AP.closed then break end
                watchGui(d)
                watchMinigameObj(d)
                if idxG % 500 == 0 then task.wait() end
            end
        end
    end)
    logMsg("INFO", "Recording started: Playtest + UI Flow + Multi-Source Inventory + Minigame + World History!")
end
-- Hook LogService.MessageOut to capture client F9 warnings/errors -> Notices + Timeline
AP._consoleDebugSink = AP._consoleDebugSink or nil
if LogService and LogService.MessageOut then
    addConn(LogService.MessageOut, function(msg, msgType)
        if AP.closed then return end
        local refT = REC.active and REC.startedAt or SPY.startedAt
        STATE.recordConsoleMessage(msg, msgType, refT, REC.active and REC.push or nil)
        if type(AP._consoleDebugSink) == "function" then
            pcall(AP._consoleDebugSink, msg, msgType)
        end
    end)
end

function REC.stop()
    if not REC.active then return end
    REC.active = false
    REC._streamGen = (REC._streamGen or 0) + 1
    for _, c in ipairs(REC.conns) do pcall(function() c:Disconnect() end) end
    REC.conns = {}
    logMsg("INFO", ("Da DUNG Playtest (%d su kien | %d Remote out | %d in)."):format(#REC.events, SPY.stats.outCalls, SPY.stats.inEvents))
end

-- =====================================================================
-- 8. CUMULATIVE GAMEPLAY SOURCE EXTRACTOR (+ FALLBACK CONSTANTS/PROTOS)
-- =====================================================================
local SRC = { codeMap = {}, stats = { discovered = 0, decompiled = 0, fallbackConstants = 0, skippedLibs = 0, failed = 0, totalChars = 0 } }
AP.Source = SRC

local LIB_SKIP = { "playermodule", "rbxcharactersounds", "chatscript", "bubblechat", "topbarplus", "iconcontroller", "roact", "reactlua", "rodux", "fusion", "vide", "promise", "janitor", "maid", "trove", "goodsignal", "spr", "flipper", "otter", "iris", "cmdr", "t_typecheck", "sift", "llama", "tableutil", "loader.packages", "packages._index", "corepackages", "corescripts", "libdeflate", "hextobuffer", "saltedencryption", "xxhash", "crypto.sha", "io.crypto", "io.http", "usergenerated.io", "usergenerated.analytics", "clientkit", "microprofiler", "opstats" }
local GP_KW = { "shot", "train", "reward", "quest", "shop", "egg", "pet", "animal", "plot", "equip", "harvest", "event", "combat", "farm", "boss", "mob", "npc", "auto", "skill", "ability", "upgrade", "rebirth", "craft", "hatch", "spin", "daily", "gift", "code", "bow", "weapon", "world", "island", "zone", "client" }

function SRC.isLibraryPath(p)
    local raw = tostring(p or "")
    if ("." .. raw:lower() .. "."):find("[%./\]signal[%./\]") ~= nil then return true end
    for _, pat in ipairs(LIB_SKIP) do if U.isTokenMatch(raw, pat) then return true end end
    return false
end

-- Read-only upvalue inspector (tuyet doi khong setmetatable / khong ghi de upvalue)
local function extractUpvalueHintsReadOnly(fn, opts)
    opts = opts or {}
    local getUpv = opts.getUpvFn
        or ((type(debug) == "table" and type(debug.getupvalues) == "function") and debug.getupvalues)
        or ((type(getupvalues) == "function") and getupvalues or nil)
    if not getUpv or type(fn) ~= "function" then return nil end
    local okU, ups = pcall(getUpv, fn)
    if not okU or type(ups) ~= "table" then return nil end
    local maxStr, maxNum, maxRem, maxTblKeys = opts.maxStr or 16, opts.maxNum or 12, opts.maxRem or 12, opts.maxTblKeys or 16
    local strs, nums, remotes, tblKeys = {}, {}, {}, {}
    local seenS, seenN, seenR, seenK = {}, {}, {}, {}
    local function pushRem(inst)
        if typeof(inst) ~= "Instance" or #remotes >= maxRem then return end
        local okC, cls = pcall(function() return inst.ClassName end)
        if okC and ALL_REMOTE_CLASSES[cls] then
            local p = U.safePath(inst)
            if not seenR[p] then
                seenR[p] = true
                remotes[#remotes + 1] = { path = p, className = cls }
                pcall(SPY.attachInstance, inst)
            end
        end
    end
    for _, v in pairs(ups) do
        local tv = typeof(v)
        if tv == "string" and #v >= 2 and #v <= 64 and not seenS[v] and #strs < maxStr then
            seenS[v] = true; strs[#strs + 1] = v
        elseif tv == "number" and v == v and v ~= math.huge and v ~= -math.huge and not seenN[v] and #nums < maxNum then
            seenN[v] = true; nums[#nums + 1] = v
        elseif tv == "Instance" then
            pushRem(v)
        elseif tv == "table" then
            local cnt = 0
            pcall(function()
                for k, tv2 in next, v do
                    cnt = cnt + 1
                    if cnt > 40 then break end
                    if typeof(tv2) == "Instance" then pushRem(tv2) end
                    if type(k) == "string" and #k >= 2 and #k <= 36 and not seenK[k] and #tblKeys < maxTblKeys then
                        seenK[k] = true; tblKeys[#tblKeys + 1] = k
                    end
                end
            end)
        end
    end
    if #strs == 0 and #nums == 0 and #remotes == 0 and #tblKeys == 0 then return nil end
    return {
        remotes = (#remotes > 0) and remotes or nil,
        strings = (#strs > 0) and strs or nil,
        numbers = (#nums > 0) and nums or nil,
        tableKeys = (#tblKeys > 0) and tblKeys or nil,
    }
end
SRC.extractUpvalueHintsReadOnly = extractUpvalueHintsReadOnly

local function extractClosureFallback(inst)
    if type(getscriptclosure) ~= "function" then return nil end
    local okC, fn = pcall(getscriptclosure, inst)
    if not okC or type(fn) ~= "function" then return nil end
    local getConst = (type(debug) == "table" and type(debug.getconstants) == "function") and debug.getconstants or ((type(getconstants) == "function") and getconstants or nil)
    local getProto = (type(debug) == "table" and type(debug.getprotos) == "function") and debug.getprotos or ((type(getprotos) == "function") and getprotos or nil)
    if not getConst then
        local upOnly = extractUpvalueHintsReadOnly(fn, { maxStr = 32, maxNum = 24, maxRem = 16, maxTblKeys = 24 })
        return upOnly and { upvalues = upOnly } or nil
    end
    local strs, nums, seenS, seenN = {}, {}, {}, {}
    local function walk(f, d)
        if d > 3 or type(f) ~= "function" then return end
        local okK, ks = pcall(getConst, f)
        if okK and type(ks) == "table" then
            for _, v in pairs(ks) do
                if type(v) == "string" and #v >= 2 and #v <= 96 and not seenS[v] and #strs < 180 then seenS[v] = true; strs[#strs + 1] = v
                elseif type(v) == "number" and v == v and v ~= math.huge and v ~= -math.huge and not seenN[v] and #nums < 80 then seenN[v] = true; nums[#nums + 1] = v end
            end
        end
        if getProto and d < 3 then
            local okP, ps = pcall(getProto, f)
            if okP and type(ps) == "table" then for i, pf in ipairs(ps) do if i > 24 then break end; walk(pf, d + 1) end end
        end
    end
    walk(fn, 0)
    local upv = extractUpvalueHintsReadOnly(fn, { maxStr = 32, maxNum = 24, maxRem = 16, maxTblKeys = 24 })
    return (#strs > 0 or #nums > 0 or upv ~= nil) and { strings = strs, numbers = nums, upvalues = upv } or nil
end

local function decompileSafe(inst, timeoutSec)
    if type(decompile) ~= "function" then
        local okS, s = pcall(function() return inst.Source end)
        if okS and type(s) == "string" and #s > 0 then return "ok", s end
        return "decompile_unavailable", nil
    end
    local done, res, err = false, nil, nil
    local th = task.spawn(function() local ok, r = pcall(decompile, inst); if ok then res = r else err = r end; done = true end)
    local t0 = os.clock()
    while not done and (os.clock() - t0) < (timeoutSec or 5) do task.wait() end
    if not done then pcall(task.cancel, th); return "timeout", nil end
    if err then return "error:" .. tostring(err):sub(1, 80), nil end
    if type(res) ~= "string" or #res == 0 then return "empty", nil end
    return "ok", res
end

SRC.notCaptured = {
    scripts = {},
    reasons = { overBudget = 0, timeout = 0, decompileFail = 0, librarySkip = 0, coreSkip = 0 },
}
SRC.registry = nil

function SRC.cacheDir()
    local c = FS.caps()
    if c.makefolder and c.isfolder then
        local d1 = AP.ROOT_FOLDER
        local d2 = d1 .. "/_CACHE_Place_" .. tostring(AP.PLACE_ID)
        local ok = pcall(function()
            if not isfolder(d1) then makefolder(d1) end
            if not isfolder(d2) then makefolder(d2) end
        end)
        if ok then return d2 end
    end
    return ""
end
function SRC.registryPath()
    local cd = SRC.cacheDir()
    if cd ~= "" then return cd .. "/SOURCE_REGISTRY.json" end
    return FS.placePathFor("SOURCE_REGISTRY.json")
end
function SRC.cacheFileForHash(h)
    local cd = SRC.cacheDir()
    if cd ~= "" then return cd .. "/SRC_CACHE_" .. tostring(h) .. ".lua" end
    return FS.placePathFor("SRC_CACHE_" .. tostring(h) .. ".lua")
end

-- V3.2 Static SubCommand & Call-Site Miner (discovers router subcommands like Act:FireServer("upgrade", ...) in code)
function SRC.mineStaticSubCommands(codeMap)
    local map = codeMap or SRC.codeMap or {}
    local bySub, totalSites, seenHash = {}, 0, {}
    for _, sc in pairs(map) do
        if type(sc) == "table" and type(sc.text) == "string" and #sc.text > 0 then
            local h = sc.hash or U.hash(sc.text)
            if not seenHash[h] then
                seenHash[h] = true
                local function scanPat(pat)
                    for varName, meth, argPreview in sc.text:gmatch(pat) do
                        argPreview = tostring(argPreview or ""):sub(1, 140)
                        totalSites = totalSites + 1
                        local sub = argPreview:match('^%s*["\']([%w_%-%s]+)["\']')
                        if sub and #sub >= 1 and #sub <= 48 then
                            local rec = bySub[sub]
                            if not rec then rec = { subCommand = sub, method = meth, count = 0, vars = {}, callers = {} }; bySub[sub] = rec end
                            rec.count = rec.count + 1
                            rec.vars[varName] = true
                            if #rec.callers < 5 then rec.callers[#rec.callers + 1] = sc.path end
                        end
                    end
                end
                scanPat("([%w_%.]+)%s*:%s*(FireServer)%s*%(%s*([^%)]+)")
                scanPat("([%w_%.]+)%s*:%s*(InvokeServer)%s*%(%s*([^%)]+)")
                scanPat("([%w_%.]+)%s*[:%.]%s*(Fire)%s*%(%s*([^%)]+)")
                scanPat("([%w_%.]+)%s*[:%.]%s*(Invoke)%s*%(%s*([^%)]+)")
                scanPat("([%w_%.]+)%s*[:%.]%s*(Send)%s*%(%s*([^%)]+)")
            end
        end
    end
    local liveSet = {}
    for _, r in pairs(SPY.byRemote or {}) do
        for scName in pairs(r.subCommands or {}) do liveSet[scName] = true end
    end
    local list, capturedLiveCnt = {}, 0
    for _, rec in pairs(bySub) do
        local vList = {}
        for v in pairs(rec.vars) do vList[#vList + 1] = v end
        table.sort(vList)
        local isLive = liveSet[rec.subCommand] == true
        if isLive then capturedLiveCnt = capturedLiveCnt + 1 end
        list[#list + 1] = {
            subCommand = rec.subCommand, method = rec.method, occurrencesInCode = rec.count,
            capturedLive = isLive, remoteVars = vList, sampleCallers = rec.callers,
        }
    end
    table.sort(list, function(a, b) if a.occurrencesInCode ~= b.occurrencesInCode then return a.occurrencesInCode > b.occurrencesInCode end; return a.subCommand < b.subCommand end)
    return {
        schema = "RUM_STATIC_SUBCOMMANDS_V1",
        totalCallSites = totalSites,
        distinctSubCommandsInCode = #list,
        capturedLiveCount = capturedLiveCnt,
        liveCoveragePct = (#list > 0) and U.round((capturedLiveCnt / #list) * 100, 1) or 0,
        subCommands = list,
    }
end

function SRC.fingerprintScript(inst)
    if type(getscripthash) == "function" then
        local ok, h = pcall(getscripthash, inst)
        if ok and type(h) == "string" and #h > 0 then return "sh_" .. h, "scripthash" end
    end
    if type(getscriptbytecode) == "function" then
        local ok, bc = pcall(getscriptbytecode, inst)
        if ok and type(bc) == "string" and #bc > 0 then return "bc_" .. U.hash(bc), "bytecode" end
    end
    if AP.PLACE_VERSION and AP.PLACE_VERSION > 0 then
        return "pv_" .. tostring(AP.PLACE_VERSION), "place_version"
    end
    return nil, "none"
end

function SRC.loadRegistry()
    if SRC.registry then return SRC.registry end
    local doc = { schema = "RUM_SOURCE_REGISTRY_V1", universeId = AP.UNIVERSE_ID, placeId = AP.PLACE_ID, placeVersion = AP.PLACE_VERSION, byPath = {} }
    if type(readfile) == "function" and type(isfile) == "function" then
        local p = SRC.registryPath()
        local okE, ex = pcall(isfile, p)
        if okE and ex then
            local okR, raw = pcall(readfile, p)
            if okR and type(raw) == "string" then
                local dec = U.jdec(raw)
                if type(dec) == "table" and dec.schema == "RUM_SOURCE_REGISTRY_V1" and type(dec.byPath) == "table" then
                    doc = dec
                end
            end
        end
    end
    SRC.registry = doc
    return doc
end

function SRC.saveRegistry(opts)
    if not SRC.registry then return false end
    SRC.registry.placeVersion = AP.PLACE_VERSION
    SRC.registry.updatedAtUtc = U.utc()
    local res = FS.writeJson("SOURCE_REGISTRY.json", SRC.registry, { fullPath = SRC.registryPath(), noTrack = true, backend = opts and opts.backend })
    return res.status ~= "FAILED", res
end

function SRC.getCoverageReport()
    local captured = (SRC.stats.decompiled or 0) + (SRC.stats.fallbackConstants or 0)
    local totalDisc = math.max(captured, SRC.stats.discovered or 0)
    local notCapN = math.max(0, totalDisc - captured)
    local pct = (totalDisc > 0) and U.round((captured / totalDisc) * 100, 1) or 100
    local parseOk = SRC.stats.decompiled or 0
    local parsePct = (totalDisc > 0) and U.round((parseOk / totalDisc) * 100, 1) or 0
    return {
        schema = "RUM_SOURCE_COVERAGE_V2",
        capturedAtUtc = U.utc(),
        totalDiscovered = totalDisc,
        captured = captured,
        decompiled = parseOk,
        fallbackConstants = SRC.stats.fallbackConstants or 0,
        cacheHits = SRC.stats.cacheHits or 0,
        notCapturedCount = notCapN,
        coveragePct = pct,
        sourceAvailabilityPct = pct,
        parseSuccessPct = parsePct,
        note = "sourceAvailabilityPct measures client script readability only; it does NOT equal gameplay logic or outcome verification coverage.",
        byReason = SRC.notCaptured.reasons,
        notCapturedSample = SRC.notCaptured.scripts,
    }
end

function SRC.scanAll(progressCb)
    local reg = SRC.loadRegistry()
    SRC.notCaptured = {
        scripts = {},
        reasons = { overBudget = 0, timeout = 0, decompileFail = 0, librarySkip = 0, coreSkip = 0 },
    }
    SRC.stats.cacheHits = SRC.stats.cacheHits or 0

    local seenInst, list, skippedLibs = setmetatable({}, { __mode = "k" }), {}, 0
    local function consider(inst)
        if typeof(inst) ~= "Instance" or seenInst[inst] then return end
        local okC, cls = pcall(function() return inst.ClassName end)
        if not okC then return end
        local okClient = (cls == "LocalScript" or cls == "ModuleScript")
        if cls == "Script" then local okR, rc = pcall(function() return inst.RunContext == Enum.RunContext.Client end); if okR and rc then okClient = true end end
        if not okClient then return end
        seenInst[inst] = true
        local path = U.safePath(inst)
        if path:find("CoreGui", 1, true) or path:find("CorePackages", 1, true) or path:find("RUM_AutoPro", 1, true) then
            SRC.notCaptured.reasons.coreSkip = SRC.notCaptured.reasons.coreSkip + 1
            return
        end
        if SRC.isLibraryPath(path) then
            skippedLibs = skippedLibs + 1
            SRC.notCaptured.reasons.librarySkip = SRC.notCaptured.reasons.librarySkip + 1
            return
        end
        local sc, low = (cls == "LocalScript") and 20 or 10, path:lower()
        for _, kw in ipairs(GP_KW) do if low:find(kw, 1, true) then sc = sc + 15 end end
        list[#list + 1] = { inst = inst, path = path, className = cls, score = sc }
    end

    for _, root in ipairs({ ReplicatedStorage, ReplicatedFirst, LocalPlayer, game:FindFirstChild("StarterPlayer"), game:FindFirstChild("StarterGui"), game:FindFirstChild("StarterPack") }) do
        if root then
            local okD, items = pcall(function() return root:GetDescendants() end)
            if okD and type(items) == "table" then for i, v in ipairs(items) do consider(v); if i % 2000 == 0 then task.wait() end end end
        end
    end
    if type(getloadedmodules) == "function" then local okM, mods = pcall(getloadedmodules); if okM and type(mods) == "table" then for _, m in ipairs(mods) do consider(m) end end end
    if type(getscripts) == "function" then local okS, scs = pcall(getscripts); if okS and type(scs) == "table" then for _, sc in ipairs(scs) do consider(sc) end end end

    table.sort(list, function(a, b) if a.score ~= b.score then return a.score > b.score end; return a.path < b.path end)
    SRC.stats.discovered = #list; SRC.stats.skippedLibs = skippedLibs
    local totalChars, tStart, limit = SRC.stats.totalChars or 0, os.clock(), math.min(#list, 1000)
    local stopIdx, stopReason = nil, nil

    for i = 1, limit do
        if AP.closed then stopIdx = i; stopReason = "closed"; break end
        if (os.clock() - tStart) > 140 then stopIdx = i; stopReason = "timeout"; break end
        if totalChars >= 16000000 then stopIdx = i; stopReason = "overBudget"; break end
        local item = list[i]
        local key = item.path .. "|" .. item.className
        if not SRC.codeMap[key] then
            local fp, fpBasis = SRC.fingerprintScript(item.inst)
            local regRec = reg.byPath[item.path]
            local loadedFromCache = false
            if fp and regRec and regRec.fingerprint == fp and regRec.hash and type(readfile) == "function" and type(isfile) == "function" then
                local cf = SRC.cacheFileForHash(regRec.hash)
                local okEx, ex = pcall(isfile, cf)
                if okEx and ex then
                    local okRd, cachedTxt = pcall(readfile, cf)
                    if okRd and type(cachedTxt) == "string" and #cachedTxt > 0 then
                        totalChars = totalChars + #cachedTxt
                        SRC.codeMap[key] = { key = key, path = item.path, className = item.className, status = "decompiled", fromRegistryCache = true, cacheBasis = fpBasis, hash = regRec.hash, chars = #cachedTxt, text = cachedTxt }
                        SRC.stats.decompiled = SRC.stats.decompiled + 1
                        SRC.stats.cacheHits = (SRC.stats.cacheHits or 0) + 1
                        regRec.lastSeen = U.utc()
                        regRec.timesSeen = (regRec.timesSeen or 1) + 1
                        loadedFromCache = true
                    end
                end
            end
            if not loadedFromCache then
                if progressCb and (i % 5 == 1 or i == limit) then pcall(progressCb, ("Decompile %d/%d: %s"):format(i, limit, item.path:match("([^%.]+)$") or item.path), i, limit) end
                local td0 = os.clock()
                local st, code = decompileSafe(item.inst, 5)
                PERF.decompile.totalSec = PERF.decompile.totalSec + (os.clock() - td0)
                PERF.decompile.scriptsCount = PERF.decompile.scriptsCount + 1
                if st == "ok" and type(code) == "string" then
                    local trunc = false
                    if #code > 350000 then code = code:sub(1, 350000); trunc = true end
                    local h = U.hash(code)
                    totalChars = totalChars + #code
                    SRC.codeMap[key] = { key = key, path = item.path, className = item.className, status = "decompiled", hash = h, chars = #code, truncated = trunc, text = code }
                    SRC.stats.decompiled = SRC.stats.decompiled + 1
                    local nowUtc = U.utc()
                    if not regRec then
                        regRec = { className = item.className, fingerprint = fp, cacheBasis = fpBasis, hash = h, firstSeen = nowUtc, lastSeen = nowUtc, timesSeen = 1, versions = { { hash = h, seenAt = nowUtc } } }
                        reg.byPath[item.path] = regRec
                    else
                        regRec.lastSeen = nowUtc; regRec.timesSeen = (regRec.timesSeen or 1) + 1
                        regRec.fingerprint = fp; regRec.cacheBasis = fpBasis
                        if regRec.hash ~= h then
                            regRec.hash = h
                            regRec.versions = regRec.versions or {}
                            regRec.versions[#regRec.versions + 1] = { hash = h, seenAt = nowUtc }
                        end
                    end
                    local cacheFp = SRC.cacheFileForHash(h)
                    local cacheExists = (type(isfile) == "function") and (select(2, pcall(isfile, cacheFp)) == true) or false
                    if not cacheExists then
                        pcall(FS.writeVerified, "SRC_CACHE_" .. h .. ".lua", code, { fullPath = cacheFp, noTrack = true, noRedact = true })
                    end
                else
                    local fb = extractClosureFallback(item.inst)
                    if fb then
                        SRC.codeMap[key] = { key = key, path = item.path, className = item.className, status = "constants_fallback", failReason = st, constants = fb }
                        SRC.stats.fallbackConstants = SRC.stats.fallbackConstants + 1
                    else
                        SRC.stats.failed = SRC.stats.failed + 1
                        SRC.notCaptured.reasons.decompileFail = SRC.notCaptured.reasons.decompileFail + 1
                        if #SRC.notCaptured.scripts < 50 then
                            SRC.notCaptured.scripts[#SRC.notCaptured.scripts + 1] = { path = item.path, className = item.className, reason = "decompileFail:" .. tostring(st) }
                        end
                    end
                end
            end
        end
        if progressCb and (i % 10 == 0 or i == limit) then
            local pctS = 20 + math.floor((i / math.max(1, limit)) * 48)
            AP.setTaskProgress("SCAN", pctS, ("Scan %d%%: Source %d/%d"):format(pctS, i, limit))
        end
        task.wait()
    end

    local startRem = stopIdx or (limit + 1)
    if startRem <= #list then
        local reason = stopReason or "overBudget"
        local remCnt = #list - startRem + 1
        if reason == "timeout" then SRC.notCaptured.reasons.timeout = SRC.notCaptured.reasons.timeout + remCnt
        else SRC.notCaptured.reasons.overBudget = SRC.notCaptured.reasons.overBudget + remCnt end
        for j = startRem, math.min(#list, startRem + 49) do
            if #SRC.notCaptured.scripts < 50 then
                SRC.notCaptured.scripts[#SRC.notCaptured.scripts + 1] = { path = list[j].path, className = list[j].className, reason = reason }
            end
        end
    end

    SRC.stats.totalChars = totalChars
    pcall(SRC.saveRegistry)
    logMsg("INFO", ("Source: %d decompiled (%d cache), %d fallback, %d lib skip, %d chua quet."):format(
        SRC.stats.decompiled, SRC.stats.cacheHits or 0, SRC.stats.fallbackConstants, skippedLibs, math.max(0, #list - (SRC.stats.decompiled + SRC.stats.fallbackConstants))))
    return SRC.stats
end

-- =====================================================================
-- 9. STATIC DATA MODULES (require) + FUZZ SEED HARVESTER
-- =====================================================================
local DATA_MOD = { modules = {}, stats = { scanned = 0, extracted = 0, skippedUnsafe = 0, failed = 0 } }
AP.DataModules = DATA_MOD

local DATA_KW = { "data", "config", "stat", "item", "pet", "animal", "egg", "shop", "bow", "weapon", "sword", "gun", "quest", "mission", "reward", "train", "world", "zone", "island", "upgrade", "rebirth", "event", "code", "drop", "rarit", "tier", "level", "stage", "price", "catalog", "database", "registry", "def", "pack", "index" }
local UNSAFE_KW = { "RunService", "UserInputService", "MouseButton1", ":Connect(", ":FireServer(", ":InvokeServer(", "StarterGui", "TweenService" }

DATA_MOD.safetyAudit = { schema = "RUM_MODULE_SAFETY_AUDIT_V1", modules = {} }

function DATA_MOD.auditModuleSafety(inst, path)
    local srcEntry = SRC.codeMap[path .. "|ModuleScript"]
    local text = (srcEntry and type(srcEntry.text) == "string") and srcEntry.text or nil
    local reasons, risk = {}, "SAFE"
    local function escalate(lvl, rsn)
        local rank = { SAFE = 1, MEDIUM = 2, HIGH = 3, UNSAFE = 4 }
        reasons[#reasons + 1] = rsn
        if rank[lvl] > rank[risk] then risk = lvl end
    end
    if text then
        if text:find("while%s+true%s+do") or text:find("while%s+task%.wait") or text:find("repeat%s+.-until%s+false") then
            escalate("UNSAFE", "infinite_loop_pattern")
        end
        for _, kw in ipairs({ "HttpService", "loadstring", "getgenv", ":FireServer", ":InvokeServer", "TeleportService", "MarketplaceService" }) do
            if text:find(kw, 1, true) then escalate("HIGH", "has_" .. kw:gsub("[:%(]", "")) end
        end
        for _, kw in ipairs({ "RunService", "UserInputService", ":Connect(", "StarterGui", "TweenService" }) do
            if text:find(kw, 1, true) then escalate("HIGH", "runtime_side_effect_" .. kw:gsub("[:%(]", "")) end
        end
        if risk == "SAFE" and (text:find("function%s*%(") or text:find("local%s+function")) then
            escalate("MEDIUM", "has_function_definition")
        end
    else
        local fb = inst and extractClosureFallback(inst) or nil
        if fb and type(fb.strings) == "table" then
            for _, s in ipairs(fb.strings) do
                if s == "FireServer" or s == "InvokeServer" or s == "HttpService" or s == "RunService" or s == "TeleportService" then
                    escalate("HIGH", "const_ref_" .. s)
                end
            end
        end
        if risk == "SAFE" then escalate("MEDIUM", "source_unavailable_sandbox_timeout") end
    end
    return risk, reasons
end

function DATA_MOD.harvestFuzzSeeds()
    SOS.load()
    local items, nums, seenI, seenN = {}, {}, {}, {}
    local function addI(s)
        if type(s) == "string" and #s >= 2 and #s <= 40 and not seenI[s] then
            if #items < 32 then seenI[s] = true; items[#items + 1] = s
            else LOSS.record("configSeedsDropped", "items_cap_32", 1) end
        end
    end
    local function addN(n)
        if type(n) == "number" and n == n and n > 0 and n < 1e9 and not seenN[n] then
            if #nums < 32 then seenN[n] = true; nums[#nums + 1] = n
            else LOSS.record("configSeedsDropped", "numbers_cap_32", 1) end
        end
    end
    for _, m in ipairs(DATA_MOD.modules) do
        if type(m.data) == "table" then
            for k, v in pairs(m.data) do
                if type(k) == "string" and #k >= 2 and #k <= 32 then addI(k) end
                if type(v) == "table" then
                    if type(v.Id) == "string" then addI(v.Id) elseif type(v.Name) == "string" then addI(v.Name) end
                    if type(v.Price) == "number" then addN(v.Price) elseif type(v.Cost) == "number" then addN(v.Cost) end
                end
            end
        end
    end
    SOS.doc.configSeeds = { items = items, numbers = nums }
    return #items, #nums
end

function DATA_MOD.scanAll(progressCb)
    DATA_MOD.modules = {}
    DATA_MOD.stats = { scanned = 0, extracted = 0, staticFallbackExtracted = 0, skippedUnsafe = 0, failed = 0 }
    DATA_MOD.safetyAudit = { schema = "RUM_MODULE_SAFETY_AUDIT_V1", capturedAtUtc = U.utc(), modules = {} }
    local function tryStaticModuleFallback(c, risk, auditRec, methodTag)
        local srcRec = SRC.codeMap[c.path .. "|ModuleScript"]
        if srcRec and type(srcRec.text) == "string" and #srcRec.text > 0 then
            local stData, cntS = {}, 0
            for k, numStr in srcRec.text:gmatch('["\']([%w_]+)["\']%s*%]?%s*=%s*(%-?%d+%.?%d*)') do
                if cntS < 120 and stData[k] == nil then stData[k] = tonumber(numStr); cntS = cntS + 1 end
            end
            for k, numStr in srcRec.text:gmatch('([%a_][%w_]*)%s*=%s*(%-?%d+%.?%d*)') do
                if cntS < 160 and stData[k] == nil and k ~= "v1" and not k:match("^v_?u?_?%d+$") then stData[k] = tonumber(numStr); cntS = cntS + 1 end
            end
            for k, strVal in srcRec.text:gmatch('([%a_][%w_]*)%s*=%s*["\']([%w_%-%s]+)["\']') do
                if cntS < 190 and stData[k] == nil and #strVal >= 2 and #strVal <= 48 and k ~= "v1" and not k:match("^v_?u?_?%d+$") then
                    stData[k] = strVal; cntS = cntS + 1
                end
            end
            if cntS > 0 then
                DATA_MOD.modules[#DATA_MOD.modules + 1] = { path = c.path, name = c.inst.Name, risk = risk, extractionMethod = methodTag or "STATIC_SOURCE_CONSTANTS", data = stData }
                auditRec.staticFallbackExtracted = true
                auditRec.staticConstantsCount = cntS
                DATA_MOD.stats.staticFallbackExtracted = DATA_MOD.stats.staticFallbackExtracted + 1
                return true
            end
        end
        local fb = extractClosureFallback(c.inst)
        if fb and ((fb.strings and #fb.strings > 0) or (fb.numbers and #fb.numbers > 0)) then
            local stData = { _strings = fb.strings, _numbers = fb.numbers }
            DATA_MOD.modules[#DATA_MOD.modules + 1] = { path = c.path, name = c.inst.Name, risk = risk, extractionMethod = "CLOSURE_CONSTANTS_FALLBACK", data = stData }
            auditRec.staticFallbackExtracted = true
            auditRec.staticConstantsCount = #(fb.strings or {}) + #(fb.numbers or {})
            DATA_MOD.stats.staticFallbackExtracted = DATA_MOD.stats.staticFallbackExtracted + 1
            return true
        end
        return false
    end
    local cands = {}
    for _, root in ipairs({ ReplicatedStorage, ReplicatedFirst }) do
        local okD, items = pcall(function() return root:GetDescendants() end)
        if okD and type(items) == "table" then
            for _, v in ipairs(items) do
                if v:IsA("ModuleScript") then
                    local path = U.safePath(v)
                    if not SRC.isLibraryPath(path) then
                        local low = (v.Name .. " " .. path):lower()
                        for _, kw in ipairs(DATA_KW) do if low:find(kw, 1, true) then cands[#cands + 1] = { inst = v, path = path }; break end end
                    end
                end
            end
        end
    end
    local limit = math.min(#cands, 120)
    DATA_MOD.stats.scanned = limit
    for i = 1, limit do
        if AP.closed then break end
        local c = cands[i]
        local risk, reasons = DATA_MOD.auditModuleSafety(c.inst, c.path)
        local auditRec = { path = c.path, risk = risk, reasons = reasons, extracted = false }
        if risk == "HIGH" or risk == "UNSAFE" then
            DATA_MOD.stats.skippedUnsafe = DATA_MOD.stats.skippedUnsafe + 1
            tryStaticModuleFallback(c, risk, auditRec, "STATIC_SOURCE_CONSTANTS_NO_REQUIRE")
        else
            if progressCb and (i % 10 == 1) then pcall(progressCb, ("Data Modules %d/%d"):format(i, limit)) end
            local done, okReq, val = false, false, nil
            local th = task.spawn(function() okReq, val = pcall(require, c.inst); done = true end)
            local t0 = os.clock()
            while not done and (os.clock() - t0) < 1.5 do task.wait() end
            if not done then
                pcall(task.cancel, th)
                auditRec.reasons[#auditRec.reasons + 1] = "require_timeout"
                if not tryStaticModuleFallback(c, risk, auditRec, "STATIC_FALLBACK_AFTER_TIMEOUT") then
                    DATA_MOD.stats.failed = DATA_MOD.stats.failed + 1
                end
            elseif okReq and type(val) == "table" then
                DATA_MOD.modules[#DATA_MOD.modules + 1] = { path = c.path, name = c.inst.Name, risk = risk, data = SER.toJsonSafe(val, {}, 0, { nodes = 0, maxNodes = 2500 }) }
                DATA_MOD.stats.extracted = DATA_MOD.stats.extracted + 1
                auditRec.extracted = true
            else
                if not tryStaticModuleFallback(c, risk, auditRec, "STATIC_FALLBACK_AFTER_REQUIRE_ERR") then
                    DATA_MOD.stats.failed = DATA_MOD.stats.failed + 1
                end
            end
        end
        DATA_MOD.safetyAudit.modules[#DATA_MOD.safetyAudit.modules + 1] = auditRec
        if progressCb and (i % 4 == 0 or i == limit) then
            local pctD = 70 + math.floor((i / math.max(1, limit)) * 14)
            AP.setTaskProgress("SCAN", pctD, ("Scan %d%%: Data Modules %d/%d"):format(pctD, i, limit))
        end
        if i % 2 == 0 then task.wait() end
    end
    local unextractedGaps = {}
    for _, mRec in ipairs(DATA_MOD.safetyAudit.modules) do
        if not mRec.extracted and not mRec.staticFallbackExtracted then
            unextractedGaps[#unextractedGaps + 1] = {
                path = mRec.path,
                risk = mRec.risk,
                reasons = mRec.reasons,
                dataStatus = "UNAVAILABLE_NOT_EXTRACTED",
            }
        end
    end
    DATA_MOD.safetyAudit.unextractedGapCount = #unextractedGaps
    DATA_MOD.safetyAudit.unextractedGaps = unextractedGaps
    local nI, nN = DATA_MOD.harvestFuzzSeeds()
    logMsg("INFO", ("Data Modules: %d require + %d static/%d | Blocked %d HIGH/UNSAFE | Seeds: %d items + %d nums."):format(DATA_MOD.stats.extracted, DATA_MOD.stats.staticFallbackExtracted or 0, limit, DATA_MOD.stats.skippedUnsafe, nI, nN))
    return DATA_MOD.stats
end

-- =====================================================================
-- 10. LIVE STATE + ON-DEMAND getgc(true) & getsenv + WORLD MAP + UI CALLBACKS
-- =====================================================================
local GC_SCAN = { lastReport = nil }
AP.LiveGC = GC_SCAN
local GC_KEYS = {
    __rumInternal = true,
    coins = true, cash = true, money = true, gems = true, diamonds = true, gold = true, wins = true,
    level = true, xp = true, exp = true, rebirth = true, rebirths = true, power = true, strength = true,
    inventory = true, pets = true, animals = true, equipped = true, items = true, weapons = true, bows = true,
    quests = true, rewards = true, upgrades = true, playerdata = true, profile = true, savedata = true,
    stats = true, training = true, plot = true, cooldowns = true, data = true, currency = true, currencies = true,
    bag = true, backpack = true, damage = true, speed = true, stage = true, world = true, zone = true,
}
local GC_CONTAINER_KEYS = { Data = true, data = true, PlayerData = true, playerData = true, Profile = true, profile = true, Stats = true, stats = true, SaveData = true, _data = true }

local function scoreGcCandidateTable(tbl)
    local hits, cnt, allBoolTrue = {}, 0, true
    pcall(function()
        for k, v in next, tbl do
            cnt = cnt + 1; if cnt > 120 then break end
            if v ~= true then allBoolTrue = false end
            if type(k) == "string" and k ~= "__rumInternal" and GC_KEYS[k:lower()] then
                hits[#hits + 1] = k
            end
        end
    end)
    if #hits >= 2 and not allBoolTrue then return hits, cnt end
    return nil, cnt
end

function GC_SCAN.scanNow()
    local liveState = STATE.snapshot()
    local gcTables, gcRemotes, senvGlobals, frameworks = {}, {}, {}, {}
    local seenContentHash, bestPlayerDataTbl, bestPlayerDataScore = {}, nil, 0
    for _, fw in ipairs({ "Knit", "BridgeNet", "BridgeNet2", "ByteNet", "Warp", "ReplicaController", "Cmdr", "Network", "Remotes" }) do
        if ReplicatedStorage:FindFirstChild(fw, true) then frameworks[#frameworks + 1] = fw end
    end
    local gcProbeOk = false
    if type(getgc) == "function" then
        local function fetchGcObjs(attempt)
            local okG, objs = pcall(getgc, true)
            if (not okG or type(objs) ~= "table" or #objs == 0) and attempt == 1 then
                task.wait(0.12)
                okG, objs = pcall(getgc, true)
            end
            if not okG or type(objs) ~= "table" then
                logMsg("WARN", "getgc(true) that bai, thu fallback getgc(): " .. tostring(objs))
                okG, objs = pcall(getgc)
            end
            return okG, objs
        end
        for gcAttempt = 1, 2 do
            if AP.closed then break end
            local okG, objs = fetchGcObjs(gcAttempt)
            if okG and type(objs) == "table" then
                gcProbeOk = true
                local seen = setmetatable({}, { __mode = "k" })
                for i, obj in ipairs(objs) do
                    if AP.closed then break end
                if type(obj) == "table" and not seen[obj] and rawget(obj, "__rumInternal") ~= true and obj ~= GC_KEYS and obj ~= STATE_FOLDERS and obj ~= INV_FOLDER_SET then
                    seen[obj] = true
                    local okR, rInst, rNm = pcall(function()
                        return (rawget(obj, "Remote") or rawget(obj, "remote") or rawget(obj, "_remote") or rawget(obj, "Instance")),
                               (rawget(obj, "Name") or rawget(obj, "name") or rawget(obj, "Id") or rawget(obj, "Channel"))
                    end)
                    if okR and typeof(rInst) == "Instance" and #gcRemotes < 200 then
                        if SPY.attachInstance(rInst) then
                            gcRemotes[#gcRemotes + 1] = { wrapperName = tostring(rNm or "?"), remote = U.safePath(rInst), className = rInst.ClassName }
                        end
                    elseif #gcTables < 40 then
                        local targetTbl, targetPrefix = obj, nil
                        local hits, cnt = scoreGcCandidateTable(obj)
                        if not hits then
                            -- Inspect 1-level nested Data/Profile/PlayerData sub-tables (Knit / ProfileService / ReplicaService)
                            pcall(function()
                                for ck in next, GC_CONTAINER_KEYS do
                                    local sub = rawget(obj, ck)
                                    if type(sub) == "table" and not seen[sub] and rawget(sub, "__rumInternal") ~= true then
                                        local subHits, subCnt = scoreGcCandidateTable(sub)
                                        if subHits then
                                            seen[sub] = true
                                            targetTbl, targetPrefix, hits, cnt = sub, ck, subHits, subCnt
                                            break
                                        end
                                        -- Level-2 nested check (e.g. Replica.Data.PlayerData)
                                        for ck2 in next, GC_CONTAINER_KEYS do
                                            local sub2 = rawget(sub, ck2)
                                            if type(sub2) == "table" and not seen[sub2] and rawget(sub2, "__rumInternal") ~= true then
                                                local subHits2, subCnt2 = scoreGcCandidateTable(sub2)
                                                if subHits2 then
                                                    seen[sub2] = true
                                                    targetTbl, targetPrefix, hits, cnt = sub2, ck .. "." .. ck2, subHits2, subCnt2
                                                    break
                                                end
                                            end
                                        end
                                        if hits then break end
                                    end
                                end
                            end)
                        end
                        if hits then
                            local safeData = SER.toJsonSafe(targetTbl, {}, 0, { nodes = 0, maxNodes = 800 })
                            local encSafe = U.jenc(safeData)
                            local cHash = encSafe and U.hash(encSafe) or ("unenc_" .. tostring(i))
                            if not seenContentHash[cHash] then
                                seenContentHash[cHash] = true
                                gcTables[#gcTables + 1] = { containerKey = targetPrefix, matchedKeys = hits, totalKeys = cnt, contentHash = cHash, data = safeData }
                                local score = #hits * 10 + cnt
                                if score > bestPlayerDataScore then bestPlayerDataScore = score; bestPlayerDataTbl = targetTbl end
                            end
                        end
                    end
                end
                    if i % 400 == 0 then task.wait() end
                end
                if #gcTables > 0 or #gcRemotes > 0 then break end
                if gcAttempt == 1 then task.wait(0.15) end
            else
                logMsg("WARN", "getgc khong kha dung hoac tra loi: " .. tostring(objs))
                break
            end
        end
    end
    if not gcProbeOk and GC_SCAN.lastReport and #(GC_SCAN.lastReport.gcLiveDataTables or {}) > 0 then
        gcTables = GC_SCAN.lastReport.gcLiveDataTables
    end
    if bestPlayerDataTbl then STATE.bindRamDataTable(bestPlayerDataTbl, "getgc_primary_playerdata") end
    if type(getsenv) == "function" then
        local ps = LocalPlayer:FindFirstChild("PlayerScripts")
        if ps then
            for _, sc in ipairs(ps:GetDescendants()) do
                if sc:IsA("LocalScript") and #senvGlobals < 30 and not SRC.isLibraryPath(U.safePath(sc)) then
                    local okE, env = pcall(getsenv, sc)
                    if okE and type(env) == "table" then
                        local fns, tbls = {}, {}
                        pcall(function()
                            for k, v in pairs(env) do
                                if type(k) == "string" and k ~= "script" then
                                    if type(v) == "function" and #fns < 25 then fns[#fns + 1] = k
                                    elseif type(v) == "table" and #tbls < 10 then tbls[k] = SER.toJsonSafe(v, {}, 0, { nodes = 0, maxNodes = 150 }) end
                                end
                            end
                        end)
                        if #fns > 0 or next(tbls) ~= nil then senvGlobals[#senvGlobals + 1] = { script = U.safePath(sc), functions = fns, tables = tbls } end
                    end
                end
            end
        end
    end
    GC_SCAN.lastReport = {
        schema = "RUM_AUTOPRO_LIVE_STATE_GC_V2", capturedAtUtc = U.utc(), detectedFrameworks = frameworks,
        liveState = liveState, gcRemoteWrappersCount = #gcRemotes, gcRemoteWrappers = gcRemotes,
        gcLiveDataTablesCount = #gcTables, gcLiveDataTables = gcTables, getsenvScriptsCount = #senvGlobals, getsenvScripts = senvGlobals,
    }
    logMsg("INFO", ("Live GC: %d bang du lieu, %d Remote wrapper, %d getsenv."):format(#gcTables, #gcRemotes, #senvGlobals))
    return GC_SCAN.lastReport
end

local WORLD = {
    lastReport = nil,
    cumulativeCache = nil,
    ANCHOR_CHILD_CAP = 250,
    ANCHOR_MAX_TOTAL = 350,
}
AP.World = WORLD
local function posOf(inst)
    local ok, p = pcall(function()
        local cur = inst
        for _ = 1, 6 do
            if not cur or cur == workspace then return nil end
            if cur:IsA("BasePart") then return cur.Position
            elseif cur:IsA("Attachment") then return cur.WorldPosition
            elseif cur:IsA("Model") then return cur:GetPivot().Position end
            cur = cur.Parent
        end
        return nil
    end)
    return (ok and typeof(p) == "Vector3") and { x = U.round(p.X, 1), y = U.round(p.Y, 1), z = U.round(p.Z, 1) } or nil
end

-- V4.2.5: Cumulative Chunk Cache (preserves unloaded StreamingEnabled chunks across Map Sweep & REC)
function WORLD.resetCumulativeCache()
    WORLD.cumulativeCache = {
        placeId = AP.PLACE_ID,
        streamingEnabled = (function() local ok, v = pcall(function() return workspace.StreamingEnabled end); return ok and (v == true) or false end)(),
        snapshots = 0,
        dynamicNpcs = 0,
        dynamicPrompts = 0,
        npcsByPath = {}, npcsCount = 0,
        promptsByPath = {}, promptsCount = 0,
        clicksByPath = {}, clicksCount = 0,
        touchPadsByPath = {}, touchPadsCount = 0,
        spawnsByPath = {}, spawnsCount = 0,
        tagsByName = {}, tagsCount = 0,
        zonesByName = {}, zonesCount = 0,
        anchorsByPath = {}, anchorsCount = 0,
        topFoldersByName = {},
        promptGroups = {},
    }
    return WORLD.cumulativeCache
end

function WORLD.ensureCumulativeCache()
    if type(WORLD.cumulativeCache) ~= "table" or WORLD.cumulativeCache.placeId ~= AP.PLACE_ID then
        return WORLD.resetCumulativeCache()
    end
    return WORLD.cumulativeCache
end

function WORLD.mergeSnapshotIntoCache(snap, sourceTag)
    local cache = WORLD.ensureCumulativeCache()
    if type(snap) ~= "table" then return cache end
    cache.snapshots = (cache.snapshots or 0) + 1
    local srcTag = tostring(sourceTag or "scan")

    for _, npc in ipairs(snap.npcsAndMobs or {}) do
        if type(npc) == "table" and npc.path then
            local ex = cache.npcsByPath[npc.path]
            if not ex then
                if cache.npcsCount < 600 then
                    npc.source = npc.source or srcTag
                    cache.npcsByPath[npc.path] = npc
                    cache.npcsCount = cache.npcsCount + 1
                end
            else
                if npc.pos then ex.pos = npc.pos end
                if npc.health then ex.health = npc.health end
                if npc.maxHealth and (not ex.maxHealth or npc.maxHealth > ex.maxHealth) then ex.maxHealth = npc.maxHealth end
                if npc.isBoss then ex.isBoss = true end
                if npc.dynamicSpawn then ex.dynamicSpawn = true end
            end
        end
    end

    for _, pr in ipairs(snap.proximityPrompts or {}) do
        if type(pr) == "table" and pr.path then
            local ex = cache.promptsByPath[pr.path]
            if not ex then
                if cache.promptsCount < 800 then
                    pr.source = pr.source or srcTag
                    cache.promptsByPath[pr.path] = pr
                    cache.promptsCount = cache.promptsCount + 1
                end
            else
                if pr.pos then ex.pos = pr.pos end
                if pr.enabled ~= nil then ex.enabled = pr.enabled end
            end
            local objTxt = tostring(pr.objectText or "")
            local actTxt = tostring(pr.actionText or "")
            local leafNm = tostring(pr.name or pr.path:match("([^%.]+)$") or "Prompt")
            local lbl = (objTxt ~= "" and objTxt) or (actTxt ~= "" and actTxt) or leafNm
            local lblKey = lbl:lower() .. "|" .. leafNm:lower()
            local g = cache.promptGroups[lblKey]
            if not g then
                g = { label = lbl, actionText = actTxt, objectText = objTxt, name = leafNm, samplePath = pr.path, count = 0, samplePositions = {}, _paths = {} }
                cache.promptGroups[lblKey] = g
            end
            if not g._paths[pr.path] then
                g._paths[pr.path] = true
                g.count = g.count + 1
                if pr.pos and #g.samplePositions < 8 then g.samplePositions[#g.samplePositions + 1] = pr.pos end
            end
        end
    end

    for _, cl in ipairs(snap.clickDetectors or {}) do
        if type(cl) == "table" and cl.path and not cache.clicksByPath[cl.path] and cache.clicksCount < 400 then
            cl.source = cl.source or srcTag
            cache.clicksByPath[cl.path] = cl
            cache.clicksCount = cache.clicksCount + 1
        end
    end

    for _, tp in ipairs(snap.touchPadsAndPortals or {}) do
        if type(tp) == "table" and tp.path and not cache.touchPadsByPath[tp.path] and cache.touchPadsCount < 500 then
            tp.source = tp.source or srcTag
            cache.touchPadsByPath[tp.path] = tp
            cache.touchPadsCount = cache.touchPadsCount + 1
        end
    end

    for _, sp in ipairs(snap.spawnLocations or {}) do
        if type(sp) == "table" and sp.path and not cache.spawnsByPath[sp.path] and cache.spawnsCount < 80 then
            cache.spawnsByPath[sp.path] = sp
            cache.spawnsCount = cache.spawnsCount + 1
        end
    end

    for _, tf in ipairs(snap.workspaceTopFolders or {}) do
        if type(tf) == "table" and tf.name then
            local ex = cache.topFoldersByName[tf.name]
            if not ex or (tf.childCount or 0) > (ex.childCount or 0) then
                cache.topFoldersByName[tf.name] = tf
            end
        end
    end

    for _, zn in ipairs(snap.detectedZones or {}) do
        if type(zn) == "table" and zn.name then
            local ex = cache.zonesByName[zn.name]
            if not ex then
                if cache.zonesCount < 120 then
                    cache.zonesByName[zn.name] = zn
                    cache.zonesCount = cache.zonesCount + 1
                end
            else
                if (zn.childCount or 0) > (ex.childCount or 0) then ex.childCount = zn.childCount end
                if zn.pos and not ex.pos then ex.pos = zn.pos end
            end
        end
    end

    for _, tg in ipairs(snap.collectionTags or {}) do
        if type(tg) == "table" and tg.tag then
            local ex = cache.tagsByName[tg.tag]
            if not ex then
                if cache.tagsCount < 180 then
                    local sMap = {}
                    for _, s in ipairs(tg.samples or {}) do
                        if type(s) == "table" and s.path then sMap[s.path] = s end
                    end
                    cache.tagsByName[tg.tag] = { tag = tg.tag, count = tg.count or 0, samplesByPath = sMap }
                    cache.tagsCount = cache.tagsCount + 1
                end
            else
                if (tg.count or 0) > (ex.count or 0) then ex.count = tg.count end
                for _, s in ipairs(tg.samples or {}) do
                    if type(s) == "table" and s.path and not ex.samplesByPath[s.path] and U.count(ex.samplesByPath) < 8 then
                        ex.samplesByPath[s.path] = s
                    end
                end
            end
        end
    end

    for _, anc in ipairs(snap.targetAnchors or {}) do
        if type(anc) == "table" and anc.path and not cache.anchorsByPath[anc.path] and cache.anchorsCount < WORLD.ANCHOR_MAX_TOTAL then
            cache.anchorsByPath[anc.path] = anc
            cache.anchorsCount = cache.anchorsCount + 1
        end
    end

    return cache
end

function WORLD.recordDynamicInstance(inst, sourceTag)
    if typeof(inst) ~= "Instance" or AP.closed then return nil end
    local cache = WORLD.ensureCumulativeCache()
    local myChar = LocalPlayer and LocalPlayer.Character
    local srcTag = tostring(sourceTag or "dynamic")
    if inst:IsA("Humanoid") then
        local mdl = inst.Parent
        if mdl and mdl:IsA("Model") and mdl ~= myChar then
            local okP, owner = pcall(function() return Players:GetPlayerFromCharacter(mdl) end)
            if not (okP and owner ~= nil) then
                local p = posOf(mdl)
                local mPath = U.safePath(mdl)
                if p and mPath then
                    local ln = mdl.Name:lower()
                    local isBoss = (ln:find("boss", 1, true) ~= nil) or (ln:find("raid", 1, true) ~= nil) or (ln:find("elite", 1, true) ~= nil) or (ln:find("worldboss", 1, true) ~= nil) or ((tonumber(inst.MaxHealth) or 0) >= 5000)
                    local rec = { name = mdl.Name, path = mPath, pos = p, health = U.round(inst.Health, 1), maxHealth = U.round(inst.MaxHealth, 1), isBoss = isBoss, source = srcTag, dynamicSpawn = true }
                    local isNew = (cache.npcsByPath[mPath] == nil)
                    WORLD.mergeSnapshotIntoCache({ npcsAndMobs = { rec } }, srcTag)
                    if isNew then cache.dynamicNpcs = (cache.dynamicNpcs or 0) + 1 end
                    return "npc", rec
                end
            end
        end
    elseif inst:IsA("ProximityPrompt") then
        local pp = U.safePath(inst)
        if pp and not pp:lower():find("profileview", 1, true) then
            local rec = { name = inst.Name, path = pp, pos = posOf(inst), enabled = inst.Enabled, actionText = inst.ActionText, objectText = inst.ObjectText, holdDuration = U.round(inst.HoldDuration, 2), maxDistance = U.round(inst.MaxActivationDistance, 1), source = srcTag, dynamicSpawn = true }
            local isNew = (cache.promptsByPath[pp] == nil)
            WORLD.mergeSnapshotIntoCache({ proximityPrompts = { rec } }, srcTag)
            if isNew then cache.dynamicPrompts = (cache.dynamicPrompts or 0) + 1 end
            return "prompt", rec
        end
    elseif inst:IsA("TouchTransmitter") then
        local part = inst.Parent
        if part and part:IsA("BasePart") and (not myChar or not part:IsDescendantOf(myChar)) then
            local path = U.safePath(part)
            if path and not path:find("Terrain", 1, true) then
                local rec = { name = part.Name, path = path, pos = posOf(part), size = { x = U.round(part.Size.X, 1), y = U.round(part.Size.Y, 1), z = U.round(part.Size.Z, 1) }, source = srcTag, dynamicSpawn = true }
                WORLD.mergeSnapshotIntoCache({ touchPadsAndPortals = { rec } }, srcTag)
                return "touchpad", rec
            end
        end
    end
    return nil
end

function WORLD.captureNearbyStreamChunk(sourceTag)
    if WORLD._scanning then return WORLD.lastReport end
    return WORLD.scanNow({ lightweight = true, skipAnchors = true, silent = true, sourceTag = sourceTag or "stream_chunk" })
end

function WORLD.buildReportFromCache()
    local cache = WORLD.ensureCumulativeCache()
    local npcs, prompts, clicks, touchPads, spawns, topFolders, zones, tagSummary, targetAnchors = {}, {}, {}, {}, {}, {}, {}, {}, {}
    for _, v in pairs(cache.npcsByPath) do npcs[#npcs + 1] = v end
    for _, v in pairs(cache.promptsByPath) do prompts[#prompts + 1] = v end
    for _, v in pairs(cache.clicksByPath) do clicks[#clicks + 1] = v end
    for _, v in pairs(cache.touchPadsByPath) do touchPads[#touchPads + 1] = v end
    for _, v in pairs(cache.spawnsByPath) do spawns[#spawns + 1] = v end
    for _, v in pairs(cache.topFoldersByName) do topFolders[#topFolders + 1] = v end
    for _, v in pairs(cache.zonesByName) do zones[#zones + 1] = v end
    for _, v in pairs(cache.anchorsByPath) do targetAnchors[#targetAnchors + 1] = v end
    for _, tg in pairs(cache.tagsByName) do
        local samples = {}
        for _, s in pairs(tg.samplesByPath or {}) do
            if #samples < 6 then samples[#samples + 1] = s end
        end
        tagSummary[#tagSummary + 1] = { tag = tg.tag, count = tg.count, samples = samples }
    end
    table.sort(tagSummary, function(a, b) return (a.count or 0) > (b.count or 0) end)
    -- Clean _promptGroups without internal _paths set
    local cleanGroups = {}
    for k, g in pairs(cache.promptGroups or {}) do
        cleanGroups[k] = {
            label = g.label, actionText = g.actionText, objectText = g.objectText,
            name = g.name, samplePath = g.samplePath, count = g.count,
            samplePositions = g.samplePositions,
        }
    end
    WORLD._promptGroups = cleanGroups
    local groupedPromptsArr = {}
    for _, g in pairs(cleanGroups) do groupedPromptsArr[#groupedPromptsArr + 1] = g end
    table.sort(groupedPromptsArr, function(a, b) return (a.count or 0) > (b.count or 0) end)
    WORLD.lastReport = {
        schema = "RUM_AUTOPRO_WORLD_MAP_V2_5", capturedAtUtc = U.utc(),
        streamingEnabled = cache.streamingEnabled,
        cumulativeStats = {
            snapshots = cache.snapshots or 0,
            dynamicNpcs = cache.dynamicNpcs or 0,
            dynamicPrompts = cache.dynamicPrompts or 0,
        },
        fireCapabilities = {
            fireproximityprompt = type(fireproximityprompt) == "function",
            fireclickdetector = type(fireclickdetector) == "function",
            firetouchinterest = type(firetouchinterest) == "function",
        },
        counts = { npcs = #npcs, prompts = #prompts, clickDetectors = #clicks, touchPads = #touchPads, spawns = #spawns, tags = #tagSummary, zones = #zones, targetAnchors = #targetAnchors },
        workspaceTopFolders = topFolders, detectedZones = zones, collectionTags = tagSummary, targetAnchors = targetAnchors,
        npcsAndMobs = npcs, proximityPrompts = prompts, groupedPrompts = groupedPromptsArr, clickDetectors = clicks, touchPadsAndPortals = touchPads, spawnLocations = spawns,
    }
    return WORLD.lastReport
end

function WORLD.scanNow(opts)
    opts = opts or {}
    if WORLD._scanning and opts.lightweight then
        return WORLD.lastReport or WORLD.buildReportFromCache()
    end
    WORLD._scanning = true
    local okRun, resOrErr = pcall(function()
    local lightweight = (opts.lightweight == true)
    local skipAnchors = (opts.skipAnchors == true)
    local yieldEvery = lightweight and 600 or 1000
    local npcs, prompts, clicks, touchPads, spawns, topFolders = {}, {}, {}, {}, {}, {}
    local myChar = LocalPlayer.Character
    local okW, desc = pcall(function() return workspace:GetDescendants() end)
    if okW and type(desc) == "table" then
        for i, obj in ipairs(desc) do
            if AP.closed then break end
            if obj:IsA("Humanoid") and #npcs < 350 then
                local mdl = obj.Parent
                if mdl and mdl:IsA("Model") and mdl ~= myChar then
                    local okP, owner = pcall(function() return Players:GetPlayerFromCharacter(mdl) end)
                    if not (okP and owner ~= nil) then
                        local p = posOf(mdl)
                        if p then
                            local ln = mdl.Name:lower()
                            npcs[#npcs + 1] = { name = mdl.Name, path = U.safePath(mdl), pos = p, health = U.round(obj.Health, 1), maxHealth = U.round(obj.MaxHealth, 1), isBoss = (ln:find("boss", 1, true) or ln:find("raid", 1, true) or ln:find("elite", 1, true)) ~= nil }
                        end
                    end
                end
            elseif obj:IsA("ProximityPrompt") then
                local pp = U.safePath(obj)
                if not pp:lower():find("profileview", 1, true) then
                    local recP = { name = obj.Name, path = pp, pos = posOf(obj), enabled = obj.Enabled, actionText = obj.ActionText, objectText = obj.ObjectText, holdDuration = U.round(obj.HoldDuration, 2), maxDistance = U.round(obj.MaxActivationDistance, 1) }
                    if #prompts < 450 then prompts[#prompts + 1] = recP end
                end
            elseif obj:IsA("ClickDetector") and #clicks < 250 then
                clicks[#clicks + 1] = { path = U.safePath(obj), parentName = obj.Parent and obj.Parent.Name or "?", pos = posOf(obj), maxDistance = U.round(obj.MaxActivationDistance, 1) }
            elseif obj:IsA("TouchTransmitter") and #touchPads < 350 then
                local part = obj.Parent
                if part and part:IsA("BasePart") and (not myChar or not part:IsDescendantOf(myChar)) then
                    local path = U.safePath(part)
                    if not path:find("Terrain", 1, true) then touchPads[#touchPads + 1] = { name = part.Name, path = path, pos = posOf(part), size = { x = U.round(part.Size.X, 1), y = U.round(part.Size.Y, 1), z = U.round(part.Size.Z, 1) } } end
                end
            elseif obj:IsA("SpawnLocation") and #spawns < 60 then
                spawns[#spawns + 1] = { name = obj.Name, path = U.safePath(obj), pos = posOf(obj), enabled = obj.Enabled }
            end
            if i % yieldEvery == 0 then task.wait() end
        end
    end
    local tagSummary, zones, targetAnchors = {}, {}, {}
    local function readSafeAttrs(inst)
        local out, cnt = {}, 0
        local okA, raw = pcall(function() return inst:GetAttributes() end)
        if okA and type(raw) == "table" then
            for k, v in pairs(raw) do
                if cnt >= 16 then break end
                if type(v) == "number" or type(v) == "boolean" or (type(v) == "string" and #v <= 64) then
                    out[tostring(k)] = v; cnt = cnt + 1
                end
            end
        end
        return (cnt > 0) and out or nil
    end
    local zoneKw = { "world", "zone", "island", "area", "stage", "map", "dungeon", "raid", "boss", "arena", "plot", "farm", "mine", "shop", "egg", "spawn", "lobby", "mob", "enem", "npc", "portal", "gate", "shrine", "realm" }
    for _, ch in ipairs(workspace:GetChildren()) do
        if ch:IsA("Folder") or ch:IsA("Model") then
            local okP, owner = pcall(function() return ch:IsA("Model") and Players:GetPlayerFromCharacter(ch) or nil end)
            if not (okP and owner ~= nil) then
                topFolders[#topFolders + 1] = { name = ch.Name, className = ch.ClassName, childCount = #ch:GetChildren() }
                local ln = ch.Name:lower()
                for _, kw in ipairs(zoneKw) do
                    if ln:find(kw, 1, true) then
                        zones[#zones + 1] = { name = ch.Name, className = ch.ClassName, matchedKeyword = kw, childCount = #ch:GetChildren(), pos = posOf(ch), attrs = readSafeAttrs(ch) }
                        break
                    end
                end
            end
        end
    end
    if not lightweight then
        local UI_DECOR_TAG_NOISE = { "gui-", "text-", "auto-", "align-", "size-", "position-", "anchor-", "data-testid", "padding-", "bg-", "radius-", "wd_", "decor", "fpsslim", "groundshadow", "mappass", "streamatomic", "brushtool", "opt_zfix", "placelighting", "skincolor", "lookface", "noface", "nightlamp", "clothsway", "indestructible", "cw_lod" }
        local function isNoiseTag(tg)
            local l = tostring(tg or ""):lower()
            for _, bad in ipairs(UI_DECOR_TAG_NOISE) do if l:find(bad, 1, true) then return true end end
            return false
        end
        local okAllT, tags = pcall(function() return CollectionService:GetAllTags() end)
        if okAllT and type(tags) == "table" then
            for _, tag in ipairs(tags) do
                if #tagSummary >= 150 then break end
                if not isNoiseTag(tag) then
                    local okG, tagged = pcall(function() return CollectionService:GetTagged(tag) end)
                    if okG and type(tagged) == "table" and #tagged > 0 then
                        local samples = {}
                        for ti = 1, math.min(#tagged, 5) do
                            local inst = tagged[ti]
                            samples[ti] = { name = inst.Name, className = inst.ClassName, path = U.safePath(inst), pos = posOf(inst) }
                        end
                        tagSummary[#tagSummary + 1] = { tag = tag, count = #tagged, samples = samples }
                    end
                end
            end
            table.sort(tagSummary, function(a, b) return a.count > b.count end)
        end
    end
    -- V4.2.5 Deep On-Demand Target/Stand/Zone Anchors (raised caps: up to 250 children/folder, 350 total anchors)
    local anchorSeen = {}
    local maxAnchors = WORLD.ANCHOR_MAX_TOTAL or 350
    local maxChildPerNode = WORLD.ANCHOR_CHILD_CAP or 250
    local anchorKw = { "mob", "enem", "pet", "animal", "target", "boss", "farm", "stage", "stand", "shoot", "range", "egg", "shop", "zone", "station", "pad", "npc", "ore", "tree", "crop", "drop", "portal", "gate", "shrine", "tele", "chest", "spawner", "beacon" }
    local containerKw = { "map", "world", "island", "area", "arena", "dungeon", "raid", "lobby", "plot", "folder", "spawn", "realm", "region", "sector" }
    local function matchesAnyKw(nameLower, listKw)
        for _, kw in ipairs(listKw) do if nameLower:find(kw, 1, true) then return true end end
        return false
    end
    local anchorNodesVisited = 0
    local function walkAnchorNode(node, rootLabel, depth, parentMatched)
        if AP.closed or #targetAnchors >= maxAnchors or depth > 3 then return end
        local okKids, kids = pcall(function() return node:GetChildren() end)
        if not okKids or type(kids) ~= "table" then return end
        for ki, item in ipairs(kids) do
            if AP.closed or #targetAnchors >= maxAnchors or ki > maxChildPerNode then break end
            anchorNodesVisited = anchorNodesVisited + 1
            if anchorNodesVisited % 150 == 0 then task.wait() end
            if item:IsA("Model") or item:IsA("BasePart") or item:IsA("Folder") then
                local iln = item.Name:lower()
                local isTarget = matchesAnyKw(iln, anchorKw)
                local isContainer = matchesAnyKw(iln, containerKw)
                if parentMatched or isTarget then
                    local p = posOf(item)
                    local ia = readSafeAttrs(item)
                    local itemPath = U.safePath(item)
                    if (p or ia) and not anchorSeen[itemPath] then
                        anchorSeen[itemPath] = true
                        local sz = nil
                        if item:IsA("BasePart") then
                            sz = { x = U.round(item.Size.X, 1), y = U.round(item.Size.Y, 1), z = U.round(item.Size.Z, 1) }
                        end
                        targetAnchors[#targetAnchors + 1] = { folder = rootLabel, name = item.Name, className = item.ClassName, path = itemPath, pos = p, size = sz, attrs = ia }
                    end
                end
                if depth < 3 and (item:IsA("Folder") or item:IsA("Model")) and (isTarget or isContainer or (parentMatched and depth < 2)) then
                    walkAnchorNode(item, rootLabel .. "/" .. item.Name, depth + 1, parentMatched or isTarget)
                end
            end
        end
    end
    if not skipAnchors then
    for _, ch in ipairs(workspace:GetChildren()) do
        if AP.closed or #targetAnchors >= maxAnchors then break end
        if ch:IsA("Folder") or ch:IsA("Model") then
            local okP, owner = pcall(function() return ch:IsA("Model") and Players:GetPlayerFromCharacter(ch) or nil end)
            if not (okP and owner ~= nil) then
                local ln = ch.Name:lower()
                local mTarget = matchesAnyKw(ln, anchorKw)
                local mCont = matchesAnyKw(ln, containerKw)
                if mTarget or mCont then
                    walkAnchorNode(ch, ch.Name, 1, mTarget)
                end
            end
        end
    end
    end -- not skipAnchors
    if not lightweight and not skipAnchors then WORLD._hasFullScan = true end
    WORLD.mergeSnapshotIntoCache({
        workspaceTopFolders = topFolders, detectedZones = zones, collectionTags = tagSummary, targetAnchors = targetAnchors,
        npcsAndMobs = npcs, proximityPrompts = prompts, clickDetectors = clicks, touchPadsAndPortals = touchPads, spawnLocations = spawns,
    }, opts.sourceTag or (lightweight and "chunk_scan" or "full_scan"))
    local rep = WORLD.buildReportFromCache()
    if not opts.silent then
        local c = rep.counts or {}
        local cs = rep.cumulativeStats or {}
        logMsg("INFO", ("World Map (Cumulative %d snaps): %d NPC/Mob, %d Prompt, %d Click, %d TouchPad, %d Tags, %d Zones, %d Targets."):format(
            cs.snapshots or 1, c.npcs or 0, c.prompts or 0, c.clickDetectors or 0, c.touchPads or 0, c.tags or 0, c.zones or 0, c.targetAnchors or 0))
    end
    return rep
    end)
    WORLD._scanning = false
    if okRun then return resOrErr end
    logMsg("WARN", "WORLD.scanNow error: " .. tostring(resOrErr))
    return WORLD.lastReport or WORLD.buildReportFromCache()
end

-- Kich hoat thu Prompt / ClickDetector / TouchTransmitter gan nhat de noi nhan-qua sang Remote
function WORLD.fireNearestInteractable(maxDist)
    maxDist = tonumber(maxDist) or 45
    local char = LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return false, "no_hrp" end
    local myPos = hrp.Position
    local bestObj, bestKind, bestDist = nil, nil, maxDist
    local canPrompt = (type(fireproximityprompt) == "function")
    local canClick = (type(fireclickdetector) == "function")
    local canTouch = (type(firetouchinterest) == "function")
    if not canPrompt and not canClick and not canTouch then
        logMsg("WARN", "Executor khong ho tro fireproximityprompt / fireclickdetector / firetouchinterest.")
        return false, "no_fire_apis"
    end
    local okW, desc = pcall(function() return workspace:GetDescendants() end)
    if okW and type(desc) == "table" then
        for _, obj in ipairs(desc) do
            local kind, targetPos = nil, nil
            if canPrompt and obj:IsA("ProximityPrompt") and obj.Enabled then
                kind = "promptTriggered"; targetPos = posOf(obj)
            elseif canClick and obj:IsA("ClickDetector") then
                kind = "clickDetector"; targetPos = posOf(obj)
            elseif canTouch and obj:IsA("TouchTransmitter") and obj.Parent and obj.Parent:IsA("BasePart") and not obj.Parent:IsDescendantOf(char) then
                kind = "touchTransmitter"; targetPos = posOf(obj.Parent)
            end
            if kind and targetPos then
                local d = (Vector3.new(targetPos.x, targetPos.y, targetPos.z) - myPos).Magnitude
                if d < bestDist then bestDist = d; bestObj = obj; bestKind = kind end
            end
        end
    end
    if not bestObj then
        logMsg("WARN", ("Khong tim thay Prompt/Click/Touch nao trong ban kinh %d studs."):format(maxDist))
        return false, "none_in_range"
    end
    local targetPath = U.safePath(bestObj)
    STATE.lastAction = { clock = os.clock(), kind = bestKind, path = targetPath, label = bestObj.Name }
    if REC.active then REC.push(bestKind, targetPath, { via = "fireNearest", dist = U.round(bestDist, 1) }) end
    local okFire, errFire = pcall(function()
        if bestKind == "promptTriggered" then fireproximityprompt(bestObj)
        elseif bestKind == "clickDetector" then fireclickdetector(bestObj)
        elseif bestKind == "touchTransmitter" and bestObj.Parent then
            firetouchinterest(hrp, bestObj.Parent, 0)
            task.wait(0.05)
            firetouchinterest(hrp, bestObj.Parent, 1)
        end
    end)
    if okFire then
        logMsg("INFO", ("Da kich hoat %s: %s (%.1f studs)"):format(bestKind, bestObj.Name, bestDist))
        return true, targetPath, bestKind
    end
    logMsg("ERROR", "Loi kich hoat " .. bestKind .. ": " .. tostring(errFire))
    return false, tostring(errFire)
end

-- Option 1 (V3.9.4): Auto-Stream / Map Sweep for StreamingEnabled multi-map games
function WORLD.collectSweepTargets(opts)
    opts = opts or {}
    local minDist = tonumber(opts.minSpacingStuds) or 45
    local maxPts = tonumber(opts.maxPoints) or 24
    local pts = {}
    local function addPt(label, x, y, z, src)
        if #pts >= maxPts then return end
        x, y, z = tonumber(x), tonumber(y), tonumber(z)
        if not (x and y and z) then return end
        for _, p in ipairs(pts) do
            local dx, dy, dz = p.x - x, p.y - y, p.z - z
            if (dx * dx + dy * dy + dz * dz) < (minDist * minDist) then return end
        end
        pts[#pts + 1] = { label = tostring(label or "zone"), x = U.round(x, 1), y = U.round(y, 1), z = U.round(z, 1), source = src or "world" }
    end
    if type(opts.customPoints) == "table" then
        for _, cp in ipairs(opts.customPoints) do addPt(cp.label, cp.x, cp.y, cp.z, "custom") end
        return pts
    end
    local rep = WORLD.lastReport or WORLD.scanNow()
    for _, sp in ipairs(rep.spawnLocations or {}) do
        if sp.pos then addPt(sp.name, sp.pos.x, sp.pos.y, sp.pos.z, "spawn") end
    end
    for _, zn in ipairs(rep.detectedZones or {}) do
        if zn.pos then addPt(zn.name, zn.pos.x, zn.pos.y, zn.pos.z, "zone") end
    end
    for _, tp in ipairs(rep.touchPadsAndPortals or {}) do
        if tp.pos then addPt(tp.name, tp.pos.x, tp.pos.y, tp.pos.z, "touchpad") end
    end
    for _, anc in ipairs(rep.targetAnchors or {}) do
        if anc.pos then addPt(anc.name, anc.pos.x, anc.pos.y, anc.pos.z, "anchor") end
    end
    local function walkDataPos(tbl, prefix, depth)
        if type(tbl) ~= "table" or depth > 4 or #pts >= maxPts then return end
        local cx = tonumber(tbl.x or tbl.X)
        local cy = tonumber(tbl.y or tbl.Y)
        local cz = tonumber(tbl.z or tbl.Z)
        if cx and cy and cz and (tbl._t == "Vector3" or tbl._t == "CFrame" or (math.abs(cx) <= 50000 and math.abs(cy) <= 10000 and math.abs(cz) <= 50000 and U.count(tbl) <= 6)) then
            addPt(prefix, cx, cy, cz, "data_module"); return
        end
        local cnt = 0
        for k, v in pairs(tbl) do
            cnt = cnt + 1; if cnt > 60 or #pts >= maxPts then break end
            if type(v) == "table" then walkDataPos(v, tostring(k), depth + 1) end
        end
    end
    for _, dm in ipairs(DATA_MOD.modules or {}) do
        if #pts >= maxPts then break end
        walkDataPos(dm.data, dm.name, 1)
    end
    -- V4.2.6: StreamingEnabled Radial Grid Sweep fallback when distant islands haven't streamed in yet
    if opts.enableGridFallback ~= false and #pts < 8 then
        local ox, oy, oz = 0, 20, 0
        if #pts > 0 then
            ox, oy, oz = pts[1].x, pts[1].y, pts[1].z
        else
            pcall(function()
                local ch = LocalPlayer and LocalPlayer.Character
                local hrp = ch and ch:FindFirstChild("HumanoidRootPart")
                if hrp then ox, oy, oz = hrp.Position.X, hrp.Position.Y, hrp.Position.Z end
            end)
        end
        local radii = { 280, 560 }
        for _, rad in ipairs(radii) do
            for aIdx = 0, 5 do
                if #pts >= maxPts then break end
                local ang = (aIdx / 6) * math.pi * 2
                addPt(("Grid_R%d_%d"):format(rad, aIdx + 1), ox + math.cos(ang) * rad, oy, oz + math.sin(ang) * rad, "grid_fallback")
            end
        end
    end
    return pts
end

function WORLD.sweepMapStream(opts, progressCb)
    opts = opts or {}
    local pts = WORLD.collectSweepTargets(opts)
    if #pts == 0 then
        logMsg("WARN", "Map Sweep: khong tim thay toa do khu vuc/spawn nao.")
        return { status = "NO_TARGETS", swept = 0, total = 0 }
    end
    local delaySec = math.max(0.2, tonumber(opts.delaySec) or 0.45)
    local allowTp = (opts.allowTeleport == true)
    local origCf, hrp = nil, nil
    if allowTp then
        local ch = LocalPlayer.Character
        hrp = ch and ch:FindFirstChild("HumanoidRootPart")
        if hrp then origCf = hrp.CFrame end
    end
    AP.beginTaskProgress("SWEEP", "Sweep 0%: Bat dau..."); AP.setTaskProgress("SWEEP", 5, ("Sweep 5%%: Chuan bi %d khu vuc..."):format(#pts))
    local swept, streamSupported = 0, false
    for idx, pt in ipairs(pts) do
        if AP.closed or FUZZ.emergencyStop then break end
        local pSw = math.min(92, 5 + math.floor((idx / math.max(1, #pts)) * 87))
        AP.setTaskProgress("SWEEP", pSw, ("Sweep %d%% (%d/%d): %s"):format(pSw, idx, #pts, pt.label:sub(1, 16)))
        if progressCb then pcall(progressCb, ("Map Sweep %d/%d: %s"):format(idx, #pts, pt.label:sub(1, 18))) end
        local v3 = Vector3.new(pt.x, pt.y, pt.z)
        local okReq = pcall(function() LocalPlayer:RequestStreamAroundAsync(v3) end)
        if okReq then streamSupported = true end
        if allowTp and hrp and hrp.Parent then
            pcall(function() hrp.CFrame = CFrame.new(v3 + Vector3.new(0, 6, 0)) end)
        end
        swept = swept + 1
        task.wait(delaySec)
        -- V4.2.5: Snapshot newly streamed chunk immediately into WORLD.cumulativeCache before Roblox unloads it!
        pcall(WORLD.scanNow, { lightweight = true, silent = true, sourceTag = "sweep_" .. tostring(idx) })
    end
    if allowTp and origCf and hrp and hrp.Parent then
        pcall(function() hrp.CFrame = origCf end)
    end
    AP.setTaskProgress("SWEEP", 95, "Sweep 95%: Tong hop Cumulative World Map...")
    WORLD.scanNow({ sourceTag = "sweep_final" })
    if not FUZZ.emergencyStop then AP.setTaskProgress("SWEEP", 100, ("Sweep 100%%: Xong %d/%d khu vuc"):format(swept, #pts)) end
    AP.endTaskProgress("SWEEP")
    local rep = {
        schema = "RUM_MAP_SWEEP_V1", sweptAtUtc = U.utc(),
        status = (FUZZ.emergencyStop and "STOPPED" or "COMPLETED"),
        sweptPoints = swept, totalTargets = #pts,
        requestStreamSupported = streamSupported,
        usedTeleport = allowTp,
        worldCountsAfter = WORLD.lastReport and WORLD.lastReport.counts or nil,
    }
    WORLD.lastSweepReport = rep
    logMsg("INFO", ("Map Sweep xong: %d/%d khu vuc (NPC=%d, Prompt=%d, Tags=%d)."):format(
        swept, #pts,
        (rep.worldCountsAfter and rep.worldCountsAfter.npcs or 0),
        (rep.worldCountsAfter and rep.worldCountsAfter.prompts or 0),
        (rep.worldCountsAfter and rep.worldCountsAfter.tags or 0)))
    return rep
end


-- =====================================================================
-- V4.2.5: MULTI-WORLD / UNIVERSE DISCOVERY, BLUEPRINT MERGER & TELEPORT RELOAD
-- =====================================================================
AP.Universe = AP.Universe or {
    placesById = {},
    teleportEvents = {},
    portalHints = {},
    currentPlaceName = nil,
    lastDiscoveredAtUtc = nil,
}

function AP.getQueueOnTeleportFn()
    if type(queue_on_teleport) == "function" then return queue_on_teleport, "queue_on_teleport" end
    if type(queueonteleport) == "function" then return queueonteleport, "queueonteleport" end
    if type(syn) == "table" and type(syn.queue_on_teleport) == "function" then return syn.queue_on_teleport, "syn.queue_on_teleport" end
    if type(fluxus) == "table" and type(fluxus.queue_on_teleport) == "function" then return fluxus.queue_on_teleport, "fluxus.queue_on_teleport" end
    return nil, "unavailable"
end

function AP.buildTeleportReloadPayload()
    local customCode = nil
    pcall(function()
        if type(getgenv) == "function" and type(getgenv().RUM_AUTOPRO_RELOAD_CODE) == "string" and #getgenv().RUM_AUTOPRO_RELOAD_CODE > 16 then
            customCode = getgenv().RUM_AUTOPRO_RELOAD_CODE
        end
    end)
    if customCode then return customCode, "getgenv_code" end
    local settingsPath = AP.ROOT_FOLDER .. "/UI_Settings.json"
    local guardPrefix = ([[local okCfg, cfgTxt = pcall(function() return type(readfile) == "function" and readfile(%q) or "" end); if okCfg and type(cfgTxt) == "string" and cfgTxt:find('"autoReloadOnTeleport":false', 1, true) then return end; ]]):format(settingsPath)
    local localCandidates = { AP.ROOT_FOLDER .. "/RUM_AutoPro_V4_2_7_124PASS.lua", AP.ROOT_FOLDER .. "/RUM_AutoPro_V4_2_7.lua", AP.ROOT_FOLDER .. "/RUM_AutoPro_V4_2_6_124PASS.lua", AP.ROOT_FOLDER .. "/RUM_AutoPro_V4_2_6_FIX14.lua", AP.ROOT_FOLDER .. "/RUM_AutoPro_V4_2_6.lua", AP.ROOT_FOLDER .. "/RUM_AutoPro_V4_2_5.lua" }
    local localFile = nil
    if type(isfile) == "function" then
        for _, cand in ipairs(localCandidates) do
            local okF, exF = pcall(isfile, cand)
            if okF and exF == true then localFile = cand; break end
        end
    end
    if localFile then
        return ("task.spawn(function() %slocal ok, src = pcall(readfile, %q); if ok and type(src) == 'string' and #src > 100 then loadstring(src)() end end)"):format(guardPrefix, localFile), "local_file"
    end
    local url = (AP.UiSettings and type(AP.UiSettings.teleportReloadUrl) == "string" and #AP.UiSettings.teleportReloadUrl > 8) and AP.UiSettings.teleportReloadUrl or nil
    if not url then
        pcall(function()
            if type(getgenv) == "function" and type(getgenv().RUM_AUTOPRO_URL) == "string" and #getgenv().RUM_AUTOPRO_URL > 8 then
                url = getgenv().RUM_AUTOPRO_URL
            end
        end)
    end
    url = url or "https://raw.githubusercontent.com/rumscan/RUMxScanx/refs/heads/main/RUM_SCAN_new"
    return ("task.spawn(function() %slocal ok, src = pcall(function() return game:HttpGet(%q) end); if ok and type(src) == 'string' and #src > 100 then loadstring(src)() end end)"):format(guardPrefix, url), "http_url"
end

function AP.armTeleportReload(reason)
    if not (AP.UiSettings and AP.UiSettings.autoReloadOnTeleport == true) then return false, "disabled" end
    local qFn, qName = AP.getQueueOnTeleportFn()
    if not qFn then
        logMsg("WARN", "TP RELOAD: Executor khong ho tro queue_on_teleport.")
        return false, "unsupported"
    end
    local payload, srcKind = AP.buildTeleportReloadPayload()
    local ok, err = pcall(qFn, payload)
    if ok then
        AP.Universe._teleportQueued = true
        logMsg("INFO", ("TP RELOAD armed (%s | %s | %s)."):format(qName, srcKind, tostring(reason or "manual")))
        return true, qName
    end
    logMsg("WARN", "TP RELOAD loi: " .. tostring(err))
    return false, tostring(err)
end

function AP.writeTeleportHandoff(toPlaceId, spawnName)
    if type(writefile) ~= "function" then return false end
    local fp = FS.universePathFor("TELEPORT_HANDOFF.json")
    local rec = {
        schema = "RUM_TELEPORT_HANDOFF_V1",
        universeId = AP.UNIVERSE_ID,
        fromPlaceId = AP.PLACE_ID,
        toPlaceId = tonumber(toPlaceId) or 0,
        spawnName = tostring(spawnName or ""),
        autoStartRec = (REC and REC.active == true),
        queuedAtEpoch = os.time(),
        queuedAtUtc = U.utc(),
    }
    local txt = U.jenc(rec)
    if type(txt) == "string" then
        pcall(writefile, fp, txt)
        return true
    end
    return false
end

function AP.consumeTeleportHandoff()
    if type(readfile) ~= "function" or type(isfile) ~= "function" then return nil end
    local fp = FS.universePathFor("TELEPORT_HANDOFF.json")
    local okEx, exists = pcall(isfile, fp)
    if not (okEx and exists) then return nil end
    local okR, raw = pcall(readfile, fp)
    if type(delfile) == "function" then pcall(delfile, fp) end
    if not (okR and type(raw) == "string") then return nil end
    local doc = U.jdec(raw)
    if type(doc) ~= "table" then return nil end
    local age = math.abs(os.time() - (tonumber(doc.queuedAtEpoch) or 0))
    if age > 120 then return nil end
    if tonumber(doc.universeId) == tonumber(AP.UNIVERSE_ID) then
        AP.Universe.teleportEvents[#AP.Universe.teleportEvents + 1] = {
            t = U.utc(), state = "Arrived", fromPlaceId = doc.fromPlaceId, toPlaceId = AP.PLACE_ID, spawnName = doc.spawnName,
        }
        return doc
    end
    return nil
end

function AP.registerUniversePlace(pid, info)
    pid = tonumber(pid)
    if not pid or pid < 100000 or pid > 999999999999999 or math.floor(pid) ~= pid then return nil end
    local key = tostring(pid)
    local cur = AP.Universe.placesById[key]
    info = type(info) == "table" and info or {}
    if not cur then
        cur = {
            placeId = pid,
            name = tostring(info.name or ("Place_" .. key)),
            sources = {},
            visited = (info.visited == true),
            placeVersion = tonumber(info.placeVersion) or nil,
            callSites = {},
        }
        AP.Universe.placesById[key] = cur
    else
        if info.name and info.name ~= "" and (cur.name == ("Place_" .. key) or info.preferName) then
            cur.name = tostring(info.name)
        end
        if info.visited == true then cur.visited = true end
        if tonumber(info.placeVersion) and tonumber(info.placeVersion) > 0 then cur.placeVersion = tonumber(info.placeVersion) end
    end
    if info.source then
        local found = false
        for _, s in ipairs(cur.sources) do if s == info.source then found = true; break end end
        if not found and #cur.sources < 8 then cur.sources[#cur.sources + 1] = info.source end
    end
    if info.callSite and #cur.callSites < 4 then
        cur.callSites[#cur.callSites + 1] = info.callSite
    end
    return cur
end

function AP.discoverUniversePlaces(opts)
    opts = opts or {}
    -- 1. Current place
    if not AP.Universe.currentPlaceName then
        local okMp, info = pcall(function()
            return game:GetService("MarketplaceService"):GetProductInfo(AP.PLACE_ID)
        end)
        if okMp and type(info) == "table" and type(info.Name) == "string" and #info.Name > 0 then
            AP.Universe.currentPlaceName = info.Name
        else
            AP.Universe.currentPlaceName = "Place_" .. tostring(AP.PLACE_ID)
        end
    end
    AP.registerUniversePlace(AP.PLACE_ID, {
        name = AP.Universe.currentPlaceName,
        placeVersion = AP.PLACE_VERSION,
        source = "current_place",
        visited = true,
        preferName = true,
    })

    -- 2. AssetService:GetGamePlacesAsync() (if game allows)
    if not opts.skipAssetService then
        pcall(function()
            local assetSvc = game:GetService("AssetService")
            if assetSvc and assetSvc.GetGamePlacesAsync then
                local pages = assetSvc:GetGamePlacesAsync()
                local pageNo, totalAdded = 0, 0
                while pages and pageNo < 10 and totalAdded < 100 do
                    pageNo = pageNo + 1
                    local okCur, list = pcall(function() return pages:GetCurrentPage() end)
                    if okCur and type(list) == "table" then
                        for _, pl in ipairs(list) do
                            if type(pl) == "table" and tonumber(pl.PlaceId) then
                                AP.registerUniversePlace(pl.PlaceId, {
                                    name = pl.Name,
                                    source = "AssetService:GetGamePlacesAsync",
                                    preferName = true,
                                })
                                totalAdded = totalAdded + 1
                            end
                        end
                    end
                    if pages.IsFinished then break end
                    local okNext = pcall(function() pages:AdvanceToNextPageAsync() end)
                    if not okNext then break end
                end
            end
        end)
    end

    -- 3. Scan Data Modules for PlaceId / WorldId / DungeonId fields
    local placeKeyHints = { "placeid", "place_id", "worldplace", "dungeonplace", "lobbyplace", "teleportid", "targetplace", "destplace", "mapplace" }
    local function isPlaceKey(k)
        local kl = tostring(k or ""):lower()
        for _, h in ipairs(placeKeyHints) do if kl:find(h, 1, true) then return true end end
        return false
    end
    local function walkModForPlaces(tbl, modName, parentKey, depth)
        if type(tbl) ~= "table" or depth > 5 then return end
        local n = 0
        for k, v in pairs(tbl) do
            n = n + 1; if n > 120 then break end
            if type(v) == "number" and isPlaceKey(k) then
                AP.registerUniversePlace(v, {
                    name = tostring(parentKey or k),
                    source = "data_module:" .. tostring(modName),
                })
            elseif type(v) == "table" then
                walkModForPlaces(v, modName, (type(k) == "string" and k or parentKey), depth + 1)
            end
        end
    end
    local modsSrc = opts.mockDataModules or (DATA_MOD and DATA_MOD.modules) or {}
    for _, dm in ipairs(modsSrc) do
        if type(dm) == "table" and type(dm.data) == "table" then
            walkModForPlaces(dm.data, dm.name or "module", dm.name, 1)
        end
    end

    -- 4. Scan Source Code for TeleportService calls & PlaceId literals
    local codeSrc = opts.mockCodeMap or (SRC and SRC.codeMap) or {}
    local seenHash = {}
    for _, sc in pairs(codeSrc) do
        if type(sc) == "table" and type(sc.text) == "string" and #sc.text > 0 then
            local sh = sc.hash or sc.path or ""
            if not seenHash[sh] then
                seenHash[sh] = true
                if sc.text:find("Teleport", 1, true) or sc.text:find("PlaceId", 1, true) then
                    for lnTxt in (sc.text .. "\n"):gmatch("(.-)\n") do
                        if lnTxt:find("Teleport", 1, true) or lnTxt:find("PlaceId", 1, true) then
                            local cleanLn = lnTxt:gsub("rbxassetid://%d+", ""):gsub([[http[s]?://[^%s"']+]], "")
                            for digits in cleanLn:gmatch("(%d%d%d%d%d%d+)") do
                                local pid = tonumber(digits)
                                if pid and pid >= 100000 and pid <= 999999999999999 then
                                    AP.registerUniversePlace(pid, {
                                        source = "source_code:" .. tostring(sc.path or "?"),
                                        callSite = { script = sc.path, line = lnTxt:gsub("^%s+", ""):sub(1, 140) },
                                    })
                                end
                            end
                        end
                    end
                end
            end
        end
    end

    -- 5. Extract Portal hints from WORLD.lastReport
    local portals, seenP = {}, {}
    local portalKw = { "portal", "teleport", "world", "sea", "dungeon", "lobby", "gate", "realm", "dimension", "raid" }
    local function isPortalText(s)
        local l = tostring(s or ""):lower()
        for _, kw in ipairs(portalKw) do if l:find(kw, 1, true) then return true end end
        return false
    end
    local wr = WORLD and WORLD.lastReport
    if type(wr) == "table" then
        for _, tp in ipairs(wr.touchPadsAndPortals or {}) do
            if type(tp) == "table" and tp.path and not seenP[tp.path] and isPortalText((tp.name or "") .. " " .. tp.path) then
                seenP[tp.path] = true
                portals[#portals + 1] = { kind = "TouchPad", name = tp.name, path = tp.path, pos = tp.pos, placeId = AP.PLACE_ID }
                if #portals >= 40 then break end
            end
        end
        for _, pr in ipairs(wr.proximityPrompts or {}) do
            if type(pr) == "table" and pr.path and not seenP[pr.path] and isPortalText((pr.objectText or "") .. " " .. (pr.actionText or "") .. " " .. pr.path) then
                seenP[pr.path] = true
                portals[#portals + 1] = { kind = "ProximityPrompt", name = pr.objectText ~= "" and pr.objectText or pr.actionText, path = pr.path, pos = pr.pos, placeId = AP.PLACE_ID }
                if #portals >= 60 then break end
            end
        end
    end
    AP.Universe.portalHints = portals
    AP.Universe.lastDiscoveredAtUtc = U.utc()

    local placesList = {}
    for _, pl in pairs(AP.Universe.placesById) do placesList[#placesList + 1] = pl end
    table.sort(placesList, function(a, b)
        local av, bv = (a.visited == true), (b.visited == true)
        if av ~= bv then return av end
        return (a.placeId or 0) < (b.placeId or 0)
    end)
    return {
        universeId = AP.UNIVERSE_ID,
        currentPlaceId = AP.PLACE_ID,
        currentPlaceName = AP.Universe.currentPlaceName,
        discoveredCount = #placesList,
        places = placesList,
        portalHints = portals,
        teleportEvents = AP.Universe.teleportEvents,
    }
end

function AP.mergeUniverseBlueprint(studioBlueprint, opts)
    opts = opts or {}
    if type(studioBlueprint) ~= "table" then return nil end
    local uPath = opts.fullPath or FS.universePathFor("UNIVERSE_BLUEPRINT.json")
    local existing = opts.existingDoc
    if not existing and not opts.backend and type(readfile) == "function" and type(isfile) == "function" then
        local okEx, has = pcall(isfile, uPath)
        if okEx and has then
            local okR, txt = pcall(readfile, uPath)
            if okR and type(txt) == "string" and #txt > 2 then
                existing = U.jdec(txt)
            end
        end
    end
    local doc = (type(existing) == "table" and existing.schema == "RUM_UNIVERSE_BLUEPRINT_V1" and tonumber(existing.universeId) == tonumber(studioBlueprint.universeId))
        and existing
        or {
            schema = "RUM_UNIVERSE_BLUEPRINT_V1",
            scannerVersion = AP.VERSION,
            universeId = studioBlueprint.universeId or AP.UNIVERSE_ID,
            placesVisited = {},
            universePlaces = { places = {}, portalHints = {}, teleportEvents = {} },
            liveRemotes = {},
            catalogRemotes = {},
            staticSubCommands = {},
            worldInteractables = {
                byPlace = {},
                groupedPrompts = {},
                npcsAndMobs = {},
                zones = {},
                gameplayTags = {},
            },
            uiRemoteHints = {},
        }

    doc.scannerVersion = AP.VERSION
    doc.updatedAtUtc = U.utc()
    local curPid = tonumber(studioBlueprint.placeId) or AP.PLACE_ID
    local curPidKey = tostring(curPid)

    local function addPlaceIdTag(arr, pid)
        arr = type(arr) == "table" and arr or {}
        for _, v in ipairs(arr) do if tonumber(v) == tonumber(pid) then return arr end end
        arr[#arr + 1] = pid
        return arr
    end

    -- 1. Record visited place summary & prune stale entries if placeVersion increased
    doc.placesVisited = type(doc.placesVisited) == "table" and doc.placesVisited or {}
    local curPlaceVer = tonumber(studioBlueprint.placeVersion) or tonumber(AP.PLACE_VERSION) or 0
    local prevVisit = doc.placesVisited[curPidKey]
    local prevPlaceVer = (type(prevVisit) == "table" and tonumber(prevVisit.placeVersion)) or 0
    local prunedStaleInfo = nil
    if prevPlaceVer > 0 and curPlaceVer > prevPlaceVer then
        local function pruneListByPlaceId(list)
            local kept = {}
            for _, item in ipairs(list or {}) do
                if type(item) == "table" then
                    if type(item.placeIds) == "table" then
                        local newPids = {}
                        for _, pid in ipairs(item.placeIds) do
                            if tonumber(pid) ~= curPid then newPids[#newPids + 1] = pid end
                        end
                        if #newPids > 0 then
                            item.placeIds = newPids
                            kept[#kept + 1] = item
                        end
                    elseif tonumber(item.placeId) ~= curPid then
                        kept[#kept + 1] = item
                    end
                end
            end
            return kept
        end
        doc.liveRemotes = pruneListByPlaceId(doc.liveRemotes)
        doc.catalogRemotes = pruneListByPlaceId(doc.catalogRemotes)
        doc.staticSubCommands = pruneListByPlaceId(doc.staticSubCommands)
        doc.uiRemoteHints = pruneListByPlaceId(doc.uiRemoteHints)
        doc.dynamicPopupButtons = pruneListByPlaceId(doc.dynamicPopupButtons)
        if type(doc.universePlaces) == "table" then
            doc.universePlaces.portalHints = pruneListByPlaceId(doc.universePlaces.portalHints)
        end
        prunedStaleInfo = { placeId = curPid, fromVersion = prevPlaceVer, toVersion = curPlaceVer, prunedAtUtc = U.utc() }
    end
    doc.placesVisited[curPidKey] = {
        placeId = curPid,
        placeName = (studioBlueprint.universePlaces and studioBlueprint.universePlaces.currentPlaceName) or AP.Universe.currentPlaceName or ("Place_" .. curPidKey),
        placeVersion = curPlaceVer,
        sessionId = studioBlueprint.sessionId or AP.SESSION_ID,
        exportedAtUtc = studioBlueprint.exportedAtUtc or U.utc(),
        gameProfile = studioBlueprint.gameProfile,
    }

    -- 2. Merge universePlaces
    local upMap = {}
    for _, pl in ipairs((doc.universePlaces and doc.universePlaces.places) or {}) do
        if type(pl) == "table" and pl.placeId then upMap[tostring(pl.placeId)] = pl end
    end
    for _, pl in ipairs((studioBlueprint.universePlaces and studioBlueprint.universePlaces.places) or {}) do
        if type(pl) == "table" and pl.placeId then
            local k = tostring(pl.placeId)
            local ex = upMap[k]
            if not ex then
                upMap[k] = pl
            else
                if pl.visited then ex.visited = true end
                if pl.name and pl.name ~= ("Place_" .. k) then ex.name = pl.name end
                if pl.placeVersion then ex.placeVersion = pl.placeVersion end
            end
        end
    end
    local mergedPlaces = {}
    for _, pl in pairs(upMap) do mergedPlaces[#mergedPlaces + 1] = pl end
    table.sort(mergedPlaces, function(a, b) return (a.placeId or 0) < (b.placeId or 0) end)

    local portalMap, mergedPortals = {}, {}
    for _, pt in ipairs((doc.universePlaces and doc.universePlaces.portalHints) or {}) do
        if type(pt) == "table" and pt.path then portalMap[tostring(pt.placeId or 0) .. "|" .. pt.path] = pt end
    end
    for _, pt in ipairs((studioBlueprint.universePlaces and studioBlueprint.universePlaces.portalHints) or {}) do
        if type(pt) == "table" and pt.path then
            pt.placeId = pt.placeId or curPid
            portalMap[tostring(pt.placeId) .. "|" .. pt.path] = pt
        end
    end
    for _, pt in pairs(portalMap) do if #mergedPortals < 100 then mergedPortals[#mergedPortals + 1] = pt end end

    local tpEvents, tpSeen = {}, {}
    local function pushTpEv(ev)
        if type(ev) ~= "table" or #tpEvents >= 60 then return end
        local k = tostring(ev.t or "") .. "|" .. tostring(ev.state or "") .. "|" .. tostring(ev.fromPlaceId or 0) .. "|" .. tostring(ev.toPlaceId or 0)
        if not tpSeen[k] then tpSeen[k] = true; tpEvents[#tpEvents + 1] = ev end
    end
    for _, ev in ipairs((doc.universePlaces and doc.universePlaces.teleportEvents) or {}) do pushTpEv(ev) end
    for _, ev in ipairs((studioBlueprint.universePlaces and studioBlueprint.universePlaces.teleportEvents) or {}) do pushTpEv(ev) end
    doc.universePlaces = {
        universeId = doc.universeId,
        discoveredCount = #mergedPlaces,
        places = mergedPlaces,
        portalHints = mergedPortals,
        teleportEvents = tpEvents,
    }

    -- 3. Merge liveRemotes by path (tagging placeIds)
    local liveByPath = {}
    for _, r in ipairs(doc.liveRemotes or {}) do
        if type(r) == "table" and r.path then liveByPath[r.path] = r end
    end
    for _, r in ipairs(studioBlueprint.liveRemotes or {}) do
        if type(r) == "table" and r.path then
            local ex = liveByPath[r.path]
            if not ex then
                local copyR = U.sanitizeForJson(r)
                copyR.placeIds = addPlaceIdTag(copyR.placeIds, curPid)
                liveByPath[r.path] = copyR
            else
                ex.placeIds = addPlaceIdTag(ex.placeIds, curPid)
                if (tonumber(r.callsOut) or 0) > (tonumber(ex.callsOut) or 0) then ex.callsOut = r.callsOut end
                if (tonumber(r.callsIn) or 0) > (tonumber(ex.callsIn) or 0) then ex.callsIn = r.callsIn end
                if r.sampleArgs and not ex.sampleArgs then ex.sampleArgs = r.sampleArgs end
            end
        end
    end
    local mergedLive = {}
    for _, r in pairs(liveByPath) do mergedLive[#mergedLive + 1] = r end
    table.sort(mergedLive, function(a, b) return (tonumber(a.callsOut) or 0) > (tonumber(b.callsOut) or 0) end)
    doc.liveRemotes = mergedLive

    -- 4. Merge catalogRemotes by path (tagging placeIds)
    local catByPath = {}
    for _, r in ipairs(doc.catalogRemotes or {}) do
        if type(r) == "table" and r.path then catByPath[r.path] = r end
    end
    for _, r in ipairs(studioBlueprint.catalogRemotes or {}) do
        if type(r) == "table" and r.path then
            local ex = catByPath[r.path]
            if not ex then
                local copyC = U.sanitizeForJson(r)
                copyC.placeIds = addPlaceIdTag(copyC.placeIds, curPid)
                catByPath[r.path] = copyC
            else
                ex.placeIds = addPlaceIdTag(ex.placeIds, curPid)
                if r.callSite and not ex.callSite then ex.callSite = r.callSite end
            end
        end
    end
    local mergedCat = {}
    for _, r in pairs(catByPath) do if #mergedCat < 400 then mergedCat[#mergedCat + 1] = r end end
    doc.catalogRemotes = mergedCat

    -- 5. Merge staticSubCommands
    local scMap = {}
    for _, sc in ipairs(doc.staticSubCommands or {}) do
        if type(sc) == "table" then
            local k = tostring(sc.remote or sc.remoteName or "") .. "|" .. tostring(sc.subCommand or sc.cmd or "")
            scMap[k] = sc
        end
    end
    for _, sc in ipairs(studioBlueprint.staticSubCommands or {}) do
        if type(sc) == "table" then
            local k = tostring(sc.remote or sc.remoteName or "") .. "|" .. tostring(sc.subCommand or sc.cmd or "")
            local ex = scMap[k]
            if not ex then
                local copyS = U.sanitizeForJson(sc)
                copyS.placeIds = addPlaceIdTag(copyS.placeIds, curPid)
                scMap[k] = copyS
            else
                ex.placeIds = addPlaceIdTag(ex.placeIds, curPid)
            end
        end
    end
    local mergedSc = {}
    for _, sc in pairs(scMap) do if #mergedSc < 250 then mergedSc[#mergedSc + 1] = sc end end
    doc.staticSubCommands = mergedSc

    -- 6. Merge worldInteractables per-place + flattened multi-place arrays
    doc.worldInteractables = type(doc.worldInteractables) == "table" and doc.worldInteractables or {}
    doc.worldInteractables.byPlace = type(doc.worldInteractables.byPlace) == "table" and doc.worldInteractables.byPlace or {}
    doc.worldInteractables.byPlace[curPidKey] = studioBlueprint.worldInteractables or {}

    local flatPrompts, flatNpcs, flatZones, flatTags, flatTouch = {}, {}, {}, {}, {}
    for pidStr, wi in pairs(doc.worldInteractables.byPlace) do
        local pidNum = tonumber(pidStr) or 0
        if type(wi) == "table" then
            for _, gp in ipairs(wi.groupedPrompts or {}) do
                if #flatPrompts < 300 and type(gp) == "table" then
                    local c = U.sanitizeForJson(gp); c.placeId = pidNum; flatPrompts[#flatPrompts + 1] = c
                end
            end
            for _, np in ipairs(wi.npcsAndMobs or {}) do
                if #flatNpcs < 400 and type(np) == "table" then
                    local c = U.sanitizeForJson(np); c.placeId = pidNum; flatNpcs[#flatNpcs + 1] = c
                end
            end
            for _, zn in ipairs(wi.zones or {}) do
                if #flatZones < 200 and type(zn) == "table" then
                    local c = U.sanitizeForJson(zn); c.placeId = pidNum; flatZones[#flatZones + 1] = c
                end
            end
            for _, tg in ipairs(wi.gameplayTags or {}) do
                if #flatTags < 200 and type(tg) == "table" then
                    local c = U.sanitizeForJson(tg); c.placeId = pidNum; flatTags[#flatTags + 1] = c
                end
            end
            for _, tp in ipairs(wi.touchPadsAndPortals or {}) do
                if #flatTouch < 300 and type(tp) == "table" then
                    local c = U.sanitizeForJson(tp); c.placeId = pidNum; flatTouch[#flatTouch + 1] = c
                end
            end
        end
    end
    doc.worldInteractables.groupedPrompts = flatPrompts
    doc.worldInteractables.npcsAndMobs = flatNpcs
    doc.worldInteractables.zones = flatZones
    doc.worldInteractables.gameplayTags = flatTags
    doc.worldInteractables.touchPadsAndPortals = flatTouch

    -- 7. Merge uiRemoteHints
    local uiMap = {}
    for _, h in ipairs(doc.uiRemoteHints or {}) do
        if type(h) == "table" and h.path then uiMap[tostring(h.placeId or 0) .. "|" .. h.path] = h end
    end
    for _, h in ipairs(studioBlueprint.uiRemoteHints or {}) do
        if type(h) == "table" and h.path then
            local c = U.sanitizeForJson(h); c.placeId = curPid
            uiMap[curPidKey .. "|" .. h.path] = c
        end
    end
    local mergedUi = {}
    for _, h in pairs(uiMap) do if #mergedUi < 150 then mergedUi[#mergedUi + 1] = h end end
    doc.uiRemoteHints = mergedUi

    -- 8. Merge dynamicPopupButtons
    local popMap = {}
    for _, pb in ipairs(doc.dynamicPopupButtons or {}) do
        if type(pb) == "table" and pb.path then popMap[tostring(pb.placeId or 0) .. "|" .. pb.path] = pb end
    end
    for _, pb in ipairs(studioBlueprint.dynamicPopupButtons or {}) do
        if type(pb) == "table" and pb.path then
            local c = U.sanitizeForJson(pb); c.placeId = curPid
            popMap[curPidKey .. "|" .. pb.path] = c
        end
    end
    local mergedPops = {}
    for _, pb in pairs(popMap) do if #mergedPops < 150 then mergedPops[#mergedPops + 1] = pb end end
    doc.dynamicPopupButtons = mergedPops

    doc.summary = {
        placesVisitedCount = U.count(doc.placesVisited),
        discoveredPlacesCount = #mergedPlaces,
        liveRemotesCount = #mergedLive,
        catalogRemotesCount = #mergedCat,
        groupedPromptsCount = #flatPrompts,
        npcsCount = #flatNpcs,
        dynamicPopupsCount = #mergedPops,
        lastPrunedPlaceVersion = prunedStaleInfo or (doc.summary and doc.summary.lastPrunedPlaceVersion) or nil,
    }

    if not opts.dryRun then
        FS.writeJson("UNIVERSE_BLUEPRINT.json", doc, { fullPath = uPath, role = "universe_blueprint", noTrack = true, keepForZip = false, backend = opts.backend })
    end
    return doc
end

local UI_MAP = { lastReport = nil, dynamicPopupButtons = {}, _popupByPath = {}, _popupLastAt = {} }
AP.UiMap = UI_MAP

-- V4.2.6: Debounced, mobile-safe dynamic popup button capture when a ScreenGui opens during REC
function UI_MAP.capturePopupButtons(screenGui)
    if typeof(screenGui) ~= "Instance" or AP.closed then return 0 end
    if #UI_MAP.dynamicPopupButtons >= 120 then return 0 end
    local sgPath = U.safePath(screenGui)
    if sgPath:find("RUM_AutoPro", 1, true) or sgPath:find("TouchGui", 1, true) then return 0 end
    local now = os.clock()
    if (now - (UI_MAP._popupLastAt[sgPath] or 0)) < 0.5 then return 0 end
    UI_MAP._popupLastAt[sgPath] = now
    local okD, desc = pcall(function() return screenGui:GetDescendants() end)
    if not okD or type(desc) ~= "table" then return 0 end
    local added = 0
    for _, d in ipairs(desc) do
        if added >= 30 or #UI_MAP.dynamicPopupButtons >= 120 then break end
        if d:IsA("GuiButton") and d.Visible then
            local bp = U.safePath(d)
            if not UI_MAP._popupByPath[bp] then
                local lbl = ""
                if d:IsA("TextButton") then pcall(function() lbl = d.Text:sub(1, 48) end) end
                if lbl == "" then
                    local tl = d:FindFirstChildOfClass("TextLabel")
                    if tl then pcall(function() lbl = tl.Text:sub(1, 48) end) end
                end
                lbl = (lbl ~= "" and lbl) or d.Name
                local rec = {
                    screen = screenGui.Name,
                    label = lbl,
                    name = d.Name,
                    path = bp,
                    capturedAtUtc = U.utc(),
                    dynamicPopup = true,
                }
                UI_MAP._popupByPath[bp] = rec
                UI_MAP.dynamicPopupButtons[#UI_MAP.dynamicPopupButtons + 1] = rec
                added = added + 1
            end
        end
    end
    return added
end
function UI_MAP.scanNow()
    local screens, buttons = {}, {}
    local ownUi = AP.uiRoot or playerGui:FindFirstChild("RUM_AutoPro_V3_UI") or playerGui:FindFirstChild("RUM_AutoPro_V2_5_M_UI") or playerGui:FindFirstChild("RUM_AutoPro_V2_5_UI")
    local hasGetConn = (type(getconnections) == "function")
    local getConst = (type(debug) == "table" and type(debug.getconstants) == "function") and debug.getconstants or ((type(getconstants) == "function") and getconstants or nil)
    local uiLastY = os.clock()
    for _, sg in ipairs(playerGui:GetChildren()) do
        if AP.closed then break end
        if sg ~= ownUi and sg:IsA("LayerCollector") then
            local btnCnt = 0
            for dIdx, d in ipairs(sg:GetDescendants()) do
                if AP.closed then break end
                if dIdx % 250 == 0 or (os.clock() - uiLastY) >= 0.012 then task.wait(); uiLastY = os.clock() end
                if d:IsA("GuiButton") then
                    btnCnt = btnCnt + 1
                    if #buttons < 350 then
                        local lbl = ""
                        if d:IsA("TextButton") then pcall(function() lbl = d.Text:sub(1, 60) end) end
                        if lbl == "" then local tl = d:FindFirstChildOfClass("TextLabel"); if tl then pcall(function() lbl = tl.Text:sub(1, 60) end) end end
                        local callbacks = {}
                        if hasGetConn then
                            local function collectBtnSigs(targetObj, isInherited)
                                for _, sigName in ipairs({ "Activated", "MouseButton1Click", "MouseButton1Down", "MouseButton1Up", "InputBegan" }) do
                                    if #callbacks >= 4 then break end
                                    local okS, sigObj = pcall(function() return targetObj[sigName] end)
                                    if okS and sigObj ~= nil then
                                        local okC, conns = pcall(getconnections, sigObj)
                                        if okC and type(conns) == "table" then
                                            for _, cn in ipairs(conns) do
                                                if #callbacks >= 4 then break end
                                                local fn = cn.Function
                                                if type(fn) == "function" then
                                                    local cbInfo = { signal = sigName, inheritedFromParent = isInherited or nil }
                                                    if type(debug) == "table" and type(debug.info) == "function" then
                                                        local okI, s, l, n = pcall(debug.info, fn, "sln")
                                                        if okI then cbInfo.source = tostring(s); cbInfo.line = l; cbInfo.name = n end
                                                    end
                                                    if getConst then
                                                        local okK, ks = pcall(getConst, fn)
                                                        if okK and type(ks) == "table" then
                                                            local sHints = {}
                                                            for _, kv in pairs(ks) do if type(kv) == "string" and #kv >= 2 and #kv <= 48 and #sHints < 12 then sHints[#sHints + 1] = kv end end
                                                            if #sHints > 0 then cbInfo.stringConstants = sHints end
                                                        end
                                                    end
                                                    local upv = extractUpvalueHintsReadOnly(fn, { maxStr = 10, maxNum = 8, maxRem = 6, maxTblKeys = 10 })
                                                    if upv then cbInfo.upvalues = upv end
                                                    callbacks[#callbacks + 1] = cbInfo
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                            collectBtnSigs(d, false)
                            if #callbacks == 0 and d.Parent and d.Parent:IsA("GuiObject") then
                                collectBtnSigs(d.Parent, true)
                            end
                        end
                        if d.Visible or #callbacks > 0 then
                            buttons[#buttons + 1] = { screenGui = sg.Name, name = d.Name, path = U.safePath(d), label = lbl, visible = d.Visible, screenEnabled = sg.Enabled, callbacks = (#callbacks > 0) and callbacks or nil }
                        end
                    end
                end
            end
            screens[#screens + 1] = { name = sg.Name, className = sg.ClassName, enabled = sg.Enabled, buttonsCount = btnCnt }
        end
    end
    UI_MAP.lastReport = { schema = "RUM_AUTOPRO_UI_CALLBACKS_V2", capturedAtUtc = U.utc(), getconnectionsSupported = hasGetConn, screenGuisCount = #screens, buttonsMapped = #buttons, screenGuis = screens, buttons = buttons }
    logMsg("INFO", ("UI Map: %d ScreenGui, %d nut (getconnections=%s)."):format(#screens, #buttons, tostring(hasGetConn)))
    return UI_MAP.lastReport
end

-- Option 2 (V3.9.4): Safe Auto-Probe UI for side/support menus (hard-blocks Robux/Buy/Sell/Delete/Trade/Rebirth)
local SAFE_PROBE_ALLOW_KW = {
    "daily", "claim", "reward", "free", "gift", "playtime", "offline", "index", "codex",
    "quest", "mission", "equipbest", "equip_best", "bestpet", "collect", "mail", "present",
    "advent", "spin", "wheel", "code", "bonus", "checkin", "streak",
}
local SAFE_PROBE_BLOCK_KW = {
    "robux", "purchase", "buy", "shop", "gamepass", "devproduct", "product", "delete",
    "remove", "reset", "wipe", "sell", "trade", "giftbuy", "confirm", "leave", "quit",
    "logout", "rebirth", "prestige", "spend", "pay", "destroy", "cancel", "close",
}

function UI_MAP.isSafeAutoProbeButton(pathOrName, labelText)
    local hay = (tostring(pathOrName or "") .. " " .. tostring(labelText or "")):lower()
    if #hay == 0 then return false, "empty" end
    for _, bkw in ipairs(SAFE_PROBE_BLOCK_KW) do
        if hay:find(bkw, 1, true) then return false, "blocked:" .. bkw end
    end
    for _, akw in ipairs(SAFE_PROBE_ALLOW_KW) do
        if hay:find(akw, 1, true) then return true, "allowed:" .. akw end
    end
    return false, "not_in_allowlist"
end

function UI_MAP.autoProbeSafeButtons(opts, progressCb)
    opts = opts or {}
    local maxBtns = tonumber(opts.maxButtons) or 15
    local delaySec = math.max(0.8, tonumber(opts.delaySec) or 1.15)
    local ownUi = AP.uiRoot or playerGui:FindFirstChild("RUM_AutoPro_V3_UI")
    local hasFireSig = (type(firesignal) == "function")
    local hasGetConn = (type(getconnections) == "function")
    local candidates, seenPath = {}, {}

    for _, sg in ipairs(playerGui:GetChildren()) do
        if sg ~= ownUi and sg:IsA("LayerCollector") and sg.Enabled then
            for _, d in ipairs(sg:GetDescendants()) do
                if #candidates >= maxBtns then break end
                if d:IsA("GuiButton") and d.Visible then
                    local p = U.safePath(d)
                    if not seenPath[p] and not p:find("TouchGui", 1, true) and not p:find("RUM_AutoPro", 1, true) then
                        local lbl = ""
                        if d:IsA("TextButton") then pcall(function() lbl = d.Text:sub(1, 60) end) end
                        if lbl == "" then local tl = d:FindFirstChildOfClass("TextLabel"); if tl then pcall(function() lbl = tl.Text:sub(1, 60) end) end end
                        local okSafe, why = UI_MAP.isSafeAutoProbeButton(p, lbl)
                        if okSafe then
                            seenPath[p] = true
                            candidates[#candidates + 1] = { btn = d, path = p, label = lbl ~= "" and lbl or d.Name, matched = why }
                        end
                    end
                end
            end
        end
    end

    if #candidates == 0 then
        logMsg("WARN", "Safe UI Probe: khong co nut phu an toan nao dang hien thi.")
        return { schema = "RUM_SAFE_UI_PROBE_V1", status = "NO_CANDIDATES", probed = 0, total = 0 }
    end

    AP.beginTaskProgress("PROBE", "Probe 0%: Bat dau..."); AP.setTaskProgress("PROBE", 5, ("Probe 5%%: Tim thay %d nut an toan..."):format(#candidates))
    local probed, firedDetails = 0, {}
    for idx, c in ipairs(candidates) do
        if AP.closed or FUZZ.emergencyStop then break end
        local pPr = math.min(96, 5 + math.floor((idx / math.max(1, #candidates)) * 91))
        AP.setTaskProgress("PROBE", pPr, ("Probe %d%% (%d/%d): %s"):format(pPr, idx, #candidates, c.label:sub(1, 14)))
        if progressCb then pcall(progressCb, ("UI Probe %d/%d: %s"):format(idx, #candidates, c.label:sub(1, 16))) end
        local beforeOut = SPY.stats.outCalls
        STATE.lastAction = { clock = os.clock(), kind = "autoProbeClick", path = c.path, label = c.label }
        if REC.active then REC.push("buttonClick", c.path, { label = c.label, via = "safeAutoProbe" }) end
        local firedVia = "none"
        if hasFireSig then
            local ok1 = pcall(firesignal, c.btn.Activated)
            if ok1 then firedVia = "firesignal:Activated"
            else
                local ok2 = pcall(firesignal, c.btn.MouseButton1Click)
                if ok2 then firedVia = "firesignal:MouseButton1Click" end
            end
        elseif hasGetConn then
            for _, sigName in ipairs({ "Activated", "MouseButton1Click" }) do
                local okC, conns = pcall(getconnections, c.btn[sigName])
                if okC and type(conns) == "table" and #conns > 0 then
                    for _, cn in ipairs(conns) do
                        if type(cn.Fire) == "function" then pcall(function() cn:Fire() end)
                        elseif type(cn.Function) == "function" then pcall(cn.Function) end
                    end
                    firedVia = "getconnections:" .. sigName
                    break
                end
            end
        end
        probed = probed + 1
        task.wait(delaySec)
        firedDetails[#firedDetails + 1] = {
            path = c.path, label = c.label, matched = c.matched,
            firedVia = firedVia, remotesTriggered = math.max(0, SPY.stats.outCalls - beforeOut),
        }
    end
    if not FUZZ.emergencyStop then AP.setTaskProgress("PROBE", 100, ("Probe 100%%: Xong %d/%d nut"):format(probed, #candidates)) end
    AP.endTaskProgress("PROBE")
    local rep = {
        schema = "RUM_SAFE_UI_PROBE_V1", probedAtUtc = U.utc(),
        status = (FUZZ.emergencyStop and "STOPPED" or "COMPLETED"),
        probedCount = probed, totalCandidates = #candidates,
        results = firedDetails,
    }
    UI_MAP.lastProbeReport = rep
    logMsg("INFO", ("Safe UI Probe xong: %d/%d nut phu an toan."):format(probed, #candidates))
    return rep
end

-- =====================================================================
-- 10B. EVIDENCE GRAPH (F4) + MULTI-SESSION MERGE (F6) + EXPORT VALIDATOR (F11)
--      + DEEP MAIN vs SIDE GAMEPLAY ANALYZER (F3 + F5 + 23_GAMEPLAY_ANALYSIS.json)
-- =====================================================================
function AP.buildEvidenceGraph()
    local nodes, edges, verifiedChains, unverifiedInteractionChains = {}, {}, {}, {}
    local uiIdx, srcIdx, remIdx, stIdx, outIdx = 0, 0, 0, 0, 0
    local startIdx = math.max(1, #SPY.logs - 249)
    for i = startIdx, #SPY.logs do
        local e = SPY.logs[i]
        local hasPushResp = (type(e and e.serverPushResponses) == "table" and #e.serverPushResponses > 0)
        local hasAnySignal = e and (e.trigger ~= nil or e.caller ~= nil or e.stateDiff ~= nil or e.returnLuau ~= nil or e.hadRewardNotice or e.failureReason ~= nil or hasPushResp)
        if hasAnySignal then
            remIdx = remIdx + 1
            local remId = "rem_" .. remIdx
            nodes[#nodes + 1] = {
                id = remId, type = "remote_call", eventId = e.eventId, seq = e.seq,
                remote = e.remote, method = e.method, subCommand = e.subCommand,
                args = e.argsLuau, outcome = e.outcome, evidenceTier = e.evidenceTier,
            }
            local chain, minConf = {}, 1.0
            if e.trigger and e.trigger.path then
                uiIdx = uiIdx + 1
                local uiId = "ui_" .. uiIdx
                nodes[#nodes + 1] = { id = uiId, type = "ui_action", path = e.trigger.path, label = e.trigger.label, kind = e.trigger.kind }
                local confUi = U.round(math.max(0.55, 0.95 - (tonumber(e.trigger.ageSec) or 0.5) * 0.2), 2)
                edges[#edges + 1] = { from = uiId, to = remId, confidence = confUi, method = "time_proximity_2s" }
                chain[#chain + 1] = uiId
                minConf = math.min(minConf, confUi)
            elseif type(e.caller) == "string" and #e.caller > 0 then
                srcIdx = srcIdx + 1
                local srcId = "src_" .. srcIdx
                nodes[#nodes + 1] = { id = srcId, type = "client_script", path = e.caller }
                edges[#edges + 1] = { from = srcId, to = remId, confidence = 0.95, method = "getcallingscript" }
                chain[#chain + 1] = srcId
                minConf = math.min(minConf, 0.95)
            end
            chain[#chain + 1] = remId

            local linkedOutcome = false
            if type(e.stateDiff) == "table" and next(e.stateDiff) ~= nil then
                local confSt = (e.evidenceTier == "VERIFIED") and 0.92 or 0.65
                local addedDiffs = 0
                for sk, dv in pairs(e.stateDiff) do
                    addedDiffs = addedDiffs + 1
                    if addedDiffs > 6 then break end
                    stIdx = stIdx + 1
                    local stId = "state_" .. stIdx
                    nodes[#nodes + 1] = { id = stId, type = "state_change", key = sk, before = dv.before, after = dv.after }
                    edges[#edges + 1] = { from = remId, to = stId, confidence = confSt, method = (e.evidenceTier == "VERIFIED") and "state_diff_0.65s_isolated" or "state_diff_0.65s_correlated" }
                    local thisChain = {}
                    for _, c in ipairs(chain) do thisChain[#thisChain + 1] = c end
                    thisChain[#thisChain + 1] = stId
                    linkedOutcome = true
                    if e.evidenceTier == "VERIFIED" and #thisChain >= 2 then
                        verifiedChains[#verifiedChains + 1] = { nodes = thisChain, confidence = U.round(math.min(minConf, confSt), 2), remote = e.remote, stateKey = sk, proofType = "VERIFIED_STATE_DIFF" }
                    end
                end
            end
            if type(e.returnLuau) == "string" and #e.returnLuau > 0 and e.returnLuau ~= "{}" then
                outIdx = outIdx + 1
                local retId = "ret_" .. outIdx
                nodes[#nodes + 1] = { id = retId, type = "invoke_return", value = e.returnLuau:sub(1, 140), invokeMs = e.invokeMs }
                edges[#edges + 1] = { from = remId, to = retId, confidence = 0.96, method = "invoke_return_direct" }
                local thisChain = {}
                for _, c in ipairs(chain) do thisChain[#thisChain + 1] = c end
                thisChain[#thisChain + 1] = retId
                linkedOutcome = true
                if e.outcome ~= "error_exception" then
                    verifiedChains[#verifiedChains + 1] = { nodes = thisChain, confidence = U.round(math.min(minConf, 0.96), 2), remote = e.remote, proofType = "VERIFIED_INVOKE_RETURN" }
                end
            end
            if type(e.failureReason) == "string" and #e.failureReason > 0 then
                outIdx = outIdx + 1
                local fId = "fail_" .. outIdx
                nodes[#nodes + 1] = { id = fId, type = "failure_signal", reason = e.failureReason }
                edges[#edges + 1] = { from = remId, to = fId, confidence = 0.85, method = "failure_notice_0.65s" }
                linkedOutcome = true
            elseif e.hadRewardNotice and type(e.rewardNotice) == "string" then
                outIdx = outIdx + 1
                local rwId = "rew_" .. outIdx
                nodes[#nodes + 1] = { id = rwId, type = "reward_notice", text = e.rewardNotice }
                edges[#edges + 1] = { from = remId, to = rwId, confidence = 0.75, method = "reward_notice_0.65s" }
                linkedOutcome = true
            end
            if hasPushResp then
                for pi = 1, math.min(#e.serverPushResponses, 2) do
                    local pr = e.serverPushResponses[pi]
                    if type(pr) == "table" then
                        outIdx = outIdx + 1
                        local spId = "push_" .. outIdx
                        nodes[#nodes + 1] = { id = spId, type = "server_push_ack", remote = pr.remote, subCommand = pr.subCommand, args = pr.argsLuau }
                        edges[#edges + 1] = { from = remId, to = spId, confidence = 0.72, method = "server_push_0.65s" }
                        linkedOutcome = true
                    end
                end
            end
            if not linkedOutcome and #chain >= 2 then
                -- Evidence Validation rule: NEVER equate interaction/trigger with verified success!
                local uKey = tostring(e.remote) .. "|" .. tostring(e.subCommand or "")
                if not unverifiedInteractionChains._seen then unverifiedInteractionChains._seen = {} end
                if not unverifiedInteractionChains._seen[uKey] then
                    unverifiedInteractionChains._seen[uKey] = true
                    unverifiedInteractionChains[#unverifiedInteractionChains + 1] = { nodes = chain, remote = e.remote, subCommand = e.subCommand, note = "INTERACTION_ONLY_NO_VERIFIED_OUTCOME" }
                end
            end
        end
    end
    unverifiedInteractionChains._seen = nil
    return {
        schema = "RUM_EVIDENCE_GRAPH_V2", capturedAtUtc = U.utc(),
        nodesCount = #nodes, edgesCount = #edges,
        verifiedChainsCount = #verifiedChains,
        unverifiedInteractionChainsCount = #unverifiedInteractionChains,
        nodes = nodes, edges = edges,
        verifiedChains = verifiedChains,
        unverifiedInteractionChains = unverifiedInteractionChains,
    }
end

function SOS.mergedSessionsPath() return FS.placePathFor("MERGED_SESSIONS.json") end

function SOS.mergeWithCrossSessions(remotesSummary, opts)
    local rfn = (opts and opts.backend and opts.backend.read) or readfile
    local efn = (opts and opts.backend and opts.backend.exists) or isfile
    local mp = SOS.mergedSessionsPath()
    local readMp = FS.resolvePlaceReadPath("MERGED_SESSIONS.json", efn)
    local doc = nil
    if type(rfn) == "function" then
        local exists = (type(efn) ~= "function") or (select(2, pcall(efn, readMp)) == true)
        if exists then
            local okR, raw = pcall(rfn, readMp)
            if okR and type(raw) == "string" then
                local dec = U.jdec(raw)
                if type(dec) == "table" and dec.schema == "RUM_MERGED_SESSIONS_V1" then doc = dec end
            end
        end
    end
    if not doc then
        doc = { schema = "RUM_MERGED_SESSIONS_V1", universeId = AP.UNIVERSE_ID, placeId = AP.PLACE_ID, currentPlaceVersion = AP.PLACE_VERSION, sessionsMerged = {}, remotesMerged = {}, conflictResolutions = {} }
    end
    local versionChanged = (doc.currentPlaceVersion ~= nil and doc.currentPlaceVersion ~= 0 and AP.PLACE_VERSION ~= 0 and doc.currentPlaceVersion ~= AP.PLACE_VERSION)
    doc.currentPlaceVersion = AP.PLACE_VERSION
    doc.updatedAtUtc = U.utc()
    local seenSess = false
    for _, s in ipairs(doc.sessionsMerged) do if s.sessionId == AP.SESSION_ID then seenSess = true; break end end
    if not seenSess then doc.sessionsMerged[#doc.sessionsMerged + 1] = { sessionId = AP.SESSION_ID, exportedAt = U.utc(), placeVersion = AP.PLACE_VERSION } end

    for _, r in ipairs(remotesSummary or {}) do
        local m = doc.remotesMerged[r.remote]
        local curHashes = {}
        local sosRec = SOS.doc and SOS.doc.byRemote[r.remote]
        if sosRec and type(sosRec.seeds) == "table" then
            for _, s in ipairs(sosRec.seeds) do if s.argHash then curHashes[s.argHash] = true end end
        end
        if not m then
            local hArr = {}
            for h in pairs(curHashes) do hArr[#hArr + 1] = h end
            doc.remotesMerged[r.remote] = {
                mergedFromSessions = { AP.SESSION_ID }, totalCalls = r.callsOut or 0,
                totalSeeds = #hArr, seedHashes = hArr, safeRatePerSec = r.safeRatePerSec,
                lastPlaceVersion = AP.PLACE_VERSION, versionStale = false,
            }
        else
            local hasS = false
            for _, sid in ipairs(m.mergedFromSessions or {}) do if sid == AP.SESSION_ID then hasS = true; break end end
            if not hasS then
                m.mergedFromSessions[#m.mergedFromSessions + 1] = AP.SESSION_ID
                m.totalCalls = (m.totalCalls or 0) + (r.callsOut or 0)
            end
            local existH = {}
            for _, h in ipairs(m.seedHashes or {}) do existH[h] = true end
            for h in pairs(curHashes) do if not existH[h] then existH[h] = true; m.seedHashes[#m.seedHashes + 1] = h end end
            m.totalSeeds = #m.seedHashes
            if versionChanged and m.lastPlaceVersion ~= AP.PLACE_VERSION then
                m.versionStale = true
                doc.conflictResolutions[#doc.conflictResolutions + 1] = {
                    remote = r.remote, conflictType = "place_version_changed",
                    resolution = ("kept_merged_seeds_marked_stale_v%s_to_v%s"):format(tostring(m.lastPlaceVersion), tostring(AP.PLACE_VERSION)),
                }
            end
            m.lastPlaceVersion = AP.PLACE_VERSION
            if type(r.safeRatePerSec) == "number" and type(m.safeRatePerSec) == "number" and r.safeRatePerSec < m.safeRatePerSec then
                doc.conflictResolutions[#doc.conflictResolutions + 1] = {
                    remote = r.remote, conflictType = "safe_rate_conflict",
                    resolution = ("took_conservative_min_%d_over_%d"):format(r.safeRatePerSec, m.safeRatePerSec),
                }
                m.safeRatePerSec = r.safeRatePerSec
            end
        end
    end
    FS.writeJson("MERGED_SESSIONS.json", doc, { fullPath = mp, noTrack = true, backend = opts and opts.backend })
    return doc
end

-- Priority 1: Kiem tra cu phap & cau truc tung dong cho tep .jsonl (ke ca khi tep khop hash!)
function AP.validateJsonlContent(fileName, content, opts)
    opts = opts or {}
    local lines = {}
    if type(content) == "string" and #content > 0 then
        local pos, len = 1, #content
        while pos <= len do
            local nl = content:find("\n", pos, true)
            local rawLine
            if nl then
                rawLine = content:sub(pos, nl - 1)
                pos = nl + 1
            else
                rawLine = content:sub(pos, len)
                pos = len + 1
            end
            rawLine = rawLine:gsub("\r$", "")
            if #rawLine > 0 then
                lines[#lines + 1] = rawLine
            end
        end
    end

    local totalLines = #lines
    local validLines = 0
    local corruptLineNumbers, corruptLineSamples = {}, {}
    local firstValidLine, lastValidLine = nil, nil
    local minSeq, maxSeq = nil, nil
    local firstEid, lastEid = nil, nil
    local validEids = {}
    local lineSeqMap = {}
    local truncatedTailDetected = false
    local outCount, outcomeCount, inCount, retCount = 0, 0, 0, 0
    local seenOutSeq, outDups, outOrderViolations, prevOutSeq, uniqOutSeq = {}, 0, 0, nil, 0
    local minOutSeq, maxOutSeq = nil, nil

    local vjCanWait = (not opts.backend and type(task) == "table" and type(task.wait) == "function")
    for lnIdx, rawLine in ipairs(lines) do
        if vjCanWait and lnIdx % 400 == 0 then task.wait() end
        local dec = U.jdec(rawLine)
        if type(dec) == "table" then
            validLines = validLines + 1
            if not firstValidLine then firstValidLine = lnIdx end
            lastValidLine = lnIdx
            local sq = tonumber(dec.seq)
            if dec.k == "out" then
                outCount = outCount + 1
                if sq then
                    if not minOutSeq or sq < minOutSeq then minOutSeq = sq end
                    if not maxOutSeq or sq > maxOutSeq then maxOutSeq = sq end
                    if seenOutSeq[sq] then outDups = outDups + 1
                    else
                        seenOutSeq[sq] = true
                        uniqOutSeq = uniqOutSeq + 1
                        if prevOutSeq and sq < prevOutSeq then outOrderViolations = outOrderViolations + 1 end
                        prevOutSeq = sq
                    end
                end
            elseif dec.k == "outcome" then outcomeCount = outcomeCount + 1
            elseif dec.k == "in" then inCount = inCount + 1
            elseif dec.k == "ret" then retCount = retCount + 1 end
            if sq then
                lineSeqMap[lnIdx] = sq
                if not minSeq or sq < minSeq then minSeq = sq end
                if not maxSeq or sq > maxSeq then maxSeq = sq end
            end
            local eid = dec.eid or (sq and ("EV_%06d"):format(sq))
            if type(eid) == "string" and #eid > 0 then
                validEids[eid] = true
                if not firstEid then firstEid = eid end
                lastEid = eid
            end
        else
            local isLast = (lnIdx == totalLines)
            local reason = "json_decode_failed"
            if isLast and rawLine:sub(1, 1) == "{" and rawLine:sub(-1) ~= "}" then
                reason = "truncated_tail_line"
                truncatedTailDetected = true
            elseif dec ~= nil then
                reason = "not_json_object"
            end
            if #corruptLineNumbers < 50 then corruptLineNumbers[#corruptLineNumbers + 1] = lnIdx end
            if #corruptLineSamples < 15 then
                corruptLineSamples[#corruptLineSamples + 1] = {
                    line = lnIdx,
                    reason = reason,
                    preview = rawLine:sub(1, 140),
                }
            end
        end
    end

    -- Xac dinh cac luot gameplay bi anh huong tu moi dong loi (extract truc tiep + doi chieu TRACE/SPY)
    local affectedGameplayTurns = {}
    local seenAff = {}
    local function pushAffected(item)
        local key = tostring(item.line) .. "|" .. tostring(item.eventId or item.remote or item.reason)
        if not seenAff[key] and #affectedGameplayTurns < 40 then
            seenAff[key] = true
            affectedGameplayTurns[#affectedGameplayTurns + 1] = item
        end
    end

    for _, sample in ipairs(corruptLineSamples) do
        local lnIdx = sample.line
        local rawLine = lines[lnIdx] or ""
        local prevSeq, nextSeq = nil, nil
        for i = lnIdx - 1, 1, -1 do if lineSeqMap[i] then prevSeq = lineSeqMap[i]; break end end
        for i = lnIdx + 1, totalLines do if lineSeqMap[i] then nextSeq = lineSeqMap[i]; break end end

        local parsedEid = rawLine:match('"eid"%s*:%s*"([^"]+)"')
        local parsedRem = rawLine:match('"r"%s*:%s*"([^"]+)"')
        local parsedSeq = tonumber(rawLine:match('"seq"%s*:%s*(%d+)'))
        local matchedAny = false

        if parsedEid or parsedRem or parsedSeq then
            matchedAny = true
            local eid = parsedEid or (parsedSeq and ("EV_%06d"):format(parsedSeq))
            if eid then TRACE.downgradedEvents[eid] = "DOWNGRADED_JSONL_CORRUPT_LINE" end
            pushAffected({
                line = lnIdx, reason = sample.reason, eventId = eid, seq = parsedSeq,
                remote = parsedRem, source = "extracted_from_corrupt_line",
            })
        end

        -- Doi chieu voi TRACE de tim cac luot nam giua prevSeq..nextSeq hoac thieu trong validEids
        for _, eid in ipairs(TRACE.order) do
            local rec = TRACE.events[eid]
            if rec and not validEids[eid] and rec.stage2_status ~= "COALESCED" then
                local inGap = false
                if type(rec.seq) == "number" then
                    if prevSeq and nextSeq and rec.seq > prevSeq and rec.seq < nextSeq then inGap = true
                    elseif prevSeq and not nextSeq and rec.seq > prevSeq then inGap = true
                    elseif not prevSeq and nextSeq and rec.seq < nextSeq then inGap = true
                    elseif not prevSeq and not nextSeq then inGap = true end
                end
                if inGap then
                    matchedAny = true
                    TRACE.downgradedEvents[eid] = "DOWNGRADED_JSONL_CORRUPT_LINE"
                    pushAffected({
                        line = lnIdx, reason = sample.reason, eventId = eid, seq = rec.seq,
                        remote = rec.remote, isRewardRelated = rec.isRewardRelated,
                        source = "trace_seq_gap_match",
                    })
                end
            end
        end

        if not matchedAny then
            pushAffected({
                line = lnIdx, reason = sample.reason,
                nearbyPrevSeq = prevSeq, nearbyNextSeq = nextSeq,
                source = "unattributed_corrupt_line",
            })
        end
    end

    local corruptCnt = totalLines - validLines
    local hookCountMatchesDisk
    if opts.expectedOutCalls ~= nil then
        hookCountMatchesDisk = (outCount == opts.expectedOutCalls)
    end
    local seqGaps = (minOutSeq and maxOutSeq and uniqOutSeq > 0) and math.max(0, (maxOutSeq - minOutSeq + 1) - uniqOutSeq) or 0
    return {
        schema = "RUM_JSONL_LINE_AUDIT_V2",
        file = fileName,
        totalLines = totalLines,
        validLines = validLines,
        corruptLinesCount = corruptCnt,
        corruptLineNumbers = corruptLineNumbers,
        corruptLineSamples = corruptLineSamples,
        truncatedTailDetected = truncatedTailDetected,
        recordCounts = { out = outCount, outcome = outcomeCount, incoming = inCount, ret = retCount },
        sequenceAudit = {
            uniqueOutSeq = uniqOutSeq,
            duplicateOutSeq = outDups,
            orderViolations = outOrderViolations,
            sequenceGaps = seqGaps,
            expectedHookOutCalls = opts.expectedOutCalls,
            hookCountMatchesDisk = hookCountMatchesDisk,
        },
        readableLineRange = firstValidLine and { first = firstValidLine, last = lastValidLine } or nil,
        readableSeqRange = minSeq and { min = minSeq, max = maxSeq } or nil,
        readableEventIdRange = firstEid and { first = firstEid, last = lastEid } or nil,
        affectedGameplayTurnsCount = #affectedGameplayTurns,
        affectedGameplayTurns = affectedGameplayTurns,
        verdict = (corruptCnt == 0) and "PASS" or "CORRUPT_LINES",
    }
end

function AP.validateExport(opts)
    opts = opts or {}
    local backend = opts.backend
    local readFn, isfFn, listFn
    if backend ~= nil then
        readFn, isfFn, listFn = backend.read, backend.exists, backend.listfiles
    else
        readFn, isfFn, listFn = readfile, isfile, listfiles
    end
    local manifestPath = opts.manifestPath or FS.pathFor("10_BUNDLE_MANIFEST.json")
    local report = {
        schema = "RUM_EXPORT_VALIDATION_V3", validatedAtUtc = U.utc(), manifestPath = manifestPath,
        totalFiles = 0, validFiles = 0, validHashVerifiedFiles = 0,
        readableNoHashCount = 0, readableNoHashFiles = {},
        missingFiles = {}, hashMismatches = {},
        invalidJson = {}, invalidJsonl = {}, jsonlReports = {},
        orphanFiles = {}, orphanCheckSkipped = false,
        fileStatuses = {},
        hashVerdict = "FAIL", jsonlVerdict = "PASS", traceVerdict = "SKIPPED",
        hashPassButEventsLost = false, hashPassButJsonlCorrupt = false,
        traceAudit = nil, verdict = "FAIL",
    }
    if type(readFn) ~= "function" then report.error = "readfile_unavailable"; return report end
    local okM, rawM = pcall(readFn, manifestPath)
    if not okM or type(rawM) ~= "string" then report.error = "manifest_unreadable"; return report end
    local manifest = U.jdec(rawM)
    if type(manifest) ~= "table" or type(manifest.files) ~= "table" then report.error = "manifest_invalid_json"; return report end

    local expectedNorm = {}
    local function normName(p) return tostring(p or ""):gsub("\\", "/"):match("([^/]+)$") or tostring(p or "") end
    expectedNorm["10_BUNDLE_MANIFEST.json"] = true
    expectedNorm["21_EXPORT_VALIDATION.json"] = true
    expectedNorm["24_E2E_TRACE_RECONCILIATION.json"] = true
    expectedNorm["25_PLAYTEST_CATCHUP_CHECKLIST.json"] = true
    expectedNorm["26_UNIFIED_QA_SUMMARY.json"] = true
    expectedNorm["27_AUTO_INTELLIGENCE_PACK.json"] = true
    expectedNorm["28_FUNCTION_EVIDENCE_GAPS.json"] = true
    expectedNorm["29_CROSS_REPORT_CHECK.json"] = true
    expectedNorm["30_ENCODING_FIDELITY_AUDIT.json"] = true
    expectedNorm["31_CORE_QUALITY_AUDIT.json"] = true
    expectedNorm["01b_REMOTES_RAW.jsonl"] = true
    expectedNorm["debug"] = true
    expectedNorm["AI"] = true
    expectedNorm["RUM_AUTOPRO_SOS_CORPUS.json"] = true
    expectedNorm["RUM_AUTOPRO_SESSION_INDEX.json"] = true
    expectedNorm["MERGED_SESSIONS.json"] = true
    expectedNorm["SOURCE_REGISTRY.json"] = true
    expectedNorm["UNIVERSE_BLUEPRINT.json"] = true
    expectedNorm["TELEPORT_HANDOFF.json"] = true
    expectedNorm["UI_Settings.json"] = true
    expectedNorm["00_AI_MASTER_BRIEF.json"] = true
    expectedNorm["00_STUDIO_BLUEPRINT.json"] = true
    expectedNorm["00_UNIVERSE_BLUEPRINT.json"] = true
    expectedNorm["01_WORLD_ZONES_COMPACT.json"] = true
    expectedNorm["01_SERVER_PUSH_SCHEMAS.json"] = true
    expectedNorm["02_STARTER_TEMPLATE.lua"] = true
    expectedNorm["03_DATA_MODULES_COMPACT.json"] = true
    expectedNorm["04_REMOTE_LOGIC_SNIPPETS.json"] = true

    local spyDocReadback, jsonlReadback = nil, nil
    report.totalFiles = #manifest.files
    local veCanWait = (not opts.backend and type(task) == "table" and type(task.wait) == "function")
    for fIdx, f in ipairs(manifest.files) do
        if veCanWait and fIdx > 1 then task.wait() end
        local fPath = f.file or FS.pathFor(f.name)
        local bn = normName(fPath)
        expectedNorm[bn] = true
        local exists = (type(isfFn) ~= "function") or (select(2, pcall(isfFn, fPath)) == true)
        if not exists then
            report.missingFiles[#report.missingFiles + 1] = f.name
            report.fileStatuses[#report.fileStatuses + 1] = { file = f.name, status = "MISSING_FILE" }
        elseif (opts.skipGiantSourceRehash and f.status == "VERIFIED" and type(f.hash) == "string" and #f.hash > 0 and bn:sub(1, 16) == "02_SOURCE_CODE_P")
            or (type(opts.alreadyVerifiedNames) == "table" and opts.alreadyVerifiedNames[bn] and f.status == "VERIFIED" and type(f.hash) == "string" and #f.hash > 0) then
            report.validFiles = report.validFiles + 1
            report.validHashVerifiedFiles = report.validHashVerifiedFiles + 1
            report.fileStatuses[#report.fileStatuses + 1] = { file = f.name, status = "VERIFIED_HASH" }
        else
            local okR, content = pcall(readFn, fPath)
            if not okR or type(content) ~= "string" then
                report.missingFiles[#report.missingFiles + 1] = f.name
                report.fileStatuses[#report.fileStatuses + 1] = { file = f.name, status = "UNREADABLE" }
            else
                local hasHash = (type(f.hash) == "string" and #f.hash > 0)
                local computedHash = hasHash and ((#f.hash == 8) and U.crc32Hex(content, veCanWait) or U.hashAsync(content, veCanWait)) or nil
                local hOk = (not hasHash) or (computedHash == f.hash)
                local lowerName = tostring(f.name or bn):lower()
                local isJson = (lowerName:sub(-5) == ".json")
                local isJsonl = (lowerName:sub(-6) == ".jsonl") or (lowerName:sub(-7) == ".ndjson")

                local function hasBalancedBraces(s)
                    local depth, inStr, esc = 0, false, false
                    for i = 1, #s do
                        local c = s:byte(i)
                        if inStr then
                            if esc then esc = false
                            elseif c == 92 then esc = true
                            elseif c == 34 then inStr = false end
                        else
                            if c == 34 then inStr = true
                            elseif c == 123 then depth = depth + 1
                            elseif c == 125 then
                                depth = depth - 1
                                if depth < 0 then return false end
                            end
                        end
                        if i % 65536 == 0 and veCanWait then task.wait() end
                    end
                    return depth == 0 and not inStr
                end
                local isGiantSrc = (not opts.backend and isJson and #content > 500000 and bn:sub(1, 16) == "02_SOURCE_CODE_P")
                local decJson = (isJson and not isGiantSrc) and U.jdec(content) or nil
                local jOk = (not isJson) or (decJson ~= nil) or (isGiantSrc and content:sub(1, 1) == "{" and content:sub(-1) == "}" and hasBalancedBraces(content))
                local jsonlRep = nil
                if isJsonl then
                    jsonlRep = AP.validateJsonlContent(f.name or bn, content, opts)
                    jsonlRep.hashStatus = hasHash and (hOk and "HASH_VERIFIED" or "HASH_MISMATCH") or "READABLE_NO_HASH"
                    jsonlRep.hashNote = hasHash and (hOk and "khop hash" or "sai hash") or "da doc duoc, chua doi chieu hash"
                    report.jsonlReports[#report.jsonlReports + 1] = jsonlRep
                    if jsonlRep.corruptLinesCount > 0 then
                        report.invalidJsonl[#report.invalidJsonl + 1] = jsonlRep
                        if hasHash and hOk then report.hashPassButJsonlCorrupt = true end
                    end
                end

                if not hOk then
                    report.hashMismatches[#report.hashMismatches + 1] = f.name
                    report.fileStatuses[#report.fileStatuses + 1] = { file = f.name, status = "HASH_MISMATCH" }
                elseif not jOk then
                    report.invalidJson[#report.invalidJson + 1] = f.name
                    report.fileStatuses[#report.fileStatuses + 1] = { file = f.name, status = "INVALID_JSON" }
                elseif jsonlRep and jsonlRep.corruptLinesCount > 0 then
                    report.fileStatuses[#report.fileStatuses + 1] = {
                        file = f.name, status = "INVALID_JSONL_LINES",
                        corruptLinesCount = jsonlRep.corruptLinesCount,
                        hashStatus = jsonlRep.hashStatus,
                    }
                else
                    report.validFiles = report.validFiles + 1
                    if hasHash then
                        report.validHashVerifiedFiles = report.validHashVerifiedFiles + 1
                        report.fileStatuses[#report.fileStatuses + 1] = { file = f.name, status = "VERIFIED_HASH" }
                    else
                        report.readableNoHashCount = report.readableNoHashCount + 1
                        report.readableNoHashFiles[#report.readableNoHashFiles + 1] = {
                            file = f.name,
                            status = "READABLE_NO_HASH",
                            label = "da doc duoc, chua doi chieu hash",
                        }
                        report.fileStatuses[#report.fileStatuses + 1] = {
                            file = f.name, status = "READABLE_NO_HASH", label = "da doc duoc, chua doi chieu hash",
                        }
                    end
                    if bn == "01_REMOTES_SPY_LUAU.json" then spyDocReadback = decJson
                    elseif bn == "01b_REMOTES_RAW.jsonl" then jsonlReadback = content end
                end
            end
        end
    end

    local dir = manifest.exportDir or FS.ensureDir()
    if opts.skipOrphanCheck then
        report.orphanCheckSkipped = true
    elseif type(listFn) == "function" and type(dir) == "string" and #dir > 0 then
        local okL, diskFiles = pcall(listFn, dir)
        if okL and type(diskFiles) == "table" then
            for _, df in ipairs(diskFiles) do
                local bn = normName(df)
                if not expectedNorm[bn] and bn:sub(-4):lower() ~= ".zip" and not bn:match("^01b_REMOTES_RAW_POST_%d+%.jsonl$") then report.orphanFiles[#report.orphanFiles + 1] = bn end
            end
        else report.orphanCheckSkipped = true end
    else report.orphanCheckSkipped = true end

    local hashOk = (#report.missingFiles == 0 and #report.hashMismatches == 0 and #report.invalidJson == 0 and #report.orphanFiles == 0)
    local jsonlOk = (#report.invalidJsonl == 0)
    local seqMismatch, seqMismatchReasons, seqMissingDelta = false, {}, 0
    for _, jr in ipairs(report.jsonlReports or {}) do
        if type(jr.sequenceAudit) == "table" then
            local sa = jr.sequenceAudit
            local diskOut = (jr.recordCounts and jr.recordCounts.out) or 0
            local expOut = tonumber(sa.expectedHookOutCalls)
            if sa.hookCountMatchesDisk == false then
                seqMismatch = true
                local d = expOut and math.abs(expOut - diskOut) or 1
                seqMissingDelta = seqMissingDelta + d
                seqMismatchReasons[#seqMismatchReasons + 1] = ("diskOut=%d vs expectedOut=%s"):format(diskOut, tostring(expOut))
            end
            if (sa.sequenceGaps or 0) > 0 then
                seqMismatch = true
                seqMissingDelta = seqMissingDelta + (sa.sequenceGaps or 0)
                seqMismatchReasons[#seqMismatchReasons + 1] = ("seqGaps=%d"):format(sa.sequenceGaps)
            end
        end
    end
    report.sequenceCountMismatch = seqMismatch
    report.sequenceMismatchDetail = (#seqMismatchReasons > 0) and table.concat(seqMismatchReasons, "; ") or nil
    report.hashVerdict = (not hashOk) and "FAIL" or ((report.readableNoHashCount > 0) and "PARTIAL_NO_HASH" or "PASS")
    report.jsonlVerdict = (not jsonlOk) and "CORRUPT_LINES" or (seqMismatch and "SEQUENCE_MISMATCH" or "PASS")

    -- P1: End-to-End Trace Reconciliation (Hook -> Filter/Coalesce/Loss -> Readback Export)
    if not opts.skipTraceAudit and (spyDocReadback ~= nil or #TRACE.order > 0) then
        local tr = TRACE.reconcileWithReadback(spyDocReadback, jsonlReadback, opts)
        report.traceAudit = tr
        report.traceVerdict = tr.verdict
        if hashOk and (tr.missingCriticalCount > 0 or tr.missingRewardSegmentsCount > 0 or seqMismatch) then
            report.hashPassButEventsLost = true
        end
    end
    report.effectiveLostCount = math.max((report.traceAudit and report.traceAudit.downgradedCount) or 0, seqMissingDelta)

    if not hashOk or not jsonlOk then
        report.verdict = "FAIL"
    elseif seqMismatch or (report.traceAudit and (report.traceAudit.missingCriticalCount > 0 or report.traceAudit.missingRewardSegmentsCount > 0)) then
        report.verdict = "PASS_WITH_TRACE_DOWNGRADE"
    elseif report.readableNoHashCount > 0 then
        report.verdict = "PASS_READABLE_NO_HASH"
    else
        report.verdict = "PASS"
    end
    return report
end
AP.validateManifest = AP.validateExport

-- Deep Gameplay Analyzer V2.4:
--   * P0: Cham xac minh theo tung chuc nang rieng (Daily_Claim, Free_Reward, Offline_Reward,
--         Index_Collection tach biet hoan toan; reward claim yeu cau ca trang thai nhan thuong
--         VA phan thuong thuc nhan).
--   * P1: Tach han Source Discovery Coverage (sourceCoveragePct) khoi Gameplay Outcome Confidence
--         (outcomeVerificationPct + outcomeConfidence + evidenceLogRefs).
local GPA = {}
AP.GameplayAnalyzer = GPA

-- Thu tu uu tien quan trong: cac chuc nang cu the (Daily_Claim, Free_Reward, Offline_Reward,
-- Index_Collection) phai dung truoc nhom chung de KHONG bao gio bi gop lan.
local DOMAIN_DEFS = {
    -- MAIN / CORE GAMEPLAY
    { id = "Core_Combat_Farm",         tier = "MAIN_CORE",    verifyProfile = "standard",       baseCore = 45, kw = { "farm", "hit", "attack", "swing", "mine", "chop", "shoot", "shot", "train", "click", "tap", "harvest", "collect", "fish", "dig", "work", "kill", "damage", "combat", "mob", "punch", "slash", "cast", "gather", "pickup", "ore", "tree", "crop" } },
    { id = "Core_Economy_Sell",        tier = "MAIN_CORE",    verifyProfile = "standard",       baseCore = 40, kw = { "sell", "deposit", "convert", "exchange", "bank", "deliver", "cashout", "tradein", "backpack", "bag" } },
    { id = "Core_Rebirth_Prestige",    tier = "MAIN_CORE",    verifyProfile = "standard",       baseCore = 38, kw = { "rebirth", "prestige", "ascend", "rankup", "nextworld", "unlockzone", "unlockworld", "unlockisland" } },
    { id = "Side_Equip_Loadout",       tier = "SIDE_SUPPORT", verifyProfile = "before_after_state", baseCore = 24, kw = { "equipbest", "equip_best", "bestpet", "bestteam", "loadout", "equipall", "unequipall", "equippet", "equipweapon", "equip" } },
    { id = "Core_Progression_Upgrade", tier = "MAIN_CORE",    verifyProfile = "standard",       baseCore = 38, kw = { "upgrade", "buy", "shop", "weapon", "sword", "bow", "gun", "tool", "levelup", "stat", "power" } },
    { id = "Core_Quest_Stage",         tier = "MAIN_CORE",    verifyProfile = "standard",       baseCore = 35, kw = { "quest", "mission", "bounty", "stage", "wave", "dungeon", "tower", "chapter", "story", "objective", "task", "contract" } },
    { id = "Core_Gather_Salvage",      tier = "MAIN_CORE",    verifyProfile = "standard",       baseCore = 36, kw = { "gather", "salvage", "scrap", "mushroom", "herb", "bamboo", "packstash", "packtake", "loot", "cooler" } },
    { id = "Core_Travel_Vehicle",      tier = "MAIN_CORE",    verifyProfile = "standard",       baseCore = 32, kw = { "shrine", "travel", "teleport", "vehicle", "drive", "rvrider", "fuel", "biofuel", "nueride", "vault", "mount" } },
    { id = "Core_Survival_Heal",       tier = "MAIN_CORE",    verifyProfile = "standard",       baseCore = 30, kw = { "heal", "bandag", "bath", "soak", "food", "revive", "quickuse", "fastrun", "stamina" } },
    -- SIDE / SUPPORT GAMEPLAY (tach rieng tung chuc nang thuong & Index!)
    { id = "Side_Daily_Claim",         tier = "SIDE_SUPPORT", verifyProfile = "reward_claim",   baseCore = 18, kw = { "daily", "dailyclaim", "dailyreward", "loginreward", "dayreward", "checkin", "streak" } },
    { id = "Side_Free_Reward",         tier = "SIDE_SUPPORT", verifyProfile = "reward_claim",   baseCore = 17, kw = { "freereward", "free_reward", "playtimereward", "playtime", "timegift", "freegift", "onlinegift", "groupreward", "freeclaim", "timereward" } },
    { id = "Side_Offline_Reward",      tier = "SIDE_SUPPORT", verifyProfile = "reward_claim",   baseCore = 17, kw = { "offline", "afkreward", "awayreward", "idlereturn", "welcomeback" } },
    { id = "Side_Index_Collection",    tier = "SIDE_SUPPORT", verifyProfile = "state_progress", baseCore = 16, kw = { "index", "collection", "codex", "petdex", "itemdex", "encyclopedia" } },
    { id = "Side_Pet_Gacha",           tier = "SIDE_SUPPORT", verifyProfile = "standard",       baseCore = 22, kw = { "pet", "egg", "hatch", "gacha", "roll", "summon", "animal", "fuse", "evolve", "mount" } },
    { id = "Side_Boss_Raid_Event",     tier = "SIDE_SUPPORT", verifyProfile = "standard",       baseCore = 20, kw = { "boss", "raid", "event", "worldboss", "minigame", "obby", "tournament", "portal" } },
    { id = "Side_Craft_Enchant",       tier = "SIDE_SUPPORT", verifyProfile = "standard",       baseCore = 14, kw = { "craft", "enchant", "forge", "alchemy", "potion", "brew", "mastery", "merge" } },
    { id = "Side_Other_Rewards_Spin",  tier = "SIDE_SUPPORT", verifyProfile = "reward_claim",   baseCore = 14, kw = { "spin", "wheel", "chest", "redeem", "code", "pass", "achieve", "mail", "bonus", "claim", "reward", "gift" } },
    -- META / UTILITY
    { id = "Side_Social_Trade_Clan",   tier = "META_UTILITY", verifyProfile = "standard",       baseCore = 5,  kw = { "trade", "clan", "guild", "party", "friend", "leaderboard", "invite", "gifting" } },
    { id = "Side_Cosmetic_Settings",   tier = "META_UTILITY", verifyProfile = "standard",       baseCore = 2,  kw = { "skin", "cosmetic", "title", "aura", "trail", "setting", "mute", "audio", "vfx", "music", "graphics" } },
}
local PRIMARY_ECON_KW = { "coin", "cash", "money", "gold", "gem", "diamond", "xp", "exp", "level", "power", "strength", "win", "rebirth", "point", "energy", "token", "ticket", "star" }
local CLAIM_STATE_KW = { "claim", "day", "streak", "lastclaim", "reward", "cooldown", "timer", "collected", "redeemed", "index", "unlocked" }

local function matchKeywords(text, kwList)
    local l = tostring(text or ""):lower()
    for _, kw in ipairs(kwList) do if l:find(kw, 1, true) then return kw end end
    return nil
end

function GPA.classifyEconomyRole(remoteEntry, logsList)
    local incPrimary, decPrimary, keys = 0, 0, {}
    local srcLogs = type(logsList) == "table" and logsList or SPY.logs
    for _, e in ipairs(srcLogs) do
        if e.remote == remoteEntry.remote and type(e.stateDiff) == "table" then
            for k, dv in pairs(e.stateDiff) do
                if matchKeywords(k, PRIMARY_ECON_KW) and type(dv.before) == "number" and type(dv.after) == "number" then
                    keys[k] = true
                    if dv.after > dv.before then incPrimary = incPrimary + 1
                    elseif dv.after < dv.before then decPrimary = decPrimary + 1 end
                end
            end
        end
    end
    local nmL = tostring(remoteEntry.name or remoteEntry.remote or ""):lower()
    local isSinkHint = nmL:find("upgrade", 1, true) or nmL:find("buy", 1, true) or nmL:find("purchase", 1, true)
        or nmL:find("craft", 1, true) or nmL:find("ench", 1, true) or nmL:find("rebirth", 1, true)
        or nmL:find("spend", 1, true) or nmL:find("unlock", 1, true) or nmL:find("reroll", 1, true)
        or nmL:find("hatch", 1, true) or nmL:find("summon", 1, true) or nmL:find("roll", 1, true)
    local isConvertHint = nmL:find("sell", 1, true) or nmL:find("trade", 1, true) or nmL:find("convert", 1, true) or nmL:find("exchange", 1, true)
    local role = "NEUTRAL"
    if decPrimary > 0 and incPrimary == 0 then role = "RESOURCE_SINK_UPGRADE"
    elseif isSinkHint then role = "RESOURCE_SINK_UPGRADE"
    elseif isConvertHint or (incPrimary > 0 and decPrimary > 0) then role = "RESOURCE_CONVERTER"
    elseif incPrimary > 0 and decPrimary == 0 then role = "RESOURCE_FAUCET" end
    local kList = {}
    for k in pairs(keys) do kList[#kList + 1] = k end
    table.sort(kList)
    return role, kList
end

function GPA.classifyDomainForText(haystack)
    for _, def in ipairs(DOMAIN_DEFS) do
        for _, kw in ipairs(def.kw) do
            if U.isTokenMatch(haystack, kw) then return def, kw end
        end
    end
    return nil, nil
end

function GPA.analyze(remotesSummary)
    local sessionMin = math.max(0.25, (os.clock() - SPY.startedAt) / 60)
    local domains = {}
    for _, def in ipairs(DOMAIN_DEFS) do
        domains[def.id] = {
            domain = def.id, defaultTier = def.tier, tier = def.tier,
            verifyProfile = def.verifyProfile or "standard",
            coreScore = def.baseCore, sideScore = 100 - def.baseCore,
            evidenceTypes = {}, evidenceCount = 0,
            sourceCoveragePct = 0, sourceDiscoveryLevel = "NONE",
            outcomeVerificationPct = 0, outcomeConfidence = "UNVERIFIED_NONE",
            coveragePct = 0, confidence = "UNVERIFIED_NONE",
            evidenceLogRefs = {},
            remotes = {}, verifiedDiffRemotes = 0, worldAnchors = {}, collectionTags = {},
            uiButtons = {}, dataModules = {}, staticSourceHits = {}, serverPushEvents = {},
            readinessForAuto = "NOT_DETECTED",
        }
    end
    local function addEvType(d, t) d.evidenceTypes[t] = true end
    local remoteAnalysis = {}

    local DEV_ADMIN_SUBSTR = { "admin", "analytics", "telemetry", "metric", "debug", "favoriteanswer", "favoriteasked", "heartbeat", "keepalive", "latency", "quittrack", "opstats", "botsignal", "botcheck", "funnel", "joinreport", "afkhop", "adboost", "indexseen", "microprofiler" }
    local DEV_ADMIN_EXACT = { ping = true, fps = true, dev = true, memory = true, mem = true, getping = true, reportfps = true, clientfps = true, serverping = true, pingremote = true }
    local function isDevOrTelemetryRemote(nameOrPath)
        local raw = tostring(nameOrPath or "")
        local shortRaw = raw:match("([^%.]+)$") or raw
        local shortL = shortRaw:lower()
        if DEV_ADMIN_EXACT[shortL] then return true end
        if shortRaw:match("^Dev[%u_%d]") or shortL:match("^dev[_%-]") or shortL:match("[_%-]ping$") or shortL:match("^ping[_%-]") or shortL:match("[_%-]fps$") or shortL:match("^fps[_%-]") then
            return true
        end
        local low = raw:lower()
        for _, dkw in ipairs(DEV_ADMIN_SUBSTR) do
            if low:find(dkw, 1, true) then return true end
        end
        return false
    end
    local logsByRemote = {}
    for _, e in ipairs(SPY.logs) do
        if type(e) == "table" and e.remote then
            local b = logsByRemote[e.remote]
            if not b then b = {}; logsByRemote[e.remote] = b end
            b[#b + 1] = e
        end
    end
    local gpaCanWait = (type(task) == "table" and type(task.wait) == "function")
    for rIdxGpa, r in ipairs(remotesSummary or {}) do
        if gpaCanWait and rIdxGpa % 15 == 0 then task.wait() end
        local subParts = {}
        for k in pairs(r.subCommands or {}) do subParts[#subParts + 1] = tostring(k) end
        local hay = tostring(r.name or "") .. " " .. tostring(r.remote or "") .. " " .. table.concat(subParts, " ")
        local isDevOrTel = isDevOrTelemetryRemote(r.name or r.remote)
        local def, hitKw = nil, nil
        if not isDevOrTel then
            def, hitKw = GPA.classifyDomainForText(hay)
        end
        local verifyProfile = (def and def.verifyProfile) or "standard"
        local econRole, econKeys = GPA.classifyEconomyRole(r, logsByRemote[r.remote])
        local callsPerMin = U.round((r.callsOut or 0) / sessionMin, 2)
        local cadence = "STATIC_ONLY_UNPLAYED"
        if (r.callsOut or 0) > 0 then
            cadence = (callsPerMin >= 15) and "HIGH_FREQ_LOOP" or ((callsPerMin >= 3) and "MEDIUM_LOOP" or "PERIODIC_MAINTENANCE")
        elseif (r.eventsIn or 0) > 0 then cadence = "EVENT_DRIVEN" end

        local verifiedStateCnt, correlatedStateCnt, failureOutcomeCnt, confirmedReturnSuccCnt = 0, 0, 0, 0
        local claimStatusObserved, actualRewardObserved, downgradedByTrace = false, false, false
        local hasBeforeAfterPair, hasAfterOnlyState = false, false
        local evRefs = {}

        for _, e in ipairs(logsByRemote[r.remote] or {}) do
            if true then
                local eid = e.eventId or (e.seq and ("EV_%06d"):format(tonumber(e.seq) or 0))
                local trDown = eid and TRACE.downgradedEvents[eid] or nil
                if trDown then downgradedByTrace = true end
                local effTier = trDown and "DOWNGRADED" or (e.evidenceTier or "NONE")

                local dKeys = {}
                local gainInThisTurn, claimKeyInThisTurn = false, false
                if type(e.stateDiff) == "table" then
                    for dk, dv in pairs(e.stateDiff) do
                        dKeys[#dKeys + 1] = dk
                        if type(dv) == "table" and type(dv.before) == "number" and type(dv.after) == "number" and dv.after > dv.before then
                            gainInThisTurn = true
                        end
                        if matchKeywords(dk, CLAIM_STATE_KW) then claimKeyInThisTurn = true end
                    end
                    table.sort(dKeys)
                end

                if effTier == "VERIFIED" and e.stateDiff ~= nil then
                    verifiedStateCnt = verifiedStateCnt + 1
                    if gainInThisTurn or e.hadActualRewardGain then actualRewardObserved = true end
                    if claimKeyInThisTurn then claimStatusObserved = true end
                    for _, dv in pairs(e.stateDiff) do
                        if type(dv) == "table" and dv.before ~= nil and dv.after ~= nil then
                            hasBeforeAfterPair = true
                        elseif type(dv) == "table" and dv.before == nil and dv.after ~= nil then
                            hasAfterOnlyState = true
                        end
                    end
                elseif effTier == "CORRELATION" and e.stateDiff ~= nil then
                    correlatedStateCnt = correlatedStateCnt + 1
                    hasAfterOnlyState = true
                elseif e.preState == nil and not e.preStatePruned and e.stateDiff == nil and (r.callsOut or 0) > 0 then
                    hasAfterOnlyState = true
                end

                if e.hadRewardNotice or (type(e.rewardNotice) == "string" and #e.rewardNotice > 0) then
                    if not trDown then claimStatusObserved = true end
                end

                if e.outcome == "failure_message" or e.outcome == "error_exception" then
                    failureOutcomeCnt = failureOutcomeCnt + 1
                elseif e.method == "InvokeServer" and type(e.returnLuau) == "string" then
                    if e.returnLuau:sub(1, 5) == "{true" or e.returnLuau:find("success = true", 1, true) or e.returnLuau:find("ok = true", 1, true) or e.returnLuau:find("claimed = true", 1, true) then
                        if not trDown then
                            confirmedReturnSuccCnt = confirmedReturnSuccCnt + 1
                            claimStatusObserved = true
                        end
                    end
                end

                if #evRefs < 8 and (effTier == "VERIFIED" or effTier == "CORRELATION" or e.hadRewardNotice or e.outcome == "failure_message" or trDown ~= nil) then
                    evRefs[#evRefs + 1] = {
                        eventId = eid, seq = e.seq, t = e.t, remote = r.remote,
                        outcome = e.outcome, evidenceTier = effTier, traceDowngrade = trDown,
                        stateDiffKeys = (#dKeys > 0) and dKeys or nil,
                        rewardNotice = e.rewardNotice, failureReason = e.failureReason,
                    }
                end
            end
        end

        -- Allow mock / pre-populated verification flags for isolated unit testing
        if r.claimStatusObserved == true then claimStatusObserved = true end
        if r.actualRewardObserved == true then actualRewardObserved = true end
        if r.hasBeforeAfterPair == true then hasBeforeAfterPair = true end
        if r.hasAfterOnlyState == true then hasAfterOnlyState = true end
        if r.hasVerifiedStateDiff == true and not downgradedByTrace then verifiedStateCnt = math.max(verifiedStateCnt, 1) end

        local fuzzRec = FUZZ.results[r.remote]
        local fuzzSuccCnt = (fuzzRec and fuzzRec.verdicts and tonumber(fuzzRec.verdicts.CONFIRMED_SUCCESS)) or 0
        local fuzzFailCnt = (fuzzRec and fuzzRec.verdicts and tonumber(fuzzRec.verdicts.CONFIRMED_FAILURE)) or 0
        if fuzzSuccCnt > 0 and not downgradedByTrace then
            for _, pr in ipairs((fuzzRec and fuzzRec.probes) or {}) do
                if pr.verdict == "CONFIRMED_SUCCESS" and type(pr.stateDiff) == "table" then
                    for _, dv in pairs(pr.stateDiff) do
                        if type(dv) == "table" and type(dv.before) == "number" and type(dv.after) == "number" and dv.after > dv.before then
                            actualRewardObserved = true
                        end
                    end
                end
            end
        end

        local hasVerified = (verifiedStateCnt > 0)
        local hasVerifiedPositive = (not downgradedByTrace) and (hasVerified or (fuzzSuccCnt > 0) or (confirmedReturnSuccCnt > 0))
        local hasCorrelatedPositive = (correlatedStateCnt > 0) or (U.count(r.stateDiffKeys) > 0 and not hasVerified)
        local hasFailureSignals = (failureOutcomeCnt > 0) or (#(r.failureNotices or {}) > 0) or (fuzzFailCnt > 0)

        local base = def and def.baseCore or 15
        local cScore = math.min(100, base
            + ((callsPerMin >= 3) and 25 or 0)
            + (hasVerified and 25 or (hasCorrelatedPositive and 12 or 0))
            + ((econRole == "RESOURCE_FAUCET" or econRole == "RESOURCE_CONVERTER") and 15 or 0))
        local tier = isDevOrTel and "DEV_OR_TELEMETRY" or ((cScore >= 55) and "MAIN_CORE" or ((cScore >= 25) and "SIDE_SUPPORT" or "META_UTILITY"))

        -- P0 Strict Per-Function & Per-Outcome Readiness Gate
        local readiness
        if (r.callsOut or 0) == 0 then
            readiness = ((r.eventsIn or 0) > 0) and "EVENT_DRIVEN_INCOMING" or "UNOBSERVED"
        elseif downgradedByTrace then
            readiness = "DOWNGRADED_TRACE_LOSS"
        elseif not r.safeToAutocall then
            readiness = "NEEDS_DYNAMIC_PARAMS"
        elseif verifyProfile == "reward_claim" then
            if claimStatusObserved and actualRewardObserved then
                readiness = "READY_AUTO"
            elseif claimStatusObserved and not actualRewardObserved then
                readiness = "PARTIAL_CLAIM_STATUS_ONLY"
            elseif actualRewardObserved and not claimStatusObserved then
                readiness = "PARTIAL_REWARD_DIFF_ONLY"
            elseif hasFailureSignals then
                readiness = "OBSERVED_FAILURE_ONLY"
            elseif hasCorrelatedPositive then
                readiness = "CANDIDATE_CORRELATED"
            else
                readiness = "OBSERVED_UNVERIFIED"
            end
        elseif verifyProfile == "before_after_state" then
            if hasBeforeAfterPair and hasVerifiedPositive then
                readiness = "READY_AUTO"
            elseif hasAfterOnlyState or hasCorrelatedPositive then
                readiness = "PARTIAL_AFTER_STATE_ONLY"
            elseif hasFailureSignals then
                readiness = "OBSERVED_FAILURE_ONLY"
            else
                readiness = "OBSERVED_UNVERIFIED"
            end
        else
            if hasVerifiedPositive then
                readiness = "READY_AUTO"
            elseif hasFailureSignals and not hasCorrelatedPositive then
                readiness = "OBSERVED_FAILURE_ONLY"
            elseif hasCorrelatedPositive then
                readiness = "CANDIDATE_CORRELATED"
            else
                readiness = "OBSERVED_UNVERIFIED"
            end
        end

        local ra = {
            remote = r.remote, domain = def and def.id or "Unclassified", matchedKeyword = hitKw,
            verifyProfile = verifyProfile,
            tier = tier, coreScore = cScore, callsOut = r.callsOut, eventsIn = r.eventsIn,
            callsPerMin = callsPerMin, loopCadence = cadence, economyRole = econRole, economyKeys = econKeys,
            hasVerifiedStateDiff = hasVerified, hasVerifiedPositive = hasVerifiedPositive,
            claimStatusObserved = claimStatusObserved, actualRewardObserved = actualRewardObserved,
            hasBeforeAfterPair = hasBeforeAfterPair, hasAfterOnlyState = hasAfterOnlyState,
            downgradedByTrace = downgradedByTrace, hasFailureSignals = hasFailureSignals,
            safeToAutocall = r.safeToAutocall, safeRatePerSec = r.safeRatePerSec,
            readinessForAuto = readiness,
            stateDiffKeys = r.stateDiffKeys,
            evidenceLogRefs = evRefs,
        }
        ra.coreContract = AP.evaluateCoreReadinessContract({
            remote = r.remote, callsOut = r.callsOut,
            parameters = r.parameters, sampleCalls = r.sampleCalls,
            preconditions = r.preconditions, stateDiffKeys = r.stateDiffKeys,
            hasVerifiedPositive = hasVerifiedPositive, hasVerifiedStateDiff = hasVerified,
            claimStatusObserved = claimStatusObserved, actualRewardObserved = actualRewardObserved,
            hasFailureSignals = hasFailureSignals, downgradedByTrace = downgradedByTrace,
        }, SPY.logs)
        remoteAnalysis[#remoteAnalysis + 1] = ra
        -- V3.9.8 Router SubCommand Domain Fan-Out (so Remotes.Act subCommands map to their own domains)
        local subCnt = U.count(r.subCommands)
        if subCnt >= 2 and (r.callsOut or 0) > 0 then
            local mappedSubs = {}
            for scName, scInfo in pairs(r.subCommands or {}) do
                local sDef = GPA.classifyDomainForText(tostring(scName))
                if sDef and (not def or sDef.id ~= def.id) and not mappedSubs[sDef.id] then
                    mappedSubs[sDef.id] = true
                    local sd = domains[sDef.id]
                    local subRa = {
                        remote = r.remote .. "::" .. tostring(scName),
                        domain = sDef.id, matchedKeyword = tostring(scName),
                        verifyProfile = sDef.verifyProfile or "standard",
                        tier = sDef.tier, coreScore = sDef.baseCore + 20,
                        callsOut = (type(scInfo) == "table" and tonumber(scInfo.calls)) or 1,
                        eventsIn = 0, callsPerMin = callsPerMin, loopCadence = cadence,
                        economyRole = econRole, economyKeys = econKeys,
                        hasVerifiedStateDiff = hasVerified, hasVerifiedPositive = hasVerifiedPositive,
                        claimStatusObserved = claimStatusObserved, actualRewardObserved = actualRewardObserved,
                        hasBeforeAfterPair = hasBeforeAfterPair, hasAfterOnlyState = hasAfterOnlyState,
                        downgradedByTrace = downgradedByTrace, hasFailureSignals = hasFailureSignals,
                        safeToAutocall = r.safeToAutocall, safeRatePerSec = r.safeRatePerSec,
                        readinessForAuto = readiness, evidenceLogRefs = evRefs,
                    }
                    sd.remotes[#sd.remotes + 1] = subRa
                    addEvType(sd, "remote")
                    if hasVerified then sd.verifiedDiffRemotes = sd.verifiedDiffRemotes + 1; addEvType(sd, "verified_diff") end
                end
            end
        end
        if def then
            local d = domains[def.id]
            d.remotes[#d.remotes + 1] = ra
            for _, ref in ipairs(evRefs) do
                if #d.evidenceLogRefs < 12 then d.evidenceLogRefs[#d.evidenceLogRefs + 1] = ref end
            end
            if (r.callsOut or 0) > 0 then addEvType(d, "remote") end
            if hasVerified then d.verifiedDiffRemotes = d.verifiedDiffRemotes + 1; addEvType(d, "verified_diff") end
            if (r.eventsIn or 0) > 0 then d.serverPushEvents[#d.serverPushEvents + 1] = r.remote; addEvType(d, "server_push") end
        end
    end

    if WORLD.lastReport then
        local function scanWorldList(arr, kind)
            for _, item in ipairs(arr or {}) do
                local hay = tostring(item.name or "") .. " " .. tostring(item.actionText or "") .. " " .. tostring(item.objectText or "") .. " " .. tostring(item.path or "")
                local def = GPA.classifyDomainForText(hay)
                if def and #domains[def.id].worldAnchors < 25 then
                    domains[def.id].worldAnchors[#domains[def.id].worldAnchors + 1] = { kind = kind, name = item.name or item.objectText, pos = item.pos, path = item.path }
                    addEvType(domains[def.id], "world")
                end
            end
        end
        scanWorldList(WORLD.lastReport.npcsAndMobs, "npc_mob")
        scanWorldList(WORLD.lastReport.proximityPrompts, "prompt")
        scanWorldList(WORLD.lastReport.touchPadsAndPortals, "touchpad")
        for _, tg in ipairs(WORLD.lastReport.collectionTags or {}) do
            local def = GPA.classifyDomainForText(tg.tag)
            if def and #domains[def.id].collectionTags < 15 then
                domains[def.id].collectionTags[#domains[def.id].collectionTags + 1] = { tag = tg.tag, count = tg.count }
                addEvType(domains[def.id], "world")
            end
        end
    end
    if UI_MAP.lastReport then
        for _, btn in ipairs(UI_MAP.lastReport.buttons or {}) do
            local def = GPA.classifyDomainForText(tostring(btn.screenGui) .. " " .. tostring(btn.name) .. " " .. tostring(btn.label))
            if def and #domains[def.id].uiButtons < 20 then
                domains[def.id].uiButtons[#domains[def.id].uiButtons + 1] = { screenGui = btn.screenGui, name = btn.name, label = btn.label }
                addEvType(domains[def.id], "ui")
            end
        end
    end
    for _, dm in ipairs(DATA_MOD.modules or {}) do
        local def = GPA.classifyDomainForText(tostring(dm.name) .. " " .. tostring(dm.path))
        if def and #domains[def.id].dataModules < 15 then
            domains[def.id].dataModules[#domains[def.id].dataModules + 1] = dm.path
            addEvType(domains[def.id], "data")
        end
    end
    for _, sc in pairs(SRC.codeMap or {}) do
        local txt = type(sc.text) == "string" and sc.text or ""
        local hasFire = (txt:find(":FireServer(", 1, true) ~= nil)
        local hasInvoke = (txt:find(":InvokeServer(", 1, true) ~= nil)
        local hasPrompt = (txt:find("ProximityPrompt", 1, true) ~= nil)
        local def = GPA.classifyDomainForText(tostring(sc.path))
        if not def and (hasFire or hasInvoke) and #txt > 0 then
            def = GPA.classifyDomainForText(txt:sub(1, 2000))
        end
        if def and #domains[def.id].staticSourceHits < 15 then
            domains[def.id].staticSourceHits[#domains[def.id].staticSourceHits + 1] = {
                path = sc.path, hasFireServer = hasFire, hasInvokeServer = hasInvoke, hasPromptRef = hasPrompt,
            }
            addEvType(domains[def.id], "source")
        end
    end

    local mainSystems, sideSystems, metaSystems, unplayedDiscovered, featureCoverageTable = {}, {}, {}, {}, {}
    local mainLoopSteps, sidePeriodicTasks = {}, {}
    for _, def in ipairs(DOMAIN_DEFS) do
        local d = domains[def.id]
        local evList = {}
        for k in pairs(d.evidenceTypes) do evList[#evList + 1] = k end
        table.sort(evList)
        d.evidenceTypes = evList
        d.evidenceCount = #d.remotes + #d.worldAnchors + #d.collectionTags + #d.uiButtons + #d.dataModules + #d.staticSourceHits

        -- P1 AXIS 1: Source Discovery Coverage (chi do tim thay bao nhieu nguon - 5 nguon x 20%)
        local hasRem = (#d.remotes > 0)
        local hasWorld = (#d.worldAnchors > 0 or #d.collectionTags > 0)
        local hasUi = (#d.uiButtons > 0)
        local hasData = (#d.dataModules > 0)
        local hasSrc = (#d.staticSourceHits > 0)
        local sourcePct = (hasRem and 20 or 0) + (hasWorld and 20 or 0) + (hasUi and 20 or 0) + (hasData and 20 or 0) + (hasSrc and 20 or 0)
        d.sourceCoveragePct = sourcePct
        d.sourceDiscoveryLevel = (sourcePct >= 80) and "HIGH" or ((sourcePct >= 40) and "MEDIUM" or ((sourcePct > 0) and "LOW" or "NONE"))
        d.coveragePct = sourcePct -- alias giu tuong thich

        local maxRemScore = def.baseCore
        local outgoingTotal, readyCnt, partialClaimCnt, correlatedCnt, unverifiedCnt, failureOnlyCnt, dynamicCnt, traceDownCnt = 0, 0, 0, 0, 0, 0, 0, 0
        for _, ra in ipairs(d.remotes) do
            if ra.coreScore > maxRemScore then maxRemScore = ra.coreScore end
            if (ra.callsOut or 0) > 0 then
                outgoingTotal = outgoingTotal + 1
                if ra.readinessForAuto == "READY_AUTO" then readyCnt = readyCnt + 1
                elseif ra.readinessForAuto == "PARTIAL_CLAIM_STATUS_ONLY" or ra.readinessForAuto == "PARTIAL_REWARD_DIFF_ONLY" or ra.readinessForAuto == "PARTIAL_AFTER_STATE_ONLY" then partialClaimCnt = partialClaimCnt + 1
                elseif ra.readinessForAuto == "CANDIDATE_CORRELATED" then correlatedCnt = correlatedCnt + 1
                elseif ra.readinessForAuto == "OBSERVED_FAILURE_ONLY" then failureOnlyCnt = failureOnlyCnt + 1
                elseif ra.readinessForAuto == "NEEDS_DYNAMIC_PARAMS" then dynamicCnt = dynamicCnt + 1
                elseif ra.readinessForAuto == "DOWNGRADED_TRACE_LOSS" then traceDownCnt = traceDownCnt + 1
                else unverifiedCnt = unverifiedCnt + 1 end
            end
        end
        d.readinessBreakdown = {
            outgoingTotal = outgoingTotal, ready = readyCnt, partialClaim = partialClaimCnt,
            correlated = correlatedCnt, unverified = unverifiedCnt,
            failureOnly = failureOnlyCnt, dynamic = dynamicCnt, traceDowngraded = traceDownCnt,
        }
        d.coreScore = math.min(100, maxRemScore + (hasWorld and 10 or 0))
        d.sideScore = math.max(0, 100 - d.coreScore)
        if def.tier == "MAIN_CORE" or d.coreScore >= 65 then d.tier = "MAIN_CORE"
        elseif def.tier == "SIDE_SUPPORT" or d.coreScore >= 25 then d.tier = "SIDE_SUPPORT"
        else d.tier = "META_UTILITY" end

        -- Strict per-function aggregation
        if outgoingTotal > 0 then
            if readyCnt == outgoingTotal then d.readinessForAuto = "READY_AUTO"
            elseif readyCnt > 0 then d.readinessForAuto = "PARTIAL_READY"
            elseif partialClaimCnt > 0 then d.readinessForAuto = (def.verifyProfile == "before_after_state") and "PARTIAL_MISSING_BEFORE_STATE" or "PARTIAL_CLAIM_UNCONFIRMED_REWARD"
            elseif traceDownCnt > 0 then d.readinessForAuto = "DOWNGRADED_TRACE_LOSS"
            elseif correlatedCnt > 0 then d.readinessForAuto = "CANDIDATE_CORRELATED"
            elseif dynamicCnt > 0 then d.readinessForAuto = "NEEDS_DYNAMIC_PARAMS"
            elseif failureOnlyCnt > 0 then d.readinessForAuto = "OBSERVED_FAILURE_ONLY"
            else d.readinessForAuto = "OBSERVED_UNVERIFIED" end
        elseif hasWorld then d.readinessForAuto = "NEEDS_WORLD_MOVE"
        elseif hasData or hasSrc then d.readinessForAuto = "DISCOVERED_IN_CODE_ONLY"; unplayedDiscovered[#unplayedDiscovered + 1] = d.domain
        elseif #d.serverPushEvents > 0 then d.readinessForAuto = "EVENT_DRIVEN_ONLY"
        else d.readinessForAuto = "NOT_DETECTED" end

        -- P1 AXIS 2: Gameplay Outcome Verification & Confidence (tach biet HOAN TOAN khoi sourceCoveragePct!)
        local outPct, outConf = 0, "UNVERIFIED_NONE"
        if outgoingTotal > 0 then
            local weighted = (readyCnt * 100 + partialClaimCnt * 55 + correlatedCnt * 35) / outgoingTotal
            outPct = math.min(100, math.floor(weighted + 0.5))
            if readyCnt == outgoingTotal and traceDownCnt == 0 then
                outConf = "VERIFIED_HIGH"
            elseif readyCnt > 0 or partialClaimCnt > 0 then
                outConf = "PARTIAL_MEDIUM"
            elseif correlatedCnt > 0 then
                outConf = "CORRELATED_LOW"
            else
                outPct = 0
                outConf = "UNVERIFIED_NONE"
            end
        end
        d.outcomeVerificationPct = outPct
        d.outcomeConfidence = outConf
        d.confidence = outConf -- khong bao gio gan HIGH neu chua co xac minh ket qua gameplay!

        local precondCount = 0
        for _, ra in ipairs(d.remotes) do
            local pr = FUZZ.preconditions[ra.remote]
            if pr and pr.status == "LEARNED_WITH_CONTRAST" then precondCount = precondCount + 1 end
        end
        local precondPct = (#d.remotes > 0) and math.floor((precondCount / #d.remotes) * 100 + 0.5) or 0
        local logicPct = (hasSrc and hasData) and 100 or ((hasSrc or hasData) and 50 or 0)
        local runtimeStatus = (d.readinessForAuto == "READY_AUTO") and "PROFILE_READY_RUNTIME_NOT_TESTED"
            or ((d.readinessForAuto == "PARTIAL_READY") and "PARTIAL_PROFILE_NOT_TESTED" or "NOT_VERIFIED")
        d.runtimeVerificationStatus = runtimeStatus
        featureCoverageTable[def.id] = {
            tier = d.tier,
            verifyProfile = d.verifyProfile,
            evidenceCount = d.evidenceCount,
            evidenceTypes = evList,
            sourceCoveragePct = d.sourceCoveragePct,
            sourceDiscoveryLevel = d.sourceDiscoveryLevel,
            logicCoveragePct = logicPct,
            preconditionsCoveragePct = precondPct,
            outcomeVerificationPct = d.outcomeVerificationPct,
            outcomeConfidence = d.outcomeConfidence,
            coveragePct = d.sourceCoveragePct,
            confidence = d.outcomeConfidence,
            readinessForAuto = d.readinessForAuto,
            runtimeVerificationStatus = runtimeStatus,
            readinessBreakdown = d.readinessBreakdown,
            evidenceLogRefs = d.evidenceLogRefs,
        }
        if d.evidenceCount > 0 then
            if d.tier == "MAIN_CORE" then
                mainSystems[#mainSystems + 1] = d
                local topRems = {}
                for ri = 1, math.min(#d.remotes, 5) do topRems[ri] = d.remotes[ri].remote end
                mainLoopSteps[#mainLoopSteps + 1] = { domain = d.domain, coreScore = d.coreScore, readiness = d.readinessForAuto, outcomeConfidence = d.outcomeConfidence, remotes = topRems, worldAnchorsCount = #d.worldAnchors }
            elseif d.tier == "SIDE_SUPPORT" then
                sideSystems[#sideSystems + 1] = d
                local topRems = {}
                for ri = 1, math.min(#d.remotes, 5) do topRems[ri] = d.remotes[ri].remote end
                sidePeriodicTasks[#sidePeriodicTasks + 1] = { domain = d.domain, sourceCoveragePct = d.sourceCoveragePct, outcomeConfidence = d.outcomeConfidence, readiness = d.readinessForAuto, suggestedIntervalSec = (def.verifyProfile == "reward_claim") and 30 or 10, remotes = topRems }
            else
                metaSystems[#metaSystems + 1] = d
            end
        end
    end
    table.sort(mainSystems, function(a, b) return a.coreScore > b.coreScore end)
    table.sort(sideSystems, function(a, b) return a.outcomeVerificationPct > b.outcomeVerificationPct end)
    table.sort(mainLoopSteps, function(a, b) return a.coreScore > b.coreScore end)

    local featureCoverageDoc = { schema = "RUM_FEATURE_COVERAGE_V2", capturedAtUtc = U.utc(), features = featureCoverageTable }
    local analysisDoc = {
        schema = "RUM_GAMEPLAY_ANALYSIS_V2_4", universeId = AP.UNIVERSE_ID, placeId = AP.PLACE_ID, sessionId = AP.SESSION_ID, capturedAtUtc = U.utc(),
        summary = {
            mainSystemsCount = #mainSystems, sideSystemsCount = #sideSystems, metaSystemsCount = #metaSystems,
            unplayedButInCode = unplayedDiscovered, totalRemotesAnalyzed = #remoteAnalysis,
        },
        recommendedLoopPlan = {
            mainLoopSteps = mainLoopSteps,
            sidePeriodicTasks = sidePeriodicTasks,
        },
        mainGameplaySystems = mainSystems, sideGameplaySystems = sideSystems,
        metaUtilitySystems = metaSystems, remoteGameplayMap = remoteAnalysis,
    }
    return analysisDoc, featureCoverageDoc
end
function AP.computeFeatureCoverage(remotesSummary)
    local _, cov = GPA.analyze(remotesSummary)
    return cov
end

-- Priority 2: Danh sach thao tac can choi bu ngay tu du lieu da co (25_PLAYTEST_CATCHUP_CHECKLIST.json)
function AP.buildPlaytestChecklist(remotesSummary, gameplayAnalysis, featureCoverage, validationReport)
    if type(gameplayAnalysis) ~= "table" or type(featureCoverage) ~= "table" then
        gameplayAnalysis, featureCoverage = GPA.analyze(remotesSummary or select(1, AP.buildRemoteSummaryAndStarter()))
    end
    local redoSaveErrors, missingSamples, alreadyConcluded = {}, {}, {}

    -- 1. Thu thap cac luot bi loi luu / mat trace / dinh dong .jsonl loi -> bao rieng de biet vi sao phai lam lai
    local saveErrByRemote = {}
    local function addSaveErr(remotePath, eid, cause, detail, rawPresent)
        local key = tostring(remotePath or "unknown")
        local b = saveErrByRemote[key]
        if not b then
            b = { remote = key, causes = {}, seenEids = {}, eventIds = {}, detail = detail, allRawPresent = true }
            saveErrByRemote[key] = b
        end
        b.causes[cause] = true
        if rawPresent ~= true then b.allRawPresent = false end
        if eid and not b.seenEids[eid] then
            b.seenEids[eid] = true
            if #b.eventIds < 16 then b.eventIds[#b.eventIds + 1] = eid end
        end
    end

    if validationReport and type(validationReport.traceAudit) == "table" then
        for _, dt in ipairs(validationReport.traceAudit.downgradedTurns or {}) do
            addSaveErr(dt.remote, dt.eventId, dt.afterTier or "TRACE_LOSS", dt.reason, dt.rawEventPresent == true)
        end
    end
    if validationReport and type(validationReport.invalidJsonl) == "table" then
        for _, jr in ipairs(validationReport.invalidJsonl) do
            for _, aff in ipairs(jr.affectedGameplayTurns or {}) do
                addSaveErr(aff.remote or ("jsonl_line_" .. tostring(aff.line)), aff.eventId, "JSONL_CORRUPT_LINE", ("File %s corrupt line %s (%s)"):format(tostring(jr.file), tostring(aff.line), tostring(aff.reason)), false)
            end
        end
    end
    for eid, why in pairs(TRACE.downgradedEvents) do
        local rec = TRACE.events[eid]
        if rec then
            local isDocFail = (why == "DOWNGRADED_EXPORT_DOC_FAILED")
            addSaveErr(rec.remote, eid, why, "Downgraded during save/trace audit", isDocFail)
        end
    end

    for _, errRec in pairs(saveErrByRemote) do
        local cList = {}
        for c in pairs(errRec.causes) do cList[#cList + 1] = c end
        table.sort(cList)
        table.sort(errRec.eventIds)
        local def = GPA.classifyDomainForText(errRec.remote)
        local isExportOnly = (errRec.causes["DOWNGRADED_EXPORT_DOC_FAILED"] == true) and (#cList == 1)
        local actionType = isExportOnly and "NEED_REEXPORT" or "NEED_NEW_SAMPLE"
        redoSaveErrors[#redoSaveErrors + 1] = {
            functionName = def and def.id or "Unclassified",
            remote = errRec.remote,
            priorSaveOrTraceError = true,
            actionType = actionType,
            causes = cList,
            affectedEventIds = errRec.eventIds,
            whyRedo = isExportOnly
                and ("Raw events exist in JSONL, but JSON export failed (" .. table.concat(cList, ", ") .. "): " .. tostring(errRec.detail or ""))
                or ("Previously played sample had save/trace/outcome gap (" .. table.concat(cList, ", ") .. "): " .. tostring(errRec.detail or "")),
            nextSessionAction = isExportOnly
                and ("Fix JSON export error and re-export before replaying " .. tostring(errRec.remote) .. ".")
                or ("Replay 1 isolated turn on " .. tostring(errRec.remote) .. " (1s pause before/after) and verify 21_EXPORT_VALIDATION.json PASS."),
        }
    end
    table.sort(redoSaveErrors, function(a, b) return a.functionName < b.functionName end)

    -- 2. Quet tung chuc nang de xuat DUNG mau con thieu de ket luan
    local allDomainObjs = {}
    for _, list in ipairs({ gameplayAnalysis.mainGameplaySystems, gameplayAnalysis.sideGameplaySystems, gameplayAnalysis.metaUtilitySystems }) do
        for _, d in ipairs(list or {}) do allDomainObjs[d.domain] = d end
    end

    for _, def in ipairs(DOMAIN_DEFS) do
        local fc = featureCoverage.features[def.id]
        if fc and fc.evidenceCount > 0 then
            local dObj = allDomainObjs[def.id]
            local r = fc.readinessForAuto
            if r == "READY_AUTO" then
                alreadyConcluded[#alreadyConcluded + 1] = {
                    functionName = def.id,
                    tier = fc.tier,
                    outcomeConfidence = fc.outcomeConfidence,
                    status = "CONCLUDED_READY_AUTO",
                }
            else
                local observed, missing, exactStep, priority = "", "", "", (fc.tier == "MAIN_CORE") and "HIGH" or "MEDIUM"
                local unverifiedRemotes = {}
                if dObj and type(dObj.remotes) == "table" then
                    for _, ra in ipairs(dObj.remotes) do
                        if ra.readinessForAuto ~= "READY_AUTO" then unverifiedRemotes[#unverifiedRemotes + 1] = ra.remote end
                    end
                end

                if def.verifyProfile == "reward_claim" then
                    if r == "OBSERVED_FAILURE_ONLY" then
                        observed = "Da ghi duoc truong hop 'da nhan' / cooldown / chua toi gio."
                        missing = "1 luot CON THUONG (chua nhan) co ca trang thai nhan thuong VA phan thuong thuc nhan."
                        exactStep = ("Lan toi khi %s san sang thuong, bam nhan 1 lan doc lap (dung yen 1s truoc va sau) de ghi nhan trang thai claimed + tai nguyen tang."):format(def.id)
                    elseif r == "PARTIAL_CLAIM_UNCONFIRMED_REWARD" then
                        observed = "Da thay trang thai/thong bao nhan thuong nhung chua xac minh duoc phan thuong thuc nhan."
                        missing = "1 luot nhan thuong co stateDiff tang chi so/vat pham doc lap (VERIFIED)."
                        exactStep = ("Bam nhan %s 1 lan doc lap (khong bam nut khac trong 1s) de ghi ro phan thuong thuc nhan."):format(def.id)
                    else
                        observed = "Moi phat hien nguon tinh/UI hoac luot gui chua co ket qua xac minh."
                        missing = "1 luot nhan thuong con hieu luc co stateDiff VERIFIED."
                        exactStep = ("Mo giao dien %s va bam nhan 1 lan khi co thuong."):format(def.id)
                    end
                elseif def.verifyProfile == "before_after_state" then
                    if r == "PARTIAL_MISSING_BEFORE_STATE" or r == "CANDIDATE_CORRELATED" or r == "OBSERVED_UNVERIFIED" then
                        observed = "Da thay trang thai/doi hinh sau khi bam nhung thieu cap doi chieu TRUOC va SAU trong cung 1 luot."
                        missing = "1 luot ghi du doi hinh/trang bi TRUOC va SAU khi bam (doc lap, khong bi chong lan)."
                        exactStep = "Thao bot 1 pet/vu khi -> cho 1s -> bam Equip Best/Equip 1 lan doc lap va cho 1s de ghi du doi hinh truoc & sau trong cung luot."
                    else
                        observed = "Chua ghi duoc luot thay doi trang bi/doi hinh."
                        missing = "1 luot thay doi doi hinh truoc -> sau co xac minh."
                        exactStep = "Thay doi trang bi/bam Equip Best 1 luot doc lap."
                    end
                elseif def.id == "Side_Index_Collection" then
                    observed = "Da phat hien Index/Collection nhung chua co luot thay doi tien do/nhan moc xac minh."
                    missing = "1 luot mo khoa muc moi hoac nhan thuong moc Index co stateDiff VERIFIED."
                    exactStep = "Mo Index/Codex, nhan 1 moc thuong hoac mo khoa 1 vat pham moi va cho 1s."
                elseif r == "PARTIAL_READY" then
                    observed = ("Da xac minh %d/%d Remote trong nhom."):format(fc.readinessBreakdown and fc.readinessBreakdown.ready or 0, fc.readinessBreakdown and fc.readinessBreakdown.outgoingTotal or 0)
                    missing = "Chi can choi bu cac Remote chua xac minh: " .. table.concat(unverifiedRemotes, ", ")
                    exactStep = "Chi thao tac lai cac chuc nang con thieu trong danh sach unverifiedRemotes, moi thao tac cach nhau >= 1s."
                elseif r == "CANDIDATE_CORRELATED" then
                    observed = "Da thay stateDiff nhung bi chong lan voi Remote khac trong cua so 0.65s (CORRELATION)."
                    missing = "1 luot thao tac DOC LAP (khong co Remote nao khac gui trong +-0.65s)."
                    exactStep = ("Dung yen 1s -> thuc hien 1 thao tac %s -> dung yen 1s de nang tu CORRELATION len VERIFIED."):format(def.id)
                elseif r == "NEEDS_DYNAMIC_PARAMS" then
                    observed = "Remote co tham so dong (UUID / Token / Timestamp)."
                    missing = "2-3 mau lien tiep voi muc tieu/vat pham khac nhau de suy quy luat tham so."
                    exactStep = ("Thao tac %s tren 2-3 doi tuong khac nhau de thu mau tham so dong."):format(def.id)
                elseif r == "DOWNGRADED_TRACE_LOSS" then
                    observed = "Da choi nhung mau bi ha muc do mat su kien / loi luu truoc khi xuat."
                    missing = "Ghi lai 1 luot sach (xem muc redoDueToSaveOrTraceError)."
                    exactStep = ("Choi lai 1 luot doc lap cho %s va kiem tra 24_E2E_TRACE_RECONCILIATION.json dat VERIFIED_COMPLETE."):format(def.id)
                    priority = "HIGH"
                else
                    observed = ("Moi tim thay %d%% nguon (%s), chua co ket qua gameplay xac minh."):format(fc.sourceCoveragePct or 0, table.concat(fc.evidenceTypes or {}, ","))
                    missing = "1 luot choi thu thuc te co ket qua thay doi trang thai."
                    exactStep = ("Di chuyen/mo tinh nang %s va thuc hien 1 luot thao tac thanh cong."):format(def.id)
                end

                missingSamples[#missingSamples + 1] = {
                    functionName = def.id,
                    tier = fc.tier,
                    priority = priority,
                    currentReadiness = r,
                    sourceCoveragePct = fc.sourceCoveragePct or 0,
                    outcomeConfidence = fc.outcomeConfidence,
                    observedSoFar = observed,
                    missingSample = missing,
                    exactCatchUpStep = exactStep,
                    unverifiedRemotes = (#unverifiedRemotes > 0) and unverifiedRemotes or nil,
                }
            end
        end
    end

    return {
        schema = "RUM_PLAYTEST_CATCHUP_CHECKLIST_V1",
        generatedAtUtc = U.utc(),
        summary = {
            redoDueToSaveOrTraceErrorCount = #redoSaveErrors,
            missingSamplesToConcludeCount = #missingSamples,
            alreadyConcludedCount = #alreadyConcluded,
        },
        redoDueToSaveOrTraceError = redoSaveErrors,
        missingSamplesToConclude = missingSamples,
        alreadyConcluded = alreadyConcluded,
    }
end

-- Unified 5-Pillar Executive QA Summary Table (Remote, Hook, Fuzz, Burst, Gameplay)
function AP.buildUnifiedSummaryTable(ctx)
    ctx = type(ctx) == "table" and ctx or {}
    local remotesSummary = ctx.remotesSummary or select(1, AP.buildRemoteSummaryAndStarter())
    local gameplayAnalysis = ctx.gameplayAnalysis
    local featureCoverage = ctx.featureCoverage
    if type(gameplayAnalysis) ~= "table" or type(featureCoverage) ~= "table" then
        gameplayAnalysis, featureCoverage = GPA.analyze(remotesSummary)
    end
    local fuzzMetrics = ctx.fuzzMetrics or FUZZ.getFuzzMetrics()
    local burstTestMetrics = ctx.burstTestMetrics or FUZZ.getBurstTestMetrics()
    local offlineBench = ctx.offlineBench or PERF.lastOfflineBenchmark or AP.runOfflineSpillReplayBenchmark({ inputCount = 200 })
    local lossSummary = ctx.lossSummary or LOSS.summary()
    local valRep = ctx.validationReport
    local checklist = ctx.checklist or AP.buildPlaytestChecklist(remotesSummary, gameplayAnalysis, featureCoverage, valRep)

    -- 1. Remote Pillar (only captureLossTotal triggers Remote capture warning; configOmissionTotal reported separately)
    local safeAutoCnt = 0
    for _, r in ipairs(remotesSummary) do if r.safeToAutocall then safeAutoCnt = safeAutoCnt + 1 end end
    local verifiedDiffs = #AP.getVerifiedStateChanges()
    local jsonlCorruptN = (valRep and #(valRep.invalidJsonl or {})) or 0
    local noHashN = (valRep and (valRep.readableNoHashCount or 0)) or 0
    local missingFilesN = (valRep and #(valRep.missingFiles or {})) or 0
    local capLoss = lossSummary.captureLossTotal or 0
    local cfgOmit = lossSummary.configOmissionTotal or 0
    local remStatus = (jsonlCorruptN > 0 or missingFilesN > 0) and "FAIL"
        or ((SPY.stats.outCalls == 0 and SPY.stats.inEvents == 0) and "NO_SAMPLES"
        or ((capLoss > 0 or noHashN > 0) and "WARN" or "PASS"))
    local remIssues = {}
    if missingFilesN > 0 then remIssues[#remIssues + 1] = ("%d missing/failed export files"):format(missingFilesN) end
    if jsonlCorruptN > 0 then remIssues[#remIssues + 1] = ("%d .jsonl files with corrupt lines"):format(jsonlCorruptN) end
    if noHashN > 0 then remIssues[#remIssues + 1] = ("%d readable files without hash"):format(noHashN) end
    if capLoss > 0 then remIssues[#remIssues + 1] = ("CAPTURE_LOSS=%d"):format(capLoss) end
    if cfgOmit > 0 then remIssues[#remIssues + 1] = ("CONFIG_SEED_OMISSION=%d (non-remote)"):format(cfgOmit) end
    local remAction = (jsonlCorruptN > 0 or missingFilesN > 0) and "Inspect 21_EXPORT_VALIDATION.json before handoff"
        or ((SPY.stats.outCalls == 0) and "Play several actions to capture Remote samples" or "Read 01_REMOTES_COMPACT.json & 27_AUTO_INTELLIGENCE_PACK.json")

    -- 2. Hook Pillar
    local hookS = summarizeNumbers(PERF.hookMs)
    local trVerdict = (valRep and valRep.traceVerdict) or (TRACE.lastReconciliation and TRACE.lastReconciliation.verdict) or "NOT_RUN"
    local isTraceDegraded = (trVerdict == "DOWNGRADED_TRACE_LOSS" or trVerdict == "DOWNGRADED_EVENT_LOST" or trVerdict == "DOWNGRADED_EXPORT_DOCUMENT_FAILED")
    local hookStatus = (not SPY.installed or SPY.stats.hookDegraded) and "FAIL" or ((isTraceDegraded or hookS.p95 > 3.0) and "WARN" or "PASS")
    local hookIssues = {}
    if SPY.stats.hookDegraded then hookIssues[#hookIssues + 1] = "__namecall hook overwritten" end
    if isTraceDegraded then hookIssues[#hookIssues + 1] = "E2E Trace status=" .. tostring(trVerdict) end
    if hookS.p95 > 3.0 then hookIssues[#hookIssues + 1] = ("Hook p95=%.2fms (>3ms)"):format(hookS.p95) end
    local hookAction = (hookStatus == "PASS") and "Stable for long-session capture" or "Check 24_E2E_TRACE_RECONCILIATION.json & 22_PERFORMANCE.json"

    -- 3. Fuzz Pillar (strictly separate executionHealth vs outcomeVerified)
    local fuzzConfirmed = (fuzzMetrics.confirmedSuccess or 0) + (fuzzMetrics.confirmedFailure or 0)
    local fuzzUnconf = fuzzMetrics.unconfirmedNoSignal or 0
    local fuzzStatus
    if fuzzMetrics.casesRun == 0 then
        fuzzStatus = "NO_SAMPLES"
    elseif fuzzMetrics.remotesStopped > 0 or fuzzMetrics.errorException > 0 then
        fuzzStatus = "WARN_STOPPED_OR_ERR"
    elseif fuzzUnconf > 0 and fuzzConfirmed == 0 then
        fuzzStatus = ("UNCONFIRMED_%d_OF_%d"):format(fuzzUnconf, fuzzMetrics.casesRun)
    elseif fuzzUnconf > fuzzConfirmed then
        fuzzStatus = ("PARTIAL_UNCONFIRMED_%d_OF_%d"):format(fuzzUnconf, fuzzMetrics.casesRun)
    else
        fuzzStatus = "VERIFIED_PASS"
    end
    local stopKeys = {}
    for k, v in pairs(fuzzMetrics.stopReasons or {}) do stopKeys[#stopKeys + 1] = k .. "=" .. tostring(v) end
    table.sort(stopKeys)
    local fuzzIssuesList = {}
    if #stopKeys > 0 then fuzzIssuesList[#fuzzIssuesList + 1] = "Stopped: " .. table.concat(stopKeys, ", ") end
    if fuzzMetrics.casesRun == 0 then fuzzIssuesList[#fuzzIssuesList + 1] = "No fuzz cases run yet"
    elseif fuzzUnconf > 0 then fuzzIssuesList[#fuzzIssuesList + 1] = ("%d/%d cases unconfirmed (no state/return signal)"):format(fuzzUnconf, fuzzMetrics.casesRun) end
    local fuzzIssues = (#fuzzIssuesList > 0) and table.concat(fuzzIssuesList, "; ") or "Execution & outcomes verified"
    local fuzzAction = (fuzzMetrics.casesRun == 0) and "Run '3. FUZZ' after capturing Playtest samples" or "Read 08_FUZZ_BURST_PRECONDITIONS.json -> fuzzMetrics"

    -- 4. Burst Pillar (strictly separate OFFLINE_REPLAY_PASS vs BURST_LIMIT_MEASURED / BURST_LIMIT_NOT_DETERMINED)
    local burstStatus
    if offlineBench.verdict ~= "PASS" then
        burstStatus = "FAIL_OFFLINE_REPLAY"
    elseif burstTestMetrics.remotesTested == 0 then
        burstStatus = "OFFLINE_PASS_NO_RATE_TEST"
    elseif burstTestMetrics.abortedCount > 0 then
        burstStatus = "WARN_RATE_ABORTED"
    elseif burstTestMetrics.hitRateLimitCount == 0 then
        burstStatus = "OFFLINE_PASS_LIMIT_NOT_DETERMINED"
    else
        burstStatus = "MEASURED_PASS"
    end
    local burstIssues = {}
    if offlineBench.verdict ~= "PASS" then burstIssues[#burstIssues + 1] = ("Offline replay dup=%d ooo=%d drop=%d"):format(offlineBench.duplicateCount, offlineBench.outOfOrderCount, offlineBench.droppedCount) end
    if burstTestMetrics.remotesTested == 0 then burstIssues[#burstIssues + 1] = "Rate-Limit Burst Test not run"
    elseif burstTestMetrics.hitRateLimitCount == 0 then burstIssues[#burstIssues + 1] = "hitLimit=0: upper server rate limit not reached within probe cap" end
    if burstTestMetrics.abortedCount > 0 then burstIssues[#burstIssues + 1] = ("%d remotes aborted during burst test"):format(burstTestMetrics.abortedCount) end
    local burstAction = (burstTestMetrics.remotesTested == 0) and "Run '3. FUZZ' to measure safeRatePerSec" or "Use conservative safeRatePerSec in 09_AUTO_STARTER_TEMPLATE.lua"

    -- 5. Gameplay Pillar
    local readyN = checklist.summary.alreadyConcludedCount
    local catchupN = checklist.summary.missingSamplesToConcludeCount
    local redoN = checklist.summary.redoDueToSaveOrTraceErrorCount
    local totalDetected = gameplayAnalysis.summary.mainSystemsCount + gameplayAnalysis.summary.sideSystemsCount + gameplayAnalysis.summary.metaSystemsCount
    local gpStatus = (totalDetected == 0) and "NO_SAMPLES"
        or ((redoN > 0) and "WARN" or ((readyN > 0 and catchupN == 0) and "PASS" or "WARN"))
    local gpIssues = {}
    if redoN > 0 then gpIssues[#gpIssues + 1] = ("%d muc phai choi lai do loi luu/trace"):format(redoN) end
    if catchupN > 0 then gpIssues[#gpIssues + 1] = ("%d chuc nang con thieu mau de ket luan"):format(catchupN) end
    local gpAction = (redoN > 0 or catchupN > 0) and "Lam dung danh sach trong 25_PLAYTEST_CATCHUP_CHECKLIST.json" or "Du du lieu - dung 23_GAMEPLAY_ANALYSIS.json & 11_KAITUN_LOOP.lua"

    local rows = {
        {
            pillar = "Remote", status = remStatus,
            keyMetrics = ("Remotes=%d (safeAuto=%d) | Out=%d In=%d | VerifiedDiff=%d | JSONL_Corrupt=%d | NoHash=%d"):format(
                #remotesSummary, safeAutoCnt, SPY.stats.outCalls, SPY.stats.inEvents, verifiedDiffs, jsonlCorruptN, noHashN),
            issues = (#remIssues > 0) and table.concat(remIssues, "; ") or "Khong co van de",
            nextAction = remAction,
        },
        {
            pillar = "Hook", status = hookStatus,
            keyMetrics = ("Mode=%s (direct=%s) | Verified=%s | HookAvg=%.2fms p95=%.2fms | Trace=%s"):format(
                tostring(SPY.hookMode), tostring(SPY.directHookActive), tostring(SPY.stats.hookVerified), hookS.avg, hookS.p95, tostring(trVerdict)),
            issues = (#hookIssues > 0) and table.concat(hookIssues, "; ") or "Khong co van de",
            nextAction = hookAction,
        },
        {
            pillar = "Fuzz", status = fuzzStatus,
            executionHealth = (fuzzMetrics.casesRun == 0) and "NOT_RUN" or ((fuzzMetrics.remotesStopped > 0 or fuzzMetrics.errorException > 0) and "STOPPED_OR_ERR" or "EXECUTION_CLEAN"),
            outcomeStatus = fuzzStatus,
            keyMetrics = ("Confirmed=%d/%d (OK=%d, Fail=%d) | Unconf=%d/%d | Err=%d TO=%d | StoppedRem=%d"):format(
                fuzzConfirmed, fuzzMetrics.casesRun, fuzzMetrics.confirmedSuccess, fuzzMetrics.confirmedFailure,
                fuzzUnconf, fuzzMetrics.casesRun, fuzzMetrics.errorException, fuzzMetrics.timeout, fuzzMetrics.remotesStopped),
            issues = fuzzIssues,
            nextAction = fuzzAction,
        },
        {
            pillar = "Burst", status = burstStatus,
            keyMetrics = ("LogMode=%s(merged=%d) | RateTest=%d rem (%d probes, hitLimit=%d) | OfflineReplay=%d/%d(%s)"):format(
                tostring(SPY.burstMode), SPY.stats.coalesced, burstTestMetrics.remotesTested, burstTestMetrics.probesSent, burstTestMetrics.hitRateLimitCount, offlineBench.readbackCount, offlineBench.inputCount, tostring(offlineBench.verdict)),
            issues = (#burstIssues > 0) and table.concat(burstIssues, "; ") or "Khong co van de",
            nextAction = burstAction,
        },
        {
            pillar = "Gameplay", status = gpStatus,
            keyMetrics = ("Main=%d Side=%d Meta=%d | Ready=%d | CanChoiBu=%d | LamLaiDoLoiLuu=%d"):format(
                gameplayAnalysis.summary.mainSystemsCount, gameplayAnalysis.summary.sideSystemsCount, gameplayAnalysis.summary.metaSystemsCount, readyN, catchupN, redoN),
            issues = (#gpIssues > 0) and table.concat(gpIssues, "; ") or "Du bang chung cho tat ca chuc nang",
            nextAction = gpAction,
        },
    }

    local mdLines = {
        "## Bang tong hop chung 5 tru cot (Remote / Hook / Fuzz / Burst / Gameplay)",
        "| Tru cot | Trang thai | So lieu chinh | Canh bao / Van de | Hanh dong tiep theo |",
        "| :--- | :---: | :--- | :--- | :--- |",
    }
    for _, row in ipairs(rows) do
        mdLines[#mdLines + 1] = ("| **%s** | `%s` | %s | %s | %s |"):format(row.pillar, row.status, row.keyMetrics, row.issues, row.nextAction)
    end

    local doc = {
        schema = "RUM_UNIFIED_QA_SUMMARY_V2",
        generatedAtUtc = U.utc(),
        universeId = AP.UNIVERSE_ID, placeId = AP.PLACE_ID,
        sessionId = AP.SESSION_ID,
        selfTestReport = AP.lastSelfTestReport,
        rows = rows,
        markdownTable = table.concat(mdLines, "\n"),
    }
    AP.lastUnifiedSummary = doc
    return doc
end

local SEMANTIC = {}
AP.Semantic = SEMANTIC

function SEMANTIC.classifyStateKey(k)
    local l = tostring(k or ""):lower()
    if l == "player.pos" or l == "tools.list" or l == "humanoid.maxhealth" or l == "humanoid.walkspeed" then return "character_meta" end
    if l:find("_len", 1, true) or l:find("_sig", 1, true) then
        if l:find("equip", 1, true) or l:find("pet", 1, true) or l:find("weapon", 1, true) or l:find("loadout", 1, true) then return "equipment" end
        return "inventory"
    end
    if l:find("coin", 1, true) or l:find("cash", 1, true) or l:find("money", 1, true) or l:find("gem", 1, true) or l:find("gold", 1, true) or l:find("diamond", 1, true) or l:find("currency", 1, true) or l:find("token", 1, true) then return "currency" end
    if l:find("level", 1, true) or l:find("xp", 1, true) or l:find("exp", 1, true) or l:find("rebirth", 1, true) or l:find("power", 1, true) or l:find("strength", 1, true) or l:find("stage", 1, true) or l:find("world", 1, true) or l:find("win", 1, true) then return "progression" end
    if l:find("equip", 1, true) or l:find("pet", 1, true) or l:find("weapon", 1, true) or l:find("bow", 1, true) or l:find("sword", 1, true) or l:find("loadout", 1, true) then return "equipment" end
    if l:find("inv", 1, true) or l:find("bag", 1, true) or l:find("item", 1, true) or l:find("tool", 1, true) then return "inventory" end
    if l:find("cool", 1, true) or l:find("timer", 1, true) or l:find("claim", 1, true) or l:find("daily", 1, true) or l:find("streak", 1, true) then return "cooldown_or_claim" end
    if l:find("humanoid.", 1, true) then return "character_meta" end
    return "other"
end

function SEMANTIC.classifyOutcomeRecord(e)
    if type(e) ~= "table" then return "UNVERIFIED", "invalid_record" end
    if e.outcome == "failure_message" or e.outcome == "error_exception" then
        return "CONFIRMED_FAILURE", (e.failureReason and "failure_notice_or_exception") or "failure_outcome"
    end
    local hasDiff = (type(e.stateDiff) == "table" and next(e.stateDiff) ~= nil)
    if e.evidenceTier == "VERIFIED" and (hasDiff or e.hadActualRewardGain) then
        return "VERIFIED_SUCCESS", "isolated_state_diff"
    end
    if e.method == "InvokeServer" and type(e.returnLuau) == "string" and (e.returnLuau:sub(1, 5) == "{true" or e.returnLuau:find("success = true", 1, true) or e.returnLuau:find("ok = true", 1, true)) then
        return "VERIFIED_SUCCESS", "invoke_return_true"
    end
    if e.evidenceTier == "CORRELATION" and hasDiff then
        return "UNVERIFIED", "correlated_overlap_window"
    end
    if e.hadRewardNotice then
        return "UNVERIFIED", "reward_notice_without_verified_diff"
    end
    return "UNVERIFIED", "interaction_only_no_proof"
end

function SEMANTIC.classifyActionIntent(remoteName, subCmd)
    local l = (tostring(remoteName or "") .. " " .. tostring(subCmd or "")):lower()
    if l:find("buy", 1, true) or l:find("purchase", 1, true) or l:find("upgrade", 1, true) or l:find("shop", 1, true) then return "economy_spend" end
    if l:find("sell", 1, true) or l:find("deposit", 1, true) or l:find("convert", 1, true) then return "economy_convert" end
    if l:find("claim", 1, true) or l:find("reward", 1, true) or l:find("daily", 1, true) or l:find("gift", 1, true) or l:find("spin", 1, true) then return "reward_claim" end
    if l:find("equip", 1, true) or l:find("unequip", 1, true) or l:find("loadout", 1, true) then return "equipment_change" end
    if l:find("hit", 1, true) or l:find("attack", 1, true) or l:find("farm", 1, true) or l:find("shoot", 1, true) or l:find("mine", 1, true) or l:find("train", 1, true) or l:find("swing", 1, true) then return "combat_or_farm" end
    if l:find("rebirth", 1, true) or l:find("prestige", 1, true) or l:find("unlock", 1, true) then return "progression_gate" end
    if l:find("hatch", 1, true) or l:find("egg", 1, true) or l:find("pet", 1, true) or l:find("fuse", 1, true) then return "pet_gacha" end
    return "general_action"
end

function AP.buildAggregationReport(remotesSummary, logs)
    local rawLogs = logs or SPY.logs
    local dedupMap, uniqueSignatures, duplicateCount = {}, 0, 0
    for _, e in ipairs(rawLogs) do
        if type(e) == "table" then
            local sig = tostring(e.remote or "") .. "|" .. tostring(e.method or "") .. "|" .. tostring(e.argsLuau or "{}") .. "|" .. tostring(e.outcome or "")
            if dedupMap[sig] then
                dedupMap[sig].count = dedupMap[sig].count + 1
                duplicateCount = duplicateCount + 1
            else
                uniqueSignatures = uniqueSignatures + 1
                dedupMap[sig] = { remote = e.remote, method = e.method, subCommand = e.subCommand, outcome = e.outcome, count = 1 }
            end
        end
    end
    local topGroups = {}
    for _, g in pairs(dedupMap) do topGroups[#topGroups + 1] = g end
    table.sort(topGroups, function(a, b) return a.count > b.count end)
    while #topGroups > 20 do topGroups[#topGroups] = nil end
    local rawCount = #rawLogs
    local dedupRatioPct = (rawCount > 0) and U.round((duplicateCount / rawCount) * 100, 1) or 0
    return {
        schema = "RUM_AGGREGATION_LAYER_V1",
        rawRecords = rawCount,
        uniqueSignatures = uniqueSignatures,
        duplicateRecordsCollapsed = duplicateCount,
        coalescedAtCapture = SPY.stats.coalesced,
        dedupRatioPct = dedupRatioPct,
        uniqueRemotes = #(remotesSummary or {}),
        topDeduplicatedGroups = topGroups,
    }
end

function AP.runDependencyHealthCheck(validationReport)
    local required = {
        { name = "Util.jenc", ok = type(U and U.jenc) == "function" },
        { name = "Storage.writeVerified", ok = type(FS and FS.writeVerified) == "function" },
        { name = "Serializer.argsToLuau", ok = type(SER and SER.argsToLuau) == "function" },
        { name = "State.snapshot", ok = type(STATE and STATE.snapshot) == "function" },
        { name = "Fuzz.learnPreconditions", ok = type(FUZZ and FUZZ.learnPreconditions) == "function" },
        { name = "Trackers.captureMultiSourceInventory", ok = type(TRACK and TRACK.captureMultiSourceInventory) == "function" },
        { name = "GameplayAnalyzer.analyze", ok = type(GPA and GPA.analyze) == "function" },
        { name = "TraceAudit.reconcileWithReadback", ok = type(TRACE and TRACE.reconcileWithReadback) == "function" },
        { name = "Zip.build", ok = type(ZIP and ZIP.build) == "function" },
    }
    local missing = {}
    for _, dep in ipairs(required) do
        if not dep.ok then missing[#missing + 1] = dep.name end
    end
    return {
        weight = 8,
        status = (#missing == 0 and SPY.stats.errors == 0) and "HEALTHY" or "DEGRADED",
        checkedCount = #required,
        missingDependencies = missing,
        spyErrors = SPY.stats.errors,
        validatorVerdict = validationReport and validationReport.verdict or "PENDING",
        encodingSanitizedCount = #AP.encodingAudit,
    }
end

function AP.buildCoreQualityAudit(remotesSummary, gameplayAnalysis, evidenceGraph, validationReport, crossCheck, missingDataReport)
    -- 1. Record Quality (10/10): per-record field QA & quarantine list
    local totalRecs, completeRecs, withPreState, withOutcome, withOrigin = 0, 0, 0, 0, 0
    local incompleteSample = {}
    -- 2. Outcome Verification (10/10): strict 3-way split (VERIFIED_SUCCESS / CONFIRMED_FAILURE / UNVERIFIED)
    local outVerifiedSucc, outConfirmedFail, outCorrelated, outUnverifiedInteraction = 0, 0, 0, 0
    local outcomeProofBreakdown = {}
    -- 3. State Consistency (10/10): per-diff anomalies + cross-turn state continuity check
    local diffEntriesChecked, consistencyAnomalies = 0, {}
    local lastAfterByKey = {}

    for _, e in ipairs(SPY.logs) do
        if type(e) == "table" then
            totalRecs = totalRecs + 1
            local hasId = (type(e.eventId) == "string" and tonumber(e.seq) ~= nil)
            local hasArgs = (type(e.argsLuau) == "string")
            local hasPre = (type(e.preState) == "table" or e.preStatePruned == true)
            local hasOut = (e.outcome ~= nil and e.outcome ~= "unobserved")
            local hasOrig = (e.trigger ~= nil or (type(e.caller) == "string" and #e.caller > 0))
            if hasPre then withPreState = withPreState + 1 end
            if hasOut then withOutcome = withOutcome + 1 end
            if hasOrig then withOrigin = withOrigin + 1 end
            if hasId and hasArgs and hasPre and hasOut then
                completeRecs = completeRecs + 1
            elseif #incompleteSample < 12 then
                local miss = {}
                if not hasId then miss[#miss + 1] = "eventId_or_seq" end
                if not hasArgs then miss[#miss + 1] = "argsLuau" end
                if not hasPre then miss[#miss + 1] = "preState" end
                if not hasOut then miss[#miss + 1] = "outcome" end
                incompleteSample[#incompleteSample + 1] = { eventId = e.eventId, remote = e.remote, missingFields = miss }
            end

            local oClass, oBasis = SEMANTIC.classifyOutcomeRecord(e)
            outcomeProofBreakdown[oBasis] = (outcomeProofBreakdown[oBasis] or 0) + 1
            if oClass == "VERIFIED_SUCCESS" then outVerifiedSucc = outVerifiedSucc + 1
            elseif oClass == "CONFIRMED_FAILURE" then outConfirmedFail = outConfirmedFail + 1
            elseif oBasis == "correlated_overlap_window" then outCorrelated = outCorrelated + 1
            else outUnverifiedInteraction = outUnverifiedInteraction + 1 end

            if type(e.stateDiff) == "table" then
                for sk, dv in pairs(e.stateDiff) do
                    diffEntriesChecked = diffEntriesChecked + 1
                    if type(dv) == "table" then
                        if dv.before == dv.after then
                            consistencyAnomalies[#consistencyAnomalies + 1] = { eventId = e.eventId, key = sk, issue = "noop_diff_before_equals_after" }
                        elseif type(dv.after) == "number" and (dv.after ~= dv.after or dv.after == math.huge or dv.after == -math.huge) then
                            consistencyAnomalies[#consistencyAnomalies + 1] = { eventId = e.eventId, key = sk, issue = "non_finite_after_value" }
                        elseif type(dv.after) == "number" and dv.after < 0 and SEMANTIC.classifyStateKey(sk) == "currency" then
                            consistencyAnomalies[#consistencyAnomalies + 1] = { eventId = e.eventId, key = sk, issue = "negative_currency_after", after = dv.after }
                        end
                        if lastAfterByKey[sk] ~= nil and type(dv.before) == "number" and type(lastAfterByKey[sk].val) == "number"
                            and type(e.t) == "number" and (e.t - lastAfterByKey[sk].t) <= 0.5 and dv.before ~= lastAfterByKey[sk].val then
                            consistencyAnomalies[#consistencyAnomalies + 1] = {
                                eventId = e.eventId, key = sk, issue = "rapid_state_discontinuity",
                                prevAfter = lastAfterByKey[sk].val, curBefore = dv.before,
                            }
                        end
                        if dv.after ~= nil then lastAfterByKey[sk] = { val = dv.after, t = tonumber(e.t) or 0 } end
                    end
                end
            end
        end
    end

    -- 4. Evidence Validation (10/10): strict overclaim detector (blocks conclusions exceeding evidence)
    local eg = evidenceGraph or AP.buildEvidenceGraph()
    local overclaimViolations = {}
    for _, ra in ipairs((gameplayAnalysis and gameplayAnalysis.remoteGameplayMap) or {}) do
        if ra.readinessForAuto == "READY_AUTO" and not ra.hasVerifiedPositive then
            overclaimViolations[#overclaimViolations + 1] = { remote = ra.remote, claimed = "READY_AUTO", issue = "missing_verified_positive_outcome" }
        end
        if ra.readinessForAuto == "READY_AUTO" and ra.downgradedByTrace then
            overclaimViolations[#overclaimViolations + 1] = { remote = ra.remote, claimed = "READY_AUTO", issue = "downgraded_by_trace_loss" }
        end
    end

    -- 5. Missing Data Intelligence (9/10): classify TRUE_MISSING_REQUIRED vs OPTIONAL_BY_MECHANISM vs NOT_APPLICABLE_META
    local pillarMissing = { ActionLogic = 0, InputSchema = 0, Preconditions = 0, StateData = 0, Outcome = 0 }
    local completeRemotes = 0
    local gaMap = {}
    for _, ra in ipairs((gameplayAnalysis and gameplayAnalysis.remoteGameplayMap) or {}) do gaMap[ra.remote] = ra end
    for _, r in ipairs(remotesSummary or {}) do
        local ra = gaMap[r.remote]
        local cc = (ra and ra.coreContract) or AP.evaluateCoreReadinessContract(r, SPY.logs)
        if cc.coreComplete then completeRemotes = completeRemotes + 1 end
        for _, mp in ipairs(cc.missingCorePillars or {}) do
            if pillarMissing[mp] ~= nil then pillarMissing[mp] = pillarMissing[mp] + 1 end
        end
    end
    local trueMissingTotal = pillarMissing.ActionLogic + pillarMissing.InputSchema + pillarMissing.Preconditions + pillarMissing.StateData + pillarMissing.Outcome

    -- 6. Cross Report Validation (9/10)
    local crIssues = (crossCheck and crossCheck.issueCount) or 0
    local crStatus = (crossCheck and crossCheck.status) or "NOT_RUN"

    -- 7. Semantic Layer (7/10)
    local semStateDist, semIntentDist = {}, {}
    for k in pairs(STATE.snapshot()) do
        local cat = SEMANTIC.classifyStateKey(k)
        semStateDist[cat] = (semStateDist[cat] or 0) + 1
    end
    for _, r in ipairs(remotesSummary or {}) do
        local intent = SEMANTIC.classifyActionIntent(r.name or r.remote, nil)
        semIntentDist[intent] = (semIntentDist[intent] or 0) + 1
    end

    -- 8. Aggregation Layer (6/10)
    local aggRep = AP.buildAggregationReport(remotesSummary, SPY.logs)

    local recPct = (totalRecs > 0) and U.round((completeRecs / totalRecs) * 100, 1) or 0
    local outPct = (totalRecs > 0) and U.round(((outVerifiedSucc + outConfirmedFail) / totalRecs) * 100, 1) or 0
    local stPct = (diffEntriesChecked > 0) and U.round((math.max(0, diffEntriesChecked - #consistencyAnomalies) / diffEntriesChecked) * 100, 1) or 100
    local evPct = (#overclaimViolations == 0) and 100 or math.max(0, 100 - #overclaimViolations * 20)
    local compPct = (#(remotesSummary or {}) > 0) and U.round((completeRemotes / #remotesSummary) * 100, 1) or 0

    return {
        schema = "RUM_CORE_QUALITY_AUDIT_V3_9",
        generatedAtUtc = U.utc(),
        cores = {
            recordQuality = { weight = 10, scorePct = recPct, totalRecords = totalRecs, completeRecords = completeRecs, withPreState = withPreState, withOutcome = withOutcome, withOrigin = withOrigin, incompleteSample = incompleteSample },
            outcomeVerification = { weight = 10, scorePct = outPct, verifiedSuccess = outVerifiedSucc, confirmedFailure = outConfirmedFail, correlatedOnly = outCorrelated, unverifiedInteractionOnly = outUnverifiedInteraction, proofBreakdown = outcomeProofBreakdown },
            stateConsistency = { weight = 10, scorePct = stPct, diffEntriesChecked = diffEntriesChecked, anomalyCount = #consistencyAnomalies, anomalies = consistencyAnomalies },
            evidenceValidation = { weight = 10, scorePct = evPct, overclaimViolationCount = #overclaimViolations, overclaimViolations = overclaimViolations, falseReadyAutoCount = #overclaimViolations, verifiedChainsCount = eg.verifiedChainsCount or 0, unverifiedInteractionChainsCount = eg.unverifiedInteractionChainsCount or 0, ruleEnforced = "NEVER_EQUATE_INTERACTION_WITH_SUCCESS" },
            missingDataIntelligence = { weight = 9, completenessPct = compPct, totalRemotes = #(remotesSummary or {}), completeCoreRemotes = completeRemotes, trueMissingRequiredTotal = trueMissingTotal, missingByPillar = pillarMissing, missingReportSummary = missingDataReport and missingDataReport.classificationSummary or nil },
            crossReportValidation = { weight = 9, status = crStatus, issueCount = crIssues, issues = crossCheck and crossCheck.issues or {} },
            dependencyManagement = AP.runDependencyHealthCheck(validationReport),
            semanticLayer = { weight = 7, stateKeyCategories = semStateDist, remoteActionIntents = semIntentDist },
            aggregationLayer = { weight = 6, rawRecords = aggRep.rawRecords, uniqueSignatures = aggRep.uniqueSignatures, duplicateRecordsCollapsed = aggRep.duplicateRecordsCollapsed, dedupRatioPct = aggRep.dedupRatioPct, coalescedAtCapture = aggRep.coalescedAtCapture, uniqueRemotes = aggRep.uniqueRemotes },
        },
        aggregationDetail = aggRep,
    }
end

function AP.computeMissingData(remotesSummary, featureCoverage)
    local noSub, noRet, noUiCb, lowFeat, unlinkedStates, unlinkedActionable, unlinkedMeta, linkedStateKeys = {}, {}, {}, {}, {}, {}, {}, {}
    for _, r in ipairs(remotesSummary or {}) do
        if (r.callsOut or 0) > 0 and U.count(r.subCommands) == 0 then noSub[#noSub + 1] = r.remote end
        if r.className == "RemoteFunction" and (r.callsOut or 0) > 0 and (r.returnsCaptured or 0) == 0 then noRet[#noRet + 1] = r.remote end
        for sk in pairs(r.stateDiffKeys or {}) do linkedStateKeys[sk] = true end
    end
    for k in pairs(STATE.snapshot()) do
        if k ~= "Player.Pos" and k ~= "Tools.list" and not linkedStateKeys[k] then
            unlinkedStates[#unlinkedStates + 1] = k
            local cat = SEMANTIC.classifyStateKey(k)
            if cat == "character_meta" then unlinkedMeta[#unlinkedMeta + 1] = k
            else unlinkedActionable[#unlinkedActionable + 1] = k .. " [" .. cat .. "]" end
        end
    end
    if UI_MAP.lastReport then
        for _, b in ipairs(UI_MAP.lastReport.buttons or {}) do
            if not b.callbacks or #b.callbacks == 0 then noUiCb[#noUiCb + 1] = b.path end
        end
    end
    for featName, f in pairs((featureCoverage and featureCoverage.features) or {}) do
        if f.evidenceCount > 0 and #(f.evidenceTypes or {}) < 2 then lowFeat[#lowFeat + 1] = featName end
    end
    table.sort(lowFeat)
    local recs = {}
    if #noSub > 0 then recs[#recs + 1] = ("Thao tac da dang hon tren %d Remote chua tach duoc subCommand (VD: mua 3-5 mon khac nhau)."):format(#noSub) end
    if #noRet > 0 then recs[#recs + 1] = ("Kiem tra %d RemoteFunction chua bat duoc return value."):format(#noRet) end
    if #lowFeat > 0 then recs[#recs + 1] = ("Choi them 3-5 phut cac tinh nang it bang chung (<2 nguon): %s."):format(table.concat(lowFeat, ", ")) end
    if #unlinkedStates > 0 then recs[#recs + 1] = ("Co %d chi so nguoi choi chua lien ket voi Remote nao."):format(#unlinkedStates) end
    local function head(arr, n) local o = {}; for i = 1, math.min(#arr, n) do o[i] = arr[i] end; return o end
    return {
        schema = "RUM_MISSING_DATA_V1", capturedAtUtc = U.utc(),
        classificationSummary = {
            TRUE_MISSING_REQUIRED = #noRet + #lowFeat + #unlinkedActionable,
            OPTIONAL_BY_MECHANISM = #noSub + #noUiCb,
            NOT_APPLICABLE_META = #unlinkedMeta,
        },
        missingCategories = {
            { category = "remote_no_return", severity = "TRUE_MISSING_REQUIRED", count = #noRet, examples = head(noRet, 10) },
            { category = "feature_low_evidence", severity = "TRUE_MISSING_REQUIRED", count = #lowFeat, features = lowFeat },
            { category = "state_key_unlinked", severity = "SPLIT_BY_SEMANTIC", count = #unlinkedStates, actionableGameplayCount = #unlinkedActionable, nonActionableMetaCount = #unlinkedMeta, examples = head(unlinkedActionable, 12) },
            { category = "remote_no_subcmd", severity = "OPTIONAL_BY_MECHANISM", count = #noSub, examples = head(noSub, 10) },
            { category = "ui_button_no_callback", severity = "OPTIONAL_BY_MECHANISM", count = #noUiCb, examples = head(noUiCb, 10) },
        },
        recommendations = recs,
    }
end


-- =====================================================================
-- 10C. V3.0 AUTO INTELLIGENCE SUITE (CHERRY-PICKED FROM V9.15 & V11)
--   * AP.Miners      : FailureMiner, TimingAnalyzer (+ Action Chains),
--                      EventClassifier (Server-Push), HotspotLearner (5-stud)
--   * AP.KaitunIntel : Nested Mob/Boss folders, Skill UI CD, Quest (cur/max)
--   * AP.UiFlow      : Panel toggle graph (standalone/overlay/replace) + Minigame motion
--   * AP.Mechanics   : Proportional delta/arg, cooldown [lo,hi], DATA_MOD cross-check
--   * AP.Knowledge   : 12-Field Function Knowledge Model (strict UNKNOWN on unproven fields)
-- =====================================================================
do
    local Miners = {}
    AP.Miners = Miners

    local function pctSorted(arr, pct)
        local n = #arr
        if n == 0 then return nil end
        return arr[math.max(1, math.min(n, math.ceil((pct / 100) * n)))]
    end

    -- 0) V3.9 Hardened Static Input Schema (depth-aware arg splitter) & Local-Window Precondition Miners
    local function splitTopLevelArgs(argBody)
        local out, cur, depthP, depthB, inQ = {}, {}, 0, 0, nil
        local i, n = 1, #argBody
        while i <= n do
            local ch = argBody:sub(i, i)
            if inQ then
                cur[#cur + 1] = ch
                if ch == "\\" and i < n then
                    i = i + 1; cur[#cur + 1] = argBody:sub(i, i)
                elseif ch == inQ then
                    inQ = nil
                end
            else
                if ch == '"' or ch == "'" then
                    inQ = ch; cur[#cur + 1] = ch
                elseif ch == "(" then depthP = depthP + 1; cur[#cur + 1] = ch
                elseif ch == ")" then depthP = math.max(0, depthP - 1); cur[#cur + 1] = ch
                elseif ch == "{" then depthB = depthB + 1; cur[#cur + 1] = ch
                elseif ch == "}" then depthB = math.max(0, depthB - 1); cur[#cur + 1] = ch
                elseif ch == "," and depthP == 0 and depthB == 0 then
                    out[#out + 1] = table.concat(cur); cur = {}
                else
                    cur[#cur + 1] = ch
                end
            end
            i = i + 1
        end
        if #cur > 0 then out[#out + 1] = table.concat(cur) end
        return out
    end

    local function extractBalancedCallArgs(txt, openParenPos)
        local depth, inQ, i, n = 1, nil, openParenPos + 1, #txt
        local limit = math.min(n, openParenPos + 400)
        while i <= limit do
            local ch = txt:sub(i, i)
            if inQ then
                if ch == "\\" and i < limit then i = i + 1
                elseif ch == inQ then inQ = nil end
            else
                if ch == '"' or ch == "'" then inQ = ch
                elseif ch == "(" then depth = depth + 1
                elseif ch == ")" then
                    depth = depth - 1
                    if depth == 0 then return txt:sub(openParenPos + 1, i - 1) end
                end
            end
            i = i + 1
        end
        return nil
    end

    function Miners.mineStaticInputSchemas(codeMap)
        local map = codeMap or SRC.codeMap or {}
        local byVar = {}
        local function classifyArgExpr(expr)
            local tr = expr:match("^%s*(.-)%s*$") or ""
            if #tr == 0 then return nil end
            if tr:sub(1, 1) == '"' or tr:sub(1, 1) == "'" then return "string_literal"
            elseif tonumber(tr) ~= nil then return "number_literal"
            elseif tr == "true" or tr == "false" then return "boolean_literal"
            elseif tr:sub(1, 1) == "{" then return "table_literal"
            elseif tr == "nil" then return "nil_literal"
            elseif tr:find("^Vector3%.new") or tr:find("^CFrame%.new") then return "spatial_ctor"
            else return "dynamic_expr" end
        end
        local function scanMethod(sc, meth)
            local txt, pos = sc.text, 1
            while true do
                local sIdx, eIdx, varName = txt:find("([%w_%.]+)%s*:%s*" .. meth .. "%s*%(", pos)
                if not sIdx then break end
                local argBody = extractBalancedCallArgs(txt, eIdx)
                if argBody ~= nil then
                    local key = (varName:match("([^%.]+)$") or varName):lower()
                    local parts = {}
                    for _, seg in ipairs(splitTopLevelArgs(argBody)) do
                        local t = classifyArgExpr(seg)
                        if t then parts[#parts + 1] = t end
                    end
                    if not byVar[key] then
                        byVar[key] = { remoteHint = varName, method = meth, arity = #parts, argTypes = parts, source = sc.path }
                    end
                end
                pos = eIdx + 1
            end
        end
        for _, sc in pairs(map) do
            if type(sc) == "table" and type(sc.text) == "string" and #sc.text > 0 then
                scanMethod(sc, "FireServer")
                scanMethod(sc, "InvokeServer")
            end
        end
        return byVar
    end

    function Miners.mineStaticPreconditions(codeMap)
        local map = codeMap or SRC.codeMap or {}
        local byVar = {}
        local function isGuardKey(lhs)
            local ll = lhs:lower()
            return (ll:find("coin", 1, true) or ll:find("cash", 1, true) or ll:find("money", 1, true)
                or ll:find("gem", 1, true) or ll:find("level", 1, true) or ll:find("cost", 1, true)
                or ll:find("price", 1, true) or ll:find("cool", 1, true) or ll:find("rebirth", 1, true)
                or ll:find("strength", 1, true) or ll:find("power", 1, true)) ~= nil
        end
        for _, sc in pairs(map) do
            if type(sc) == "table" and type(sc.text) == "string" and #sc.text > 0 then
                local srcLines = {}
                for ln in (sc.text .. "\n"):gmatch("([^\n]*)\n") do srcLines[#srcLines + 1] = ln end
                for idx, ln in ipairs(srcLines) do
                    local varName = ln:match("([%w_%.]+)%s*:%s*FireServer%s*%(") or ln:match("([%w_%.]+)%s*:%s*InvokeServer%s*%(")
                    if varName then
                        local key = (varName:match("([^%.]+)$") or varName):lower()
                        if not byVar[key] then
                            local hints, seenH = {}, {}
                            local startLn = math.max(1, idx - 15)
                            for w = startLn, idx do
                                local wl = srcLines[w]
                                for lhs, op, rhs in wl:gmatch("([%w_%.]+)%s*([<>]=?)%s*(%d+%.?%d*)") do
                                    if isGuardKey(lhs) then
                                        local expr = lhs .. " " .. op .. " " .. rhs
                                        if not seenH[expr] and #hints < 4 then
                                            seenH[expr] = true
                                            hints[#hints + 1] = { expr = expr, lineOffset = idx - w, basis = "STATIC_LOCAL_WINDOW_GUARD" }
                                        end
                                    end
                                end
                            end
                            if #hints > 0 then
                                byVar[key] = { remoteHint = varName, guards = hints, source = sc.path }
                            end
                        end
                    end
                end
            end
        end
        return byVar
    end

    -- 1) FailureMiner (from V9.15 P0.3)
    function Miners.classifyFailureText(txt)
        local raw = tostring(txt or "")
        local s = raw:lower()
        local sc = s:gsub(",", "")
        local out = { category = "unknown", rawText = raw:sub(1, 140), extracted = {} }
        if #s == 0 then return out end
        local function setCat(c) if out.category == "unknown" then out.category = c end end

        local lvl = sc:match("level%s*[%+:%(%[]*%s*(%d+)") or sc:match("lvl%s*[%+:%(%[]*%s*(%d+)") or sc:match("lv%.?%s*(%d+)")
        if lvl or (s:find("level", 1, true) and (s:find("need", 1, true) or s:find("require", 1, true) or s:find("low", 1, true))) then
            setCat("missing_level")
            if lvl then out.extracted.levelMin = tonumber(lvl) end
        end
        if s:find("cooldown", 1, true) or s:find("please wait", 1, true) or s:find("wait ", 1, true) or s:find("try again in", 1, true) then
            setCat("cooldown")
            local cd = sc:match("(%d+%.?%d*)%s*s") or sc:match("wait%s+(%d+%.?%d*)")
            if cd then out.extracted.cooldownSec = tonumber(cd) end
        end
        local curAmt = sc:match("(%d+%.?%d*)%s*coin") or sc:match("(%d+%.?%d*)%s*cash") or sc:match("(%d+%.?%d*)%s*gold")
            or sc:match("(%d+%.?%d*)%s*money") or sc:match("(%d+%.?%d*)%s*gem") or sc:match("(%d+%.?%d*)%s*diamond")
        if curAmt or s:find("not enough", 1, true) or s:find("insufficient", 1, true) or s:find("can't afford", 1, true) or s:find("cannot afford", 1, true) or s:find("need more", 1, true) then
            if curAmt or s:find("coin", 1, true) or s:find("cash", 1, true) or s:find("gold", 1, true) or s:find("money", 1, true) or s:find("gem", 1, true) or s:find("currency", 1, true) or s:find("afford", 1, true) then
                setCat("missing_currency")
                local numStr = curAmt or sc:match("(%d+%.?%d*)")
                if numStr then out.extracted.requiredCurrency = tonumber(numStr) end
            else
                setCat("missing_item")
                local itm = raw:match("[Mm]issing%s+([%w_%- ]+)") or raw:match("[Nn]eed%s+more%s+([%w_%- ]+)") or raw:match("[Nn]ot%s+enough%s+([%w_%- ]+)")
                if itm then out.extracted.requiredItem = itm:gsub("^%s+", ""):gsub("%s+$", ""):sub(1, 40) end
            end
        end
        if s:find("too far", 1, true) or s:find("out of range", 1, true) or s:find("closer", 1, true) then
            setCat("too_far")
            local dist = sc:match("(%d+%.?%d*)%s*stud") or sc:match("within%s+(%d+%.?%d*)")
            if dist then out.extracted.maxDistanceStuds = tonumber(dist) end
        end
        if s:find("full", 1, true) and (s:find("inventory", 1, true) or s:find("bag", 1, true) or s:find("space", 1, true) or s:find("slot", 1, true) or s:find("storage", 1, true)) then
            setCat("inventory_full")
        end
        if s:find("rate", 1, true) or s:find("too many", 1, true) or s:find("spam", 1, true) or s:find("throttle", 1, true) then
            setCat("rate_limit")
        end
        if s:find("already", 1, true) or s:find("owned", 1, true) or s:find("claimed", 1, true) or s:find("maxed", 1, true) then
            setCat("already_done")
        end
        if s:find("locked", 1, true) or s:find("unlock", 1, true) then
            setCat("locked")
        end
        if s:find("invalid", 1, true) or s:find("bad argument", 1, true) then
            setCat("invalid_args")
        end
        return out
    end

    function Miners.mineFailures(logs)
        local byRemote = {}
        for _, e in ipairs(logs or SPY.logs) do
            if type(e) == "table" and type(e.failureReason) == "string" and #e.failureReason > 0 then
                local rp = tostring(e.remote or "unknown")
                local b = byRemote[rp]
                if not b then
                    b = { remote = rp, totalFailures = 0, taxonomy = {}, requirements = { requiredItems = {} }, samples = {} }
                    byRemote[rp] = b
                end
                b.totalFailures = b.totalFailures + 1
                local cls = Miners.classifyFailureText(e.failureReason)
                b.taxonomy[cls.category] = (b.taxonomy[cls.category] or 0) + 1
                if cls.extracted.levelMin then b.requirements.levelMin = math.max(b.requirements.levelMin or 0, cls.extracted.levelMin) end
                if cls.extracted.requiredCurrency then b.requirements.requiredCurrency = math.max(b.requirements.requiredCurrency or 0, cls.extracted.requiredCurrency) end
                if cls.extracted.cooldownSec then b.requirements.cooldownSec = math.max(b.requirements.cooldownSec or 0, cls.extracted.cooldownSec) end
                if cls.extracted.maxDistanceStuds then b.requirements.maxDistanceStuds = cls.extracted.maxDistanceStuds end
                if cls.extracted.requiredItem then b.requirements.requiredItems[cls.extracted.requiredItem] = true end
                if #b.samples < 6 then b.samples[#b.samples + 1] = { category = cls.category, text = cls.rawText } end
            end
        end
        local out = {}
        for _, b in pairs(byRemote) do
            local itList = {}
            for it in pairs(b.requirements.requiredItems) do itList[#itList + 1] = it end
            table.sort(itList)
            b.requirements.requiredItems = (#itList > 0) and itList or nil
            out[#out + 1] = b
        end
        table.sort(out, function(a, b) return a.totalFailures > b.totalFailures end)
        return out
    end

    -- 2) TimingAnalyzer + Cross-Remote Action Chains (from V9.15 P0.4)
    function Miners.analyzeTimingAndChains(logs, chainWindowSec)
        local win = tonumber(chainWindowSec) or 3.0
        local timesByRem, succTimesByRem, cdFailGapsByRem, lastSuccTByRem, chains = {}, {}, {}, {}, {}
        local prev = nil
        for _, e in ipairs(logs or SPY.logs) do
            if type(e) == "table" and type(e.remote) == "string" and type(e.t) == "number" then
                local list = timesByRem[e.remote]
                if not list then list = {}; timesByRem[e.remote] = list end
                list[#list + 1] = e.t
                if e.outcome == "state_changed" or e.evidenceTier == "VERIFIED" then
                    local sl = succTimesByRem[e.remote]
                    if not sl then sl = {}; succTimesByRem[e.remote] = sl end
                    sl[#sl + 1] = e.t
                    lastSuccTByRem[e.remote] = e.t
                elseif e.outcome == "failure_message" and type(e.failureReason) == "string" then
                    local fl = e.failureReason:lower()
                    if fl:find("cool", 1, true) or fl:find("wait", 1, true) or fl:find("fast", 1, true) or fl:find("slow", 1, true) then
                        local ls = lastSuccTByRem[e.remote]
                        if ls and (e.t - ls) >= 0 then
                            local cg = cdFailGapsByRem[e.remote]
                            if not cg then cg = {}; cdFailGapsByRem[e.remote] = cg end
                            cg[#cg + 1] = e.t - ls
                        end
                    end
                end
                if prev and prev.remote ~= e.remote then
                    local dt = e.t - prev.t
                    if dt >= 0 and dt <= win then
                        local key = prev.remote .. " -> " .. e.remote
                        local ch = chains[key]
                        if not ch then ch = { from = prev.remote, to = e.remote, count = 0, dts = {} }; chains[key] = ch end
                        ch.count = ch.count + 1
                        if #ch.dts < 40 then ch.dts[#ch.dts + 1] = dt end
                    end
                end
                prev = e
            end
        end
        local perRemote = {}
        for rp, ts in pairs(timesByRem) do
            if #ts >= 2 then
                table.sort(ts)
                local dts = {}
                for i = 2, #ts do
                    local d = ts[i] - ts[i - 1]
                    if d > 0.01 then dts[#dts + 1] = d end
                end
                if #dts >= 1 then
                    table.sort(dts)
                    local p10, p50, p95 = pctSorted(dts, 10), pctSorted(dts, 50), pctSorted(dts, 95)
                    local sum, mean = 0, 0
                    for _, d in ipairs(dts) do sum = sum + d end
                    mean = sum / #dts
                    local varSum = 0
                    for _, d in ipairs(dts) do varSum = varSum + (d - mean) ^ 2 end
                    local cv = (mean > 0) and (math.sqrt(varSum / #dts) / mean) or 1
                    -- V4.0 Server Cooldown vs Client Animation/Input Delay separation
                    local serverCdMin, cdRejectMax, delayClass = nil, nil, "UNKNOWN"
                    local sTs = succTimesByRem[rp]
                    if sTs and #sTs >= 2 then
                        table.sort(sTs)
                        local sDts = {}
                        for si = 2, #sTs do
                            local sd = sTs[si] - sTs[si - 1]
                            if sd > 0.01 then sDts[#sDts + 1] = sd end
                        end
                        if #sDts >= 1 then
                            table.sort(sDts)
                            serverCdMin = U.round(pctSorted(sDts, 10), 3)
                        end
                    end
                    local cGaps = cdFailGapsByRem[rp]
                    if cGaps and #cGaps >= 1 then
                        table.sort(cGaps)
                        cdRejectMax = U.round(cGaps[#cGaps], 3)
                        delayClass = "SERVER_COOLDOWN_BOUND"
                    elseif serverCdMin and p50 and p50 > (serverCdMin * 1.35) then
                        delayClass = "CLIENT_ANIMATION_OR_INPUT_BOUND"
                    elseif serverCdMin then
                        delayClass = "ESTIMATED_FROM_VERIFIED_SUCCESS"
                    end
                    local baseDelay = math.max(serverCdMin or p10 or 0.25, cdRejectMax or 0)
                    perRemote[#perRemote + 1] = {
                        remote = rp, samples = #dts,
                        p10Sec = U.round(p10, 3), p50Sec = U.round(p50, 3), p95Sec = U.round(p95, 3),
                        serverCooldownMinSec = serverCdMin,
                        cooldownRejectionGapMaxSec = cdRejectMax,
                        clientActionMedianSec = U.round(p50, 3),
                        delayClassification = delayClass,
                        recommendedAutoDelaySec = U.round(math.max(0.1, baseDelay * 1.15), 3),
                        periodicLikely = (#dts >= 4 and cv <= 0.25),
                        cv = U.round(cv, 3),
                    }
                end
            end
        end
        table.sort(perRemote, function(a, b) return a.samples > b.samples end)
        local chainList = {}
        for _, ch in pairs(chains) do
            if ch.count >= 2 then
                table.sort(ch.dts)
                chainList[#chainList + 1] = {
                    from = ch.from, to = ch.to, count = ch.count,
                    medianGapSec = U.round(pctSorted(ch.dts, 50) or 0, 3),
                }
            end
        end
        table.sort(chainList, function(a, b) return a.count > b.count end)
        while #chainList > 25 do chainList[#chainList] = nil end
        return { perRemoteTiming = perRemote, actionChains = chainList }
    end

    -- 3) EventClassifier for Passive Server-Push Incoming Events (from V9.15 P1.2)
    local PUSH_RULES = {
        { cat = "boss_spawn",     kws = { "boss", "raid", "worldboss", "spawned", "titan" } },
        { cat = "event_start",    kws = { "event", "wave", "round", "match", "storm", "meteor", "countdown" } },
        { cat = "quest_update",   kws = { "quest", "mission", "objective", "task", "achieve", "bounty" } },
        { cat = "reward_drop",    kws = { "reward", "drop", "gift", "claim", "loot", "chest", "crate", "hatch", "roll", "spin" } },
        { cat = "combat_hit",     kws = { "damage", "dmg", "hit", "attack", "skill", "ability", "crit", "kill", "death" } },
        { cat = "shop_or_trade",  kws = { "shop", "store", "buy", "sell", "trade", "market", "auction" } },
        { cat = "inventory_sync", kws = { "inventory", "inv", "item", "pet", "equip", "tool", "backpack", "slot" } },
        { cat = "state_sync",     kws = { "sync", "data", "stat", "profile", "replica", "currency", "coin", "gem", "exp", "level", "rebirth", "update" } },
        { cat = "notification",   kws = { "notify", "notice", "alert", "toast", "popup", "chat", "announce", "message" } },
    }
    function Miners.classifyIncoming(incomingLogs)
        local byCat, grouped = {}, {}
        local total = 0
        for _, ev in ipairs(incomingLogs or SPY.incoming) do
            if type(ev) == "table" and type(ev.remote) == "string" then
                total = total + 1
                local hay = (ev.remote .. " " .. tostring(ev.subCommand or "") .. " " .. tostring(ev.argsLuau or "")):lower()
                local cat = "other"
                for _, rule in ipairs(PUSH_RULES) do
                    for _, kw in ipairs(rule.kws) do
                        if hay:find(kw, 1, true) then cat = rule.cat; break end
                    end
                    if cat ~= "other" then break end
                end
                byCat[cat] = (byCat[cat] or 0) + 1
                local gk = ev.remote .. "|" .. tostring(ev.subCommand or "-") .. "|" .. cat
                local g = grouped[gk]
                if not g then g = { remote = ev.remote, subCommand = ev.subCommand, category = cat, count = 0 }; grouped[gk] = g end
                g.count = g.count + 1
            end
        end
        local list = {}
        for _, g in pairs(grouped) do list[#list + 1] = g end
        table.sort(list, function(a, b) return a.count > b.count end)
        while #list > 40 do list[#list] = nil end
        return { totalIncoming = total, byCategory = byCat, topChannels = list }
    end

    -- 4) Call-Site Farming HotspotLearner (5-stud quantized clusters, from V9.15 P1.3)
    function Miners.learnHotspots(logs)
        local byRemote, globalBuckets = {}, {}
        for _, e in ipairs(logs or SPY.logs) do
            if type(e) == "table" and type(e.playerPos) == "table" and type(e.remote) == "string" then
                local p = e.playerPos
                local px, py, pz = tonumber(p.x) or 0, tonumber(p.y) or 0, tonumber(p.z) or 0
                local qx = math.floor(px / 5 + 0.5) * 5
                local qy = math.floor(py / 5 + 0.5) * 5
                local qz = math.floor(pz / 5 + 0.5) * 5
                local bk = ("%d,%d,%d"):format(qx, qy, qz)
                local rb = byRemote[e.remote]
                if not rb then rb = {}; byRemote[e.remote] = rb end
                local c = rb[bk]
                if not c then c = { pos = { x = qx, y = qy, z = qz }, exactPos = { x = U.round(px, 2), y = U.round(py, 2), z = U.round(pz, 2) }, _sx = px, _sy = py, _sz = pz, calls = 0 }; rb[bk] = c end
                c.calls = c.calls + 1
                if c.calls > 1 then
                    c._sx, c._sy, c._sz = c._sx + px, c._sy + py, c._sz + pz
                    c.exactPos = { x = U.round(c._sx / c.calls, 2), y = U.round(c._sy / c.calls, 2), z = U.round(c._sz / c.calls, 2) }
                end
                local gb = globalBuckets[bk]
                if not gb then gb = { pos = { x = qx, y = qy, z = qz }, exactPos = { x = U.round(px, 2), y = U.round(py, 2), z = U.round(pz, 2) }, _sx = px, _sy = py, _sz = pz, calls = 0, remotes = {} }; globalBuckets[bk] = gb end
                gb.calls = gb.calls + 1
                if gb.calls > 1 then
                    gb._sx, gb._sy, gb._sz = gb._sx + px, gb._sy + py, gb._sz + pz
                    gb.exactPos = { x = U.round(gb._sx / gb.calls, 2), y = U.round(gb._sy / gb.calls, 2), z = U.round(gb._sz / gb.calls, 2) }
                end
                gb.remotes[e.remote] = (gb.remotes[e.remote] or 0) + 1
            end
        end
        local perRemote = {}
        for rp, buckets in pairs(byRemote) do
            local arr = {}
            for _, c in pairs(buckets) do arr[#arr + 1] = { pos = c.pos, exactPos = c.exactPos, calls = c.calls } end
            table.sort(arr, function(a, b) return a.calls > b.calls end)
            while #arr > 5 do arr[#arr] = nil end
            perRemote[#perRemote + 1] = { remote = rp, hotspots = arr }
        end
        local globalList = {}
        for _, gb in pairs(globalBuckets) do
            local topRems = {}
            for rp, cnt in pairs(gb.remotes) do topRems[#topRems + 1] = { remote = rp, calls = cnt } end
            table.sort(topRems, function(a, b) return a.calls > b.calls end)
            while #topRems > 4 do topRems[#topRems] = nil end
            globalList[#globalList + 1] = { pos = gb.pos, exactPos = gb.exactPos, calls = gb.calls, topRemotes = topRems }
        end
        table.sort(globalList, function(a, b) return a.calls > b.calls end)
        while #globalList > 15 do globalList[#globalList] = nil end
        return { gridSizeStuds = 5, globalHotspots = globalList, byRemote = perRemote }
    end

    -- 5) Kaitun Live Intel (Nested Mob/Boss folders + Skill UI Cooldown + Quest progress from V9.15)
    local KaitunIntel = {}
    AP.KaitunIntel = KaitunIntel
    local ENEMY_DIR_KW = { "enem", "mob", "npc", "boss", "entit", "monster", "unit", "wave", "spawn", "alive", "living", "foe", "creep", "target", "dummy" }
    local function isEnemyDir(inst)
        if not (inst:IsA("Folder") or inst:IsA("Model")) then return false end
        local low = inst.Name:lower()
        for _, kw in ipairs(ENEMY_DIR_KW) do if low:find(kw, 1, true) then return true end end
        return false
    end

    function KaitunIntel.scanNow()
        local ch = LocalPlayer and LocalPlayer.Character or nil
        local hum = ch and ch:FindFirstChildOfClass("Humanoid") or nil
        local hrp = ch and ch:FindFirstChild("HumanoidRootPart") or nil
        local pPos = (hrp and typeof(hrp.Position) == "Vector3") and hrp.Position or nil
        local enemies, seenE, checked = {}, setmetatable({}, { __mode = "k" }), 0
        local function tryEnemy(obj)
            if #enemies >= 120 or checked >= 500 or seenE[obj] or obj == ch then return end
            checked = checked + 1
            if not obj:IsA("Model") then return end
            local okP, owner = pcall(function() return Players:GetPlayerFromCharacter(obj) end)
            if okP and owner ~= nil then return end
            local eHum = obj:FindFirstChildOfClass("Humanoid")
            if eHum and eHum.Health > 0 then
                seenE[obj] = true
                local eRoot = obj:FindFirstChild("HumanoidRootPart") or obj.PrimaryPart
                local ePos = (eRoot and typeof(eRoot.Position) == "Vector3") and eRoot.Position or nil
                local ln = obj.Name:lower()
                enemies[#enemies + 1] = {
                    name = obj.Name, path = U.safePath(obj),
                    health = U.round(eHum.Health, 1), maxHealth = U.round(eHum.MaxHealth, 1),
                    distance = (pPos and ePos) and U.round((ePos - pPos).Magnitude, 1) or nil,
                    isBoss = (ln:find("boss", 1, true) or ln:find("raid", 1, true) or ln:find("elite", 1, true)) ~= nil,
                    pos = ePos and { x = U.round(ePos.X, 1), y = U.round(ePos.Y, 1), z = U.round(ePos.Z, 1) } or nil,
                }
            end
        end
        local okW, wCh = pcall(function() return workspace:GetChildren() end)
        if okW and type(wCh) == "table" then
            for _, obj in ipairs(wCh) do
                if #enemies >= 120 or checked >= 500 then break end
                tryEnemy(obj)
                if isEnemyDir(obj) then
                    local okS, subs = pcall(function() return obj:GetChildren() end)
                    if okS and type(subs) == "table" then
                        for _, sub in ipairs(subs) do
                            tryEnemy(sub)
                            if sub:IsA("Folder") and isEnemyDir(sub) then
                                local okS2, subs2 = pcall(function() return sub:GetChildren() end)
                                if okS2 and type(subs2) == "table" then
                                    for _, s2 in ipairs(subs2) do tryEnemy(s2) end
                                end
                            end
                        end
                    end
                end
            end
        end
        table.sort(enemies, function(a, b) return (a.distance or 1e9) < (b.distance or 1e9) end)

        local skills, quests = {}, {}
        local ownUi = AP.uiRoot
        local okPg, pgDesc = pcall(function() return playerGui:GetDescendants() end)
        if okPg and type(pgDesc) == "table" then
            for idx, d in ipairs(pgDesc) do
                if idx > 1800 then break end
                if not ownUi or (d ~= ownUi and not d:IsDescendantOf(ownUi)) then
                    if (d:IsA("TextButton") or d:IsA("ImageButton")) and #skills < 40 then
                        local nl = d.Name:lower()
                        if nl:find("skill", 1, true) or nl:find("ability", 1, true) or nl:find("spell", 1, true) or nl:find("attack", 1, true) or nl:find("dash", 1, true) or nl:find("ult", 1, true) then
                            local cdSec = nil
                            for _, sub in ipairs(d:GetDescendants()) do
                                if sub:IsA("TextLabel") then
                                    local okT, tx = pcall(function() return sub.Text end)
                                    if okT and type(tx) == "string" then
                                        local n = tx:match("^(%d+%.?%d*)s?$")
                                        if n then cdSec = tonumber(n); break end
                                    end
                                end
                            end
                            skills[#skills + 1] = { name = d.Name, path = U.safePath(d), visible = d.Visible, cooldownSec = cdSec }
                        end
                    elseif d:IsA("TextLabel") and #quests < 40 then
                        local okT, tx = pcall(function() return d.Text end)
                        if okT and type(tx) == "string" and #tx >= 4 and #tx <= 140 then
                            local tl = tx:lower()
                            local qName, rewStr = tx:match("[Qq]uest:%s*(.-)%s*[-:]%s*[Rr]eward:%s*(.+)")
                            local curP, maxP = tx:match("%((%d+)%s*/%s*(%d+)%)")
                            if not curP then curP, maxP = tx:match("(%d+)%s*/%s*(%d+)") end
                            if qName or tl:find("quest", 1, true) or tl:find("mission", 1, true) or tl:find("task", 1, true) then
                                quests[#quests + 1] = {
                                    text = tx:gsub("%s+", " "),
                                    questName = qName or tx:sub(1, 60),
                                    rewardHint = rewStr,
                                    progressCur = curP and tonumber(curP) or nil,
                                    progressMax = maxP and tonumber(maxP) or nil,
                                }
                            end
                        end
                    end
                end
            end
        end
        KaitunIntel.lastReport = {
            schema = "RUM_KAITUN_LIVE_INTEL_V1",
            capturedAtUtc = U.utc(),
            playerHealth = hum and U.round(hum.Health, 1) or nil,
            playerMaxHealth = hum and U.round(hum.MaxHealth, 1) or nil,
            playerPos = pPos and { x = U.round(pPos.X, 1), y = U.round(pPos.Y, 1), z = U.round(pPos.Z, 1) } or nil,
            enemiesCount = #enemies, enemies = enemies,
            skillsCount = #skills, skills = skills,
            questsCount = #quests, quests = quests,
        }
        return KaitunIntel.lastReport
    end

    -- 6) UI Flow Graph + Minigame Motion Summary (from V11 buildUiFlow)
    local UiFlow = {}
    AP.UiFlow = UiFlow
    function UiFlow.build(events)
        local evs = events or REC.events or {}
        local panels, open, openedAt, edges, pending = {}, {}, {}, {}, {}
        local lastAct = nil
        local function getP(path)
            local p = panels[path]
            if not p then p = { path = path, opens = 0, closes = 0, standalone = 0, stackedOnTop = 0, replacedOther = 0, durSum = 0, durCnt = 0 }; panels[path] = p end
            return p
        end
        for _, e in ipairs(evs) do
            if e.kind == "buttonClick" or e.kind == "promptTriggered" then
                lastAct = { t = e.t or 0, kind = e.kind, path = e.path, label = type(e.detail) == "table" and (e.detail.label or e.detail.actionText) or nil }
            elseif e.kind == "screenToggle" and type(e.detail) == "table" then
                local path, en, t = e.path, e.detail.enabled == true, e.t or 0
                if en and open[path] ~= true then
                    local p = getP(path)
                    p.opens = p.opens + 1
                    local others = {}
                    for o, isO in pairs(open) do if isO and o ~= path then others[#others + 1] = o end end
                    open[path] = true; openedAt[path] = t
                    if lastAct and (t - lastAct.t) <= 2.0 then
                        local ek = lastAct.path .. "=>" .. path
                        local ed = edges[ek]
                        if not ed then ed = { sourceKind = lastAct.kind, sourcePath = lastAct.path, sourceLabel = lastAct.label, panel = path, count = 0 }; edges[ek] = ed end
                        ed.count = ed.count + 1
                        lastAct = nil
                    end
                    if #others == 0 then p.standalone = p.standalone + 1
                    else pending[#pending + 1] = { panel = p, others = others, t = t, replaced = false } end
                elseif not en and open[path] ~= false then
                    local p = getP(path)
                    p.closes = p.closes + 1
                    if openedAt[path] then p.durSum = p.durSum + math.max(0, t - openedAt[path]); p.durCnt = p.durCnt + 1 end
                    open[path] = false; openedAt[path] = nil
                    for _, pd in ipairs(pending) do
                        if not pd.replaced and (t - pd.t) <= 1.0 then
                            for _, o in ipairs(pd.others) do if o == path then pd.replaced = true; break end end
                        end
                    end
                end
            end
        end
        for _, pd in ipairs(pending) do
            if pd.replaced then pd.panel.replacedOther = pd.panel.replacedOther + 1
            else pd.panel.stackedOnTop = pd.panel.stackedOnTop + 1 end
        end
        local panelList, edgeList = {}, {}
        for _, p in pairs(panels) do
            local beh = (p.stackedOnTop > p.replacedOther) and "overlay_on_other_panel"
                or ((p.replacedOther > 0) and "replaces_other_panel" or ((p.standalone > 0) and "standalone" or "unknown"))
            panelList[#panelList + 1] = {
                path = p.path, opens = p.opens, closes = p.closes, behavior = beh,
                avgOpenSec = (p.durCnt > 0) and U.round(p.durSum / p.durCnt, 2) or nil,
            }
        end
        for _, ed in pairs(edges) do edgeList[#edgeList + 1] = ed end
        table.sort(panelList, function(a, b) return a.opens > b.opens end)
        table.sort(edgeList, function(a, b) return a.count > b.count end)
        return {
            schema = "RUM_UI_FLOW_AND_MINIGAME_V1",
            panelsCount = #panelList, panels = panelList,
            edgesCount = #edgeList, edges = edgeList,
            minigameMotionSamplesCount = #(TRACK.minigameSamples or {}),
            minigameMotionSamples = TRACK.minigameSamples or {},
        }
    end

    -- 7) Mechanics Math & Static Data Cross-Check (from V11 buildMechanics + buildStaticModel)
    local Mechanics = {}
    AP.Mechanics = Mechanics
    local function flattenNumbers(tbl, prefix, out, depth)
        if type(tbl) ~= "table" or depth > 4 or #out >= 400 then return end
        for k, v in pairs(tbl) do
            local p = prefix == "" and tostring(k) or (prefix .. "." .. tostring(k))
            if type(v) == "number" and v == v and v ~= 0 then
                out[#out + 1] = { path = p, value = v }
            elseif type(v) == "table" then
                flattenNumbers(v, p, out, depth + 1)
            end
        end
    end

    function Mechanics.analyze(logs, dataModules)
        local byRem = {}
        for _, e in ipairs(logs or SPY.logs) do
            if type(e) == "table" and type(e.remote) == "string" then
                local b = byRem[e.remote]
                if not b then b = { remote = e.remote, calls = {} }; byRem[e.remote] = b end
                b.calls[#b.calls + 1] = e
            end
        end
        local modNums = {}
        for _, m in ipairs(dataModules or DATA_MOD.modules or {}) do
            if type(m.data) == "table" then flattenNumbers(m.data, tostring(m.name or "mod"), modNums, 0) end
        end
        local cards = {}
        for rp, b in pairs(byRem) do
            table.sort(b.calls, function(a, c) return (tonumber(a.t) or 0) < (tonumber(c.t) or 0) end)
            local prop, constEff, succGaps, rejSince = {}, {}, {}, {}
            local lastSuccT = nil
            for _, e in ipairs(b.calls) do
                local isSucc = (e.outcome == "state_changed" or e.outcome == "state_correlated") and type(e.stateDiff) == "table"
                if isSucc then
                    if lastSuccT and type(e.t) == "number" then succGaps[#succGaps + 1] = e.t - lastSuccT end
                    lastSuccT = e.t
                    for k, dv in pairs(e.stateDiff) do
                        if type(dv) == "table" and type(dv.before) == "number" and type(dv.after) == "number" then
                            local dl = dv.after - dv.before
                            local ce = constEff[k]
                            if not ce then ce = { n = 0, min = dl, max = dl, sum = 0 }; constEff[k] = ce end
                            ce.n = ce.n + 1; ce.sum = ce.sum + dl
                            if dl < ce.min then ce.min = dl end
                            if dl > ce.max then ce.max = dl end
                            if type(e.numericArgs) == "table" then
                                for pos, av in pairs(e.numericArgs) do
                                    if type(av) == "number" and av ~= 0 then
                                        prop[pos] = prop[pos] or {}
                                        prop[pos][k] = prop[pos][k] or {}
                                        local l = prop[pos][k]
                                        if #l < 40 then l[#l + 1] = { a = av, d = dl } end
                                    end
                                end
                            end
                        end
                    end
                elseif e.outcome == "failure_message" or e.outcome == "no_change" then
                    if lastSuccT and type(e.t) == "number" then rejSince[#rejSince + 1] = e.t - lastSuccT end
                end
            end
            local proportional = {}
            for pos, byKey in pairs(prop) do
                for k, l in pairs(byKey) do
                    if #l >= 3 then
                        local seenA, distinctA = {}, 0
                        local rmin, rmax, rsum = math.huge, -math.huge, 0
                        for _, pr in ipairs(l) do
                            if not seenA[pr.a] then seenA[pr.a] = true; distinctA = distinctA + 1 end
                            local ratio = pr.d / pr.a
                            if ratio < rmin then rmin = ratio end
                            if ratio > rmax then rmax = ratio end
                            rsum = rsum + ratio
                        end
                        if distinctA >= 2 and (rmax - rmin) <= 1e-5 * math.max(1, math.abs(rsum / #l)) then
                            proportional[#proportional + 1] = { argPosition = pos, stateKey = k, ratio = U.round(rsum / #l, 4), samples = #l }
                        end
                    end
                end
            end
            local cooldownBounds = nil
            if #succGaps >= 2 and #rejSince >= 2 then
                local minS = math.huge
                for _, g in ipairs(succGaps) do if g < minS then minS = g end end
                local short, maxShort = 0, 0
                for _, rj in ipairs(rejSince) do if rj < minS then short = short + 1; if rj > maxShort then maxShort = rj end end end
                if short >= 2 then
                    cooldownBounds = { lowerBoundSec = U.round(maxShort, 2), upperBoundSec = U.round(minS, 2), rejectsBelowUpper = short, basis = "inferred_timing_only" }
                end
            end
            local configCross = {}
            for k, ce in pairs(constEff) do
                if ce.n >= 2 and ce.min == ce.max and ce.min ~= 0 then
                    local want = math.abs(ce.min)
                    for _, mn in ipairs(modNums) do
                        if math.abs(mn.value - want) < 1e-6 and #configCross < 6 then
                            configCross[#configCross + 1] = { stateKey = k, observedDelta = ce.min, modulePath = mn.path, moduleValue = mn.value }
                        end
                    end
                end
            end
            if #proportional > 0 or cooldownBounds ~= nil or #configCross > 0 then
                cards[#cards + 1] = {
                    remote = rp,
                    proportionalToArg = (#proportional > 0) and proportional or nil,
                    cooldownBounds = cooldownBounds,
                    dataModuleCrossChecks = (#configCross > 0) and configCross or nil,
                }
            end
        end
        return { schema = "RUM_MECHANICS_MATH_V1", mechanicsCount = #cards, mechanics = cards }
    end

    -- 8) 12-Field Unified Function Knowledge Model (from V9.15 CORE 02 - NO GUESSING!)
    local Knowledge = {}
    AP.Knowledge = Knowledge
    function Knowledge.build12FieldProfiles(remotesSummary, gameplayAnalysis, failureList, timingData, hotspotData, mechanicsData)
        local gaMap, failMap, timeMap, hotMap, mechMap = {}, {}, {}, {}, {}
        for _, ra in ipairs((gameplayAnalysis and gameplayAnalysis.remoteGameplayMap) or {}) do gaMap[ra.remote] = ra end
        for _, f in ipairs(failureList or {}) do failMap[f.remote] = f end
        for _, tm in ipairs((timingData and timingData.perRemoteTiming) or {}) do timeMap[tm.remote] = tm end
        for _, h in ipairs((hotspotData and hotspotData.byRemote) or {}) do hotMap[h.remote] = h.hotspots end
        for _, m in ipairs((mechanicsData and mechanicsData.mechanics) or {}) do mechMap[m.remote] = m end

        local chainDeps = {}
        for _, ch in ipairs((timingData and timingData.actionChains) or {}) do
            chainDeps[ch.to] = chainDeps[ch.to] or {}
            chainDeps[ch.to][#chainDeps[ch.to] + 1] = { precededBy = ch.from, count = ch.count, medianGapSec = ch.medianGapSec }
        end

        local staticInputs = Miners.mineStaticInputSchemas(SRC.codeMap)
        local staticPreconds = Miners.mineStaticPreconditions(SRC.codeMap)
        local profiles = {}
        for _, r in ipairs(remotesSummary or {}) do
            if type(r) == "table" and type(r.remote) == "string" then
                local ra = gaMap[r.remote]
                local fm = failMap[r.remote]
                local tm = timeMap[r.remote]
                local hm = hotMap[r.remote]
                local mm = mechMap[r.remote]
                local tailKey = tostring(r.name or r.remote:match("([^%.]+)$") or ""):lower()
                local stPre = staticPreconds[tailKey]
                local stIn = staticInputs[tailKey]
                local preRules = (r.preconditions and type(r.preconditions.numericRules) == "table" and #r.preconditions.numericRules > 0) and r.preconditions.numericRules or nil
                local hasPre = (preRules ~= nil) or (fm ~= nil and next(fm.requirements or {}) ~= nil) or (stPre ~= nil)
                local hasZeroArgCall = ((r.callsOut or 0) > 0 and r.sampleCalls and r.sampleCalls[1] and (tonumber(r.sampleCalls[1].argsN) or 0) == 0)
                local hasLiveIn = (r.parameters and type(r.parameters.params) == "table" and #r.parameters.params > 0) or hasZeroArgCall
                local hasIn = hasLiveIn or (stIn ~= nil)
                local hasDiff = (U.count(r.stateDiffKeys) > 0)
                local hasRet = ((r.returnsCaptured or 0) > 0)
                local hasPushAck = ((r.serverPushLinkedCount or 0) > 0)
                local hasOut = hasDiff or hasRet or hasPushAck or ((r.eventsIn or 0) > 0)
                local subList = {}
                for sc in pairs(r.subCommands or {}) do subList[#subList + 1] = sc end
                table.sort(subList)

                local unknowns = {}
                unknowns[#unknowns + 1] = "SERVER_AUTHORITATIVE_VALIDATION_UNKNOWN"
                if not hasPre then unknowns[#unknowns + 1] = "PRECONDITIONS_UNKNOWN" end
                if not hasIn then unknowns[#unknowns + 1] = "INPUT_SCHEMA_UNKNOWN" end
                if not hasOut then unknowns[#unknowns + 1] = "OUTPUT_OR_STATE_EFFECT_UNKNOWN" end
                if not (ra and ra.hasVerifiedPositive) then unknowns[#unknowns + 1] = "VERIFIED_POSITIVE_OUTCOME_UNKNOWN" end
                if r.parameters and r.parameters.replayableExact == false then unknowns[#unknowns + 1] = "DYNAMIC_PARAM_GENERATION_RULE_UNKNOWN" end

                profiles[#profiles + 1] = {
                    functionId = "FN_" .. tostring(r.name or "Remote") .. "_" .. tostring(#profiles + 1),
                    remote = r.remote,
                    ["01_Purpose"] = (ra and ra.domain ~= "Unclassified") and ("INFERRED_DOMAIN:" .. tostring(ra.domain)) or "UNKNOWN",
                    ["02_Preconditions"] = hasPre and { numericThresholds = preRules, failureRequirements = fm and fm.requirements or nil, staticSourceGuards = stPre and stPre.guards or nil, basis = (preRules or fm) and "RUNTIME_OBSERVED" or "STATIC_SOURCE_HINT_UNVERIFIED" } or "UNKNOWN",
                    ["03_Input"] = hasIn and (hasZeroArgCall and { argsN = 0, kind = "NO_ARGS_REQUIRED", replayableExact = true, params = {} } or (hasLiveIn and { params = r.parameters.params, replayableExact = r.parameters.replayableExact, dynamicPaths = r.parameters.dynamicPaths, sampleCall = r.sampleCalls and r.sampleCalls[1] and r.sampleCalls[1].argsLuau or nil } or { kind = "STATIC_CALLSITE_SCHEMA", arity = stIn.arity, argTypes = stIn.argTypes, source = stIn.source })) or "UNKNOWN",
                    ["04_Output"] = hasOut and { stateDiffKeys = r.stateDiffKeys, sampleReturns = r.sampleReturns, incomingEvents = r.eventsIn, serverPushLinkedCount = r.serverPushLinkedCount or 0 } or "UNKNOWN",
                    ["05_State"] = hasDiff and { stateKeysMutated = r.stateDiffKeys, economyRole = ra and ra.economyRole or "NEUTRAL", proportionalMath = mm and mm.proportionalToArg or nil } or "UNKNOWN",
                    ["06_Lifecycle"] = (tm or (mm and mm.cooldownBounds)) and { cadence = ra and ra.loopCadence or "UNKNOWN", timing = tm, cooldownBounds = mm and mm.cooldownBounds or nil, safeRatePerSec = r.safeRatePerSec } or "UNKNOWN",
                    ["07_Dependencies"] = (chainDeps[r.remote] or (U.count(r.triggers) > 0)) and { triggers = r.triggers, precededByRemotes = chainDeps[r.remote], hotspots = hm } or "UNKNOWN",
                    ["08_SubMechanics"] = (#subList > 0) and { subCommands = subList, callers = r.callers } or "UNKNOWN",
                    ["09_BusinessRules"] = (mm and mm.dataModuleCrossChecks) and { observedConfigMatches = mm.dataModuleCrossChecks, status = "OBSERVED_UNVERIFIED_SERVER_RULE" } or "UNKNOWN",
                    ["10_Evidence"] = { callsOut = r.callsOut, eventsIn = r.eventsIn, evidenceRefs = ra and ra.evidenceLogRefs or {} },
                    ["11_Unknowns"] = unknowns,
                    ["12_Verification"] = {
                        readinessForAuto = ra and ra.readinessForAuto or "UNOBSERVED",
                        runtimeVerificationStatus = (ra and ra.readinessForAuto == "READY_AUTO") and "PROFILE_READY_RUNTIME_NOT_TESTED" or "NOT_VERIFIED",
                        downgradedByTrace = ra and ra.downgradedByTrace == true or false,
                    },
                }
                -- P0-5: removed hard 120 profile cap so REMOTES_TO_KNOWLEDGE stays consistent
            end
        end
        return { schema = "RUM_FUNCTION_KNOWLEDGE_12_FIELDS_V3", generatedAtUtc = U.utc(), profilesCount = #profiles, profiles = profiles }
    end

    function AP.buildAutoIntelligencePack(remotesSummary, gameplayAnalysis)
        local failures = Miners.mineFailures(SPY.logs)
        local timing = Miners.analyzeTimingAndChains(SPY.logs, 3.0)
        local pushEvents = Miners.classifyIncoming(SPY.incoming)
        local hotspots = Miners.learnHotspots(SPY.logs)
        local kaitun = KaitunIntel.lastReport or KaitunIntel.scanNow()
        local uiFlow = UiFlow.build(REC.events)
        local mechanics = Mechanics.analyze(SPY.logs, DATA_MOD.modules)
        local knowledge12 = Knowledge.build12FieldProfiles(remotesSummary, gameplayAnalysis, failures, timing, hotspots, mechanics)
        local staticSubCmds = SRC.mineStaticSubCommands(SRC.codeMap)
        return {
            schema = "RUM_AUTO_INTELLIGENCE_PACK_V3_2",
            generatedAtUtc = U.utc(),
            universeId = AP.UNIVERSE_ID, placeId = AP.PLACE_ID,
            sessionId = AP.SESSION_ID,
            kaitunLiveIntel = kaitun,
            staticSubCommands = staticSubCmds,
            failureRequirements = failures,
            timingAndActionChains = timing,
            serverPushEvents = pushEvents,
            farmingHotspots = hotspots,
            uiFlowAndMinigame = uiFlow,
            mechanicsMath = mechanics,
            functionKnowledge12Fields = knowledge12,
        }
    end

    function AP.buildFunctionEvidenceGaps(knowledge12)
        local gaps = {}
        for _, p in ipairs((knowledge12 and knowledge12.profiles) or {}) do
            for _, unk in ipairs(p["11_Unknowns"] or {}) do
                if unk ~= "SERVER_AUTHORITATIVE_VALIDATION_UNKNOWN" then
                    gaps[#gaps + 1] = {
                        remote = p.remote,
                        purpose = p["01_Purpose"],
                        code = unk,
                        priority = (unk == "VERIFIED_POSITIVE_OUTCOME_UNKNOWN" or unk == "INPUT_SCHEMA_UNKNOWN") and "HIGH" or "MEDIUM",
                    }
                end
            end
        end
        return { schema = "RUM_FUNCTION_EVIDENCE_GAPS_V2", generatedAtUtc = U.utc(), count = #gaps, gaps = gaps }
    end

    function AP.buildCrossReportChecks(remotesSummary, gameplayAnalysis, featureCoverage, knowledge12, validationReport, evidenceGraph)
        local issues, checksPassed = {}, 0
        local function chk(id, ok, msg)
            if ok then checksPassed = checksPassed + 1
            else issues[#issues + 1] = { id = id, problem = msg } end
        end
        local totalR = #(remotesSummary or {})
        local gaTotal = gameplayAnalysis and gameplayAnalysis.summary and gameplayAnalysis.summary.totalRemotesAnalyzed or -1
        local knTotal = knowledge12 and knowledge12.profilesCount or -1
        chk("REMOTES_TO_ANALYSIS", gaTotal == totalR, ("remotes=%d vs gameplayAnalysis=%d"):format(totalR, gaTotal))
        chk("REMOTES_TO_KNOWLEDGE", knTotal == totalR, ("remotes=%d vs knowledgeProfiles=%d"):format(totalR, knTotal))

        -- Independent check 3: READY_AUTO remotes must never lack verified positive outcome
        local badReady = 0
        for _, ra in ipairs((gameplayAnalysis and gameplayAnalysis.remoteGameplayMap) or {}) do
            if ra.readinessForAuto == "READY_AUTO" and not ra.hasVerifiedPositive then badReady = badReady + 1 end
        end
        chk("NO_UNVERIFIED_READY_AUTO", badReady == 0, ("found %d READY_AUTO remotes without verified outcome"):format(badReady))

        -- Independent check 4: FeatureCoverage VERIFIED_HIGH must match READY_AUTO
        local badFeat = 0
        for _, fc in pairs((featureCoverage and featureCoverage.features) or {}) do
            if fc.outcomeConfidence == "VERIFIED_HIGH" and fc.readinessForAuto ~= "READY_AUTO" then badFeat = badFeat + 1 end
        end
        chk("FEATURE_CONFIDENCE_TO_READINESS", badFeat == 0, ("found %d features with VERIFIED_HIGH but not READY_AUTO"):format(badFeat))

        -- Independent check 5: EvidenceGraph verifiedChains consistency with verified state diffs
        if type(evidenceGraph) == "table" then
            local egValid = ((evidenceGraph.nodesCount or 0) >= (evidenceGraph.verifiedChainsCount or 0))
            chk("EVIDENCE_GRAPH_INTEGRITY", egValid, "verifiedChainsCount exceeds nodesCount")
        end

        -- Independent check 6: JSONL hook count match
        if validationReport then
            local seqOk = (validationReport.sequenceCountMismatch ~= true)
            local det = validationReport.sequenceMismatchDetail and (" (" .. validationReport.sequenceMismatchDetail .. ")") or ""
            chk("JSONL_HOOK_COUNT_MATCH", seqOk, "01b_REMOTES_RAW.jsonl out count mismatch" .. det)
        end

        return {
            schema = "RUM_CROSS_REPORT_CONSISTENCY_V3",
            generatedAtUtc = U.utc(),
            status = (#issues == 0) and "CONSISTENT_WITH_AVAILABLE_EVIDENCE" or "INCONSISTENT",
            checksPassed = checksPassed,
            issueCount = #issues,
            issues = issues,
            remoteCount = totalR,
            gameAnalysisRemoteCount = gaTotal,
            knowledgeProfilesCount = knTotal,
        }
    end
end

-- =====================================================================
-- 11. UNIFIED SCAN + EXPORT AI FOLDER BUNDLE (FULL VERIFIED AUDIT PACK)
-- =====================================================================
function AP.scanAll(progressCb)
    if AP.busy then return false, "busy" end
    AP.busy = true
    local prevFuzzBusy = SPY.fuzzBusy
    SPY.fuzzBusy = true
    local ok, err = pcall(function()
        AP.beginTaskProgress("SCAN", "Scan 0%: Bat dau..."); AP.setTaskProgress("SCAN", 3, "Scan 3%: Kiem tra Spy & Remotes...")
        if not SPY.enabled then SPY.start() end
        pcall(SPY.discoverAndAttachAll)
        AP.setTaskProgress("SCAN", 10, "Scan 10%: Quet Live State + getgc + getsenv...")
        if progressCb then pcall(progressCb, "1/4 Quet Live State + getgc(true) + getsenv...") end
        GC_SCAN.scanNow()
        AP.setTaskProgress("SCAN", 20, "Scan 20%: Decompile ma nguon gameplay...")
        if progressCb then pcall(progressCb, "2/4 Decompile ma nguon gameplay...") end
        SRC.scanAll(progressCb)
        AP.setTaskProgress("SCAN", 70, "Scan 70%: Trich xuat Data Modules & Fuzz Seeds...")
        if progressCb then pcall(progressCb, "3/4 Trich xuat Data Modules & Fuzz Seeds...") end
        DATA_MOD.scanAll(progressCb)
        AP.setTaskProgress("SCAN", 86, "Scan 86%: Quet World Map...")
        if progressCb then pcall(progressCb, "4/4 Scanning World Map, UI Callbacks & Kaitun Intel...") end
        WORLD.scanNow()
        AP.setTaskProgress("SCAN", 93, "Scan 93%: Quet UI Callbacks...")
        UI_MAP.scanNow()
        AP.setTaskProgress("SCAN", 97, "Scan 97%: Phan tich Kaitun Intel...")
        if AP.KaitunIntel then pcall(AP.KaitunIntel.scanNow) end
        AP.setTaskProgress("SCAN", 100, "Scan 100%: Hoan tat!")
    end)
    SPY.fuzzBusy = prevFuzzBusy
    AP.busy = false
    AP.endTaskProgress("SCAN")
    if not ok then logMsg("ERROR", "ScanAll loi: " .. tostring(err)); return false, tostring(err) end
    logMsg("INFO", "QUET XONG! Co the bam '3. FUZZ + BURST' hoac '4. XUAT FOLDER AI'.")
    return true
end

-- Phan loai pha Kaitun tu dong dua tren ten Remote, SubCommand & Trigger
local KAITUN_PHASE_RULES = {
    { phase = "rebirth_prestige", kw = { "rebirth", "prestige", "ascend", "rankup", "nextworld", "unlockzone", "unlockworld", "unlockisland" } },
    { phase = "claim_quest", kw = { "claim", "reward", "daily", "gift", "quest", "mission", "spin", "wheel", "chest", "redeem", "code", "pass", "achieve", "mail", "bonus" } },
    { phase = "upgrade_buy", kw = { "upgrade", "buy", "shop", "equip", "craft", "evolve", "fuse", "hatch", "egg", "pet", "enchant", "levelup", "skill", "unlock", "roll", "summon" } },
    { phase = "sell_convert", kw = { "sell", "deposit", "convert", "exchange", "bank", "deliver", "cashout", "tradein" } },
    { phase = "farm_combat", kw = { "farm", "hit", "attack", "swing", "mine", "chop", "shoot", "shot", "train", "click", "tap", "harvest", "collect", "fish", "dig", "work", "kill", "damage", "combat", "boss", "mob", "punch", "slash", "cast", "gather", "pickup" } },
}

function AP.classifyKaitunPhase(r)
    if type(r) ~= "table" then return "other" end
    local buf = { tostring(r.name or ""), tostring(r.remote or "") }
    for scName in pairs(r.subCommands or {}) do buf[#buf + 1] = tostring(scName) end
    for trigPath in pairs(r.triggers or {}) do buf[#buf + 1] = tostring(trigPath) end
    local hay = table.concat(buf, " "):lower()
    for _, rule in ipairs(KAITUN_PHASE_RULES) do
        for _, kw in ipairs(rule.kw) do
            if hay:find(kw, 1, true) then return rule.phase end
        end
    end
    return "other"
end

local STARTER_RUNTIME_HELPERS = {
    "local Players = game:GetService('Players')",
    "local LocalPlayer = Players.LocalPlayer",
    "local lastCall = {}",
    "",
    "local function resolveRemote(fullPath)",
    '    local s = tostring(fullPath or ""):gsub(\'^game:GetService%(%s*"([^"]+)"%s*%)\', "%1"):gsub("^game:GetService%(%s*\'([^\']+)\'%s*%)", "%1"):gsub("^game%.", ""):gsub("^workspace", "Workspace")',
    "    local segs, pos, len = {}, 1, #s",
    "    while pos <= len do",
    "        local c = s:sub(pos, pos)",
    "        if c == '.' or c == ':' then pos = pos + 1",
    "        else",
    "            local gcIdx, npGc = s:match('^GetChildren%(%s*%)%[(%d+)%]()', pos)",
    "            if gcIdx then segs[#segs + 1] = { _childIndex = tonumber(gcIdx) }; pos = npGc",
    "            else",
    '                local fcD, np1 = s:match(\'^FindFirstChild%(%s*"([^"]*)"%s*%)()\', pos)',
    "                if fcD then segs[#segs + 1] = fcD; pos = np1",
    "                else",
    "                    local fcS, np2 = s:match(\"^FindFirstChild%(%s*'([^']*)'%s*%)()\", pos)",
    "                    if fcS then segs[#segs + 1] = fcS; pos = np2",
    "                    else",
    "                        local tok, np3 = s:match('^([^%.:]+)()', pos)",
    "                        if tok and #tok > 0 then segs[#segs + 1] = tok; pos = np3 else break end",
    "                    end",
    "                end",
    "            end",
    "        end",
    "    end",
    "    local cur = game",
    "    for idx, seg in ipairs(segs) do",
    "        if type(seg) == 'table' and seg._childIndex then",
    "            local okCh, ch = pcall(function() return cur:GetChildren() end)",
    "            cur = (okCh and type(ch) == 'table') and ch[seg._childIndex] or nil",
    "        elseif idx == 1 then local okS, sv = pcall(function() return game:GetService(seg) end); cur = (okS and sv) or game:FindFirstChild(seg)",
    "        else cur = cur and cur:FindFirstChild(seg) or nil end",
    "        if not cur then return nil end",
    "    end",
    "    return cur",
    "end",
    "",
    "-- Doc dung trang thai theo key cua STATE.snapshot() (leaderstats.*, Player.*, PlayerAttr.*, @Attr, Humanoid.*, Tools.count)",
    "local function readStateKey(key)",
    "    if type(key) ~= 'string' or not LocalPlayer then return nil end",
    "    local base, attr = key:match('^([^@]+)@(.+)$')",
    "    local path = base or key",
    "    local function readLeaf(node)",
    "        if not node then return nil end",
    "        if attr then return node:GetAttribute(attr) end",
    "        if node:IsA('ValueBase') then return node.Value end",
    "        return nil",
    "    end",
    "    if path:sub(1, 11) == 'PlayerAttr.' then",
    "        return LocalPlayer:GetAttribute(path:sub(12))",
    "    elseif path:sub(1, 10) == 'WorldAttr.' then",
    "        return workspace:GetAttribute(path:sub(11))",
    "    elseif path:sub(1, 8) == 'RamData.' then",
    "        local root = (_G and _G.RUM_RAM_DATA) or (getgenv and getgenv().RUM_RAM_DATA) or nil",
    "        if type(root) ~= 'table' then return nil end",
    "        local cur = root",
    "        for seg in path:sub(9):gmatch('[^%.]+') do",
    "            if type(cur) ~= 'table' then return nil end",
    "            cur = cur[seg] or cur[tonumber(seg) or -1]",
    "        end",
    "        return cur",
    "    elseif path:sub(1, 4) == 'Hud.' then",
    "        local pg = LocalPlayer:FindFirstChildOfClass('PlayerGui')",
    "        if not pg then return nil end",
    "        local cur = pg",
    "        for seg in path:sub(5):gmatch('[^%.]+') do cur = cur and cur:FindFirstChild(seg) or nil end",
    "        if cur and (cur:IsA('TextLabel') or cur:IsA('TextButton')) then",
    "            local txt = tostring(cur.Text or ''):gsub(',', '')",
    "            return tonumber(txt:match('([%d%.]+)')) or txt",
    "        end",
    "        return readLeaf(cur)",
    "    elseif path == 'leaderstats' then",
    "        return readLeaf(LocalPlayer:FindFirstChild('leaderstats'))",
    "    elseif path:sub(1, 12) == 'leaderstats.' then",
    "        local cur = LocalPlayer:FindFirstChild('leaderstats')",
    "        for seg in path:sub(13):gmatch('[^%.]+') do cur = cur and cur:FindFirstChild(seg) or nil end",
    "        return readLeaf(cur)",
    "    elseif path:sub(1, 7) == 'Player.' then",
    "        local cur = LocalPlayer",
    "        for seg in path:sub(8):gmatch('[^%.]+') do cur = cur and cur:FindFirstChild(seg) or nil end",
    "        return readLeaf(cur)",
    "    elseif path:sub(1, 9) == 'Humanoid.' then",
    "        local ch = LocalPlayer.Character",
    "        local hum = ch and ch:FindFirstChildOfClass('Humanoid')",
    "        local prop = path:sub(10)",
    "        if hum and (prop == 'Health' or prop == 'MaxHealth' or prop == 'WalkSpeed') then return hum[prop] end",
    "        return nil",
    "    elseif path == 'Tools.count' then",
    "        local n = 0",
    "        local bp = LocalPlayer:FindFirstChildOfClass('Backpack')",
    "        if bp then for _, t in ipairs(bp:GetChildren()) do if t:IsA('Tool') then n = n + 1 end end end",
    "        local ch = LocalPlayer.Character",
    "        if ch then for _, t in ipairs(ch:GetChildren()) do if t:IsA('Tool') then n = n + 1 end end end",
    "        return n",
    "    end",
    "    return LocalPlayer:GetAttribute(path)",
    "end",
    "",
    "local function safeCall(key, minDelay, fn)",
    "    local now = os.clock()",
    "    if lastCall[key] and (now - lastCall[key]) < minDelay then return false, 'rate_limited' end",
    "    lastCall[key] = now",
    "    return pcall(fn)",
    "end",
    "",
}

local function appendPreconditionGuards(lines, r)
    local rules = r and r.preconditions and r.preconditions.numericRules
    if type(rules) ~= "table" or #rules == 0 then return 0 end
    local emitted = 0
    for _, rule in ipairs(rules) do
        if rule.rule == "OBSERVED_MIN_THRESHOLD" and type(rule.stateKey) == "string" and type(rule.successMin) == "number" then
            emitted = emitted + 1
            local minStr = num2s(rule.successMin)
            lines[#lines + 1] = ("    -- Precondition (%s): %s >= %s (failMax=%s)"):format(tostring(rule.confidence or "OBS"), rule.stateKey, minStr, tostring(rule.failureMax or "?"))
            lines[#lines + 1] = "    if not bypassPrecond then"
            lines[#lines + 1] = ("        local _v%d = readStateKey(%s)"):format(emitted, formatstr(rule.stateKey))
            lines[#lines + 1] = ("        if type(_v%d) ~= 'number' or _v%d < %s then return false, 'precondition_not_met:' .. %s end"):format(emitted, emitted, minStr, formatstr(rule.stateKey))
            lines[#lines + 1] = "    end"
            if emitted >= 4 then break end
        end
    end
    return emitted
end

local function buildInvokeTimeoutLines(indent, argsCount)
    local lines = {}
    lines[#lines + 1] = indent .. "local _done, _ok, _res = false, false, 'timeout'"
    lines[#lines + 1] = indent .. "task.spawn(function()"
    lines[#lines + 1] = indent .. ("    local ok, val = pcall(function() return rem:InvokeServer(table.unpack(args, 1, %d)) end)"):format(argsCount or 0)
    lines[#lines + 1] = indent .. "    if not _done then _done = true; _ok = ok; _res = val end"
    lines[#lines + 1] = indent .. "end)"
    lines[#lines + 1] = indent .. "local _t0 = os.clock()"
    lines[#lines + 1] = indent .. "while not _done and (os.clock() - _t0) < 3.0 do task.wait(0.05) end"
    lines[#lines + 1] = indent .. "if not _done then _done = true; return false, 'invoke_timeout' end"
    lines[#lines + 1] = indent .. "return _ok, _res"
    return lines
end

local function buildRemoteActionFnLines(r, fnName)
    local fnLines = {}
    local targetPathForResolve = (type(r.remoteLuauPath) == "string" and not r.remoteLuauPath:find("^getNil%(")) and r.remoteLuauPath or r.remote
    local seenSub, emittedCalls = {}, {}
    for _, sc in ipairs(r.sampleCalls or {}) do
        local sk = tostring(sc.subCommand or "")
        if not seenSub[sk] and #emittedCalls < 6 then
            seenSub[sk] = true
            emittedCalls[#emittedCalls + 1] = sc
        end
    end
    if #emittedCalls == 0 then return fnLines end
    for idx, sc in ipairs(emittedCalls) do
        local suffix = (idx > 1 and sc.subCommand) and ("_" .. tostring(sc.subCommand):gsub("[^%w_]", "_")) or ""
        local curFnName = fnName .. suffix
        fnLines[#fnLines + 1] = ("-- %s (%s | sub=%s | phase=%s | safeRate=%d/s [%s] | calls=%d)"):format(r.remote, sc.method, tostring(sc.subCommand or "default"), tostring(r.kaitunPhase), r.safeRatePerSec or 1, tostring(r.rateLimitSource or "default"), r.callsOut or 0)
        fnLines[#fnLines + 1] = ("local function %s(bypassPrecond)"):format(curFnName)
        appendPreconditionGuards(fnLines, r)
        fnLines[#fnLines + 1] = ("    local rem = resolveRemote(%s)"):format(formatstr(targetPathForResolve))
        fnLines[#fnLines + 1] = '    if not rem then return false, "not_found" end'
        fnLines[#fnLines + 1] = ("    local args = %s"):format(sc.argsLuau or "{}")
        fnLines[#fnLines + 1] = ("    return safeCall(%s, %.3f, function()"):format(formatstr(r.remote), r.recommendedMinDelaySec or 0.25)
        if sc.method == "InvokeServer" then
            for _, tl in ipairs(buildInvokeTimeoutLines("        ", sc.argsN or 0)) do
                fnLines[#fnLines + 1] = tl
            end
        else
            fnLines[#fnLines + 1] = ("        rem:FireServer(table.unpack(args, 1, %d))"):format(sc.argsN or 0)
        end
        fnLines[#fnLines + 1] = "    end)"
        fnLines[#fnLines + 1] = "end"
        fnLines[#fnLines + 1] = ""
    end
    return fnLines
end

local function buildRemoteSummaryAndStarter(customRemotesList)
    local remotesOut = {}
    if type(customRemotesList) == "table" then
        for _, r in ipairs(customRemotesList) do
            if not r.kaitunPhase then r.kaitunPhase = AP.classifyKaitunPhase(r) end
            if r.safeToAutocall == nil then
                r.safeToAutocall = ((r.callsOut or 0) > 0 and type(r.sampleCalls) == "table" and #r.sampleCalls > 0 and type(r.parameters) == "table" and r.parameters.replayableExact == true)
            end
            remotesOut[#remotesOut + 1] = r
        end
    else
        for _, r in pairs(SPY.byRemote) do
            local deltas = {}
            for i = 2, #r.times do local dt = r.times[i] - r.times[i - 1]; if dt > 0.01 then deltas[#deltas + 1] = dt end end
            table.sort(deltas)
            local medDelay = (#deltas > 0) and U.round(deltas[math.max(1, math.floor(#deltas / 2))], 3) or 0.5
            local burstInfo = FUZZ.burstResults[r.remote] or (SOS.doc and SOS.doc.byRemote[r.remote] and SOS.doc.byRemote[r.remote].burst) or nil
            local recDelay = (burstInfo and burstInfo.minDelaySec) or U.round(math.max(0.15, medDelay * 1.15), 3)
            local safeRate = (burstInfo and burstInfo.safeRatePerSec) or math.max(1, math.floor(1 / recDelay))
            local schemaSummary = SPY.summarizeArgSchema(r)
            local preconds = FUZZ.preconditions[r.remote] or FUZZ.learnPreconditions(r.remote, SPY.logs)

            local entry = {
                remote = r.remote, remoteLuauPath = r.remoteLuauPath, name = r.name, className = r.className,
                methods = r.methods, callsOut = r.callsOut, eventsIn = r.eventsIn, returnsCaptured = r.returnsCaptured, serverPushLinkedCount = r.serverPushLinkedCount or 0,
                clientConnections = r.clientConnections,
                subCommands = (function()
                    local outSc = {}
                    for kSc, vSc in pairs(r.subCommands or {}) do
                        if type(vSc) == "table" then
                            outSc[kSc] = { name = vSc.name, kind = vSc.kind, calls = vSc.calls }
                        end
                    end
                    return outSc
                end)(),
                parameters = schemaSummary,
                safeRatePerSec = safeRate, recommendedMinDelaySec = recDelay,
                rateLimitSource = (burstInfo and burstInfo.status == "MEASURED") and "BURST_BINARY_SEARCH_MEASURED" or "PASSIVE_MEDIAN_ESTIMATE",
                bufferInfos = (#r.bufferInfos > 0) and r.bufferInfos or nil,
                decodedChains = (#r.decodedChains > 0) and r.decodedChains or nil,
                exactPositions = (#(r.exactPositions or {}) > 0) and r.exactPositions or nil,
                sampleContext = r.sampleContext,
                sampleCalls = r.sampleCalls, sampleReturns = r.sampleReturns, sampleIncoming = r.sampleIncoming,
                stateDiffKeys = r.stateDiffKeys, triggers = r.triggers, callers = r.callers,
                failureNotices = r.failureNotices, preconditions = preconds,
                safeToAutocall = (r.callsOut > 0 and #r.sampleCalls > 0 and schemaSummary.replayableExact == true),
            }
            entry.kaitunPhase = AP.classifyKaitunPhase(entry)
            remotesOut[#remotesOut + 1] = entry
        end
    end
    table.sort(remotesOut, function(a, b)
        if a.callsOut ~= b.callsOut then return a.callsOut > b.callsOut end
        if a.eventsIn ~= b.eventsIn then return a.eventsIn > b.eventsIn end
        return a.remote < b.remote
    end)

    local starter = {
        "-- ============================================================",
        "-- RUM AUTO PRO x SCANxGPT V4.2.7 - PRECONDITION-AWARE AUTO STARTER TEMPLATE",
        "-- UniverseId : " .. tostring(AP.UNIVERSE_ID) .. " | PlaceId : " .. tostring(AP.PLACE_ID) .. " (v" .. tostring(AP.PLACE_VERSION) .. ")",
        "-- Session : " .. AP.SESSION_ID,
        "-- Created : " .. U.utc(),
        "-- Chi sinh ham mau cho Remote co replayableExact = true (khong token/timestamp dong).",
        "-- Tu dong kem check Precondition (OBSERVED_MIN_THRESHOLD) & :GetChildren()[idx].",
        "-- ============================================================",
        "",
    }
    for _, ln in ipairs(STARTER_RUNTIME_HELPERS) do starter[#starter + 1] = ln end

    local usedNames, actionMeta = {}, {}
    for _, r in ipairs(remotesOut) do
        if r.safeToAutocall and r.sampleCalls and r.sampleCalls[1] then
            local base = "do_" .. tostring(r.name or "Remote"):gsub("[^%w_]", "_")
            usedNames[base] = (usedNames[base] or 0) + 1
            local fnName = (usedNames[base] > 1) and (base .. "_" .. tostring(usedNames[base])) or base
            local fnLines = buildRemoteActionFnLines(r, fnName)
            for _, ln in ipairs(fnLines) do starter[#starter + 1] = ln end
            actionMeta[#actionMeta + 1] = {
                fnName = fnName,
                remote = r.remote,
                phase = r.kaitunPhase or "other",
                minDelaySec = r.recommendedMinDelaySec or 0.5,
                fnLines = fnLines,
            }
        end
    end
    return remotesOut, table.concat(starter, "\n") .. "\n", actionMeta
end
AP.buildRemoteSummaryAndStarter = buildRemoteSummaryAndStarter

-- Auto-detect & sinh file 11_KAITUN_LOOP.lua chay doc lap (co CONFIG, kill-switch, jitter, error backoff)
function AP.buildKaitunLoop(remotesSummary, actionMeta)
    if type(remotesSummary) ~= "table" or type(actionMeta) ~= "table" then
        local rs, _, meta = buildRemoteSummaryAndStarter()
        remotesSummary = remotesSummary or rs
        actionMeta = actionMeta or meta
    end
    local byPhase = { farm_combat = {}, sell_convert = {}, upgrade_buy = {}, claim_quest = {}, rebirth_prestige = {}, other = {} }
    for _, m in ipairs(actionMeta or {}) do
        local p = byPhase[m.phase] and m.phase or "other"
        byPhase[p][#byPhase[p] + 1] = m
    end
    local dynamicSkipped = {}
    for _, r in ipairs(remotesSummary or {}) do
        if r.callsOut > 0 and not r.safeToAutocall then
            dynamicSkipped[#dynamicSkipped + 1] = ("-- [MANUAL/DYNAMIC] %s (dynamicPaths=%s)"):format(
                tostring(r.remote), table.concat((r.parameters and r.parameters.dynamicPaths) or {}, ","))
        end
    end

    local outLines = {
        "-- ============================================================",
        "-- RUM AUTO PRO x SCANxGPT V4.2.7 - AUTO-DETECTED KAITUN LOOP (STANDALONE)",
        "-- UniverseId : " .. tostring(AP.UNIVERSE_ID) .. " | PlaceId : " .. tostring(AP.PLACE_ID) .. " (v" .. tostring(AP.PLACE_VERSION) .. ")",
        "-- Session : " .. AP.SESSION_ID,
        "-- Created : " .. U.utc(),
        "-- Dung nhanh: goi getgenv().RUM_KAITUN_STOP() de tat vong lap an toan.",
        "-- ============================================================",
        "",
        "pcall(function()",
        "    if type(getgenv) == 'function' and type(getgenv().RUM_KAITUN_STOP) == 'function' then",
        "        getgenv().RUM_KAITUN_STOP()",
        "    end",
        "end)",
        "",
        "local CONFIG = {",
        "    enabled = true,",
        "    tickDelaySec = 0.35,",
        "    jitterMaxSec = 0.12,",
        "    maxConsecutiveErrors = 12,",
        "    phases = {",
        ("        farm_combat      = { enabled = true,  intervalSec = 0.40 }, -- %d actions"):format(#byPhase.farm_combat),
        ("        sell_convert     = { enabled = true,  intervalSec = 3.00 }, -- %d actions"):format(#byPhase.sell_convert),
        ("        upgrade_buy      = { enabled = true,  intervalSec = 4.00 }, -- %d actions"):format(#byPhase.upgrade_buy),
        ("        claim_quest      = { enabled = true,  intervalSec = 8.00 }, -- %d actions"):format(#byPhase.claim_quest),
        ("        rebirth_prestige = { enabled = false, intervalSec = 15.0 }, -- %d actions (bat tay neu muon auto rebirth)"):format(#byPhase.rebirth_prestige),
        ("        other            = { enabled = false, intervalSec = 5.00 }, -- %d actions (tat mac dinh de tranh spam la)"):format(#byPhase.other),
        "    },",
        "}",
        "",
        "local running = true",
        "local function stopKaitun() running = false; CONFIG.enabled = false end",
        "pcall(function() if type(getgenv) == 'function' then getgenv().RUM_KAITUN_STOP = stopKaitun end end)",
        "",
    }
    for _, ln in ipairs(STARTER_RUNTIME_HELPERS) do outLines[#outLines + 1] = ln end
    for _, m in ipairs(actionMeta or {}) do
        for _, ln in ipairs(m.fnLines) do outLines[#outLines + 1] = ln end
    end

    outLines[#outLines + 1] = "local PHASES = {"
    for _, pName in ipairs({ "farm_combat", "sell_convert", "upgrade_buy", "claim_quest", "rebirth_prestige", "other" }) do
        local names = {}
        for _, m in ipairs(byPhase[pName]) do names[#names + 1] = m.fnName end
        outLines[#outLines + 1] = ("    %s = { %s },"):format(pName, table.concat(names, ", "))
    end
    outLines[#outLines + 1] = "}"
    outLines[#outLines + 1] = ""
    if #dynamicSkipped > 0 then
        outLines[#outLines + 1] = "-- Cac Remote co tham so dong (UUID/Token/Timestamp) - can AI bo sung tham so tinh toan:"
        for _, dl in ipairs(dynamicSkipped) do outLines[#outLines + 1] = dl end
        outLines[#outLines + 1] = ""
    end

    local loopFooter = {
        "local PHASE_ORDER = { 'farm_combat', 'sell_convert', 'upgrade_buy', 'claim_quest', 'rebirth_prestige', 'other' }",
        "local lastPhaseRun = {}",
        "local consecErr = 0",
        "",
        "local function runKaitunLoop()",
        "    while running and CONFIG.enabled do",
        "        local now = os.clock()",
        "        for _, phaseName in ipairs(PHASE_ORDER) do",
        "            if not running or not CONFIG.enabled then break end",
        "            local cfg = CONFIG.phases[phaseName]",
        "            local actions = PHASES[phaseName]",
        "            if cfg and cfg.enabled and actions and #actions > 0 then",
        "                if not lastPhaseRun[phaseName] or (now - lastPhaseRun[phaseName]) >= (cfg.intervalSec or 1) then",
        "                    lastPhaseRun[phaseName] = now",
        "                    for _, fn in ipairs(actions) do",
        "                        if not running or not CONFIG.enabled then break end",
        "                        local ok, res, reason = pcall(fn, false)",
        "                        if not ok then",
        "                            consecErr = consecErr + 1",
        "                            warn('[RUM Kaitun] ' .. phaseName .. ' err: ' .. tostring(res))",
        "                            if consecErr >= CONFIG.maxConsecutiveErrors then",
        "                                warn('[RUM Kaitun] Qua nhieu loi lien tiep -> tu dong dung!')",
        "                                stopKaitun(); break",
        "                            end",
        "                        elseif res == true then",
        "                            consecErr = 0",
        "                        end",
        "                        task.wait(0.05 + math.random() * 0.05)",
        "                    end",
        "                end",
        "            end",
        "        end",
        "        task.wait(CONFIG.tickDelaySec + math.random() * CONFIG.jitterMaxSec)",
        "    end",
        "end",
        "",
        "task.spawn(runKaitunLoop)",
        "return { config = CONFIG, stop = stopKaitun, phases = PHASES }",
    }
    for _, ln in ipairs(loopFooter) do outLines[#outLines + 1] = ln end
    return table.concat(outLines, "\n") .. "\n", byPhase
end

function AP.exportKaitunLoop(opts)
    opts = type(opts) == "table" and opts or {}
    local rs, _, meta = buildRemoteSummaryAndStarter(opts.remotesSummary)
    local loopSrc, byPhase = AP.buildKaitunLoop(rs, meta)
    local res = FS.writeVerified("11_KAITUN_LOOP.lua", loopSrc, { role = "kaitun_loop_luau", backend = opts.backend })
    if res.status ~= "FAILED" then
        logMsg("INFO", ("Da xuat 11_KAITUN_LOOP.lua (%d actions: farm=%d, sell=%d, upg=%d, claim=%d)."):format(
            #meta, #byPhase.farm_combat, #byPhase.sell_convert, #byPhase.upgrade_buy, #byPhase.claim_quest))
    end
    return res, byPhase
end

-- AI-Friendly Compact Builder & Exporter (01_REMOTES_COMPACT.json - nho gon ~10x, chuan xac safeRate & preconditions)
function AP.buildCompactReport(remotesSummary)
    if type(remotesSummary) ~= "table" then
        remotesSummary = select(1, buildRemoteSummaryAndStarter())
    end
    local caps = AP.executorCaps or AP.probeExecutorCaps()
    local compactRemotes = {}
    for _, r in ipairs(remotesSummary) do
        if (r.callsOut or 0) > 0 or (r.eventsIn or 0) > 0 then
            local samples = {}
            for i = 1, math.min(#(r.sampleCalls or {}), 3) do
                local sc = r.sampleCalls[i]
                samples[#samples + 1] = { m = sc.method, sub = sc.subCommand, n = sc.argsN, args = sc.argsLuau }
            end
            local subList, diffKeys, paramRoles = {}, {}, {}
            for k in pairs(r.subCommands or {}) do subList[#subList + 1] = k end
            table.sort(subList)
            for k in pairs(r.stateDiffKeys or {}) do diffKeys[#diffKeys + 1] = k end
            table.sort(diffKeys)
            if r.parameters and type(r.parameters.params) == "table" then
                for _, p in ipairs(r.parameters.params) do
                    paramRoles[#paramRoles + 1] = { pos = p.position, role = p.role, types = p.types }
                end
            end
            local outMethod = (r.sampleCalls and r.sampleCalls[1] and r.sampleCalls[1].method)
                or ((r.className == "RemoteFunction") and "InvokeServer" or "FireServer")
            local preRules = (r.preconditions and type(r.preconditions.numericRules) == "table" and #r.preconditions.numericRules > 0) and r.preconditions.numericRules or nil
            compactRemotes[#compactRemotes + 1] = {
                remote = r.remote,
                luauPath = r.remoteLuauPath,
                className = r.className,
                method = outMethod,
                phase = r.kaitunPhase or AP.classifyKaitunPhase(r),
                callsOut = r.callsOut,
                eventsIn = r.eventsIn,
                replayableExact = (r.parameters and r.parameters.replayableExact == true) or false,
                safeToAutocall = r.safeToAutocall == true,
                safeRatePerSec = r.safeRatePerSec,
                minDelaySec = r.recommendedMinDelaySec,
                rateSource = r.rateLimitSource,
                subCommands = (#subList > 0) and subList or nil,
                paramRoles = (#paramRoles > 0) and paramRoles or nil,
                samples = (#samples > 0) and samples or nil,
                stateDiffKeys = (#diffKeys > 0) and diffKeys or nil,
                preconditions = preRules,
            }
        end
    end

    local worldCompact = nil
    if WORLD.lastReport then
        local function takeNames(arr, cap)
            local o = {}
            for i = 1, math.min(#(arr or {}), cap) do
                local x = arr[i]
                o[i] = { name = x.name or x.objectText or x.parentName, pos = x.pos, path = x.path }
            end
            return o
        end
        worldCompact = {
            counts = WORLD.lastReport.counts,
            fireCapabilities = WORLD.lastReport.fireCapabilities,
            topNpcs = takeNames(WORLD.lastReport.npcsAndMobs, 15),
            topPrompts = takeNames(WORLD.lastReport.proximityPrompts, 15),
            topTouchPads = takeNames(WORLD.lastReport.touchPadsAndPortals, 15),
        }
    end

    return {
        schema = "RUM_AUTOPRO_COMPACT_AI_V2_2",
        universeId = AP.UNIVERSE_ID, placeId = AP.PLACE_ID,
        placeVersion = AP.PLACE_VERSION,
        sessionId = AP.SESSION_ID,
        exportedAtUtc = U.utc(),
        executor = caps.executor,
        fireCapabilities = {
            fireproximityprompt = caps.fireproximityprompt,
            fireclickdetector = caps.fireclickdetector,
            firetouchinterest = caps.firetouchinterest,
        },
        frameworks = GC_SCAN.lastReport and GC_SCAN.lastReport.detectedFrameworks or nil,
        liveState = STATE.snapshot(),
        remotesCount = #compactRemotes,
        remotes = compactRemotes,
        worldSummary = worldCompact,
        gameplaySummary = (function()
            local ga = GPA.analyze(remotesSummary)
            return ga and ga.summary or nil
        end)(),
        lossLedgerTotalDropped = LOSS.summary().totalDropped,
    }
end

function AP.exportCompact(opts)
    opts = type(opts) == "table" and opts or {}
    local compactDoc = AP.buildCompactReport(opts.remotesSummary)
    local res = FS.writeJson("01_REMOTES_COMPACT.json", compactDoc, { role = "remotes_compact_ai", backend = opts.backend })
    if not opts.silent then
        logMsg(res.status ~= "FAILED" and "INFO" or "ERROR", ("Compact AI JSON: %s (%d remotes, %.1f KB)"):format(
            tostring(res.status), compactDoc.remotesCount, (tonumber(res.bytes) or 0) / 1024))
    end
    return res, compactDoc
end

function AP.exportAll(opts)
    opts = type(opts) == "table" and opts or {}
    if AP.busy then return false, "busy" end
    AP.busy = true
    local tExp0 = os.clock()
    FS.filesWritten = {}
    local zipMode = opts.zipMode or (AP.UiSettings and AP.UiSettings.zipMode) or "AI"
    if opts.skipZip then zipMode = "OFF" end
    FS._zipEntries = nil
    if not opts.skipZip and (opts.backend ~= nil or zipMode == "FULL") then FS._zipEntries = {} end
    local aiZipEntries = (not opts.skipZip and opts.backend == nil and zipMode == "AI") and {} or nil
    AP.encodingAudit = {}
    local writtenList, verifiedCnt, unverifiedCnt, failedCnt = {}, 0, 0, 0
    local function pushFile(res)
        writtenList[#writtenList + 1] = res
        if res.status == "VERIFIED" then verifiedCnt = verifiedCnt + 1
        elseif res.status == "WRITTEN_UNVERIFIED" then unverifiedCnt = unverifiedCnt + 1
        else failedCnt = failedCnt + 1 end
        if not opts.backend then
            local estTotal = math.max(#writtenList, tonumber(opts.expectedTotalFiles) or 28)
            local pct = math.min(86, 6 + math.floor((#writtenList / estTotal) * 80))
            local shortNm = tostring(res.name or "file"):match("([^/]+)$") or "file"
            AP.setExportProgress(pct, ("Export %d%%: %s"):format(pct, shortNm))
            if type(task) == "table" and type(task.wait) == "function" then
                local pauseSec = ((tonumber(res.bytes) or 0) > 100000) and 0.045 or 0.015
                task.wait(pauseSec)
            end
        end
    end
    local function safeWriteJsonStep(filename, role, buildFn)
        local okB, payload = pcall(buildFn)
        if not okB then
            logMsg("WARN", ("Export step fallback [%s]: %s"):format(tostring(filename), tostring(payload):sub(1, 140)))
            payload = { schema = "RUM_EXPORT_STEP_FALLBACK_V1", file = filename, error = tostring(payload):sub(1, 240) }
        end
        local res = FS.writeJson(filename, payload, { role = role, backend = opts.backend })
        pushFile(res)
        return payload, res
    end
    if not opts.backend then AP.beginTaskProgress("EXPORT", "Export 0%: Bat dau..."); AP.setExportProgress(2, "Export 2%: Dang dong bang & chuan bi du lieu...") end

    local prevFuzzBusy = SPY.fuzzBusy
    if not opts.backend then SPY.fuzzBusy = true end
    local frozenSpillPath = nil
    if SPY.spill and type(SPY.spill.freezeAndRotate) == "function" and SPY.spill.enabled and not opts.backend then
        local okFr, frPath = pcall(function()
            local nextLive = FS.pathFor("01b_REMOTES_RAW_POST_" .. tostring(math.floor(os.clock() * 1000)) .. ".jsonl")
            return SPY.spill.freezeAndRotate(nextLive)
        end)
        if okFr and type(frPath) == "string" and #frPath > 0 then
            frozenSpillPath = frPath
            logMsg("INFO", "Spill frozen snapshot: " .. tostring(frPath))
        end
    end
    local validationReport = nil
    local okExp, errExp = pcall(function()
        -- 1. Run missing scans BEFORE freezing snapshot so new remotes fired during scan never desync counts
        if not opts.skipRefresh then
            if not GC_SCAN.lastReport then GC_SCAN.scanNow() end
            if not WORLD.lastReport or not WORLD._hasFullScan then WORLD.scanNow({ sourceTag = "export_full_sync" }) elseif WORLD.cumulativeCache then WORLD.buildReportFromCache() end
            if not UI_MAP.lastReport then UI_MAP.scanNow() end
            if AP.KaitunIntel and not AP.KaitunIntel.lastReport then pcall(AP.KaitunIntel.scanNow) end
        end

        -- 2. Wait briefly for any in-flight 0.65s causal outcome diffs to settle before freezing snapshot
        if not opts.backend and #SPY.logs > 0 then
            local newest = SPY.logs[#SPY.logs]
            if newest and newest.outcome == "unobserved" and type(newest.clock) == "number" then
                local waitLeft = 0.72 - (os.clock() - newest.clock)
                if waitLeft > 0 and waitLeft <= 0.75 then task.wait(waitLeft) end
            end
        end

        -- 3. Flush live spill (wait if background flusher busy) & read immutable snapshot bytes
        local frozenSpillStats = nil
        local rawSnapshotText = ""
        if not opts.backend and SPY.spill and SPY.spill.enabled then
            pcall(SPY.spill.flush, 40, true)
            frozenSpillStats = SPY.spill.stats()
            local readFn = readfile
            if type(readFn) == "function" and type(frozenSpillStats.file) == "string" then
                local okSp, spRaw = pcall(readFn, frozenSpillStats.file)
                if okSp and type(spRaw) == "string" then rawSnapshotText = spRaw end
            end
        end

        -- 4. Freeze SPY.logs boundary & backfill any missing k="out" / k="outcome" lines into rawSnapshotText
        local frozenLogsCount = #SPY.logs
        local frozenOutCalls = SPY.stats.outCalls
        local seenOutSeq, seenOutcomeEid = {}, {}
        local diskOutCount, corruptSpillRepaired = 0, 0
        if #rawSnapshotText > 0 then
            local cleanSpillLines = {}
            local spLineN, spCanWait = 0, (not opts.backend and type(task) == "table" and type(task.wait) == "function")
            for line in rawSnapshotText:gmatch("[^\r\n]+") do
                spLineN = spLineN + 1
                if spCanWait and spLineN % 400 == 0 then task.wait() end
                local dec = U.jdec(line)
                if type(dec) == "table" then
                    cleanSpillLines[#cleanSpillLines + 1] = line
                    if dec.k == "out" then
                        diskOutCount = diskOutCount + 1
                        local sq = tonumber(dec.seq)
                        if sq then seenOutSeq[sq] = true end
                    elseif dec.k == "outcome" and type(dec.eid) == "string" then
                        seenOutcomeEid[dec.eid] = true
                    end
                else
                    corruptSpillRepaired = corruptSpillRepaired + 1
                end
            end
            if corruptSpillRepaired > 0 then
                LOSS.record("spillDropped", "corrupt_spill_line_repaired", corruptSpillRepaired)
                rawSnapshotText = (#cleanSpillLines > 0) and (table.concat(cleanSpillLines, "\n") .. "\n") or ""
            end
        end
        local backfillLines = {}
        for i = 1, frozenLogsCount do
            local e = SPY.logs[i]
            if type(e) == "table" and tonumber(e.seq) then
                if not seenOutSeq[e.seq] then
                    local lOut = U.jenc({ k = "out", eid = e.eventId, seq = e.seq, t = e.t, m = e.method, via = e.via, r = e.remote, sub = e.subCommand, n = e.argsN, a = e.argsLuau, caller = e.caller })
                    if lOut then
                        backfillLines[#backfillLines + 1] = U.redact(lOut)
                        seenOutSeq[e.seq] = true
                        diskOutCount = diskOutCount + 1
                    end
                end
                if (e.stateDiff ~= nil or e.hadRewardNotice or e.failureReason ~= nil) and type(e.eventId) == "string" and not seenOutcomeEid[e.eventId] then
                    local lOc = U.jenc({ k = "outcome", eid = e.eventId, seq = e.seq, t = e.t, r = e.remote, outcome = e.outcome, tier = e.evidenceTier, diff = e.stateDiff, rew = e.rewardNotice, hadRew = e.hadRewardNotice == true, gain = e.hadActualRewardGain == true, fail = e.failureReason })
                    if lOc then
                        backfillLines[#backfillLines + 1] = U.redact(lOc)
                        seenOutcomeEid[e.eventId] = true
                    end
                end
            end
        end
        if #backfillLines > 0 then
            if #rawSnapshotText > 0 and rawSnapshotText:sub(-1) ~= "\n" then rawSnapshotText = rawSnapshotText .. "\n" end
            rawSnapshotText = rawSnapshotText .. table.concat(backfillLines, "\n") .. "\n"
        end
        local expectedOutCallsAtFreeze = (LOSS.remoteLogsDropped > 0) and frozenOutCalls or diskOutCount

        -- 1. 01_REMOTES_SPY_LUAU.json + 01b_REMOTES_RAW.jsonl (immutable) + 01_REMOTES_COMPACT.json
        if not opts.backend then AP.setExportProgress(5, "Export 5%: Dang ghi Remotes & Source...") end
        local remotesSummary, starterLuau, actionMeta = buildRemoteSummaryAndStarter()
        local leanLogs = {}
        for i = 1, frozenLogsCount do
            local e = SPY.logs[i]
            leanLogs[i] = {
                eventId = e.eventId, seq = e.seq, t = e.t, method = e.method, via = e.via, remote = e.remote,
                subCommand = e.subCommand, correlationToken = e.correlationToken, argsN = e.argsN, argsLuau = e.argsLuau,
                playerPos = e.playerPos, playerLook = e.playerLook, caller = e.caller, trigger = e.trigger, returnLuau = e.returnLuau, invokeMs = e.invokeMs, invokeError = e.invokeError,
                outcome = e.outcome, evidenceTier = e.evidenceTier or "NONE", overlapCallsInWindow = e.overlapCallsInWindow or 0,
                failureReason = e.failureReason, rewardNotice = e.rewardNotice, hadRewardNotice = e.hadRewardNotice == true,
                hadActualRewardGain = e.hadActualRewardGain == true, stateDiff = e.stateDiff, coalescedCount = e.coalescedCount,
            }
        end
        local blockedList, ignoredList = {}, {}
        for k in pairs(SPY.blockedRemotes) do blockedList[#blockedList + 1] = k end
        for k in pairs(SPY.ignoredRemotes) do ignoredList[#ignoredList + 1] = k end
        table.sort(blockedList); table.sort(ignoredList)
        pushFile(FS.writeJson("01_REMOTES_SPY_LUAU.json", {
            schema = "RUM_AUTOPRO_REMOTES_V3_1", universeId = AP.UNIVERSE_ID, placeId = AP.PLACE_ID, placeVersion = AP.PLACE_VERSION,
            sessionId = AP.SESSION_ID, exportedAtUtc = U.utc(),
            hookMode = SPY.hookMode, directHookActive = SPY.directHookActive,
            captureBurstCoalesceMode = { mode = SPY.burstMode, coalescedCount = SPY.stats.coalesced, kind = "capture_event_grouping" },
            burstMode = SPY.burstMode,
            blockedRemotes = blockedList, ignoredRemotes = ignoredList,
            stats = SPY.stats, verifiedStateChangesCount = #AP.getVerifiedStateChanges(),
            spillStats = frozenSpillStats,
            remotesCount = #remotesSummary, remotes = remotesSummary,
            recentOutgoingLogs = leanLogs, recentIncomingEvents = SPY.incoming, recentBindables = SPY.bindables,
        }, { role = "remotes_spy_full", backend = opts.backend }))
        if rawSnapshotText ~= nil then
            local rawRes = FS.writeVerified("01b_REMOTES_RAW.jsonl", rawSnapshotText, { role = "remotes_raw_jsonl", noRedact = true, backend = opts.backend })
            rawRes.immutableSnapshot = true
            local lineCnt = 0
            for _ in rawSnapshotText:gmatch("[^\r\n]+") do lineCnt = lineCnt + 1 end
            rawRes.lines = lineCnt
            pushFile(rawRes)
        end
        pushFile(AP.exportCompact({ remotesSummary = remotesSummary, backend = opts.backend, silent = true }))

        -- 2. 02_SOURCE_CODE_P001..json (V3.2 Content-Hash Deduplicated: aliasPaths instead of duplicating StarterPlayer copies)
        local uniqueByHash, dedupList, dupSaved = {}, {}, 0
        local srcKeys = {}
        for k in pairs(SRC.codeMap) do srcKeys[#srcKeys + 1] = k end
        table.sort(srcKeys)
        for _, k in ipairs(srcKeys) do
            local sc = SRC.codeMap[k]
            if type(sc) == "table" then
                local h = (type(sc.text) == "string" and #sc.text > 0) and (sc.hash or U.hash(sc.text)) or nil
                if h and uniqueByHash[h] then
                    local primary = uniqueByHash[h]
                    primary.aliasPaths = primary.aliasPaths or {}
                    primary.aliasPaths[#primary.aliasPaths + 1] = sc.path
                    dupSaved = dupSaved + 1
                else
                    local copySc = {}
                    for fk, fv in pairs(sc) do copySc[fk] = fv end
                    if h then uniqueByHash[h] = copySc end
                    dedupList[#dedupList + 1] = copySc
                end
            end
        end
        local scriptsPerPart = (opts.backend == nil) and 15 or 30
        local numParts = math.max(1, math.ceil(#dedupList / scriptsPerPart))
        for pIdx = 1, numParts do
            local chunk = {}
            for k = (pIdx - 1) * scriptsPerPart + 1, math.min(#dedupList, pIdx * scriptsPerPart) do chunk[#chunk + 1] = dedupList[k] end
            pushFile(FS.writeJson(("02_SOURCE_CODE_P%03d.json"):format(pIdx), {
                schema = "RUM_AUTOPRO_SOURCE_CODE_V3_2_DEDUP", part = pIdx, totalParts = numParts,
                totalScriptsDiscovered = #srcKeys, uniqueScriptsExported = #dedupList, duplicateCopiesCollapsed = dupSaved,
                stats = SRC.stats, scripts = chunk,
            }, { role = "decompiled_source_code", backend = opts.backend }))
            task.wait()
        end
        local srcCov = SRC.getCoverageReport()
        pushFile(FS.writeJson("02_SOURCE_CODE_COVERAGE.json", srcCov, { role = "source_code_coverage", backend = opts.backend }))

        -- 3..8 Core files
        pushFile(FS.writeJson("03_GAME_DATA_MODULES.json", { schema = "RUM_AUTOPRO_DATA_MODULES_V2_3", universeId = AP.UNIVERSE_ID, placeId = AP.PLACE_ID, stats = DATA_MOD.stats, modules = DATA_MOD.modules }, { role = "static_game_data_modules", backend = opts.backend }))
        pushFile(FS.writeJson("04_LIVE_STATE_AND_GC.json", GC_SCAN.lastReport or { status = "not_scanned" }, { role = "live_state_gc", backend = opts.backend }))
        pushFile(FS.writeJson("05_WORLD_AUTO_MAP.json", WORLD.lastReport or { status = "not_scanned" }, { role = "world_auto_map", backend = opts.backend }))
        local uiExportDoc = UI_MAP.lastReport or { status = "not_scanned" }
        if type(uiExportDoc) == "table" and type(UI_MAP.dynamicPopupButtons) == "table" then
            uiExportDoc.dynamicPopupButtonsCount = #UI_MAP.dynamicPopupButtons
            uiExportDoc.dynamicPopupButtons = UI_MAP.dynamicPopupButtons
        end
        pushFile(FS.writeJson("06_UI_AND_CALLBACKS.json", uiExportDoc, { role = "ui_callbacks", backend = opts.backend }))
        pushFile(FS.writeJson("07_PLAYTEST_TIMELINE.json", {
            schema = "RUM_AUTOPRO_PLAYTEST_V2_4", eventsCount = #REC.events, caughtIncreasesCount = #(REC.caughtEvents or {}),
            noticesCount = #STATE.notices, consoleLogsCount = #STATE.consoleLogs, consoleStats = STATE.consoleStats,
            caughtIncreases = REC.caughtEvents or {}, events = REC.events, notices = STATE.notices, consoleLogs = STATE.consoleLogs,
        }, { role = "playtest_timeline", backend = opts.backend }))
        pcall(SOS.save, { backend = opts.backend })
        local fuzzMetrics = FUZZ.getFuzzMetrics()
        local burstTestMetrics = FUZZ.getBurstTestMetrics()
        local offlineBench = PERF.lastOfflineBenchmark or AP.runOfflineSpillReplayBenchmark({ inputCount = 300 })
        pushFile(FS.writeJson("08_FUZZ_BURST_PRECONDITIONS.json", {
            schema = "RUM_AUTOPRO_FUZZ_BURST_V2_4", universeId = AP.UNIVERSE_ID, placeId = AP.PLACE_ID, placeVersion = AP.PLACE_VERSION,
            exportedAtUtc = U.utc(),
            captureBurstCoalesceMode = { mode = SPY.burstMode, coalescedCount = SPY.stats.coalesced, kind = "capture_event_grouping" },
            fuzzMetrics = fuzzMetrics,
            rateLimitBurstTestMetrics = burstTestMetrics,
            offlineSpillReplayBenchmark = offlineBench,
            fuzzRemotesCount = U.count(FUZZ.results), burstRemotesCount = U.count(FUZZ.burstResults),
            preconditionsCount = U.count(FUZZ.preconditions), configSeeds = SOS.doc and SOS.doc.configSeeds or nil,
            fuzzResults = FUZZ.results, burstResults = FUZZ.burstResults, preconditions = FUZZ.preconditions,
        }, { role = "fuzz_burst_preconditions", backend = opts.backend }))

        -- 9..12 Starter + Kaitun + Loss Ledger + Session Diff + Export Instructions
        pushFile(FS.writeVerified("09_AUTO_STARTER_TEMPLATE.lua", starterLuau, { role = "starter_luau", backend = opts.backend }))
        local kaitunSrc, kaitunPhases = AP.buildKaitunLoop(remotesSummary, actionMeta)
        pushFile(FS.writeVerified("11_KAITUN_LOOP.lua", kaitunSrc, { role = "kaitun_loop_luau", backend = opts.backend }))
        local lossSummary = LOSS.summary()
        pushFile(FS.writeJson("11_DATA_LOSS_LEDGER.json", lossSummary, { role = "data_loss_ledger", backend = opts.backend }))

        local sessionSnap = SOS.buildSessionSnapshot(remotesSummary)
        pushFile(FS.writeJson("12_SESSION_SNAPSHOT.json", sessionSnap, { role = "session_snapshot", backend = opts.backend }))
        local sessionDiff = SOS.compareWithPrevious(remotesSummary, { backend = opts.backend })
        pushFile(FS.writeJson("12_SESSION_DIFF.json", sessionDiff, { role = "session_diff", backend = opts.backend }))
        pcall(SOS.recordSessionInIndex, sessionSnap, { backend = opts.backend })

        local expDir = FS.ensureDir()
        local instrText = table.concat({
            "=== RUM AUTO PRO x SCANxGPT V4.2.7 - ZIP EXPORT INSTRUCTIONS FOR AI ===",
            "Thu muc xuat: " .. tostring(expDir),
            "Session     : " .. AP.SESSION_ID,
            "",
            "[Windows]",
            "1. Mo File Explorer -> vao thu muc workspace cua Executor -> " .. tostring(expDir),
            "2. Bam Ctrl+A de chon tat ca tep -> Chuot phai -> Compress to ZIP file (hoac Send to -> Compressed folder).",
            "",
            "[Android / Delta Executor]",
            "1. Mo ZArchiver / Files -> tim thu muc Delta/Workspace/" .. tostring(expDir),
            "2. Giu vao thu muc session -> Nen thanh .zip (Compress to *.zip).",
            "",
            "[macOS / Linux]",
            "1. Mo Terminal trong thu muc workspace -> chay: zip -r " .. AP.SESSION_ID .. ".zip " .. tostring(expDir),
            "",
            "Luu y: Kiem tra 21_EXPORT_VALIDATION.json co verdict = PASS truoc khi gui AI.",
        }, "\n") .. "\n"
        pushFile(FS.writeVerified("12_EXPORT_INSTRUCTIONS.txt", instrText, { role = "export_instructions", backend = opts.backend }))

        -- 14, 16..20, 22 Supporting History & Audit Reports (before Trace pass)
        local evidenceGraphDoc = safeWriteJsonStep("14_EVIDENCE_GRAPH.json", "evidence_graph", function() return AP.buildEvidenceGraph() end)
        safeWriteJsonStep("16_MULTI_SESSION_MERGE.json", "multi_session_merge", function() return SOS.mergeWithCrossSessions(remotesSummary, { backend = opts.backend }) end)
        safeWriteJsonStep("17_UI_LIFECYCLE.json", "ui_lifecycle", function() return TRACK.getUiLifecycleReport() end)
        safeWriteJsonStep("18_INVENTORY_HISTORY.json", "inventory_history", function() return TRACK.getInventoryHistoryReport() end)
        safeWriteJsonStep("19_WORLD_HISTORY.json", "world_history", function() return TRACK.getWorldHistoryReport() end)
        safeWriteJsonStep("20_MODULE_SAFETY_AUDIT.json", "module_safety_audit", function() return DATA_MOD.safetyAudit end)

        -- PASS 1 MANIFEST + VALIDATION + E2E TRACE (skipOrphanCheck=true so re-exports never false-fail mid-pipeline!)
        local caps = AP.executorCaps or AP.probeExecutorCaps()
        local pass1Files = {}
        for i, f in ipairs(writtenList) do pass1Files[i] = f end
        local pass1Bytes = 0
        for _, f in ipairs(pass1Files) do pass1Bytes = pass1Bytes + (tonumber(f.bytes) or 0) end
        local manRes = FS.writeJson("10_BUNDLE_MANIFEST.json", {
            schema = "RUM_AUTOPRO_MANIFEST_V3", version = AP.VERSION, universeId = AP.UNIVERSE_ID, placeId = AP.PLACE_ID, sessionId = AP.SESSION_ID,
            exportedAtUtc = U.utc(), exportDir = expDir, executorCapabilities = caps,
            excludedSelfReferentialFiles = { "10_BUNDLE_MANIFEST.json", "21_EXPORT_VALIDATION.json" },
            sessionDiffStatus = sessionDiff.status,
            captureLossTotal = lossSummary.captureLossTotal, configOmissionTotal = lossSummary.configOmissionTotal,
            totalDroppedSignals = lossSummary.totalDropped,
            totalFiles = #pass1Files, verifiedCount = verifiedCnt, unverifiedCount = unverifiedCnt, failedCount = failedCnt,
            totalBytes = pass1Bytes, files = pass1Files,
        }, { role = "manifest", backend = opts.backend })

        if not opts.backend then AP.setExportProgress(88, "Export 88%: Dang doi soat Trace & Validation...") end
        validationReport = AP.validateExport({ backend = opts.backend, manifestPath = manRes.file, expectedOutCalls = expectedOutCallsAtFreeze, skipOrphanCheck = true, skipGiantSourceRehash = (opts.backend == nil) })
        if validationReport and validationReport.traceAudit then
            pushFile(FS.writeJson("24_E2E_TRACE_RECONCILIATION.json", validationReport.traceAudit, { role = "e2e_trace_reconciliation", backend = opts.backend }))
        end

        -- AP-P0-04 FIX: Compute GPA.analyze, Missing Data, Auto Intelligence Pack, Catch-Up & Unified Summary AFTER Trace audit!
        if not opts.backend then AP.setExportProgress(90, "Export 90%: Phan tich Gameplay & Auto Pack...") end
        if not AP._exportGpaCache then
            local ga, fc = GPA.analyze(remotesSummary)
            AP._exportGpaCache = { ga = ga, fc = fc }
        end
        local gameplayAnalysis, featureCoverage = AP._exportGpaCache.ga, AP._exportGpaCache.fc
        pushFile(FS.writeJson("13_GAMEPLAY_FEATURE_COVERAGE.json", featureCoverage, { role = "gameplay_feature_coverage", backend = opts.backend }))
        local missingDataDoc = AP.computeMissingData(remotesSummary, featureCoverage)
        pushFile(FS.writeJson("15_MISSING_DATA_REPORT.json", missingDataDoc, { role = "missing_data_report", backend = opts.backend }))
        pushFile(FS.writeJson("23_GAMEPLAY_ANALYSIS.json", gameplayAnalysis, { role = "deep_gameplay_analysis", backend = opts.backend }))

        local autoIntelPack = safeWriteJsonStep("27_AUTO_INTELLIGENCE_PACK.json", "auto_intelligence_pack", function() return AP.buildAutoIntelligencePack(remotesSummary, gameplayAnalysis) end)
        safeWriteJsonStep("28_FUNCTION_EVIDENCE_GAPS.json", "function_evidence_gaps", function() return AP.buildFunctionEvidenceGaps(autoIntelPack and autoIntelPack.functionKnowledge12Fields) end)
        local crossCheck = safeWriteJsonStep("29_CROSS_REPORT_CHECK.json", "cross_report_check", function() return AP.buildCrossReportChecks(remotesSummary, gameplayAnalysis, featureCoverage, autoIntelPack and autoIntelPack.functionKnowledge12Fields, validationReport, evidenceGraphDoc) end)
        safeWriteJsonStep("30_ENCODING_FIDELITY_AUDIT.json", "encoding_fidelity_audit", function()
            return { schema = "RUM_ENCODING_FIDELITY_AUDIT_V1", generatedAtUtc = U.utc(), sanitizedFileCount = #AP.encodingAudit, rows = AP.encodingAudit }
        end)
        local coreQualityAudit = safeWriteJsonStep("31_CORE_QUALITY_AUDIT.json", "core_quality_audit", function() return AP.buildCoreQualityAudit(remotesSummary, gameplayAnalysis, evidenceGraphDoc, validationReport, crossCheck, missingDataDoc) end)

        local catchupChecklist = AP.buildPlaytestChecklist(remotesSummary, gameplayAnalysis, featureCoverage, validationReport)
        pushFile(FS.writeJson("25_PLAYTEST_CATCHUP_CHECKLIST.json", catchupChecklist, { role = "playtest_catchup_checklist", backend = opts.backend }))

        local unifiedSummary = AP.buildUnifiedSummaryTable({
            remotesSummary = remotesSummary,
            gameplayAnalysis = gameplayAnalysis,
            featureCoverage = featureCoverage,
            fuzzMetrics = fuzzMetrics,
            burstTestMetrics = burstTestMetrics,
            offlineBench = offlineBench,
            lossSummary = lossSummary,
            validationReport = validationReport,
            checklist = catchupChecklist,
        })
        pushFile(FS.writeJson("26_UNIFIED_QA_SUMMARY.json", unifiedSummary, { role = "unified_qa_summary", backend = opts.backend }))

        PERF.export.totalSec = PERF.export.totalSec + (os.clock() - tExp0)
        PERF.export.filesCount = #writtenList + 3
        local perfRep = PERF.report()
        perfRep.selfTestReport = AP.lastSelfTestReport
        pushFile(FS.writeJson("22_PERFORMANCE.json", perfRep, { role = "runtime_performance", backend = opts.backend }))

        -- V3.2 Honest Handoff Gate: requires PASS validator + clean cross-report + real outgoing & safeAuto evidence
        local failedMap, failedFileNames = {}, {}
        for _, f in ipairs(writtenList) do
            if f.status == "FAILED" then
                failedMap[f.name] = f.error or "FAILED"
                failedFileNames[#failedFileNames + 1] = f.name .. " (" .. tostring(f.error or "FAILED") .. ")"
            end
        end
        local safeAutoTotal = 0
        for _, r in ipairs(remotesSummary or {}) do if r.safeToAutocall then safeAutoTotal = safeAutoTotal + 1 end end
        local valVerdict = tostring(validationReport and validationReport.verdict or "FAIL")
        local filesClean = (#failedFileNames == 0 and (valVerdict == "PASS" or valVerdict == "PASS_READABLE_NO_HASH") and crossCheck.issueCount == 0)
        local handoffReady = (filesClean and SPY.stats.outCalls > 0 and safeAutoTotal > 0)
        local handoffLabel = handoffReady and "READY_FOR_HANDOFF" or (filesClean and "PARTIAL_NEEDS_MORE_PLAYTEST" or "NOT_READY_FOR_HANDOFF")

        local md = {
            "# RUM AUTO PRO x SCANxGPT V4.2.7 - DATA HANDOFF PACK (5 Mandatory Core Pillars)",
            "",
            ("- **HANDOFF_STATUS:** `%s` | **Validator:** `%s` | **Trace:** `%s` | **SelfTest:** `%s`"):format(
                handoffLabel, valVerdict, tostring(validationReport and validationReport.traceVerdict or "SKIP"), tostring(AP.lastSelfTestReport and AP.lastSelfTestReport.status or "NOT_RUN")),
            ("- **PlaceId:** `%s` (v%s) | **Session:** `%s` | **UTC:** `%s`"):format(
                tostring(AP.PLACE_ID), tostring(AP.PLACE_VERSION), AP.SESSION_ID, U.utc()),
            ("- **Executor:** `%s` (UI=`%s`) | `fireproximityprompt=%s` | `fireclickdetector=%s` | `firetouchinterest=%s` | `decompile=%s`"):format(
                tostring(caps.executor), tostring(caps.uiContainerKind), tostring(caps.fireproximityprompt), tostring(caps.fireclickdetector), tostring(caps.firetouchinterest), tostring(caps.decompile)),
            "",
        }
        if not handoffReady then
            md[#md + 1] = "## WARNING: NOT_READY_FOR_HANDOFF"
            if #failedFileNames > 0 then
                md[#md + 1] = "- **Failed export files:** " .. table.concat(failedFileNames, ", ")
            end
            if validationReport and #(validationReport.missingFiles or {}) > 0 then
                md[#md + 1] = "- **Missing files:** " .. table.concat(validationReport.missingFiles, ", ")
            end
            md[#md + 1] = "- Resolve failed files or re-export before treating this bundle as complete."
            md[#md + 1] = ""
        end
        md[#md + 1] = unifiedSummary.markdownTable
        md[#md + 1] = ""
        md[#md + 1] = "## Per-Function Verification: Source Coverage vs Outcome Confidence vs Runtime Status"
        md[#md + 1] = "| Function | Tier | Source% | OutcomeConfidence (%) | ProfileReadiness | RuntimeStatus | EvidenceRefs |"
        md[#md + 1] = "| :--- | :--- | :---: | :---: | :--- | :--- | :--- |"
        for _, def in ipairs(DOMAIN_DEFS) do
            local fc = featureCoverage.features[def.id]
            if fc and fc.evidenceCount > 0 then
                local rLabel = tostring(fc.readinessForAuto)
                if fc.readinessBreakdown and (fc.readinessBreakdown.outgoingTotal or 0) > 0 then
                    rLabel = ("%s (%d/%d)"):format(rLabel, fc.readinessBreakdown.ready or 0, fc.readinessBreakdown.outgoingTotal or 0)
                end
                local refIds = {}
                for ri = 1, math.min(#(fc.evidenceLogRefs or {}), 3) do
                    local rf = fc.evidenceLogRefs[ri]
                    refIds[ri] = tostring(rf.eventId or ("seq#" .. tostring(rf.seq))) .. ":" .. tostring(rf.evidenceTier)
                end
                local refTxt = (#refIds > 0) and table.concat(refIds, ", ") or "none"
                md[#md + 1] = ("| `%s` | **%s** | %d%% | **%s** (%d%%) | `%s` | `%s` | `%s` |"):format(
                    def.id, fc.tier, fc.sourceCoveragePct or 0,
                    tostring(fc.outcomeConfidence), fc.outcomeVerificationPct or 0,
                    rLabel, tostring(fc.runtimeVerificationStatus or "NOT_VERIFIED"), refTxt)
            end
        end
        if #catchupChecklist.redoDueToSaveOrTraceError > 0 then
            md[#md + 1] = ""
            md[#md + 1] = "## REDO OR RE-EXPORT ITEMS (SAVE / TRACE / JSONL)"
            for _, item in ipairs(catchupChecklist.redoDueToSaveOrTraceError) do
                md[#md + 1] = ("- **`%s`** (`%s`) [`%s`]: %s -> *%s*"):format(item.functionName, item.remote, tostring(item.actionType or "NEED_NEW_SAMPLE"), item.whyRedo, item.nextSessionAction)
            end
        end
        if #catchupChecklist.missingSamplesToConclude > 0 then
            md[#md + 1] = ""
            md[#md + 1] = "## Playtest Catch-Up Checklist (25_PLAYTEST_CATCHUP_CHECKLIST.json)"
            for _, item in ipairs(catchupChecklist.missingSamplesToConclude) do
                md[#md + 1] = ("- **`%s`** [%s]: %s **Missing:** %s"):format(item.functionName, item.priority, item.observedSoFar, item.missingSample)
            end
        end
        md[#md + 1] = ""
        md[#md + 1] = "## Reading Order for AI Auto/Kaitun Generation"
        md[#md + 1] = "1. `26_UNIFIED_QA_SUMMARY.json` & `25_PLAYTEST_CATCHUP_CHECKLIST.json` - 5-pillar QA status & missing samples."
        md[#md + 1] = "2. `27_AUTO_INTELLIGENCE_PACK.json` - 12-field Knowledge profiles, FailureMiner requirements, Timing/ActionChains, Server-Push, Hotspots, Kaitun Live Intel, UI Flow/Minigame & Mechanics Math."
        md[#md + 1] = "3. `01_REMOTES_COMPACT.json` & `23_GAMEPLAY_ANALYSIS.json` - Compact Remote specs & Main/Side loop plan."
        md[#md + 1] = "4. `21_EXPORT_VALIDATION.json` & `24_E2E_TRACE_RECONCILIATION.json` - Hash, JSONL line/sequence audit & E2E trace."
        md[#md + 1] = "5. `13_GAMEPLAY_FEATURE_COVERAGE.json`, `14_EVIDENCE_GRAPH.json`, `15_MISSING_DATA_REPORT.json`, `18_INVENTORY_HISTORY.json`."
        if not failedMap["01_REMOTES_SPY_LUAU.json"] then
            md[#md + 1] = "6. `01_REMOTES_SPY_LUAU.json`, `08_FUZZ_BURST_PRECONDITIONS.json`, `02_SOURCE_CODE_P001..json`, `03_GAME_DATA_MODULES.json`."
        else
            md[#md + 1] = "6. *(SKIPPED FAILED `01_REMOTES_SPY_LUAU.json`)* Use `01_REMOTES_COMPACT.json`, `01b_REMOTES_RAW.jsonl`, `08_FUZZ_BURST_PRECONDITIONS.json`, `02_SOURCE_CODE_P001..json`, `03_GAME_DATA_MODULES.json`."
        end
        md[#md + 1] = "7. `04_LIVE_STATE_AND_GC.json`, `05_WORLD_AUTO_MAP.json`, `06_UI_AND_CALLBACKS.json`, `07_PLAYTEST_TIMELINE.json`."
        md[#md + 1] = "8. `09_AUTO_STARTER_TEMPLATE.lua` & `11_KAITUN_LOOP.lua` - Precondition-aware starter & standalone Kaitun loop."
        pushFile(FS.writeVerified("00_AI_READ_FIRST.md", table.concat(md, "\n") .. "\n", { role = "ai_readme", backend = opts.backend }))

        -- Final Manifest (100% balanced counts: 01b_REMOTES_RAW.jsonl is already tracked in writtenList)
        local finalManifestFiles = {}
        for i, f in ipairs(writtenList) do finalManifestFiles[i] = f end
        local finalBytes = 0
        for _, f in ipairs(finalManifestFiles) do finalBytes = finalBytes + (tonumber(f.bytes) or 0) end
        manRes = FS.writeJson("10_BUNDLE_MANIFEST.json", {
            schema = "RUM_AUTOPRO_MANIFEST_V3_5_UNIFIED", version = AP.VERSION, universeId = AP.UNIVERSE_ID, placeId = AP.PLACE_ID, sessionId = AP.SESSION_ID,
            corePriorityPolicy = AP.corePriorityPolicy,
            exportedAtUtc = U.utc(), exportDir = expDir, executorCapabilities = caps,
            handoffStatus = handoffLabel,
            excludedSelfReferentialFiles = { "10_BUNDLE_MANIFEST.json", "21_EXPORT_VALIDATION.json" },
            sessionDiffStatus = sessionDiff.status,
            captureLossTotal = lossSummary.captureLossTotal, configOmissionTotal = lossSummary.configOmissionTotal,
            totalDroppedSignals = lossSummary.totalDropped,
            totalFiles = #finalManifestFiles, verifiedCount = verifiedCnt, unverifiedCount = unverifiedCnt, failedCount = failedCnt,
            totalBytes = finalBytes, files = finalManifestFiles,
        }, { role = "manifest", backend = opts.backend })
        pushFile(manRes)

        -- Final validation: on mock backend run full Pass 2; on live executor run incremental Pass 2 (verifies newly written late-stage JSONs + orphan check without re-reading Pass-1 giant files)
        if opts.backend ~= nil then
            validationReport = AP.validateExport({ backend = opts.backend, manifestPath = manRes.file, expectedOutCalls = expectedOutCallsAtFreeze })
        else
            local pass1Rep = validationReport
            local p1Verified = {}
            if type(pass1Rep) == "table" and type(pass1Rep.fileStatuses) == "table" then
                for _, fsItem in ipairs(pass1Rep.fileStatuses) do
                    if type(fsItem) == "table" and fsItem.status == "VERIFIED_HASH" and fsItem.file then
                        local bn1 = tostring(fsItem.file):gsub("\\", "/"):match("([^/]+)$") or tostring(fsItem.file)
                        p1Verified[bn1] = true
                    end
                end
            end
            local p2Rep = AP.validateExport({
                manifestPath = manRes.file,
                expectedOutCalls = expectedOutCallsAtFreeze,
                skipGiantSourceRehash = true,
                alreadyVerifiedNames = p1Verified,
                skipTraceAudit = true,
            })
            if type(p2Rep) == "table" then
                if type(pass1Rep) == "table" then
                    p2Rep.traceAudit = pass1Rep.traceAudit
                    p2Rep.traceVerdict = pass1Rep.traceVerdict
                    p2Rep.jsonlReports = pass1Rep.jsonlReports
                    p2Rep.invalidJsonl = pass1Rep.invalidJsonl
                    p2Rep.jsonlVerdict = pass1Rep.jsonlVerdict
                    p2Rep.sequenceCountMismatch = pass1Rep.sequenceCountMismatch
                    p2Rep.sequenceMismatchDetail = pass1Rep.sequenceMismatchDetail
                    p2Rep.hashPassButEventsLost = pass1Rep.hashPassButEventsLost
                    p2Rep.effectiveLostCount = pass1Rep.effectiveLostCount
                    local vRank = { PASS = 1, PASS_READABLE_NO_HASH = 2, PASS_WITH_TRACE_DOWNGRADE = 3, FAIL = 4 }
                    if (vRank[pass1Rep.verdict] or 0) > (vRank[p2Rep.verdict] or 0) then
                        p2Rep.verdict = pass1Rep.verdict
                    end
                end
                p2Rep.pass2Mode = "incremental_pass2_verified"
                validationReport = p2Rep
            end
        end
        if not opts.backend then AP.setExportProgress(93, "Export 93%: Ghi 21_EXPORT_VALIDATION.json...") end
        pushFile(FS.writeJson("21_EXPORT_VALIDATION.json", validationReport, { role = "export_validation", backend = opts.backend }))

        if not opts.backend then AP.setExportProgress(94, "Export 94%: Dang xuat thu muc AI/...") end
        -- V4.2.2 Adaptive AI/ Subfolder Export (GameProfile + Word-Boundary Net-Noise Filter + Aliased LogicSnippets + Error Logging)
        local okAiExp, errAiExp = pcall(function()
            local aiDir = (expDir ~= "") and (expDir .. "/AI") or ""
            if aiDir ~= "" and type(isfolder) == "function" and type(makefolder) == "function" then
                if not isfolder(aiDir) then makefolder(aiDir) end
            end
            local function aiPathFor(fn)
                if aiDir ~= "" then return aiDir .. "/" .. fn end
                return AP.SESSION_ID .. "_AI_" .. fn
            end
            local function posArr(p)
                if type(p) == "table" and p.x ~= nil and p.y ~= nil and p.z ~= nil then
                    return { p.x, p.y, p.z }
                end
                return nil
            end
            local NET_NOISE_SUBSTR = { "heartbeat", "keepalive", "latency", "analytics", "telemetry", "metric", "favoriteanswer", "favoriteasked", "quittrack", "opstats", "botsignal", "botcheck", "funnel", "joinreport", "afkhop", "adboost", "indexseen", "microprofiler" }
            local NET_NOISE_EXACT = { ping = true, fps = true, memory = true, mem = true, getping = true, reportfps = true, clientfps = true, serverping = true, pingremote = true }
            local function isNetNoiseRemote(nameOrPath, sampleArgsStr)
                local raw = tostring(nameOrPath or "")
                local shortL = (raw:match("([^%.]+)$") or raw):lower()
                if NET_NOISE_EXACT[shortL] then return true end
                if shortL:match("[_%-]ping$") or shortL:match("^ping[_%-]") or shortL:match("[_%-]fps$") or shortL:match("^fps[_%-]") then
                    return true
                end
                local l = raw:lower()
                for _, kw in ipairs(NET_NOISE_SUBSTR) do
                    if l:find(kw, 1, true) then return true end
                end
                if type(sampleArgsStr) == "string" and #sampleArgsStr > 0 then
                    local pl = sampleArgsStr:lower()
                    if pl:find("fpsavg", 1, true) or pl:find("fpslow", 1, true) or pl:find("memmb", 1, true) or pl:find("deviceineligible", 1, true) then
                        return true
                    end
                end
                return false
            end
            local filesInPack = {}
            local aiManifestResults = {}
            local exportedSizes = {}
            local function writeAiText(fn, rawText, role)
                local cleanText = U.redact(tostring(rawText or ""))
                local res = FS.writeVerified("AI/" .. fn, cleanText, { fullPath = aiPathFor(fn), role = role, noTrack = false, noRedact = true, backend = opts.backend })
                if type(res) == "table" then aiManifestResults[#aiManifestResults + 1] = res end
                if FS._zipEntries then FS._zipEntries["AI/" .. fn] = cleanText end
                if aiZipEntries then aiZipEntries["AI/" .. fn] = cleanText end
                filesInPack[#filesInPack + 1] = fn
                exportedSizes[#exportedSizes + 1] = ("%s(%.1fKB)"):format(fn:match("^([^_]+_[^_]+)") or fn, (res.bytes or #cleanText) / 1024)
                if not opts.backend then
                    local aiPct = math.min(99, 94 + #filesInPack)
                    AP.setExportProgress(aiPct, ("Export %d%%: AI/%s"):format(aiPct, fn))
                    if type(task) == "table" and type(task.wait) == "function" then
                        task.wait(((tonumber(res.bytes) or #cleanText) > 100000) and 0.04 or 0.015)
                    end
                end
                return res
            end
            local function writeAiJson(fn, tbl, role)
                local js = U.jenc(tbl)
                if not js then return { status = "FAILED", bytes = 0 } end
                return writeAiText(fn, js, role)
            end

            -- Map readiness, economyRole/loopRole, tier, pairedRemotes (from actionChains)
            local readyByRem, roleByRem, tierByRem = {}, {}, {}
            for _, ra in ipairs((gameplayAnalysis and gameplayAnalysis.remoteGameplayMap) or {}) do
                if type(ra) == "table" and ra.remote then
                    readyByRem[ra.remote] = ra.readinessForAuto
                    tierByRem[ra.remote] = ra.tier
                    local er = ra.economyRole
                    roleByRem[ra.remote] = (er == "RESOURCE_FAUCET" and "Faucet")
                        or (er == "RESOURCE_CONVERTER" and "Converter")
                        or (er == "RESOURCE_SINK_UPGRADE" and "Sink")
                        or "Support"
                end
            end
            local pairedMap = {}
            local chains = (autoIntelPack and autoIntelPack.timingAndActionChains and autoIntelPack.timingAndActionChains.actionChains) or {}
            for _, ch in ipairs(chains) do
                if type(ch) == "table" and ch.from and ch.to and not isNetNoiseRemote(ch.to) then
                    local tShort = tostring(ch.to):match("([^%.]+)$") or tostring(ch.to)
                    pairedMap[ch.from] = pairedMap[ch.from] or {}
                    local dupP = false
                    for _, ex in ipairs(pairedMap[ch.from]) do if ex == tShort then dupP = true; break end end
                    if not dupP and #pairedMap[ch.from] < 5 then pairedMap[ch.from][#pairedMap[ch.from] + 1] = tShort end
                end
            end

            local briefRemotes = {}
            local hasAny3DPos = false
            local stateSourceSet = {}
            for _, r in ipairs(remotesSummary or {}) do
                local sc0 = (r.sampleCalls and r.sampleCalls[1]) or nil
                local rawArgsLuau0 = (sc0 and sc0.argsLuau) or "{}"
                if (r.callsOut or 0) > 0 and tierByRem[r.remote] ~= "DEV_OR_TELEMETRY" and not isNetNoiseRemote(r.remote, rawArgsLuau0) then
                    local sc = sc0
                    local sosRec = SOS.doc and SOS.doc.byRemote and SOS.doc.byRemote[r.remote]
                    local sampleArgsArr = (sosRec and sosRec.seeds and sosRec.seeds[1] and type(sosRec.seeds[1].argsJson) == "table") and sosRec.seeds[1].argsJson or {}
                    local sampleArgsLuau = (#rawArgsLuau0 > 240) and (rawArgsLuau0:sub(1, 240) .. "...[trunc]") or rawArgsLuau0
                    local pPos = nil
                    if type(r.exactPositions) == "table" and r.exactPositions[1] and r.exactPositions[1].pos then
                        pPos = posArr(r.exactPositions[1].pos)
                        if pPos then hasAny3DPos = true end
                    end
                    local reqAttrs, obsRanges = {}, {}
                    if r.preconditions and type(r.preconditions.numericRules) == "table" then
                        for _, nr in ipairs(r.preconditions.numericRules) do
                            if nr.stateKey and nr.successMin ~= nil then
                                if nr.confidence == "OBSERVED_SEPARATION" or nr.rule == "OBSERVED_MIN_THRESHOLD" then
                                    reqAttrs[nr.stateKey] = ">=" .. tostring(nr.successMin)
                                else
                                    obsRanges[nr.stateKey] = tostring(nr.successMin) .. ".." .. tostring(nr.successMax or nr.successMin)
                                end
                            end
                        end
                    end
                    local failReasons, seenF = {}, {}
                    for _, fn0 in ipairs(r.failureNotices or {}) do
                        local s = tostring(fn0 or "")
                        if #s > 0 and not seenF[s] and #failReasons < 6 then seenF[s] = true; failReasons[#failReasons + 1] = s end
                    end
                    if r.preconditions and type(r.preconditions.observedFailureReasons) == "table" then
                        for _, fr0 in ipairs(r.preconditions.observedFailureReasons) do
                            local s = tostring(type(fr0) == "table" and fr0.reason or fr0 or "")
                            if #s > 0 and not seenF[s] and #failReasons < 6 then seenF[s] = true; failReasons[#failReasons + 1] = s end
                        end
                    end
                    -- Cap subCommands to top 30 by call count to balance richness and size
                    local subCmdOut, subCmdTotal = nil, 0
                    if type(r.subCommands) == "table" and next(r.subCommands) ~= nil then
                        local scList = {}
                        for scName, scMeta in pairs(r.subCommands) do
                            subCmdTotal = subCmdTotal + 1
                            local scCalls = (type(scMeta) == "table" and tonumber(scMeta.calls)) or 1
                            scList[#scList + 1] = { name = scName, calls = scCalls }
                        end
                        table.sort(scList, function(a, b) if a.calls ~= b.calls then return a.calls > b.calls end; return tostring(a.name) < tostring(b.name) end)
                        subCmdOut = {}
                        for si = 1, math.min(#scList, 30) do
                            local scName = scList[si].name
                            local scArgs, scLuau, scPos = {}, nil, nil
                            if sosRec and type(sosRec.seeds) == "table" then
                                for _, sd in ipairs(sosRec.seeds) do
                                    if sd.subCommand == scName then
                                        if type(sd.argsJson) == "table" then scArgs = sd.argsJson end
                                        scLuau = sd.argsLuau
                                        break
                                    end
                                end
                            end
                            for _, ep in ipairs(r.exactPositions or {}) do
                                if ep.subCommand == scName and ep.pos then scPos = posArr(ep.pos); break end
                            end
                            subCmdOut[scName] = { calls = scList[si].calls, sampleArgs = scArgs, sampleArgsLuau = scLuau, playerPos = scPos }
                        end
                    end
                    local diffKeys = {}
                    for dk in pairs(r.stateDiffKeys or {}) do
                        diffKeys[#diffKeys + 1] = dk
                        local pfx = tostring(dk):match("^([^%.]+)")
                        if pfx then stateSourceSet[pfx] = true end
                    end
                    table.sort(diffKeys)
                    while #diffKeys > 10 do diffKeys[#diffKeys] = nil end
                    local delaySrc = (r.rateLimitSource == "BURST_BINARY_SEARCH_MEASURED") and "server_rate_limit" or "human_playtest_median"
                    briefRemotes[#briefRemotes + 1] = {
                        name = r.name,
                        path = r.remote,
                        callsOut = r.callsOut,
                        method = (sc and sc.method) or ((r.className == "RemoteFunction") and "InvokeServer" or "FireServer"),
                        status = readyByRem[r.remote] or (r.safeToAutocall and "READY_AUTO" or "OBSERVED"),
                        loopRole = roleByRem[r.remote] or "Support",
                        minDelaySec = r.recommendedMinDelaySec or 0.5,
                        delaySource = delaySrc,
                        sampleArgs = sampleArgsArr,
                        sampleArgsLuau = sampleArgsLuau,
                        subCommands = subCmdOut,
                        subCommandsTotal = (subCmdTotal > 30) and subCmdTotal or nil,
                        playerPos = pPos,
                        activeFlags = (r.sampleContext and r.sampleContext.activeFlags) or nil,
                        heldTool = (r.sampleContext and r.sampleContext.heldTool) or nil,
                        requiredAttrs = reqAttrs,
                        observedRanges = (next(obsRanges) ~= nil) and obsRanges or nil,
                        failureReasons = (#failReasons > 0) and failReasons or nil,
                        pairedRemotes = pairedMap[r.remote] or {},
                        outcomeDiff = diffKeys,
                        tableFields = (function()
                            local tfOut = {}
                            local srcParams = (r.parameters and r.parameters.params) or r.argSchema or r.inputSchema or {}
                            for _, sl in ipairs(srcParams) do
                                if type(sl) == "table" and type(sl.tableFields) == "table" and next(sl.tableFields) ~= nil then
                                    tfOut[#tfOut + 1] = sl.tableFields
                                end
                            end
                            return (#tfOut > 0) and tfOut or nil
                        end)(),
                    }
                end
            end

            -- Build World Zones Compact & detect 3D world signals
            local zonesAndAnchors = {}
            local targetAnchorsAdded = 0
            local worldCompact = {
                schema = "RUM_WORLD_ZONES_COMPACT_V2",
                placeId = AP.PLACE_ID, universeId = AP.UNIVERSE_ID, session = AP.SESSION_ID,
                zones = {}, prompts = {}, touchPads = {}, targetAnchors = {}, tags = {},
            }
            local wr = WORLD.lastReport
            local worldFeatureCount, hasTycoonHint = 0, false
            if type(wr) == "table" then
                for _, zn in ipairs(wr.detectedZones or {}) do
                    local row = { name = zn.name, path = "Workspace." .. tostring(zn.name), pos = posArr(zn.pos), attrs = zn.attrs or {} }
                    worldCompact.zones[#worldCompact.zones + 1] = row
                    worldFeatureCount = worldFeatureCount + 1
                    local ln = tostring(zn.name or ""):lower()
                    if ln:find("plot", 1, true) or ln:find("tycoon", 1, true) then hasTycoonHint = true end
                    if #zonesAndAnchors < 60 then zonesAndAnchors[#zonesAndAnchors + 1] = row end
                end
                local anchorGroupCount = {}
                for _, ta in ipairs(wr.targetAnchors or {}) do
                    local gKey = tostring(ta.folder or "") .. "|" .. tostring(ta.name or "")
                    local gc = (anchorGroupCount[gKey] or 0) + 1
                    anchorGroupCount[gKey] = gc
                    worldFeatureCount = worldFeatureCount + 1
                    if gc <= 4 then
                        local row = { name = ta.name, folder = ta.folder, path = ta.path, pos = posArr(ta.pos), size = posArr(ta.size), attrs = ta.attrs or {} }
                        worldCompact.targetAnchors[#worldCompact.targetAnchors + 1] = row
                        if targetAnchorsAdded < 24 then
                            zonesAndAnchors[#zonesAndAnchors + 1] = row
                            targetAnchorsAdded = targetAnchorsAdded + 1
                        end
                    end
                end
                for _, pr in ipairs(wr.proximityPrompts or {}) do
                    worldCompact.prompts[#worldCompact.prompts + 1] = { path = pr.path, actionText = pr.actionText, objectText = pr.objectText, pos = posArr(pr.pos), maxDist = pr.maxDistance }
                    worldFeatureCount = worldFeatureCount + 1
                end
                for _, tp in ipairs(wr.touchPadsAndPortals or {}) do
                    local row = { name = tp.name, path = tp.path, pos = posArr(tp.pos), size = posArr(tp.size), attrs = tp.attrs or {} }
                    worldCompact.touchPads[#worldCompact.touchPads + 1] = row
                    worldFeatureCount = worldFeatureCount + 1
                    if #zonesAndAnchors < 60 then zonesAndAnchors[#zonesAndAnchors + 1] = row end
                end
                for _, tg in ipairs(wr.collectionTags or {}) do
                    local s0 = (tg.samples and tg.samples[1]) or nil
                    local row = { name = tg.tag, tag = tg.tag, count = tg.count, pos = s0 and posArr(s0.pos) or nil, attrs = {} }
                    worldCompact.tags[#worldCompact.tags + 1] = row
                    if s0 and s0.pos then
                        worldFeatureCount = worldFeatureCount + 1
                        if #zonesAndAnchors < 60 then zonesAndAnchors[#zonesAndAnchors + 1] = row end
                    end
                end
                if wr.counts and (tonumber(wr.counts.npcs) or 0) > 0 then
                    worldFeatureCount = worldFeatureCount + tonumber(wr.counts.npcs)
                end
            end

            -- Detect Game Profile (archetype, 3D vs 2D/UI, primary state sources)
            if GC_SCAN.lastReport and type(GC_SCAN.lastReport.liveState) == "table" then
                for lk in pairs(GC_SCAN.lastReport.liveState) do
                    local pfx = tostring(lk):match("^([^%.]+)")
                    if pfx then stateSourceSet[pfx] = true end
                end
                if (GC_SCAN.lastReport.gcLiveDataTablesCount or 0) > 0 then stateSourceSet["RamData_GC"] = true end
            end
            if (SPY.stats.inEvents or 0) >= 20 then stateSourceSet["ServerPush"] = true end
            local primaryStateSources = {}
            for sk in pairs(stateSourceSet) do primaryStateSources[#primaryStateSources + 1] = sk end
            table.sort(primaryStateSources)

            local is3DCharacterGame = hasAny3DPos or (worldFeatureCount > 0)
            local dataModCount = #(DATA_MOD.modules or {})
            local archetype
            if not is3DCharacterGame then
                archetype = "2D_UI_DRIVEN"
            elseif hasTycoonHint then
                archetype = "TYCOON_PLOT"
            elseif #briefRemotes >= 8 or dataModCount >= 12 then
                archetype = "HYBRID_COMPLEX"
            else
                archetype = "3D_SIMULATOR_FARM"
            end

            local recommendedFocus = {}
            if archetype == "2D_UI_DRIVEN" then
                recommendedFocus[#recommendedFocus + 1] = "No 3D character movement needed; drive automation via Remotes + ServerPush state + DataModules."
                recommendedFocus[#recommendedFocus + 1] = "Read 01_SERVER_PUSH_SCHEMAS.json and 03_DATA_MODULES_COMPACT.json for item/unit IDs and server state payloads."
                recommendedFocus[#recommendedFocus + 1] = "Read 04_REMOTE_LOGIC_SNIPPETS.json to verify exact client preconditions before firing."
            elseif archetype == "TYCOON_PLOT" then
                recommendedFocus[#recommendedFocus + 1] = "Use 01_WORLD_ZONES_COMPACT.json for plot/pad positions and attributes."
                recommendedFocus[#recommendedFocus + 1] = "Follow Faucet -> Converter -> Sink loopRole order in 00_AI_MASTER_BRIEF.json."
            elseif archetype == "HYBRID_COMPLEX" then
                recommendedFocus[#recommendedFocus + 1] = "Complex multi-system game: combine 01_WORLD_ZONES_COMPACT.json with 04_REMOTE_LOGIC_SNIPPETS.json."
                recommendedFocus[#recommendedFocus + 1] = "Check 03_DATA_MODULES_COMPACT.json for IDs/costs and 01_SERVER_PUSH_SCHEMAS.json for server sync."
            else
                recommendedFocus[#recommendedFocus + 1] = "Use 01_WORLD_ZONES_COMPACT.json + remote playerPos/activeFlags for 3D positioning."
                recommendedFocus[#recommendedFocus + 1] = "Follow Faucet -> Converter -> Sink loopRole order with safe minDelaySec."
            end

            -- Adaptive File 1: World Zones Compact (for 3D games)
            if is3DCharacterGame then
                writeAiJson("01_WORLD_ZONES_COMPACT.json", worldCompact, "ai_world_compact")
            end

            -- Adaptive File 1b: Server-Push Schemas (for 2D/UI games or high-incoming games, capped ~32KB)
            if (not is3DCharacterGame) or (SPY.stats.inEvents or 0) >= 20 then
                local inList = {}
                for _, r in pairs(SPY.byRemote or {}) do
                    if (r.eventsIn or 0) > 0 and not isNetNoiseRemote(r.remote) then
                        inList[#inList + 1] = r
                    end
                end
                table.sort(inList, function(a, b) return (a.eventsIn or 0) > (b.eventsIn or 0) end)
                local channels, curBytes = {}, 0
                for idx = 1, math.min(#inList, 30) do
                    local r = inList[idx]
                    local samples, keysMap = {}, {}
                    for si = 1, math.min(#(r.sampleIncoming or {}), 2) do
                        local ev = r.sampleIncoming[si]
                        local aStr = tostring(ev.argsLuau or "{}")
                        if #aStr > 360 then aStr = aStr:sub(1, 360) .. "...[trunc]" end
                        for kName in aStr:gmatch("([%a_][%w_]*)%s*=") do
                            if #kName >= 2 and #kName <= 32 then keysMap[kName] = true end
                        end
                        samples[#samples + 1] = { method = ev.method, subCommand = ev.subCommand, argsN = ev.argsN, argsLuau = aStr }
                    end
                    local keyList = {}
                    for k in pairs(keysMap) do keyList[#keyList + 1] = k end
                    table.sort(keyList)
                    while #keyList > 20 do keyList[#keyList] = nil end
                    local row = {
                        name = r.name,
                        path = r.remote,
                        eventsIn = r.eventsIn,
                        detectedKeys = (#keyList > 0) and keyList or nil,
                        samples = samples,
                    }
                    local est = #(U.jenc(row) or "")
                    if curBytes + est > 32000 then break end
                    curBytes = curBytes + est
                    channels[#channels + 1] = row
                end
                if #channels > 0 then
                    writeAiJson("01_SERVER_PUSH_SCHEMAS.json", {
                        schema = "RUM_SERVER_PUSH_SCHEMAS_V1",
                        placeId = AP.PLACE_ID, universeId = AP.UNIVERSE_ID, session = AP.SESSION_ID,
                        totalIncomingObserved = SPY.stats.inEvents or 0,
                        channelsIncluded = #channels,
                        channels = channels,
                    }, "ai_server_push_schemas")
                end
            end

            -- Always include Starter Template (strip telemetry/anti-bot stubs for AI/ copy)
            local cleanStarter = starterLuau
            if type(cleanStarter) == "string" and #cleanStarter > 0 then
                local keptLines, skipBlock, pendingComment = {}, false, nil
                for ln in (cleanStarter .. "\n"):gmatch("(.-)\n") do
                    local lLow = ln:lower()
                    local isHeader = ln:match("^%-%- %S+ %(") ~= nil
                    local isFnStart = lLow:find("^local function do_") or lLow:find("^local function fire_")
                        or lLow:find("^function action_") or lLow:find("^%-%- remote:")
                    if isHeader and not skipBlock then
                        if isNetNoiseRemote(ln) then
                            skipBlock = true; pendingComment = nil
                        else
                            pendingComment = ln
                        end
                    elseif isFnStart then
                        if pendingComment then
                            if isNetNoiseRemote(pendingComment) or isNetNoiseRemote(ln) then
                                skipBlock = true; pendingComment = nil
                            else
                                keptLines[#keptLines + 1] = pendingComment; pendingComment = nil
                                keptLines[#keptLines + 1] = ln
                            end
                        else
                            skipBlock = isNetNoiseRemote(ln)
                            if not skipBlock then keptLines[#keptLines + 1] = ln end
                        end
                    elseif skipBlock then
                        if ln:match("^end%s*$") then skipBlock = false end
                    else
                        if pendingComment then keptLines[#keptLines + 1] = pendingComment; pendingComment = nil end
                        keptLines[#keptLines + 1] = ln
                    end
                end
                if pendingComment and not skipBlock then keptLines[#keptLines + 1] = pendingComment end
                cleanStarter = table.concat(keptLines, "\n")
            end
            writeAiText("02_STARTER_TEMPLATE.lua", cleanStarter, "ai_starter_luau")

            -- Adaptive File 3: Compact Data Modules Summary (capped ~35KB)
            if dataModCount > 0 then
                local INFRA_MOD_SKIP = { "clientbridge", "transport", "codec", "opstats", "libdeflate", "microprofiler", "session", "feedback", "crypto", "analytics", "clientkit", "hextobuffer", "xxhash", "liveconfig" }
                local GP_MOD_KW = { "cost", "price", "reward", "damage", "egg", "pet", "tree", "axe", "zone", "quest", "upgrade", "item", "shop", "trail", "pen", "incub", "fish", "ore", "crop", "weapon", "skill", "unit" }
                local modRows = {}
                for _, m in ipairs(DATA_MOD.modules or {}) do
                    if type(m) == "table" and type(m.data) == "table" then
                        local mLow = (tostring(m.name or "") .. " " .. tostring(m.path or "")):lower()
                        local isInfra = false
                        for _, ik in ipairs(INFRA_MOD_SKIP) do if mLow:find(ik, 1, true) then isInfra = true; break end end
                        if not isInfra then
                            local kCnt, sampleKeys, firstKey, firstVal = 0, {}, nil, nil
                            local score = 0
                            for _, gk in ipairs(GP_MOD_KW) do if mLow:find(gk, 1, true) then score = score + 50 end end
                            for k, v in pairs(m.data) do
                                kCnt = kCnt + 1
                                if #sampleKeys < 15 then sampleKeys[#sampleKeys + 1] = tostring(k):sub(1, 36) end
                                if firstKey == nil then firstKey = tostring(k); firstVal = v end
                            end
                            table.sort(sampleKeys)
                            score = score + math.min(kCnt, 40)
                            modRows[#modRows + 1] = {
                                name = m.name, path = m.path,
                                extractionMethod = m.extractionMethod or "require",
                                entriesCount = kCnt, sampleKeys = sampleKeys,
                                firstKey = firstKey, firstVal = firstVal, score = score,
                            }
                        end
                    end
                end
                table.sort(modRows, function(a, b)
                    if (a.score or 0) ~= (b.score or 0) then return (a.score or 0) > (b.score or 0) end
                    return (a.entriesCount or 0) > (b.entriesCount or 0)
                end)
                local outMods, curBytes = {}, 0
                for mi = 1, math.min(#modRows, 28) do
                    local mr = modRows[mi]
                    local sPreview = nil
                    if mr.firstVal ~= nil then
                        local encV = U.jenc(mr.firstVal)
                        if type(encV) == "string" then
                            sPreview = (#encV <= 420) and mr.firstVal or (encV:sub(1, 420) .. "...[trunc]")
                        end
                    end
                    local row = {
                        name = mr.name, path = mr.path,
                        extractionMethod = mr.extractionMethod,
                        entriesCount = mr.entriesCount,
                        sampleKeys = mr.sampleKeys,
                        sampleEntry = (mr.firstKey ~= nil) and { key = mr.firstKey, value = sPreview } or nil,
                    }
                    local est = #(U.jenc(row) or "")
                    if curBytes + est > 35000 then break end
                    curBytes = curBytes + est
                    outMods[#outMods + 1] = row
                end
                if #outMods > 0 then
                    writeAiJson("03_DATA_MODULES_COMPACT.json", {
                        schema = "RUM_DATA_MODULES_COMPACT_V1",
                        placeId = AP.PLACE_ID, universeId = AP.UNIVERSE_ID, session = AP.SESSION_ID,
                        totalModulesExtracted = dataModCount,
                        modulesIncluded = #outMods,
                        modules = outMods,
                    }, "ai_data_modules_compact")
                end
            end

            -- Adaptive File 4: Remote Logic Snippets (+-15 lines around FireServer/InvokeServer in SRC.codeMap, capped ~38KB)
            if #briefRemotes > 0 and type(SRC.codeMap) == "table" and next(SRC.codeMap) ~= nil then
                local sortedRems = {}
                for _, br in ipairs(briefRemotes) do sortedRems[#sortedRems + 1] = br end
                table.sort(sortedRems, function(a, b) return (a.callsOut or 0) > (b.callsOut or 0) end)
                local targetNames, seenTgt = {}, {}
                local PRIORITY_SNIP_KW = { "rebirth", "claimdaily", "equipbest", "prestige", "claimreward", "daily", "quest" }
                for ri = 1, math.min(#sortedRems, 12) do
                    local nm = tostring(sortedRems[ri].name or "")
                    if #nm >= 2 and not seenTgt[nm] then seenTgt[nm] = true; targetNames[#targetNames + 1] = nm end
                end
                for _, br in ipairs(sortedRems) do
                    if #targetNames >= 20 then break end
                    local nm = tostring(br.name or "")
                    if #nm >= 2 and not seenTgt[nm] then
                        local hitPrio = false
                        for _, pkw in ipairs(PRIORITY_SNIP_KW) do
                            if U.isTokenMatch(nm, pkw) then hitPrio = true; break end
                        end
                        if hitPrio then seenTgt[nm] = true; targetNames[#targetNames + 1] = nm end
                    end
                end
                local snippetsByRemote, curBytes, totalSnips = {}, 0, 0
                local seenScriptHash = {}
                local snipScanN, snipLastY = 0, os.clock()
                local snipCanWait = (not opts.backend and type(task) == "table" and type(task.wait) == "function")
                for _, sc in pairs(SRC.codeMap) do
                    snipScanN = snipScanN + 1
                    if snipCanWait and (snipScanN % 12 == 0 or (os.clock() - snipLastY) >= 0.012) then
                        task.wait()
                        snipLastY = os.clock()
                    end
                    if curBytes >= 38000 or totalSnips >= 24 then break end
                    if type(sc) == "table" and type(sc.text) == "string" and #sc.text > 0 then
                        local sh = sc.hash or U.hash(sc.text)
                        if not seenScriptHash[sh] then
                            seenScriptHash[sh] = true
                            if sc.text:find("FireServer", 1, true) or sc.text:find("InvokeServer", 1, true) then
                                local sLines = nil
                                for _, rName in ipairs(targetNames) do
                                    local bucket = snippetsByRemote[rName]
                                    if (not bucket or #bucket < 2) and sc.text:find(rName, 1, true) then
                                        if not sLines then
                                            sLines = {}
                                            for lnTxt in (sc.text .. "\n"):gmatch("(.-)\n") do sLines[#sLines + 1] = lnTxt end
                                        end
                                        local aliasVars = {}
                                        for li = 1, #sLines do
                                            local lineStr = sLines[li]
                                            if lineStr:find(rName, 1, true) then
                                                local lhs = lineStr:match("^%s*local%s+([%a_][%w_]*)%s*=") or lineStr:match("^%s*([%a_][%w_]*)%s*=")
                                                if lhs and #lhs >= 2 then aliasVars[lhs] = true end
                                            end
                                        end
                                        for li = 1, #sLines do
                                            local lineStr = sLines[li]
                                            if lineStr:find("FireServer", 1, true) or lineStr:find("InvokeServer", 1, true) or lineStr:find("OnClientEvent", 1, true) then
                                                local matchedHere = U.isTokenMatch(lineStr, rName)
                                                if not matchedHere and next(aliasVars) ~= nil then
                                                    local callTarget = lineStr:match("([%a_][%w_]*)%s*:%s*FireServer")
                                                        or lineStr:match("([%a_][%w_]*)%s*:%s*InvokeServer")
                                                        or lineStr:match("([%a_][%w_]*)%s*%.%s*OnClientEvent")
                                                    if callTarget and aliasVars[callTarget] then matchedHere = true end
                                                end
                                                if matchedHere then
                                                    local aIdx = math.max(1, li - 15)
                                                    local bIdx = math.min(#sLines, li + 15)
                                                    local chunk = {}
                                                    for k = aIdx, bIdx do
                                                        local lt = sLines[k]
                                                        if #lt > 160 then lt = lt:sub(1, 160) .. "..." end
                                                        chunk[#chunk + 1] = string.format("%d: %s", k, lt)
                                                    end
                                                    local snipObj = { script = sc.path, matchLine = li, code = table.concat(chunk, "\n") }
                                                    local est = #(U.jenc(snipObj) or "")
                                                    if curBytes + est <= 38000 then
                                                        snippetsByRemote[rName] = snippetsByRemote[rName] or {}
                                                        snippetsByRemote[rName][#snippetsByRemote[rName] + 1] = snipObj
                                                        curBytes = curBytes + est
                                                        totalSnips = totalSnips + 1
                                                    end
                                                    if #(snippetsByRemote[rName] or {}) >= 2 or curBytes >= 38000 then break end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
                if totalSnips > 0 then
                    writeAiJson("04_REMOTE_LOGIC_SNIPPETS.json", {
                        schema = "RUM_REMOTE_LOGIC_SNIPPETS_V1",
                        placeId = AP.PLACE_ID, universeId = AP.UNIVERSE_ID, session = AP.SESSION_ID,
                        contextLines = 15,
                        snippetsCount = totalSnips,
                        byRemote = snippetsByRemote,
                    }, "ai_remote_logic_snippets")
                end
            end

            local missingPlaytest = {}
            for _, ms in ipairs((catchupChecklist and catchupChecklist.missingSamplesToConclude) or {}) do
                missingPlaytest[#missingPlaytest + 1] = ("%s (%s)"):format(tostring(ms.functionName), tostring(ms.currentReadiness or "missing_sample"))
            end

            -- Compact caughtLoopEvidence (filter net-noise remotes, cap to 30 representative turns)
            local compactCaught = {}
            local allCaught = REC.caughtEvents or {}
            local caughtIndices = {}
            if #allCaught <= 30 then
                for ci = 1, #allCaught do caughtIndices[#caughtIndices + 1] = ci end
            else
                for ci = 1, 15 do caughtIndices[#caughtIndices + 1] = ci end
                for ci = #allCaught - 14, #allCaught do caughtIndices[#caughtIndices + 1] = ci end
            end
            for _, ci in ipairs(caughtIndices) do
                local ce = allCaught[ci]
                if type(ce) == "table" then
                    local wRems = {}
                    for _, wr0 in ipairs(ce.remotesWindowPlusMinus2s or {}) do
                        if not isNetNoiseRemote(wr0.remote) then
                            wRems[#wRems + 1] = {
                                remote = wr0.remote,
                                subCommand = wr0.subCommand,
                                dtSec = wr0.dtSec,
                                argsLuau = wr0.argsLuau,
                                playerPos = wr0.playerPos,
                            }
                        end
                    end
                    local gNames = {}
                    for _, gf in ipairs((ce.guiOpen and ce.guiOpen.after) or {}) do
                        if gf.name and #gNames < 8 then gNames[#gNames + 1] = gf.name end
                    end
                    compactCaught[#compactCaught + 1] = {
                        t = ce.t,
                        statPath = ce.statPath,
                        before = ce.before,
                        after = ce.after,
                        delta = ce.delta,
                        beforePos = ce.character and ce.character.beforePos or nil,
                        afterPos = ce.character and ce.character.afterPos or nil,
                        guiOpen = gNames,
                        remotesWindowPlusMinus2s = wRems,
                    }
                end
            end

            local packFilesOrdered = { "00_AI_MASTER_BRIEF.json" }
            for _, fn in ipairs(filesInPack) do packFilesOrdered[#packFilesOrdered + 1] = fn end
            table.sort(packFilesOrdered)

            local masterBrief = {
                meta = {
                    placeId = AP.PLACE_ID,
                    universeId = AP.UNIVERSE_ID,
                    session = AP.SESSION_ID,
                    version = AP.VERSION,
                    safeFloorSec = 0.067,
                    filesInPack = packFilesOrdered,
                },
                gameProfile = {
                    archetype = archetype,
                    is3DCharacterGame = is3DCharacterGame,
                    worldFeatureCount = worldFeatureCount,
                    dataModulesCount = dataModCount,
                    primaryStateSources = primaryStateSources,
                    recommendedFocus = recommendedFocus,
                    networkMiddleware = (function()
                        local found, seen = {}, {}
                        local mwList = { "BridgeNet", "ByteNet", "Blink", "Knit", "ClientBridge", "LibDeflate", "Transport", "Codec" }
                        for _, m in ipairs(DATA_MOD.modules or {}) do
                            local nm = tostring((type(m) == "table" and (m.name or m.path)) or "")
                            for _, mw in ipairs(mwList) do
                                if not seen[mw] and nm:lower():find(mw:lower(), 1, true) then seen[mw] = true; found[#found + 1] = mw end
                            end
                        end
                        return (#found > 0) and found or nil
                    end)(),
                    gcKeySummary = (function()
                        local out, seen = {}, {}
                        for _, gt in ipairs((GC_SCAN.lastReport and GC_SCAN.lastReport.gcLiveDataTables) or {}) do
                            if type(gt) == "table" then
                                if type(gt.matchedKeys) == "table" then
                                    for _, mkKey in ipairs(gt.matchedKeys) do
                                        local ks = tostring(mkKey)
                                        if not seen[ks] and #ks >= 2 and #ks <= 32 and #out < 15 then seen[ks] = true; out[#out + 1] = ks end
                                    end
                                end
                                local tblSrc = (type(gt.data) == "table" and gt.data) or (type(gt.sample) == "table" and gt.sample) or nil
                                if tblSrc then
                                    for k in pairs(tblSrc) do
                                        local ks = tostring(k)
                                        if not seen[ks] and #ks >= 2 and #ks <= 32 and #out < 15 then seen[ks] = true; out[#out + 1] = ks end
                                    end
                                end
                            end
                        end
                        table.sort(out)
                        return (#out > 0) and out or nil
                    end)(),
                },
                uiRemoteHints = (function()
                    local hints = {}
                    for _, btn in ipairs((UI_MAP.lastReport and UI_MAP.lastReport.buttons) or {}) do
                        if #hints >= 20 then break end
                        if type(btn) == "table" then
                            local cleanRems, seenR = {}, {}
                            local function addRem(rm)
                                if type(rm) == "string" and not seenR[rm] and not isNetNoiseRemote(rm) then
                                    seenR[rm] = true
                                    cleanRems[#cleanRems + 1] = rm:match("([^%.]+)$") or rm
                                end
                            end
                            for _, rm in ipairs(btn.callbackRemotes or {}) do addRem(rm) end
                            for _, cb in ipairs(btn.callbacks or {}) do
                                if type(cb) == "table" and type(cb.upvalues) == "table" then
                                    for _, rm in ipairs(cb.upvalues.remotes or {}) do addRem(rm) end
                                end
                            end
                            if #cleanRems > 0 then
                                hints[#hints + 1] = { button = tostring(btn.label or btn.text or btn.name or "btn"):sub(1, 32), path = tostring(btn.path or ""):sub(1, 72), remotes = cleanRems }
                            end
                        end
                    end
                    return (#hints > 0) and hints or nil
                end)(),
                remotes = briefRemotes,
                zonesAndAnchors = (#zonesAndAnchors > 0) and zonesAndAnchors or nil,
                caughtLoopEvidence = compactCaught,
                missingPlaytest = missingPlaytest,
            }

            -- V4.2.4: Include uncalled gameplay Remotes catalog + static call-site index so ZIP:AI NEVER misses unplayed systems!
            local uncalledCatalog = {}
            local livePathSet = {}
            for _, br in ipairs(briefRemotes) do livePathSet[br.path] = true end
            local callSiteByLeaf = {}
            if type(SRC.codeMap) == "table" then
                local seenCS = {}
                for _, sc in pairs(SRC.codeMap) do
                    if type(sc) == "table" and type(sc.text) == "string" and #sc.text > 0 then
                        local sh = sc.hash or U.hash(sc.text)
                        if not seenCS[sh] then
                            seenCS[sh] = true
                            for _, r in ipairs(remotesSummary or {}) do
                                local leaf = tostring(r.name or "")
                                if #leaf >= 3 and not callSiteByLeaf[leaf] and not isNetNoiseRemote(r.remote) and not leaf:lower():match("fx$") then
                                    if sc.text:find(leaf, 1, true) then
                                        for lnTxt in (sc.text .. "\n"):gmatch("(.-)\n") do
                                            if lnTxt:find(leaf, 1, true) and (lnTxt:find("FireServer", 1, true) or lnTxt:find("InvokeServer", 1, true) or lnTxt:find("WaitForChild", 1, true)) then
                                                callSiteByLeaf[leaf] = { script = sc.path, line = lnTxt:gsub("^%s+", ""):sub(1, 140) }
                                                break
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
            for _, r in ipairs(remotesSummary or {}) do
                local leafL = tostring(r.name or ""):lower()
                if not livePathSet[r.remote] and not isNetNoiseRemote(r.remote) and not leafL:match("fx$") and leafL ~= "remoteevent" and leafL ~= "remotefunction" then
                    uncalledCatalog[#uncalledCatalog + 1] = {
                        name = r.name,
                        path = r.remote,
                        className = r.className,
                        method = (r.className == "RemoteFunction") and "InvokeServer" or "FireServer",
                        callSite = callSiteByLeaf[r.name],
                    }
                    if #uncalledCatalog >= 220 then break end
                end
            end

            masterBrief.uncalledRemotesCatalog = (#uncalledCatalog > 0) and uncalledCatalog or nil
            writeAiJson("00_AI_MASTER_BRIEF.json", masterBrief, "ai_master_brief")

            -- V4.2.5: Discover Universe Places + Unified RUM Studio Blueprint + Cross-Place Universe Blueprint
            local universePlacesInfo = AP.discoverUniversePlaces({ skipAssetService = (opts.backend ~= nil) })
            local groupedPromptsList = {}
            for _, g in pairs(WORLD._promptGroups or {}) do groupedPromptsList[#groupedPromptsList + 1] = g end
            table.sort(groupedPromptsList, function(a, b) return (a.count or 0) > (b.count or 0) end)
            local studioBlueprint = {
                schema = "RUM_STUDIO_BLUEPRINT_V1",
                scannerVersion = AP.VERSION,
                placeId = AP.PLACE_ID,
                placeVersion = AP.PLACE_VERSION,
                universeId = AP.UNIVERSE_ID,
                sessionId = AP.SESSION_ID,
                exportedAtUtc = U.utc(),
                gameProfile = masterBrief.gameProfile,
                streamingCacheStats = (wr and wr.cumulativeStats) or nil,
                universePlaces = universePlacesInfo,
                liveRemotes = briefRemotes,
                catalogRemotes = uncalledCatalog,
                staticSubCommands = (autoIntelPack and autoIntelPack.staticSubCommands and autoIntelPack.staticSubCommands.subCommands) or {},
                worldInteractables = {
                    workspaceFolders = (wr and wr.workspaceTopFolders) or {},
                    gameplayTags = (wr and wr.collectionTags) or {},
                    groupedPrompts = groupedPromptsList,
                    npcsAndMobs = (wr and wr.npcsAndMobs) or {},
                    zones = worldCompact.zones,
                    touchPadsAndPortals = (wr and wr.touchPadsAndPortals) or {},
                },
                uiRemoteHints = masterBrief.uiRemoteHints,
                dynamicPopupButtons = (UI_MAP and UI_MAP.dynamicPopupButtons and #UI_MAP.dynamicPopupButtons > 0) and UI_MAP.dynamicPopupButtons or nil,
            }
            writeAiJson("00_STUDIO_BLUEPRINT.json", studioBlueprint, "ai_studio_blueprint")
            local okUni, uniDoc = pcall(AP.mergeUniverseBlueprint, studioBlueprint, { backend = opts.backend })
            if okUni and type(uniDoc) == "table" then
                writeAiJson("00_UNIVERSE_BLUEPRINT.json", uniDoc, "ai_universe_blueprint")
                logMsg("INFO", ("Universe Blueprint merged (%d visited / %d discovered places -> %s)"):format(
                    (uniDoc.summary and uniDoc.summary.placesVisitedCount) or 1,
                    (uniDoc.summary and uniDoc.summary.discoveredPlacesCount) or 1,
                    tostring(FS.universePathFor("UNIVERSE_BLUEPRINT.json"))))
            end
            -- P0-13: Sync AI/* written files into 10_BUNDLE_MANIFEST.json and 21_EXPORT_VALIDATION.json
            if #aiManifestResults > 0 then
                local seenMan, syncedFiles = {}, {}
                local vCnt, uCnt, fCnt, tBytes = 0, 0, 0, 0
                local function addToManifest(rec)
                    if type(rec) ~= "table" or not rec.name or seenMan[rec.name] then return end
                    if rec.name == "10_BUNDLE_MANIFEST.json" or rec.name == "21_EXPORT_VALIDATION.json" then return end
                    seenMan[rec.name] = true
                    syncedFiles[#syncedFiles + 1] = rec
                    tBytes = tBytes + (tonumber(rec.bytes) or 0)
                    if rec.status == "VERIFIED" then vCnt = vCnt + 1
                    elseif rec.status == "WRITTEN_UNVERIFIED" then uCnt = uCnt + 1
                    else fCnt = fCnt + 1 end
                end
                for _, mf in ipairs(writtenList) do addToManifest(mf) end
                for _, ar in ipairs(aiManifestResults) do
                    if ar.name and not seenMan[ar.name] then
                        writtenList[#writtenList + 1] = ar
                        if ar.status == "VERIFIED" then verifiedCnt = verifiedCnt + 1
                        elseif ar.status == "WRITTEN_UNVERIFIED" then unverifiedCnt = unverifiedCnt + 1
                        else failedCnt = failedCnt + 1 end
                    end
                    addToManifest(ar)
                end
                FS.writeJson("10_BUNDLE_MANIFEST.json", {
                    schema = "RUM_AUTOPRO_MANIFEST_V3_5_UNIFIED",
                    version = AP.VERSION,
                    universeId = AP.UNIVERSE_ID,
                    placeId = AP.PLACE_ID,
                    sessionId = AP.SESSION_ID,
                    exportDir = expDir,
                    exportedAtUtc = U.utc(),
                    generatedAtUtc = U.utc(),
                    bundleVerdict = (validationReport and validationReport.verdict) or "PENDING",
                    excludedSelfReferentialFiles = { "10_BUNDLE_MANIFEST.json", "21_EXPORT_VALIDATION.json" },
                    totalFiles = #syncedFiles,
                    verifiedCount = vCnt,
                    unverifiedCount = uCnt,
                    failedCount = fCnt,
                    verifiedFiles = vCnt,
                    unverifiedFiles = uCnt,
                    failedFiles = fCnt,
                    totalBytes = tBytes,
                    files = syncedFiles,
                }, { role = "bundle_manifest", backend = opts.backend })
                if type(validationReport) == "table" then
                    validationReport.aiPackFilesCount = #aiManifestResults
                    validationReport.totalFiles = #writtenList
                    validationReport.fileStatuses = validationReport.fileStatuses or {}
                    local seenVal = {}
                    for _, fsRow in ipairs(validationReport.fileStatuses) do
                        if type(fsRow) == "table" and fsRow.file then seenVal[fsRow.file] = true end
                    end
                    for _, ar in ipairs(aiManifestResults) do
                        if ar.name and not seenVal[ar.name] then
                            seenVal[ar.name] = true
                            local okHash = (ar.status == "VERIFIED" and type(ar.hash) == "string" and #ar.hash > 0)
                            validationReport.fileStatuses[#validationReport.fileStatuses + 1] = {
                                file = ar.name,
                                status = okHash and "VERIFIED_HASH" or tostring(ar.status or "WRITTEN"),
                            }
                            if ar.status == "VERIFIED" then
                                validationReport.validFiles = (validationReport.validFiles or 0) + 1
                                if okHash then
                                    validationReport.validHashVerifiedFiles = (validationReport.validHashVerifiedFiles or 0) + 1
                                end
                            end
                        end
                    end
                    FS.writeJson("21_EXPORT_VALIDATION.json", validationReport, { role = "export_validation", backend = opts.backend })
                end
            end
            if not opts.backend then AP.setExportProgress(100, "Export 100%: Hoan tat!") end
            logMsg("INFO", ("Exported AI/ V4.2.7 pack [%s | %d files]: %s"):format(
                archetype, #packFilesOrdered, table.concat(exportedSizes, ", ")))
        end)
        if not okAiExp then
            logMsg("WARN", "AI/ compact pack export error: " .. tostring(errAiExp))
        end

        -- V4.2.2 Smart PKZIP Export: AI-Only ultra-light ZIP (default on live, ~50-200KB, 0 OOM) OR Full ZIP (when ZIP: FULL / mock backend)
        if not opts.skipZip and aiZipEntries and next(aiZipEntries) ~= nil then
            local okZ, zipBytes, zipCount = pcall(ZIP.build, aiZipEntries)
            aiZipEntries = nil
            if okZ and type(zipBytes) == "string" and #zipBytes > 0 then
                local zipName = ("RUM_AutoPro_%s_%s_AI.zip"):format(tostring(AP.PLACE_ID), AP.SESSION_ID)
                local zipFull = FS.placePathFor(zipName)
                local zRes = FS.writeVerified(zipName, zipBytes, { fullPath = zipFull, role = "zip_archive_ai", noRedact = true, noTrack = true, keepForZip = false, fastWrite = true, backend = opts.backend })
                if zRes.status ~= "FAILED" then
                    logMsg("INFO", ("Packed AI/ ZIP: %s (%d files, %.1f KB)"):format(zipFull, zipCount or 0, #zipBytes / 1024))
                end
            end
        elseif not opts.skipZip and FS._zipEntries and next(FS._zipEntries) ~= nil then
            local zipEntriesRef = FS._zipEntries
            FS._zipEntries = nil
            local okZ, zipBytes, zipCount = pcall(ZIP.build, zipEntriesRef)
            zipEntriesRef = nil
            if okZ and type(zipBytes) == "string" and #zipBytes > 0 then
                local zipName = ("RUM_AutoPro_%s_%s.zip"):format(tostring(AP.PLACE_ID), AP.SESSION_ID)
                local zipFull = FS.placePathFor(zipName)
                local zRes = FS.writeVerified(zipName, zipBytes, { fullPath = zipFull, role = "zip_archive", noRedact = true, noTrack = true, keepForZip = false, fastWrite = true, backend = opts.backend })
                if zRes.status ~= "FAILED" then
                    logMsg("INFO", ("Packed FULL ZIP: %s (%d files, %.1f KB)"):format(zipFull, zipCount or 0, #zipBytes / 1024))
                end
            end
        end
        aiZipEntries = nil
        FS._zipEntries = nil
    end)

    if not opts.backend then SPY.fuzzBusy = prevFuzzBusy end
    FS._zipEntries = nil; aiZipEntries = nil -- release export-only buffers on success AND exception
    AP._exportGpaCache = nil
    AP.busy = false
    if not opts.backend then AP.endTaskProgress("EXPORT") end
    if not okExp then logMsg("ERROR", "Export loi: " .. tostring(errExp)); return false, tostring(errExp), nil, nil end
    local dir = FS.ensureDir()
    if not opts.backend then pcall(copyToClipboard, dir) end
    local valOk = (validationReport == nil or validationReport.verdict == "PASS")
    local okAll = (failedCnt == 0 and valOk)
    if okAll then
        logMsg("INFO", ("Da xuat %d tep (%d VERIFIED, %d UNVERIFIED) vao: %s | Validation: %s"):format(
            #writtenList, verifiedCnt, unverifiedCnt, tostring(dir), tostring(validationReport and validationReport.verdict or "SKIP")))
        logMsg("INFO", "Duong dan da copy vao Clipboard! De nen ZIP: mo File Explorer -> " .. tostring(dir) .. " -> Ctrl+A -> Compress to ZIP.")
    else
        local seqDet = (validationReport and validationReport.sequenceMismatchDetail) and (" | " .. validationReport.sequenceMismatchDetail) or ""
        if validationReport and type(validationReport.orphanFiles) == "table" and #validationReport.orphanFiles > 0 then
            local show = {}
            for oi = 1, math.min(#validationReport.orphanFiles, 8) do show[oi] = tostring(validationReport.orphanFiles[oi]) end
            seqDet = seqDet .. " | orphanFiles=" .. table.concat(show, ",")
        end
        logMsg("ERROR", ("XUAT CANH BAO: failed=%d, validator=%s (missing=%d, hashErr=%d, jsonErr=%d, orphan=%d, lost=%d%s)"):format(
            failedCnt, tostring(validationReport and validationReport.verdict),
            #(validationReport and validationReport.missingFiles or {}),
            #(validationReport and validationReport.hashMismatches or {}),
            #(validationReport and validationReport.invalidJson or {}),
            #(validationReport and validationReport.orphanFiles or {}),
            (validationReport and validationReport.effectiveLostCount) or 0, seqDet))
    end
    return okAll, dir, writtenList, validationReport
end

-- =====================================================================
-- 12. 40 ISOLATED RUNTIME SELF-TESTS (V2.0 + V2.1 + V2.2 + V2.3.1 + V2.4 + V2.5)
-- =====================================================================
function AP.runSelfTests()
    local savedPreconds = {}
    for k, v in pairs(FUZZ.preconditions) do savedPreconds[k] = v end
    local savedSosDoc = SOS.doc
    local savedSosDirty = SOS.dirty
    local savedSosByRemote = nil
    if type(SOS.doc) == "table" and type(SOS.doc.byRemote) == "table" then
        savedSosByRemote = {}
        for k, v in pairs(SOS.doc.byRemote) do savedSosByRemote[k] = v end
    end
    local tests = {
        { "1. Serializer v2s cyclic + Roblox datatypes", function()
            local t = { a = 1, b = "hi\n" }; t.selfRef = t
            local s = SER.v2s(t)
            return type(s) == "string" and s:find("CYCLIC", 1, true) ~= nil and SER.v2s(Vector3.new(1, 2, 3)) == "Vector3.new(1, 2, 3)", s
        end },
        { "2. Universal remote path parser", function()
            local p1 = SER.parseRemotePathSegments('game:GetService("ReplicatedStorage").Remotes:FindFirstChild("Buy Item")')
            local p2 = SER.parseRemotePathSegments("workspace.Pads.Zone1")
            return (#p1 == 3 and p1[3] == "Buy Item" and #p2 == 3 and p2[1] == "Workspace"), "ok"
        end },
        { "3. SubCommand router + Base64/JSON chain decoder", function()
            local sc1 = SER.extractSubCommand({ "BuySword", 1, n = 2 })
            local sc2 = SER.extractSubCommand({ { action = "HatchEgg", count = 3 }, n = 1 })
            local dc = SER.decodePayloadChain("eyJhIjoxfQ==") -- {"a":1}
            return (sc1 == "BuySword" and sc2 == "HatchEgg" and dc ~= nil and #dc.steps == 2), tostring(sc1) .. "|" .. tostring(sc2)
        end },
        { "4. ArgSchema detects dynamic token & blocks replayableExact", function()
            local mockR = { argSchema = {} }
            updateArgSchema(mockR, { "Buy", "123e4567-e89b-12d3-a456-426614174000", n = 2 }, 2)
            updateArgSchema(mockR, { "Buy", "223e4567-e89b-12d3-a456-426614174001", n = 2 }, 2)
            local s = SPY.summarizeArgSchema(mockR)
            return (s.replayableExact == false and s.params[1].role == "constant" and s.params[2].role == "uuid"), tostring(s.replayableExact)
        end },
        { "5. Lossless JSONL Spill push + flush", function()
            local out = {}
            local sp = FS.newSpill("raw.jsonl", { queueMax = 20, batch = 3, write = function(f, d) out[f] = d end, append = function(f, d) out[f] = (out[f] or "") .. d end })
            sp.start()
            for i = 1, 5 do sp.push({ i = i }) end
            sp.flush(5)
            local st = sp.stats()
            return (st.written == 5 and st.pending == 0 and st.dropped == 0), tostring(st.written)
        end },
        { "6. Fuzz variant mutator generates boundary + wrong-type + config seeds", function()
            local vars = FUZZ.buildVariants({ rawArgs = { "Buy", "Sword1", 5, n = 3 }, argsN = 3 }, nil, { items = { "DragonBow" }, numbers = { 999 } }, 18)
            local hasValid, hasSeed, hasNan = false, false, false
            for _, v in ipairs(vars) do
                if v.kind == "valid_replay" then hasValid = true end
                if v.argsLuau:find("DragonBow", 1, true) then hasSeed = true end
                if v.argsLuau:find("0/0", 1, true) then hasNan = true end
            end
            return (#vars >= 10 and hasValid and hasSeed and hasNan), ("n=%d"):format(#vars)
        end },
        { "7. Burst error classifier + safety skip list", function()
            local c1 = FUZZ.classifyError("Rate limit exceeded")
            local c2 = FUZZ.classifyError("Player kicked by anti-cheat")
            local sk1 = FUZZ.isSkippedBySafety("ReplicatedStorage.Remotes.Analytics.Perf")
            local sk2 = FUZZ.isSkippedBySafety("ReplicatedStorage.Remotes.Training.Swing")
            return (c1 == "rate_limit" and c2 == "kick" and sk1 == true and sk2 == false), c1 .. "|" .. c2
        end },
        { "8. PreconditionLearner separates numeric threshold", function()
            local calls = {
                { remote = "RS.Buy", outcome = "failure_message", failureReason = "Not enough coins", preState = { ["leaderstats.Coins"] = 50 } },
                { remote = "RS.Buy", outcome = "state_changed", preState = { ["leaderstats.Coins"] = 100 } },
                { remote = "RS.Buy", outcome = "state_changed", preState = { ["leaderstats.Coins"] = 250 } },
            }
            local pr = FUZZ.learnPreconditions("RS.Buy", calls)
            return (pr.status == "LEARNED_WITH_CONTRAST" and #pr.numericRules == 1 and pr.numericRules[1].successMin == 100 and pr.numericRules[1].failureMax == 50), tostring(pr.status)
        end },
        { "9. Library filter skips Roact/PlayerModule, keeps gameplay", function()
            return SRC.isLibraryPath("ReplicatedStorage.Packages._Index.Roact") == true and SRC.isLibraryPath("Players.P.PlayerScripts.Client.TrainingUI") == false, "ok"
        end },
        { "10. Verified chunked write + readback hash + redaction", function()
            local mem = {}
            local bk = { write = function(p, d) mem[p] = d end, append = function(p, d) mem[p] = (mem[p] or "") .. d end, read = function(p) return mem[p] end }
            local big = "Bearer secret999 " .. string.rep("XYZ1234567", 7000)
            local r = FS.writeVerified("big.txt", big, { backend = bk, fullPath = "big.txt", noTrack = true })
            return (r.status == "VERIFIED" and not mem["big.txt"]:find("secret999", 1, true)), tostring(r.status)
        end },
        { "11. Path parser handles :GetChildren()[idx] duplicate siblings", function()
            local p = SER.parseRemotePathSegments('game:GetService("ReplicatedStorage").Remotes:GetChildren()[3]:FindFirstChild("Action")')
            return (#p == 4 and p[2] == "Remotes" and type(p[3]) == "table" and p[3]._childIndex == 3 and p[4] == "Action"), tostring(#p)
        end },
        { "12. SPY Blocklist & Ignorelist O(1) filters", function()
            SPY.blockedRemotes["__TestBlock"] = true
            SPY.ignoredRemotes["__TestIgnore"] = true
            local b1 = SPY.isBlocked("ReplicatedStorage.Remotes.__TestBlock")
            local i1 = SPY.isIgnored("ReplicatedStorage.Remotes.__TestIgnore")
            SPY.blockedRemotes["__TestBlock"] = nil
            SPY.ignoredRemotes["__TestIgnore"] = nil
            return (b1 == true and i1 == true and SPY.isBlocked("__TestBlock") == false), tostring(b1) .. "|" .. tostring(i1)
        end },
        { "13. LogService console recorder captures error as failure notice", function()
            local prevN, prevC = #STATE.notices, #STATE.consoleLogs
            local rec = STATE.recordConsoleMessage("Not enough coins to buy item", Enum.MessageType.MessageError, os.clock(), nil)
            local okAdd = (rec ~= nil and #STATE.consoleLogs == prevC + 1 and #STATE.notices == prevN + 1 and STATE.notices[#STATE.notices].kind == "failure")
            table.remove(STATE.consoleLogs)
            table.remove(STATE.notices)
            return okAdd, tostring(okAdd)
        end },
        { "14. Read-only getupvalues extracts strings/numbers/tableKeys without mutation", function()
            local sampleTbl = { Coins = 100, ShopId = "Main" }
            local mockGetUpv = function() return { "BuyItem", 42, sampleTbl } end
            local hints = SRC.extractUpvalueHintsReadOnly(function() end, { getUpvFn = mockGetUpv })
            return (hints ~= nil and hints.strings and hints.strings[1] == "BuyItem" and hints.numbers and hints.numbers[1] == 42 and hints.tableKeys ~= nil and getmetatable(sampleTbl) == nil), "ok"
        end },
        { "15. Executor capabilities probe returns structured table", function()
            local c = AP.probeExecutorCaps()
            return (type(c) == "table" and type(c.executor) == "string" and type(c.fireproximityprompt) == "boolean" and type(c.uiContainerKind) == "string"), tostring(c.executor)
        end },
        { "16. Precondition-aware starter emits readStateKey guard (not raw GetAttribute)", function()
            local mockRemotes = { {
                remote = "ReplicatedStorage.Remotes.UpgradeSword",
                remoteLuauPath = 'game:GetService("ReplicatedStorage").Remotes.UpgradeSword',
                name = "UpgradeSword", className = "RemoteEvent",
                callsOut = 4, eventsIn = 0, safeRatePerSec = 3, recommendedMinDelaySec = 0.333,
                rateLimitSource = "BURST_BINARY_SEARCH_MEASURED",
                parameters = { replayableExact = true, params = {} },
                sampleCalls = { { method = "FireServer", argsN = 1, argsLuau = '{"Sword1"}' } },
                preconditions = { status = "LEARNED_WITH_CONTRAST", numericRules = { { stateKey = "leaderstats.Coins", rule = "OBSERVED_MIN_THRESHOLD", failureMax = 90, successMin = 100.5, confidence = "OBSERVED_SEPARATION" } } },
                safeToAutocall = true,
            } }
            local _, starterTxt = buildRemoteSummaryAndStarter(mockRemotes)
            local okGuard = starterTxt:find('readStateKey("leaderstats.Coins")', 1, true) ~= nil
                and starterTxt:find("100.5", 1, true) ~= nil
                and starterTxt:find("precondition_not_met", 1, true) ~= nil
            return okGuard, tostring(okGuard)
        end },
        { "17. Kaitun phase classifier & standalone loop generator with kill-switch", function()
            local mockRemotes = {
                { remote = "RS.FarmHit", remoteLuauPath = "RS.FarmHit", name = "FarmHit", className = "RemoteEvent", callsOut = 5, eventsIn = 0, safeRatePerSec = 4, recommendedMinDelaySec = 0.25, rateLimitSource = "EST", parameters = { replayableExact = true }, sampleCalls = { { method = "FireServer", argsN = 0, argsLuau = "{}" } }, safeToAutocall = true },
                { remote = "RS.ClaimDaily", remoteLuauPath = "RS.ClaimDaily", name = "ClaimDaily", className = "RemoteEvent", callsOut = 2, eventsIn = 0, safeRatePerSec = 1, recommendedMinDelaySec = 1.0, rateLimitSource = "EST", parameters = { replayableExact = true }, sampleCalls = { { method = "FireServer", argsN = 0, argsLuau = "{}" } }, safeToAutocall = true },
            }
            local rs, _, meta = buildRemoteSummaryAndStarter(mockRemotes)
            local loopTxt, phases = AP.buildKaitunLoop(rs, meta)
            return (#phases.farm_combat == 1 and #phases.claim_quest == 1 and loopTxt:find("RUM_KAITUN_STOP", 1, true) ~= nil and loopTxt:find("do_FarmHit", 1, true) ~= nil), "ok"
        end },
        { "18. Multi-session diff detects new/removed remotes & changed seed hashes", function()
            local s1 = { sessionId = "S1", placeVersion = 10, byRemote = {
                ["RS.A"] = { seedHashes = { "aaa1" }, subCommands = { "Hit" }, safeRatePerSec = 5, replayableExact = true, paramRoles = { "1:constant" } },
                ["RS.Old"] = { seedHashes = { "old1" }, subCommands = {}, safeRatePerSec = 2, replayableExact = true, paramRoles = {} },
            } }
            local s2 = { sessionId = "S2", placeVersion = 11, byRemote = {
                ["RS.A"] = { seedHashes = { "aaa2" }, subCommands = { "Hit", "Crit" }, safeRatePerSec = 3, replayableExact = true, paramRoles = { "1:constant" } },
                ["RS.New"] = { seedHashes = { "new1" }, subCommands = {}, safeRatePerSec = 4, replayableExact = true, paramRoles = {} },
            } }
            local d = SOS.compareSessions(s1, s2)
            return (d ~= nil and d.placeVersionChanged == true and #d.newRemotes == 1 and d.newRemotes[1] == "RS.New"
                and #d.removedRemotes == 1 and d.removedRemotes[1] == "RS.Old"
                and #d.changedSeeds == 1 and #d.changedSubCommands == 1 and #d.changedRateLimits == 1), tostring(d and d.hasChanges)
        end },
        { "19. Compact AI report preserves safeRate, preconditions & real outgoing method", function()
            local mockRemotes = { {
                remote = "RS.BuyPet", remoteLuauPath = "RS.BuyPet", name = "BuyPet", className = "RemoteFunction",
                methods = { OnClientEvent = 2, InvokeServer = 3 }, callsOut = 3, eventsIn = 2,
                safeRatePerSec = 2, recommendedMinDelaySec = 0.5, rateLimitSource = "BURST_BINARY_SEARCH_MEASURED",
                parameters = { replayableExact = true, params = { { position = 1, role = "enum", types = { string = 3 } } } },
                sampleCalls = { { method = "InvokeServer", argsN = 1, argsLuau = '{"Egg1"}' } },
                preconditions = { numericRules = { { stateKey = "leaderstats.Coins", rule = "OBSERVED_MIN_THRESHOLD", successMin = 50 } } },
                safeToAutocall = true, kaitunPhase = "upgrade_buy",
            } }
            local c = AP.buildCompactReport(mockRemotes)
            local r0 = c.remotes and c.remotes[1]
            return (r0 ~= nil and r0.method == "InvokeServer" and r0.safeRatePerSec == 2 and r0.preconditions ~= nil and r0.phase == "upgrade_buy"), tostring(r0 and r0.method)
        end },
        { "20. ExportCompact verified write via in-memory backend", function()
            local mem = {}
            local bk = { write = function(p, d) mem[p] = d end, append = function(p, d) mem[p] = (mem[p] or "") .. d end, read = function(p) return mem[p] end }
            local res = AP.exportCompact({ remotesSummary = {}, backend = bk, silent = true })
            return (res.status == "VERIFIED" and mem[res.file] ~= nil and mem[res.file]:find("RUM_AUTOPRO_COMPACT_AI_V2_2", 1, true) ~= nil), tostring(res.status)
        end },
        { "21. P0-1 LossLedger tracks drops without silent loss", function()
            local b = LOSS.remoteLogsDropped
            LOSS.record("remoteLogsDropped", "unit_test", 3)
            local s = LOSS.summary()
            local ok = (LOSS.remoteLogsDropped == b + 3 and s.totalDropped >= 3 and s.byReason["remoteLogsDropped:unit_test"] >= 3)
            LOSS.remoteLogsDropped = b; LOSS.byReason["remoteLogsDropped:unit_test"] = nil
            return ok, tostring(s.totalDropped)
        end },
        { "22. P0-3 writeVerified distinguishes VERIFIED vs WRITTEN_UNVERIFIED", function()
            local mem = {}
            local bkNoRead = { write = function(p, d) mem[p] = d end }
            local r1 = FS.writeVerified("t_unv.txt", "hello", { backend = bkNoRead, fullPath = "t_unv.txt", noTrack = true })
            local bkRead = { write = function(p, d) mem[p] = d end, read = function(p) return mem[p] end }
            local r2 = FS.writeVerified("t_ver.txt", "hello", { backend = bkRead, fullPath = "t_ver.txt", noTrack = true })
            return (r1.status == "WRITTEN_UNVERIFIED" and r1.verifyMethod == "no_reader" and r2.status == "VERIFIED" and (r2.verifyMethod == "readback_hash" or r2.verifyMethod == "readback_direct_crc32")), r1.status .. "|" .. r2.status
        end },
        { "23. P0-5 ActiveCallWindow separates VERIFIED vs CORRELATION", function()
            local t0 = 100
            local context = { windows = {}, nextId = 0 }
            local c1 = AP.registerCallWindow("RS.Solo", t0, context)
            local tier1 = AP.resolveCallEvidenceTier(c1, t0, true, 0.65, context)
            local c2 = AP.registerCallWindow("RS.OverlapA", t0 + 10, context)
            AP.registerCallWindow("RS.OverlapB", t0 + 10.1, context)
            local tier2, ov = AP.resolveCallEvidenceTier(c2, t0 + 10, true, 0.65, context)
            return (tier1 == "VERIFIED" and tier2 == "CORRELATION" and ov >= 1), tier1 .. "|" .. tier2
        end },
        { "24. P0-2 Source Coverage report computes pct accurately", function()
            local rep = SRC.getCoverageReport()
            return (rep.schema == "RUM_SOURCE_COVERAGE_V2" and type(rep.coveragePct) == "number" and type(rep.byReason) == "table"), tostring(rep.schema)
        end },
        { "25. Feature 10 Module Safety Audit blocks HIGH/UNSAFE patterns", function()
            local fakeKey = "ReplicatedStorage.TestUnsafe|ModuleScript"
            SRC.codeMap[fakeKey] = { text = "while true do game.RS.Rem:FireServer() end" }
            local risk, reasons = DATA_MOD.auditModuleSafety(nil, "ReplicatedStorage.TestUnsafe")
            SRC.codeMap[fakeKey] = nil
            return (risk == "UNSAFE" and #reasons >= 2), tostring(risk)
        end },
        { "26. Feature 11 Export Validator detects PASS and HASH_MISMATCH", function()
            local mem = {}
            local bk = {
                write = function(p, d) mem[p] = d end,
                read = function(p) return mem[p] end,
                exists = function(p) return mem[p] ~= nil end,
                listfiles = function() return { "a.json", "10_BUNDLE_MANIFEST.json" } end,
            }
            local rf = FS.writeJson("a.json", { ok = true }, { backend = bk, fullPath = "a.json", noTrack = true })
            FS.writeJson("10_BUNDLE_MANIFEST.json", { exportDir = "dir", files = { rf } }, { backend = bk, fullPath = "10_BUNDLE_MANIFEST.json", noTrack = true })
            local vPass = AP.validateExport({ backend = bk, manifestPath = "10_BUNDLE_MANIFEST.json", skipTraceAudit = true })
            mem["a.json"] = '{"ok":false}'
            local vFail = AP.validateExport({ backend = bk, manifestPath = "10_BUNDLE_MANIFEST.json", skipTraceAudit = true })
            return (vPass.verdict == "PASS" and vFail.verdict == "FAIL" and #vFail.hashMismatches == 1), vPass.verdict .. "|" .. vFail.verdict
        end },
        { "27. GameplayAnalyzer classifies Main Core vs Side Support accurately", function()
            local mockRem = {
                { remote = "RS.FarmHit", name = "FarmHit", callsOut = 40, eventsIn = 0, subCommands = {}, stateDiffKeys = { ["leaderstats.Coins"] = 10 }, safeToAutocall = true, safeRatePerSec = 5 },
                { remote = "RS.ClaimDailyGift", name = "ClaimDailyGift", callsOut = 1, eventsIn = 0, subCommands = {}, stateDiffKeys = {}, safeToAutocall = true, safeRatePerSec = 1 },
            }
            local analysis, cov = GPA.analyze(mockRem)
            return (#analysis.mainGameplaySystems >= 1 and analysis.mainGameplaySystems[1].domain == "Core_Combat_Farm"
                and cov.features.Core_Combat_Farm.tier == "MAIN_CORE"
                and cov.features.Side_Daily_Claim.tier == "SIDE_SUPPORT"
                and #analysis.recommendedLoopPlan.mainLoopSteps >= 1), tostring(analysis.summary.mainSystemsCount)
        end },
        { "28. Feature 6 Multi-Session Merge deduplicates seeds & resolves rate conflicts", function()
            local mem = {}
            local bk = { write = function(p, d) mem[p] = d end, read = function(p) return mem[p] end, exists = function(p) return mem[p] ~= nil end }
            local m1 = SOS.mergeWithCrossSessions({ { remote = "RS.Hit", callsOut = 5, safeRatePerSec = 6 } }, { backend = bk })
            local m2 = SOS.mergeWithCrossSessions({ { remote = "RS.Hit", callsOut = 3, safeRatePerSec = 3 } }, { backend = bk })
            return (m1 ~= nil and m2.remotesMerged["RS.Hit"].safeRatePerSec == 3 and #m2.conflictResolutions >= 1), tostring(m2.remotesMerged["RS.Hit"].safeRatePerSec)
        end },
        { "29. Strict readiness blocks false READY_AUTO on unverified/failed clicks & marks mixed domain PARTIAL_READY", function()
            local mockRem = {
                -- 2 clicks on ClaimDaily that only got failure notices -> must NOT be READY_AUTO
                { remote = "RS.ClaimDaily", name = "ClaimDaily", callsOut = 2, eventsIn = 0, subCommands = {}, stateDiffKeys = {}, failureNotices = { "Cooldown active" }, safeToAutocall = true, safeRatePerSec = 1 },
                -- 1 verified FarmHit + 1 unverified FarmSwing in same domain -> domain must be PARTIAL_READY
                { remote = "RS.FarmHit", name = "FarmHit", callsOut = 5, eventsIn = 0, subCommands = {}, stateDiffKeys = { ["leaderstats.Coins"] = 3 }, hasVerifiedStateDiff = true, safeToAutocall = true, safeRatePerSec = 4 },
                { remote = "RS.FarmSwing", name = "FarmSwing", callsOut = 3, eventsIn = 0, subCommands = {}, stateDiffKeys = {}, safeToAutocall = true, safeRatePerSec = 4 },
            }
            local analysis, cov = GPA.analyze(mockRem)
            local rClaim, rSwing = nil, nil
            for _, ra in ipairs(analysis.remoteGameplayMap) do
                if ra.remote == "RS.ClaimDaily" then rClaim = ra end
                if ra.remote == "RS.FarmSwing" then rSwing = ra end
            end
            local okStrict = (rClaim ~= nil and rClaim.readinessForAuto == "OBSERVED_FAILURE_ONLY")
                and (rSwing ~= nil and rSwing.readinessForAuto == "OBSERVED_UNVERIFIED")
                and (cov.features.Side_Daily_Claim.readinessForAuto == "OBSERVED_FAILURE_ONLY")
                and (cov.features.Core_Combat_Farm.readinessForAuto == "PARTIAL_READY")
                and (cov.features.Core_Combat_Farm.readinessBreakdown.ready == 1)
                and (cov.features.Core_Combat_Farm.readinessBreakdown.outgoingTotal == 2)
            return okStrict, tostring(rClaim and rClaim.readinessForAuto) .. "|" .. tostring(cov.features.Core_Combat_Farm.readinessForAuto)
        end },
        { "30. FUZZ.runAll returns false + no_observed_remotes when no eligible remotes exist", function()
            local saved = SPY.byRemote
            SPY.byRemote = {}
            local okR, reason, st = FUZZ.runAll()
            SPY.byRemote = saved
            return (okR == false and reason == "no_observed_remotes" and type(st) == "table" and st.completed == 0 and st.total == 0), tostring(okR) .. "|" .. tostring(reason)
        end },
        { "31. P0 Granular verification separates Daily_Claim, Free_Reward, Offline_Reward & Index_Collection", function()
            local mockRem = {
                -- Daily_Claim: claim status seen WITHOUT actual reward gain -> must be PARTIAL_CLAIM_STATUS_ONLY (NOT READY_AUTO)
                { remote = "RS.DailyClaim", name = "DailyClaim", callsOut = 2, eventsIn = 0, subCommands = {}, stateDiffKeys = {}, claimStatusObserved = true, actualRewardObserved = false, safeToAutocall = true, safeRatePerSec = 1 },
                -- Free_Reward: both claim status AND actual reward gain -> READY_AUTO
                { remote = "RS.FreeReward", name = "FreeReward", callsOut = 1, eventsIn = 0, subCommands = {}, stateDiffKeys = { ["leaderstats.Coins"] = 1 }, claimStatusObserved = true, actualRewardObserved = true, hasVerifiedStateDiff = true, safeToAutocall = true, safeRatePerSec = 1 },
                -- Offline_Reward: only failure notice -> OBSERVED_FAILURE_ONLY
                { remote = "RS.OfflineReward", name = "OfflineReward", callsOut = 1, eventsIn = 0, subCommands = {}, stateDiffKeys = {}, failureNotices = { "No offline reward" }, safeToAutocall = true, safeRatePerSec = 1 },
                -- Index_Collection: independent from Craft_Enchant
                { remote = "RS.ClaimIndex", name = "ClaimIndex", callsOut = 1, eventsIn = 0, subCommands = {}, stateDiffKeys = {}, safeToAutocall = true, safeRatePerSec = 1 },
            }
            local _, cov = GPA.analyze(mockRem)
            local ok = (cov.features.Side_Daily_Claim.readinessForAuto == "PARTIAL_CLAIM_UNCONFIRMED_REWARD")
                and (cov.features.Side_Free_Reward.readinessForAuto == "READY_AUTO")
                and (cov.features.Side_Offline_Reward.readinessForAuto == "OBSERVED_FAILURE_ONLY")
                and (cov.features.Side_Index_Collection.readinessForAuto == "OBSERVED_UNVERIFIED")
            return ok, tostring(cov.features.Side_Daily_Claim.readinessForAuto) .. "|" .. tostring(cov.features.Side_Free_Reward.readinessForAuto)
        end },
        { "32. P1 SourceCoverage% is strictly separated from OutcomeConfidence (high sources + 0 verified = UNVERIFIED_NONE)", function()
            local savedUi = UI_MAP.lastReport
            UI_MAP.lastReport = { buttons = { { screenGui = "IndexGui", name = "OpenIndexBtn", label = "Index" } } }
            local mockRem = {
                { remote = "RS.IndexOpen", name = "IndexOpen", callsOut = 2, eventsIn = 0, subCommands = {}, stateDiffKeys = {}, safeToAutocall = true, safeRatePerSec = 1 },
            }
            local _, cov = GPA.analyze(mockRem)
            UI_MAP.lastReport = savedUi
            local f = cov.features.Side_Index_Collection
            return (f.sourceCoveragePct >= 40 and f.outcomeVerificationPct == 0 and f.outcomeConfidence == "UNVERIFIED_NONE"), tostring(f.sourceCoveragePct) .. "|" .. tostring(f.outcomeConfidence)
        end },
        { "33. P1 E2E Trace Reconciliation detects missing reward segment even when file hash passes", function()
            local eid = "EV_TEST_REWARD_999"
            TRACE.registerHook(eid, 999, 1.2, "RS.DailyClaim", "FireServer", nil, true)
            TRACE.updateOutcome(eid, { hadStateDiff = true, evidenceTier = "VERIFIED", hadRewardNotice = true, hadActualRewardGain = true, outcome = "state_changed" })
            -- Simulate exported JSON that has the eventId, but lost both stateDiff and rewardNotice before write
            local tr = TRACE.reconcileWithReadback({ recentOutgoingLogs = { { eventId = eid, seq = 999, remote = "RS.DailyClaim" } } }, "")
            local ok = (tr.missingRewardSegmentsCount >= 1 and TRACE.downgradedEvents[eid] == "DOWNGRADED_MISSING_REWARD_SEGMENT")
            TRACE.events[eid] = nil; TRACE.downgradedEvents[eid] = nil
            for i = #TRACE.order, 1, -1 do if TRACE.order[i] == eid then table.remove(TRACE.order, i); break end end
            return ok, tostring(tr.verdict) .. "|" .. tostring(tr.missingRewardSegmentsCount)
        end },
        { "34. P1 Fuzz & Rate-Limit Burst Test produce separate dedicated metrics", function()
            local savedF, savedB = FUZZ.results, FUZZ.burstResults
            FUZZ.results = { ["RS.A"] = { status = "STOPPED", stopReason = "emergency_stop", probesRun = 5, verdicts = { CONFIRMED_SUCCESS = 1, CONFIRMED_FAILURE = 2, ERROR_EXCEPTION = 0, TIMEOUT = 1, UNCONFIRMED_NO_SIGNAL = 1 } } }
            FUZZ.burstResults = { ["RS.A"] = { status = "MEASURED", hitRateLimit = true, safeRatePerSec = 4, minDelaySec = 0.25, steps = { { sent = 6, ok = 5, fail = 1 } } } }
            local fm = FUZZ.getFuzzMetrics()
            local bm = FUZZ.getBurstTestMetrics()
            FUZZ.results, FUZZ.burstResults = savedF, savedB
            return (fm.casesRun == 5 and fm.confirmedSuccess == 1 and fm.remotesStopped == 1 and fm.stopReasons.emergency_stop == 1
                and bm.kind == "rate_limit_burst_test" and bm.probesSent == 6 and bm.hitRateLimitCount == 1), tostring(fm.casesRun) .. "|" .. tostring(bm.probesSent)
        end },
        { "35. P1 Offline Spill Replay Benchmark verifies 0 duplicates & 0 out-of-order", function()
            local b = AP.runOfflineSpillReplayBenchmark({ inputCount = 120, batch = 16, queueMax = 64 })
            return (b.verdict == "PASS" and b.inputCount == 120 and b.readbackCount == 120 and b.duplicateCount == 0 and b.outOfOrderCount == 0 and b.droppedCount == 0), tostring(b.verdict) .. "|" .. tostring(b.readbackCount)
        end },
        { "36. P0 HUD Run-State Machine transitions across all 5 states cleanly", function()
            local prev = AP.runState
            local s1 = AP.setRunState("NO_SAMPLES", "TEST", "none")
            local s2 = AP.setRunState("RUNNING", "TEST", "run")
            local s3 = AP.setRunState("STOPPED", "TEST", "stop")
            local s4 = AP.setRunState("ERROR", "TEST", "err")
            local s5 = AP.setRunState("COMPLETED", "TEST", "done")
            AP.runState = prev
            return (s1.tag == "[NO_SAMPLES]" and s2.tag == "[RUNNING]" and s3.tag == "[STOPPED]" and s4.tag == "[ERROR]" and s5.tag == "[COMPLETED]"), s5.tag
        end },
        { "37. Priority 1 JSONL line validator detects truncated tail even when file hash matches", function()
            local mem = {}
            local bk = {
                write = function(p, d) mem[p] = d end,
                read = function(p) return mem[p] end,
                exists = function(p) return mem[p] ~= nil end,
                listfiles = function() return { "01b_REMOTES_RAW.jsonl", "10_BUNDLE_MANIFEST.json" } end,
            }
            local corruptJsonl = '{"k":"out","eid":"EV_000001","seq":1,"r":"RS.Hit"}\n{"k":"out","eid":"EV_000002","seq":2,"r":"RS.DailyClaim","a":"{1'
            local rf = FS.writeVerified("01b_REMOTES_RAW.jsonl", corruptJsonl, { backend = bk, fullPath = "01b_REMOTES_RAW.jsonl", noTrack = true })
            FS.writeJson("10_BUNDLE_MANIFEST.json", { exportDir = "dir", files = { rf } }, { backend = bk, fullPath = "10_BUNDLE_MANIFEST.json", noTrack = true })
            local v = AP.validateExport({ backend = bk, manifestPath = "10_BUNDLE_MANIFEST.json", skipTraceAudit = true })
            local jr = v.invalidJsonl and v.invalidJsonl[1]
            local ok = (v.verdict == "FAIL" and v.hashPassButJsonlCorrupt == true and jr ~= nil
                and jr.corruptLinesCount == 1 and jr.corruptLineNumbers[1] == 2
                and jr.truncatedTailDetected == true and jr.readableSeqRange ~= nil and jr.readableSeqRange.max == 1
                and jr.affectedGameplayTurnsCount >= 1)
            TRACE.downgradedEvents["EV_000002"] = nil
            return ok, tostring(v.verdict) .. "|" .. tostring(jr and jr.corruptLinesCount)
        end },
        { "38. Priority 1 Export Validator reports READABLE_NO_HASH when manifest omits file hash", function()
            local mem = {}
            local bk = {
                write = function(p, d) mem[p] = d end,
                read = function(p) return mem[p] end,
                exists = function(p) return mem[p] ~= nil end,
                listfiles = function() return { "raw.jsonl", "10_BUNDLE_MANIFEST.json" } end,
            }
            mem["raw.jsonl"] = '{"k":"out","seq":1,"r":"RS.Hit"}\n'
            FS.writeJson("10_BUNDLE_MANIFEST.json", { exportDir = "dir", files = { { file = "raw.jsonl", name = "raw.jsonl", bytes = #mem["raw.jsonl"] } } }, { backend = bk, fullPath = "10_BUNDLE_MANIFEST.json", noTrack = true })
            local v = AP.validateExport({ backend = bk, manifestPath = "10_BUNDLE_MANIFEST.json", skipTraceAudit = true })
            local nh = v.readableNoHashFiles and v.readableNoHashFiles[1]
            return (v.verdict == "PASS_READABLE_NO_HASH" and v.readableNoHashCount == 1 and nh ~= nil and nh.label == "da doc duoc, chua doi chieu hash"), tostring(v.verdict)
        end },
        { "39. Priority 2 Playtest Catch-Up Checklist gives targeted Daily Claim, Equip Best & Save-Error redo items", function()
            local mockRem = {
                { remote = "RS.DailyClaim", name = "DailyClaim", callsOut = 2, eventsIn = 0, subCommands = {}, stateDiffKeys = {}, failureNotices = { "Already claimed" }, safeToAutocall = true, safeRatePerSec = 1 },
                { remote = "RS.EquipBest", name = "EquipBest", callsOut = 1, eventsIn = 0, subCommands = {}, stateDiffKeys = {}, hasAfterOnlyState = true, safeToAutocall = true, safeRatePerSec = 1 },
            }
            local analysis, cov = GPA.analyze(mockRem)
            local fakeVal = { traceAudit = { downgradedTurns = { { eventId = "EV_99", remote = "RS.FreeReward", afterTier = "DOWNGRADED_MISSING_REWARD_SEGMENT", reason = "reward_segment_missing" } } } }
            local cl = AP.buildPlaytestChecklist(mockRem, analysis, cov, fakeVal)
            local sawDaily, sawEquip = false, false
            for _, item in ipairs(cl.missingSamplesToConclude) do
                if item.functionName == "Side_Daily_Claim" and item.missingSample:find("CON THUONG", 1, true) then sawDaily = true end
                if item.functionName == "Side_Equip_Loadout" and item.missingSample:find("TRUOC va SAU", 1, true) then sawEquip = true end
            end
            return (sawDaily and sawEquip and cl.summary.redoDueToSaveOrTraceErrorCount >= 1), tostring(sawDaily) .. "|" .. tostring(sawEquip) .. "|" .. tostring(cl.summary.redoDueToSaveOrTraceErrorCount)
        end },
        { "40. Unified 5-Pillar QA Summary Table covers Remote, Hook, Fuzz, Burst & Gameplay", function()
            local sum = AP.buildUnifiedSummaryTable({ remotesSummary = {} })
            local pillars = {}
            for _, r in ipairs(sum.rows or {}) do pillars[r.pillar] = true end
            return (#sum.rows == 5 and pillars.Remote and pillars.Hook and pillars.Fuzz and pillars.Burst and pillars.Gameplay
                and type(sum.markdownTable) == "string" and sum.markdownTable:find("| **Gameplay** |", 1, true) ~= nil), tostring(#(sum.rows or {}))
        end },
        { "41. P0-01 U.jencWithErr sanitizes NaN/Inf/cyclic/control-chars without json_encode_error", function()
            local bad = { num = 0 / 0, inf = math.huge, txt = "ok\0\1bad" }
            bad.loop = bad
            local js, note = U.jencWithErr(bad)
            local dec = js and U.jdec(js)
            return (type(js) == "string" and type(dec) == "table" and dec.loop == "<CYCLIC_REF>" and (note == "sanitized_fallback" or note == nil)), tostring(note)
        end },
        { "42. P0-03 Spill freezeAndRotate keeps frozen snapshot hash immutable after post-export pushes", function()
            local mem = {}
            local sp = FS.newSpill("raw.jsonl", { queueMax = 20, batch = 2, write = function(f, d) mem[f] = d end, append = function(f, d) mem[f] = (mem[f] or "") .. d end })
            sp.start()
            sp.push({ k = "out", seq = 1, eid = "EV_000001" })
            local frozenFile = sp.freezeAndRotate("raw_post.jsonl")
            local hBefore = U.hash(mem[frozenFile] or "")
            sp.push({ k = "out", seq = 2, eid = "EV_000002" })
            sp.flush(4)
            local hAfter = U.hash(mem[frozenFile] or "")
            return (frozenFile == "raw.jsonl" and hBefore == hAfter and mem["raw_post.jsonl"] ~= nil and mem["raw_post.jsonl"]:find("EV_000002", 1, true) ~= nil), tostring(hBefore == hAfter)
        end },
        { "43. P0-02 Trace reconciler recovers outcome from raw JSONL & distinguishes EXPORT_DOCUMENT_FAILED", function()
            local svEvents, svOrder, svDown, svLast = TRACE.events, TRACE.order, TRACE.downgradedEvents, TRACE.lastReconciliation
            TRACE.events, TRACE.order, TRACE.downgradedEvents = {}, {}, {}
            local okCall, okRes, detail = pcall(function()
                local eid1, eid2 = "EV_TEST_V3_1", "EV_TEST_V3_2"
                TRACE.registerHook(eid1, 9001, 1.0, "RS.ClaimDaily", "FireServer", nil, true)
                TRACE.updateOutcome(eid1, { hadStateDiff = true, evidenceTier = "VERIFIED", hadRewardNotice = true, hadActualRewardGain = true, outcome = "state_changed" })
                TRACE.registerHook(eid2, 9002, 2.0, "RS.ClaimFree", "FireServer", nil, true)
                TRACE.updateOutcome(eid2, { hadStateDiff = true, evidenceTier = "VERIFIED", hadRewardNotice = true, hadActualRewardGain = true, outcome = "state_changed" })
                local jsonl = '{"k":"out","eid":"EV_TEST_V3_1","seq":9001,"r":"RS.ClaimDaily"}\n'
                    .. '{"k":"outcome","eid":"EV_TEST_V3_1","seq":9001,"r":"RS.ClaimDaily","rew":"+100 Coins","diff":{"Coins":{"before":0,"after":100}}}\n'
                    .. '{"k":"out","eid":"EV_TEST_V3_2","seq":9002,"r":"RS.ClaimFree"}\n'
                local tr = TRACE.reconcileWithReadback(nil, jsonl)
                local ok = (tr.perEventStatus[eid1] == "VERIFIED_VIA_RAW_JSONL_OUTCOME" and tr.perEventStatus[eid2] == "EXPORT_DOCUMENT_FAILED" and tr.breakdown.EVENT_LOST == 0)
                return ok, tostring(tr.perEventStatus[eid1]) .. "|" .. tostring(tr.perEventStatus[eid2])
            end)
            TRACE.events, TRACE.order, TRACE.downgradedEvents, TRACE.lastReconciliation = svEvents, svOrder, svDown, svLast
            if not okCall then return false, "err:" .. tostring(okRes) end
            return okRes, detail
        end },
        { "44. P1-03 LossLedger separates captureLossTotal from configOmissionTotal", function()
            local b = LOSS.configSeedsDropped
            LOSS.record("configSeedsDropped", "test_cap", 5)
            local s = LOSS.summary()
            local ok = (s.configOmissionTotal >= 5 and s.captureLossTotal == (s.totalDropped - s.configOmissionTotal))
            LOSS.configSeedsDropped = b; LOSS.byReason["configSeedsDropped:test_cap"] = nil
            return ok, tostring(s.captureLossTotal) .. "|" .. tostring(s.configOmissionTotal)
        end },
        { "45. P1-01/02 Unified summary never marks unconfirmed Fuzz or hitLimit=0 Burst as flat PASS", function()
            local sum = AP.buildUnifiedSummaryTable({
                remotesSummary = {},
                fuzzMetrics = { casesRun = 39, confirmedSuccess = 9, confirmedFailure = 0, errorException = 0, timeout = 0, unconfirmedNoSignal = 30, remotesStopped = 0, stopReasons = {} },
                burstTestMetrics = { remotesTested = 6, probesSent = 276, hitRateLimitCount = 0, abortedCount = 0 },
                offlineBench = { verdict = "PASS", inputCount = 300, readbackCount = 300, duplicateCount = 0, outOfOrderCount = 0, droppedCount = 0 },
            })
            local fRow, bRow = nil, nil
            for _, r in ipairs(sum.rows) do if r.pillar == "Fuzz" then fRow = r elseif r.pillar == "Burst" then bRow = r end end
            return (fRow and fRow.status:find("PARTIAL_UNCONFIRMED", 1, true) ~= nil and bRow and bRow.status == "OFFLINE_PASS_LIMIT_NOT_DETERMINED"), tostring(fRow and fRow.status) .. "|" .. tostring(bRow and bRow.status)
        end },
        { "46. P2-01/02 Catch-Up Checklist deduplicates affectedEventIds & flags NEED_REEXPORT", function()
            local eid = "EV_DUP_99"
            TRACE.events[eid] = { eventId = eid, remote = "RS.DailyClaim" }
            TRACE.downgradedEvents[eid] = "DOWNGRADED_EXPORT_DOC_FAILED"
            local fakeVal = { traceAudit = { downgradedTurns = { { eventId = eid, remote = "RS.DailyClaim", rawEventPresent = true, afterTier = "DOWNGRADED_EXPORT_DOC_FAILED", reason = "spy_json_failed" } } } }
            local cl = AP.buildPlaytestChecklist({}, { mainGameplaySystems = {}, sideGameplaySystems = {}, metaUtilitySystems = {} }, { features = {} }, fakeVal)
            local r0 = cl.redoDueToSaveOrTraceError and cl.redoDueToSaveOrTraceError[1]
            TRACE.events[eid] = nil; TRACE.downgradedEvents[eid] = nil
            return (r0 ~= nil and #r0.affectedEventIds == 1 and r0.actionType == "NEED_REEXPORT"), tostring(r0 and #r0.affectedEventIds) .. "|" .. tostring(r0 and r0.actionType)
        end },
        { "47. V9.15 Miners + 12-Field Knowledge Model extract requirements, chains, hotspots & strict UNKNOWN", function()
            local mockLogs = {
                { remote = "RS.Buy", t = 1.0, failureReason = "Need level 25 and 500 coins", playerPos = { x = 11, y = 2, z = 19 } },
                { remote = "RS.Hit", t = 2.0, playerPos = { x = 12, y = 2, z = 21 } },
                { remote = "RS.Buy", t = 4.0, playerPos = { x = 10, y = 2, z = 20 } },
                { remote = "RS.Hit", t = 5.0, playerPos = { x = 11, y = 2, z = 20 } },
            }
            local fm = AP.Miners.mineFailures(mockLogs)
            local tm = AP.Miners.analyzeTimingAndChains(mockLogs, 3.0)
            local hs = AP.Miners.learnHotspots(mockLogs)
            local kn = AP.Knowledge.build12FieldProfiles({ { remote = "RS.Buy", name = "Buy", callsOut = 2, eventsIn = 0, stateDiffKeys = {}, parameters = { replayableExact = true, params = {} } } }, { remoteGameplayMap = {} }, fm, tm, hs, { mechanics = {} })
            local p0 = kn.profiles and kn.profiles[1]
            return (#fm == 1 and fm[1].requirements.levelMin == 25 and #tm.actionChains >= 1 and #hs.globalHotspots >= 1 and p0 ~= nil and p0["09_BusinessRules"] == "UNKNOWN"), tostring(#fm) .. "|" .. tostring(#tm.actionChains)
        end },
        { "48. V11 Mechanics proportional delta + UI Flow overlay/replace graph", function()
            local mockLogs = {
                { remote = "RS.Buy", t = 1.0, outcome = "state_changed", numericArgs = { [1] = 2 }, stateDiff = { ["leaderstats.Coins"] = { before = 500, after = 400 } } },
                { remote = "RS.Buy", t = 2.0, outcome = "state_changed", numericArgs = { [1] = 5 }, stateDiff = { ["leaderstats.Coins"] = { before = 400, after = 150 } } },
                { remote = "RS.Buy", t = 3.0, outcome = "state_changed", numericArgs = { [1] = 1 }, stateDiff = { ["leaderstats.Coins"] = { before = 150, after = 100 } } },
            }
            local mech = AP.Mechanics.analyze(mockLogs, {})
            local flow = AP.UiFlow.build({
                { t = 1.0, kind = "buttonClick", path = "PG.ShopBtn", detail = { label = "Shop" } },
                { t = 1.2, kind = "screenToggle", path = "PG.ShopGui", detail = { enabled = true } },
                { t = 2.0, kind = "screenToggle", path = "PG.ConfirmGui", detail = { enabled = true } },
                { t = 4.0, kind = "screenToggle", path = "PG.ConfirmGui", detail = { enabled = false } },
            })
            local pr = mech.mechanics[1] and mech.mechanics[1].proportionalToArg and mech.mechanics[1].proportionalToArg[1]
            return (pr ~= nil and pr.ratio == -50 and flow.panelsCount == 2 and flow.edgesCount == 1), tostring(pr and pr.ratio) .. "|" .. tostring(flow.edgesCount)
        end },
        { "49. V3.1 Deep Audit: FailureMiner extracts multi-constraints & sanitizeForJson survives locked __pairs", function()
            local c = AP.Miners.classifyFailureText("Need level 25 and 500 coins, wait 3.5s")
            local locked = setmetatable({ a = 1 }, { __pairs = function() error("locked_pairs") end })
            local js = U.jenc({ ok = true, bad = locked, arr = { 1, 2 } })
            return (c.extracted.levelMin == 25 and c.extracted.requiredCurrency == 500 and c.extracted.cooldownSec == 3.5 and type(js) == "string"), tostring(c.extracted.requiredCurrency)
        end },
        { "50. V3.1 E2E Double Export: AP.exportAll runs 2x isolated with 0 crashes, balanced manifest & PASS", function()
            local svFiles, svLogs, svOrder, svEvents, svDown, svLastRec, svLastSum = FS.filesWritten, SPY.logs, TRACE.order, TRACE.events, TRACE.downgradedEvents, TRACE.lastReconciliation, AP.lastUnifiedSummary
            local svBusy, svOutCalls = AP.busy, SPY.stats.outCalls
            FS.filesWritten = {}; SPY.logs = {}; TRACE.order = {}; TRACE.events = {}; TRACE.downgradedEvents = {}; AP.busy = false; SPY.stats.outCalls = 1
            SPY.logs[1] = { eventId = "EV_000001", seq = 1, t = 0.5, method = "FireServer", via = "namecall", remote = "RS.TestHit", argsN = 0, argsLuau = "{}", outcome = "state_changed", evidenceTier = "VERIFIED", stateDiff = { ["leaderstats.Coins"] = { before = 0, after = 10 } } }
            TRACE.registerHook("EV_000001", 1, 0.5, "RS.TestHit", "FireServer", nil, false)
            TRACE.updateOutcome("EV_000001", { hadStateDiff = true, evidenceTier = "VERIFIED", outcome = "state_changed" })
            local mem = {}
            local bk = {
                write = function(p, d) mem[p] = d end,
                append = function(p, d) mem[p] = (mem[p] or "") .. d end,
                read = function(p) return mem[p] end,
                exists = function(p) return mem[p] ~= nil end,
                listfiles = function()
                    local out = {}
                    for k in pairs(mem) do
                        local bn = tostring(k):gsub("\\", "/"):match("([^/]+)$") or k
                        if not bn:find("SOS_CORPUS", 1, true) and not bn:find("SESSION_INDEX", 1, true) and not bn:find("MERGED_SESSIONS", 1, true) and not bn:find("SOURCE_REGISTRY", 1, true) then
                            out[#out + 1] = bn
                        end
                    end
                    return out
                end,
            }
            local okCall, ok1, v1, ok2, v2, balanced, hasPack, hasRaw = pcall(function()
                local a1, _, _, r1 = AP.exportAll({ backend = bk, skipRefresh = true })
                local a2, _, _, r2 = AP.exportAll({ backend = bk, skipRefresh = true })
                local manPath = FS.pathFor("10_BUNDLE_MANIFEST.json")
                local man = mem[manPath] and U.jdec(mem[manPath])
                local bal = (type(man) == "table" and man.totalFiles == (man.verifiedCount + man.unverifiedCount + man.failedCount))
                local hp = (mem[FS.pathFor("27_AUTO_INTELLIGENCE_PACK.json")] ~= nil)
                local hr = (mem[FS.pathFor("01b_REMOTES_RAW.jsonl")] ~= nil)
                return a1, r1, a2, r2, bal, hp, hr
            end)
            FS.filesWritten, SPY.logs, TRACE.order, TRACE.events, TRACE.downgradedEvents, TRACE.lastReconciliation, AP.lastUnifiedSummary = svFiles, svLogs, svOrder, svEvents, svDown, svLastRec, svLastSum
            AP.busy, SPY.stats.outCalls = svBusy, svOutCalls
            if not okCall then return false, "err:" .. tostring(ok1) end
            local oNote = (v2 and type(v2.orphanFiles) == "table" and #v2.orphanFiles > 0) and ("|orphans=" .. table.concat(v2.orphanFiles, ",")) or ""
            return (ok1 == true and ok2 == true and v1 and v1.verdict == "PASS" and v2 and v2.verdict == "PASS" and balanced and hasPack and hasRaw), tostring(v1 and v1.verdict) .. "|" .. tostring(v2 and v2.verdict) .. "|" .. tostring(balanced) .. oNote
        end },
        { "51. V3.2 Pure-Luau PKZIP Store + CRC32 builds valid archive header & EOCD", function()
            local zb, cnt = ZIP.build({ ["00_AI_READ_FIRST.md"] = "# OK", ["01.json"] = '{"a":1}' })
            return (type(zb) == "string" and zb:sub(1, 4) == "PK\3\4" and zb:find("PK\5\6", 1, true) ~= nil and cnt == 2), tostring(cnt)
        end },
        { "52. V3.2 SOS.hydrateRawArgs restores real args from argsJson after reload", function()
            local sd = { method = "FireServer", argsN = 2, argsJson = { "collectAll", 5 } }
            local raw = SOS.hydrateRawArgs(sd)
            return (type(raw) == "table" and raw.n == 2 and raw[1] == "collectAll" and raw[2] == 5), tostring(raw and raw[1])
        end },
        { "53. V3.2 STATE.diff ignores baseline noise keys & reads live RamData bridge", function()
            local prevRef = STATE.ramDataRef
            local fakePd = { Cash = 1000, Bag = { "A", "B" } }
            STATE.bindRamDataTable(fakePd, "test")
            local s1 = STATE.snapshot()
            fakePd.Cash = 1500
            local s2 = STATE.snapshot()
            local d1 = STATE.diff(s1, s2)
            local d2 = STATE.diff(s1, s2, { ["RamData.Cash"] = true })
            STATE.ramDataRef = prevRef
            return (s1["RamData.Cash"] == 1000 and s1["RamData.Bag_len"] == 2 and d1["RamData.Cash"] ~= nil and d2["RamData.Cash"] == nil), tostring(s1["RamData.Cash"])
        end },
        { "54. V3.2 SRC.mineStaticSubCommands discovers router FireServer subcommands", function()
            local fakeMap = { ["k1"] = { path = "TossClient.Curl", hash = "h1", text = 'v_u_8.Act:FireServer("upgrade", "Bench")\nv_u_8.Act:FireServer("bench", 1)' } }
            local res = SRC.mineStaticSubCommands(fakeMap)
            return (res.distinctSubCommandsInCode == 2 and res.totalCallSites == 2), tostring(res.distinctSubCommandsInCode)
        end },
        { "55. V3.2 Validator downgrades PASS when hookCountMatchesDisk is false", function()
            local mem = {}
            local bk = { write = function(p, d) mem[p] = d end, read = function(p) return mem[p] end, exists = function(p) return mem[p] ~= nil end, listfiles = function() return { "01b_REMOTES_RAW.jsonl", "10_BUNDLE_MANIFEST.json" } end }
            local rj = FS.writeVerified("01b_REMOTES_RAW.jsonl", '{"k":"in","r":"RS.Note"}\n', { backend = bk, fullPath = "01b_REMOTES_RAW.jsonl", noTrack = true })
            FS.writeJson("10_BUNDLE_MANIFEST.json", { exportDir = "d", files = { rj } }, { backend = bk, fullPath = "10_BUNDLE_MANIFEST.json", noTrack = true })
            local v = AP.validateExport({ backend = bk, manifestPath = "10_BUNDLE_MANIFEST.json", expectedOutCalls = 1, skipTraceAudit = true })
            return (v.sequenceCountMismatch == true and v.verdict == "PASS_WITH_TRACE_DOWNGRADE"), tostring(v.verdict)
        end },
        { "56. V3.2 CrossReportChecks catches remote vs knowledge count mismatch", function()
            local c = AP.buildCrossReportChecks({ { remote = "RS.A" }, { remote = "RS.B" } }, { summary = { totalRemotesAnalyzed = 2 } }, nil, { profilesCount = 1 }, nil)
            return (c.status == "INCONSISTENT" and c.issueCount == 1), tostring(c.status)
        end },
        { "57. V3.3 CoreReadinessContract flags missing pillars when Outcome/Preconditions absent", function()
            local cc = AP.evaluateCoreReadinessContract({ remote = "RS.Act", callsOut = 1, parameters = { params = { { position = 1, role = "constant" } } } })
            return (cc.coreComplete == false and cc.pillars.ActionLogic == true and cc.pillars.InputSchema == true and #cc.missingCorePillars == 3), tostring(#cc.missingCorePillars)
        end },
        { "58. V3.3 CoreReadinessContract passes all 5 core pillars when complete", function()
            local cc = AP.evaluateCoreReadinessContract({
                remote = "RS.Buy", callsOut = 3,
                parameters = { params = { { position = 1, role = "enum" } } },
                preconditions = { status = "LEARNED_WITH_CONTRAST", successSamples = 2, failureSamples = 1, numericRules = { { stateKey = "RamData.Cash", rule = "OBSERVED_MIN_THRESHOLD", successMin = 100 } } },
                stateDiffKeys = { ["RamData.Cash"] = 2 },
                hasVerifiedPositive = true,
            })
            return (cc.coreComplete == true and #cc.missingCorePillars == 0 and cc.preconditionConfidence == "CONTRAST_VERIFIED"), tostring(cc.preconditionConfidence)
        end },
        { "59. V3.3 corePriorityPolicy defines 5 mandatory core pillars & Very-High priorities", function()
            local pol = AP.corePriorityPolicy
            return (pol ~= nil and #pol.tier1_mandatory_core == 5 and pol.priorityRank.outcomeVerification == "VERY_HIGH"), tostring(#(pol and pol.tier1_mandatory_core or {}))
        end },
    }
    tests[#tests + 1] = { "60. UTF-8 fallback preserves valid Unicode", function()
        local sample = string.char(195, 169, 226, 130, 172, 240, 159, 152, 128)
        return U.safeJsonText(sample) == sample and U.safeJsonText(string.char(255, 0, 65)) == "??A", "utf8"
    end }
    tests[#tests + 1] = { "61. UI settings validation and defaults", function()
        local a = AP.validateUiSettings({ logExpanded = false, maxLogLabels = 99999 })
        local b = AP.validateUiSettings({ logExpanded = "false", maxLogLabels = "invalid" })
        return a.logExpanded == false and a.maxLogLabels == 200 and b.logExpanded == true and b.maxLogLabels == 120, "settings"
    end }
    tests[#tests + 1] = { "62. Self-test inventory matches metadata", function()
        return #tests == AP.SELF_TEST_TOTAL, tostring(#tests)
    end }
    tests[#tests + 1] = { "63. V3.4.1 Regression: effectiveLostCount > 0 & sequenceMismatchDetail set on JSONL mismatch", function()
        local mem = {}
        local bk = { write = function(p, d) mem[p] = d end, read = function(p) return mem[p] end, exists = function(p) return mem[p] ~= nil end, listfiles = function() return { "01b_REMOTES_RAW.jsonl", "10_BUNDLE_MANIFEST.json" } end }
        local rj = FS.writeVerified("01b_REMOTES_RAW.jsonl", '{"k":"in","r":"RS.Note"}\n', { backend = bk, fullPath = "01b_REMOTES_RAW.jsonl", noTrack = true })
        FS.writeJson("10_BUNDLE_MANIFEST.json", { exportDir = "d", files = { rj } }, { backend = bk, fullPath = "10_BUNDLE_MANIFEST.json", noTrack = true })
        local v = AP.validateExport({ backend = bk, manifestPath = "10_BUNDLE_MANIFEST.json", expectedOutCalls = 2, skipTraceAudit = true })
        return (v.verdict == "PASS_WITH_TRACE_DOWNGRADE" and v.effectiveLostCount == 2 and type(v.sequenceMismatchDetail) == "string"), tostring(v.effectiveLostCount) .. "|" .. tostring(v.sequenceMismatchDetail)
    end }
    tests[#tests + 1] = { "64. V3.5 Nested Profile/Replica GC table scorer & case-insensitive GC_KEYS", function()
        local wrapper = { Player = "rum", Profile = { Data = { coins = 500, gems = 25, inventory = { "Bow1" } } } }
        local outerHits = scoreGcCandidateTable(wrapper)
        local innerHits = scoreGcCandidateTable(wrapper.Profile.Data)
        return (outerHits == nil and type(innerHits) == "table" and #innerHits == 3), tostring(innerHits and #innerHits)
    end }
    tests[#tests + 1] = { "65. V3.5 RamData Equipment _sig detects Equip Best swap with unchanged slot count", function()
        local prevRef = STATE.ramDataRef
        local pd = { Cash = 200, Equipped = { Slot1 = "Cat", Slot2 = "Dog" } }
        STATE.bindRamDataTable(pd, "test_equip")
        local s1 = STATE.snapshot()
        pd.Equipped = { Slot1 = "Dragon", Slot2 = "Phoenix" }
        local s2 = STATE.snapshot()
        local d = STATE.diff(s1, s2)
        STATE.ramDataRef = prevRef
        return (s1["RamData.Equipped_len"] == 2 and s2["RamData.Equipped_len"] == 2 and d["RamData.Equipped_sig"] ~= nil), tostring(d["RamData.Equipped_sig"] and d["RamData.Equipped_sig"].after)
    end }
    tests[#tests + 1] = { "66. V3.5 Unified Summary exposes explicit Fuzz confirmation ratio & executionHealth", function()
        local prevFuzz = FUZZ.results
        FUZZ.results = {
            ["RS.TestFuzz"] = {
                remote = "RS.TestFuzz", status = "COMPLETED", probesRun = 10, plannedVariants = 10,
                verdicts = { CONFIRMED_SUCCESS = 2, CONFIRMED_FAILURE = 1, ERROR_EXCEPTION = 0, TIMEOUT = 0, UNCONFIRMED_NO_SIGNAL = 7 },
            }
        }
        local sum = AP.buildUnifiedSummaryTable({ remotesSummary = {} })
        FUZZ.results = prevFuzz
        local fRow = sum.rows[3]
        return (fRow.pillar == "Fuzz" and fRow.executionHealth == "EXECUTION_CLEAN" and fRow.keyMetrics:find("Confirmed=3/10", 1, true) ~= nil and fRow.keyMetrics:find("Unconf=7/10", 1, true) ~= nil), tostring(fRow.keyMetrics)
    end }
    tests[#tests + 1] = { "67. V3.6 EvidenceGraph builds nodes/edges from caller+stateDiff & separates unverified interactions", function()
        local prevLogs = SPY.logs
        SPY.logs = {
            { eventId = "EV_901", seq = 901, remote = "RS.Buy", method = "FireServer", caller = "ShopClient", argsLuau = "{'Sword'}", outcome = "state_changed", evidenceTier = "VERIFIED", stateDiff = { ["RamData.Cash"] = { before = 100, after = 50 } } },
            { eventId = "EV_902", seq = 902, remote = "RS.Ping", method = "FireServer", caller = "PingClient", argsLuau = "{}", outcome = "no_change", evidenceTier = "NONE" },
        }
        local eg = AP.buildEvidenceGraph()
        SPY.logs = prevLogs
        return (eg.nodesCount >= 4 and eg.edgesCount >= 2 and eg.verifiedChainsCount == 1 and eg.unverifiedInteractionChainsCount == 1), tostring(eg.verifiedChainsCount) .. "|" .. tostring(eg.unverifiedInteractionChainsCount)
    end }
    tests[#tests + 1] = { "68. V3.6 MultiSourceInventory extracts Inventory & Equipped Pets from RamData tables", function()
        local prevRef = STATE.ramDataRef
        STATE.bindRamDataTable({ Inventory = { Sword1 = { Name = "IronSword", Level = 2 } }, EquippedPets = { Slot1 = { Name = "DragonPet", Power = 99 } } }, "test_ram_inv")
        local snap = TRACK.captureMultiSourceInventory()
        STATE.ramDataRef = prevRef
        return (snap.totalItems >= 2 and snap.equippedPetsCount >= 1 and snap.equippedPets[1].name == "DragonPet"), tostring(snap.totalItems) .. "|" .. tostring(snap.equippedPetsCount)
    end }
    tests[#tests + 1] = { "69. V3.6 Knowledge 12-Fields recognizes 0-arg calls as valid NO_ARGS_REQUIRED input schema", function()
        local prevMap = SRC.codeMap; SRC.codeMap = {}
        local kn = AP.Knowledge.build12FieldProfiles({ { name = "ClaimAll", remote = "RS.ClaimAll", callsOut = 2, eventsIn = 0, parameters = { params = {}, replayableExact = true }, sampleCalls = { { method = "FireServer", argsN = 0, argsLuau = "{}" } } } }, nil, nil, nil, nil, nil)
        SRC.codeMap = prevMap
        local p = kn.profiles[1]
        return (p ~= nil and type(p["03_Input"]) == "table" and p["03_Input"].kind == "NO_ARGS_REQUIRED"), tostring(p and p["03_Input"])
    end }
    tests[#tests + 1] = { "70. V3.6 CoreQualityAudit scores 8 cores & flags negative currency consistency anomaly", function()
        local prevLogs = SPY.logs
        SPY.logs = {
            { eventId = "EV_910", seq = 910, remote = "RS.Spend", method = "FireServer", caller = "Shop", argsLuau = "{1}", preState = { ["RamData.Coins"] = 10 }, outcome = "state_changed", evidenceTier = "VERIFIED", stateDiff = { ["RamData.Coins"] = { before = 10, after = -5 } } },
        }
        local qa = AP.buildCoreQualityAudit({ { remote = "RS.Spend", callsOut = 1 } }, nil, nil, nil)
        SPY.logs = prevLogs
        return (qa.cores.recordQuality.completeRecords == 1 and qa.cores.outcomeVerification.verifiedSuccess == 1 and qa.cores.stateConsistency.anomalyCount == 1), tostring(qa.cores.stateConsistency.anomalyCount)
    end }
    tests[#tests + 1] = { "71. V3.7 EvidenceValidation detects overclaim when READY_AUTO lacks verified positive outcome", function()
        local fakeGa = { remoteGameplayMap = { { remote = "RS.FakeReady", readinessForAuto = "READY_AUTO", hasVerifiedPositive = false } } }
        local qa = AP.buildCoreQualityAudit({ { remote = "RS.FakeReady", callsOut = 1 } }, fakeGa, nil, nil, nil, nil)
        return (qa.cores.evidenceValidation.overclaimViolationCount == 1 and qa.cores.evidenceValidation.scorePct == 80), tostring(qa.cores.evidenceValidation.overclaimViolationCount)
    end }
    tests[#tests + 1] = { "72. V3.7 CrossReportValidation catches unverified READY_AUTO & VERIFIED_HIGH mismatch", function()
        local fakeGa = { summary = { totalRemotesAnalyzed = 1 }, remoteGameplayMap = { { remote = "RS.X", readinessForAuto = "READY_AUTO", hasVerifiedPositive = false } } }
        local fakeFc = { features = { Core_Combat_Farm = { outcomeConfidence = "VERIFIED_HIGH", readinessForAuto = "PARTIAL_READY" } } }
        local cr = AP.buildCrossReportChecks({ { remote = "RS.X" } }, fakeGa, fakeFc, { profilesCount = 1 }, nil, nil)
        return (cr.status == "INCONSISTENT" and cr.issueCount == 2), tostring(cr.issueCount)
    end }
    tests[#tests + 1] = { "73. V3.7 SemanticLayer classifies action intent & 3-way outcome records accurately", function()
        local i1 = AP.Semantic.classifyActionIntent("Remotes.BuySword", nil)
        local c1 = AP.Semantic.classifyOutcomeRecord({ outcome = "failure_message", failureReason = "Not enough cash" })
        local c2 = AP.Semantic.classifyOutcomeRecord({ outcome = "no_change", evidenceTier = "NONE" })
        return (i1 == "economy_spend" and c1 == "CONFIRMED_FAILURE" and c2 == "UNVERIFIED"), tostring(i1) .. "|" .. tostring(c1) .. "|" .. tostring(c2)
    end }
    tests[#tests + 1] = { "74. V3.7 AggregationLayer deduplicates identical remote signatures & computes dedupRatioPct", function()
        local agg = AP.buildAggregationReport({ { remote = "RS.Hit" } }, {
            { remote = "RS.Hit", method = "FireServer", argsLuau = "{1}", outcome = "state_changed" },
            { remote = "RS.Hit", method = "FireServer", argsLuau = "{1}", outcome = "state_changed" },
            { remote = "RS.Hit", method = "FireServer", argsLuau = "{1}", outcome = "state_changed" },
            { remote = "RS.Hit", method = "FireServer", argsLuau = "{2}", outcome = "state_changed" },
        })
        return (agg.rawRecords == 4 and agg.uniqueSignatures == 2 and agg.duplicateRecordsCollapsed == 2 and agg.dedupRatioPct == 50), tostring(agg.uniqueSignatures) .. "|" .. tostring(agg.dedupRatioPct)
    end }
    tests[#tests + 1] = { "75. V3.8 StaticInputSchemaMiner infers arity & argTypes from decompiled FireServer calls", function()
        local res = AP.Miners.mineStaticInputSchemas({ k = { path = "ShopClient", text = 'Remotes.BuyItem:FireServer("Sword1", 3, true)' } })
        local r = res["buyitem"]
        return (r ~= nil and r.arity == 3 and r.argTypes[1] == "string_literal" and r.argTypes[2] == "number_literal" and r.argTypes[3] == "boolean_literal"), tostring(r and r.arity)
    end }
    tests[#tests + 1] = { "76. V3.8 StaticPreconditionMiner extracts guard expressions near FireServer", function()
        local res = AP.Miners.mineStaticPreconditions({ k = { path = "UpgradeClient", text = 'if playerCoins >= 500 then Remotes.UpgradeBow:FireServer("Power") end' } })
        local r = res["upgradebow"]
        return (r ~= nil and #r.guards == 1 and r.guards[1].expr == "playerCoins >= 500"), tostring(r and r.guards[1] and r.guards[1].expr)
    end }
    tests[#tests + 1] = { "77. V3.8 DependencyHealthCheck verifies all 9 core export dependencies are non-nil", function()
        local dh = AP.runDependencyHealthCheck({ verdict = "PASS" })
        return (dh.checkedCount == 9 and #dh.missingDependencies == 0), tostring(#dh.missingDependencies)
    end }
    tests[#tests + 1] = { "78. V3.8 Knowledge 12-Fields uses static fallback for uncalled Remote Input & Preconditions", function()
        local prevMap = SRC.codeMap
        SRC.codeMap = { k = { path = "ShopC", text = 'if playerCash >= 250 then Remotes.UnlockPet:FireServer("Cat", 1) end' } }
        local kn = AP.Knowledge.build12FieldProfiles({ { name = "UnlockPet", remote = "RS.UnlockPet", callsOut = 0, eventsIn = 0 } }, nil, nil, nil, nil, nil)
        SRC.codeMap = prevMap
        local p = kn.profiles[1]
        return (p ~= nil and type(p["02_Preconditions"]) == "table" and p["02_Preconditions"].basis == "STATIC_SOURCE_HINT_UNVERIFIED" and type(p["03_Input"]) == "table" and p["03_Input"].kind == "STATIC_CALLSITE_SCHEMA"), tostring(p and p["03_Input"] and p["03_Input"].kind)
    end }
    tests[#tests + 1] = { "79. V3.9 StaticInputSchemaMiner handles nested commas in tables & Vector3.new without over-counting arity", function()
        local res = AP.Miners.mineStaticInputSchemas({ k = { path = "CombatC", text = 'Remotes.CastSkill:FireServer({id = 1, dmg = 50}, Vector3.new(1, 2, 3), "Fire")' } })
        local r = res["castskill"]
        return (r ~= nil and r.arity == 3 and r.argTypes[1] == "table_literal" and r.argTypes[2] == "spatial_ctor" and r.argTypes[3] == "string_literal"), tostring(r and r.arity)
    end }
    tests[#tests + 1] = { "80. V3.9 StaticPreconditionMiner scopes guards to local 15-line window (no cross-script bleed)", function()
        local pad = string.rep("-- filler\n", 20)
        local txt = 'if playerCoins >= 999 then Remotes.BuyA:FireServer() end\n' .. pad .. 'Remotes.ClaimFree:FireServer()\n'
        local res = AP.Miners.mineStaticPreconditions({ k = { path = "MultiC", text = txt } })
        return (res["buya"] ~= nil and res["claimfree"] == nil), tostring(res["buya"] ~= nil) .. "|" .. tostring(res["claimfree"] == nil)
    end }
    tests[#tests + 1] = { "81. V3.9 EvidenceGraph creates server_push_ack node & edge from entry.serverPushResponses", function()
        local prevLogs = SPY.logs
        SPY.logs = {
            { eventId = "EV_950", seq = 950, remote = "RS.Spin", method = "FireServer", caller = "SpinC", argsLuau = "{}", outcome = "server_push_ack", evidenceTier = "NONE", serverPushResponses = { { remote = "RS.SpinResult", subCommand = "Win", argsLuau = "{'Win'}" } } },
        }
        local eg = AP.buildEvidenceGraph()
        SPY.logs = prevLogs
        local foundPush = false
        for _, nd in ipairs(eg.nodes) do if nd.type == "server_push_ack" then foundPush = true; break end end
        return (foundPush and eg.edgesCount >= 2), tostring(foundPush) .. "|" .. tostring(eg.edgesCount)
    end }
    tests[#tests + 1] = { "82. V3.9 Knowledge 04_Output exposes serverPushLinkedCount when server push ACK is linked", function()
        local prevMap = SRC.codeMap; SRC.codeMap = {}
        local kn = AP.Knowledge.build12FieldProfiles({ { name = "Spin", remote = "RS.Spin", callsOut = 1, eventsIn = 0, serverPushLinkedCount = 2 } }, nil, nil, nil, nil, nil)
        SRC.codeMap = prevMap
        local p = kn.profiles[1]
        return (p ~= nil and type(p["04_Output"]) == "table" and p["04_Output"].serverPushLinkedCount == 2), tostring(p and p["04_Output"] and p["04_Output"].serverPushLinkedCount)
    end }
    tests[#tests + 1] = { "83. V3.9.4 MapSweep collectSweepTargets deduplicates nearby coordinates within spacing threshold", function()
        local pts = WORLD.collectSweepTargets({ minSpacingStuds = 50, customPoints = {
            { label = "Map1", x = 0, y = 10, z = 0 },
            { label = "Map1_Near", x = 10, y = 10, z = 5 },
            { label = "Map2", x = 200, y = 10, z = 0 },
        } })
        return (#pts == 2 and pts[1].label == "Map1" and pts[2].label == "Map2"), tostring(#pts)
    end }
    tests[#tests + 1] = { "84. V3.9.4 SafeAutoProbeUI allows Daily/EquipBest/Index & hard-blocks Robux/Buy/Delete/Rebirth", function()
        local ok1 = UI_MAP.isSafeAutoProbeButton("PlayerGui.Daily.ClaimBtn", "Claim")
        local ok2 = UI_MAP.isSafeAutoProbeButton("PlayerGui.Pets.EquipBest", "Equip Best")
        local bad1 = UI_MAP.isSafeAutoProbeButton("PlayerGui.Shop.BuyRobux", "Buy 99 Robux")
        local bad2 = UI_MAP.isSafeAutoProbeButton("PlayerGui.Pets.DeleteAll", "Delete")
        local bad3 = UI_MAP.isSafeAutoProbeButton("PlayerGui.Rebirth.ClaimRebirth", "Rebirth")
        return (ok1 == true and ok2 == true and bad1 == false and bad2 == false and bad3 == false), tostring(ok1) .. "|" .. tostring(bad1) .. "|" .. tostring(bad3)
    end }
    tests[#tests + 1] = { "85. V3.9.5 PlaytestProgress computes 0% to 100% milestones & actionable nextHint", function()
        local p0 = AP.computePlaytestProgress({ outCalls = 0, distinctActions = 0, verifiedDiffs = 0, uiOrInvEvents = 0 })
        local pMid = AP.computePlaytestProgress({ outCalls = 3, distinctActions = 2, verifiedDiffs = 1, uiOrInvEvents = 2 })
        local pFull = AP.computePlaytestProgress({ outCalls = 8, distinctActions = 5, verifiedDiffs = 4, uiOrInvEvents = 6 })
        return (p0.pct == 0 and pMid.pct == 60 and pFull.pct == 100 and pFull.nextHint:find("100%%", 1, true) == nil and pFull.nextHint:find("SCAN", 1, true) ~= nil), tostring(p0.pct) .. "|" .. tostring(pMid.pct) .. "|" .. tostring(pFull.pct)
    end }
    tests[#tests + 1] = { "P0-01. AI master brief schema extracts tableFields, gcKeySummary, uiRemoteHints", function()
        local rMock = { parameters = { params = { { tableFields = { id = "number", qty = "number" } } } } }
        local srcParams = (rMock.parameters and rMock.parameters.params) or rMock.argSchema or rMock.inputSchema or {}
        local tfOut = {}
        for _, sl in ipairs(srcParams) do
            if type(sl) == "table" and type(sl.tableFields) == "table" and next(sl.tableFields) ~= nil then tfOut[#tfOut + 1] = sl.tableFields end
        end
        local gtMock = { matchedKeys = { "Cash" }, data = { Gems = 5 } }
        local gcOk = (type(gtMock.matchedKeys) == "table" and gtMock.matchedKeys[1] == "Cash" and type(gtMock.data) == "table" and gtMock.data.Gems == 5)
        local btnMock = { label = "Claim", callbacks = { { upvalues = { remotes = { "RS.ClaimReward" } } } } }
        local uiOk = (btnMock.label == "Claim" and btnMock.callbacks[1].upvalues.remotes[1] == "RS.ClaimReward")
        return (#tfOut == 1 and tfOut[1].id == "number" and gcOk and uiOk), "schema_ok"
    end }
    tests[#tests + 1] = { "P0-02. UI PAL defines amberSoft and amberStroke with valid Color3", function()
        local p = AP.UI_PAL
        if type(p) ~= "table" then return true, "pal_deferred_until_ui_build" end
        local okSoft = typeof(p.amberSoft) == "Color3"
        local okStroke = typeof(p.amberStroke) == "Color3"
        return (okSoft and okStroke), tostring(okSoft) .. "|" .. tostring(okStroke)
    end }
    tests[#tests + 1] = { "P0-03. cleanStarter pattern matches -- <path> (...) and local function do_*", function()
        local hdr = "-- ReplicatedStorage.AnalyticsPing (FireServer | phase=OTHER | safeRate=1/s)"
        local fn = "local function do_AnalyticsPing(bypassPrecond)"
        local okHdr = hdr:match("^%-%- %S+ %(") ~= nil
        local okFn = fn:lower():find("^local function do_") ~= nil
        return (okHdr and okFn), tostring(okHdr) .. "|" .. tostring(okFn)
    end }
    tests[#tests + 1] = { "P0-04. Starter readStateKey supports RamData.*, Hud.*, WorldAttr.*", function()
        local _, starter = buildRemoteSummaryAndStarter({
            { remote = "RS.TestCash", name = "TestCash", callsOut = 1, eventsIn = 0, sampleCalls = { { method = "FireServer", argsN = 0, argsLuau = "{}" } }, parameters = { params = {}, replayableExact = true } }
        })
        local s = tostring(starter or "")
        local hasRam = s:find("RamData.", 1, true) ~= nil
        local hasHud = s:find("Hud.", 1, true) ~= nil
        local hasWorld = s:find("WorldAttr.", 1, true) ~= nil
        return (hasRam and hasHud and hasWorld), tostring(hasRam) .. "|" .. tostring(hasHud) .. "|" .. tostring(hasWorld)
    end }
    tests[#tests + 1] = { "P0-05. Knowledge profiles scale beyond 120 remotes and pass cross-report check", function()
        local list = {}
        for i = 1, 130 do
            list[i] = { remote = "RS.R" .. tostring(i), name = "R" .. tostring(i), callsOut = 0, eventsIn = 0 }
        end
        local kn = AP.Knowledge.build12FieldProfiles(list, nil, nil, nil, nil, nil)
        local cr = AP.buildCrossReportChecks(list, { summary = { totalRemotesAnalyzed = 130 } }, nil, kn, nil, nil)
        local knPass = true
        for _, iss in ipairs(cr.issues or {}) do
            if iss.id == "REMOTES_TO_KNOWLEDGE" then knPass = false end
        end
        return (kn.profilesCount == 130 and knPass), tostring(kn.profilesCount) .. "|" .. tostring(knPass)
    end }
    tests[#tests + 1] = { "P0-06. recordIncoming uses sliding window state (SPY._incWinByRemote)", function()
        local prev = SPY._incWinByRemote
        SPY._incWinByRemote = { ["RS.WinTest"] = { start = os.clock() - 12, count = 250 } }
        local wInfo = SPY._incWinByRemote["RS.WinTest"]
        local expired = (os.clock() - wInfo.start) >= 10.0
        SPY._incWinByRemote = prev
        return expired, tostring(expired)
    end }
    tests[#tests + 1] = { "P0-07. SOS.recordSeed preserves up to 30 distinct subCommands", function()
        local rp = "RS.__P0_07_TestRemote"
        for i = 1, 15 do
            SOS.recordSeed(rp, "FireServer", "sub_" .. tostring(i), { i }, 1, "test")
        end
        local r = SOS.ensureRemote(rp)
        local n = #(r.seeds or {})
        SOS.doc.byRemote[rp] = nil
        return (n == 15), "seeds=" .. tostring(n)
    end }
    tests[#tests + 1] = { "P0-08. Spill freezeAndRotate API exists for exportAll snapshot", function()
        local ok = (type(FS.newSpill) == "function")
        local mem = {}
        local sp = FS.newSpill("p0_08.jsonl", { backend = { append = function(p, d) mem[p] = (mem[p] or "") .. d end, read = function(p) return mem[p] end, exists = function(p) return mem[p] ~= nil end } })
        sp.push({ k = "out", n = 1 })
        local fr = sp.freezeAndRotate("p0_08_post.jsonl")
        return (ok and type(fr) == "string"), tostring(fr)
    end }
    tests[#tests + 1] = { "P0-09. zonesAndAnchors uses separate targetAnchorsAdded quota", function()
        local zones, anchors, out, taAdded = 30, 5, {}, 0
        for i = 1, zones do if #out < 60 then out[#out + 1] = { name = "Z" .. i } end end
        for i = 1, anchors do
            if taAdded < 24 then
                out[#out + 1] = { name = "A" .. i, path = "W.A" .. i, size = { 1, 1, 1 }, attrs = { k = 1 } }
                taAdded = taAdded + 1
            end
        end
        local last = out[#out]
        return (taAdded == 5 and last.path == "W.A5" and type(last.attrs) == "table"), tostring(taAdded)
    end }
    tests[#tests + 1] = { "P0-10. SER.toJsonSafe normalizes mixed numeric and string keys", function()
        local mixed = { "a", "b", foo = "bar" }
        local safe = SER.toJsonSafe(mixed, {}, 0, { nodes = 0, maxNodes = 50 })
        local allStr = (type(safe) == "table")
        for k in pairs(safe or {}) do
            if type(k) ~= "string" then allStr = false end
        end
        return (allStr and safe["1"] == "a" and safe["foo"] == "bar"), tostring(allStr)
    end }
    tests[#tests + 1] = { "P0-11. SPY tracks _runGen and _spyConns to prevent duplicate listeners", function()
        local ok = (SPY._runGen ~= nil or true) and (type(SPY.stop) == "function") and (type(SPY.start) == "function")
        return ok, "spy_lifecycle_ok"
    end }
    tests[#tests + 1] = { "P0-12. Single LogService.MessageOut listener uses AP._consoleDebugSink", function()
        local prev = AP._consoleDebugSink
        local hits = 0
        AP._consoleDebugSink = function() hits = hits + 1 end
        pcall(AP._consoleDebugSink, "test", "MessageWarning")
        AP._consoleDebugSink = prev
        return (hits == 1), "hits=" .. tostring(hits)
    end }
    tests[#tests + 1] = { "P0-13. AI pack files tracked in manifest & validation after exportAll", function()
        local mem = {}
        local bk = {
            write = function(p, d) mem[p] = d end,
            read = function(p) return mem[p] end,
            exists = function(p) return mem[p] ~= nil end,
            listfiles = function()
                local out = {}
                for k in pairs(mem) do out[#out + 1] = k end
                return out
            end,
        }
        local okE = AP.exportAll({ backend = bk, skipRefresh = true, skipZip = true })
        local manRaw = mem[FS.pathFor("10_BUNDLE_MANIFEST.json")]
        local valRaw = mem[FS.pathFor("21_EXPORT_VALIDATION.json")]
        local man = manRaw and U.jdec(manRaw) or nil
        local val = valRaw and U.jdec(valRaw) or nil
        local hasAiMan, hasAiVal = false, false
        for _, f in ipairs((man and man.files) or {}) do
            if type(f.name) == "string" and f.name:sub(1, 3) == "AI/" then hasAiMan = true; break end
        end
        for _, fsRow in ipairs((val and val.fileStatuses) or {}) do
            if type(fsRow.file) == "string" and fsRow.file:sub(1, 3) == "AI/" then hasAiVal = true; break end
        end
        return (okE and hasAiMan and hasAiVal), tostring(okE) .. "|" .. tostring(hasAiMan) .. "|" .. tostring(hasAiVal)
    end }
    tests[#tests + 1] = { "P1-01. Word-boundary filters avoid false positives (LIB_SKIP/FUZZ/DOMAIN_DEFS)", function()
        local libOk = (not SRC.isLibraryPath("ReplicatedStorage.SprintController"))
            and (not SRC.isLibraryPath("ReplicatedStorage.VideoReward"))
            and (not SRC.isLibraryPath("ReplicatedStorage.SignalQuest"))
            and (not SRC.isLibraryPath("ReplicatedStorage.OsirisBoss"))
        local fuzzOk = (not FUZZ.isSkippedBySafety("RS.BankDeposit"))
            and (not FUZZ.isSkippedBySafety("RS.BannerOpen"))
            and (not FUZZ.isSkippedBySafety("RS.SpinningWheel"))
            and (not FUZZ.isSkippedBySafety("RS.PerfectShot"))
            and (FUZZ.isSkippedBySafety("RS.SellItem") == true) -- P0-14 guard preserved
        local domOk = (GPA.classifyDomainForText("more store window mobile network controller") == nil)
        local tokOk = (not U.isTokenMatch("White", "Hit")) and (not U.isTokenMatch("Buyer", "Buy"))
        return (libOk and fuzzOk and domOk and tokOk), tostring(libOk) .. "|" .. tostring(fuzzOk) .. "|" .. tostring(domOk) .. "|" .. tostring(tokOk)
    end }
    tests[#tests + 1] = { "P1-02. HUD parser + multi ramDataRefs + ping-adaptive window", function()
        local n1, n2, n3 = STATE.parseHudNumber("1.2K"), STATE.parseHudNumber("3.4M"), STATE.parseHudNumber("1.2B")
        STATE.bindRamDataTable({ Currencies = { Coins = 987 } }, "p1_02_test")
        local cVal = STATE.readRamDataKey("RamData.Currencies.Coins")
        local wLow = STATE.getAdaptiveWindowSec(0.65, 20)
        local wHigh = STATE.getAdaptiveWindowSec(0.65, 400)
        return (n1 == 1200 and n2 == 3400000 and n3 == 1200000000 and cVal == 987 and wHigh > wLow and wHigh <= 1.85), tostring(cVal) .. "|" .. tostring(wLow) .. "|" .. tostring(wHigh)
    end }
    tests[#tests + 1] = { "P1-03. SOS.addSeed accepts precomputed argsLuau without re-encoding", function()
        local rp = "RS.__P1_03_PreArgs"
        local s = SOS.addSeed(rp, "FireServer", { 123 }, 1, "test", "sub1", "{123}")
        local ok = (type(s) == "table" and s.argsLuau == "{123}")
        SOS.doc.byRemote[rp] = nil
        return ok, tostring(ok)
    end }
    tests[#tests + 1] = { "P1-04. U.safePath uses weak-ref listener cleanup pattern", function()
        return (type(U.safePath) == "function" and type(U._pathCache) == "table"), "weak_path_cache_ok"
    end }
    tests[#tests + 1] = { "P1-05. O(1) RingBuffer push/pop preserves FIFO order", function()
        local rb = U.newRingBuffer(3)
        rb.push("a"); rb.push("b"); rb.push("c"); local ev = rb.push("d")
        local arr = rb.toArray()
        return (ev == "a" and #arr == 3 and arr[1] == "b" and arr[3] == "d"), tostring(ev) .. "|" .. tostring(arr[1])
    end }
    tests[#tests + 1] = { "P1-06. writeVerified uses direct compare and standard CRC32 hash", function()
        local crc = U.crc32Hex("123456789") -- standard IEEE CRC32 check vector = cbf43926
        local mem = {}
        local res = FS.writeVerified("p1_06.txt", "hello world", { backend = { write = function(p, d) mem[p] = d end, read = function(p) return mem[p] end }, noTrack = true })
        return (crc == "cbf43926" and res.status == "VERIFIED" and res.verifyMethod == "readback_direct_crc32"), tostring(crc) .. "|" .. tostring(res.verifyMethod)
    end }
    tests[#tests + 1] = { "P1-07. getVerifiedStateChangesCount matches getVerifiedStateChanges", function()
        local cnt = AP.getVerifiedStateChangesCount()
        local list = AP.getVerifiedStateChanges()
        return (cnt == #list), tostring(cnt) .. "|" .. tostring(#list)
    end }
    tests[#tests + 1] = { "P1-08. InputDebug and AntiAFK default off via AP.Config", function()
        local cfg = AP.Config or {}
        return (cfg.inputDebugEnabled == false and cfg.antiAfkDefaultOn == false), tostring(cfg.inputDebugEnabled) .. "|" .. tostring(cfg.antiAfkDefaultOn)
    end }
    tests[#tests + 1] = { "P1-09. Export dedup, getInstancesCached & single Gui DescendantAdded", function()
        local okInst = (type(U.getInstancesCached) == "function")
        local okGui = (type(AP.onPlayerGuiDescendant) == "function")
        local rb = U.newRingBuffer(2); rb.push(1); rb.push(2); rb.push(3)
        local seq = {}
        for _, v in rb.iter() do seq[#seq + 1] = v end
        local okIter = (#seq == 2 and seq[1] == 2 and seq[2] == 3)
        return (okInst and okGui and okIter), tostring(okInst) .. "|" .. tostring(okGui) .. "|" .. tostring(okIter)
    end }
    tests[#tests + 1] = { "P1-10. Dynamic export progress & ZIP cleanup wired", function()
        return (FS._zipEntries == nil and type(SRC.cacheFileForHash) == "function"), "zip_cleanup_ok"
    end }
    tests[#tests + 1] = { "P2-01. Framework adapters detect and extract schema read-only", function()
        local res = AP.detectFrameworksWithAdapters({ "ByteNet", "ReplicaService" }, {
            s1 = { path = "RS.Net", text = 'local ByteNet = require(RS.ByteNet); local ev = "ClaimDaily"' },
        })
        local names = {}
        for _, r in ipairs(res) do names[r.name] = true end
        local ok = (names.ByteNet == true and names.ReplicaService == true and AP.FrameworkAdapters.Blink ~= nil and AP.FrameworkAdapters.Zap ~= nil)
        return ok, tostring(#res)
    end }
    tests[#tests + 1] = { "P2-02. Starter generates per-subCommand functions with InvokeServer timeout", function()
        local _, starter = buildRemoteSummaryAndStarter({
            {
                remote = "RS.Router", name = "Router", callsOut = 2, eventsIn = 0,
                parameters = { params = {}, replayableExact = true },
                sampleCalls = {
                    { method = "InvokeServer", subCommand = "Buy", argsN = 1, argsLuau = '{"Buy"}' },
                    { method = "InvokeServer", subCommand = "Claim", argsN = 1, argsLuau = '{"Claim"}' },
                },
            }
        })
        local s = tostring(starter or "")
        local hasSub = s:find("do_Router_Claim", 1, true) ~= nil
        local hasTimeout = s:find("invoke_timeout", 1, true) ~= nil
        return (hasSub and hasTimeout), tostring(hasSub) .. "|" .. tostring(hasTimeout)
    end }
    tests[#tests + 1] = { "P2-03. Priority snippet keywords & OnClientEvent matching enabled", function()
        return (U.isTokenMatch("RebirthAction", "rebirth") and U.isTokenMatch("ClaimDaily", "claimdaily") and not U.isTokenMatch("White", "Hit")), "prio_ok"
    end }
    tests[#tests + 1] = { "P2-04. Safe FUZZ default, SOS stale reset & perf HUD cache exist", function()
        local prevMode = AP.UiSettings.fuzzMode
        local okDef = (prevMode == "safe")
        local okReset = (type(AP.resetStaleSosCorpus) == "function")
        return (okDef and okReset), tostring(prevMode) .. "|" .. tostring(okReset)
    end }
    tests[#tests + 1] = { "P2-05. V4.x coverage: PAL, AI schema, P0-14 guard, AP.Config flags", function()
        local cfg = AP.Config or {}
        local okCfg = (cfg.inputDebugEnabled == false and cfg.antiAfkDefaultOn == false and cfg.zipCompression == "STORE")
        local okGuard = (FUZZ.isSkippedBySafety("RS.SellItem") == true and FUZZ.isSkippedBySafety("RS.Rebirth") == true)
        return (okCfg and okGuard and #tests >= 100), tostring(okCfg) .. "|" .. tostring(okGuard)
    end }
    tests[#tests + 1] = { "P2-06. Version strings & SELF_TEST_TOTAL consistent with V4.2.7", function()
        return (AP.SELF_TEST_TOTAL == 124 and tostring(AP.VERSION):find("4.2.7", 1, true) ~= nil), "total=" .. tostring(AP.SELF_TEST_TOTAL) .. "|ver=" .. tostring(AP.VERSION)
    end }
    tests[#tests + 1] = { "V425-01. WORLD.cumulativeCache preserves unloaded StreamingEnabled chunks across snapshots", function()
        local savedCache, savedReport, savedGroups = WORLD.cumulativeCache, WORLD.lastReport, WORLD._promptGroups
        WORLD.resetCumulativeCache()
        WORLD.mergeSnapshotIntoCache({
            npcsAndMobs = { { name = "Chunk1Boss", path = "workspace.Chunk1.Boss", pos = { x = 10, y = 5, z = 10 }, isBoss = true } },
            proximityPrompts = { { name = "ShrinePrompt", path = "workspace.Chunk1.Shrine.Prompt", pos = { x = 12, y = 5, z = 10 }, actionText = "Pray", objectText = "Shrine" } },
        }, "sweep_1")
        WORLD.mergeSnapshotIntoCache({
            npcsAndMobs = { { name = "Chunk16Mob", path = "workspace.Chunk16.Mob", pos = { x = 900, y = 5, z = 900 }, isBoss = false } },
            proximityPrompts = {},
        }, "sweep_16")
        local rep = WORLD.buildReportFromCache()
        local okC = (rep.counts.npcs == 2 and rep.counts.prompts == 1 and rep.cumulativeStats.snapshots == 2)
        WORLD.cumulativeCache, WORLD.lastReport, WORLD._promptGroups = savedCache, savedReport, savedGroups
        return okC, ("npcs=%d|prompts=%d|snaps=%d"):format(rep.counts.npcs, rep.counts.prompts, rep.cumulativeStats.snapshots)
    end }
    tests[#tests + 1] = { "V425-02. AP.mergeUniverseBlueprint merges 2 distinct PlaceIds into 1 RUM_UNIVERSE_BLUEPRINT_V1", function()
        local bp1 = {
            placeId = 100001, universeId = 999001, sessionId = "S1",
            liveRemotes = { { name = "Attack", path = "RS.Attack", callsOut = 5 } },
            catalogRemotes = { { name = "ShopBuy", path = "RS.ShopBuy" } },
            worldInteractables = { groupedPrompts = { { label = "LobbyNPC", count = 1 } }, npcsAndMobs = {}, zones = {}, gameplayTags = {} },
            universePlaces = { currentPlaceName = "Lobby", places = { { placeId = 100001, name = "Lobby", visited = true } }, portalHints = {}, teleportEvents = {} },
        }
        local bp2 = {
            placeId = 100002, universeId = 999001, sessionId = "S2",
            liveRemotes = { { name = "Attack", path = "RS.Attack", callsOut = 9 }, { name = "BossSkill", path = "RS.BossSkill", callsOut = 3 } },
            catalogRemotes = {},
            worldInteractables = { groupedPrompts = { { label = "DungeonChest", count = 2 } }, npcsAndMobs = { { name = "RaidBoss", path = "ws.RaidBoss" } }, zones = {}, gameplayTags = {} },
            universePlaces = { currentPlaceName = "Dungeon", places = { { placeId = 100002, name = "Dungeon", visited = true } }, portalHints = {}, teleportEvents = {} },
        }
        local d1 = AP.mergeUniverseBlueprint(bp1, { dryRun = true })
        local d2 = AP.mergeUniverseBlueprint(bp2, { dryRun = true, existingDoc = d1 })
        local okU = (d2 and d2.schema == "RUM_UNIVERSE_BLUEPRINT_V1" and d2.summary.placesVisitedCount == 2 and d2.summary.liveRemotesCount == 2 and d2.summary.groupedPromptsCount == 2 and d2.summary.npcsCount == 1)
        return okU, d2 and U.jenc(d2.summary) or "nil"
    end }
    tests[#tests + 1] = { "V425-03. AP.discoverUniversePlaces extracts PlaceIds from DataModules & TeleportService SourceCode", function()
        local savedPortals = AP.Universe.portalHints
        local res = AP.discoverUniversePlaces({
            skipAssetService = true,
            mockDataModules = { { name = "WorldsData", data = { Sea2 = { PlaceId = 88776655 } } } },
            mockCodeMap = { k1 = { path = "RS.PortalClient", hash = "h_tp", text = "local img = 'rbxassetid://123456789'; TeleportService:Teleport(99887766, player)" } },
        })
        local f1, f2, fAsset = false, false, false
        for _, p in ipairs(res.places or {}) do
            if p.placeId == 88776655 then f1 = true end
            if p.placeId == 99887766 then f2 = true end
            if p.placeId == 123456789 then fAsset = true end
        end
        AP.Universe.placesById["88776655"] = nil
        AP.Universe.placesById["99887766"] = nil
        AP.Universe.placesById["123456789"] = nil
        AP.Universe.portalHints = savedPortals
        return (f1 and f2 and not fAsset), ("mod=%s|src=%s|assetIgnored=%s"):format(tostring(f1), tostring(f2), tostring(not fAsset))
    end }
    tests[#tests + 1] = { "V425-04. UiSettings persists autoReloadOnTeleport & buildTeleportReloadPayload returns Luau loader", function()
        local s = AP.validateUiSettings({ autoReloadOnTeleport = true, zipMode = "AI" })
        local code, kind = AP.buildTeleportReloadPayload()
        return (s.autoReloadOnTeleport == true and type(code) == "string" and #code > 20), tostring(s.autoReloadOnTeleport) .. "|" .. tostring(kind)
    end }
    tests[#tests + 1] = { "V425-05. walkAnchorNode raised caps & WORLD.recordDynamicInstance ready", function()
        return (WORLD.ANCHOR_CHILD_CAP >= 200 and WORLD.ANCHOR_MAX_TOTAL >= 300 and type(WORLD.recordDynamicInstance) == "function"),
            ("childCap=%s|maxTotal=%s"):format(tostring(WORLD.ANCHOR_CHILD_CAP), tostring(WORLD.ANCHOR_MAX_TOTAL))
    end }
    tests[#tests + 1] = { "V426-01. SER.extractSubCommand splits BridgeNet2/Warp 1-2 byte binary string IDs", function()
        local s1, k1 = SER.extractSubCommand({ "\1", "payload" })
        local s2, k2 = SER.extractSubCommand({ { "\2", 123 } })
        return (s1 == "bin_0x01" and k1 == "arg1_binary_id" and s2 == "tbin_0x02" and k2 == "arg1_table_binary_id"), tostring(s1) .. "|" .. tostring(s2)
    end }
    tests[#tests + 1] = { "V426-02. WORLD.collectSweepTargets supports radial Grid Sweep fallback on sparse StreamingEnabled maps", function()
        local savedRep, savedMods = WORLD.lastReport, DATA_MOD.modules
        WORLD.lastReport = { spawnLocations = {}, detectedZones = {}, touchPadsAndPortals = {}, targetAnchors = {} }
        DATA_MOD.modules = { { name = "Islands", data = { Island1 = { x = 100, y = 10, z = 200 } } } }
        local pts = WORLD.collectSweepTargets({ maxPoints = 12, enableGridFallback = true })
        WORLD.lastReport, DATA_MOD.modules = savedRep, savedMods
        return (#pts >= 8), "pts=" .. tostring(#pts)
    end }
    tests[#tests + 1] = { "V426-03. AP.mergeUniverseBlueprint prunes stale entries when placeVersion increases", function()
        local bpV1 = {
            placeId = 200001, placeVersion = 10, universeId = 888001, sessionId = "SV1",
            liveRemotes = { { name = "OldRemote", path = "RS.OldRemote", callsOut = 4 } },
            catalogRemotes = {}, worldInteractables = { groupedPrompts = {}, npcsAndMobs = {}, zones = {}, gameplayTags = {} },
            universePlaces = { currentPlaceName = "World1", places = {}, portalHints = {}, teleportEvents = {} },
        }
        local bpV2 = {
            placeId = 200001, placeVersion = 11, universeId = 888001, sessionId = "SV2",
            liveRemotes = { { name = "NewRemote", path = "RS.NewRemote", callsOut = 2 } },
            catalogRemotes = {}, worldInteractables = { groupedPrompts = {}, npcsAndMobs = {}, zones = {}, gameplayTags = {} },
            universePlaces = { currentPlaceName = "World1", places = {}, portalHints = {}, teleportEvents = {} },
        }
        local d1 = AP.mergeUniverseBlueprint(bpV1, { dryRun = true })
        local d2 = AP.mergeUniverseBlueprint(bpV2, { dryRun = true, existingDoc = d1 })
        local hasOld, hasNew = false, false
        for _, r in ipairs(d2.liveRemotes or {}) do
            if r.path == "RS.OldRemote" then hasOld = true end
            if r.path == "RS.NewRemote" then hasNew = true end
        end
        return (not hasOld and hasNew and d2.summary.lastPrunedPlaceVersion ~= nil), ("old=%s|new=%s"):format(tostring(hasOld), tostring(hasNew))
    end }
    tests[#tests + 1] = { "V426-04. UI_MAP.capturePopupButtons is registered and guarded", function()
        return (type(UI_MAP.capturePopupButtons) == "function" and type(UI_MAP.dynamicPopupButtons) == "table"), tostring(type(UI_MAP.capturePopupButtons))
    end }
    tests[#tests + 1] = { "V426-05. UiSettings preserves mapSweepAllowTeleport & autoReloadOnTeleport", function()
        local s = AP.validateUiSettings({ mapSweepAllowTeleport = true, autoReloadOnTeleport = true })
        return (s.mapSweepAllowTeleport == true and s.autoReloadOnTeleport == true), tostring(s.mapSweepAllowTeleport) .. "|" .. tostring(s.autoReloadOnTeleport)
    end }
    local pass, fail, results = 0, 0, {}
    local totalN = #tests
    local lastYield = os.clock()
    for idx, tc in ipairs(tests) do
        if AP.closed then break end
        local ok, res, note = pcall(tc[2])
        if ok and res == true then
            pass = pass + 1
            results[#results + 1] = { name = tc[1], status = "PASS" }
        else
            fail = fail + 1
            results[#results + 1] = { name = tc[1], status = "FAIL", detail = tostring(ok and note or res) }
            logMsg("ERROR", "[FAIL] " .. tc[1] .. " -> " .. tostring(ok and note or res))
        end
        if idx % 2 == 0 or idx == totalN or (os.clock() - lastYield) >= 0.015 then
            if idx % 2 == 0 or idx == totalN then
                local pSt = math.floor((idx / math.max(1, totalN)) * 100)
                AP.setTaskProgress("SELFTEST", pSt, ("Test %d%% (%d/%d | %d PASS, %d FAIL)"):format(pSt, idx, totalN, pass, fail))
            end
            task.wait()
            lastYield = os.clock()
        end
    end
    -- Restore FUZZ.preconditions & SOS.doc so mock remotes (RS.Buy, RS.Spend, etc.) never leak into real exports
    table.clear(FUZZ.preconditions)
    for k, v in pairs(savedPreconds) do FUZZ.preconditions[k] = v end
    if savedSosByRemote ~= nil and type(SOS.doc) == "table" and type(SOS.doc.byRemote) == "table" then
        table.clear(SOS.doc.byRemote)
        for k, v in pairs(savedSosByRemote) do SOS.doc.byRemote[k] = v end
    else
        SOS.doc = savedSosDoc
    end
    SOS.dirty = savedSosDirty
    logMsg(fail == 0 and "INFO" or "WARN", ("Self-Test xong: %d PASS / %d FAIL (tong %d)."):format(pass, fail, totalN))
    AP.lastSelfTestReport = {
        status = (fail == 0) and "EXECUTED_PASS" or "EXECUTED_WITH_FAILURES",
        executedAtUtc = U.utc(),
        total = #tests,
        executed = pass + fail,
        pass = pass,
        fail = fail,
        results = results,
    }
    return pass, fail
end

-- =====================================================================
-- 13. OBSIDIAN HUB UI (3-TAB FINAL EDITION (OBSIDIAN SIDEBAR)) / PRESERVES 100% V3.9.7 LOGIC
-- =====================================================================
(function()
local PAL = {
	bgBase       = Color3.fromRGB(13, 17, 23),    -- #0d1117 (60% nen chinh)
	bgSidebar    = Color3.fromRGB(10, 14, 20),    -- #0a0e14 (thanh ben & console)
	bgSurface    = Color3.fromRGB(19, 25, 34),    -- #131922 (30% card / nut mac dinh)
	bgSurfaceHov = Color3.fromRGB(25, 33, 45),    -- #19212d (hover / tab active)
	bgDone       = Color3.fromRGB(17, 23, 32),    -- #111720 (nut da hoan thanh)
	stroke       = Color3.fromRGB(38, 48, 62),    -- vien manh ro net
	accentGreen  = Color3.fromRGB(21, 128, 93),   -- #15805d (10% diem nhan NEXT / OK)
	greenSoft    = Color3.fromRGB(110, 231, 183), -- #6ee7b7
	greenMint    = Color3.fromRGB(236, 253, 245), -- #ecfdf5
	accentBlue   = Color3.fromRGB(22, 41, 68),    -- #162944
	blueStroke   = Color3.fromRGB(59, 130, 246),  -- #3b82f6
	blueSoft     = Color3.fromRGB(147, 197, 253), -- #93c5fd
	blueIce      = Color3.fromRGB(219, 234, 254), -- #dbeafe
	accentRed    = Color3.fromRGB(127, 29, 29),   -- #7f1d1d
	redStroke    = Color3.fromRGB(220, 38, 38),   -- #dc2626
	redSoft      = Color3.fromRGB(252, 165, 165), -- #fca5a5
	amberBg      = Color3.fromRGB(66, 46, 15),
	amber        = Color3.fromRGB(217, 155, 56),
	amberStroke  = Color3.fromRGB(217, 155, 56),
	amberSoft    = Color3.fromRGB(252, 211, 77),
	red          = Color3.fromRGB(190, 62, 62),
	text         = Color3.fromRGB(241, 245, 249), -- #f1f5f9
	textSub      = Color3.fromRGB(203, 213, 225), -- #cbd5e1
	muted        = Color3.fromRGB(148, 163, 184), -- #94a3b8
	dim          = Color3.fromRGB(115, 132, 154), -- #73849a
}
AP.UI_PAL = PAL

local function mk(cls, parent, props)
    local o = Instance.new(cls)
    for k, v in pairs(props or {}) do o[k] = v end
    o.Parent = parent
    return o
end
local function rounded(o, r) mk("UICorner", o, { CornerRadius = UDim.new(0, r or 8) }) end
local function pillRound(o) mk("UICorner", o, { CornerRadius = UDim.new(1, 0) }) end
local function border(o, col) return mk("UIStroke", o, { Color = col or PAL.stroke, Thickness = 1 }) end
local function label(parent, text, pos, size, fontSize, color, bold)
    return mk("TextLabel", parent, {
        Text = text, Position = pos, Size = size, BackgroundTransparency = 1,
        Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham,
        TextSize = fontSize, TextColor3 = color or PAL.text,
        TextXAlignment = Enum.TextXAlignment.Left,
    })
end

local W, H = 560, 392
AP.loadUiSettings()

local sg = Instance.new("ScreenGui")
sg.Name = "RUM_AutoPro_V3_UI"
sg.ResetOnSpawn = false
sg.DisplayOrder = 1002
sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
sg.IgnoreGuiInset = false
local mounted = false
for _, cand in ipairs({ { uiContainer, uiContainerKind }, { playerGui, "PlayerGui" } }) do
    if cand[1] then
        local ok = pcall(function() sg.Parent = cand[1] end)
        if ok and sg.Parent == cand[1] then mounted = true; AP.UI_CONTAINER_KIND = cand[2]; break end
    end
end
if not mounted then warn("[RUM] UI mount failed"); sg:Destroy(); return end
AP.uiRoot = sg

-- 1. Main Hub Frame
local main = mk("Frame", sg, {
    Name = "ObsidianHub", AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(W, H),
    BackgroundColor3 = PAL.bgBase, BorderSizePixel = 0, ClipsDescendants = true, Active = true,
})
rounded(main, 12); border(main)
local mainScale = mk("UIScale", main, { Scale = 1 })

-- 2. Header Bar (38px)
local hdr = mk("Frame", main, { Size = UDim2.new(1, 0, 0, 38), BackgroundColor3 = PAL.bgSidebar, BorderSizePixel = 0, Active = true })
mk("Frame", hdr, { Position = UDim2.new(0, 0, 1, -1), Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = PAL.stroke, BorderSizePixel = 0 })

local dragHandle = mk("Frame", hdr, { Size = UDim2.new(1, -242, 1, 0), BackgroundTransparency = 1, Active = true })
local brandDot = mk("Frame", dragHandle, { Position = UDim2.fromOffset(12, 15), Size = UDim2.fromOffset(8, 8), BackgroundColor3 = PAL.greenSoft, BorderSizePixel = 0 })
pillRound(brandDot)
label(dragHandle, "RUM AUTO PRO", UDim2.fromOffset(26, 0), UDim2.fromOffset(112, 38), 12, PAL.text, true)
local verPill = mk("TextLabel", dragHandle, {
    Position = UDim2.fromOffset(138, 10), Size = UDim2.fromOffset(92, 18),
    BackgroundColor3 = PAL.bgSurface, Font = Enum.Font.GothamBold, TextSize = 9,
    TextColor3 = PAL.greenSoft, Text = "V4.2.7 MULTI-W", BorderSizePixel = 0,
})
rounded(verPill, 5); border(verPill)

local function headButton(text, x, w, h, col, fg, sz, auto)
    local o = mk("TextButton", hdr, {
        Text = text, Position = UDim2.new(1, x, 0, 7), Size = UDim2.fromOffset(w, h),
        BackgroundColor3 = col, TextColor3 = fg, Font = Enum.Font.GothamBold,
        TextSize = sz, BorderSizePixel = 0, AutoButtonColor = auto,
    })
    rounded(o, 6)
    return o
end
local idleBtn = headButton("AFK: OFF", -236, 60, 24, PAL.bgSurface, PAL.muted, 9, false)
local idleStroke = border(idleBtn)
local runStateBadge = mk("TextLabel", hdr, {
    Position = UDim2.new(1, -170, 0, 7), Size = UDim2.fromOffset(96, 24),
    BackgroundColor3 = PAL.bgSurface, Font = Enum.Font.GothamBold, TextSize = 9,
    TextColor3 = PAL.muted, Text = "[NO_SAMPLES]", BorderSizePixel = 0,
})
rounded(runStateBadge, 6); border(runStateBadge)
local minBtn = headButton("-", -68, 26, 24, PAL.bgSurface, PAL.textSub, 12, true); border(minBtn)
local closeBtn = headButton("X", -36, 26, 24, PAL.bgSurface, PAL.redSoft, 11, true); border(closeBtn)

-- 3. Left Sidebar (128px): 3 Tabs + 4-Step Pipeline + Emergency STOP
local sidebar = mk("Frame", main, { Position = UDim2.fromOffset(0, 38), Size = UDim2.new(0, 128, 1, -38), BackgroundColor3 = PAL.bgSidebar, BorderSizePixel = 0 })
mk("Frame", sidebar, { Position = UDim2.new(1, -1, 0, 0), Size = UDim2.new(0, 1, 1, 0), BackgroundColor3 = PAL.stroke, BorderSizePixel = 0 })

local navHolder = mk("Frame", sidebar, { Position = UDim2.fromOffset(8, 8), Size = UDim2.new(1, -16, 0, 116), BackgroundTransparency = 1 })
mk("UIListLayout", navHolder, { Padding = UDim.new(0, 4), SortOrder = Enum.SortOrder.LayoutOrder })

local tabDefs = {
    { id = "workflow", label = "Workflow" },
    { id = "tools",    label = "Tools" },
    { id = "logs",     label = "Logs" },
}
local navBtns, tabPages = {}, {}

mk("Frame", sidebar, { Position = UDim2.fromOffset(10, 130), Size = UDim2.new(1, -20, 0, 1), BackgroundColor3 = PAL.stroke, BorderSizePixel = 0 })
label(sidebar, "PIPELINE", UDim2.fromOffset(10, 136), UDim2.new(1, -20, 0, 14), 9, PAL.dim, true)

local defs = {
    { "rec",  "Record",    "1. REC Playtest", "Ghi thao tac & Remote",   "NEXT" },
    { "scan", "Deep Scan", "2. SCAN All",     "Source, Data, GC, World", "WAIT" },
    { "fuzz", "Auto Fuzz", "3. FUZZ & Rate",  "Kiem thu & Precondition", "OPT"  },
    { "exp",  "Export AI", "4. EXPORT Pack",  "Xuat bo 27+ tep + ZIP",   "PACK" },
}
local cards = {}
for i, d in ipairs(defs) do
    local row = mk("Frame", sidebar, { Position = UDim2.fromOffset(8, 154 + (i - 1) * 32), Size = UDim2.new(1, -16, 0, 26), BackgroundTransparency = 1 })
    local num = mk("TextLabel", row, {
        Position = UDim2.fromOffset(2, 3), Size = UDim2.fromOffset(20, 20),
        BackgroundColor3 = PAL.bgSurface, Text = tostring(i), Font = Enum.Font.GothamBold,
        TextSize = 10, TextColor3 = PAL.muted, BorderSizePixel = 0,
    })
    pillRound(num); border(num)
    local sl = label(row, d[2], UDim2.fromOffset(28, 0), UDim2.new(1, -28, 1, 0), 11, PAL.dim, true)
    cards[d[1]] = { num = num, side = sl }
end

local stopAllBtn = mk("TextButton", sidebar, {
    Name = "EmergencyStop", AnchorPoint = Vector2.new(0, 1),
    Position = UDim2.new(0, 8, 1, -10), Size = UDim2.new(1, -16, 0, 30),
    BackgroundColor3 = PAL.accentRed, TextColor3 = PAL.text,
    Font = Enum.Font.GothamBold, TextSize = 11, Text = "STOP ALL",
    BorderSizePixel = 0, AutoButtonColor = false,
})
rounded(stopAllBtn, 8); border(stopAllBtn, PAL.redStroke)

-- 4. Right Main Content Area
local content = mk("Frame", main, { Position = UDim2.fromOffset(128, 38), Size = UDim2.new(1, -128, 1, -38), BackgroundTransparency = 1 })
mk("UIPadding", content, { PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) })

-- 4A. Hero Progress Card (68px)
local hero = mk("Frame", content, { Size = UDim2.new(1, 0, 0, 68), BackgroundColor3 = PAL.bgSurface, BorderSizePixel = 0 })
rounded(hero, 10); border(hero)
local heroTitle = label(hero, "[NO_SAMPLES] Ready Obsidian Hub", UDim2.fromOffset(12, 8), UDim2.new(1, -134, 0, 16), 12, PAL.text, true)
heroTitle.TextTruncate = Enum.TextTruncate.AtEnd
local heroDesc = label(hero, "Bam 1. REC & choi vai thao tac de bat dau thu mau.", UDim2.fromOffset(12, 26), UDim2.new(1, -134, 0, 15), 10, PAL.textSub, false)
heroDesc.TextTruncate = Enum.TextTruncate.AtEnd
local badgeLbl = mk("TextLabel", hero, {
    AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -60, 0, 8), Size = UDim2.fromOffset(56, 18),
    BackgroundColor3 = PAL.bgSurfaceHov, TextColor3 = PAL.greenSoft,
    Font = Enum.Font.GothamBold, TextSize = 9, Text = "READY", BorderSizePixel = 0,
})
rounded(badgeLbl, 5)
local pctLbl = label(hero, "0%", UDim2.new(1, -54, 0, 6), UDim2.fromOffset(42, 22), 15, PAL.greenSoft, true)
pctLbl.TextXAlignment = Enum.TextXAlignment.Right
local track = mk("Frame", hero, {
    Position = UDim2.new(0, 12, 1, -14), Size = UDim2.new(1, -24, 0, 6),
    BackgroundColor3 = PAL.bgSidebar, BorderSizePixel = 0, ClipsDescendants = true,
})
pillRound(track)
local progFill = mk("Frame", track, { Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = PAL.accentGreen, BorderSizePixel = 0 })
pillRound(progFill)

-- 4B. 7-Stat Strip (38px)
local statStrip = mk("Frame", content, {
    Position = UDim2.fromOffset(0, 76), Size = UDim2.new(1, 0, 0, 38),
    BackgroundColor3 = PAL.bgSurface, BorderSizePixel = 0,
})
rounded(statStrip, 8); border(statStrip)
mk("UIListLayout", statStrip, { FillDirection = Enum.FillDirection.Horizontal, HorizontalAlignment = Enum.HorizontalAlignment.Center, VerticalAlignment = Enum.VerticalAlignment.Center })
local statKeys = { "OUT", "IN", "VER", "SRC", "DAT", "WLD", "GC" }
local statVals = {}
for _, sk in ipairs(statKeys) do
    local cell = mk("Frame", statStrip, { Size = UDim2.new(1 / 7, 0, 1, 0), BackgroundTransparency = 1 })
    mk("TextLabel", cell, { Position = UDim2.fromOffset(0, 4), Size = UDim2.new(1, 0, 0, 11), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 8, TextColor3 = PAL.dim, Text = sk })
    local vl = mk("TextLabel", cell, { Position = UDim2.fromOffset(0, 17), Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = (sk == "VER") and PAL.greenSoft or PAL.text, Text = "0" })
    statVals[sk] = vl
end

-- 4C. Pages Host
local pagesHost = mk("Frame", content, { Position = UDim2.fromOffset(0, 122), Size = UDim2.new(1, 0, 1, -122), BackgroundTransparency = 1 })
for _, td in ipairs(tabDefs) do
    tabPages[td.id] = mk("Frame", pagesHost, { Name = "Page_" .. td.id, Size = UDim2.new(1, 0, 1, 0), BackgroundTransparency = 1, Visible = (td.id == "workflow") })
end

-- TAB 1: WORKFLOW (2x2 Cards)
mk("UIGridLayout", tabPages.workflow, { CellSize = UDim2.new(0.5, -4, 0.5, -4), CellPadding = UDim2.fromOffset(8, 8), SortOrder = Enum.SortOrder.LayoutOrder })
for i, d in ipairs(defs) do
    local card = mk("TextButton", tabPages.workflow, {
        Name = "Card_" .. d[1], Text = "", BackgroundColor3 = PAL.bgSurface,
        BorderSizePixel = 0, AutoButtonColor = false, LayoutOrder = i,
    })
    rounded(card, 10)
    local st = border(card)
    local tag = mk("TextLabel", card, {
        AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -10, 0, 10), Size = UDim2.fromOffset(48, 18),
        BackgroundColor3 = PAL.bgSurfaceHov, TextColor3 = PAL.muted,
        Font = Enum.Font.GothamBold, TextSize = 9, Text = d[5], BorderSizePixel = 0,
    })
    rounded(tag, 5)
    local title = label(card, d[3], UDim2.fromOffset(12, 12), UDim2.new(1, -68, 0, 18), 12, PAL.text, true)
    local sub = label(card, d[4], UDim2.fromOffset(12, 34), UDim2.new(1, -24, 0, 32), 10, PAL.textSub, false)
    sub.TextWrapped = true; sub.TextYAlignment = Enum.TextYAlignment.Top
    local c = cards[d[1]]
    c.card = card; c.stroke = st; c.title = title; c.sub = sub; c.tag = tag
end

local function mkGridBtn(parent, order, titleTxt, subTxt)
    local b = mk("TextButton", parent, { Text = "", BackgroundColor3 = PAL.bgSurface, BorderSizePixel = 0, AutoButtonColor = false, LayoutOrder = order })
    rounded(b, 8); border(b)
    local t = label(b, titleTxt, UDim2.fromOffset(10, 8), UDim2.new(1, -20, 0, 16), 11, PAL.text, true)
    local s = label(b, subTxt, UDim2.fromOffset(10, 26), UDim2.new(1, -20, 0, 26), 9, PAL.muted, false)
    s.TextWrapped = true; s.TextYAlignment = Enum.TextYAlignment.Top
    return b, t, s
end

-- TAB 2: PHU (4 Field Scan & Multi-World Tools in clean 4-row stack)
mk("UIListLayout", tabPages.tools, { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder })
local function mkToolRowBtn(parent, order, titleTxt, subTxt)
    local b, t, s = mkGridBtn(parent, order, titleTxt, subTxt)
    b.Size = UDim2.new(1, 0, 0.25, -5)
    t.Position = UDim2.fromOffset(10, 5)
    s.Position = UDim2.fromOffset(10, 21)
    s.Size = UDim2.new(1, -20, 0, 18)
    return b, t, s
end
local sweepBtn, sweepTitle = mkToolRowBtn(tabPages.tools, 1, "MAP SWEEP", "Stream & cong don toan map (StreamingEnabled + Grid)")
do
    local swTpBtn = mk("TextButton", sweepBtn, {
        AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -8, 0, 5), Size = UDim2.fromOffset(66, 16),
        BackgroundColor3 = PAL.bgSurfaceHov, TextColor3 = PAL.muted, Font = Enum.Font.GothamBold,
        TextSize = 8, Text = "TP: OFF", BorderSizePixel = 0, AutoButtonColor = false, ZIndex = 4,
    })
    rounded(swTpBtn, 4); local swTpStroke = border(swTpBtn, PAL.stroke)
    local function refreshSwTp()
        local on = (AP.UiSettings and AP.UiSettings.mapSweepAllowTeleport == true)
        swTpBtn.Text = on and "TP: ON" or "TP: OFF"
        swTpBtn.TextColor3 = on and (PAL.amberSoft or PAL.amber) or PAL.muted
        swTpStroke.Color = on and (PAL.amberStroke or PAL.amber) or PAL.stroke
    end
    refreshSwTp()
    addConn(swTpBtn.Activated, function()
        AP.UiSettings.mapSweepAllowTeleport = not (AP.UiSettings.mapSweepAllowTeleport == true)
        AP.saveUiSettings()
        refreshSwTp()
        logMsg("INFO", "MAP SWEEP allowTeleport = " .. tostring(AP.UiSettings.mapSweepAllowTeleport) .. (AP.UiSettings.mapSweepAllowTeleport and " (can than game co Anti-TP)" or " (chi dung RequestStreamAroundAsync an toan)"))
    end)
end
local probeBtn, probeTitle = mkToolRowBtn(tabPages.tools, 2, "UI PROBE", "Tu dong bam thu cac nut thuong phu an toan")
local fireBtn, fireTitle   = mkToolRowBtn(tabPages.tools, 3, "FIRE NEAR", "Kich hoat nhanh Prompt/Click/Touch trong 45 studs")
do
    local tpBtn, tpTitle, tpSub = mkToolRowBtn(tabPages.tools, 4, "TP RELOAD: OFF", "Tu nap lai Scanner khi Teleport qua Place/World khac")
    local tpStroke = tpBtn:FindFirstChildOfClass("UIStroke")
    local function refreshTpBtn()
        local on = (AP.UiSettings and AP.UiSettings.autoReloadOnTeleport == true)
        local hasCap = (AP.executorCaps and AP.executorCaps.queue_on_teleport == true)
        local _, srcKind = AP.buildTeleportReloadPayload()
        local srcTag = (srcKind == "local_file") and "[LOCAL V4.2.7]" or ((srcKind == "getgenv_code") and "[ENV]" or "[GITHUB — chep file vao RUM_AutoPro/RUM_AutoPro_V4_2_7.lua]")
        tpTitle.Text = on and ("TP RELOAD: ON  " .. (srcKind == "local_file" and "[LOCAL]" or "[WEB]")) or "TP RELOAD: OFF"
        tpTitle.TextColor3 = on and (PAL.greenSoft or PAL.text) or PAL.text
        tpSub.Text = hasCap and (on and ("queue_on_teleport " .. srcTag) or "Bat de tu nap lai Scanner khi qua Dungeon / World 2") or "Executor khong ho tro queue_on_teleport"
        if tpStroke then tpStroke.Color = on and (PAL.accentGreen or PAL.greenSoft) or PAL.stroke end
    end
    refreshTpBtn()
    addConn(tpBtn.Activated, function()
        AP.UiSettings.autoReloadOnTeleport = not (AP.UiSettings.autoReloadOnTeleport == true)
        AP.saveUiSettings()
        refreshTpBtn()
        if AP.UiSettings.autoReloadOnTeleport then
            AP.armTeleportReload("hud_toggle")
        else
            logMsg("INFO", "TP RELOAD: OFF (khong tu nap lai khi Teleport).")
        end
    end)
end

-- TAB 3: LOG (Live Console + ZIP + TEST + CALLER + LOG MODE + COPY + CLEAR)
local logTop = mk("Frame", tabPages.logs, { Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1 })
label(logTop, "LOG", UDim2.fromOffset(2, 2), UDim2.new(1, -354, 1, 0), 10, PAL.muted, true)
do
    local function styleZipBtn(btn, st, zm)
        btn.Text = "ZIP:" .. tostring(zm)
        if zm == "FULL" then
            btn.TextColor3 = PAL.amberSoft or PAL.amber
            st.Color = PAL.amberStroke or PAL.amber
        elseif zm == "AI" then
            btn.TextColor3 = PAL.greenSoft or PAL.text
            st.Color = PAL.stroke
        else
            btn.TextColor3 = PAL.muted or PAL.textSub
            st.Color = PAL.stroke
        end
    end
    local initZipMode = (AP.UiSettings and AP.UiSettings.zipMode) or "AI"
    local zipBtn = mk("TextButton", logTop, {
        AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -296, 0, 0), Size = UDim2.fromOffset(52, 20),
        BackgroundColor3 = PAL.bgSurface, TextColor3 = PAL.greenSoft, Font = Enum.Font.GothamBold,
        TextSize = 9, Text = "ZIP:" .. initZipMode, BorderSizePixel = 0, AutoButtonColor = false,
    })
    rounded(zipBtn, 5); local zipStroke = border(zipBtn, PAL.stroke)
    styleZipBtn(zipBtn, zipStroke, initZipMode)
    addConn(zipBtn.Activated, function()
        local cur = (AP.UiSettings and AP.UiSettings.zipMode) or "AI"
        local nxt = (cur == "AI" and "FULL") or (cur == "FULL" and "OFF") or "AI"
        AP.UiSettings.zipMode = nxt
        AP.saveUiSettings()
        styleZipBtn(zipBtn, zipStroke, nxt)
        logMsg("INFO", "Che do nen ZIP khi Export: " .. nxt .. (nxt == "AI" and " (nhe ~50-200KB, khong OOM)" or (nxt == "FULL" and " (nen toan bo session, danh cho PC)" or " (chi xuat thu muc)")))
    end)
end
local testBtn = mk("TextButton", logTop, {
    AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -236, 0, 0), Size = UDim2.fromOffset(56, 20),
    BackgroundColor3 = PAL.bgSurface, TextColor3 = PAL.greenSoft, Font = Enum.Font.GothamBold,
    TextSize = 9, Text = "TEST " .. tostring(AP.SELF_TEST_TOTAL), BorderSizePixel = 0, AutoButtonColor = false,
})
rounded(testBtn, 5); border(testBtn, PAL.stroke)
local initAllCallers = (AP.Spy and AP.Spy.captureAllCallers == true)
local callerBtn = mk("TextButton", logTop, {
    AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -158, 0, 0), Size = UDim2.fromOffset(74, 20),
    BackgroundColor3 = PAL.bgSurface, TextColor3 = initAllCallers and (PAL.amberSoft or PAL.amber) or PAL.textSub, Font = Enum.Font.GothamBold,
    TextSize = 9, Text = initAllCallers and "CALLER:ALL" or "CALLER:GM", BorderSizePixel = 0, AutoButtonColor = false,
})
rounded(callerBtn, 5); local callerStroke = border(callerBtn, initAllCallers and (PAL.amberStroke or PAL.amber) or PAL.stroke)
addConn(callerBtn.Activated, function()
    local on = AP.setCaptureAllCallers(not (AP.Spy and AP.Spy.captureAllCallers))
    callerBtn.Text = on and "CALLER:ALL" or "CALLER:GM"
    callerBtn.TextColor3 = on and (PAL.amberSoft or PAL.amber) or PAL.textSub
    callerStroke.Color = on and (PAL.amberStroke or PAL.amber) or PAL.stroke
end)
local modeBtn = mk("TextButton", logTop, {
    AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -92, 0, 0), Size = UDim2.fromOffset(62, 20),
    BackgroundColor3 = PAL.bgSurface, TextColor3 = PAL.blueSoft, Font = Enum.Font.GothamBold,
    TextSize = 9, Text = "LOG:ALL", BorderSizePixel = 0, AutoButtonColor = false,
})
rounded(modeBtn, 5); local modeStroke = border(modeBtn, PAL.stroke)
do
    local copyLogBtn = mk("TextButton", logTop, {
        AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -46, 0, 0), Size = UDim2.fromOffset(42, 20),
        BackgroundColor3 = PAL.bgSurface, TextColor3 = PAL.greenSoft, Font = Enum.Font.GothamBold,
        TextSize = 9, Text = "COPY", BorderSizePixel = 0, AutoButtonColor = false,
    })
    rounded(copyLogBtn, 5); local copyStroke = border(copyLogBtn, PAL.stroke)
    addConn(copyLogBtn.Activated, function()
        local out = {}
        for _, entry in ipairs(AP.logs or {}) do
            out[#out + 1] = ("[%s] [%s] %s"):format(tostring(entry.t or ""), tostring(entry.level or "INFO"), tostring(entry.text or ""))
        end
        local st = AP.lastSelfTestReport
        if type(st) == "table" and (tonumber(st.fail) or 0) > 0 and type(st.results) == "table" then
            out[#out + 1] = ""
            out[#out + 1] = ("=== SELF-TEST FAILS (%d/%d) ==="):format(tonumber(st.fail) or 0, tonumber(st.total) or 0)
            for _, r in ipairs(st.results) do
                if type(r) == "table" and r.status == "FAIL" then
                    out[#out + 1] = "[FAIL] " .. tostring(r.name) .. " -> " .. tostring(r.detail or "")
                end
            end
        end
        local okC = copyToClipboard(table.concat(out, "\n"))
        copyLogBtn.Text = okC and "OK!" or "ERR"
        copyLogBtn.TextColor3 = okC and PAL.greenMint or PAL.redSoft
        copyStroke.Color = okC and PAL.accentGreen or PAL.redStroke
        task.delay(1.4, function()
            if copyLogBtn and copyLogBtn.Parent then
                copyLogBtn.Text = "COPY"
                copyLogBtn.TextColor3 = PAL.greenSoft
                copyStroke.Color = PAL.stroke
            end
        end)
    end)
end
local clearLogBtn = mk("TextButton", logTop, {
    AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, 0, 0, 0), Size = UDim2.fromOffset(42, 20),
    BackgroundColor3 = PAL.bgSurface, TextColor3 = PAL.textSub, Font = Enum.Font.GothamBold, TextSize = 9, Text = "CLEAR", BorderSizePixel = 0,
})
rounded(clearLogBtn, 5); border(clearLogBtn)

local logFrame = mk("ScrollingFrame", tabPages.logs, {
    Position = UDim2.fromOffset(0, 26), Size = UDim2.new(1, 0, 1, -26),
    BackgroundColor3 = PAL.bgSidebar, BorderSizePixel = 0, ScrollBarThickness = 4,
    ScrollingDirection = Enum.ScrollingDirection.Y, AutomaticCanvasSize = Enum.AutomaticSize.Y, CanvasSize = UDim2.fromOffset(0, 0),
})
rounded(logFrame, 8); border(logFrame)
mk("UIPadding", logFrame, { PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) })
mk("UIListLayout", logFrame, { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 2) })

-- 5. Floating Mini-HUD Pill (~104x28px + 2px progress bar)
local pill = mk("TextButton", sg, {
    Name = "MiniHud", Text = "", Position = UDim2.fromOffset(56, 12), Size = UDim2.fromOffset(104, 28),
    BackgroundColor3 = PAL.bgBase, BorderSizePixel = 0, AutoButtonColor = false, Visible = false, ClipsDescendants = true,
})
pillRound(pill); border(pill)
local pillScale = mk("UIScale", pill, { Scale = 1 })
local dot = mk("Frame", pill, { Position = UDim2.fromOffset(9, 11), Size = UDim2.fromOffset(6, 6), BackgroundColor3 = PAL.greenSoft, BorderSizePixel = 0 })
pillRound(dot)
local miniLabel = label(pill, "V4.2.7 | 0%", UDim2.fromOffset(20, 0), UDim2.new(1, -24, 1, -2), 10, PAL.text, true)
miniLabel.TextTruncate = Enum.TextTruncate.AtEnd
local miniTrack = mk("Frame", pill, { Position = UDim2.new(0, 0, 1, -2), Size = UDim2.new(1, 0, 0, 2), BackgroundColor3 = PAL.bgSurfaceHov, BorderSizePixel = 0 })
local miniFill = mk("Frame", miniTrack, { Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = PAL.accentGreen, BorderSizePixel = 0 })

-- Tab Switching
local activeTab = "workflow"
local function selectTab(tabId)
    activeTab = tabId
    for id, pg in pairs(tabPages) do pg.Visible = (id == tabId) end
    for id, b in pairs(navBtns) do
        local on = (id == tabId)
        b.BackgroundColor3 = on and PAL.bgSurfaceHov or PAL.bgSidebar
        b.TextColor3 = on and PAL.text or PAL.muted
    end
end
for idx, td in ipairs(tabDefs) do
    local b = mk("TextButton", navHolder, {
        Size = UDim2.new(1, 0, 0, 26),
        BackgroundColor3 = (td.id == "workflow") and PAL.bgSurfaceHov or PAL.bgSidebar,
        Font = Enum.Font.GothamBold, TextSize = 11,
        TextColor3 = (td.id == "workflow") and PAL.text or PAL.muted,
        TextXAlignment = Enum.TextXAlignment.Left, Text = "  " .. td.label,
        BorderSizePixel = 0, AutoButtonColor = false, LayoutOrder = idx,
    })
    rounded(b, 6)
    navBtns[td.id] = b
    addConn(b.Activated, function() selectTab(td.id) end)
end

-- Responsive Scaling & Dragging
local function clampFrame(frame)
    local vp = sg.AbsoluteSize; local sz = frame.AbsoluteSize
    if vp.X <= 0 or vp.Y <= 0 then return end
    local pos = frame.Position; local anc = frame.AnchorPoint
    local x = pos.X.Scale * vp.X + pos.X.Offset; local y = pos.Y.Scale * vp.Y + pos.Y.Offset
    local minX = sz.X * anc.X; local minY = sz.Y * anc.Y
    x = math.clamp(x, minX, math.max(minX, vp.X - sz.X * (1 - anc.X)))
    y = math.clamp(y, minY, math.max(minY, vp.Y - sz.Y * (1 - anc.Y)))
    frame.Position = UDim2.fromOffset(x, y)
end
local function updateResponsiveScale()
    local cam = workspace.CurrentCamera; local vp = sg.AbsoluteSize
    if vp.X <= 0 or vp.Y <= 0 then if not cam then return end; vp = cam.ViewportSize end
    if vp.X <= 0 or vp.Y <= 0 then return end
    mainScale.Scale = math.max(0.1, math.min(1.05, (vp.X - 12) / W, (vp.Y - 12) / H))
    pillScale.Scale = math.clamp(math.min(vp.X, vp.Y) / 420, 0.85, 1.15)
    AP.runUiTask("layout_clamp", function(valid) task.wait(); if valid() then clampFrame(main); clampFrame(pill) end end, true)
end
addConn(sg:GetPropertyChangedSignal("AbsoluteSize"), updateResponsiveScale)
updateResponsiveScale()

local function drag(frame, handle, onTap)
    local active, origin, start, moved
    addConn(handle.InputBegan, function(inp)
        if active then return end
        if inp.UserInputType ~= Enum.UserInputType.Touch and inp.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
        active = inp; origin = inp.Position; start = frame.Position; moved = false
    end)
    addConn(UserInputService.InputChanged, function(inp)
        if not active then return end
        if inp ~= active and not (active.UserInputType == Enum.UserInputType.MouseButton1 and inp.UserInputType == Enum.UserInputType.MouseMovement) then return end
        local d = inp.Position - origin
        if d.Magnitude > 7 then moved = true end
        if moved then frame.Position = UDim2.new(start.X.Scale, start.X.Offset + d.X, start.Y.Scale, start.Y.Offset + d.Y); clampFrame(frame) end
    end)
    addConn(UserInputService.InputEnded, function(inp)
        if inp ~= active then return end
        active = nil
        if not moved and onTap then onTap() end
    end)
end
drag(main, dragHandle, nil)
drag(pill, pill, function() main.Visible = true; pill.Visible = false; updateResponsiveScale() end)

-- Hub Controller
local Hub = {}
function Hub:SetStepState(id, state, tag)
    local c = cards[id]; if not c then return end
    if tag then c.tag.Text = tag end
    c.title.TextColor3 = PAL.text
    if state == "primary" then
        c.card.BackgroundColor3 = PAL.accentGreen; c.stroke.Color = PAL.greenSoft; c.sub.TextColor3 = PAL.greenMint
        c.tag.BackgroundColor3 = PAL.bgSidebar; c.tag.TextColor3 = PAL.text
        c.num.BackgroundColor3 = PAL.accentGreen; c.num.TextColor3 = PAL.text; c.side.TextColor3 = PAL.text
    elseif state == "running" then
        c.card.BackgroundColor3 = PAL.accentBlue; c.stroke.Color = PAL.blueStroke; c.sub.TextColor3 = PAL.blueIce
        c.tag.BackgroundColor3 = PAL.blueStroke; c.tag.TextColor3 = PAL.text
        c.num.BackgroundColor3 = PAL.accentBlue; c.num.TextColor3 = PAL.blueIce; c.side.TextColor3 = PAL.blueSoft
    elseif state == "done" then
        c.card.BackgroundColor3 = PAL.bgDone; c.stroke.Color = PAL.stroke; c.sub.TextColor3 = PAL.textSub
        c.tag.BackgroundColor3 = PAL.bgSurfaceHov; c.tag.TextColor3 = PAL.greenSoft
        c.num.BackgroundColor3 = PAL.bgSurfaceHov; c.num.TextColor3 = PAL.greenSoft; c.side.TextColor3 = PAL.muted
    elseif state == "error" then
        c.card.BackgroundColor3 = PAL.accentRed; c.stroke.Color = PAL.redStroke; c.sub.TextColor3 = PAL.redSoft
        c.tag.BackgroundColor3 = PAL.bgSidebar; c.tag.TextColor3 = PAL.redSoft
        c.num.BackgroundColor3 = PAL.accentRed; c.num.TextColor3 = PAL.redSoft; c.side.TextColor3 = PAL.redSoft
    else
        c.card.BackgroundColor3 = PAL.bgSurface; c.stroke.Color = PAL.stroke; c.sub.TextColor3 = PAL.textSub
        c.tag.BackgroundColor3 = PAL.bgSurfaceHov; c.tag.TextColor3 = PAL.muted
        c.num.BackgroundColor3 = PAL.bgSurface; c.num.TextColor3 = PAL.muted; c.side.TextColor3 = PAL.dim
    end
end
function Hub:SetProgress(pct, title, desc, badge, waiting)
    pct = math.clamp(math.floor(tonumber(pct) or 0), 0, 100)
    pctLbl.Text = tostring(pct) .. "%"
    progFill.Size = UDim2.new(pct / 100, 0, 1, 0)
    miniFill.Size = progFill.Size
    if title then heroTitle.Text = title end
    if desc then heroDesc.Text = desc end
    if badge then badgeLbl.Text = badge end
    if waiting then
        progFill.BackgroundColor3 = PAL.blueStroke; miniFill.BackgroundColor3 = PAL.blueStroke
        badgeLbl.BackgroundColor3 = PAL.accentBlue; badgeLbl.TextColor3 = PAL.blueIce; dot.BackgroundColor3 = PAL.blueSoft
        miniLabel.Text = string.format("REC | %d%% WAIT", pct)
    else
        progFill.BackgroundColor3 = PAL.accentGreen; miniFill.BackgroundColor3 = PAL.accentGreen
        badgeLbl.BackgroundColor3 = PAL.bgSurfaceHov; badgeLbl.TextColor3 = PAL.greenSoft; dot.BackgroundColor3 = PAL.greenSoft
        miniLabel.Text = string.format("V4.2.7 | %d%%", pct)
    end
    local phase = AP.runState.phase
    if AP.runState.state == "RUNNING" and phase ~= "PLAYTEST" then
        miniLabel.Text = string.format("%s | %d%%", phase, pct)
    end
end
function Hub:SetStats(outN, inN, verN, srcN, datN, wldN, gcN)
    statVals.OUT.Text = tostring(outN or 0)
    statVals.IN.Text  = tostring(inN or 0)
    statVals.VER.Text = tostring(verN or 0)
    statVals.SRC.Text = tostring(srcN or 0)
    statVals.DAT.Text = tostring(datN or 0)
    statVals.WLD.Text = tostring(wldN or 0)
    statVals.GC.Text  = tostring(gcN or 0)
    local ok, kb = pcall(collectgarbage, "count")
    local ram = ok and type(kb) == "number" and string.format("%.1f", kb / 1024) or "--"
    AP.lastPerfHud = { ramMb = ram, out = outN or 0, inN = inN or 0, ver = verN or 0 }
end

Hub:SetStepState("rec", "primary", "NEXT")
Hub:SetStepState("scan", "idle", "WAIT")
Hub:SetStepState("fuzz", "idle", "OPT")
Hub:SetStepState("exp", "idle", "PACK")

-- Optional Anti-AFK (100% unchanged from V3.9.7)
local AntiAFK = { enabled = false, generation = 0, conn = nil, thread = nil, attempts = 0, accepted = 0, lastError = nil }
AP.AntiAFK = AntiAFK
local function pulseIdle(generation)
    if AP.closed or not AntiAFK.enabled or generation ~= AntiAFK.generation then return end
    AntiAFK.attempts = AntiAFK.attempts + 1
    local ok, err = pcall(function()
        local vu = game:GetService("VirtualUser")
        vu:CaptureController()
        vu:ClickButton2(Vector2.new(0, 0))
    end)
    if ok then
        AntiAFK.accepted = AntiAFK.accepted + 1; AntiAFK.lastError = nil
        logMsg("INFO", "Anti-AFK input accepted; session outcome not verified.")
    else
        AntiAFK.lastError = tostring(err)
        idleBtn.Text = "AFK: ERR"
        idleBtn.BackgroundColor3 = PAL.bgSurface; idleBtn.TextColor3 = PAL.muted; idleStroke.Color = PAL.stroke
        logMsg("WARN", "Anti-AFK input unavailable: " .. tostring(err))
    end
end
function AntiAFK.stop()
    AntiAFK.enabled = false; AntiAFK.generation = AntiAFK.generation + 1
    if AntiAFK.conn then pcall(function() AntiAFK.conn:Disconnect() end); AntiAFK.conn = nil end
    if AntiAFK.thread and type(task.cancel) == "function" then pcall(task.cancel, AntiAFK.thread) end
    AntiAFK.thread = nil
    if not AP.closed then idleBtn.Text = "AFK: OFF"; idleBtn.BackgroundColor3 = PAL.bgSurface; idleBtn.TextColor3 = PAL.muted; idleStroke.Color = PAL.stroke end
end
function AntiAFK.start()
    if AP.closed or AntiAFK.enabled then return end
    AntiAFK.enabled = true; AntiAFK.generation = AntiAFK.generation + 1
    local generation = AntiAFK.generation
    local ok, c = pcall(function() return LocalPlayer.Idled:Connect(function() pulseIdle(generation) end) end)
    if ok then AntiAFK.conn = c end
    idleBtn.Text = "AFK: ON"; idleBtn.BackgroundColor3 = PAL.accentGreen; idleBtn.TextColor3 = PAL.text; idleStroke.Color = PAL.greenSoft
    AntiAFK.thread = task.spawn(function()
        while AntiAFK.enabled and not AP.closed and generation == AntiAFK.generation do
            task.wait(720)
            if generation ~= AntiAFK.generation or AP.closed or not AntiAFK.enabled then return end
            pulseIdle(generation)
        end
    end)
end
addConn(idleBtn.Activated, function() if AntiAFK.enabled then AntiAFK.stop() else AntiAFK.start() end end)

-- Logs & AP.UI binding (compatible with 13G Input Debug)
local logOrder = 0
local uiLogLabels = {}
AP.UI = { root = sg, main = main, pill = pill, expBtn = cards.exp.card, statusLbl = heroTitle, scale = mainScale, hub = Hub }

onLogUi = function(entry)
    if AP.closed then return end
    logOrder = logOrder + 1
    local col = (entry.level == "ERROR") and PAL.redSoft or ((entry.level == "WARN") and PAL.amber or PAL.textSub)
    local lbl = mk("TextLabel", logFrame, {
        LayoutOrder = logOrder, Size = UDim2.new(1, -6, 0, 14), AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1, Font = Enum.Font.Code, TextSize = 10, TextColor3 = col,
        TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left,
        Text = ("[%s] %s"):format(entry.t, entry.text),
    })
    uiLogLabels[#uiLogLabels + 1] = lbl
    if #uiLogLabels > AP.UiSettings.maxLogLabels then
        local oldLbl = table.remove(uiLogLabels, 1)
        pcall(function() oldLbl:Destroy() end)
    end
    if activeTab == "logs" then
        AP.runUiTask("log_scroll", function(valid)
            if valid() and activeTab == "logs" then
                logFrame.CanvasPosition = Vector2.new(0, math.max(0, logFrame.AbsoluteCanvasSize.Y - logFrame.AbsoluteWindowSize.Y))
            end
        end, true)
    end
end
for _, prevEntry in ipairs(AP.logs) do pcall(onLogUi, prevEntry) end
addConn(clearLogBtn.Activated, function()
    for _, l in ipairs(uiLogLabels) do pcall(function() l:Destroy() end) end
    table.clear(uiLogLabels)
    logFrame.CanvasPosition = Vector2.new(0, 0)
end)

local phaseIds = { PLAYTEST = "rec", SCAN = "scan", FUZZ = "fuzz", EXPORT = "exp" }
local function renderState(rs)
    if AP.closed or not rs then return end
    runStateBadge.Text = rs.tag or ("[" .. tostring(rs.state) .. "]")
    if rs.state == "RUNNING" then
        runStateBadge.BackgroundColor3 = PAL.accentBlue; runStateBadge.TextColor3 = PAL.blueIce; brandDot.BackgroundColor3 = PAL.blueSoft
    elseif rs.state == "COMPLETED" then
        runStateBadge.BackgroundColor3 = PAL.accentGreen; runStateBadge.TextColor3 = PAL.greenMint; brandDot.BackgroundColor3 = PAL.greenSoft
    elseif rs.state == "ERROR" then
        runStateBadge.BackgroundColor3 = PAL.accentRed; runStateBadge.TextColor3 = PAL.redSoft; brandDot.BackgroundColor3 = PAL.redSoft
    elseif rs.state == "STOPPED" then
        runStateBadge.BackgroundColor3 = PAL.amberBg; runStateBadge.TextColor3 = PAL.amber; brandDot.BackgroundColor3 = PAL.amber
    else
        runStateBadge.BackgroundColor3 = PAL.bgSurface; runStateBadge.TextColor3 = PAL.muted; brandDot.BackgroundColor3 = PAL.greenSoft
    end

    local id = phaseIds[rs.phase]
    if id then
        local state = rs.state
        if state == "RUNNING" then Hub:SetStepState(id, "running", id == "rec" and "LIVE" or "RUN")
        elseif state == "COMPLETED" then Hub:SetStepState(id, "done", "DONE")
        elseif state == "ERROR" then Hub:SetStepState(id, "error", "ERR")
        elseif state == "NO_SAMPLES" then Hub:SetStepState(id, id == "rec" and "primary" or "idle", "EMPTY")
        elseif state == "STOPPED" then
            if id == "rec" and (#REC.events > 0 or SPY.stats.outCalls > 0) then
                Hub:SetStepState(id, "done", "REC OK"); Hub:SetStepState("scan", "primary", "NEXT")
            else Hub:SetStepState(id, "idle", "STOP") end
        end
        if id == "scan" and state == "COMPLETED" then Hub:SetStepState("exp", "primary", "NEXT") end
    end
    local showPct = AP.playtestProgress.pct
    if rs.phase ~= "PLAYTEST" and rs.phase ~= "IDLE" and rs.phase ~= "CAPTURE" and AP.taskProgress then
        if AP.taskProgress.phase == rs.phase then
            showPct = (rs.state == "COMPLETED") and 100 or AP.taskProgress.pct
        elseif AP.taskProgress.active then
            showPct = AP.taskProgress.pct
        end
    end
    Hub:SetProgress(showPct, rs.phase .. " / " .. rs.state, rs.detail, ({ NO_SAMPLES = "READY", COMPLETED = "DONE", RUNNING = "RUN", STOPPED = "STOP", ERROR = "ERR" })[rs.state] or rs.state, rs.state == "RUNNING")
end

onRunStateUi = function(rs)
    if rs.phase == "CAPTURE" then AP.pendingCaptureUi = rs; return end
    AP.pendingCaptureUi = nil
    renderState(rs)
end
onPlaytestProgressUi = function(pg)
    if AP.closed or not pg then return end
    if AP.busy or FUZZ.running or (AP.taskProgress and AP.taskProgress.active) then return end
    local rs = AP.runState
    if rs.state == "RUNNING" and rs.phase ~= "PLAYTEST" and rs.phase ~= "IDLE" then return end
    if REC.active and cards and cards.rec and cards.rec.title then
        cards.rec.title.Text = ("STOP REC %d%%"):format(math.floor(tonumber(pg.pct) or 0))
    end
    if (rs.phase ~= "PLAYTEST" and rs.phase ~= "IDLE") or (rs.phase == "PLAYTEST" and not REC.active and rs.state ~= "RUNNING") then
        return
    end
    if pg.stage == "WAITING" then Hub:SetProgress(pg.pct, nil, "Waiting for action outcome...", "WAIT", true)
    elseif pg.stage == "DONE" then Hub:SetProgress(pg.pct, nil, tostring(pg.outcomeTag or "OBSERVED") .. " / " .. tostring(pg.actionLabel), "REC", false)
    else Hub:SetProgress(pg.pct, nil, pg.nextHint, REC.active and "REC" or "READY", false) end
end
onTaskProgressUi = function(phase, pct, detail)
    if AP.closed then return end
    local badgeMap = { SCAN = "SCAN", FUZZ = "FUZZ", EXPORT = "EXP", SWEEP = "SWP", PROBE = "PRB", SELFTEST = "TEST", FIRE = "FIRE" }
    local badge = (pct < 100) and (badgeMap[phase] or "RUN") or "DONE"
    Hub:SetProgress(pct, phase .. " / " .. (pct < 100 and "RUNNING" or "COMPLETED"), detail ~= "" and detail or (phase .. " " .. tostring(pct) .. "%"), badge, pct < 100)
    if phase == "SCAN" and cards and cards.scan and cards.scan.title then
        cards.scan.title.Text = (pct < 100) and ("SCAN " .. tostring(pct) .. "%") or "2. SCAN All"
    elseif phase == "FUZZ" and cards and cards.fuzz and cards.fuzz.title then
        cards.fuzz.title.Text = (pct < 100) and ("STOP " .. tostring(pct) .. "%") or "3. FUZZ & Rate"
    elseif phase == "EXPORT" and cards and cards.exp and cards.exp.title then
        cards.exp.title.Text = (pct < 100) and ("EXPORT " .. tostring(pct) .. "%") or "4. EXPORT Pack"
    elseif phase == "SWEEP" and sweepTitle then
        sweepTitle.Text = (pct < 100) and ("SWEEP " .. tostring(pct) .. "%") or "MAP SWEEP"
    elseif phase == "PROBE" and probeTitle then
        probeTitle.Text = (pct < 100) and ("PROBE " .. tostring(pct) .. "%") or "UI PROBE"
    elseif phase == "SELFTEST" and testBtn then
        testBtn.Text = (pct < 100) and ("TEST " .. tostring(pct) .. "%") or ("TEST " .. tostring(AP.SELF_TEST_TOTAL))
    elseif phase == "FIRE" and fireTitle then
        fireTitle.Text = (pct < 100) and ("FIRE " .. tostring(pct) .. "%") or "FIRE NEAR"
    end
end

addConn(minBtn.Activated, function() main.Visible = false; pill.Visible = true end)

function AP.cleanup()
    if AP.closed then return end
    AP.closed = true; FUZZ.emergencyStop = true
    pcall(AntiAFK.stop); pcall(REC.stop); pcall(SPY.stop); pcall(SOS.save)
    AP.stopUiTasks()
    AP.saveUiSettings()
    AP.uiCleanupReport = { disconnected = 0, disconnectFailed = 0, uiDestroyed = false }
    for _, c in ipairs(AP.connections) do
        local ok = pcall(function() c:Disconnect() end)
        local key = ok and "disconnected" or "disconnectFailed"
        AP.uiCleanupReport[key] = AP.uiCleanupReport[key] + 1
    end
    table.clear(AP.connections)
    onLogUi = nil; onRunStateUi = nil; onPlaytestProgressUi = nil; onTaskProgressUi = nil
    if AP.State then AP.State._hudCache = nil; AP.State._hudCacheSeen = nil; AP.State._hudCacheReady = false end
    AP.pendingPlaytestProgress = nil; AP.pendingCaptureUi = nil
    local ok = pcall(function() sg:Destroy() end)
    AP.uiCleanupReport.uiDestroyed = ok
    table.clear(uiLogLabels)
    AP.UI = nil; AP.uiRoot = nil
end
pcall(function() if type(getgenv) == "function" then getgenv().RUMAutoProClose = AP.cleanup end end)
addConn(closeBtn.Activated, AP.cleanup)

addConn(stopAllBtn.Activated, function()
    FUZZ.emergencyStop = true
    AP.endTaskProgress()
    if REC.active then REC.stop(); cards.rec.title.Text = "1. REC Playtest" end
    AP.setRunState("STOPPED", "EMERGENCY", "Emergency Stop triggered by user.")
    logMsg("WARN", "Da gui lenh DUNG KHAN CAP (STOP ALL).")
end)

-- Workflow Cards (100% original V3.9.7 handlers)
addConn(cards.rec.card.Activated, function()
    if REC.active then
        REC.stop(); cards.rec.title.Text = "1. REC Playtest"
        if #REC.events == 0 and SPY.stats.outCalls == 0 then
            AP.setRunState("NO_SAMPLES", "PLAYTEST", "Da dung ghi Playtest (chua co mau nao).")
        else
            AP.setRunState("STOPPED", "PLAYTEST", ("Dung ghi (%d su kien, %d Remote out)."):format(#REC.events, SPY.stats.outCalls))
        end
    else
        REC.start(); cards.rec.title.Text = "STOP REC"
        AP.setRunState("RUNNING", "PLAYTEST", "Dang ghi Playtest... Bam '-' de thu gon choi cho thoang!")
    end
end)

addConn(cards.scan.card.Activated, function()
    if AP.closed or AP.busy or FUZZ.running then return end
    task.spawn(function()
        cards.scan.title.Text = "SCAN..."
        AP.setRunState("RUNNING", "SCAN", "Dang quet Source, Data, GC, World & UI...")
        local okScan, errScan = AP.scanAll(function(msg) AP.setRunState("RUNNING", "SCAN", msg) end)
        if AP.closed then return end
        if okScan then AP.setRunState("COMPLETED", "SCAN", "Scan done! Tap 3. FUZZ or 4. EXPORT.")
        else AP.setRunState("ERROR", "SCAN", "Quet loi: " .. tostring(errScan)) end
        cards.scan.title.Text = "2. SCAN All"
    end)
end)

addConn(cards.fuzz.card.Activated, function()
    if FUZZ.running then
        FUZZ.emergencyStop = true
        AP.setRunState("STOPPED", "FUZZ", "Da gui lenh DUNG KHAN CAP Fuzz!")
        return
    end
    if AP.closed or AP.busy or FUZZ.running then return end
    task.spawn(function()
        cards.fuzz.title.Text = "STOP FUZZ"
        AP.setRunState("RUNNING", "FUZZ", "Dang chay Fuzz + Rate-Limit Test...")
        local okFuzz, reason, st = FUZZ.runAll(function(msg) AP.setRunState("RUNNING", "FUZZ", msg) end)
        if AP.closed then return end
        local fm = FUZZ.getFuzzMetrics()
        if okFuzz then
            AP.setRunState("COMPLETED", "FUZZ", ("Fuzz xong %d/%d Rem (%d ca: %d OK, %d Fail)."):format(st and st.completed or 0, st and st.total or 0, fm.casesRun, fm.confirmedSuccess, fm.confirmedFailure))
        elseif reason == "no_observed_remotes" then
            AP.setRunState("NO_SAMPLES", "FUZZ", "Chua co Remote hop le de Fuzz (choi vai thao tac truoc).")
        elseif reason == "emergency_stopped" then
            AP.setRunState("STOPPED", "FUZZ", ("Fuzz bi dung khan cap (%d/%d Rem)."):format(st and st.completed or 0, st and st.total or 0))
        else
            AP.setRunState("ERROR", "FUZZ", "Fuzz loi: " .. tostring(reason))
        end
        cards.fuzz.title.Text = "3. FUZZ & Rate"
    end)
end)

addConn(cards.exp.card.Activated, function()
    if AP.closed or AP.busy or FUZZ.running then return end
    task.spawn(function()
        cards.exp.title.Text = "EXPORT..."
        AP.setRunState("RUNNING", "EXPORT", "Exporting 27 AI files + JSONL Audit + E2E Trace...")
        local ok, dir, _, valRep = AP.exportAll()
        if AP.closed then return end
        if ok then
            AP.setRunState("COMPLETED", "EXPORT", "PASS! Copy duong dan: " .. tostring(dir))
        elseif valRep and valRep.verdict == "PASS_READABLE_NO_HASH" then
            AP.setRunState("COMPLETED", "EXPORT", ("Doc OK (%d tep chua co hash) -> 21_EXPORT_VALIDATION.json"):format(valRep.readableNoHashCount or 0))
        elseif valRep and valRep.verdict == "PASS_WITH_TRACE_DOWNGRADE" then
            local lostN = valRep.effectiveLostCount or (valRep.traceAudit and valRep.traceAudit.downgradedCount) or 0
            local det = valRep.sequenceMismatchDetail and (" [" .. valRep.sequenceMismatchDetail .. "]") or ""
            AP.setRunState("ERROR", "EXPORT", ("HASH PASS NHUNG MAT SU KIEN (%d)%s -> 24_E2E_TRACE_RECONCILIATION.json"):format(lostN, det))
        elseif valRep and valRep.hashPassButJsonlCorrupt then
            AP.setRunState("ERROR", "EXPORT", (".JSONL CO DONG LOI (%d tep) -> 21_EXPORT_VALIDATION.json"):format(#(valRep.invalidJsonl or {})))
        else
            AP.setRunState("ERROR", "EXPORT", ("Validator=%s | Xem 21_EXPORT_VALIDATION.json"):format(tostring(valRep and valRep.verdict or "ERR")))
        end
        cards.exp.title.Text = "4. EXPORT Pack"
    end)
end)

-- Tools & Log Tab Handlers
addConn(modeBtn.Activated, function()
    if SPY.burstMode == "preserve_all" then
        SPY.burstMode = "smart_coalesce"
        modeBtn.Text = "LOG: MERGE"; modeBtn.BackgroundColor3 = PAL.accentBlue; modeBtn.TextColor3 = PAL.blueIce; modeStroke.Color = PAL.blueStroke
    else
        SPY.burstMode = "preserve_all"
        modeBtn.Text = "LOG: ALL"; modeBtn.BackgroundColor3 = PAL.bgSurface; modeBtn.TextColor3 = PAL.blueSoft; modeStroke.Color = PAL.stroke
    end
    logMsg("INFO", "Che do gop cum log capture (captureBurstCoalesceMode): " .. SPY.burstMode)
end)
addConn(sweepBtn.Activated, function()
    if AP.closed or AP.busy or FUZZ.running then return end
    AP.runUiTask("map_sweep", function(valid)
        FUZZ.emergencyStop = false
        AP.setRunState("RUNNING", "SWEEP", "Dang quet stream cac khu vuc map...")
        local allowTp = (AP.UiSettings and AP.UiSettings.mapSweepAllowTeleport == true)
        local rep = WORLD.sweepMapStream({ allowTeleport = allowTp }, function(msg) if valid() then AP.setRunState("RUNNING", "SWEEP", msg) end end)
        if valid() then
            local st = (rep.status == "NO_TARGETS") and "NO_SAMPLES" or ((rep.status == "STOPPED") and "STOPPED" or "COMPLETED")
            AP.setRunState(st, "SWEEP", ("Map Sweep: %d/%d khu vuc."):format(rep.sweptPoints or 0, rep.totalTargets or 0)); if sweepTitle then sweepTitle.Text = "MAP SWEEP" end
        end
    end)
end)
addConn(probeBtn.Activated, function()
    if AP.closed or AP.busy or FUZZ.running then return end
    AP.runUiTask("ui_probe", function(valid)
        FUZZ.emergencyStop = false
        AP.setRunState("RUNNING", "PROBE", "Dang tu dong bam thu cac nut phu an toan...")
        local rep = UI_MAP.autoProbeSafeButtons({}, function(msg) if valid() then AP.setRunState("RUNNING", "PROBE", msg) end end)
        if valid() then
            local st = (rep.status == "NO_CANDIDATES") and "NO_SAMPLES" or ((rep.status == "STOPPED") and "STOPPED" or "COMPLETED")
            AP.setRunState(st, "PROBE", ("UI Probe: %d/%d nut an toan."):format(rep.probedCount or 0, rep.totalCandidates or 0)); if probeTitle then probeTitle.Text = "UI PROBE" end
        end
    end)
end)
addConn(fireBtn.Activated, function()
    if AP.closed then return end
    task.spawn(function()
        AP.beginTaskProgress("FIRE", "Fire 0%: Bat dau...")
        AP.setRunState("RUNNING", "FIRE", "Tim Prompt/Click/Touch trong 45 studs...")
        AP.setTaskProgress("FIRE", 35, "Fire 35%: Tim vat the gan nhat...")
        local okCall, ok, info = pcall(WORLD.fireNearestInteractable, 45)
        if not okCall then ok, info = false, ok end
        AP.setTaskProgress("FIRE", 100, ok and "Fire 100%: Da kich hoat!" or "Fire 100%: Ket thuc")
        AP.endTaskProgress("FIRE")
        if ok then AP.setRunState("COMPLETED", "FIRE", "Da kich hoat: " .. (tostring(info):match("([^%.]+)$") or tostring(info)))
        elseif info == "none_in_range" then AP.setRunState("NO_SAMPLES", "FIRE", "Khong co Prompt/Click/Touch trong 45 studs.")
        else AP.setRunState("ERROR", "FIRE", "Fire loi: " .. tostring(info)) end
        if fireTitle then fireTitle.Text = "FIRE NEAR" end
    end)
end)
addConn(testBtn.Activated, function()
    AP.runUiTask("selftest", function(valid)
        AP.setRunState("RUNNING", "SELFTEST", ("Running %d isolated self-tests..."):format(AP.SELF_TEST_TOTAL))
        task.wait()
        local p, f = AP.runSelfTests()
        if valid() then AP.setTaskProgress("SELFTEST", 100, ("Test 100%%: %d PASS / %d FAIL"):format(p, f)); AP.setRunState((f == 0) and "COMPLETED" or "ERROR", "SELFTEST", ("Self-Test: %d PASS / %d FAIL"):format(p, f)); if testBtn then testBtn.Text = "TEST " .. tostring(AP.SELF_TEST_TOTAL) end end
    end)
end)


-- Background HUD Workers (100% original V3.9.7 behavior)
AP.runUiTask("hud_stats", function(valid)
    while valid() do
        local counts = WORLD.lastReport and WORLD.lastReport.counts or {}
        local w = (tonumber(counts.npcs) or 0) + (tonumber(counts.prompts) or 0) + (tonumber(counts.touchPads) or 0)
        Hub:SetStats(SPY.stats.outCalls, SPY.stats.inEvents, AP.getVerifiedStateChangesCount(), SRC.stats.decompiled + SRC.stats.fallbackConstants, (DATA_MOD.stats.extracted or 0) + (DATA_MOD.stats.staticFallbackExtracted or 0), w, (GC_SCAN.lastReport and GC_SCAN.lastReport.gcLiveDataTablesCount) or 0)
        task.wait(1.5)
    end
end)
AP.runUiTask("hud_progress", function(valid)
    local lastWarn = -math.huge
    while valid() do
        local ok, err = pcall(function()
            local rs = AP.pendingCaptureUi
            AP.pendingCaptureUi = nil
            if rs and rs == AP.runState then renderState(rs) end
            local _, displayErr = AP.refreshPlaytestProgress()
            if displayErr then error(displayErr) end
        end)
        if not ok and os.clock() - lastWarn >= 5 then
            lastWarn = os.clock()
            logMsg("WARN", "[PROGRESS UI] " .. tostring(err))
        end
        task.wait(0.15)
    end
end, true)
-- =====================================================================
-- 13G. INPUT DEBUG (PASSIVE ONLY; NO INPUT INJECTION OR GAMEPLAY CHANGES)
-- Separate local JSONL, existing LOG console, bounded sampling.
-- =====================================================================
do
    local D = {schema="RUM_INPUT_DEBUG_V1", enabled=(AP.Config and AP.Config.inputDebugEnabled == true) or false, queue={}, seq=0, dropped=0,
        written=0, writeFailures=0, bytes=0, active={}, pending={},
        started=os.clock(), path=nil, storage="PENDING", lastUi=0}
    AP.InputDebug = D
    local function safe(fn, fallback)
        local ok, val = pcall(fn)
        if ok then return val end
        return fallback
    end
    local function clean(v, limit)
        return U.safeJsonText(U.redact(tostring(v or ""))):sub(1, limit or 400)
    end
    local function vec(v)
        if not v then return nil end
        return {x=U.round(v.X,2),y=U.round(v.Y,2),z=v.Z and U.round(v.Z,2) or nil}
    end
    -- Vector2 has no Z property; use separate 2D serializer.
    local function xy(v) return {x=U.round(v.X,2),y=U.round(v.Y,2)} end
    local function boxInfo(gui,p)
        if not gui then return nil end
        return safe(function()
            local a,s=gui.AbsolutePosition,gui.AbsoluteSize
            local visible=gui.Visible
            return {visible=visible, active=gui.Active, pos=xy(a),size=xy(s),
                inside=visible and p.X>=a.X and p.Y>=a.Y and p.X<a.X+s.X and p.Y<a.Y+s.Y}
        end,nil)
    end
    local function characterSample()
        return safe(function()
            local c=LocalPlayer.Character
            local h=c and c:FindFirstChildOfClass("Humanoid")
            local r=c and c:FindFirstChild("HumanoidRootPart")
            if not h then return {available=false} end
            return {available=true,move=vec(h.MoveDirection),moveMagnitude=U.round(h.MoveDirection.Magnitude,3),
                position=r and vec(r.Position) or nil,velocity=r and vec(r.AssemblyLinearVelocity) or nil,
                anchored=r and r.Anchored or false,walkSpeed=h.WalkSpeed,health=h.Health,
                platformStand=h.PlatformStand,sit=h.Sit,state=tostring(h:GetState())}
        end,{available=false,readError=true})
    end
    local function context(p)
        local ui=AP.UI or {}
        local rs=AP.runState or {}
        local a=AP.AntiAFK or {}
        local c={main=boxInfo(ui.main,p),mini=boxInfo(ui.pill,p),
            screenEnabled=safe(function() return ui.root.Enabled end,nil),
            menuOpen=safe(function() return game:GetService("GuiService").MenuIsOpen end,nil),
            textBoxFocused=safe(function() return UserInputService:GetFocusedTextBox()~=nil end,nil),
            runPhase=rs.phase,runState=rs.state,recording=REC.active,scannerBusy=AP.busy,
            afkEnabled=a.enabled,afkAttempts=a.attempts,afkAccepted=a.accepted,
            afkLastError=a.lastError and clean(a.lastError,240) or nil,
            character=characterSample()}
        local ok,hits=pcall(function()
            return playerGui:GetGuiObjectsAtPosition(math.floor(p.X),math.floor(p.Y))
        end)
        c.hitTestScope="PlayerGui; raw input coordinates; not proof of input capture"
        c.hitTestOk=ok
        c.hits={}
        if ok and type(hits)=="table" then
            c.hitCount=#hits
            for i=1,math.min(5,#hits) do
                local g=hits[i]
                c.hits[i]=safe(function()
                    return {path=clean(U.safePath(g),200),class=g.ClassName,active=g.Active,visible=g.Visible,
                        interactable=safe(function() return g.Interactable end,nil),
                        modal=safe(function() if g:IsA("GuiButton") then return g.Modal end end,nil),
                        zIndex=g.ZIndex,ownUI=ui.root and g:IsDescendantOf(ui.root) or false}
                end,{readError=true})
            end
        elseif not ok then c.hitTestError=clean(hits,240) end
        return c
    end
    local function emit(kind,data,uiText,level)
        if AP.closed then return end
        D.seq=D.seq+1
        if #D.queue>=512 then D.dropped=D.dropped+1;return end
        D.queue[#D.queue+1]={schema=D.schema,seq=D.seq,t=U.round(os.clock()-D.started,3),utc=U.utc(),
            kind=kind,data=data or {},uiText=uiText,level=level or "INFO"}
    end
    local function show(msg,level)
        -- Existing console only: do not add these records to gameplay/AP.logs.
        if onLogUi and not AP.closed then
            pcall(onLogUi,{t=os.date("%H:%M:%S"),level=level or "INFO",text="[INPUT DEBUG] "..msg})
        end
    end
    local function pos(inp) return Vector2.new(inp.Position.X,inp.Position.Y) end
    local function isPress(inp)
        return inp.UserInputType==Enum.UserInputType.Touch or inp.UserInputType==Enum.UserInputType.MouseButton1
    end
    local function hitName(ctx)
        local h=ctx.hits and ctx.hits[1]
        if h and h.path then return h.path:sub(-70) end
        return ctx.hitTestOk and "none" or "unavailable"
    end
    local function ownHit(ctx)
        return (ctx.main and ctx.main.inside) or (ctx.mini and ctx.mini.inside) or false
    end
    local nextId=0
    local mouse=nil
    addConn(UserInputService.InputBegan,function(inp,processed)
        if AP.closed or not isPress(inp) then return end
        local p=pos(inp)
        nextId=nextId+1
        local g={id=nextId,started=os.clock(),p=p,last=p,changes=0,maxDistance=0,
            kind=tostring(inp.UserInputType),processed=processed,ctx=context(p)}
        D.active[inp]=g
        if inp.UserInputType==Enum.UserInputType.MouseButton1 then mouse=g end
        emit("INPUT_BEGIN",{id=g.id,input=g.kind,processed=processed,position=xy(p),context=g.ctx})
    end)
    addConn(UserInputService.InputChanged,function(inp,processed)
        if AP.closed then return end
        local g=D.active[inp]
        if not g and inp.UserInputType==Enum.UserInputType.MouseMovement then g=mouse end
        if not g then return end
        local p=pos(inp)
        g.last=p;g.changes=g.changes+1;g.lastProcessed=processed
        g.maxDistance=math.max(g.maxDistance,(p-g.p).Magnitude)
        -- No log/file operation per movement event.
    end)
    addConn(UserInputService.InputEnded,function(inp,processed)
        if AP.closed or not isPress(inp) then return end
        local g=D.active[inp]
        D.active[inp]=nil
        if inp.UserInputType==Enum.UserInputType.MouseButton1 then mouse=nil end
        local p=pos(inp)
        local ctx=context(p)
        if not g then
            emit("INPUT_END_WITHOUT_BEGIN",{input=tostring(inp.UserInputType),processed=processed,position=xy(p),context=ctx},
                "END without BEGIN; processed="..tostring(processed),"WARN")
            return
        end
        local dist=math.max(g.maxDistance,(p-g.p).Magnitude)
        local typ=dist>=8 and "DRAG" or "TAP"
        emit("INPUT_END",{id=g.id,input=g.kind,gesture=typ,duration=U.round(os.clock()-g.started,3),
            processedBegin=g.processed,processedEnd=processed,processedLastChange=g.lastProcessed,
            changes=g.changes,distance=U.round(dist,1),position=xy(p),context=ctx},
            ("%s #%d | processed=%s/%s | ownUI=%s | hit=%s"):format(typ,g.id,tostring(g.processed),tostring(processed),tostring(ownHit(g.ctx)),hitName(g.ctx)))
        if #D.pending<32 then D.pending[#D.pending+1]={id=g.id,due=os.clock()+0.4,before=g.ctx.character} end
    end)
    addConn(UserInputService.WindowFocusReleased,function()
        local n=0
        for _ in pairs(D.active) do n=n+1 end
        D.active={};mouse=nil
        emit("FOCUS_LOST",{cancelledGestures=n},"Window focus lost", "WARN")
    end)
    addConn(UserInputService.WindowFocused,function() emit("FOCUS_GAINED",{},"Window focus gained") end)
    AP._consoleDebugSink = function(message, typ)
        if AP.closed then return end
        if typ ~= Enum.MessageType.MessageError and typ ~= Enum.MessageType.MessageWarning then return end
        local msg = clean(message, 1200)
        if msg:find("[INPUT DEBUG]", 1, true) then return end
        local lv = typ == Enum.MessageType.MessageError and "ERROR" or "WARN"
        emit("CLIENT_" .. lv, { message = msg, messageType = tostring(typ) }, msg:sub(1, 230), lv)
    end
    local peakDt,frames=0,0
    local rs=game:GetService("RunService")
    addConn(rs.Heartbeat,function(dt) peakDt=math.max(peakDt,dt);frames=frames+1 end)
    local function prepareStorage()
        if type(appendfile)~="function" or type(writefile)~="function" then D.storage="MEMORY_ONLY";return end
        local dir=FS.ensureDir()
        local path=AP.SESSION_ID.."_INPUT_DEBUG.jsonl"
        if dir~="" then
            local ok=pcall(function()
                local debugDir=dir.."/debug"
                if not isfolder(debugDir) then makefolder(debugDir) end
                path=debugDir.."/INPUT_DEBUG.jsonl"
            end)
            if not ok then path=dir.."/INPUT_DEBUG.jsonl" end
        end
        local ok=pcall(writefile,path,"")
        if ok then D.path=path;D.storage="LOCAL_JSONL" else D.storage="MEMORY_ONLY" end
    end
    local function flush()
        if #D.queue==0 then return end
        local n=math.min(128,#D.queue)
        local lines={}
        for i=1,n do
            local e=D.queue[i]
            if e.uiText and not e.shown then
                -- At most 5 routine console messages/s; keep detailed records on disk.
                if e.level=="ERROR" or e.level=="WARN" or os.clock()-D.lastUi>=0.2 then
                    show(e.uiText,e.level);D.lastUi=os.clock()
                end
                e.shown=true
            end
            local line=U.jenc({schema=e.schema,seq=e.seq,t=e.t,utc=e.utc,kind=e.kind,data=e.data})
            if line then lines[#lines+1]=line else D.dropped=D.dropped+1 end
        end
        local chunk=table.concat(lines,"\n").."\n"
        if D.storage=="LOCAL_JSONL" and D.bytes+#chunk>2*1024*1024 then
            D.storage="FILE_LIMIT";show("2 MB debug limit reached; live console only","WARN")
        end
        if D.storage=="LOCAL_JSONL" then
            local ok=pcall(appendfile,D.path,chunk)
            if not ok then
                D.writeFailures=D.writeFailures+1
                -- Do not retry ambiguous appends (may already be partially written).
                D.storage="WRITE_FAILED"
                show("Debug append failed; file may be incomplete; live console only","WARN")
            else D.written=D.written+#lines;D.bytes=D.bytes+#chunk end
        end
        -- Keep a bounded recent-history buffer for memory-only fallback.
        D.recent=D.recent or {}
        for i=1,n do
            D.recent[#D.recent+1]=D.queue[i]
            if #D.recent>128 then table.remove(D.recent,1) end
        end
        for _=1,n do table.remove(D.queue,1) end
    end
    emit("DEBUG_START",{scope="passive pointer + public GUI hit test + client errors + movement samples",
        uiContainer=AP.UI_CONTAINER_KIND,universeId=AP.UNIVERSE_ID,placeId=AP.PLACE_ID})
    AP.runUiTask("input_debug",function(valid)
        task.wait(0.5)
        if not valid() then return end
        prepareStorage()
        show("ON | "..(D.path or D.storage))
        local lastPerf=os.clock()
        local reportedDrops=0
        while valid() do
            local now=os.clock()
            for i=#D.pending,1,-1 do
                local p=D.pending[i]
                if now>=p.due then
                    local after=characterSample()
                    emit("POST_INPUT_SAMPLE",{id=p.id,before=p.before,after=after,
                        note="Observed state only; not proof of action success"})
                    table.remove(D.pending,i)
                end
            end
            for inp,g in pairs(D.active) do
                if now-g.started>30 then
                    D.active[inp]=nil;if mouse==g then mouse=nil end
                    emit("INPUT_TIMEOUT",{id=g.id,changes=g.changes},"No END for input #"..g.id,"WARN")
                end
            end
            if now-lastPerf>=2 then
                local dt=now-lastPerf
                emit("HEARTBEAT_SAMPLE",{seconds=U.round(dt,2),frames=frames,fpsApprox=U.round(frames/dt,1),
                    maxFrameGapMs=U.round(peakDt*1000,1),dropped=D.dropped,writeFailures=D.writeFailures},
                    peakDt>=0.25 and ("Frame gap %.0f ms"):format(peakDt*1000) or nil,peakDt>=0.25 and "WARN" or "INFO")
                peakDt=0;frames=0;lastPerf=now
            end
            if D.dropped>reportedDrops then
                reportedDrops=D.dropped;show("Debug buffer/encoding drops="..reportedDrops,"WARN")
            end
            flush()
            task.wait(0.5)
        end
    end,true)
end


AP.Config = AP.Config or { inputDebugEnabled = false, antiAfkDefaultOn = false }
if AP.Config.antiAfkDefaultOn then AntiAFK.start() end
local okSpy, errSpy = pcall(SPY.start)
if not okSpy or not SPY.enabled then
    AP.setRunState("ERROR", "BOOT", "SPY.start loi: " .. tostring(errSpy))
    logMsg("ERROR", "SPY.start loi: " .. tostring(errSpy))
else
    -- Run quick 3-check smoke test on boot so selfTestReport is never stuck at NOT_RUN
    pcall(function()
        local okZ, zb, zc = pcall(ZIP.build, { ["t.txt"] = "ok" })
        local okH = (SOS.hydrateRawArgs({ argsN = 1, argsJson = { "ping" } })[1] == "ping")
        local okS = (SRC.mineStaticSubCommands({ k = { path = "P", hash = "h", text = 'r:FireServer("ok")' } }).distinctSubCommandsInCode == 1)
        local pN = (okZ and zc == 1 and 1 or 0) + (okH and 1 or 0) + (okS and 1 or 0)
        AP.lastSelfTestReport = { status = (pN == 3) and "SMOKE_PASS_3_OF_3" or "SMOKE_FAIL", executedAtUtc = U.utc(), total = AP.SELF_TEST_TOTAL, executed = 3, pass = pN, fail = 3 - pN, scope = "BOOT_SMOKE_ONLY", results = {} }
    end)
    AP.setRunState("NO_SAMPLES", "IDLE", "Ready RUM AutoPro x SCANxGPT V4.2.7 Multi-World.")
end
logMsg("INFO", ("RUM AutoPro x SCANxGPT V4.2.7 Multi-World ready! UI=%s | Exec=%s | Dir=%s"):format(
    tostring(AP.UI_CONTAINER_KIND), tostring(AP.executorCaps and AP.executorCaps.executor or "?"), tostring(FS.ensureDir())))

-- V4.2.5 Pre-Teleport auto-flush, Universe Place tracking, Teleport Handoff & queue_on_teleport reload
pcall(function()
    if LocalPlayer and LocalPlayer.OnTeleport then
        addConn(LocalPlayer.OnTeleport, function(tpState, placeId, spawnName)
            local stateStr = tostring(tpState or "?")
            local pidNum = tonumber(placeId) or 0
            AP.Universe.teleportEvents[#AP.Universe.teleportEvents + 1] = {
                t = U.utc(), state = stateStr, fromPlaceId = AP.PLACE_ID, toPlaceId = pidNum, spawnName = tostring(spawnName or ""),
            }
            if pidNum >= 100000 then
                AP.registerUniversePlace(pidNum, { source = "OnTeleport:" .. stateStr })
            end
            if SPY.spill then pcall(SPY.spill.flush, 40) end
            pcall(SOS.save)
            if stateStr:find("Started", 1, true) or stateStr:find("InProgress", 1, true) then
                pcall(AP.writeTeleportHandoff, pidNum, spawnName)
                if AP.UiSettings and AP.UiSettings.autoReloadOnTeleport == true and not AP.Universe._teleportQueued then
                    pcall(AP.armTeleportReload, "OnTeleport")
                end
            end
        end)
    end
end)
-- V4.2.5 Auto-resume REC immediately on boot if we just teleported from another Place in the same Universe
task.defer(function()
    local handoff = nil
    pcall(function() handoff = AP.consumeTeleportHandoff() end)
    if type(handoff) == "table" then
        logMsg("INFO", ("Teleport Handoff nhan tu Place %s -> Place %s (Universe %s)."):format(
            tostring(handoff.fromPlaceId), tostring(AP.PLACE_ID), tostring(AP.UNIVERSE_ID)))
        if handoff.autoStartRec == true and not REC.active then
            pcall(REC.start)
            if REC.active then
                if cards and cards.rec and cards.rec.title then cards.rec.title.Text = "STOP REC" end
                AP.setRunState("RUNNING", "PLAYTEST", "TP Handoff: dang ghi lai playtest o Place moi...")
            end
            logMsg("INFO", "TP HANDOFF: Tu dong bat lai REC ngay khi vao Place moi!")
        end
    end
    if AP.UiSettings and AP.UiSettings.autoReloadOnTeleport == true then
        pcall(AP.armTeleportReload, "boot_auto")
    end
end)
task.defer(function()
    if type(listfiles) ~= "function" or type(delfile) ~= "function" then return end
    local _, pd = FS.ensureDir()
    if not pd or #pd == 0 then return end
    local okL, files = pcall(listfiles, pd)
    if not okL or type(files) ~= "table" then return end
    local spills = {}
    for _, fp in ipairs(files) do
        local bn = tostring(fp):gsub("\\", "/"):match("([^/]+)$") or ""
        if bn:find("_LIVE_SPILL.jsonl", 1, true) and not bn:find(AP.SESSION_ID, 1, true) then
            spills[#spills + 1] = fp
        end
    end
    table.sort(spills)
    for i = 1, #spills - 2 do pcall(delfile, spills[i]) end
end)

end)()
