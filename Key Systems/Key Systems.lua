-- c:\Users\djalil\Desktop\Mellow Studios\Mellow Hub\Key Systems\Key Systems.lua
--[[
    ════════════════════════════════════════════════════════════════════════════
    MELLOW HUB — OFFICIAL KEY SYSTEM (v4.0) • MELLOW ALPHA UI ARCHITECTURE
    ════════════════════════════════════════════════════════════════════════════
    Gateway  : FlowAuth (Project ID: 7664)
    Get Key  : https://mellow-hub-official.vercel.app/#getkey
    Discord  : https://dc.gg/getmellow
    Website  : https://mellow-hub-official.vercel.app
    ════════════════════════════════════════════════════════════════════════════
--]]

local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local GuiService       = game:GetService("GuiService")
local Players          = game:GetService("Players")
local CoreGui          = game:GetService("CoreGui")
local StarterGui       = game:GetService("StarterGui")
local RunService       = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer or Players.PlayerAdded:Wait()
local genv = (typeof(getgenv) == "function" and getgenv()) or _G

local CONFIG = {
    HubName       = "Mellow Hub",
    Version       = "v4.0",
    ProjectId     = "7664",
    ProjectHash   = "9bfa926772e8b1e2f31f67cd4dc4e7ab",
    GetKeyUrl     = "https://mellow-hub-official.vercel.app/#getkey",
    DiscordUrl    = "https://dc.gg/getmellow",
    SavePath      = "MellowHub/Key.txt",
    SaveDir       = "MellowHub",
    LoaderProject = "https://flowauth.net/v1/loaders/Mellow-Hub.lua",
    MellowLogo    = "rbxassetid://96458918087663",
}

