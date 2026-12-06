
extends VBoxContainer


func _on_mobile_pressed(toggled_on: bool) -> void:
	%click.play()
	Globals.inputtype = true
	loadscene("res://Coded/tscn_scenes/main_menu.tscn")


func _on_keyboard_pressed(toggled_on: bool) -> void:
	%click.play()
	Globals.inputtype = false
	loadscene("res://Coded/tscn_scenes/main_menu.tscn")

const loadingscreenpath := preload("res://Coded/tscn_scenes/LoadingScreen.tscn")

func loadscene(target: String) -> void:
	if target.is_empty():
		return
	var loadingscreen := loadingscreenpath.instantiate()
	loadingscreen.nextscene = target
	get_tree().root.add_child(loadingscreen)
