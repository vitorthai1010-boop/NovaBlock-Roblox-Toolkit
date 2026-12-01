-- ServerScriptService example. Use a unique test store name while testing.
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PlayerDataService = require(ReplicatedStorage.NovaBlock.Systems.PlayerDataService)

local dataService = PlayerDataService.new("NovaBlockPlayerData_TEST", {
    Coins = 0,
    Level = 1,
})

Players.PlayerAdded:Connect(function(player)
    local success, data = dataService:Load(player)
    if success then
        print("Loaded data for", player.Name, "Coins:", data.Coins)
    else
        warn("Data could not be loaded; avoid overwriting existing player data.")
    end
end)

Players.PlayerRemoving:Connect(function(player)
    dataService:Save(player)
    dataService:Release(player)
end)

game:BindToClose(function()
    dataService:SaveAll()
end)