-- Complete Game Loader Registry (28 Place IDs + 8 Universe IDs)
local GameLoadersByPlace = {
    [2753915549]      = { Name = "Blox Fruits", Loader = "https://flowauth.net/v1/loaders/600437bed3ba389c5af074768ce19562.lua", Local = "Mellow Hub/Games/Blox Fruits/Script/Kaitun 1-Max Blox Fruits.lua" },
    [85211729168715]  = { Name = "Blox Fruits", Loader = "https://flowauth.net/v1/loaders/600437bed3ba389c5af074768ce19562.lua", Local = "Mellow Hub/Games/Blox Fruits/Script/Kaitun 1-Max Blox Fruits.lua" },
    [4442272183]      = { Name = "Blox Fruits", Loader = "https://flowauth.net/v1/loaders/600437bed3ba389c5af074768ce19562.lua", Local = "Mellow Hub/Games/Blox Fruits/Script/Kaitun 1-Max Blox Fruits.lua" },
    [79091703265657]  = { Name = "Blox Fruits", Loader = "https://flowauth.net/v1/loaders/600437bed3ba389c5af074768ce19562.lua", Local = "Mellow Hub/Games/Blox Fruits/Script/Kaitun 1-Max Blox Fruits.lua" },
    [7449423635]      = { Name = "Blox Fruits", Loader = "https://flowauth.net/v1/loaders/600437bed3ba389c5af074768ce19562.lua", Local = "Mellow Hub/Games/Blox Fruits/Script/Kaitun 1-Max Blox Fruits.lua" },
    [100117331123089] = { Name = "Blox Fruits", Loader = "https://flowauth.net/v1/loaders/600437bed3ba389c5af074768ce19562.lua", Local = "Mellow Hub/Games/Blox Fruits/Script/Kaitun 1-Max Blox Fruits.lua" },
    [87039211657390]  = { Name = "Arise: Crossover",                        Loader = "https://flowauth.net/v1/loaders/8ca841c1157f170b84ef0567d3579b05.lua", Local = "Mellow Hub/Games/Arise Crossover/Script/Main Arise Crossover.lua" },
    [131716211654599] = { Name = "Fisch",                                   Loader = "https://flowauth.net/v1/loaders/fa5ee95712f7a820e8041dde2fe9906a.lua", Local = "Mellow Hub/Games/Fisch/Script/Main Fisch.lua" },
    [16732694052]     = { Name = "Fisch",                                   Loader = "https://flowauth.net/v1/loaders/fa5ee95712f7a820e8041dde2fe9906a.lua", Local = "Mellow Hub/Games/Fisch/Script/Main Fisch.lua" },
    [111475355188494] = { Name = "Murder Arena",                            Loader = "https://flowauth.net/v1/loaders/c45785eb88ed947f15998d22b7857d37.lua", Local = "Mellow Hub/Games/Murder Arena/Script/Main Murder Arena.lua" },
    [17387122165]     = { Name = "Murder Arena",                            Loader = "https://flowauth.net/v1/loaders/c45785eb88ed947f15998d22b7857d37.lua", Local = "Mellow Hub/Games/Murder Arena/Script/Main Murder Arena.lua" },
    [77900175935766]  = { Name = "Survive Your Ideas",                      Loader = "https://flowauth.net/v1/loaders/5e669577bc35836fd20632e4cd71fe54.lua", Local = "Mellow Hub/Games/Survive Your Ideas/Script/Survive Your Ideas.lua" },
    [109001332046330] = { Name = "Survive Your Ideas",                      Loader = "https://flowauth.net/v1/loaders/5e669577bc35836fd20632e4cd71fe54.lua", Local = "Mellow Hub/Games/Survive Your Ideas/Script/Survive Your Ideas.lua" },
    [120219252362013] = { Name = "Throw Food for Animals",                  Loader = "https://flowauth.net/v1/loaders/f0d6865eec6ae57208bb9e00e494a1a4.lua", Local = "Mellow Hub/Games/Throw Food for Animals Game/Script/Main throw food for animals.lua" },
    [8304191830]      = { Name = "Anime Adventures",                        Loader = "https://flowauth.net/v1/loaders/086ef34d1ec461daffe4f496bb4c347c.lua", Local = "Mellow Hub/Games/Anime Adventure/Script/Main Anime Adventure.lua" },
    [14229839966]     = { Name = "Anime Adventures",                        Loader = "https://flowauth.net/v1/loaders/086ef34d1ec461daffe4f496bb4c347c.lua", Local = "Mellow Hub/Games/Anime Adventure/Script/Main Anime Adventure.lua" },
    [114326934417838] = { Name = "Break and Steal an Egg",                  Loader = "https://flowauth.net/v1/loaders/08a356197fd2cd4fcbf1fff314011930.lua", Local = "Mellow Hub/Games/Break and Steal an Egg/Script/Break and Steal an Egg.lua" },
    [107573139811370] = { Name = "Anime Crusaders X",                       Loader = "https://flowauth.net/v1/loaders/34b4fa93ce64194fa79d1631b465d296.lua", Local = "Mellow Hub/Games/Anime Crusaders X/Script/Main Anime Crusaders X.lua" },
    [72115712027203]  = { Name = "Anime Crusaders X (Match)",               Loader = "https://flowauth.net/v1/loaders/34b4fa93ce64194fa79d1631b465d296.lua", Local = "Mellow Hub/Games/Anime Crusaders X/Script/Main Anime Crusaders X.lua" },
    [82961470083571]  = { Name = "Anime Crusaders X (Time Machine)",        Loader = "https://flowauth.net/v1/loaders/34b4fa93ce64194fa79d1631b465d296.lua", Local = "Mellow Hub/Games/Anime Crusaders X/Script/Main Anime Crusaders X.lua" },
    [85576197307056]  = { Name = "Practical Basketball (PlayNow)",          Loader = "https://flowauth.net/v1/loaders/b0ee1ec1e9df6c65abdedd1aadddabca.lua", Local = "Mellow Hub/Games/Practical Basketball/Script/Main Practical Basketball.lua" },
    [80681221431821]  = { Name = "Practical Basketball",                    Loader = "https://flowauth.net/v1/loaders/b0ee1ec1e9df6c65abdedd1aadddabca.lua", Local = "Mellow Hub/Games/Practical Basketball/Script/Main Practical Basketball.lua" },
    [118669925076970] = { Name = "Practical Basketball (Park)",             Loader = "https://flowauth.net/v1/loaders/b0ee1ec1e9df6c65abdedd1aadddabca.lua", Local = "Mellow Hub/Games/Practical Basketball/Script/Main Practical Basketball.lua" },
    [115776365257536] = { Name = "Practical Basketball (Plaza)",            Loader = "https://flowauth.net/v1/loaders/b0ee1ec1e9df6c65abdedd1aadddabca.lua", Local = "Mellow Hub/Games/Practical Basketball/Script/Main Practical Basketball.lua" },
    [104645279125178] = { Name = "Practical Basketball (Rec)",              Loader = "https://flowauth.net/v1/loaders/b0ee1ec1e9df6c65abdedd1aadddabca.lua", Local = "Mellow Hub/Games/Practical Basketball/Script/Main Practical Basketball.lua" },
    [79672855812610]  = { Name = "Practical Basketball (Rec Queue)",        Loader = "https://flowauth.net/v1/loaders/b0ee1ec1e9df6c65abdedd1aadddabca.lua", Local = "Mellow Hub/Games/Practical Basketball/Script/Main Practical Basketball.lua" },
    [138505112166361] = { Name = "Practical Basketball (Blacktop)",         Loader = "https://flowauth.net/v1/loaders/b0ee1ec1e9df6c65abdedd1aadddabca.lua", Local = "Mellow Hub/Games/Practical Basketball/Script/Main Practical Basketball.lua" },
    [78438427735992]  = { Name = "Practical Basketball (Matchmaking)",      Loader = "https://flowauth.net/v1/loaders/b0ee1ec1e9df6c65abdedd1aadddabca.lua", Local = "Mellow Hub/Games/Practical Basketball/Script/Main Practical Basketball.lua" },
    [113883239895081] = { Name = "Practical Basketball (League)",           Loader = "https://flowauth.net/v1/loaders/b0ee1ec1e9df6c65abdedd1aadddabca.lua", Local = "Mellow Hub/Games/Practical Basketball/Script/Main Practical Basketball.lua" },
    [119587547774646] = { Name = "Practical Basketball (Private Gym)",      Loader = "https://flowauth.net/v1/loaders/b0ee1ec1e9df6c65abdedd1aadddabca.lua", Local = "Mellow Hub/Games/Practical Basketball/Script/Main Practical Basketball.lua" },
    [133311125103681] = { Name = "Practical Basketball (Large Gym)",        Loader = "https://flowauth.net/v1/loaders/b0ee1ec1e9df6c65abdedd1aadddabca.lua", Local = "Mellow Hub/Games/Practical Basketball/Script/Main Practical Basketball.lua" },
    [137939444694121] = { Name = "Practical Basketball (Public Gym)",       Loader = "https://flowauth.net/v1/loaders/b0ee1ec1e9df6c65abdedd1aadddabca.lua", Local = "Mellow Hub/Games/Practical Basketball/Script/Main Practical Basketball.lua" },
    [137269396533485] = { Name = "Practical Basketball (Build Creator)",    Loader = "https://flowauth.net/v1/loaders/b0ee1ec1e9df6c65abdedd1aadddabca.lua", Local = "Mellow Hub/Games/Practical Basketball/Script/Main Practical Basketball.lua" },
    [106120159518740] = { Name = "Practical Basketball (Learn PB)",         Loader = "https://flowauth.net/v1/loaders/b0ee1ec1e9df6c65abdedd1aadddabca.lua", Local = "Mellow Hub/Games/Practical Basketball/Script/Main Practical Basketball.lua" },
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
    [994732206]   = GameLoadersByPlace[2753915549],      -- Blox Fruits
    [7074860883]  = GameLoadersByPlace[87039211657390],   -- Arise: Crossover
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

local DetectedGame = GameLoadersByPlace[game.PlaceId] or GameLoadersByUniverse[game.GameId]
local DetectedGameName = DetectedGame and DetectedGame.Name or "Universal Loader"

-- ── Key Sanitization & Persistence ──────────────────────────────────────────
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

local function SaveKeyToDisk(keyStr)
    pcall(function()
        if makefolder and isfolder and not isfolder(CONFIG.SaveDir) then
            makefolder(CONFIG.SaveDir)
        end
        if writefile then
            writefile(CONFIG.SavePath, keyStr)
        end
    end)
end

local function PurgeCachedKey()
    pcall(function()
        if isfile and delfile and isfile(CONFIG.SavePath) then
            delfile(CONFIG.SavePath)
        end
    end)
    genv.script_key = nil
    genv.__MELLOW_ACTIVE_KEY = nil
    _G.script_key = nil
end

local function SetActiveKey(keyStr)
    genv.script_key = keyStr
    genv.__MELLOW_ACTIVE_KEY = keyStr
    _G.script_key = keyStr
end

local function SystemNotify(title, text, duration)
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title    = title or "Mellow Hub",
            Text     = text or "",
            Duration = duration or 4,
            Icon     = CONFIG.MellowLogo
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

-- Name shown on the loading screen: "Anime Crusaders X (Match)" -> "Anime Crusaders X"
local LoadingName = DetectedGame and string.gsub(DetectedGame.Name, "%s*%b()", "") or "Mellow Hub"

local function FormatFlowAuthError(rawErr)
    local errStr = string.lower(tostring(rawErr or ""))
    if string.find(errStr, "expired", 1, true) then
        return "Key expired! Please generate a new key on Mellow Hub."
    elseif string.find(errStr, "hwid", 1, true) then
        return "HWID mismatch! Reset your HWID or generate a new key."
    elseif string.find(errStr, "banned", 1, true) or string.find(errStr, "blacklist", 1, true) then
        return "This key has been revoked. Contact support on Discord."
    elseif string.find(errStr, "invalid_key", 1, true)
        or string.find(errStr, "invalid key", 1, true)
        or string.find(errStr, "premium", 1, true)
        or string.find(errStr, "unauthorized", 1, true) then
        return "Invalid key! Make sure you copied the full key string."
    elseif string.find(errStr, "http", 1, true) or string.find(errStr, "timeout", 1, true) then
        return "Network error reaching FlowAuth. Check connection and retry."
    end
    return "Authentication failed: " .. string.sub(tostring(rawErr), 1, 55)
end

local function IsFlowAuthKeyError(rawErr)
    local errStr = string.lower(tostring(rawErr or ""))
    return string.find(errStr, "flowauth", 1, true) ~= nil
        or string.find(errStr, "invalid", 1, true) ~= nil
        or string.find(errStr, "expired", 1, true) ~= nil
        or string.find(errStr, "hwid", 1, true) ~= nil
        or string.find(errStr, "premium", 1, true) ~= nil
        or string.find(errStr, "unauthorized", 1, true) ~= nil
        or string.find(errStr, "banned", 1, true) ~= nil
end

-- Execute a FlowAuth loader while defending against bootstrapper wiping script_key
local function ExecuteProtectedLoader(loaderUrl, keyStr)
    SaveKeyToDisk(keyStr)
    SetActiveKey(keyStr)

    local ok, err = pcall(function()
        Loading.Fetching(loaderUrl == CONFIG.LoaderProject and DetectedGame and "Trying backup loader..." or nil)
        local source = game:HttpGet(loaderUrl)
        Loading.Compiling()
        Loading.Breathe(1)
        local fn, compileErr = loadstring(source)
        if not fn then
            error(compileErr or "Failed to compile FlowAuth loader")
        end
        Loading.Booting(true)
        Loading.Breathe(2)
        return fn(keyStr)
    end)

    if ok then
        SaveKeyToDisk(keyStr)
        SetActiveKey(keyStr)
    elseif IsFlowAuthKeyError(err) then
        PurgeCachedKey()
    end

    return ok, err
end

local function LaunchHub(keyStr)
    if genv.MELLOW_HUB_LOADED or _G.MELLOW_HUB_LOADED then
        return true
    end

    local activeKey = SanitizeKey(keyStr or genv.script_key or _G.script_key or genv.__MELLOW_ACTIVE_KEY or "")
    if #activeKey > 0 then
        SaveKeyToDisk(activeKey)
        SetActiveKey(activeKey)
    end

    local targetLoader = DetectedGame and DetectedGame.Loader
    if targetLoader then
        local okGame = ExecuteProtectedLoader(targetLoader, activeKey)
        if okGame then
            genv.MELLOW_HUB_LOADED = true
            _G.MELLOW_HUB_LOADED = true
            return true
        end
    end

    local okProj = ExecuteProtectedLoader(CONFIG.LoaderProject, activeKey)
    if okProj then
        genv.MELLOW_HUB_LOADED = true
        _G.MELLOW_HUB_LOADED = true
        return true
    end

    if DetectedGame and DetectedGame.Local and isfile and isfile(DetectedGame.Local) then
        local okLocal = pcall(function()
            local fn = loadfile(DetectedGame.Local)
            if fn then fn() end
        end)
        if okLocal then
            genv.MELLOW_HUB_LOADED = true
            _G.MELLOW_HUB_LOADED = true
            return true
        end
    end

    return false
end

local function VerifyKeyWithFlowAuth(rawKey)
    local candidateKey = SanitizeKey(rawKey)
    if #candidateKey < 8 then
        return false, "Please enter a valid access key!", false
    end

    SaveKeyToDisk(candidateKey)
    SetActiveKey(candidateKey)

    local targetUrl = (DetectedGame and DetectedGame.Loader) or CONFIG.LoaderProject
    local success, result = ExecuteProtectedLoader(targetUrl, candidateKey)

    if not success and targetUrl ~= CONFIG.LoaderProject and not IsFlowAuthKeyError(result) then
        success, result = ExecuteProtectedLoader(CONFIG.LoaderProject, candidateKey)
    end

    if success then
        genv.MELLOW_HUB_LOADED = true
        _G.MELLOW_HUB_LOADED = true
        return true, "Key accepted! Launching " .. DetectedGameName .. "...", true
    end

    return false, FormatFlowAuthError(result), false
end

-- ── Keyless fast path ───────────────────────────────────────────────────────
-- If this script is keyless on FlowAuth, start it without ever showing the GUI.
-- Skipped when the Universal Loader already tried keyless (avoids a double run).
local function TryKeylessLaunch()
    if genv.MELLOW_HUB_LOADED or _G.MELLOW_HUB_LOADED then
        return true
    end
    pcall(Loading.Show, LoadingName, DetectedGame and LoadingName or "Universal")
    Loading.Set(0.1, "No saved key, trying keyless...")
    Loading.Breathe(3)
    Loading.Preflight()
    for _, url in ipairs({ DetectedGame and DetectedGame.Loader, CONFIG.LoaderProject }) do
        if type(url) == "string" and #url > 0 then
            local ok, err = pcall(function()
                Loading.Fetching()
                local source = game:HttpGet(url)
                Loading.Compiling()
                Loading.Breathe(1)
                local fn, compileErr = loadstring(source)
                if not fn then
                    error(compileErr or "Failed to compile FlowAuth loader")
                end
                Loading.Booting(false)
                Loading.Breathe(2)
                return fn()
            end)
            if ok then
                Loading.Returned()
                genv.MELLOW_HUB_LOADED = true
                _G.MELLOW_HUB_LOADED = true
                return true
            end
            if IsFlowAuthKeyError(err) then
                Loading.Finish(false, "Key required - enter your key")
                return false -- key really required: show the GUI
            end
        end
    end
    Loading.Finish(false, "Key required - enter your key")
    return false
end

local alreadyTriedKeyless = genv.__MELLOW_KEYLESS_TRIED
genv.__MELLOW_KEYLESS_TRIED = nil
local savedKey = SanitizeKey(genv.script_key or _G.script_key or genv.__MELLOW_ACTIVE_KEY or "")
if not alreadyTriedKeyless and #savedKey < 8 and TryKeylessLaunch() then
    print("[Mellow Hub] Keyless script, Key System skipped.")
    return
end

-- ════════════════════════════════════════════════════════════════════════════
-- UI CONSTRUCTION — MELLOW ALPHA UI ARCHITECTURE (SOURCE.LUA DESIGN SYSTEM)
-- ════════════════════════════════════════════════════════════════════════════
pcall(function()
    if genv.MellowKeyGui and typeof(genv.MellowKeyGui) == "Instance" then
        genv.MellowKeyGui:Destroy()
    end
    local targetP = (typeof(gethui) == "function" and gethui()) or (RunService:IsStudio() and LocalPlayer:FindFirstChild("PlayerGui")) or CoreGui
    for _, root in ipairs({ targetP, CoreGui, LocalPlayer:FindFirstChild("PlayerGui") }) do
        if root then
            local old = root:FindFirstChild("MellowHub_KeySystem")
            if old then old:Destroy() end
        end
    end
end)

local guiParent = (typeof(gethui) == "function" and gethui())
    or (RunService:IsStudio() and LocalPlayer:WaitForChild("PlayerGui"))
    or CoreGui

local FONT_BOLD   = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Bold, Enum.FontStyle.Normal)
local FONT_MEDIUM = Font.new("rbxasset://fonts/families/GothamSSm.json", Enum.FontWeight.Medium, Enum.FontStyle.Normal)

