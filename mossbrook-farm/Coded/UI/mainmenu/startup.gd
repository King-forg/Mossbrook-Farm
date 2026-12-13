
extends Label

var iformat : float
var scene_tree : SceneTree

func _ready() -> void:
	scene_tree = get_tree()
	%Controls.hide()
	modulate.a = 0.0
	var tween := create_tween()
	tween.tween_property(self, "modulate:a", 1.0, 0.5)
	changetext()
	tween.tween_interval(2)
	tween.tween_property(self, "modulate:a", 0.0, 0.5)
	await tween.finished
	if not is_inside_tree():
		return
	_on_pressed()

func changetext() -> void:
	while true:
		self.label_settings.font_color = Color(0.25, 0.0, 0.0, 1.0)
		await get_tree().create_timer(0.05).timeout
		self.label_settings.font_color = Color(0.3, 0.0, 0.0, 1.0)
		await get_tree().create_timer(0.05).timeout
		self.label_settings.font_color = Color(0.35, 0.0, 0.0, 1.0)
		await get_tree().create_timer(0.05).timeout
		self.label_settings.font_color = Color(0.4, 0.0, 0.0, 1.0)
		await get_tree().create_timer(0.05).timeout
		self.label_settings.font_color = Color(0.45, 0.0, 0.0, 1.0)
		await get_tree().create_timer(0.05).timeout
		self.label_settings.font_color = Color(0.5, 0.0, 0.0, 1.0)
		await get_tree().create_timer(0.05).timeout
		self.label_settings.font_color = Color(0.55, 0.0, 0.0, 1.0)
		await get_tree().create_timer(0.05).timeout
		self.label_settings.font_color = Color(0.6, 0.0, 0.0, 1.0)
		await get_tree().create_timer(0.05).timeout
		self.label_settings.font_color = Color(0.65, 0.0, 0.0, 1.0)
		await get_tree().create_timer(0.05).timeout
		self.label_settings.font_color = Color(0.7, 0.0, 0.0, 1.0)
		await get_tree().create_timer(0.05).timeout
		self.label_settings.font_color = Color(0.75, 0.0, 0.0, 1.0)
		await get_tree().create_timer(0.05).timeout
		self.label_settings.font_color = Color(0.8, 0.0, 0.0, 1.0)
		await get_tree().create_timer(0.05).timeout
		self.label_settings.font_color = Color(0.75, 0.0, 0.0, 1.0)
		await get_tree().create_timer(0.05).timeout
		self.label_settings.font_color = Color(0.7, 0.0, 0.0, 1.0)
		await get_tree().create_timer(0.05).timeout
		self.label_settings.font_color = Color(0.65, 0.0, 0.0, 1.0)
		await get_tree().create_timer(0.05).timeout
		self.label_settings.font_color = Color(0.6, 0.0, 0.0, 1.0)
		await get_tree().create_timer(0.05).timeout
		self.label_settings.font_color = Color(0.55, 0.0, 0.0, 1.0)
		await get_tree().create_timer(0.05).timeout
		self.label_settings.font_color = Color(0.5, 0.0, 0.0, 1.0)
		await get_tree().create_timer(0.05).timeout
		self.label_settings.font_color = Color(0.45, 0.0, 0.0, 1.0)
		await get_tree().create_timer(0.05).timeout
		self.label_settings.font_color = Color(0.4, 0.0, 0.0, 1.0)
		await get_tree().create_timer(0.05).timeout
		self.label_settings.font_color = Color(0.35, 0.0, 0.0, 1.0)
		await get_tree().create_timer(0.05).timeout
		self.label_settings.font_color = Color(0.3, 0.0, 0.0, 1.0)
		await get_tree().create_timer(0.05).timeout
		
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
