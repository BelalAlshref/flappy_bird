# Flappy Bird

A one-button Godot 4 game. Fly through the pipes over a pixel-art harbor. Each pair you clear earns one point.

## Run the game

1. Open Godot 4.3 or newer and click **Import**.
2. Select `project.godot`, then open the project.
3. Press **F5**. Press **Space** or **left-click** anywhere in the game to start and flap.
4. After a crash, use the same control to start a fresh round. Your best score lasts until you close the game.

## Where to make changes

| To change | Open |
| --- | --- |
| Gravity, flap strength, pipe speed, or spacing | The constants at the top of `main.gd`, the only gameplay script |
| The start card, score label, or bird's starting lane | `main.tscn` in Godot's 2D editor |
| The gap between pipes | `pipe_pair.tscn`. Move **Upper** and **Lower** equal distances away from the center to widen the gap. |
| The bird, pipes, or background | The three PNGs in `art/` |