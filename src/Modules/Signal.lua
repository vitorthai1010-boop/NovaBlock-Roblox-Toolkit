--[[
    NovaBlock Roblox Toolkit
    Module: Signal

    Lightweight event wrapper backed by Roblox BindableEvent.
    Use for communication between scripts in the same execution context.
]]

local Signal = {}
Signal.__index = Signal

function Signal.new()
    local event = Instance.new("BindableEvent")
    return setmetatable({
        _event = event,
        _destroyed = false,
    }, Signal)
end

function Signal:Connect(callback)
    assert(not self._destroyed, "Signal has been destroyed")
    assert(type(callback) == "function", "callback must be a function")
    return self._event.Event:Connect(callback)
end

function Signal:Once(callback)
    assert(not self._destroyed, "Signal has been destroyed")
    assert(type(callback) == "function", "callback must be a function")

    local connection
    connection = self:Connect(function(...)
        connection:Disconnect()
        callback(...)
    end)
    return connection
end

function Signal:Fire(...)
    if self._destroyed then
        return
    end
    self._event:Fire(...)
end

function Signal:Wait()
    assert(not self._destroyed, "Signal has been destroyed")
    return self._event.Event:Wait()
end

function Signal:Destroy()
    if self._destroyed then
        return
    end

    self._destroyed = true
    self._event:Destroy()
end

return Signal
