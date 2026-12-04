extends Node2D

@export var speed: Vector2 = Vector2(-40.0, 0.0)

func _process(delta: float) -> void:
	if position.x < -7500:
		position.x = -7500
		speed.x = abs(speed.x)
	elif position.x > 0:
		position.x = 0
		speed.x = -abs(speed.x)
	position += speed * delta
