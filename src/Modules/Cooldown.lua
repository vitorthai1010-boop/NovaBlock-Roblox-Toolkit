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
    if typeof(owner) == "Instance" then
        return owner
    end

    return tostring(owner)
end

function Cooldown:Start(owner, key, duration)
    assert(owner ~= nil, "Cooldown owner is required")
    assert(type(key) == "string", "Cooldown key must be a string")
    assert(type(duration) == "number" and duration >= 0, "Duration must be a non-negative number")

    local ownerKey = getOwnerKey(owner)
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
    local ownerCooldowns = self._cooldowns[getOwnerKey(owner)]
    if not ownerCooldowns then
        return false
    end

    local expiresAt = ownerCooldowns[key]
    if not expiresAt then
        return false
    end

    if expiresAt <= os.clock() then
        ownerCooldowns[key] = nil
        return false
    end

    return true
end

function Cooldown:GetRemaining(owner, key)
    local ownerCooldowns = self._cooldowns[getOwnerKey(owner)]
    if not ownerCooldowns or not ownerCooldowns[key] then
        return 0
    end

    local remaining = ownerCooldowns[key] - os.clock()
    if remaining <= 0 then
        ownerCooldowns[key] = nil
        return 0
    end

    return remaining
end

function Cooldown:Clear(owner, key)
    local ownerCooldowns = self._cooldowns[getOwnerKey(owner)]
    if not ownerCooldowns then
        return
    end

    if key then
        assert(type(key) == "string", "Cooldown key must be a string")
        ownerCooldowns[key] = nil

        if next(ownerCooldowns) == nil then
            self._cooldowns[getOwnerKey(owner)] = nil
        end
    else
        self._cooldowns[getOwnerKey(owner)] = nil
    end
end

function Cooldown:ClearAll()
    table.clear(self._cooldowns)
end

return Cooldown
