-- c:\Users\djalil\Desktop\Mellow Studios\Mellow Hub\Loader\Loader.lua
--[[
    ════════════════════════════════════════════════════════════════════════════
    MELLOW HUB — OFFICIAL UNIVERSAL LOADER (v3.0)
    ════════════════════════════════════════════════════════════════════════════
    Gateway       : FlowAuth (Project ID: 7664 — Linkvertise Gateway)
    FlowAuth Load : https://flowauth.net/v1/loaders/Mellow-Hub.lua
    Official Site : https://mellow-hub-official.vercel.app
    Discord       : https://dc.gg/getmellow
    Supported     : Anime Crusaders X, Anime Adventures, Arise Crossover, Break and Steal an Egg, Fisch, Murder Arena, Practical Basketball, Survive Your Ideas, Vox Seas, Throw Food for Animals, Snipe For Animals, Barber Empire, Anime Pixel Legends, Chop a Tree and Grow an Egg, Shinobi Origins, Road to Area 51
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
    IconAssetId     = "rbxassetid://96458918087663"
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

local GameLoadersByPlace = {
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
    pcall(Loading.Show, displayName, target and displayName or "Universal")
    Loading.Set(0.1, hasKey and "Saved key found" or "No saved key, trying keyless...")
    Loading.Breathe(3) -- let the screen fade in before the heavy work starts
    Loading.Preflight()

    if target then
        -- 1. Game FlowAuth Protected Loader
        local success, err = false, "No dedicated loader URL"
        if type(target.Loader) == "string" and #target.Loader > 0 then
            success, err = pcall(RunFlowAuthLoader, target.Loader)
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
        if not success and target.Local and isfile and isfile(target.Local) then
            warn("[Mellow Hub] FlowAuth network loader failed, loading from local dev copy...")
            Loading.Set(0.6, "Loading local copy...")
            local okLocal, errLocal = pcall(function() loadfile(target.Local)() end)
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
                Loading.Finish(false, "Failed to start " .. displayName)
                Notify("Mellow Hub", "Failed to start " .. target.Name .. ": " .. string.sub(tostring(err), 1, 90), 6)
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
