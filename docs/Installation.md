# Installation

## Recommended folder layout

Create this structure in Roblox Studio:

```text
ReplicatedStorage
└── NovaBlock
    ├── Modules
    ├── Utilities
    ├── Systems
    └── UI
```

Copy each repository `.lua` file into a ModuleScript with the same name and place it in the matching folder.

## Runtime placement

- Shared modules and UI helpers can be stored in ReplicatedStorage when both server and client need access.
- DataStoreService and gameplay-authoritative systems must only be required by server Scripts or server-only modules.
- LocalScript examples belong in a client execution location such as StarterPlayerScripts or StarterGui.
- Server Script examples belong in ServerScriptService.

## DataStore testing

DataStore access requires a published experience and appropriate Studio API access. Use a separate test store name while developing. Never experiment with test code against important live player data.

## Important

This repository is source code, not an automatic Roblox package installer. Copy the modules into your experience and verify them in Roblox Studio. Review each module's comments and API guide before use.
