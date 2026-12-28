# Crescent Pack

Original low-poly scenery, game logic and production notes for Roblox creators.

![Northpass Lake, a faceted mountain landscape with a timber cabin and a jetty](Assets/Models/scenes/NorthpassLake.png)

[Download the compact library](https://github.com/whimsyman/CrescentPack/releases/download/v1.1.0/CrescentPack.zip) · [Editable Blender files and sound takes](https://github.com/whimsyman/CrescentPack/releases/download/v1.1.0/CrescentSources.zip) · [Read the vault](Vault/Home.md)

| Walkable buildings | Props and tools | Terrain |
| --- | --- | --- |
| [![Northpass](Assets/Collections/northpass.webp)](Vault/Art/Cabin%20roof%20fit.md) | [![Daywork](Assets/Collections/daywork.webp)](Vault/Studio/Fitting%20a%20held%20prop.md) | [![Highlands](Assets/Previews/terrain/highlands.png)](Vault/Art/Trails%20from%20the%20terrain%20report.md) |
| Check the canopy and entry | Fit tools to a hand | Read the trail data |

See the [chest from behind and fully open](Vault/Art/Chest%20hinge%20fit.md). Use [Mechanism](Systems/Server/Mechanism.luau) to control individual fitted parts. Use [PropMotion](Systems/Server/PropMotion.luau) to preview their travel from a common clock.

For a timing example, open the [ice pitch preview](Assets/Previews/cue/ice_pitch.png) and [sound mix](Assets/Previews/cue/ice_pitch.wav). Crescent's viewer plays them together and lets you step through release and impact. Review [the media workflow](Vault/Studio/Linking%20effect%20media.md) before you link the original sound and sprite files in Studio.

## Start with a playable scene

1. In Crescent 2.1, open **Settings → Libraries** to check the installed pack. Automatic download brings in the compact archive. It works alongside a creator's separate local library.
2. Choose a game plan in the vault. For a market game, inspect [FarmMarket](Systems/Server/FarmMarket.luau) and its [spec](Systems/Tests/FarmMarket.spec.luau). Install the module, configure the items and prices, then connect it to the server's plot and profile services. Run the installed tests.
3. Use **Assets** to preview a prop or surface. Keep the model metadata beside the GLB. Check the scale, moving parts, collision and ownership before uploading. Test in a separate place.
4. Use **Create** to preview and adjust a recipe. For a custom design, ask chat for original assets from scratch. Generated files still need to be reviewed in the intended place.

Without Crescent, open the `Vault` directory as an Obsidian vault, use the Luau modules in a server folder, import individual models from `Assets/Models` or edit the source archive. For Studio tests, put the server modules under `ServerScriptService.Crescent`, the specs under `ServerScriptService.CrescentTests` and run `require(game.ServerScriptService.CrescentTests.Runner)()` in a test place. Keep the test folder out of live builds.

## Contents of 1.1.0

| Resource | Contents |
| --- | --- |
| [Vault](Vault/Home.md) | 519 linked notes including 21 genre plans, server API examples, measurements and art guides |
| [Systems](Systems/Server) | 144 Luau modules, 144 specs, a Studio runner and starting configuration |
| [Models](Assets/Models) | 262 GLBs including Northpass Lake, 20 themed kits and detailed, faceted and soft variants |
| [Recipes](Assets/Recipes) | 84 sound designs, 45 effects, 29 animations, 18 synchronized actions, 12 terrain designs, 50 sprites, 6 procedural materials and 5 skies |
| [Surfaces](Assets/surfaces.json) | 720 tileable material recipes across 24 pattern families, each with a swatch |
| Optional sources | 39 editable Blender scenes and 264 rendered WAV takes |
| Optional 4K library | 2,280 PNG maps totaling 32,662,641,559 bytes in the reference build |

The 1,231 catalog entries count each model, recipe and surface once. A recipe describes what to render. Some outputs, including terrain and effects, are built on demand. Roblox asset IDs and game-specific publish permissions are separate.

## The 4K library

The compact download includes surface parameters and swatches. For a full local library, use **Settings → Libraries → Offline 4K library**, choose a folder with at least 35 GB free and build. You can pause between materials and resume. A single selected material can also be rendered at 256, 512, 1024, 2048 or 4096 pixels without keeping the entire collection.

From a source checkout with a Rust toolchain, build a small selection into a fresh test folder or build the whole library. The last argument filters by part of the material ID. Keep different resolutions in separate output folders.

```powershell
cargo run --release --locked -- Samples 1024 brick-kiln
cargo run --release --locked -- Library 4096
python -X utf8 tools/verify.py Library
```

The verifier uses Python 3.11 or newer. It checks file names, dimensions, sizes and SHA-256 digests against the reference [manifest](Assets/masters.json). Output can change across generator versions or rendering platforms. Back up edited files before rebuilding from the command line. Keep localized edits outside the generated folders.

## For maintainers

Edit the guides and Luau sources, then run `python -X utf8 tools/index.py` from the repository root. It rebuilds the reference notes and [inventory](pack.json). The compact release can be built with `python -X utf8 tools/release.py`. With Python 3.14 or newer and the original Blender and sound masters in `Library`, add `--sources` to also create the optional source archive. Keep those optional downloads separate from the compact ZIP.

This repository contains Crescent's original library only. It does not contain the contents of a creator's connected vault or third-party asset folders.
