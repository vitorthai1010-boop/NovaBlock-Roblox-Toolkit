--[[
    NovaBlock Roblox Toolkit
    Example: TableUtils

    Setup:
    1. Put TableUtils.lua in a ModuleScript named TableUtils
       inside ReplicatedStorage.NovaBlock.Utilities.
    2. Put this example in ServerScriptService.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TableUtils = require(ReplicatedStorage.NovaBlock.Utilities.TableUtils)

local original = {
    Coins = 250,
    Inventory = {
        "Sword",
        "Shield",
    },
}

local shallowCopy = TableUtils.ShallowCopy(original)
local deepCopy = TableUtils.DeepCopy(original)

print("Top-level entries:", TableUtils.Count(original))
print("Has 250 coins:", TableUtils.Contains({ 100, 250, 500 }, 250))

for _, key in ipairs(TableUtils.Keys(original)) do
    print("Key:", key)
end

-- A deep copy has its own nested Inventory table.
print("Shallow copy shares nested table:", original.Inventory == shallowCopy.Inventory)
print("Deep copy has a separate nested table:", original.Inventory ~= deepCopy.Inventory)
