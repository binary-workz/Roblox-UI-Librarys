# Roblox UI Librarys

A collection of hosted Roblox UI libraries with standalone, source-specific documentation. Choose a library below and follow its README to build a complete menu without searching elsewhere for basic API usage.

## Libraries

| Library | Documentation | Raw source | License / notice | Original project |
|---|---|---|---|---|
| Fluent | [Read guide](Fluent/README.md) | [Library.luau](https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Fluent/source/Library.luau) | [LICENSE](Fluent/source/LICENSE) | [Upstream](https://github.com/dawid-scripts/Fluent) |
| Fluent-Soluna | [Read guide](Fluent-Soluna/README.md) | [Library.luau](https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Fluent-Soluna/source/Library.luau) | [LICENSE](Fluent-Soluna/source/LICENSE) | [Upstream](https://github.com/Soluna-Development/Library) |
| Luna | [Read guide](Luna/README.md) | [Library.luau](https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Luna/source/Library.luau) | [LICENSE](Luna/source/LICENSE) | [Upstream](https://github.com/Nebula-Softworks/Luna-Interface-Suite) |
| Neverlose | [Read guide](Neverlose/README.md) | [Library.luau](https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Neverlose/source/Library.luau) | [LICENSE-NOTICE.md](Neverlose/source/LICENSE-NOTICE.md) | [Upstream](https://github.com/ImInsane-1337/neverlose-ui) |
| Obsidian | [Read guide](Obsidian/README.md) | [Library.luau](https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Obsidian/source/Library.luau) | [LICENSE](Obsidian/source/LICENSE) | [Upstream](https://github.com/deividcomsono/Obsidian) |
| Mercury | [Read guide](Mercury/README.md) | [Library.luau](https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Mercury/source/Library.luau) | [NOTICE.md](Mercury/source/NOTICE.md) | [Upstream](https://github.com/deeeity/mercury-lib) |
| WindUI | [Read guide](WindUI/README.md) | [library.lua](https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/WindUI/src/library.lua) | [LICENSE](WindUI/src/LICENSE) | [Upstream](https://github.com/Footagesus/WindUI) |
| Hirimi | [Read guide](Hirimi/README.md) | [library.lua](https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Hirimi/src/library.lua) | [LICENSE](Hirimi/src/LICENSE) | [Upstream](https://github.com/teribu/Hirimi-Library) |
| OasisUI | [Read guide](OasisUI/README.md) | [library.lua](https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/OasisUI/src/library.lua) | [LICENSE](OasisUI/src/LICENSE) | [Upstream](https://github.com/Mold53/OasisUI) |
| FlowUI (external only) | [Read guide](FlowUI/README.md) | [Upstream source](https://github.com/deathstrat/FlowUI/blob/main/Source.luau) | Redistribution permission unverified | [Upstream](https://github.com/deathstrat/FlowUI) |
| MacLib | [Read guide](MacLib/README.md) | [Library.luau](https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/MacLib/source/Library.luau) | [LICENSE](MacLib/source/LICENSE) | [Upstream](https://github.com/biggaboy212/Maclib) |
| VindUI Reborn (external only) | [Read guide](VindUI-Reborn/README.md) | [Archived source](https://raw.githubusercontent.com/Xyraniz/VaultUI/main/Libraries/VindUI-Reborn/source.lua) | Redistribution permission unverified | [Upstream](https://github.com/Skinny-yz/VVind-UI) |

## Fluent fork lineage

Fluent-Soluna is a fork of [Fluent Renewed](https://github.com/ActualMasterOogway/Fluent-Renewed), which is itself a fork of the original [Fluent by Dawid Scripts](https://github.com/dawid-scripts/Fluent).

```text
Fluent (Dawid Scripts)
└── Fluent Renewed
    └── Fluent-Soluna (Soluna Development)
```

## Getting started

1. Choose a library.
2. Open its README and copy the complete starter menu.
3. Customize the window, tabs, controls and callbacks using the individual examples.
4. Use the documented unload method (the starter menus include Right Shift handlers).

Each README includes the direct loader, complete starter menu, control examples, state and callbacks, appearance/configuration APIs when present, lifecycle and troubleshooting. API names and arguments differ between libraries.

```lua
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Fluent/source/Library.luau"))()
```

## Directory layout

```text
LibraryName/
├── README.md
└── source/
    ├── Library.luau
    └── LICENSE or attribution notice
```

The former `LibraryName/Library.luau` paths have moved to `LibraryName/source/Library.luau`. Update existing loaders accordingly. The former `Soluna/` directory is now `Fluent-Soluna/`; its raw source URL has changed.

WindUI, Hirimi and OasisUI use `src/library.lua` and `src/LICENSE` within their respective directories instead of the `source/` layout above.

FlowUI and VindUI Reborn are external references only; no local source or license is provided for either.

## Source and attribution

- MacLib: unmodified VaultUI source snapshot with the original project's MIT license.
- VindUI Reborn: documented external reference to the VaultUI snapshot; redistribution permission unverified.

- OasisUI: complete upstream v1.9.1 bundle with original MIT license.
- FlowUI: restored OuroFlow source is referenced externally; redistribution permission is unverified.
- Hirimi: complete upstream v1.0.0 release bundle with original MIT license; the optional addons are not included.
- WindUI: complete unmodified upstream v1.6.66 bundle with original MIT license.
- Fluent: original Dawid Scripts 1.1.0 modules assembled into a standalone bundle, rather than the exact release artifact.
- Fluent-Soluna, Luna, Neverlose, Obsidian and Mercury: original hosted source snapshots, with source files unchanged during the directory move.
- Available licenses and attribution notices are retained. Mercury's redistribution permission was confirmed by the repository owner; no standalone upstream license file was located. Neverlose retains its upstream MIT designation notice.
- Some libraries fetch additional external icons or assets. Luna's snapshot is deprecated upstream. The guides were reviewed against the hosted source, but not executed in Roblox. Legacy teardown may not disconnect every internal event listener.
- The loaders require an authorized Luau environment providing dynamic compilation and HTTP access; they are not ordinary Roblox Studio LocalScript code. Review third-party source before execution.