local THEME = {
    WindowBg     = Color3.fromRGB(13, 24, 33),
    OuterStroke  = Color3.fromRGB(75, 140, 175),
    GlassCard    = Color3.fromRGB(18, 41, 54),
    GlassStroke  = Color3.fromRGB(58, 107, 132),
    InputBg      = Color3.fromRGB(13, 29, 40),
    Placeholder  = Color3.fromRGB(105, 145, 165),
    AccentCyan   = Color3.fromRGB(56, 189, 248),
    AccentIce    = Color3.fromRGB(205, 235, 245),
    AccentSuccess= Color3.fromRGB(52, 211, 153),
    AccentError  = Color3.fromRGB(248, 113, 113),
    TextWhite    = Color3.fromRGB(255, 255, 255),
    TextSub      = Color3.fromRGB(160, 195, 215),
    OverlayShade = Color3.fromRGB(6, 11, 16),
}

local function n(className, props, children, init)
    local inst = Instance.new(className)
    if props then
        for k, v in pairs(props) do
            inst[k] = v
        end
    end
    if children then
        for _, child in ipairs(children) do
            child.Parent = inst
        end
    end
    if init then
        init(inst)
    end
    return inst
end

local function tw(target, dur, props, style, dir)
    local info = TweenInfo.new(dur or 0.2, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out)
    local t = TweenService:Create(target, info, props)
    t:Play()
    return t
