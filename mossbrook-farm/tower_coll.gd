extends Area2D

var inside := false
const towercoords := Vector2(-628, -135)

func _process(delta: float) -> void:
	if inside:
		if Input.is_action_just_pressed("interact"):
			%Player.position = towercoords


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		inside = true


func _on_body_exited(body: Node2D) -> void:
	if body is Player:
		inside = false
