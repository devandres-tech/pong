extends CharacterBody2D

@export var start_speed := 400.0
@export var speed_increase := 25.0
@export var max_speed := 900.0
@export var max_bounce_angle := 60.0   # degrees
@export var paddle_half_height := 35

var speed := 0.0

func launch(direction: Vector2) -> void:
	speed = start_speed
	velocity = direction.normalized() * speed

func _physics_process(delta: float) -> void:
	var collision := move_and_collide(velocity * delta)
	if not collision:
		return

	var collider := collision.get_collider()
	var normal := collision.get_normal()

	if collider.is_in_group("paddles") and absf(normal.x) > 0.5:
		_bounce_off_paddle(collider, normal)
	else:
		print('hit wall, bouncing')
		velocity = velocity.bounce(normal)

func _bounce_off_paddle(paddle: Node2D, normal: Vector2) -> void:
	speed = minf(speed + speed_increase, max_speed)

	# -1 (top edge) to +1 (bottom edge), 0 at the centre
	var offset := clampf(
		(global_position.y - paddle.global_position.y) / paddle_half_height,
		-1.0, 1.0)
	var angle := deg_to_rad(offset * max_bounce_angle)

	# normal.x tells us which way to leave: +1 off the left paddle, -1 off the right
	var direction := Vector2(signf(normal.x) * cos(angle), sin(angle))
	velocity = direction * speed
