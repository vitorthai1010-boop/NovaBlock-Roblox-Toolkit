# UI Helpers

## GuiUtils

Location: `src/UI/GuiUtils.lua`

- `AddCorner(guiObject, radius?)`: adds a UICorner. Default radius is 8 pixels.
- `AddStroke(guiObject, color?, thickness?, transparency?)`: adds a UIStroke with optional styling.
- `Tween(instance, tweenInfo, properties)`: creates and plays a Tween, returning the Tween object.

Use this module from a client LocalScript for player interface work. Review the example in `examples/GuiUtilsExample.client.lua`.
