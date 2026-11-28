extends Button

const MUSIC_VOLUME_DB := -20.0
const MUTED_VOLUME_DB := -80.0
const FADE_DURATION := 0.5

var music: AudioStreamPlayer 
@onready var music_on: NinePatchRect = $"InGameMenu/MainInGameMenu/VBoxContainer/Light2/HBoxContainer/MarginContainer/Musicon"
@onready var music_off: NinePatchRect = $"InGameMenu/MainInGameMenu/VBoxContainer/Light2/HBoxContainer/MarginContainer/MusicOFF"

@onready var clicksound: AudioStreamPlayer = $"../../ClickSound"

var music_muted := false
var fade_tween: Tween

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	music = get_tree().get_first_node_in_group("music") as AudioStreamPlayer
	if music == null:
		push_warning("No node in group 'music' is found")
	pressed.connect(_on_pressed) 
	if music_on: music_on.show()
	if music_off: music_off.hide()

func _on_pressed() -> void:
	clicksound.play()
	print("1")
	music_muted = !music_muted
	print("2")
	if music_on: music_on.visible = !music_muted
	print("3")
	if music_off: music_off.visible = music_muted
	print("4")
	if music:
		print("5")
		if fade_tween and fade_tween.is_valid():
			print("6")
			fade_tween.kill()
			print("7")
		fade_tween = create_tween()
		print("8")
		fade_tween.tween_property(music, "volume_db",
			MUTED_VOLUME_DB if music_muted else MUSIC_VOLUME_DB, FADE_DURATION)
		print("9")
