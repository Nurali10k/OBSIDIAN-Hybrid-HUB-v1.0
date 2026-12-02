# OBSIDIAN Hybrid HUB v1.0

A modular, server-authoritative Luau starter project for **your own Roblox experience**. It is not an executor script and has no code for injecting into other people's games.

## Included

- Eight character themes: Venom, Carnage, Shadow Demon, The Eye, Backrooms Entity, Ghost Rider, Slenderman, and Void God.
- A dark red interface, transformations, modest server-validated pulse ability, movement speed change, and procedural aura visuals.
- Keyboard and touch controls, Russian / English / Kyrgyz UI, lite effects, basic cleanup, and guarded remote requests.
- Empty configurable sound and animation asset ID fields. No working IDs are invented or bundled.

The character themes use original abstract effects and colors. They do not import copyrighted character models. Ability currently applies low damage to nearby humanoids in your own test experience; adjust or remove damage to fit your game.

## Install with Rojo

1. Install Roblox Studio and Rojo using their official instructions.
2. Open a new Roblox Studio experience that you own.
3. In this project folder, run `rojo serve default.project.json`.
4. In Studio, connect the Rojo plugin to the local server and sync the project.
5. Start a Studio play test. The panel appears for each player. `Q` transforms, `E` uses the ability, and `Right Shift` toggles the panel. Touch devices get on-screen action buttons.
6. Publish only after reviewing permissions, gameplay balance, and any assets you add.

## Add your own sounds and animations

Use assets uploaded by you or that you have permission to use. Set IDs in `src/ReplicatedStorage/Obsidian/Config.lua` as `rbxassetid://YOUR_ID`. The hooks are configuration placeholders; this version does not yet load or play configured sounds/animations. The procedural aura needs no external asset.

## Layout

- `src/ReplicatedStorage/Obsidian/Config.lua` — character themes, UI text, cooldowns, and asset placeholders.
- `src/ReplicatedStorage/Obsidian/Effects.lua` — procedural decorations and pulse visuals.
- `src/ServerScriptService/ObsidianServer.server.lua` — server validation, cooldowns, cleanup, transformation, and ability logic.
- `src/StarterPlayer/StarterPlayerScripts/ObsidianClient.client.lua` — interface and inputs.
- `default.project.json` — Rojo mapping.

## Review and limits

Reviewed source for matching client/server remote names, all eight character entries, bounded target count/range, cooldown checks, player cleanup, and empty asset defaults. No Luau interpreter, Roblox Studio, or Rojo executable was available in the creation environment, so no parser, Studio play test, or runtime test was run. This is a starter implementation, not a verified published game. See `CHECKS.md` for the actual checks and known follow-up items.
