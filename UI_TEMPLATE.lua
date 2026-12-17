--[[
================================================================================
RUM UI TEMPLATE (v2.1) - LƯU Ý TRÁNH TRÙNG CHỨC NĂNG VỚI MAIN UI
================================================================================
Main UI đã tích hợp sẵn các tab & tính năng sau -> KHÔNG tạo lại trong script game:
  1. Tab "Home"     : Đổi ngôn ngữ (EN/VI), danh sách game hỗ trợ.
  2. Tab "Player"   : WalkSpeed, JumpPower, Infinite Jump, Fly + Fly Speed,
                      Gravity, Click TP (Ctrl+Click), Teleport to Player,
                      Reset Character, Noclip.
  3. Tab "Settings" :
     - Cấu hình     : Auto Save, Notifications, Delete Saved Data, Reset All.
     - Hiệu năng    : Anti Lag, Graphics Level, Fullbright, Show FPS/Ping, FPS Cap.
     - Kết nối      : Anti AFK, Auto Reconnect, Auto Execute, Rejoin, Server Hop
                      (Random / Smallest), Copy Server ID (PlaceId/JobId).
     - An toàn      : Safe Mode, Auto Rest, Safe Min Gap, Stop All Features.
     - Debug        : Debug V2, Remote Scanner, Capture Console Errors, Debug Data.

QUY TẮC ĐĂNG KÝ CHO SCRIPT GAME CON:
  - Chỉ tạo các tab riêng theo gameplay (vd: "Farm", "Quest", "Shop", "Teleport",
    "Event", "Misc") — KHÔNG dùng trùng tên Tab "Home", "Player", "Settings".
  - Không tạo lại nút "Open Debug ALL" (Main UI đã gắn sẵn trong Settings > Debug).
  - Mọi lệnh gọi Remote / Teleport nên đi qua Safe (Safe.Fire, Safe.FireFast,
    Safe.Invoke, Safe.InvokeFast, Safe.Teleport, Safe.HumanWait, Safe.CheckRest).
================================================================================
]]

local RUM_ENV = (type(getgenv) == "function" and getgenv()) or _G
local SCRIPT_KEY = "RUM_TEMPLATE_INSTANCE" -- Đổi tên riêng cho từng game script

-- Hủy instance cũ nếu chạy lại script
if type(RUM_ENV[SCRIPT_KEY]) == "function" then
    pcall(RUM_ENV[SCRIPT_KEY])
end

local scriptAlive = true
local Safe = nil
local ActiveRUM = nil
local LoopFlags = {}
local LoopTokens = {}
local LoopRunning = {}

local function RUM_findUI()
    local candidates = {
        [1] = rawget(_G, "UI"),
        [2] = RUM_ENV.RUMScript_UI,
        [3] = RUM_ENV.UI,
        [4] = RUM_ENV.RUM_UI,
    }
    for i = 1, 4 do
        local u = candidates[i]
        if type(u) == "table" and type(u.AddToggle) == "function" then
            return u
        end
    end
end

local function RUM_waitUI(timeout)
    local deadline = os.clock() + (timeout or 10)
    local u = RUM_findUI()
    while scriptAlive and not u and os.clock() < deadline do
        task.wait(0.25)
        u = RUM_findUI()
    end
    return u
end

local function RUM_reportError(source, err)
    local msg = tostring(err)
    if ActiveRUM and type(ActiveRUM.reportError) == "function" then
        pcall(ActiveRUM.reportError, source, msg)
    end
    local d = RUM_ENV.RUM_DEBUG
    if type(d) == "table" and d.active and type(d.Log) == "function" then
        pcall(d.Log, "ERROR", source, msg, "-")
    end
end

local function RUM_stopLoop(key)
    LoopFlags[key] = false
    LoopTokens[key] = (LoopTokens[key] or 0) + 1
end

local function RUM_stopAllLoops()
    for k in pairs(LoopFlags) do
        RUM_stopLoop(k)
    end
end

