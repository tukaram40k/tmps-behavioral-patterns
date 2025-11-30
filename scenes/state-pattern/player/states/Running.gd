class_name Running
extends Node

func play(sprite: AnimatedSprite2D, dir: Vector2):
	if dir == Vector2.ZERO:
		return

	if dir.y == -1:
		sprite.play("run-w")
	if dir.x == 1:
		sprite.play("run-d")
	if dir.y == 1:
		sprite.play("run-s")
	if dir.x == -1:
		sprite.play("run-a")

	if dir.x > 0.5 and dir.y < -0.5:
		sprite.play("run-d")
	if dir.x > 0.5 and dir.y > 0.5:
		sprite.play("run-d")
	if dir.x < -0.5 and dir.y > 0.5:
		sprite.play("run-a")
	if dir.x < -0.5 and dir.y < -0.5:
		sprite.play("run-a")
