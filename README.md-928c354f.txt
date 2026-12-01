# Flappy Bird (Godot 4, GDScript)

A tiny Flappy Bird clone. All game code is in `main.gd`, and everything is drawn in code, so there are no art or sound files.

## Run
1. Install Godot 4.3 or newer.
2. Open Godot, click Import, pick `project.godot`.
3. Press F5.

## Controls
Space or left click to flap. Click again after game over to retry.

## Files
- `project.godot`: project settings and the `flap` input
- `main.tscn`: one Node2D with the script
- `main.gd`: the whole game
- `DESIGN.md`: one-page design doc

## Tweak it
Constants at the top of `main.gd` (gravity, pipe gap, speed) change how hard it is.
