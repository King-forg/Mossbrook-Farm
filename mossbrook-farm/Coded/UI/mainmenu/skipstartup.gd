extends Button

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
