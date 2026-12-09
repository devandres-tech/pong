extends CharacterBody2D

@export var speed := 400.0
@export var up_action := "p1_up"
@export var down_action := "p1_down"

func _physics_process(_delta: float) -> void:
	velocity.y = Input.get_axis(up_action, down_action) * speed
	move_and_slide()
