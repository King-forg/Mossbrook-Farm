extends Button

const DEBUG_MAP := "res://assets/textures/Tileset/debugmap.tscn"
const MAIN_MAP := "res://assets/textures/Tileset/MainMap.tscn"

@onready var clicksound: AudioStreamPlayer = %ClickSound

var loading := false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	pressed.connect(_on_pressed)

func open_otherscene() -> void:
	var player := get_tree().get_first_node_in_group("player") as Node2D
	if player:
		GameState.player_position = player.global_position
		GameState.has_saved_position = true
		var camera := get_viewport().get_camera_2d()
		if camera != null:
			GameState.camera_position = camera.global_position

func _on_pressed() -> void:
	clicksound.play()
	if loading:
		return
		
	var tween := create_tween()	
	tween.tween_property(owner, "modulate:a", 1.0, 4)
	%Music.fadeout(4, -100, 0, false)
	
	var scene := get_tree().current_scene.scene_file_path
	
	if scene != DEBUG_MAP or scene != MAIN_MAP:
		scene = DEBUG_MAP
	
	if scene == DEBUG_MAP:
		loadscene(MAIN_MAP)
	else:
		loadscene(DEBUG_MAP)

	loadscene("res://Coded/tscn_scenes/main_menu.tscn")

const loadingscreenpath := preload("res://Coded/tscn_scenes/LoadingScreen.tscn")

func loadscene(target: String) -> void:
	if target.is_empty():
		return
	var loadingscreen := loadingscreenpath.instantiate()
	loadingscreen.nextscene = target
	get_tree().root.add_child(loadingscreen)
