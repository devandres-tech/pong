extends CharacterBody2D

@export var start_speed := 400.0

func launch(direction: Vector2) -> void:
	velocity = direction.normalized() * start_speed

func _physics_process(delta: float) -> void:
	var collision := move_and_collide(velocity * delta)
	if collision:
		velocity = velocity.bounce(collision.get_normal())
