extends Area2D

var inside := false


func _process(delta: float) -> void:
	if inside:
		loadscenelong("res://temple.tscn")
	
const loadingscreenpath = preload("res://Coded/tscn_scenes/LoadingScreen.tscn")

func loadscenelong(target: String) -> void:
	var tween := create_tween()
	tween.tween_property(%Transfer, "color", Color(0.0,0.0,0.0,1.0), 1.0)
	tween.tween_property(%Player, "position", Vector2(632,-970) , 1.0)
	await get_tree().create_timer(1).timeout
	loadscene(target)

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
