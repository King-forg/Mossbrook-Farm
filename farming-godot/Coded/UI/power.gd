extends Button

@export var click_sound: AudioStreamPlayer

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	pressed.connect(_on_pressed)

func _on_pressed() -> void:
	if click_sound:
		click_sound.play()
	await get_tree().create_timer(1.0).timeout
	get_tree().quit()
