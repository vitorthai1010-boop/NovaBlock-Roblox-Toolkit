-- Setup: place Signal.lua as ReplicatedStorage.NovaBlock.Modules.Signal.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Signal = require(ReplicatedStorage.NovaBlock.Modules.Signal)

local messageSignal = Signal.new()
local connection = messageSignal:Connect(function(message)
    print("Signal received:", message)
end)

messageSignal:Fire("Hello from NovaBlock!")
connection:Disconnect()
messageSignal:Destroy()
