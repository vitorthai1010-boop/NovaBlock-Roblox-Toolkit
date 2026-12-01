# Utilities API

This page documents the initial utility modules.

## FormatNumber

Location: `src/Utilities/FormatNumber.lua`

### `FormatNumber.Compact(value, decimalPlaces?)`

Converts a finite number to a compact label using K, M, B, or T suffixes.

- `value` (number): finite value to format; NaN and positive or negative infinity are rejected.
- `decimalPlaces` (number, optional): integer from 0 to 10; defaults to 1.

Examples:

| Input | Output |
|---:|---:|
| `950` | `950` |
| `1200` | `1.2K` |
| `2500000` | `2.5M` |

## TableUtils

Location: `src/Utilities/TableUtils.lua`

- `ShallowCopy(source)`: copies the top-level keys and values.
- `DeepCopy(source)`: recursively copies nested tables and supports cyclic references.
- `Count(source)`: returns the number of key-value pairs.
- `Contains(source, target)`: checks whether a value exists in the table.
- `Keys(source)`: returns an array containing the table's keys.

All functions expect a table as their source argument. Review the source and test it in Roblox Studio before using it in a published experience.

## Status

These APIs are initial implementations. They have not yet been verified in Roblox Studio, and may change as the toolkit develops.
