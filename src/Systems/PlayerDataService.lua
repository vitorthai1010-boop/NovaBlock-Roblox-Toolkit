--[[
    NovaBlock Roblox Toolkit
    System: PlayerDataService

    Server-only starter data persistence wrapper.
    Enable Studio API access for testing and use a separate test DataStore.
    Production games should add session locking, schema migrations, and monitoring.
]]

local DataStoreService = game:GetService("DataStoreService")

local PlayerDataService = {}
PlayerDataService.__index = PlayerDataService

function PlayerDataService.new(storeName, defaultData)
    assert(type(storeName) == "string" and storeName ~= "", "storeName is required")
    assert(type(defaultData) == "table", "defaultData must be a table")

    return setmetatable({
        _store = DataStoreService:GetDataStore(storeName),
        _defaultData = defaultData,
        _cache = {},
    }, PlayerDataService)
end

local function copyTable(source)
    local result = {}
    for key, value in pairs(source) do
        if type(value) == "table" then
            result[key] = copyTable(value)
        else
            result[key] = value
        end
    end
    return result
end

function PlayerDataService:Load(player)
    assert(player and player:IsA("Player"), "Load expects a Player")
    local key = "Player_" .. player.UserId

    local success, data = pcall(function()
        return self._store:GetAsync(key)
    end)

    if not success then
        warn("[PlayerDataService] Failed to load data for", player.UserId, data)
        return false, "load_failed"
    end

    if type(data) ~= "table" then
        data = copyTable(self._defaultData)
    end

    self._cache[player.UserId] = data
    return true, data
end

function PlayerDataService:Get(player)
    assert(player and player:IsA("Player"), "Get expects a Player")
    return self._cache[player.UserId]
end

function PlayerDataService:Save(player)
    assert(player and player:IsA("Player"), "Save expects a Player")
    local data = self._cache[player.UserId]
    if not data then
        return false, "no_cached_data"
    end

    local key = "Player_" .. player.UserId
    local snapshot = copyTable(data)

    local success, err = pcall(function()
        self._store:SetAsync(key, snapshot)
    end)

    if not success then
        warn("[PlayerDataService] Failed to save data for", player.UserId, err)
        return false, "save_failed"
    end

    return true
end

function PlayerDataService:Release(player)
    if not player then
        return
    end
    self._cache[player.UserId] = nil
end

function PlayerDataService:SaveAll()
    local allSaved = true
    for userId, data in pairs(self._cache) do
        local key = "Player_" .. userId
        local snapshot = copyTable(data)
        local success, err = pcall(function()
            self._store:SetAsync(key, snapshot)
        end)

        if not success then
            allSaved = false
            warn("[PlayerDataService] Failed to save player", userId, err)
        end
    end
    return allSaved
end

return PlayerDataService
