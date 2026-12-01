# Flappy Bird

Fly the orange bird through the sea-green pipes. Space and left click both flap, start, and retry. One pair cleared earns one point. Touching a pipe, the ceiling, or the ground ends the round.

## How a round works

1. The title card waits for the first flap. Starting a round hides the card, resets the score, and places three pipe pairs ahead of the bird.
2. On each physics tick, gravity pulls the bird down and the pipes move left. A flap sets the bird's upward speed.
3. A pipe scores once when its back edge passes the bird. Each pair moves back to the end of the course with a new gap height after it leaves the screen.
4. A crash pauses movement and shows the score, best score, and retry control. The next flap starts a fresh round.

## Starting values

The bird falls with gravity of 1400 pixels/s². A flap sets its speed to 430 pixels/s upward. Pipes move at 160 pixels/s, with 256 pixels between pairs and a 180-pixel opening.