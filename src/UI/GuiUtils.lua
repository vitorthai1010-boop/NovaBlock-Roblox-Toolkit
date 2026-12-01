--[[
    NovaBlock Roblox Toolkit
    UI utility: GuiUtils

    Small helpers for common Roblox GUI styling and tweening.
]]

local TweenService = game:GetService("TweenService")
local GuiUtils = {}

function GuiUtils.AddCorner(guiObject, radius)
    assert(typeof(guiObject) == "Instance" and guiObject:IsA("GuiObject"), "guiObject must be a GuiObject")
    local corner = Instance.new("UICorner")
    corner.CornerRadius = radius or UDim.new(0, 8)
    corner.Parent = guiObject
    return corner
end

function GuiUtils.AddStroke(guiObject, color, thickness, transparency)
    assert(typeof(guiObject) == "Instance" and guiObject:IsA("GuiObject"), "guiObject must be a GuiObject")
    local stroke = Instance.new("UIStroke")
    stroke.Color = color or Color3.fromRGB(255, 255, 255)
    stroke.Thickness = thickness or 1
    stroke.Transparency = transparency or 0
    stroke.Parent = guiObject
    return stroke
end

function GuiUtils.Tween(instance, tweenInfo, properties)
    assert(typeof(instance) == "Instance", "instance must be an Instance")
    assert(typeof(tweenInfo) == "TweenInfo", "tweenInfo must be TweenInfo")
    assert(type(properties) == "table", "properties must be a table")

    local tween = TweenService:Create(instance, tweenInfo, properties)
    tween:Play()
    return tween
end

return GuiUtils
