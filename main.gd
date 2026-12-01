extends Node2D
# Simple Flappy Bird. Everything is drawn in code, no art files needed.
# Press Space or click to flap.

const WIDTH := 480.0
const HEIGHT := 720.0
const GRAVITY := 1400.0
const FLAP_SPEED := -430.0
const PIPE_SPEED := 160.0
const PIPE_WIDTH := 70.0
const PIPE_GAP := 180.0
const PIPE_EVERY := 1.6  # seconds between pipes
const BIRD_X := 120.0
const BIRD_RADIUS := 16.0

var bird_y := HEIGHT / 2
var bird_vel := 0.0
var pipes := []  # each pipe: {"x": float, "gap_y": float, "scored": bool}
var timer := 0.0
var score := 0
var best := 0
var playing := false
var dead := false


func _ready() -> void:
	reset()


func reset() -> void:
	bird_y = HEIGHT / 2
	bird_vel = 0.0
	pipes.clear()
	timer = PIPE_EVERY  # spawn first pipe right away
	score = 0
	playing = false
	dead = false


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("flap"):
		if dead:
			reset()
		else:
			playing = true
			bird_vel = FLAP_SPEED


func _process(delta: float) -> void:
	if playing and not dead:
		update_game(delta)
	queue_redraw()


func update_game(delta: float) -> void:
	# Bird physics
	bird_vel += GRAVITY * delta
	bird_y += bird_vel * delta

	# Spawn pipes
	timer += delta
	if timer >= PIPE_EVERY:
		timer = 0.0
		var gap_y := randf_range(160.0, HEIGHT - 160.0)
		pipes.append({"x": WIDTH + PIPE_WIDTH, "gap_y": gap_y, "scored": false})

	# Move pipes, score, remove old ones
	for pipe in pipes:
		pipe.x -= PIPE_SPEED * delta
		if not pipe.scored and pipe.x + PIPE_WIDTH < BIRD_X:
			pipe.scored = true
			score += 1
	pipes = pipes.filter(func(p): return p.x > -PIPE_WIDTH)

	# Collisions
	if bird_y < 0 or bird_y > HEIGHT:
		die()
	for pipe in pipes:
		var in_x: bool = BIRD_X + BIRD_RADIUS > pipe.x and BIRD_X - BIRD_RADIUS < pipe.x + PIPE_WIDTH
		var in_gap: bool = bird_y - BIRD_RADIUS > pipe.gap_y - PIPE_GAP / 2 and bird_y + BIRD_RADIUS < pipe.gap_y + PIPE_GAP / 2
		if in_x and not in_gap:
			die()


func die() -> void:
	dead = true
	best = max(best, score)


func _draw() -> void:
	# Sky
	draw_rect(Rect2(0, 0, WIDTH, HEIGHT), Color(0.45, 0.78, 0.95))
	# Pipes
	for pipe in pipes:
		var top_h: float = pipe.gap_y - PIPE_GAP / 2
		var bottom_y: float = pipe.gap_y + PIPE_GAP / 2
		draw_rect(Rect2(pipe.x, 0, PIPE_WIDTH, top_h), Color(0.2, 0.7, 0.25))
		draw_rect(Rect2(pipe.x, bottom_y, PIPE_WIDTH, HEIGHT - bottom_y), Color(0.2, 0.7, 0.25))
	# Bird
	draw_circle(Vector2(BIRD_X, bird_y), BIRD_RADIUS, Color(1.0, 0.85, 0.1))
	draw_circle(Vector2(BIRD_X + 6, bird_y - 5), 4, Color.WHITE)
	draw_circle(Vector2(BIRD_X + 7, bird_y - 5), 2, Color.BLACK)
	# Text
	var font := ThemeDB.fallback_font
	draw_string(font, Vector2(0, 80), str(score), HORIZONTAL_ALIGNMENT_CENTER, WIDTH, 56, Color.WHITE)
	if not playing:
		draw_string(font, Vector2(0, 400), "Press Space or click to start", HORIZONTAL_ALIGNMENT_CENTER, WIDTH, 24, Color.WHITE)
	if dead:
		draw_string(font, Vector2(0, 360), "Game over", HORIZONTAL_ALIGNMENT_CENTER, WIDTH, 40, Color.WHITE)
		draw_string(font, Vector2(0, 410), "Best: %d  (press to retry)" % best, HORIZONTAL_ALIGNMENT_CENTER, WIDTH, 24, Color.WHITE)
