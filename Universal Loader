-- c:\Users\djalil\Desktop\Mellow Studios\Mellow Hub\Loader\Loader.lua
--[[
    ════════════════════════════════════════════════════════════════════════════
    MELLOW HUB — OFFICIAL UNIVERSAL LOADER (v3.0)
    ════════════════════════════════════════════════════════════════════════════
    Gateway       : FlowAuth (Project ID: 7664 — Linkvertise Gateway)
    FlowAuth Load : https://flowauth.net/v1/loaders/Mellow-Hub.lua
    Official Site : https://mellow-hub-official.vercel.app
    Discord       : https://dc.gg/getmellow
    Supported     : Anime Crusaders X, Anime Adventures, Arise Crossover, Blox Fruits, Break and Steal an Egg, Fisch, Murder Arena, Practical Basketball, Survive Your Ideas, Vox Seas, Throw Food for Animals, Snipe For Animals, Barber Empire, Anime Pixel Legends, Chop a Tree and Grow an Egg, Shinobi Origins, Road to Area 51
    ════════════════════════════════════════════════════════════════════════════
--]]

-- Safe wait for game load with timeout (prevents indefinite hanging)
if not game:IsLoaded() then
    local startWait = tick()
    pcall(function()
        while not game:IsLoaded() and (tick() - startWait < 15) do
            task.wait(0.2)
        end
    end)
end

local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()

local genv = (typeof(getgenv) == "function" and getgenv()) or _G

local CONFIG = {
    ProjectLoader   = "https://flowauth.net/v1/loaders/Mellow-Hub.lua",
    KeySavePath     = "MellowHub/Key.txt",
    KeySystemRaw    = "https://mellow-hub-official.vercel.app/keysystem.lua",
    KeySystemGit    = "https://raw.githubusercontent.com/jxst-dzd/Mellow-Hub/main/Key%20Systems/Key%20Systems.lua",
    KeySystemGitAlt = "https://raw.githubusercontent.com/jxst-dzd/Mellow-Hub/refs/heads/main/Key%20Systems/Key%20Systems.lua",
    IconAssetId     = "rbxassetid://96458918087663",
    ScriptSelectWait = 3
}

local function SanitizeKey(raw)
    if type(raw) ~= "string" then return "" end
    local s = string.gsub(raw, "[\r\n\t]", " ")
    local assigned = string.match(s, "script_key%s*=%s*[\"']([^\"'%s]+)[\"']")
    if assigned and #assigned > 0 then
        s = assigned
    end
    s = string.gsub(s, "[\"'`]+", "")
    s = string.gsub(s, "^%s*(.-)%s*$", "%1")
    local token = string.match(s, "([%w_%-%.]+)")
    if token and #token >= 8 then
        return token
    end
    return string.gsub(s, "%s+", "")
end

-- Notification helper
local function Notify(title, text, duration)
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = title or "Mellow Hub",
            Text = text or "",
            Duration = duration or 4,
            Icon = CONFIG.IconAssetId
        })
    end)
end

-- @@LOADING_BEGIN
-- =====================================================================
-- MELLOW HUB LOADING SCREEN (shared by Loader.lua and Key Systems.lua)
-- Source of truth: Mellow Hub/Loader/LoadingScreen.lua. The build step
-- (scratch/build_loading.js) copies it between the @@LOADING markers of
-- both files, so edit it here, never inside the copies.
--
-- Progress zones:
--   0.00 - 0.40  prepare + fetch the FlowAuth loader
--   0.42 - 0.78  FlowAuth secure boot (timed, it cannot report)
--   0.80 - 0.99  the hub itself: real steps from getgenv().MellowLoading
--                (Mellow UI reports window/tabs/elements) and the hub
--                window being built (any new ScreenGui in gethui/CoreGui)
--   1.00         window finished building -> screen fades, hub shows
--
-- All GUI work happens in ONE Heartbeat loop. Callers only write numbers
-- and text into the state: once a hub has run on a thread, that thread
-- can lose the right to touch CoreGui instances.
-- =====================================================================
local Loading = { S = nil }

