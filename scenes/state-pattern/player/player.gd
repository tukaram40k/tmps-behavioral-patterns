extends CharacterBody2D

var speed = 65
var player_state

var idle_anim
var run_anim
var atk_anim

func _ready():
	idle_anim = Idle.new()
	run_anim = Running.new()
	atk_anim = Attacking.new()

func _physics_process(_delta):
	var direction = Input.get_vector("run_left", "run_right", "run_up", "run_down")
	var atk = Input.is_action_pressed("attack")

	if atk:
		player_state = "attacking"
	elif direction == Vector2.ZERO:
		player_state = "idle"
	else:
		player_state = "running"
		velocity = direction * speed
		move_and_slide()

	if player_state == "attacking":
		atk_anim.play($AnimatedSprite2D)
	elif player_state == "running":
		run_anim.play($AnimatedSprite2D, direction)
	else:
		idle_anim.play($AnimatedSprite2D)

func player():
	pass