end

local function bindMobileTextBox(tb, container)
    if not tb or not tb:IsA("TextBox") then return end
    tb.Active = true
    tb.Selectable = true
    tb.TextEditable = true
    tb.ZIndex = math.max(tb.ZIndex or 1, 6)
    if container and container:IsA("GuiObject") then
        container.Active = true
        container.ZIndex = math.max(container.ZIndex or 1, 5)
    end
    local function focusNow()
        if tb and tb.Parent then
            pcall(function()
                if not tb:IsFocused() then
                    tb:CaptureFocus()
                end
            end)
        end
    end
    local function hookTouch(target)
        target.InputBegan:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.Touch then
                local startP = i.Position
                local moved = false
                local chConn
                chConn = i.Changed:Connect(function()
                    if (i.Position - startP).Magnitude > 14 then
                        moved = true
                    end
                    if i.UserInputState == Enum.UserInputState.End or i.UserInputState == Enum.UserInputState.Cancel then
                        if chConn then chConn:Disconnect() end
                        if not moved and i.UserInputState == Enum.UserInputState.End then
                            task.defer(focusNow)
                        end
                    end
                end)
            elseif target ~= tb and i.UserInputType == Enum.UserInputType.MouseButton1 then
                task.defer(focusNow)
            end
        end)
    end
    hookTouch(tb)
    if container and container ~= tb then
        hookTouch(container)
    end
end

local Camera = workspace.CurrentCamera
local ViewportSize = Camera and Camera.ViewportSize or Vector2.new(1280, 720)
local TargetWidth = math.min(500, ViewportSize.X * 0.92)

local KeyGui = n("ScreenGui", {
    Name = "MellowHub_KeySystem",
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    IgnoreGuiInset = true,
    Parent = guiParent,
})
genv.MellowKeyGui = KeyGui

local Backdrop = n("Frame", {
    Name = "Backdrop",
    Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = THEME.OverlayShade,
    BackgroundTransparency = 1,
    BorderSizePixel = 0,
    Parent = KeyGui,
})

