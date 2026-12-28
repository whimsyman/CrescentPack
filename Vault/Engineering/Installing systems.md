---
tags: ["guide","systems","rojo","luau","installation","dependencies"]
summary: "Install Crescent rules into a game folder and connect them through a server-owned service."
---
# Installing systems

Install Crescent rules into a game folder and connect them through a server-owned service.

## Before changes
Open the actual project root. Look for an existing server mapping, entry script and profile schema. In Systems, inspect the module and its tests. Select the top-level rules you need. The installer follows their local dependencies. Run the pack tests before adopting unfamiliar logic.
## Where the files go
Crescent Pack uses `crescent/Server` for ModuleScripts, `crescent/Tests` for specs and a separate config. In a mapped game inspect the diff for `ServerScriptService.Crescent` and the test project. Keep tests off the live server. If the installer reports a kept file, compare it against the new API before updating dependants.
## Connect one rule
Require a module from your server entry point. Give it explicit config and authoritative state. Check its return tuple against the matching spec. Replace state only on success. Emit the small UI change after the update. The modules do not choose your RemoteEvent names, save every change automatically or build a GUI.

Run [[Testing game logic]] on the installed version. Review [[Server modules]] and [[Persistent profiles]] before enabling purchases.
