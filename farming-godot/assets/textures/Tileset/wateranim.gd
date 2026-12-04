extends Area2D

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player"):
		body.call("set_swimming", true)


func _on_body_exited(body: Node) -> void:
	if body.is_in_group("player"):
		body.call("set_swimming", false)
