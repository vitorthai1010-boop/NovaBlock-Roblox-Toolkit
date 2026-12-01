-- LocalScript example. Place GuiUtils.lua in ReplicatedStorage.NovaBlock.UI.GuiUtils.
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local GuiUtils = require(ReplicatedStorage.NovaBlock.UI.GuiUtils)

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "NovaBlockExample"
screenGui.ResetOnSpawn = false
screenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(260, 120)
panel.Position = UDim2.fromScale(0.5, 0.5)
panel.AnchorPoint = Vector2.new(0.5, 0.5)
panel.Parent = screenGui

GuiUtils.AddCorner(panel, UDim.new(0, 12))
GuiUtils.AddStroke(panel, Color3.fromRGB(255, 255, 255), 1, 0.2)
GuiUtils.Tween(panel, TweenInfo.new(0.35), {
    BackgroundTransparency = 0.1,
})
