extends Area2D

@onready var npc := get_parent()

func _on_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		npc.call("set_player_inside", true)

func _on_body_exited(body: Node2D) -> void:
	if body.is_in_group("player"):
		npc.call("set_player_inside", false)