local MainFrame = n("Frame", {
    Name = "MainFrame",
    AnchorPoint = Vector2.new(0.5, 0.5),
    Position = UDim2.fromScale(0.5, 0.5),
    Size = UDim2.fromOffset(TargetWidth, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundColor3 = THEME.WindowBg,
    BackgroundTransparency = 0.02,
    BorderSizePixel = 0,
    ClipsDescendants = true,
    Parent = Backdrop,
}, {
    n("UICorner", { CornerRadius = UDim.new(0, 15) }),
    n("UIStroke", { Color = THEME.OuterStroke, Transparency = 0.72, Thickness = 1.5 }),
    n("UIPadding", {
        PaddingTop = UDim.new(0, 14),
        PaddingBottom = UDim.new(0, 14),
        PaddingLeft = UDim.new(0, 16),
        PaddingRight = UDim.new(0, 16),
    }),
})

local UiScale = n("UIScale", { Name = "UiScale", Parent = MainFrame })
if ViewportSize.Y < 500 then
    UiScale.Scale = math.clamp(ViewportSize.Y / 520, 0.72, 0.96)
elseif ViewportSize.X < 520 then
    UiScale.Scale = math.clamp(ViewportSize.X / 540, 0.75, 0.96)
else
    UiScale.Scale = 1.0
end

local MainLayout = n("UIListLayout", {
    SortOrder = Enum.SortOrder.LayoutOrder,
    Padding = UDim.new(0, 12),
    Parent = MainFrame,
})

-- ── 1. Signature Source.lua Top Header Row ──────────────────────────────────
local HeaderBar = n("Frame", {
    Name = "HeaderBar",
    Size = UDim2.new(1, 0, 0, 38),
    BackgroundTransparency = 1,
    LayoutOrder = 1,
    Parent = MainFrame,
})

-- Circular 36x36 Logo (matching Source.lua lines 619-652)
n("Frame", {
    Size = UDim2.fromOffset(36, 36),
    Position = UDim2.new(0, 0, 0.5, -18),
    BackgroundColor3 = THEME.TextWhite,
    ClipsDescendants = true,
    Parent = HeaderBar,
}, {
    n("UICorner", { CornerRadius = UDim.new(1, 0) }),
    n("UIStroke", { Color = THEME.TextWhite, Transparency = 0.8, Thickness = 1 }),
    n("ImageLabel", {
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromScale(1, 1),
        ScaleType = Enum.ScaleType.Fit,
        Image = CONFIG.MellowLogo,
        BackgroundTransparency = 1,
    }, { n("UICorner", { CornerRadius = UDim.new(1, 0) }) }),
})

-- Title Block (Subtitle + Outlined Pill + Gradient Brand Title)
local TitleStack = n("Frame", {
    Position = UDim2.fromOffset(46, 0),
    Size = UDim2.new(1, -90, 1, 0),
    BackgroundTransparency = 1,
    Parent = HeaderBar,
}, {
    n("UIListLayout", {
        VerticalAlignment = Enum.VerticalAlignment.Center,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 2),
    }),
    n("TextLabel", {
        Name = "HeaderSub",
        Text = "Mellow Alpha UI • " .. DetectedGameName,
        TextSize = 11,
        TextTransparency = 0.25,
        FontFace = FONT_MEDIUM,
        TextColor3 = THEME.TextWhite,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Size = UDim2.new(1, 0, 0, 14),
        BackgroundTransparency = 1,
        LayoutOrder = 1,
    }, {
        n("UIGradient", {
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, THEME.TextWhite),
                ColorSequenceKeypoint.new(1, THEME.TextSub),
            }),
        }),
    }),
    n("Frame", {
        Size = UDim2.new(1, 0, 0, 18),
        BackgroundTransparency = 1,
        LayoutOrder = 2,
    }, {
        n("UIListLayout", {
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            FillDirection = Enum.FillDirection.Horizontal,
            Padding = UDim.new(0, 7),
        }),
        n("Frame", {
            LayoutOrder = 1,
            Size = UDim2.fromOffset(0, 15),
            AutomaticSize = Enum.AutomaticSize.X,
            BackgroundTransparency = 1,
        }, {
            n("UICorner", { CornerRadius = UDim.new(1, 0) }),
            n("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }),
            n("UIStroke", { Color = THEME.TextWhite, Thickness = 0.8 }, {
                n("UIGradient", {
                    Color = ColorSequence.new({
                        ColorSequenceKeypoint.new(0, THEME.TextWhite),
                        ColorSequenceKeypoint.new(0.5, THEME.AccentIce),
                        ColorSequenceKeypoint.new(1, THEME.TextSub),
                    }),
                }),
            }),
            n("TextLabel", {
                Text = "KEY",
                TextSize = 9.5,
                FontFace = FONT_BOLD,
                TextColor3 = THEME.TextWhite,
                AutomaticSize = Enum.AutomaticSize.X,
                Size = UDim2.fromScale(0, 1),
                BackgroundTransparency = 1,
            }),
        }),
        n("TextLabel", {
            Name = "HeaderTitle",
            LayoutOrder = 2,
            Text = CONFIG.HubName,
            TextSize = 15,
            FontFace = FONT_BOLD,
            TextColor3 = THEME.TextWhite,
            AutomaticSize = Enum.AutomaticSize.XY,
            BackgroundTransparency = 1,
        }, {
            n("UIGradient", {
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, THEME.TextWhite),
                    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(215, 235, 245)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(165, 200, 220)),
                }),
            }),
        }),
    }),
})

-- Header Close Pill Button
local CloseBtn = n("TextButton", {
    Name = "CloseBtn",
    Text = "×",
    TextSize = 18,
    FontFace = FONT_BOLD,
    TextColor3 = THEME.TextSub,
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, 0, 0.5, 0),
    Size = UDim2.fromOffset(28, 28),
    BackgroundColor3 = THEME.GlassCard,
    BackgroundTransparency = 0.25,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Parent = HeaderBar,
}, {
    n("UICorner", { CornerRadius = UDim.new(1, 0) }),
    n("UIStroke", { Color = THEME.GlassStroke, Transparency = 0.65, Thickness = 0.8 }),
})

CloseBtn.MouseEnter:Connect(function()
    tw(CloseBtn, 0.16, { BackgroundColor3 = Color3.fromRGB(200, 55, 65), BackgroundTransparency = 0.1, TextColor3 = THEME.TextWhite })
end)
CloseBtn.MouseLeave:Connect(function()
    tw(CloseBtn, 0.16, { BackgroundColor3 = THEME.GlassCard, BackgroundTransparency = 0.25, TextColor3 = THEME.TextSub })
end)
CloseBtn.MouseButton1Click:Connect(function()
    tw(MainFrame, 0.2, { BackgroundTransparency = 1, Size = UDim2.fromOffset(TargetWidth * 0.9, 0) })
    tw(Backdrop, 0.2, { BackgroundTransparency = 1 })
    task.delay(0.22, function()
        if KeyGui and KeyGui.Parent then KeyGui:Destroy() end
    end)
end)