do
    local lgenv = (typeof(getgenv) == "function" and getgenv()) or _G
    local RunSvc = game:GetService("RunService")
    local CoreGuiSvc = game:GetService("CoreGui")
    local LPlayer = game:GetService("Players").LocalPlayer

    local LOGO = "rbxassetid://96458918087663"
    local THEME = {
        Shade = Color3.fromRGB(4, 9, 14),
        Disk  = Color3.fromRGB(9, 21, 30),
        Track = Color3.fromRGB(20, 36, 48),
        Cyan  = Color3.fromRGB(56, 189, 248),
        Ice   = Color3.fromRGB(205, 235, 245),
        White = Color3.fromRGB(255, 255, 255),
        Sub   = Color3.fromRGB(165, 198, 216),
        Error = Color3.fromRGB(248, 113, 113),
        Pill  = Color3.fromRGB(10, 22, 31),
    }
    local FONT_TITLE = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
    local FONT_MED   = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    local FONT_BOLD  = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
    local CONTENT_W, CONTENT_H = 720, 270
    local PARTICLES = 46
    local HUB_FLOOR, HUB_CEIL = 0.8, 0.985
    local IGNORE_GUI = { MellowLoading = true, MellowHub_KeySystem = true, RobloxGui = true, DevConsoleMaster = true }

    local function n(class, props, kids)
        local o = Instance.new(class)
        for k, v in pairs(props) do
            if k ~= "Parent" then o[k] = v end
        end
        for _, c in ipairs(kids or {}) do c.Parent = o end
        if props.Parent then o.Parent = props.Parent end
        return o
    end

    local function round() return n("UICorner", { CornerRadius = UDim.new(1, 0) }) end

    local function circle(size, color, transp, z, parent)
        return n("Frame", {
            AnchorPoint            = Vector2.new(0.5, 0.5),
            Position               = UDim2.fromScale(0.5, 0.5),
            Size                   = UDim2.fromOffset(size, size),
            BackgroundColor3       = color,
            BackgroundTransparency = transp,
            BorderSizePixel        = 0,
            ZIndex                 = z,
            Parent                 = parent,
        }, { round() })
    end

    local function hiddenRoot()
        local ok, hui = pcall(function() return gethui and gethui() end)
        if ok and typeof(hui) == "Instance" then return hui end
        return nil
    end

    local function mountGui(gui)
        local hui = hiddenRoot()
        if hui and pcall(function() gui.Parent = hui end) and gui.Parent then return end
        pcall(function() if syn and syn.protect_gui then syn.protect_gui(gui) end end)
        if pcall(function() gui.Parent = CoreGuiSvc end) and gui.Parent then return end
        gui.Parent = LPlayer:WaitForChild("PlayerGui")
    end

    function Loading.Close()
        local S = Loading.S
        Loading.S = nil
        if S then
            for _, c in ipairs(S.Conns) do pcall(function() c:Disconnect() end) end
            pcall(function() S.Gui:Destroy() end)
            if lgenv.MellowLoading == S.Api then lgenv.MellowLoading = nil end
        end
    end

    -- hub progress inside the 0.80 - 0.985 zone
    local function hubBump(S, amount)
        if S.Target < HUB_FLOOR then S.Target = HUB_FLOOR end
        S.Target = S.Target + (HUB_CEIL - S.Target) * amount
    end

    local function hubStarted(S)
        if not S.HubSeen then
            S.HubSeen = true
            S.Creep, S.Phases = nil, nil
            if S.Target < HUB_FLOOR then S.Target = HUB_FLOOR end
        end
        S.LastActivity = os.clock()
    end

    function Loading.Show(gameName, pillText)
        Loading.Close()
        pcall(function()
            local old = lgenv.__MELLOW_LOADING_CLOSE
            if type(old) == "function" then old() end
        end)

        local S = {
            Faders = {}, Particles = {}, Conns = {}, Target = 0, Shown = 0,
            Alpha = 0, AlphaGoal = 1, Status = "Starting Mellow Hub...", StatusColor = THEME.Sub,
            Born = os.clock(), Done = false, LastScale = -1, LastText = nil, LastColor = nil, LastPct = -1,
            Name = gameName or "Mellow Hub", GuiAdds = 0, HubSeen = false, LastActivity = os.clock(),
        }

        local gui = n("ScreenGui", {
            Name           = "MellowLoading",
            IgnoreGuiInset = true,
            ResetOnSpawn   = false,
            DisplayOrder   = 2147483000,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        })
        S.Gui = gui

        -- backdrop
        n("Frame", {
            Size = UDim2.fromScale(1, 1), BackgroundColor3 = THEME.Shade, BackgroundTransparency = 0.1,
            BorderSizePixel = 0, ZIndex = 1, Parent = gui,
        }, {
            n("UIGradient", {
                Rotation = 90,
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(6, 14, 21)),
                    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(8, 24, 36)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(4, 9, 14)),
                }),
            }),
        })

        -- drifting particles
        local field = n("Frame", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 2, Parent = gui })
        local skip = {}
        for i = 1, PARTICLES do
            local size = math.random(2, 4)
            local p = n("Frame", {
                AnchorPoint = Vector2.new(0.5, 0.5), Size = UDim2.fromOffset(size, size),
                BackgroundColor3 = (math.random() < 0.55) and THEME.Cyan or THEME.White,
                BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 2, Parent = field,
            }, { round() })
            skip[p] = true
            S.Particles[i] = {
                Obj = p, X = math.random(), Y = math.random(), Speed = 0.012 + math.random() * 0.03,
                Sway = math.random() * 6.28, Vis = 0.25 + math.random() * 0.6, Freq = 0.8 + math.random() * 2.2,
            }
        end

        -- centred content block, scaled to the screen
        local content = n("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.47),
            Size = UDim2.fromOffset(CONTENT_W, CONTENT_H), BackgroundTransparency = 1, ZIndex = 3, Parent = gui,
        })
        S.Scale = n("UIScale", { Parent = content })

        -- ring + logo
        local ringBox = n("Frame", {
            Size = UDim2.fromOffset(210, 210), BackgroundTransparency = 1, ZIndex = 4, Parent = content,
        })
        for size = 520, 224, -37 do -- soft glow: many faint discs instead of a few hard ones
            circle(size, THEME.Cyan, 0.975, 3, ringBox)
        end
        local disk = circle(196, THEME.Disk, 0.15, 4, ringBox)
        n("UIStroke", { Color = THEME.Cyan, Transparency = 0.78, Thickness = 1.5, Parent = disk })
        local arc = circle(212, THEME.Cyan, 1, 5, ringBox)
        local arcStroke = n("UIStroke", { Color = THEME.Ice, Transparency = 0, Thickness = 2.5, Parent = arc })
        S.ArcGrad = n("UIGradient", {
            Color = ColorSequence.new(THEME.Cyan, THEME.Ice),
            Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 1),
                NumberSequenceKeypoint.new(0.48, 1),
                NumberSequenceKeypoint.new(0.8, 0.15),
                NumberSequenceKeypoint.new(1, 0),
            }),
            Parent = arcStroke,
        })
        circle(150, THEME.Cyan, 0.9, 5, ringBox)
        local logo = n("ImageLabel", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(118, 118), BackgroundTransparency = 1,
            Image = LOGO, ScaleType = Enum.ScaleType.Fit, ZIndex = 6, Parent = ringBox,
        })
        S.LogoScale = n("UIScale", { Parent = logo })

        -- title
        n("TextLabel", {
            Position = UDim2.fromOffset(238, 58), Size = UDim2.fromOffset(482, 64),
            BackgroundTransparency = 1, FontFace = FONT_TITLE, Text = "MELLOW HUB",
            TextColor3 = THEME.White, TextSize = 58, TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 6, Parent = content,
        }, {
            n("UIGradient", {
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, THEME.White),
                    ColorSequenceKeypoint.new(0.6, THEME.White),
                    ColorSequenceKeypoint.new(1, THEME.Ice),
                }),
            }),
        })
        n("TextLabel", {
            Position = UDim2.fromOffset(240, 126), Size = UDim2.fromOffset(480, 24),
            BackgroundTransparency = 1, FontFace = FONT_BOLD, Text = "LOADING INTERFACE",
            TextColor3 = THEME.Cyan, TextSize = 19, TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 6, Parent = content,
        })

        -- progress bar
        local track = n("Frame", {
            Position = UDim2.fromOffset(0, 214), Size = UDim2.fromOffset(CONTENT_W, 7),
            BackgroundColor3 = THEME.Track, BackgroundTransparency = 0.2, BorderSizePixel = 0,
            ZIndex = 6, Parent = content,
        }, { round() })
        S.Fill = n("Frame", {
            Size = UDim2.fromScale(0, 1), BackgroundColor3 = THEME.White, BackgroundTransparency = 0,
            BorderSizePixel = 0, ZIndex = 7, Parent = track,
        }, {
            round(),
            n("UIGradient", { Color = ColorSequence.new(THEME.Ice, THEME.Cyan) }),
        })
        S.Knob = n("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0, 0.5),
            Size = UDim2.fromOffset(16, 16), BackgroundTransparency = 1, ZIndex = 8, Parent = track,
        })
        S.KnobGlow = circle(40, THEME.Cyan, 0.8, 8, S.Knob)
        circle(16, THEME.White, 0, 9, S.Knob)

        -- status + percent
        S.StatusLabel = n("TextLabel", {
            Position = UDim2.fromOffset(0, 236), Size = UDim2.fromOffset(560, 26),
            BackgroundTransparency = 1, FontFace = FONT_MED, Text = S.Status,
            TextColor3 = THEME.Sub, TextSize = 20, TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 6, Parent = content,
        })
        S.PctLabel = n("TextLabel", {
            Position = UDim2.fromOffset(CONTENT_W - 150, 236), Size = UDim2.fromOffset(150, 26),
            BackgroundTransparency = 1, FontFace = FONT_BOLD, Text = "0%",
            TextColor3 = THEME.Cyan, TextSize = 20, TextXAlignment = Enum.TextXAlignment.Right,
            ZIndex = 6, Parent = content,
        })

        -- bottom pill
        local pillBox = n("Frame", {
            AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -22),
            Size = UDim2.fromOffset(480, 44), BackgroundColor3 = THEME.Pill, BackgroundTransparency = 0.25,
            BorderSizePixel = 0, ZIndex = 6, Parent = gui,
        }, {
            round(),
            n("UIStroke", { Color = THEME.Cyan, Transparency = 0.82, Thickness = 1 }),
            n("TextLabel", {
                Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, FontFace = FONT_MED,
                Text = "SECURE BOOT  |  " .. string.upper(pillText or gameName or "MELLOW HUB"),
                TextColor3 = THEME.Sub, TextSize = 16, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 7,
            }),
        })
        S.PillScale = n("UIScale", { Parent = pillBox })

        -- remember every visible transparency so the whole screen fades as one
        for _, o in ipairs(gui:GetDescendants()) do
            if not skip[o] then
                if o:IsA("GuiObject") then
                    if o.BackgroundTransparency < 1 then table.insert(S.Faders, { o, "BackgroundTransparency", o.BackgroundTransparency }) end
                    if o:IsA("TextLabel") then table.insert(S.Faders, { o, "TextTransparency", o.TextTransparency }) end
                    if o:IsA("ImageLabel") then table.insert(S.Faders, { o, "ImageTransparency", o.ImageTransparency }) end
                elseif o:IsA("UIStroke") then
                    table.insert(S.Faders, { o, "Transparency", o.Transparency })
                end
            end
        end
        for _, f in ipairs(S.Faders) do f[1][f[2]] = 1 end

        local function applyAlpha(a)
            for _, f in ipairs(S.Faders) do
                f[1][f[2]] = 1 - (1 - f[3]) * a
            end
        end

        local function finishNow(ok, text)
            if S.Done then return end
            S.Creep, S.Phases = nil, nil
            S.Done, S.DoneOk, S.DoneAt = true, ok, os.clock()
            S.Status = text or (ok and "Ready" or "Stopped")
            if ok then
                S.Target, S.Hold = 1, 0.35
            else
                S.StatusColor, S.Hold = THEME.Error, 0.9
            end
            S.Api.Active = false
        end
        S.FinishNow = finishNow

        local function render(dt)
            local now = os.clock()
            dt = math.min(dt, 1)

            -- progress model
            local c = S.Creep
            if c then
                local v = c.From + (c.To - c.From) * (1 - math.exp(-(now - c.T0) / c.Tau))
                if v > S.Target then S.Target = v end
            end
            local ph = S.Phases
            if ph then
                local el, pick = now - ph.T0, ph[1][2]
                for _, step in ipairs(ph) do
                    if el >= step[1] then pick = step[2] end
                end
                S.Status = pick
            end

            -- the FlowAuth loader returned: wait until the hub window stops building
            if S.Returned and not S.Done then
                local sinceRet = now - S.ReturnedAt
                local quiet = now - S.LastActivity
                if not S.HubSeen and S.GuiAdds == 0 then
                    S.Status = "Building interface..."
                    if S.Target < HUB_FLOOR then S.Target = HUB_FLOOR end
                end
                if (quiet > (S.HubSeen and 1.2 or 0.8) and (S.HubSeen or S.GuiAdds > 0 or sinceRet > 4)) or sinceRet > 15 then
                    finishNow(true, S.Name .. " loaded")
                end
            end

            S.Shown = S.Shown + (S.Target - S.Shown) * math.min(1, dt * 5)

            -- fit to the screen (phones included)
            local abs = gui.AbsoluteSize
            if abs.X > 0 and abs.Y > 0 then
                local sc = math.clamp(math.min(abs.X * 0.86 / CONTENT_W, abs.Y * 0.6 / CONTENT_H), 0.4, 1.3)
                if math.abs(sc - S.LastScale) > 0.002 then
                    S.LastScale = sc
                    S.Scale.Scale = sc
                    S.PillScale.Scale = sc
                end
            end

            -- bar, text
            S.Fill.Size = UDim2.fromScale(S.Shown, 1)
            S.Knob.Position = UDim2.fromScale(S.Shown, 0.5)
            local pct = math.floor(S.Shown * 100 + 0.5)
            if pct ~= S.LastPct then S.LastPct = pct; S.PctLabel.Text = pct .. "%" end
            if S.Status ~= S.LastText then S.LastText = S.Status; S.StatusLabel.Text = S.Status end
            if S.StatusColor ~= S.LastColor then S.LastColor = S.StatusColor; S.StatusLabel.TextColor3 = S.StatusColor end

            -- motion
            S.ArcGrad.Rotation = (now * 150) % 360
            S.LogoScale.Scale = 1 + 0.035 * math.sin(now * 2.2)
            local g = 40 + 8 * math.sin(now * 3)
            S.KnobGlow.Size = UDim2.fromOffset(g, g)

            -- end of life
            if S.Done and S.AlphaGoal > 0 and now - S.DoneAt >= S.Hold and (not S.DoneOk or S.Shown >= 0.995) then
                S.AlphaGoal = 0
            end
            if not S.Done and now - S.Born > 120 then -- watchdog: never stay up forever
                finishNow(true, S.Name)
            end

            -- fade in / out
            if S.Alpha ~= S.AlphaGoal then
                local step = dt / (S.AlphaGoal > S.Alpha and 0.35 or 0.45)
                if S.AlphaGoal > S.Alpha then
                    S.Alpha = math.min(S.AlphaGoal, S.Alpha + step)
                else
                    S.Alpha = math.max(S.AlphaGoal, S.Alpha - step)
                end
                applyAlpha(S.Alpha)
                if S.Alpha <= 0 and S.AlphaGoal <= 0 then
                    if Loading.S == S then
                        Loading.Close()
                    else
                        for _, cn in ipairs(S.Conns) do pcall(function() cn:Disconnect() end) end
                        pcall(function() gui:Destroy() end)
                    end
                    return
                end
            end

            -- particles
            local a = S.Alpha
            for _, p in ipairs(S.Particles) do
                p.Y = p.Y - p.Speed * dt
                if p.Y < -0.03 then p.Y = 1.03; p.X = math.random() end
                p.Obj.Position = UDim2.fromScale(p.X + 0.006 * math.sin(now * 0.7 + p.Sway), p.Y)
                p.Obj.BackgroundTransparency = 1 - p.Vis * (0.55 + 0.45 * math.sin(now * p.Freq + p.Sway)) * a
            end
        end

        -- API for hubs and the Mellow UI library (plain table writes only)
        S.Api = {
            Active = true,
            Dwell = 0.12, -- seconds each hub section line stays readable (hubs wait this long)
            Step = function(pct, text)
                if S.Done then return end
                hubStarted(S)
                if type(pct) == "number" then
                    local v = HUB_FLOOR + (HUB_CEIL - HUB_FLOOR) * math.clamp(pct, 0, 1)
                    if v > S.Target then S.Target = v end
                else
                    hubBump(S, 0.06)
                end
                if type(text) == "string" then S.Status = text end
            end,
            Tick = function()
                if S.Done then return end
                hubStarted(S)
                hubBump(S, 0.004)
            end,
            Ready = function()
                finishNow(true, S.Name .. " loaded")
            end,
        }
        lgenv.MellowLoading = S.Api

        mountGui(gui)

        -- watch for the hub's own window being built (Sirius Gen2 or any other library)
        local function watchGui(sg)
            if sg == gui or not sg:IsA("ScreenGui") or IGNORE_GUI[sg.Name] then return end
            table.insert(S.Conns, sg.DescendantAdded:Connect(function()
                if S.Done then return end
                S.GuiAdds = S.GuiAdds + 1
                S.LastActivity = os.clock()
                if S.GuiAdds > 30 then
                    hubStarted(S)
                    hubBump(S, 0.004)
                    if not S.HubStatusSet then
                        S.HubStatusSet = true
                        S.Status = "Building interface..."
                    end
                end
            end))
        end
        local roots = {}
        local hui = hiddenRoot()
        if hui then table.insert(roots, hui) end
        if not hui or hui ~= CoreGuiSvc then table.insert(roots, CoreGuiSvc) end
        for _, root in ipairs(roots) do
            pcall(function()
                table.insert(S.Conns, root.ChildAdded:Connect(function(child)
                    pcall(watchGui, child)
                end))
            end)
        end

        table.insert(S.Conns, RunSvc.Heartbeat:Connect(function(dt)
            local ok, err = pcall(render, dt)
            if not ok then
                warn("[Mellow Hub] Loading screen error: " .. tostring(err))
                if Loading.S == S then Loading.Close() else pcall(function() gui:Destroy() end) end
            end
        end))
        Loading.S = S
        lgenv.__MELLOW_LOADING_CLOSE = Loading.Close
    end

    -- Loader-thread API: plain table writes only
    function Loading.Set(pct, text)
        local S = Loading.S
        if not S or S.Done then return end
        S.Creep, S.Phases = nil, nil
        if pct and pct > S.Target then S.Target = pct end
        if text then S.Status = text end
    end

    function Loading.Creep(from, to, tau, phases)
        local S = Loading.S
        if not S or S.Done then return end
        local t0 = os.clock()
        if from > S.Target then S.Target = from end
        S.Creep = { From = from, To = to, Tau = tau, T0 = t0 }
        if phases then
            phases.T0 = t0
            S.Phases = phases
        else
            S.Phases = nil
        end
    end

    -- the three FlowAuth stages, same wording in the loader and the Key System
    function Loading.Fetching(label)
        local S = Loading.S
        Loading.Set(nil, label or ("Fetching " .. (S and S.Name or "script") .. "..."))
        Loading.Creep(0.2, 0.4, 2.5)
    end

    function Loading.Compiling()
        local S = Loading.S
        Loading.Set(0.42, "Compiling " .. (S and S.Name or "script") .. "...")
    end

    function Loading.Booting(withKey)
        local S = Loading.S
        if not S then return end
        Loading.Creep(0.46, 0.78, 8, {
            { 0,  "Starting secure boot..." },
            { 4,  withKey and "Verifying your key..." or "Checking access..." },
            { 10, "Unpacking " .. S.Name .. "..." },
        })
    end

    -- the FlowAuth loader returned without an error: finish once the hub window settles
    function Loading.Returned()
        local S = Loading.S
        if not S or S.Done or S.Returned then return end
        S.Returned, S.ReturnedAt = true, os.clock()
        if S.LastActivity < S.ReturnedAt then S.LastActivity = S.ReturnedAt end
        S.Creep, S.Phases = nil, nil
    end

    function Loading.Finish(ok, text)
        local S = Loading.S
        if not S then return end
        S.FinishNow(ok, text)
    end

    -- Real checks the loader makes before FlowAuth starts, each line says what it found
    function Loading.Preflight()
        local S = Loading.S
        if not S or S.Done then return end
        local function step(pct, text, pause)
            Loading.Set(pct, text)
            task.wait(pause or 0.18)
        end
        if not game:IsLoaded() then
            step(0.11, "Waiting for the game to load...", 0)
            local t = os.clock()
            while not game:IsLoaded() and os.clock() - t < 10 do task.wait(0.1) end
        end
        step(0.12, "Checking character...", 0)
        local t = os.clock()
        while not (LPlayer.Character and LPlayer.Character:FindFirstChildOfClass("Humanoid")) and os.clock() - t < 3 do
            task.wait(0.1)
        end
        step(0.13, LPlayer.Character and "Character ready" or "No character yet, continuing...")
        local mods, remotes = 0, 0
        pcall(function()
            for i, d in ipairs(game:GetService("ReplicatedStorage"):GetDescendants()) do
                if d:IsA("ModuleScript") then
                    mods += 1
                elseif d:IsA("RemoteEvent") or d:IsA("RemoteFunction") or d:IsA("UnreliableRemoteEvent") then
                    remotes += 1
                end
                if i % 4000 == 0 then task.wait() end
            end
        end)
        step(0.15, "Scanning game modules (" .. mods .. " found)...")
        step(0.17, "Scanning remotes (" .. remotes .. " found)...")
        local files = 0
        pcall(function()
            if isfolder and listfiles and isfolder("MellowHub") then files = #listfiles("MellowHub") end
        end)
        step(0.19, files > 0 and ("Loading saved settings (" .. files .. " files)...") or "No saved settings, using defaults...")
    end

    -- Let the screen draw a frame or two before heavy work starts
    function Loading.Breathe(frames)
        if not Loading.S then return end
        for _ = 1, frames or 2 do RunSvc.Heartbeat:Wait() end
    end
