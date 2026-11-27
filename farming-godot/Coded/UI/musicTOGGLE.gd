extends Button

const MUSIC_VOLUME_DB := -20.0
const MUTED_VOLUME_DB := -80.0
const FADE_DURATION := 0.5

@export var music: AudioStreamPlayer
@export var music_on: NinePatchRect
@export var music_off: NinePatchRect
@export var click_sound: AudioStreamPlayer

var music_muted := false
var fade_tween: Tween

func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	pressed.connect(_on_pressed) 
	if music_on: music_on.show()
	if music_off: music_off.hide()

func _on_pressed() -> void:
	if click_sound:
		click_sound.play()
	music_muted = !music_muted
	if music_on: music_on.visible = !music_muted
	if music_off: music_off.visible = music_muted
	if music:
		if fade_tween and fade_tween.is_valid():
			fade_tween.kill()
		fade_tween = create_tween()
		fade_tween.tween_property(music, "volume_db",
			MUTED_VOLUME_DB if music_muted else MUSIC_VOLUME_DB, FADE_DURATION)
