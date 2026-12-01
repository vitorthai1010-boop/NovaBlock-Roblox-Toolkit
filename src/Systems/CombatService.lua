--[[
    NovaBlock Roblox Toolkit
    System: CombatService

    Basic server-side health/damage helper for Roblox gameplay.
    Call this from server Scripts or server-only ModuleScripts.
]]

local CombatService = {}

function CombatService.ApplyDamage(humanoid, amount)
    assert(typeof(humanoid) == "Instance" and humanoid:IsA("Humanoid"), "humanoid must be a Humanoid")
    assert(type(amount) == "number" and amount >= 0, "amount must be a non-negative number")

    if humanoid.Health <= 0 then
        return false, "target_not_alive"
    end

    humanoid:TakeDamage(amount)
    return true, humanoid.Health
end

function CombatService.Heal(humanoid, amount)
    assert(typeof(humanoid) == "Instance" and humanoid:IsA("Humanoid"), "humanoid must be a Humanoid")
    assert(type(amount) == "number" and amount >= 0, "amount must be a non-negative number")

    if humanoid.Health <= 0 then
        return false, "target_not_alive"
    end

    humanoid.Health = math.min(humanoid.MaxHealth, humanoid.Health + amount)
    return true, humanoid.Health
end

return CombatService
