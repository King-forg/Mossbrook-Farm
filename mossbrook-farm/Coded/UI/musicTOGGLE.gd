extends Button

@onready var music_on: NinePatchRect = $"../Musicon"
@onready var music_off: NinePatchRect = $"../MusicOFF"

@onready var clicksound: AudioStreamPlayer = $"../../ClickSound"

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	pressed.connect(_on_pressed)
	_update_icons()

func _on_pressed() -> void:
	clicksound.play()
	AudioManager.set_muted(!AudioManager.music_muted)
	_update_icons()

func _update_icons() -> void:
	music_on.visible = !AudioManager.music_muted
	music_off.visible = AudioManager.music_muted
