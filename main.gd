extends Node2D

const GRAVITY := 1400.0
const FLAP_SPEED := -430.0
const PIPE_SPEED := 160.0
const PIPE_SPACING := 256.0
const BIRD_RADIUS := 16.0

@onready var bird: Sprite2D = $Course/Bird
@onready var pipes := $Course/Pipes
@onready var card := $Card
@onready var score_label := $Score

var speed_y := 0.0
var score := 0
var best := 0

func _ready() -> void:
	set_physics_process(false)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("flap"):
		if card.visible:
			start_round()
		speed_y = FLAP_SPEED

func start_round() -> void:
	score = 0
	score_label.text = "0"
	score_label.show()
	card.hide()
	bird.position.y = $Course.size.y / 2
	for pipe in pipes.get_children():
		place_pipe(pipe, $Course.size.x + pipe.get_index() * PIPE_SPACING)
	pipes.show()
	set_physics_process(true)

func place_pipe(pipe: Node2D, x: float) -> void:
	pipe.position = Vector2(x, randf_range(165, $Course.size.y - 165))

func _physics_process(delta: float) -> void:
	speed_y += GRAVITY * delta
	bird.position.y += speed_y * delta
	bird.rotation = clampf(speed_y / 950.0, -0.32, 0.75)
	if bird.position.y <= BIRD_RADIUS or bird.position.y >= $Course.size.y - BIRD_RADIUS:
		end_round()
		return
	var step_x := PIPE_SPEED * delta
	var bird_left := bird.position.x - BIRD_RADIUS
	for pipe in pipes.get_children():
		pipe.position.x -= step_x
		var right_edge: float = pipe.position.x + pipe.get_node("Lower").texture.get_width()
		# Award one point on the tick the back edge passes the bird.
		if right_edge < bird_left and right_edge + step_x >= bird_left:
			score += 1
			score_label.text = str(score)
		if right_edge < 0:
			place_pipe(pipe, pipe.position.x + PIPE_SPACING * pipes.get_child_count())
		for half: Sprite2D in pipe.get_children():
			var hitbox := half.get_rect().grow(BIRD_RADIUS)
			if hitbox.has_point(half.to_local(bird.global_position)):
				end_round()
				return

func end_round() -> void:
	set_physics_process(false)
	best = maxi(score, best)
	score_label.hide()
	$Card/Title.text = "Game over"
	$Card/Hint.text = "Score %d   ·   Best %d\nSpace or click to retry" % [score, best]
	card.show()
