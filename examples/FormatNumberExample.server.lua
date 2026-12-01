--[[
    NovaBlock Roblox Toolkit
    Example: FormatNumber

    Setup:
    1. Put FormatNumber.lua in a ModuleScript named FormatNumber
       inside ReplicatedStorage.NovaBlock.Utilities.
    2. Put this example in ServerScriptService.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local FormatNumber = require(ReplicatedStorage.NovaBlock.Utilities.FormatNumber)

local sampleValues = {
    950,
    1200,
    2500000,
    7800000000,
}

for _, value in ipairs(sampleValues) do
    print(value, "=>", FormatNumber.Compact(value))
end

-- Optional: choose the number of decimal places.
print(FormatNumber.Compact(1234567, 2)) -- 1.23M
