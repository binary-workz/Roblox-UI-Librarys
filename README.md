# Roblox UI Librarys

A curated collection of mirrored Roblox UI library source files, credited to their original authors.

## Libraries

| Library | Hosted source | Raw URL | Upstream |
|---|---|---|---|
| Fluent | [Library.luau](Fluent/Library.luau) | [Raw](https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Fluent/Library.luau) | [dawid-scripts/Fluent](https://github.com/dawid-scripts/Fluent) |
| Soluna | [Library.luau](Soluna/Library.luau) | [Raw](https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Soluna/Library.luau) | [Soluna-Development/Library](https://github.com/Soluna-Development/Library) |
| Luna | [Library.luau](Luna/Library.luau) | [Raw](https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Luna/Library.luau) | [Nebula-Softworks/Luna-Interface-Suite](https://github.com/Nebula-Softworks/Luna-Interface-Suite) |
| Neverlose | [Library.luau](Neverlose/Library.luau) | [Raw](https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Neverlose/Library.luau) | [ImInsane-1337/neverlose-ui](https://github.com/ImInsane-1337/neverlose-ui) |
| Obsidian | [Library.luau](Obsidian/Library.luau) | [Raw](https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Obsidian/Library.luau) | [deividcomsono/Obsidian](https://github.com/deividcomsono/Obsidian) |
| Mercury | [Library.luau](Mercury/Library.luau) | [Raw](https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Mercury/Library.luau) | [deeeity/mercury-lib](https://github.com/deeeity/mercury-lib) |

## Loading

Replace the library name in this URL with one of the hosted names above.

```lua
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/binary-workz/Roblox-UI-Librarys/main/Fluent/Library.luau"))()
```

## Notes and licenses

- Fluent: original Dawid Scripts 1.1.0 modules, assembled into a standalone bundle with a local module loader; not the exact upstream release artifact. Upstream credits include LinoriaLib, remote-spy, Acrylic, and the upstream bundler authors.
- Soluna, Luna, Obsidian and Neverlose: upstream source snapshots; existing external asset or icon dependencies remain intact.
- Mercury: original source by Deity and Abstract, mirrored on the repository owner's confirmation of redistribution permission. Upstream describes the project as open source; no standalone license file was found.
- Available original license files and upstream attribution notices are retained. Keep them with redistributed copies. All rights remain with the respective authors.
- Source files were retrieved and committed; Roblox runtime testing has not been performed. Review third-party code before executing it.
