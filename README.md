# NovaBlock Roblox Toolkit

Open-source tools, reusable modules, and development systems for Roblox experiences, maintained by **NovaBlock Studios**.

## Purpose

NovaBlock Roblox Toolkit aims to make Roblox game development more organized and accessible by providing reusable Luau code, practical examples, and clear documentation.

## Project principles

- **Reusable:** build components that can be used across different Roblox experiences.
- **Maintainable:** keep code modular, readable, and easy to extend.
- **Documented:** explain what each tool does and how to use it.
- **Practical:** include examples that demonstrate real use cases.
- **Roblox-focused:** design for Roblox Studio and the Luau environment.

## Repository structure

```text
src/
  Modules/       Reusable ModuleScripts
  Systems/       Larger gameplay and framework systems
  Utilities/     Small helper functions
  UI/            Reusable interface components
examples/        Demonstrations and sample implementations
docs/            Guides and API documentation
tests/           Test plans and automated tests where supported
```

## Current contents

| Component | Location | Status |
|---|---|---|
| Cooldown | `src/Modules/Cooldown.lua` | Initial implementation |
| FormatNumber | `src/Utilities/FormatNumber.lua` | Initial implementation |
| TableUtils | `src/Utilities/TableUtils.lua` | Initial implementation |

## Examples

Runnable starting points are available in `examples/`:

- `FormatNumberExample.server.lua`
- `TableUtilsExample.server.lua`

See the setup comments at the top of each example. These examples have not yet been verified in Roblox Studio.

## Getting started

1. Browse the `src` directory and choose a module.
2. Add the module to your Roblox experience as a `ModuleScript`.
3. Require it from a Script or LocalScript as appropriate.
4. Read the module documentation and examples before integrating it into a live experience.

## Compatibility

The toolkit is written for Roblox and Luau. Each component should document any server-side, client-side, or shared-runtime requirements. Compatibility should be verified in Roblox Studio before production use.

## Project status

This project is in its early development stage. APIs and folder organization may evolve as the toolkit grows.

## Contributing

Suggestions, bug reports, and contributions are welcome. Please read [CONTRIBUTING.md](CONTRIBUTING.md) before submitting changes.

## License

See [LICENSE](LICENSE) for the terms of use.
