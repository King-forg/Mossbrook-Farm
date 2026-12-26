extends Area2D

var inside := false


func _process(delta: float) -> void:
	if inside:
		if Input.is_action_just_pressed("interact"):
			loadscene("res://assets/textures/Tileset/MainMap.tscn")
	
const loadingscreenpath = preload("res://Coded/tscn_scenes/LoadingScreen.tscn")


func loadscene(target: String) -> void:
	if target.is_empty():
		return
	var loadingscreen := loadingscreenpath.instantiate()
	loadingscreen.nextscene = target
	get_tree().root.add_child(loadingscreen)

func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		inside = true


func _on_body_exited(body: Node2D) -> void:
	if body is Player:
		inside = false
