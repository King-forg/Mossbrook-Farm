extends Button

const MAIN_MAP := "res://assets/textures/Tileset/MainMap.tscn"

@onready var clicksound: AudioStreamPlayer = %ClickSound

var loading := false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	pressed.connect(_on_pressed)

func _on_pressed() -> void:
	clicksound.play()
	if loading:
		return
	loading = true
		
	var tween := create_tween()	
	tween.tween_property(owner, "modulate:a", 1.0, 4)
	%Music.fadeout(4, -100, 0, false)

	loadscene(MAIN_MAP)

const loadingscreenpath := preload("res://Coded/tscn_scenes/LoadingScreen.tscn")

func loadscene(target: String) -> void:
	if target.is_empty():
		return
	var loadingscreen := loadingscreenpath.instantiate()
	loadingscreen.nextscene = target
	get_tree().root.add_child(loadingscreen)
