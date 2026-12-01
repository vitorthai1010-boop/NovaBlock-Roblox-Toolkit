--[[
    NovaBlock Roblox Toolkit
    Utility: TableUtils

    Small helpers for working with Luau tables.
]]

local TableUtils = {}

function TableUtils.ShallowCopy(source)
    assert(type(source) == "table", "source must be a table")

    local result = {}
    for key, value in pairs(source) do
        result[key] = value
    end
    return result
end

function TableUtils.DeepCopy(source, seen)
    if type(source) ~= "table" then
        return source
    end

    seen = seen or {}
    if seen[source] then
        return seen[source]
    end

    local result = {}
    seen[source] = result

    for key, value in pairs(source) do
        result[TableUtils.DeepCopy(key, seen)] = TableUtils.DeepCopy(value, seen)
    end

    return setmetatable(result, getmetatable(source))
end

function TableUtils.Count(source)
    assert(type(source) == "table", "source must be a table")

    local total = 0
    for _ in pairs(source) do
        total += 1
    end
    return total
end

function TableUtils.Contains(source, target)
    assert(type(source) == "table", "source must be a table")

    for _, value in pairs(source) do
        if value == target then
            return true
        end
    end
    return false
end

function TableUtils.Keys(source)
    assert(type(source) == "table", "source must be a table")

    local result = {}
    for key in pairs(source) do
        table.insert(result, key)
    end
    return result
end

return TableUtils
