# Systems

Larger server-side gameplay and framework systems.

| System | Purpose |
|---|---|
| [PlayerDataService](PlayerDataService.lua) | Starter DataStore wrapper with in-memory cache |
| [CombatService](CombatService.lua) | Basic server-side Humanoid damage and healing helpers |

Important: PlayerDataService does not implement session locking, schema migrations, or a full retry strategy. CombatService is only a helper, not a complete combat framework. Read [Systems documentation](../../docs/Systems.md).
