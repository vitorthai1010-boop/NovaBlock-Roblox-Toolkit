--[[
    NovaBlock Roblox Toolkit
    Module: Inventory

    In-memory item quantity manager. This module does not save data.
]]

local Inventory = {}
Inventory.__index = Inventory

function Inventory.new()
    return setmetatable({
        _items = {},
    }, Inventory)
end

local function validateItemId(itemId)
    assert(type(itemId) == "string" and itemId ~= "", "itemId must be a non-empty string")
end

local function validateAmount(amount, allowZero)
    local minimum = allowZero and 0 or 1
    assert(
        type(amount) == "number"
            and amount == amount
            and amount < math.huge
            and amount >= minimum
            and amount % 1 == 0,
        allowZero and "amount must be a non-negative integer" or "amount must be a positive integer"
    )
end

function Inventory:Add(itemId, amount)
    validateItemId(itemId)
    amount = amount or 1
    validateAmount(amount, false)

    self._items[itemId] = (self._items[itemId] or 0) + amount
    return self._items[itemId]
end

function Inventory:Remove(itemId, amount)
    validateItemId(itemId)
    amount = amount or 1
    validateAmount(amount, false)

    local current = self._items[itemId] or 0
    if current < amount then
        return false, current
    end

    local remaining = current - amount
    if remaining == 0 then
        self._items[itemId] = nil
    else
        self._items[itemId] = remaining
    end

    return true, remaining
end

function Inventory:GetAmount(itemId)
    validateItemId(itemId)
    return self._items[itemId] or 0
end

function Inventory:Has(itemId, amount)
    validateItemId(itemId)
    amount = amount or 1
    validateAmount(amount, true)
    return self:GetAmount(itemId) >= amount
end

function Inventory:GetItems()
    local copy = {}
    for itemId, amount in pairs(self._items) do
        copy[itemId] = amount
    end
    return copy
end

function Inventory:Clear()
    table.clear(self._items)
end

return Inventory