-- ── 2. Center Frosted Panel (Info + Pill Input + Actions) ───────────────────
local CenterCard = n("Frame", {
    Name = "CenterCard",
    Size = UDim2.new(1, 0, 0, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundColor3 = THEME.GlassCard,
    BackgroundTransparency = 0.65,
    BorderSizePixel = 0,
    LayoutOrder = 2,
    Parent = MainFrame,
}, {
    n("UICorner", { CornerRadius = UDim.new(0, 12) }),
    n("UIStroke", { Color = THEME.GlassStroke, Transparency = 0.65, Thickness = 0.8 }),
    n("UIPadding", {
        PaddingTop = UDim.new(0, 14),
        PaddingBottom = UDim.new(0, 14),
        PaddingLeft = UDim.new(0, 14),
        PaddingRight = UDim.new(0, 14),
    }),
    n("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 10) }),
})

local IntroBlock = n("Frame", {
    Size = UDim2.new(1, 0, 0, 0),
    AutomaticSize = Enum.AutomaticSize.Y,
    BackgroundTransparency = 1,
    LayoutOrder = 1,
    Parent = CenterCard,
}, {
    n("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 3) }),
    n("TextLabel", {
        Text = "Authentication Required",
        TextSize = 14,
        FontFace = FONT_BOLD,
        TextColor3 = THEME.TextWhite,
        TextXAlignment = Enum.TextXAlignment.Left,
        Size = UDim2.new(1, 0, 0, 18),
        BackgroundTransparency = 1,
        LayoutOrder = 1,
    }),
    n("TextLabel", {
        Text = "Click Get Key to copy the Mellow Hub Key Page link, finish the FlowAuth steps, then paste your key below.",
        TextSize = 11.5,
        FontFace = FONT_MEDIUM,
        TextColor3 = THEME.TextSub,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextWrapped = true,
        AutomaticSize = Enum.AutomaticSize.Y,
        Size = UDim2.new(1, 0, 0, 0),
        BackgroundTransparency = 1,
        LayoutOrder = 2,
    }),
})

-- Pill Key Input (matching Source.lua pill textbox lines 805-863)
local InputPill = n("Frame", {
    Name = "InputPill",
    Size = UDim2.new(1, 0, 0, 38),
    BackgroundColor3 = THEME.InputBg,
    BackgroundTransparency = 0.15,
    BorderSizePixel = 0,
    LayoutOrder = 2,
    ZIndex = 5,
    Parent = CenterCard,
}, {
    n("UICorner", { CornerRadius = UDim.new(1, 0) }),
})

local InputStroke = n("UIStroke", {
    Color = THEME.GlassStroke,
    Transparency = 0.45,
    Thickness = 1,
    Parent = InputPill,
})

local KeyBox = n("TextBox", {
    Name = "KeyBox",
    Text = "",
    PlaceholderText = "Enter your access key . . .",
    PlaceholderColor3 = THEME.Placeholder,
    TextColor3 = THEME.TextWhite,
    TextSize = 12,
    FontFace = FONT_BOLD,
    TextXAlignment = Enum.TextXAlignment.Left,
    ClearTextOnFocus = false,
    BackgroundTransparency = 1,
    Position = UDim2.fromOffset(14, 0),
    Size = UDim2.new(1, -124, 1, 0),
    ZIndex = 6,
    Parent = InputPill,
})
bindMobileTextBox(KeyBox, InputPill)

KeyBox.Focused:Connect(function()
    tw(InputStroke, 0.16, { Color = THEME.AccentCyan, Transparency = 0.05, Thickness = 1.3 })
end)
KeyBox.FocusLost:Connect(function()
    tw(InputStroke, 0.16, { Color = THEME.GlassStroke, Transparency = 0.45, Thickness = 1 })
end)

local ClearBtn = n("TextButton", {
    Name = "ClearBtn",
    Text = "Clear",
    TextSize = 10.5,
    FontFace = FONT_BOLD,
    TextColor3 = THEME.TextSub,
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -66, 0.5, 0),
    Size = UDim2.fromOffset(46, 24),
    BackgroundColor3 = THEME.GlassCard,
    BackgroundTransparency = 0.25,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    ZIndex = 7,
    Parent = InputPill,
}, {
    n("UICorner", { CornerRadius = UDim.new(1, 0) }),
    n("UIStroke", { Color = THEME.GlassStroke, Transparency = 0.7, Thickness = 0.7 }),
})

local PasteBtn = n("TextButton", {
    Name = "PasteBtn",
    Text = "Paste",
    TextSize = 10.5,
    FontFace = FONT_BOLD,
    TextColor3 = THEME.AccentIce,
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, -8, 0.5, 0),
    Size = UDim2.fromOffset(52, 24),
    BackgroundColor3 = Color3.fromRGB(24, 58, 76),
    BackgroundTransparency = 0.1,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    ZIndex = 7,
    Parent = InputPill,
}, {
    n("UICorner", { CornerRadius = UDim.new(1, 0) }),
    n("UIStroke", { Color = THEME.AccentCyan, Transparency = 0.55, Thickness = 0.8 }),
})

-- Action Buttons Row (Verify & Launch + Get Key)
local ActionRow = n("Frame", {
    Size = UDim2.new(1, 0, 0, 36),
    BackgroundTransparency = 1,
    LayoutOrder = 3,
    Parent = CenterCard,
}, {
    n("UIListLayout", {
        FillDirection = Enum.FillDirection.Horizontal,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 8),
    }),
})

local VerifyBtn = n("TextButton", {
    Name = "VerifyBtn",
    LayoutOrder = 1,
    Text = "Verify & Launch",
    TextSize = 12,
    FontFace = FONT_BOLD,
    TextColor3 = Color3.fromRGB(10, 20, 28),
    Size = UDim2.new(0.6, -4, 1, 0),
    BackgroundColor3 = THEME.TextWhite,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Parent = ActionRow,
}, {
    n("UICorner", { CornerRadius = UDim.new(1, 0) }),
    n("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, THEME.TextWhite),
            ColorSequenceKeypoint.new(1, THEME.AccentIce),
        }),
    }),
})

local GetKeyBtn = n("TextButton", {
    Name = "GetKeyBtn",
    LayoutOrder = 2,
    Text = "Get Key",
    TextSize = 12,
    FontFace = FONT_BOLD,
    TextColor3 = THEME.TextWhite,
    Size = UDim2.new(0.4, -4, 1, 0),
    BackgroundColor3 = THEME.GlassCard,
    BackgroundTransparency = 0.1,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Parent = ActionRow,
}, {
    n("UICorner", { CornerRadius = UDim.new(1, 0) }),
    n("UIStroke", { Color = THEME.GlassStroke, Transparency = 0.25, Thickness = 1 }),
})

-- One slim line for players without a key: free keys are dropped in the Discord.
-- The whole line is the button, so it is easy to hit on a phone.
local FreeKeyRow = n("TextButton", {
    Name = "FreeKeyRow",
    Text = "",
    LayoutOrder = 4,
    Size = UDim2.new(1, 0, 0, 30),
    BackgroundColor3 = THEME.AccentCyan,
    BackgroundTransparency = 0.94,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Parent = CenterCard,
}, {
    n("UICorner", { CornerRadius = UDim.new(1, 0) }),
    n("TextLabel", {
        Text = "<font color=\"#FFFFFF\"><b>Free key?</b></font>  Join our Discord, free key drop channel",
        RichText = true,
        TextSize = TargetWidth < 440 and 9.5 or 11,
        FontFace = FONT_MEDIUM,
        TextColor3 = THEME.TextSub,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
        Position = UDim2.fromOffset(14, 0),
        Size = UDim2.new(1, -92, 1, 0),
        BackgroundTransparency = 1,
    }),
    n("TextLabel", {
        Name = "CopyHint",
        Text = "Copy invite",
        TextSize = 10.5,
        FontFace = FONT_BOLD,
        TextColor3 = THEME.AccentCyan,
        TextXAlignment = Enum.TextXAlignment.Right,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, -14, 0, 0),
        Size = UDim2.new(0, 70, 1, 0),
        BackgroundTransparency = 1,
    }),
})

