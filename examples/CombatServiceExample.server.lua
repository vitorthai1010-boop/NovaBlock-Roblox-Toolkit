-- ServerScriptService example. This is a basic gameplay helper, not a complete combat system.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CombatService = require(ReplicatedStorage.NovaBlock.Systems.CombatService)

local function applyExampleEffect(targetHumanoid)
    local success, newHealth = CombatService.ApplyDamage(targetHumanoid, 10)
    if success then
        print("Target health:", newHealth)
    end
end

-- Call applyExampleEffect from a server-validated gameplay event.
-- Never let a client choose arbitrary targets or damage amounts.