end
-- @@LOADING_END

-- =====================================================================
-- SCRIPT SELECTOR (games with selectable scripts, starting with Blox Fruits)
-- Shown before the loader starts. The chosen script loads after 3 seconds,
-- so the selection can still be changed or unselected. Auto Save Selected
-- Script remembers the choice in MellowHub/<Game>/ScriptSelector.json.
-- =====================================================================
local ScriptSelector = {}

function ScriptSelector.Paths(gameName)
    local safe = string.gsub(tostring(gameName or "Game"), "[^%w]", "")
    if #safe == 0 then safe = "Game" end
    local folder = "MellowHub/" .. safe
    return folder, folder .. "/ScriptSelector.json"
end

function ScriptSelector.Find(scripts, id)
    if type(id) ~= "string" or #id == 0 then return nil end
    for _, script in ipairs(scripts) do
        if script.Id == id then return script end
    end
    return nil
end

function ScriptSelector.Read(folder, file, scripts)
    local first = scripts[1]
    local prefs = { Selected = first and first.Id or nil, AutoSave = true }
    if isfile and readfile and isfile(file) then
        local ok, data = pcall(function()
            local raw = readfile(file)
            if type(raw) ~= "string" or #raw == 0 then return nil end
            return game:GetService("HttpService"):JSONDecode(raw)
        end)
        if ok and type(data) == "table" then
            if type(data.AutoSave) == "boolean" then prefs.AutoSave = data.AutoSave end
            if data.Selected == false or data.Selected == "" then
                prefs.Selected = nil
            elseif type(data.Selected) == "string" then
                prefs.Selected = data.Selected
            end
        end
    end
    if prefs.Selected ~= nil and not ScriptSelector.Find(scripts, prefs.Selected) then
        -- the saved script no longer exists: fall back to the first script
        prefs.Selected = first and first.Id or nil
    end
    return prefs
