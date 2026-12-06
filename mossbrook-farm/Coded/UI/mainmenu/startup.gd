
extends Label

var iformat : float
var scene_tree : SceneTree

func _ready() -> void:
	scene_tree = get_tree()
	%Controls.hide()
	modulate.a = 0.0
	var tween := create_tween()
	tween.tween_property(self, "modulate:a", 1.0, 0.5)
	tween.tween_interval(2)
	tween.tween_property(self, "modulate:a", 0.0, 0.5)
	await tween.finished
	if not is_inside_tree():
		return
	_on_pressed()


func _on_pressed() -> void:
	if Globals.inpselect:
		return
	Globals.inpselect = true
	%Label.hide()
	%Controls.show()
	%Timer.start()
	


func _on_timer_timeout() -> void:
	loadscene("res://Coded/tscn_scenes/main_menu.tscn")

const loadingscreenpath := preload("res://Coded/tscn_scenes/LoadingScreen.tscn")

func loadscene(target: String) -> void:
	if target.is_empty():
		return
	var loadingscreen := loadingscreenpath.instantiate()
	loadingscreen.nextscene = target
	get_tree().root.add_child(loadingscreen)
