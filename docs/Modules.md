# Module API Reference

## Cooldown

`Cooldown.new()` creates an independent cooldown manager.

- `Start(owner, key, duration)`: returns false if the cooldown is active; otherwise starts it and returns true.
- `IsOnCooldown(owner, key)`: checks whether the cooldown is active.
- `GetRemaining(owner, key)`: returns remaining seconds.
- `Clear(owner, key?)`: clears one key or all keys for an owner.
- `ClearAll()`: clears every cooldown.

## Signal

`Signal.new()` creates a BindableEvent-backed signal.

- `Connect(callback)`: connects a callback.
- `Once(callback)`: connects a callback that disconnects after its first call.
- `Fire(...)`: fires the signal.
- `Wait()`: yields until the next fire.
- `Destroy()`: destroys the underlying BindableEvent.

Signal is for communication within the same server or client execution context. It is not a replacement for RemoteEvents between server and client.

## Inventory

`Inventory.new()` creates an in-memory item quantity collection.

- `Add(itemId, amount?)`: adds a positive integer quantity.
- `Remove(itemId, amount?)`: removes quantity if enough exists; returns success and remaining quantity.
- `GetAmount(itemId)`: returns the current quantity.
- `Has(itemId, amount?)`: checks whether the requested quantity exists.
- `GetItems()`: returns a shallow copy of the item map.
- `Clear()`: removes all items.

Inventory does not persist data or validate item definitions.
