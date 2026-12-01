# Gameplay Systems

## PlayerDataService

Server-only starter wrapper around DataStoreService.

- Create it with a store name and a default data table.
- Call `Load(player)` when a player joins.
- Read cached data with `Get(player)`.
- Call `Save(player)` before releasing a player's cache.
- Call `SaveAll()` during server shutdown.

This is not a complete production persistence framework. It does not implement session locking, schema migrations, automatic retries, or cross-server conflict resolution.

## CombatService

Server-side helper functions for applying damage and healing to Humanoids. It does not implement weapons, hit detection, cooldowns, teams, or anti-cheat. The server must validate all gameplay requests before calling it.

## Inventory module

The `Inventory` module is an in-memory data structure. It does not save items or enforce item definitions, capacity, trading, or economy rules.
