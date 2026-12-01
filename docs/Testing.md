# Testing Guide

The modules in this repository are initial implementations. Do not treat an example as proof that a module has been tested.

## Manual verification checklist

### Cooldown
- Start a cooldown for an owner and key.
- Confirm a second start is rejected while it is active.
- Confirm it can start again after expiration.
- Check remaining time and clear operations.

### FormatNumber
- Try values below 1,000 and at K, M, B, and T thresholds.
- Try negative values and custom decimal places.
- Check rounding behavior.

### TableUtils
- Check shallow and deep copies.
- Check nested and cyclic tables.
- Check empty tables and mixed key types.

### Signal
- Connect, fire, disconnect, and fire again.
- Check Once fires only once.
- Check Wait resumes after Fire.
- Check Destroy behavior.

### Inventory
- Add and remove quantities.
- Try removing more than the available amount.
- Check empty inventory and copied item lists.

### PlayerDataService
- Use a dedicated test DataStore.
- Test load of a new player and an existing record.
- Simulate load/save failures.
- Test leave and server shutdown flows.
- Do not use as production-ready persistence without session locking, schema migration, and robust retry strategy.

### CombatService
- Test living and defeated Humanoids.
- Confirm healing never exceeds MaxHealth.
- Verify all client-triggered requests are validated on the server.

### GuiUtils
- Test in a LocalScript with a ScreenGui.
- Verify corner, stroke, and tween behavior on supported GuiObjects.

## Reporting results

Record the Roblox Studio version, steps, expected result, actual result, and any Output errors. Only mark a component verified after running these checks.