-- ── 3. Signature Source.lua Bottom Bar (Profile Pill + Status Pill) ─────────
local BottomBar = n("Frame", {
    Name = "BottomBar",
    Size = UDim2.new(1, 0, 0, 38),
    BackgroundTransparency = 1,
    LayoutOrder = 3,
    Parent = MainFrame,
})

local AvatarImage = "rbxassetid://96458918087663"
pcall(function()
    local thumb = Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)
    if thumb and #thumb > 0 then AvatarImage = thumb end
end)

-- Left: Player Profile Pill (matching Source.lua lines 874-994)
local ProfilePill = n("Frame", {
    Name = "ProfilePill",
    Size = UDim2.fromScale(0, 1),
    AutomaticSize = Enum.AutomaticSize.X,
    BackgroundColor3 = THEME.GlassCard,
    BackgroundTransparency = 0.72,
    BorderSizePixel = 0,
    Parent = BottomBar,
}, {
    n("UICorner", { CornerRadius = UDim.new(1, 0) }),
    n("UIStroke", { Color = THEME.GlassStroke, Transparency = 0.72, Thickness = 0.8 }),
    n("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 12) }),
    n("UIListLayout", {
        VerticalAlignment = Enum.VerticalAlignment.Center,
        FillDirection = Enum.FillDirection.Horizontal,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 9),
    }),
    n("ImageLabel", {
        Size = UDim2.fromOffset(25, 25),
        Image = AvatarImage,
        BackgroundColor3 = THEME.InputBg,
        BorderSizePixel = 0,
    }, {
        n("UICorner", { CornerRadius = UDim.new(1, 0) }),
        n("UIStroke", { Color = THEME.GlassStroke, Transparency = 0.6, Thickness = 0.8 }),
    }),
    n("Frame", {
        Size = UDim2.fromOffset(0, 28),
        AutomaticSize = Enum.AutomaticSize.X,
        BackgroundTransparency = 1,
    }, {
        n("UIListLayout", {
            VerticalAlignment = Enum.VerticalAlignment.Center,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 1),
        }),
        n("TextLabel", {
            Text = LocalPlayer.DisplayName,
            TextSize = 10.5,
            TextTransparency = 0.35,
            FontFace = FONT_MEDIUM,
            TextColor3 = THEME.TextWhite,
            AutomaticSize = Enum.AutomaticSize.XY,
            BackgroundTransparency = 1,
            LayoutOrder = 1,
        }),
        n("TextLabel", {
            Text = "@" .. LocalPlayer.Name,
            TextSize = 11.5,
            FontFace = FONT_BOLD,
            TextColor3 = THEME.TextWhite,
            AutomaticSize = Enum.AutomaticSize.XY,
            BackgroundTransparency = 1,
            LayoutOrder = 2,
        }),
    }),
})

-- Right: Live Status & Discord Pill (matching Source.lua right-hand pill)
local StatusPill = n("Frame", {
    Name = "StatusPill",
    AnchorPoint = Vector2.new(1, 0.5),
    Position = UDim2.new(1, 0, 0.5, 0),
    Size = UDim2.new(0, 0, 1, 0),
    AutomaticSize = Enum.AutomaticSize.X,
    BackgroundColor3 = THEME.GlassCard,
    BackgroundTransparency = 0.72,
    BorderSizePixel = 0,
    Parent = BottomBar,
}, {
    n("UICorner", { CornerRadius = UDim.new(1, 0) }),
    n("UIStroke", { Color = THEME.GlassStroke, Transparency = 0.72, Thickness = 0.8 }),
    n("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 8) }),
    n("UIListLayout", {
        VerticalAlignment = Enum.VerticalAlignment.Center,
        FillDirection = Enum.FillDirection.Horizontal,
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, 8),
    }),
})

local StatusLabel = n("TextLabel", {
    Name = "StatusLabel",
    LayoutOrder = 1,
    Text = "Ready for key",
    TextSize = 11,
    FontFace = FONT_MEDIUM,
    TextColor3 = THEME.TextSub,
    AutomaticSize = Enum.AutomaticSize.X,
    Size = UDim2.fromScale(0, 1),
    BackgroundTransparency = 1,
    Parent = StatusPill,
})

local DiscordBtn = n("TextButton", {
    Name = "DiscordBtn",
    LayoutOrder = 2,
    Text = "Discord",
    TextSize = 10.5,
    FontFace = FONT_BOLD,
    TextColor3 = THEME.AccentCyan,
    Size = UDim2.fromOffset(58, 24),
    BackgroundColor3 = THEME.InputBg,
    BackgroundTransparency = 0.15,
    BorderSizePixel = 0,
    AutoButtonColor = false,
    Parent = StatusPill,
}, {
    n("UICorner", { CornerRadius = UDim.new(1, 0) }),
    n("UIStroke", { Color = THEME.GlassStroke, Transparency = 0.45, Thickness = 0.8 }),
})

-- ── Interactive Status, Drag & Callbacks ────────────────────────────────────
local function SetStatus(msg, color)
    StatusLabel.Text = string.sub(tostring(msg or ""), 1, 32)
    StatusLabel.TextColor3 = color or THEME.TextSub
end

local function ShakeInput()
    local basePos = MainFrame.Position
    task.spawn(function()
        for _ = 1, 3 do
            MainFrame.Position = UDim2.new(basePos.X.Scale, basePos.X.Offset - 6, basePos.Y.Scale, basePos.Y.Offset)
            task.wait(0.035)
            MainFrame.Position = UDim2.new(basePos.X.Scale, basePos.X.Offset + 6, basePos.Y.Scale, basePos.Y.Offset)
            task.wait(0.035)
        end
        MainFrame.Position = basePos
    end)
end

-- Source.lua-style Dragging (blocks drags while focused or over TextBox)
do
    local dragging, dragInput, dragStart, startPos
    local activeTouch, dragStarted = nil, false
    HeaderBar.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
            if UserInputService:GetFocusedTextBox() ~= nil then return end
            dragging = true
            activeTouch = i
            dragStarted = (i.UserInputType ~= Enum.UserInputType.Touch)
            dragStart = i.Position
            startPos = MainFrame.Position
            i.Changed:Connect(function()
                if i.UserInputState == Enum.UserInputState.End or i.UserInputState == Enum.UserInputState.Cancel then
                    if activeTouch == i then
                        dragging = false
                        dragStarted = false
                        activeTouch = nil
                    end
                end
            end)
        end
    end)
    HeaderBar.InputChanged:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch then
            dragInput = i
        end
    end)
    UserInputService.InputChanged:Connect(function(i)
        if not dragging or UserInputService:GetFocusedTextBox() ~= nil then return end
        if i == activeTouch or i == dragInput then
            if not dragStarted then
                if (i.Position - dragStart).Magnitude < 8 then return end
                dragStarted = true
            end
            local dt = i.Position - dragStart
            MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + dt.X, startPos.Y.Scale, startPos.Y.Offset + dt.Y)
        end
    end)