RUM_ENV[SCRIPT_KEY] = function()
    scriptAlive = false
    RUM_stopAllLoops()
end

local function RUM_startLoop(key, label, fn, delaySec)
    LoopFlags[key] = true
    local token = (LoopTokens[key] or 0) + 1
    LoopTokens[key] = token

    local d = RUM_ENV.RUM_DEBUG
    if type(d) == "table" and d.active and type(d.RegisterWorker) == "function" then
        pcall(d.RegisterWorker, label, function()
            return LoopFlags[key] == true
        end, function()
            return LoopRunning[key] == true
        end)
    end

    task.spawn(function()
        LoopRunning[key] = true
        while scriptAlive and LoopFlags[key] and LoopTokens[key] == token and (not Safe or Safe.IsAlive()) do
            local ok, err = xpcall(fn, function(e)
                return tostring(e) .. "\n" .. debug.traceback("", 2)
            end)
            if not ok then
                RUM_reportError(label, err)
                task.wait(1)
            end
            if Safe then
                pcall(Safe.CheckRest)
                pcall(Safe.HumanWait, delaySec or 1)
            else
                task.wait(delaySec or 1)
            end
        end
        if LoopTokens[key] == token then
            LoopRunning[key] = false
        end
    end)
end

local function RUM_registerControls(RUM)
    ActiveRUM = RUM
    Safe = RUM.Safe or RUM_ENV.RUMScript_Safe

    RUM.AddToggle({
        Name = "<Ten tinh nang 1>",
        Tab = "<Ten tab, vd: Farm>",
        Default = false,
        Callback = function(on)
            if on then
                RUM_startLoop("feature_1", "<Ten tinh nang 1>", function()
                    local rem = Safe and Safe.FindRemote(game:GetService("ReplicatedStorage"), "<TenRemote>")
                    if not rem then return end
                    if rem:IsA("RemoteFunction") then
                        if Safe.InvokeFast then Safe.InvokeFast(rem, 0.25, "<payload>")
                        elseif Safe.Invoke then Safe.Invoke(rem, "<payload>") end
                    else
                        if Safe.FireFast then Safe.FireFast(rem, 0.25, "<payload>")
                        elseif Safe.Fire then Safe.Fire(rem, "<payload>") end
                    end
                end, 0.5)
            else
                RUM_stopLoop("feature_1")
            end
        end,
    })

    RUM.AddDropdown({
        Name = "<Ten lua chon>",
        Tab = "<Ten tab, vd: Farm>",
        Options = { "<Lua chon A>", "<Lua chon B>", "<Lua chon C>" },
        Default = "<Lua chon A>",
        Callback = function(opt)
            -- Cap nhat bien theo lua chon `opt`
        end,
    })

    RUM.AddSlider({
        Name = "<Ten gia tri so>",
        Tab = "<Ten tab, vd: Farm>",
        Min = 0, Max = 100, Default = 50,
        Callback = function(v)
            -- Cap nhat gia tri so `v`
        end,
    })

    RUM.AddButton({
        Name = "<Ten hanh dong>",
        Tab = "<Ten tab, vd: Quest>",
        Callback = function()
            -- Thuc hien hanh dong 1 lan
        end,
    })
end

task.spawn(function()
    local RUM = RUM_waitUI(10)
    if not RUM then
        warn("[RUM] Khong tim thay UI. Hay tick 'Tu dong nap UI' trong Key Hub.")
        return
    end
    local ok, err = pcall(RUM_registerControls, RUM)
    if not ok then
        warn("[RUM] Dang ky control that bai: " .. tostring(err))
        if type(RUM.reportError) == "function" then pcall(RUM.reportError, "UI register", err) end
        return
    end
    local current = RUM
    while scriptAlive do
        task.wait(2)
        if not scriptAlive then break end
        local u = RUM_findUI()
        if u and u ~= current then
            current = u
            local ok2, err2 = pcall(RUM_registerControls, u)
            if not ok2 then warn("[RUM] Dang ky lai that bai: " .. tostring(err2)) end
        end
    end
end)
