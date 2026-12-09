extends Node2D

@onready var ball: CharacterBody2D = $Ball
@onready var ball_spawn: Marker2D = $CenterLine/BallSpawnMarker2D

func _ready() -> void:
	ball.global_position = ball_spawn.global_position
	ball.launch(Vector2.LEFT)
