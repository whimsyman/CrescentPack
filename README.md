# Crescent Pack

Original low-poly scenery, game logic and production notes for Roblox creators.

![Northpass Lake, a faceted mountain landscape with a timber cabin and a jetty](Assets/Models/scenes/NorthpassLake.png)

[Download the compact library](https://github.com/whimsyman/CrescentPack/releases/download/v1.0.1/CrescentPack.zip) · [Editable Blender files and sound takes](https://github.com/whimsyman/CrescentPack/releases/download/v1.0.1/CrescentSources.zip) · [Read the vault](Vault/Home.md)

The [hinge fitting guide](Vault/Art/Chest%20hinge%20fit.md) shows the rebuilt chest, the moving parts and a repeatable way to check clearance.

## Start with a playable scene

1. In Crescent 2, open **Settings → Libraries** to check the installed pack. Automatic download brings in the compact archive. It works alongside a creator's separate local library.
2. Choose a game plan in the vault. For a market game, inspect [FarmMarket](Systems/Server/FarmMarket.luau) and its [spec](Systems/Tests/FarmMarket.spec.luau). Install the module, configure the items and prices, then connect it to the server's plot and profile services. Run the installed tests.
3. Use **Assets** to preview a prop or surface. Keep the model metadata beside the GLB. Check the scale, moving parts, collision and ownership before uploading. Test in a separate place.
4. Use **Create** to preview and adjust a recipe. For a custom design, ask chat for original assets from scratch. Generated files still need to be reviewed in the intended place.

Without Crescent, open the `Vault` directory as an Obsidian vault, use the Luau modules in a server folder, import individual models from `Assets/Models` or edit the source archive. For Studio tests, put the server modules under `ServerScriptService.Crescent`, the specs under `ServerScriptService.CrescentTests` and run `require(game.ServerScriptService.CrescentTests.Runner)()` in a test place. Keep the test folder out of live builds.

## Contents of 1.0.1

| Resource | Contents |
| --- | --- |
| [Vault](Vault/Home.md) | 447 linked notes including 16 genre plans, server API examples, measurements and art guides |
| [Systems](Systems/Server) | 128 Luau modules, 128 specs, a Studio runner and starting configuration |
| [Models](Assets/Models) | 243 GLBs including Northpass Lake, 19 themed kits and detailed, faceted and soft variants |
| [Recipes](Assets/Recipes) | 75 sound designs, 44 effects, 24 animations, 12 synchronized actions, 12 terrain designs, 28 sprites, 6 procedural materials and 5 skies |
| [Surfaces](Assets/surfaces.json) | 720 tileable material recipes across 24 pattern families, each with a swatch |
| Optional sources | 38 editable Blender scenes and 236 rendered WAV takes |
| Optional 4K library | 2,280 PNG maps totaling 32,662,641,559 bytes in the reference build |

The 1,169 catalog entries count each model, recipe and surface once. A recipe describes what to render. Some outputs, including terrain and effects, are built on demand. Roblox asset IDs and game-specific publish permissions are separate.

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
