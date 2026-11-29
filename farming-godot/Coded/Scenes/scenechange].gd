extends Button

const LOADING_SCREEN = preload("res://Coded/tscn_scenes/LoadingScreen.tscn")
const DEBUG_MAP := "res://assets/textures/Tileset/debugmap.tscn"
const MAIN_MAP := "res://assets/textures/Tileset/MainMap.tscn"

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
		
	var scene := get_tree().current_scene.scene_file_path
	
	if scene != DEBUG_MAP or scene != MAIN_MAP:
		scene = DEBUG_MAP
	
	if scene == DEBUG_MAP:
		_load_scene(MAIN_MAP)
	else:
		_load_scene(DEBUG_MAP)

func _load_scene(target_scene: String) -> void:
	loading = true
	open_otherscene()
	get_tree().paused = false

	var loading_screen := LOADING_SCREEN.instantiate()
	get_tree().current_scene.add_child(loading_screen)

	await get_tree().process_frame
	await get_tree().process_frame

	get_tree().call_deferred("set", "paused", false)
	var error := get_tree().change_scene_to_file(target_scene)
	if error != OK:
		push_error("Failed to load scene: " + target_scene)
		if is_instance_valid(loading_screen):
			loading_screen.queue_free()
		loading = false
