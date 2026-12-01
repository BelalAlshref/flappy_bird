# Flappy Bird: Design

## Overview
One-button arcade game. Fly a bird through gaps in pipes. Each pipe passed is one point.

## Player fantasy
Quick, tense, "one more try" runs of 10 to 60 seconds.

## Rules
- Flap sets the bird's upward speed. Gravity pulls it down.
- Pipes scroll left at a constant speed, with a random gap height.
- Touching a pipe, the top, or the bottom ends the run.
- Score is pipes passed. Best score is kept while the game is open.

## Controls
Space or left click: flap, start, retry.

## Tuning values (top of main.gd)
GRAVITY 1400, FLAP_SPEED -430, PIPE_SPEED 160, PIPE_GAP 180, PIPE_EVERY 1.6s.

## Game states
Ready (waiting for first flap) -> Playing -> Dead -> Ready.

## Edge cases
- Bird leaving the screen top or bottom counts as dead.
- Retry resets pipes, score, and bird position.

## Acceptance
A new player can start, score at least 1 point, die, and retry using only Space or click.

## Later ideas
Sound, sprites, difficulty ramp, saved high score.
