# NovaBlock Roblox Toolkit

Open-source tools, reusable modules, and starter gameplay systems for Roblox experiences, maintained by **NovaBlock Studios**.

## Purpose

NovaBlock Roblox Toolkit aims to make Roblox game development more organized and accessible through reusable Luau code, practical examples, and clear documentation.

## Project principles

- **Reusable:** components should work across different Roblox experiences.
- **Maintainable:** code should be modular, readable, and easy to extend.
- **Documented:** public APIs and setup steps should be explained.
- **Practical:** examples should demonstrate real integration patterns.
- **Honest status:** planned, implemented, and Studio-tested features are clearly distinguished.

## Repository structure

```text
src/
  Modules/       Reusable ModuleScripts
  Systems/       Larger gameplay and framework systems
  Utilities/     Small helper functions
  UI/            Reusable interface helpers
examples/        Server and client demonstrations
docs/            Installation, API, and testing guides
tests/           Test plans and future automated tests
```

## Components

| Component | Location | Purpose |
|---|---|---|
| Cooldown | `src/Modules/Cooldown.lua` | Named cooldowns per owner |
| Signal | `src/Modules/Signal.lua` | Local event communication |
| Inventory | `src/Modules/Inventory.lua` | In-memory item quantities |
| FormatNumber | `src/Utilities/FormatNumber.lua` | Compact number formatting |
| TableUtils | `src/Utilities/TableUtils.lua` | Common table helpers |
| PlayerDataService | `src/Systems/PlayerDataService.lua` | Starter DataStore wrapper |
| CombatService | `src/Systems/CombatService.lua` | Basic server-side Humanoid health helpers |
| GuiUtils | `src/UI/GuiUtils.lua` | GUI styling and tween helpers |

All components are initial implementations. They have not yet been independently verified in Roblox Studio.

## Examples

The `examples/` folder includes examples for Cooldown, FormatNumber, TableUtils, Signal, Inventory, PlayerDataService, CombatService, and GuiUtils. Read each file's setup comments before using it.

## Documentation

- [Installation](docs/Installation.md)
- [Module API reference](docs/Modules.md)
- [Utilities API reference](docs/Utilities.md)
- [Gameplay systems](docs/Systems.md)
- [UI helpers](docs/UI.md)
- [Testing guide](docs/Testing.md)
- [Contributing](CONTRIBUTING.md)

## Important limitations

- PlayerDataService is a starter wrapper, not production-ready persistence. It does not include session locking, schema migrations, or robust retry handling.
- Inventory stores data in memory only; it does not save player items.
- CombatService does not implement hit detection, weapons, or anti-cheat. Validate all client requests on the server.
- Signal only communicates within the same server or client execution context; it is not a network RemoteEvent.
- Examples are starting points and must be reviewed and tested in Roblox Studio.

## Getting started

1. Read [Installation](docs/Installation.md).
2. Copy the desired source file into a Roblox ModuleScript with the same name.
3. Place it in the matching folder under your `NovaBlock` container.
4. Require it from the correct server or client script.
5. Follow the relevant example and testing checklist.

## Project status

**Early development / pre-1.0.** APIs and folder organization may evolve. A component should only be described as tested after it has been run in Roblox Studio and its results recorded.

## Project planning

- [Roadmap](ROADMAP.md)
- [Changelog](CHANGELOG.md)
- [Security policy](SECURITY.md)

GitHub issue and pull request templates are available under `.github/`.

## Contributing

Bug reports, suggestions, and contributions are welcome. Please read [CONTRIBUTING.md](CONTRIBUTING.md).

## License

This project is distributed under the MIT License. See [LICENSE](LICENSE).
