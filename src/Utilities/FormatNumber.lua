--[[
    NovaBlock Roblox Toolkit
    Utility: FormatNumber

    Converts large numbers into compact, readable labels.
    Examples:
        950 -> "950"
        1200 -> "1.2K"
        2500000 -> "2.5M"
]]

local FormatNumber = {}

local SUFFIXES = {
    { threshold = 1e12, suffix = "T" },
    { threshold = 1e9, suffix = "B" },
    { threshold = 1e6, suffix = "M" },
    { threshold = 1e3, suffix = "K" },
}

function FormatNumber.Compact(value, decimalPlaces)
    assert(
        type(value) == "number" and value == value and math.abs(value) < math.huge,
        "value must be a finite number"
    )

    decimalPlaces = decimalPlaces or 1
    assert(
        type(decimalPlaces) == "number"
            and decimalPlaces == decimalPlaces
            and decimalPlaces >= 0
            and decimalPlaces <= 10
            and decimalPlaces % 1 == 0,
        "decimalPlaces must be an integer between 0 and 10"
    )

    local absoluteValue = math.abs(value)

    for _, entry in ipairs(SUFFIXES) do
        if absoluteValue >= entry.threshold then
            local scaled = value / entry.threshold
            local formatted = string.format("%." .. decimalPlaces .. "f", scaled)
            formatted = formatted:gsub("(%..-)0+$", "%1"):gsub("%.$", "")
            return formatted .. entry.suffix
        end
    end

    return tostring(value)
end

return FormatNumber
