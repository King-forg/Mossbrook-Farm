extends CanvasLayer

@onready var progress_bar: ProgressBar = $Root/BottomContainer/VBoxContainer/ProgressBar

@export var nextscene: String = ""
@export var wait_time: float = 1.0

var progress: Array = []
var loading_started := false

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	if nextscene.is_empty():
		push_error("Loading screen has no target scene")
		set_process(false)
		return
	var err := ResourceLoader.load_threaded_request(nextscene)
	if err != OK:
		push_error("Failed to load scene " + nextscene)
		set_process(false)
		return
	loading_started = true

func _process(_delta: float) -> void:
	if not loading_started:
		return
	var status := ResourceLoader.load_threaded_get_status(nextscene, progress)
	
	if not progress.is_empty():
		progress_bar.value = progress[0] * 100.0
	
	match status:
		ResourceLoader.THREAD_LOAD_LOADED:
			set_process(false)
			progress_bar.value = 100.0
			await get_tree().create_timer(wait_time).timeout
			var packed_scene := ResourceLoader.load_threaded_get(nextscene) as PackedScene
			if packed_scene:
				var err := get_tree().change_scene_to_packed(packed_scene)
				if err != OK:
					push_error("Failed to change to scene " + nextscene)
					return
				queue_free()
			else:
				push_error("Loaded resource is not a scene: " + nextscene)
