extends Area2D

var bodyin := false

func _process(delta: float) -> void:
	if bodyin == true and Input.is_action_pressed("interact"):
		leavehouse()
		
func leavehouse() -> void:
	get_tree().change_scene_to_file("res://assets/textures/Tileset/MainMap.tscn")


func _on_body_entered(body: Node2D) -> void:
	bodyin = true


func _on_body_exited(body: Node2D) -> void:
	bodyin = false
