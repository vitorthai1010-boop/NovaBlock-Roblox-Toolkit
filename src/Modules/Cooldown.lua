--[[
    NovaBlock Roblox Toolkit
    Module: Cooldown

    A reusable cooldown manager for Roblox games.

    Usage:
        local Cooldown = require(path.To.Cooldown)
        local cooldowns = Cooldown.new()

        if cooldowns:Start(player, "Attack", 2) then
            -- Run the action.
        end
]]

local Cooldown = {}
Cooldown.__index = Cooldown

function Cooldown.new()
    return setmetatable({
        _cooldowns = {},
    }, Cooldown)
end

local function getOwnerKey(owner)
    local ownerType = typeof(owner)
    assert(
        ownerType == "Instance" or type(owner) == "string" or type(owner) == "number",
        "owner must be an Instance, string, or number"
    )

    if type(owner) == "number" then
        assert(owner == owner and math.abs(owner) < math.huge, "owner number must be finite")
    end

    -- Keep the original key type so values such as 1 and "1" cannot collide.
    return owner
end

local function validateKey(key)
    assert(type(key) == "string" and key ~= "", "Cooldown key must be a non-empty string")
end

local function validateDuration(duration)
    assert(
        type(duration) == "number"
            and duration == duration
            and duration >= 0
            and duration < math.huge,
        "Duration must be a finite, non-negative number"
    )
end

function Cooldown:Start(owner, key, duration)
    local ownerKey = getOwnerKey(owner)
    validateKey(key)
    validateDuration(duration)

    local now = os.clock()
    self._cooldowns[ownerKey] = self._cooldowns[ownerKey] or {}

    local expiresAt = self._cooldowns[ownerKey][key]
    if expiresAt and expiresAt > now then
        return false
    end

    self._cooldowns[ownerKey][key] = now + duration
    return true
end

function Cooldown:IsOnCooldown(owner, key)
    local ownerKey = getOwnerKey(owner)
    validateKey(key)

    local ownerCooldowns = self._cooldowns[ownerKey]
    if not ownerCooldowns then
        return false
    end

    local expiresAt = ownerCooldowns[key]
    if not expiresAt then
        return false
    end

    if expiresAt <= os.clock() then
        ownerCooldowns[key] = nil
        if next(ownerCooldowns) == nil then
            self._cooldowns[ownerKey] = nil
        end
        return false
    end

    return true
end

function Cooldown:GetRemaining(owner, key)
    local ownerKey = getOwnerKey(owner)
    validateKey(key)

    local ownerCooldowns = self._cooldowns[ownerKey]
    if not ownerCooldowns or not ownerCooldowns[key] then
        return 0
    end

    local remaining = ownerCooldowns[key] - os.clock()
    if remaining <= 0 then
        ownerCooldowns[key] = nil
        if next(ownerCooldowns) == nil then
            self._cooldowns[ownerKey] = nil
        end
        return 0
    end

    return remaining
end

function Cooldown:Clear(owner, key)
    local ownerKey = getOwnerKey(owner)
    local ownerCooldowns = self._cooldowns[ownerKey]
    if not ownerCooldowns then
        return
    end

    if key ~= nil then
        validateKey(key)
        ownerCooldowns[key] = nil

        if next(ownerCooldowns) == nil then
            self._cooldowns[ownerKey] = nil
        end
    else
        self._cooldowns[ownerKey] = nil
    end
end

function Cooldown:ClearAll()
    table.clear(self._cooldowns)
end

return Cooldown