end

function ScriptSelector.Write(folder, file, selectedId, autoSave)
    if not (writefile and makefolder and isfolder) then return false end
    return (pcall(function()
        local path = ""
        for part in string.gmatch(folder, "[^/]+") do
            path = (path == "") and part or (path .. "/" .. part)
            if not isfolder(path) then makefolder(path) end
        end
        writefile(file, game:GetService("HttpService"):JSONEncode({
            Selected = selectedId or "",
            AutoSave = autoSave and true or false,
        }))
    end))
end

local function ShowScriptSelector(gameName, scripts)
    if type(scripts) ~= "table" or #scripts == 0 then return scripts and scripts[1] or nil end

    local RunService = game:GetService("RunService")
    local CoreGuiSvc = game:GetService("CoreGui")
    local folder, file = ScriptSelector.Paths(gameName)
    local prefs = ScriptSelector.Read(folder, file, scripts)
    local selectedScript = ScriptSelector.Find(scripts, prefs.Selected)
    local selectedId = selectedScript and selectedScript.Id or nil
    local savedId = selectedId
    local autoSave = prefs.AutoSave
    local waitTime = tonumber(CONFIG.ScriptSelectWait) or 3
    local countdown = selectedScript and waitTime or 0
    local result, finished, cancelled, loopOk, loopErr = nil, false, false, true, nil
    local token = {}
    genv.__MELLOW_SCRIPT_SELECTOR_TOKEN = token
    pcall(function()
        local old = genv.MellowScriptSelectorGui
        if typeof(old) == "Instance" then old:Destroy() end
    end)

    local THEME = {
        Shade = Color3.fromRGB(4, 9, 14),
        Panel = Color3.fromRGB(10, 22, 32),
        Card = Color3.fromRGB(13, 29, 41),
        CardOn = Color3.fromRGB(18, 43, 59),
        CardHover = Color3.fromRGB(19, 39, 54),
        Track = Color3.fromRGB(20, 36, 48),
        Cyan = Color3.fromRGB(56, 189, 248),
        Ice = Color3.fromRGB(205, 235, 245),
        White = Color3.fromRGB(255, 255, 255),
        Sub = Color3.fromRGB(165, 198, 216),
    }
    local FONT_TITLE = Font.new("rbxasset://fonts/families/Montserrat.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
    local FONT_MED = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)
    local FONT_BOLD = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)

    local function n(class, props, kids)
        local o = Instance.new(class)
        for k, v in pairs(props) do
            if k ~= "Parent" then o[k] = v end
        end
        for _, c in ipairs(kids or {}) do c.Parent = o end
        if props.Parent then o.Parent = props.Parent end
        return o
    end

    local gui = n("ScreenGui", {
        Name = "MellowScriptSelector",
        ResetOnSpawn = false,
        IgnoreGuiInset = true,
        DisplayOrder = 2147482000,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    })
    genv.MellowScriptSelectorGui = gui
    local mounted = false
    pcall(function()
        local hui = gethui and gethui()
        if typeof(hui) == "Instance" then
            gui.Parent = hui
            mounted = gui.Parent ~= nil
        end
    end)
    if not mounted then
        pcall(function()
            if syn and syn.protect_gui then syn.protect_gui(gui) end
            gui.Parent = CoreGuiSvc
            mounted = gui.Parent ~= nil
        end)
    end
    if not mounted then
        gui.Parent = LocalPlayer:WaitForChild("PlayerGui")
    end

    local function circle(size, color, transparency, parent)
        return n("Frame", {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(size, size),
            BackgroundColor3 = color,
            BackgroundTransparency = transparency or 0,
            BorderSizePixel = 0,
            Parent = parent,
        }, {
            n("UICorner", { CornerRadius = UDim.new(1, 0) }),
        })
    end

    n("Frame", {
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = THEME.Shade,
        BackgroundTransparency = 0.15,
        BorderSizePixel = 0,
        ZIndex = 1,
        Parent = gui,
    }, {
        n("UIGradient", {
            Rotation = 90,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(6, 14, 21)),
                ColorSequenceKeypoint.new(0.55, Color3.fromRGB(8, 24, 36)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(4, 9, 14)),
            }),
        }),
    })

    local panel = n("Frame", {
        Name = "Panel",
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.new(0, 520, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = THEME.Panel,
        BackgroundTransparency = 0.02,
        BorderSizePixel = 0,
        ZIndex = 3,
        Parent = gui,
    }, {
        n("UICorner", { CornerRadius = UDim.new(0, 18) }),
        n("UIStroke", { Color = Color3.fromRGB(75, 140, 175), Transparency = 0.62, Thickness = 1.4 }),
        n("UIPadding", {
            PaddingTop = UDim.new(0, 20), PaddingBottom = UDim.new(0, 20),
            PaddingLeft = UDim.new(0, 20), PaddingRight = UDim.new(0, 20),
        }),
        n("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 14) }),
    })
    local panelScale = n("UIScale", { Parent = panel })

    local header = n("Frame", {
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, 42),
        BackgroundTransparency = 1,
        Parent = panel,
    })
    n("ImageLabel", {
        Position = UDim2.fromOffset(0, 2), Size = UDim2.fromOffset(38, 38),
        BackgroundTransparency = 1, Image = CONFIG.IconAssetId,
        ScaleType = Enum.ScaleType.Fit, Parent = header,
    })
    n("TextLabel", {
        Position = UDim2.fromOffset(48, 1), Size = UDim2.new(1, -130, 0, 20),
        BackgroundTransparency = 1, Text = "MELLOW HUB", TextSize = 14, FontFace = FONT_BOLD,
        TextColor3 = THEME.Ice, TextXAlignment = Enum.TextXAlignment.Left, Parent = header,
    })
    n("TextLabel", {
        Position = UDim2.fromOffset(48, 20), Size = UDim2.new(1, -130, 0, 18),
        BackgroundTransparency = 1, Text = string.upper(gameName or "Game") .. "  |  SCRIPT SELECTOR",
        TextSize = 11, FontFace = FONT_MED, TextColor3 = THEME.Cyan,
        TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, Parent = header,
    })
    local closeBtn = n("TextButton", {
        Name = "Close",
        Text = "X",
        TextSize = 14,
        FontFace = FONT_BOLD,
        TextColor3 = THEME.Sub,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.fromOffset(34, 34),
        BackgroundColor3 = THEME.Card,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Parent = header,
    }, {
        n("UICorner", { CornerRadius = UDim.new(0, 10) }),
        n("UIStroke", { Color = Color3.fromRGB(58, 107, 132), Transparency = 0.55, Thickness = 1 }),
    })

    local titleBox = n("Frame", {
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        Parent = panel,
    }, {
        n("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 5) }),
    })
    n("TextLabel", {
        LayoutOrder = 1,
        Size = UDim2.new(1, 0, 0, 32),
        BackgroundTransparency = 1,
        Text = "Select Script",
        TextSize = 25,
        FontFace = FONT_TITLE,
        TextColor3 = THEME.White,
        TextXAlignment = Enum.TextXAlignment.Left,
        Parent = titleBox,
    }, {
        n("UIGradient", { Color = ColorSequence.new(THEME.White, THEME.Ice) }),
    })
    n("TextLabel", {
        LayoutOrder = 2,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundTransparency = 1,
        Text = "Tap a script to choose it, tap it again to unselect. Loading starts " .. waitTime .. " seconds after you choose.",
        TextSize = 13,
        FontFace = FONT_MED,
        TextColor3 = THEME.Sub,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextWrapped = true,
        Parent = titleBox,
    })

    local visibleRows = math.min(#scripts, 3)
    local listHeight = visibleRows * 78 + math.max(0, visibleRows - 1) * 10
    local list = n("ScrollingFrame", {
        Name = "Scripts",
        LayoutOrder = 3,
        Size = UDim2.new(1, 0, 0, listHeight),
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        CanvasSize = UDim2.new(0, 0, 0, 0),
        AutomaticCanvasSize = Enum.AutomaticSize.Y,
        ScrollBarThickness = 3,
        ScrollBarImageColor3 = THEME.Cyan,
        ScrollBarImageTransparency = 0.25,
        ScrollingDirection = Enum.ScrollingDirection.Y,
        ElasticBehavior = Enum.ElasticBehavior.Never,
        Parent = panel,
    }, {
        n("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 10) }),
    })

    local function applyCardLook(info)
        local on = info.Selected
        info.Card.BackgroundColor3 = on and THEME.CardOn or (info.Hovered and THEME.CardHover or THEME.Card)
        info.Card.BackgroundTransparency = on and 0 or (info.Hovered and 0.08 or 0.16)
        info.Stroke.Color = on and THEME.Cyan or (info.Hovered and Color3.fromRGB(72, 130, 160) or Color3.fromRGB(52, 90, 112))
        info.Stroke.Transparency = on and 0.12 or (info.Hovered and 0.35 or 0.6)
        info.Stroke.Thickness = on and 1.7 or 1
        info.Ring.BackgroundColor3 = on and THEME.Cyan or THEME.Panel
        info.Ring.BackgroundTransparency = on and 0.86 or 0.05
        info.RingStroke.Color = on and THEME.Cyan or Color3.fromRGB(78, 120, 145)
        info.RingStroke.Transparency = on and 0 or 0.4
        info.Dot.Visible = on
        info.Name.TextColor3 = on and THEME.White or THEME.Ice
        info.Desc.TextColor3 = on and THEME.Ice or THEME.Sub
    end

    local refresh, chooseScript
    local cards = {}
    for index, script in ipairs(scripts) do
        local card = n("TextButton", {
            Name = "Script_" .. tostring(index),
            LayoutOrder = index,
            Size = UDim2.new(1, -7, 0, 78),
            BackgroundColor3 = THEME.Card,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            Text = "",
            Parent = list,
        }, {
            n("UICorner", { CornerRadius = UDim.new(0, 14) }),
        })
        local stroke = n("UIStroke", { Color = Color3.fromRGB(52, 90, 112), Transparency = 0.55, Thickness = 1, Parent = card })
        local ring = n("Frame", {
            Position = UDim2.fromOffset(16, 23),
            Size = UDim2.fromOffset(32, 32),
            BackgroundColor3 = THEME.Panel,
            BorderSizePixel = 0,
            Parent = card,
        }, {
            n("UICorner", { CornerRadius = UDim.new(1, 0) }),
        })
        local ringStroke = n("UIStroke", { Color = Color3.fromRGB(78, 120, 145), Transparency = 0.35, Thickness = 1.4, Parent = ring })
        local dot = circle(14, THEME.Cyan, 0, ring)
        dot.Visible = false
        local nameLabel = n("TextLabel", {
            Position = UDim2.fromOffset(62, 13), Size = UDim2.new(1, -78, 0, 22),
            BackgroundTransparency = 1, Text = script.Name, TextSize = 17, FontFace = FONT_BOLD,
            TextColor3 = THEME.White, TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd, Parent = card,
        })
        local descLabel = n("TextLabel", {
            Position = UDim2.fromOffset(62, 37), Size = UDim2.new(1, -78, 0, 32),
            BackgroundTransparency = 1, Text = script.Description or "Mellow Hub script",
            TextSize = 12, FontFace = FONT_MED, TextColor3 = THEME.Sub,
            TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top,
            TextWrapped = true, TextTruncate = Enum.TextTruncate.AtEnd, Parent = card,
        })
        local info = {
            Script = script, Card = card, Stroke = stroke, Ring = ring, RingStroke = ringStroke,
            Dot = dot, Name = nameLabel, Desc = descLabel, Selected = false, Hovered = false,
        }
        cards[index] = info
        card.MouseEnter:Connect(function()
            info.Hovered = true
            applyCardLook(info)
        end)
        card.MouseLeave:Connect(function()
            info.Hovered = false
            applyCardLook(info)
        end)
        card.Activated:Connect(function()
            if not finished then chooseScript(script) end
        end)
    end

    local autoRow = n("TextButton", {
        Name = "AutoSave",
        LayoutOrder = 4,
        Size = UDim2.new(1, 0, 0, 54),
        BackgroundColor3 = THEME.Card,
        BackgroundTransparency = 0.12,
        BorderSizePixel = 0,
        AutoButtonColor = false,
        Text = "",
        Parent = panel,
    }, {
        n("UICorner", { CornerRadius = UDim.new(0, 14) }),
        n("UIStroke", { Color = Color3.fromRGB(52, 90, 112), Transparency = 0.55, Thickness = 1 }),
    })
    n("TextLabel", {
        Position = UDim2.fromOffset(16, 8), Size = UDim2.new(1, -112, 0, 20),
        BackgroundTransparency = 1, Text = "Auto Save Selected Script", TextSize = 14, FontFace = FONT_BOLD,
        TextColor3 = THEME.White, TextXAlignment = Enum.TextXAlignment.Left, Parent = autoRow,
    })
    local autoSub = n("TextLabel", {
        Position = UDim2.fromOffset(16, 28), Size = UDim2.new(1, -112, 0, 17),
        BackgroundTransparency = 1, Text = "", TextSize = 11.5, FontFace = FONT_MED,
        TextColor3 = THEME.Sub, TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd, Parent = autoRow,
    })
    local toggle = n("Frame", {
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -14, 0.5, 0),
        Size = UDim2.fromOffset(66, 30),
        BackgroundColor3 = THEME.Track,
        BorderSizePixel = 0,
        Parent = autoRow,
    }, {
        n("UICorner", { CornerRadius = UDim.new(1, 0) }),
    })
    local toggleStroke = n("UIStroke", { Color = Color3.fromRGB(78, 120, 145), Transparency = 0.5, Thickness = 1, Parent = toggle })
    local toggleLabel = n("TextLabel", {
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = 1,
        Text = "ON",
        TextSize = 12,
        FontFace = FONT_BOLD,
        TextColor3 = THEME.Panel,
        Parent = toggle,
    })

    local statusLabel = n("TextLabel", {
        LayoutOrder = 5,
        Size = UDim2.new(1, 0, 0, 20),
        BackgroundTransparency = 1,
        Text = "",
        TextSize = 13,
        FontFace = FONT_MED,
        TextColor3 = THEME.Sub,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Parent = panel,
    })
    local barTrack = n("Frame", {
        LayoutOrder = 6,
        Size = UDim2.new(1, 0, 0, 5),
        BackgroundColor3 = THEME.Track,
        BackgroundTransparency = 0.15,
        BorderSizePixel = 0,
        Parent = panel,
    }, {
        n("UICorner", { CornerRadius = UDim.new(1, 0) }),
    })
    local barFill = n("Frame", {
        Size = UDim2.fromScale(0, 1),
        BackgroundColor3 = THEME.White,
        BorderSizePixel = 0,
        Parent = barTrack,
    }, {
        n("UICorner", { CornerRadius = UDim.new(1, 0) }),
        n("UIGradient", { Color = ColorSequence.new(THEME.Ice, THEME.Cyan) }),
    })

    local function applyAutoSaveLook()
        if autoSave then
            toggle.BackgroundColor3 = THEME.Cyan
            toggle.BackgroundTransparency = 0.1
            toggleStroke.Color = THEME.Cyan
            toggleStroke.Transparency = 0.4
            toggleLabel.Text = "ON"
            toggleLabel.TextColor3 = THEME.Panel
            autoSub.Text = "Choices are saved automatically for next time"
        else
            toggle.BackgroundColor3 = THEME.Track
            toggle.BackgroundTransparency = 0.05
            toggleStroke.Color = Color3.fromRGB(78, 120, 145)
            toggleStroke.Transparency = 0.5
            toggleLabel.Text = "OFF"
            toggleLabel.TextColor3 = THEME.Sub
            autoSub.Text = "Selection is not saved unless you turn this on"
        end
    end

    local function updateStatus()
        if selectedScript then
            local secs = math.max(1, math.ceil(countdown))
            statusLabel.Text = "Loading " .. selectedScript.Name .. " in " .. secs .. "s"
            statusLabel.TextColor3 = THEME.Ice
            barFill.Size = UDim2.fromScale(math.clamp(1 - countdown / waitTime, 0, 1), 1)
        else
            statusLabel.Text = "No script selected - tap a script to load it."
            statusLabel.TextColor3 = THEME.Sub
            barFill.Size = UDim2.fromScale(0, 1)
        end
    end

    local function persist(saveSelection)
        if saveSelection then savedId = selectedId end
        ScriptSelector.Write(folder, file, savedId, autoSave)
    end

    refresh = function()
        for _, info in ipairs(cards) do
            info.Selected = selectedScript ~= nil and info.Script == selectedScript
            applyCardLook(info)
        end
        applyAutoSaveLook()
        updateStatus()
    end

    chooseScript = function(script)
        if selectedScript == script then
            selectedScript, selectedId, countdown = nil, nil, 0
        else
            selectedScript, selectedId, countdown = script, script.Id, waitTime
        end
        if autoSave then persist(true) end
        refresh()
    end

    autoRow.Activated:Connect(function()
        if finished then return end
        autoSave = not autoSave
        if autoSave then
            persist(true) -- turning Auto Save on saves the current selection
        else
            persist(false) -- keeps the last saved selection untouched
        end
        refresh()
    end)
    closeBtn.Activated:Connect(function()
        if finished then return end
        cancelled, finished = true, true
    end)
    closeBtn.MouseEnter:Connect(function() closeBtn.TextColor3 = THEME.White end)
    closeBtn.MouseLeave:Connect(function() closeBtn.TextColor3 = THEME.Sub end)

    local camera = workspace.CurrentCamera
    local referenceHeight = 300 + listHeight
    local function fit()
        local viewport = camera and camera.ViewportSize or Vector2.new(1280, 720)
        local scale = math.min(viewport.X * 0.92 / 520, viewport.Y * 0.86 / referenceHeight)
        panelScale.Scale = math.clamp(scale, 0.42, 1.0)
    end
    fit()
    local fitConn
    if camera then
        pcall(function()
            fitConn = camera:GetPropertyChangedSignal("ViewportSize"):Connect(fit)
        end)
    end

    refresh()
    loopOk, loopErr = pcall(function()
        while not finished do
            local dt = RunService.Heartbeat:Wait()
            if genv.__MELLOW_SCRIPT_SELECTOR_TOKEN ~= token then
                cancelled, finished = true, true
                break
            end
            if finished then break end
            if selectedScript then
                countdown = countdown - dt
                if countdown <= 0 then
                    countdown = 0
                    result, finished = selectedScript, true
                    break
                end
            end
            updateStatus()
        end
    end)

    if fitConn then pcall(function() fitConn:Disconnect() end) end
    pcall(function()
        if genv.MellowScriptSelectorGui == gui then genv.MellowScriptSelectorGui = nil end
        if genv.__MELLOW_SCRIPT_SELECTOR_TOKEN == token then genv.__MELLOW_SCRIPT_SELECTOR_TOKEN = nil end
        gui:Destroy()
    end)
    if not loopOk then error(loopErr) end
    if cancelled then return nil, "cancelled" end
    return result
end

-- Open Key System UI cleanly without crashing
local function OpenKeySystem()
    print("[Mellow Hub] Opening Key System UI...")
    Notify("Mellow Hub", "Key required! Opening Key System...", 4)

    -- 1. Try official high-speed Vercel CDN (always fresh with cache buster)
    local okVercel = pcall(function()
        local s = game:HttpGet(CONFIG.KeySystemRaw .. "?t=" .. tostring(os.time()))
        local fn, compileErr = loadstring(s)
        if fn then
            fn()
        else
            error(compileErr or "Failed to compile keysystem from Vercel")
        end
    end)
    if okVercel then return end

    -- 2. Try local file if available in executor (offline dev)
    if isfile and isfile("Mellow Hub/Key Systems/Key Systems.lua") then
        local ok = pcall(function()
            local fn = loadfile("Mellow Hub/Key Systems/Key Systems.lua")
            if fn then fn() end
        end)
        if ok then return end
    end

    -- 3. GitHub raw fallback (main branch)
    local okGit = pcall(function()
        local s = game:HttpGet(CONFIG.KeySystemGit .. "?t=" .. tostring(os.time()))
        local fn, compileErr = loadstring(s)
        if fn then
            fn()
        else
            error(compileErr or "Failed to compile keysystem from GitHub")
        end
    end)
    if okGit then return end

    -- 4. GitHub raw fallback (refs/heads/main)
    pcall(function()
        local s = game:HttpGet(CONFIG.KeySystemGitAlt .. "?t=" .. tostring(os.time()))
        local fn = loadstring(s)
        if fn then fn() end
    end)
end

-- Helper to purge invalid or expired cached keys
local function InvalidateKey()
    pcall(function()
        if isfile and delfile and isfile(CONFIG.KeySavePath) then
            delfile(CONFIG.KeySavePath)
        end
    end)
    genv.script_key = nil
    genv.__MELLOW_ACTIVE_KEY = nil
    _G.script_key = nil
end

-- Read active global key or cached key
local currentKey = SanitizeKey(genv.script_key or _G.script_key or genv.__MELLOW_ACTIVE_KEY or (type(script_key) == "string" and script_key or ""))
if #currentKey == 0 and isfile and readfile and isfile(CONFIG.KeySavePath) then
    pcall(function()
        local cached = readfile(CONFIG.KeySavePath)
        currentKey = SanitizeKey(cached)
    end)
end

-- No key saved? Don't open the Key System yet. Try FlowAuth without a key first:
-- keyless scripts start straight away, key-gated ones fail and THEN the Key System opens.
local hasKey = type(currentKey) == "string" and #currentKey >= 8
if not hasKey then
    currentKey = ""
end
genv.__MELLOW_KEYLESS_TRIED = not hasKey

if hasKey then
    -- Persist & propagate active key before running any FlowAuth bootstrapper
    pcall(function()
        if makefolder and isfolder and not isfolder("MellowHub") then
            makefolder("MellowHub")
        end
        if writefile then
            writefile(CONFIG.KeySavePath, currentKey)
        end
    end)
    genv.script_key = currentKey
    genv.__MELLOW_ACTIVE_KEY = currentKey
    _G.script_key = currentKey
end

-- Game mapping database (by PlaceId and GameId/UniverseId)
local placeId = game.PlaceId
local gameId = game.GameId

-- Blox Fruits scripts offered by the selector. Add more entries here; the
-- UI lists them in this order and Auto Save remembers the chosen Id.
local BloxFruitsScripts = {
    {
        Id          = "Kaitun 1-Max",
        Name        = "Kaitun 1-Max",
        Description = "Auto level 1 to max: quests, raids, fruits, fighting styles and events.",
        Loader      = "https://flowauth.net/v1/loaders/600437bed3ba389c5af074768ce19562.lua",
        Local       = "Mellow Hub/Games/Blox Fruits/Script/Kaitun 1-Max Blox Fruits.lua",
    },
}

local BloxFruits = {
    Name    = "Blox Fruits",
    Loader  = BloxFruitsScripts[1].Loader,
    Local   = BloxFruitsScripts[1].Local,
    Scripts = BloxFruitsScripts,
}

local GameLoadersByPlace = {
    [2753915549]      = BloxFruits, -- Blox Fruits (Sea 1)
    [85211729168715]  = BloxFruits, -- Blox Fruits (Sea 1 - Flagged)
    [4442272183]      = BloxFruits, -- Blox Fruits (Sea 2)
    [79091703265657]  = BloxFruits, -- Blox Fruits (Sea 2 - Flagged)
    [7449423635]      = BloxFruits, -- Blox Fruits (Sea 3)
    [100117331123089] = BloxFruits, -- Blox Fruits (Sea 3 - Flagged)
    [87039211657390]  = { Name = "Arise: Crossover", Loader = "https://flowauth.net/v1/loaders/8ca841c1157f170b84ef0567d3579b05.lua", Local = "Mellow Hub/Games/Arise Crossover/Script/Main Arise Crossover.lua" },
    [131716211654599] = { Name = "Fisch", Loader = "https://flowauth.net/v1/loaders/fa5ee95712f7a820e8041dde2fe9906a.lua", Local = "Mellow Hub/Games/Fisch/Script/Main Fisch.lua" },
    [16732694052]     = { Name = "Fisch (Legacy)", Loader = "https://flowauth.net/v1/loaders/fa5ee95712f7a820e8041dde2fe9906a.lua" },
    [111475355188494] = { Name = "Murder Arena", Loader = "https://flowauth.net/v1/loaders/c45785eb88ed947f15998d22b7857d37.lua", Local = "Mellow Hub/Games/Murder Arena/Script/Main Murder Arena.lua" },
    [17387122165]     = { Name = "Murder Arena (Legacy)", Loader = "https://flowauth.net/v1/loaders/c45785eb88ed947f15998d22b7857d37.lua" },
    [77900175935766]  = { Name = "Survive Your Ideas (Lobby)", Loader = "https://flowauth.net/v1/loaders/5e669577bc35836fd20632e4cd71fe54.lua", Local = "Mellow Hub/Games/Survive Your Ideas/Script/Survive Your Ideas.lua" },
    [109001332046330] = { Name = "Survive Your Ideas (Arena)", Loader = "https://flowauth.net/v1/loaders/5e669577bc35836fd20632e4cd71fe54.lua", Local = "Mellow Hub/Games/Survive Your Ideas/Script/Survive Your Ideas.lua" },
    [120219252362013] = { Name = "Throw Food for Animals", Loader = "https://flowauth.net/v1/loaders/f0d6865eec6ae57208bb9e00e494a1a4.lua", Local = "Mellow Hub/Games/Throw Food for Animals Game/Script/Main throw food for animals.lua" },
    [8304191830]      = { Name = "Anime Adventures (Lobby)", Loader = "https://flowauth.net/v1/loaders/086ef34d1ec461daffe4f496bb4c347c.lua", Local = "Mellow Hub/Games/Anime Adventure/Script/Main Anime Adventure.lua" },
    [14229839966]     = { Name = "Anime Adventures (Match)", Loader = "https://flowauth.net/v1/loaders/086ef34d1ec461daffe4f496bb4c347c.lua", Local = "Mellow Hub/Games/Anime Adventure/Script/Main Anime Adventure.lua" },
    [114326934417838] = { Name = "Break and Steal an Egg", Loader = "https://flowauth.net/v1/loaders/08a356197fd2cd4fcbf1fff314011930.lua", Local = "Mellow Hub/Games/Break and Steal an Egg/Script/Break and Steal an Egg.lua" },
    [107573139811370] = { Name = "Anime Crusaders X (Lobby)", Loader = "https://flowauth.net/v1/loaders/34b4fa93ce64194fa79d1631b465d296.lua", Local = "Mellow Hub/Games/Anime Crusaders X/Script/Main Anime Crusaders X.lua" },
    [72115712027203]  = { Name = "Anime Crusaders X (Match)", Loader = "https://flowauth.net/v1/loaders/34b4fa93ce64194fa79d1631b465d296.lua", Local = "Mellow Hub/Games/Anime Crusaders X/Script/Main Anime Crusaders X.lua" },
    [82961470083571]  = { Name = "Anime Crusaders X (Time Machine)", Loader = "https://flowauth.net/v1/loaders/34b4fa93ce64194fa79d1631b465d296.lua", Local = "Mellow Hub/Games/Anime Crusaders X/Script/Main Anime Crusaders X.lua" },
    [85576197307056]  = { Name = "Practical Basketball (PlayNow)", Loader = "https://flowauth.net/v1/loaders/b0ee1ec1e9df6c65abdedd1aadddabca.lua", Local = "Mellow Hub/Games/Practical Basketball/Script/Main Practical Basketball.lua" },
    [80681221431821]  = { Name = "Practical Basketball (Main)", Loader = "https://flowauth.net/v1/loaders/b0ee1ec1e9df6c65abdedd1aadddabca.lua", Local = "Mellow Hub/Games/Practical Basketball/Script/Main Practical Basketball.lua" },
    [118669925076970] = { Name = "Practical Basketball (Park)", Loader = "https://flowauth.net/v1/loaders/b0ee1ec1e9df6c65abdedd1aadddabca.lua", Local = "Mellow Hub/Games/Practical Basketball/Script/Main Practical Basketball.lua" },
    [115776365257536] = { Name = "Practical Basketball (Plaza)", Loader = "https://flowauth.net/v1/loaders/b0ee1ec1e9df6c65abdedd1aadddabca.lua", Local = "Mellow Hub/Games/Practical Basketball/Script/Main Practical Basketball.lua" },
    [104645279125178] = { Name = "Practical Basketball (Rec)", Loader = "https://flowauth.net/v1/loaders/b0ee1ec1e9df6c65abdedd1aadddabca.lua", Local = "Mellow Hub/Games/Practical Basketball/Script/Main Practical Basketball.lua" },
    [79672855812610]  = { Name = "Practical Basketball (Rec Queue)", Loader = "https://flowauth.net/v1/loaders/b0ee1ec1e9df6c65abdedd1aadddabca.lua", Local = "Mellow Hub/Games/Practical Basketball/Script/Main Practical Basketball.lua" },
    [138505112166361] = { Name = "Practical Basketball (Blacktop)", Loader = "https://flowauth.net/v1/loaders/b0ee1ec1e9df6c65abdedd1aadddabca.lua", Local = "Mellow Hub/Games/Practical Basketball/Script/Main Practical Basketball.lua" },
    [78438427735992]  = { Name = "Practical Basketball (Blacktop Matchmaking)", Loader = "https://flowauth.net/v1/loaders/b0ee1ec1e9df6c65abdedd1aadddabca.lua", Local = "Mellow Hub/Games/Practical Basketball/Script/Main Practical Basketball.lua" },
    [113883239895081] = { Name = "Practical Basketball (League)", Loader = "https://flowauth.net/v1/loaders/b0ee1ec1e9df6c65abdedd1aadddabca.lua", Local = "Mellow Hub/Games/Practical Basketball/Script/Main Practical Basketball.lua" },
    [119587547774646] = { Name = "Practical Basketball (Private Gym)", Loader = "https://flowauth.net/v1/loaders/b0ee1ec1e9df6c65abdedd1aadddabca.lua", Local = "Mellow Hub/Games/Practical Basketball/Script/Main Practical Basketball.lua" },
    [133311125103681] = { Name = "Practical Basketball (Large Private Gym)", Loader = "https://flowauth.net/v1/loaders/b0ee1ec1e9df6c65abdedd1aadddabca.lua", Local = "Mellow Hub/Games/Practical Basketball/Script/Main Practical Basketball.lua" },
    [137939444694121] = { Name = "Practical Basketball (Public Gym)", Loader = "https://flowauth.net/v1/loaders/b0ee1ec1e9df6c65abdedd1aadddabca.lua", Local = "Mellow Hub/Games/Practical Basketball/Script/Main Practical Basketball.lua" },
    [137269396533485] = { Name = "Practical Basketball (Build Creator)", Loader = "https://flowauth.net/v1/loaders/b0ee1ec1e9df6c65abdedd1aadddabca.lua", Local = "Mellow Hub/Games/Practical Basketball/Script/Main Practical Basketball.lua" },
    [106120159518740] = { Name = "Practical Basketball (Learn PB)", Loader = "https://flowauth.net/v1/loaders/b0ee1ec1e9df6c65abdedd1aadddabca.lua", Local = "Mellow Hub/Games/Practical Basketball/Script/Main Practical Basketball.lua" },
    [104067066727140] = { Name = "Vox Seas", Loader = "https://flowauth.net/v1/loaders/2fc5273ab6935565c4f573acbc8d23f5.lua", Local = "Mellow Hub/Games/Vox Seas/Script/Main Vox Seas.lua" },
    [134649509355224] = { Name = "Snipe For Animals", Loader = "https://flowauth.net/v1/loaders/4b90917b2bbb55287985aa3bd70cce12.lua", Local = "Mellow Hub/Games/Snipe For Animals/Script/Main Snipe For Animals.lua" },
    [129516203408961] = { Name = "Barber Empire", Loader = "https://flowauth.net/v1/loaders/820fbfff2ee4abfe2c215fdf6fef43a5.lua", Local = "Mellow Hub/Games/Barber Empire/Script/Main Barber Empire.lua" },
    [86473586185495] = { Name = "Chop a Tree and Grow an Egg", Loader = "https://flowauth.net/v1/loaders/36073ecd0ba9a90d845407f6be0068bf.lua", Local = "Mellow Hub/Games/Chop a Tree and Grow an Egg/Script/Main Chop a Tree and Grow an Egg.lua" },
    [127888232241302] = { Name = "Anime Pixel Legends", Loader = "https://flowauth.net/v1/loaders/fe646da55178067a33fa287b69f28ed4.lua", Local = "Mellow Hub/Games/Anime Pixel Legends/Script/Main Anime Pixel Legends.lua" },
    [115862955981341] = { Name = "Road to Area 51", Loader = "https://flowauth.net/v1/loaders/199eef9f31fb5dc5539d18552b75723d.lua", Local = "Mellow Hub/Games/Road to Area 51/Script/Main Road to Area 51.lua" },
    [134359460940511] = { Name = "Shinobi Origins", Loader = "https://flowauth.net/v1/loaders/b8ceee401403cda196cfdcb903190834.lua", Local = "Mellow Hub/Games/Shinobi Origins/Script/Main Shinobi Origins.lua" },
    [90835372604018] = { Name = "Shinobi Origins (Sand Village)", Loader = "https://flowauth.net/v1/loaders/b8ceee401403cda196cfdcb903190834.lua", Local = "Mellow Hub/Games/Shinobi Origins/Script/Main Shinobi Origins.lua" },
}

local GameLoadersByUniverse = {
    [994732206]   = BloxFruits,                           -- Blox Fruits
    [7074860883]  = GameLoadersByPlace[87039211657390],   -- Arise Crossover
    [5750914919]  = GameLoadersByPlace[131716211654599],  -- Fisch
    [6463935272]  = GameLoadersByPlace[111475355188494],  -- Murder Arena
    [10769671316] = GameLoadersByPlace[77900175935766],   -- Survive Your Ideas
    [10766972131] = GameLoadersByPlace[120219252362013],  -- Throw Food for Animals
    [3183403065]  = GameLoadersByPlace[8304191830],       -- Anime Adventures
    [7660436108]  = GameLoadersByPlace[107573139811370],  -- Anime Crusaders X
    [7529591378]  = GameLoadersByPlace[85576197307056],   -- Practical Basketball
    [7174773198]  = GameLoadersByPlace[104067066727140],  -- Vox Seas
    [10776692342] = GameLoadersByPlace[134649509355224],  -- Snipe For Animals
    [10773971368] = GameLoadersByPlace[129516203408961],  -- Barber Empire
    [10774649708] = GameLoadersByPlace[86473586185495],  -- Chop a Tree and Grow an Egg
    [10774764208] = GameLoadersByPlace[127888232241302],  -- Anime Pixel Legends
    [10776816185] = GameLoadersByPlace[115862955981341],  -- Road to Area 51
    [10773435967] = GameLoadersByPlace[134359460940511],  -- Shinobi Origins
}

local target = GameLoadersByPlace[placeId] or GameLoadersByUniverse[gameId]

local function isKeyError(err)
    if not err then return false end
    local errStr = string.lower(tostring(err))
    return string.find(errStr, "premium", 1, true) ~= nil
        or string.find(errStr, "invalid", 1, true) ~= nil
        or string.find(errStr, "key_invalid", 1, true) ~= nil
        or string.find(errStr, "key_expired", 1, true) ~= nil
        or string.find(errStr, "expired", 1, true) ~= nil
        or string.find(errStr, "hwid", 1, true) ~= nil
        or string.find(errStr, "unauthorized", 1, true) ~= nil
        or string.find(errStr, "flowauth:", 1, true) ~= nil
end

-- Show the Key System when FlowAuth refused the key, or when we ran without a key
-- and the loader failed (that script needs a key).
local function needsKeySystem(err)
    return isKeyError(err) or not hasKey
end

-- Name shown on the loading screen: "Anime Crusaders X (Lobby)" -> "Anime Crusaders X"
local displayName = target and string.gsub(target.Name, "%s*%b()", "") or "Mellow Hub"

local function RunFlowAuthLoader(url, label)
    local k = hasKey and currentKey or nil -- keyless run: send no key at all
    genv.script_key = k
    genv.__MELLOW_ACTIVE_KEY = k
    _G.script_key = k

    Loading.Fetching(label)
    local s = game:HttpGet(url)
    Loading.Compiling()
    Loading.Breathe(1)
    local fn, compileErr = loadstring(s)
    if not fn then
        error(compileErr or "Failed to compile loader")
    end
    -- FlowAuth's own start-up takes ~20 s in several stalls; the bar keeps moving
    -- between them, then the hub's real steps take it from 80% to 100%
    Loading.Booting(hasKey)
    Loading.Breathe(2)
    local ret = fn(k)
    -- Restore active key immediately after FlowAuth bootstrapper wipes script_key
    genv.script_key = k
    genv.__MELLOW_ACTIVE_KEY = k
    _G.script_key = k
    return ret
end

local function ExecuteScript()
    -- Blox Fruits and any game with a script list: choose (or unselect) before loading
    local selectedScript = nil
    if target and type(target.Scripts) == "table" and #target.Scripts > 0 then
        local ok, choice = pcall(ShowScriptSelector, string.gsub(target.Name, "%s*%b()", ""), target.Scripts)
        if not ok then
            warn("[Mellow Hub] Script selector failed: " .. tostring(choice) .. " - using the first script")
            choice = target.Scripts[1]
        end
        if not choice then
            print("[Mellow Hub] Script selection closed. Nothing loaded.")
            return
        end
        selectedScript = choice
    end
    local loadUrl = (selectedScript and selectedScript.Loader) or (target and target.Loader)
    local localPath = (selectedScript and selectedScript.Local) or (target and target.Local)
    local scriptTitle = (selectedScript and selectedScript.Name) or displayName
    local loadingPill = target and (displayName .. (selectedScript and ("  |  " .. selectedScript.Name) or "")) or "Universal"

    pcall(Loading.Show, displayName, loadingPill)
    Loading.Set(0.1, hasKey and "Saved key found" or "No saved key, trying keyless...")
    Loading.Breathe(3) -- let the screen fade in before the heavy work starts
    Loading.Preflight()

    if target then
        -- 1. Game FlowAuth Protected Loader
        local success, err = false, "No dedicated loader URL"
        if type(loadUrl) == "string" and #loadUrl > 0 then
            success, err = pcall(RunFlowAuthLoader, loadUrl)
        end

        -- 2. Project FlowAuth Loader fallback
        if not success then
            if isKeyError(err) then
                print("[Mellow Hub] Key required/invalid (" .. tostring(err) .. "). Opening Key System...")
                Loading.Finish(false, "Key required - opening Key System...")
                InvalidateKey()
                OpenKeySystem()
                return
            end

            warn("[Mellow Hub] Game loader failed, trying project loader: " .. tostring(err))
            success, err = pcall(RunFlowAuthLoader, CONFIG.ProjectLoader, "Trying backup loader...")
        end

        -- 3. Local Script Fallback (for offline dev)
        if not success and localPath and isfile and isfile(localPath) then
            warn("[Mellow Hub] FlowAuth network loader failed, loading from local dev copy...")
            Loading.Set(0.6, "Loading local copy...")
            local okLocal, errLocal = pcall(function() loadfile(localPath)() end)
            if okLocal then Loading.Returned() else Loading.Finish(false, "Local copy failed") end
            if not okLocal then error(errLocal) end
            genv.MELLOW_HUB_LOADED = true
            _G.MELLOW_HUB_LOADED = true
            return
        end

        if not success then
            warn("[Mellow Hub] Execution failed: " .. tostring(err))
            if needsKeySystem(err) then
                Loading.Finish(false, "Key required - opening Key System...")
                InvalidateKey()
                OpenKeySystem()
            else
                Loading.Finish(false, "Failed to start " .. scriptTitle)
                Notify("Mellow Hub", "Failed to start " .. scriptTitle .. ": " .. string.sub(tostring(err), 1, 90), 6)
            end
        else
            Loading.Returned() -- finishes once the hub window stops building
            genv.MELLOW_HUB_LOADED = true
            _G.MELLOW_HUB_LOADED = true
        end
    else
        -- Place not recognized: load project loader or notify
        local success, err = pcall(RunFlowAuthLoader, CONFIG.ProjectLoader, "Fetching Mellow Hub...")
        if not success then
            if needsKeySystem(err) then
                Loading.Finish(false, "Key required - opening Key System...")
                InvalidateKey()
                OpenKeySystem()
            else
                Loading.Finish(false, "Game not supported yet")
                Notify("Mellow Hub", "Game not supported yet! Join Discord to request games: dc.gg/getmellow", 6)
            end
        else
            Loading.Returned()
            genv.MELLOW_HUB_LOADED = true
            _G.MELLOW_HUB_LOADED = true
        end
    end
end

ExecuteScript()
