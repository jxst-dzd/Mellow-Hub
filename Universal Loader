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

local function RunFlowAuthLoader(url)
    local k = hasKey and currentKey or nil -- keyless run: send no key at all
    genv.script_key = k
    genv.__MELLOW_ACTIVE_KEY = k
    _G.script_key = k

    local s = game:HttpGet(url)
    local fn, compileErr = loadstring(s)
    if not fn then
        error(compileErr or "Failed to compile loader")
    end
    local ret = fn(k)
    -- Restore active key immediately after FlowAuth bootstrapper wipes script_key
    genv.script_key = k
    genv.__MELLOW_ACTIVE_KEY = k
    _G.script_key = k
    return ret
end

local function ExecuteScript()
    if target then
        Notify("Mellow Hub", "Loading " .. target.Name .. "...", 3)

        -- 1. Game FlowAuth Protected Loader
        local success, err = false, "No dedicated loader URL"
        if type(target.Loader) == "string" and #target.Loader > 0 then
            success, err = pcall(RunFlowAuthLoader, target.Loader)
        end

        -- 2. Project FlowAuth Loader fallback
        if not success then
            if isKeyError(err) then
                print("[Mellow Hub] Key required/invalid (" .. tostring(err) .. "). Opening Key System...")
                InvalidateKey()
                OpenKeySystem()
                return
            end

            warn("[Mellow Hub] Game loader failed, trying project loader: " .. tostring(err))
            success, err = pcall(RunFlowAuthLoader, CONFIG.ProjectLoader)
        end

        -- 3. Local Script Fallback (for offline dev)
        if not success and target.Local and isfile and isfile(target.Local) then
            warn("[Mellow Hub] FlowAuth network loader failed, loading from local dev copy...")
            loadfile(target.Local)()
            genv.MELLOW_HUB_LOADED = true
            _G.MELLOW_HUB_LOADED = true
            return
        end

        if not success then
            warn("[Mellow Hub] Execution failed: " .. tostring(err))
            if needsKeySystem(err) then
                InvalidateKey()
                OpenKeySystem()
            else
                Notify("Mellow Hub", "Failed to start " .. target.Name .. ": " .. string.sub(tostring(err), 1, 90), 6)
            end
        else
            genv.MELLOW_HUB_LOADED = true
            _G.MELLOW_HUB_LOADED = true
        end
    else
        -- Place not recognized: load project loader or notify
        local success, err = pcall(RunFlowAuthLoader, CONFIG.ProjectLoader)
        if not success then
            if needsKeySystem(err) then
                InvalidateKey()
                OpenKeySystem()
            else
                Notify("Mellow Hub", "Game not supported yet! Join Discord to request games: dc.gg/getmellow", 6)
            end
        else
            genv.MELLOW_HUB_LOADED = true
            _G.MELLOW_HUB_LOADED = true
        end
    end
end

ExecuteScript()
