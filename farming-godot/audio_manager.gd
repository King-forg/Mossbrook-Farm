extends Node

const MUSIC_VOLUME_DB := -20.0
const MUTED_VOLUME_DB := -80.0
const FADE_DURATION := 0.5

@onready var music: AudioStreamPlayer = $MusicPlayer

var music_muted := false
var fade_tween: Tween

func set_muted(muted: bool) -> void:
	music_muted = muted
	if fade_tween and fade_tween.is_valid():
		fade_tween.kill()
	fade_tween = create_tween()
	fade_tween.tween_property(music, "volume_db",
		MUTED_VOLUME_DB if muted else MUSIC_VOLUME_DB, FADE_DURATION)
