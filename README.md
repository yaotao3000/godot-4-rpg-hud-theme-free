# Godot 4 RPG HUD Theme (MIT)
Breakwater Watch is a free, runnable Godot 4.6 HUD with health, shield, stamina, and procedural geometric placeholders.
The illustrated [RPG HUD & UI Theme](https://yaotao3000.itch.io/ability-cooldown-hud) is $2.94 on sale ($4.90 regular). The [eight-system bundle](https://itch.io/s/230500/small-hours-godot-46-systems-launch-sale) is $14.90 until 00:00 on December 20, 2026 Beijing time (16:00 UTC on December 19).

![Godot 4.6 running Breakwater Watch. Incoming damage drains shield first. Dash spends stamina.](docs/breakwater-hud.gif)

## Run the demo

1. Download and extract the [v1.0.0 project ZIP](https://github.com/yaotao3000/godot-4-rpg-hud-theme-free/releases/tag/v1.0.0).
2. Import `project.godot` in Godot 4.6 Standard and press **F5**.
3. Take two waves. The first drops shield to 15. The second drops shield to 0 and health to 95. Dash to spend stamina and restock to refill all three bars.

## Reuse the theme

Assign [`sample.tres`](sample.tres) as the **Theme** on a root `Control`. Set a child `ProgressBar`'s **Theme Type Variation** to `Health` or `Guard`. Use plain `ProgressBar` for stamina. The resource includes distinct fills, a shared track, and button focus, hover and disabled styles. Set `max_value` and `value` from your own game state. [`sample.gd`](sample.gd) shows the shield-first rule and keeps it separate from the resource.

After import, `godot --headless --path . --script res://tests/acceptance.gd` checks damage, stamina, restocking and the native theme variations.

## License and disclosure

[MIT](LICENSE) covers this project's code, theme, scenes, procedural geometry and documentation. The HUD adapts Small Hours' R3 free demo. Codex helped adapt and verify the project, write the documentation and prepare the actual runtime recording. `coast.gd` draws the background with Godot primitives. The project imports no artwork.
