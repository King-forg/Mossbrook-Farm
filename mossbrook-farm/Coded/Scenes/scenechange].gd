extends Button

const LOADING_SCREEN = preload("res://Coded/tscn_scenes/LoadingScreen.tscn")
const DEBUG_MAP := "res://assets/textures/Tileset/debugmap.tscn"
const MAIN_MAP := "res://assets/textures/Tileset/MainMap.tscn"
const MAIN_MENU := "res://Coded/tscn_scenes/main_menu.tscn"

@onready var icon_debug: Control = $"../ResumeON"
@onready var icon_main: Control = $"../ResumeOFF"

var loading := false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	pressed.connect(_on_pressed)
	_update_icons()

func _update_icons() -> void:
	var on_debug := get_tree().current_scene.scene_file_path == DEBUG_MAP
	icon_debug.visible = on_debug
	icon_main.visible = !on_debug

func open_otherscene() -> void:
	var player := get_tree().get_first_node_in_group("player") as Node2D
	if player:
		GameState.player_position = player.global_position
		GameState.has_saved_position = true
		var camera := get_viewport().get_camera_2d()
		if camera != null:
			GameState.camera_position = camera.global_position

func _on_pressed() -> void:
	if loading:
		return
	
	_load_scene(MAIN_MENU)


func _load_scene(target_scene: String) -> void:
	loading = true
	open_otherscene()
	get_tree().paused = false

	var loading_screen := LOADING_SCREEN.instantiate()
	loading_screen.nextscene = target_scene
	get_tree().root.add_child(loading_screen)