end

-- Button hover effects & clicks
VerifyBtn.MouseEnter:Connect(function()
    tw(VerifyBtn, 0.14, { BackgroundColor3 = THEME.AccentCyan })
end)
VerifyBtn.MouseLeave:Connect(function()
    tw(VerifyBtn, 0.14, { BackgroundColor3 = THEME.TextWhite })
end)

GetKeyBtn.MouseEnter:Connect(function()
    tw(GetKeyBtn, 0.14, { BackgroundColor3 = Color3.fromRGB(28, 62, 82) })
end)
GetKeyBtn.MouseLeave:Connect(function()
    tw(GetKeyBtn, 0.14, { BackgroundColor3 = THEME.GlassCard })
end)

ClearBtn.MouseButton1Click:Connect(function()
    KeyBox.Text = ""
    SetStatus("Input cleared", THEME.TextSub)
end)

PasteBtn.MouseButton1Click:Connect(function()
    pcall(function()
        local clip = getclipboard and getclipboard()
        local clean = SanitizeKey(clip)
        if #clean >= 8 then
            KeyBox.Text = clean
            SetStatus("Key pasted", THEME.AccentSuccess)
        else
            SetStatus("Clipboard empty", THEME.AccentError)
        end
    end)
end)

GetKeyBtn.MouseButton1Click:Connect(function()
    pcall(function()
        if setclipboard then
            setclipboard(CONFIG.GetKeyUrl)
            SetStatus("Get Key link copied!", THEME.AccentCyan)
            SystemNotify("Mellow Hub", "Copied key link: " .. CONFIG.GetKeyUrl, 4)
        else
            SetStatus("Open Mellow Hub #getkey", THEME.AccentCyan)
        end
    end)
end)

local function CopyDiscord()
    pcall(function()
        if setclipboard then
            setclipboard(CONFIG.DiscordUrl)
            SetStatus("Discord link copied!", THEME.AccentCyan)
            SystemNotify("Mellow Hub", "Discord copied: " .. CONFIG.DiscordUrl, 3)
        else
            SetStatus("dc.gg/getmellow", THEME.AccentCyan)
        end
    end)
end
DiscordBtn.MouseButton1Click:Connect(CopyDiscord)
FreeKeyRow.MouseButton1Click:Connect(CopyDiscord)
FreeKeyRow.MouseEnter:Connect(function() tw(FreeKeyRow, 0.14, { BackgroundTransparency = 0.86 }) end)
FreeKeyRow.MouseLeave:Connect(function() tw(FreeKeyRow, 0.14, { BackgroundTransparency = 0.94 }) end)

-- Prefill existing key if present
pcall(function()
    local existing = SanitizeKey(genv.script_key or _G.script_key or genv.__MELLOW_ACTIVE_KEY or "")
    if #existing == 0 and isfile and readfile and isfile(CONFIG.SavePath) then
        existing = SanitizeKey(readfile(CONFIG.SavePath))
    end
    if #existing >= 8 then
        KeyBox.Text = existing
        SetStatus("Saved key loaded", THEME.TextSub)
    end
end)

local isSubmitting = false
VerifyBtn.MouseButton1Click:Connect(function()
    if isSubmitting then return end
    local enteredKey = SanitizeKey(KeyBox.Text)
    if #enteredKey < 8 then
        SetStatus("Enter a key first!", THEME.AccentError)
        ShakeInput()
        tw(InputStroke, 0.18, { Color = THEME.AccentError, Transparency = 0.05 })
        task.delay(1.5, function()
            tw(InputStroke, 0.18, { Color = THEME.GlassStroke, Transparency = 0.45 })
        end)
        return
    end

    KeyBox.Text = enteredKey
    isSubmitting = true
    VerifyBtn.Text = "Verifying..."
    SetStatus("Checking key...", THEME.AccentCyan)

    task.spawn(function()
        -- the hub starts inside the key check: show the loading screen instead of a frozen button
        pcall(Loading.Show, LoadingName, DetectedGame and LoadingName or "Universal")
        Loading.Set(0.1, "Key entered, checking...")
        Loading.Breathe(3)
        Loading.Preflight()
        pcall(function() KeyGui.Enabled = false end)

        local valid, msg, alreadyLaunched = VerifyKeyWithFlowAuth(enteredKey)
        if valid then
            Loading.Returned() -- fades out once the hub window has finished building
            VerifyBtn.Text = "Launching..."
            SetStatus("Key accepted!", THEME.AccentSuccess)
            SystemNotify("Mellow Hub", msg or ("Launching " .. DetectedGameName), 3)

            task.wait(0.4)
            tw(MainFrame, 0.24, { BackgroundTransparency = 1, Size = UDim2.fromOffset(TargetWidth * 0.9, 0) })
            tw(Backdrop, 0.24, { BackgroundTransparency = 1 })

            task.delay(0.26, function()
                if KeyGui and KeyGui.Parent then KeyGui:Destroy() end
                if not alreadyLaunched then
                    LaunchHub(enteredKey)
                end
            end)
        else
            Loading.Finish(false, msg or "Invalid / expired key")
            pcall(function() KeyGui.Enabled = true end)
            isSubmitting = false
            VerifyBtn.Text = "Verify & Launch"
            SetStatus("Invalid / expired key", THEME.AccentError)
            SystemNotify("Mellow Hub", msg or "Invalid key!", 4)
            ShakeInput()
            tw(InputStroke, 0.18, { Color = THEME.AccentError, Transparency = 0.05 })
            task.delay(2.0, function()
                tw(InputStroke, 0.18, { Color = THEME.GlassStroke, Transparency = 0.45 })
            end)
        end
    end)
end)

-- Opening Transition
MainFrame.BackgroundTransparency = 1
Backdrop.BackgroundTransparency = 1
tw(Backdrop, 0.22, { BackgroundTransparency = 0.42 })
tw(MainFrame, 0.3, { BackgroundTransparency = 0.02 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

print("[Mellow Hub] Key System (" .. CONFIG.Version .. " Mellow Alpha UI) loaded for " .. DetectedGameName .. ".")
