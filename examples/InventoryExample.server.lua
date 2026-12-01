-- Setup: place Inventory.lua as ReplicatedStorage.NovaBlock.Modules.Inventory.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Inventory = require(ReplicatedStorage.NovaBlock.Modules.Inventory)

local inventory = Inventory.new()
inventory:Add("HealthPotion", 3)
inventory:Add("IronSword")

print("Potions:", inventory:GetAmount("HealthPotion"))
print("Has a sword:", inventory:Has("IronSword"))

local removed = inventory:Remove("HealthPotion", 1)
print("Potion removed:", removed)
print("Current items:", inventory:GetItems())
