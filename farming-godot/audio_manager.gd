extends Node

@onready var music = $MusicPlayer

var current_tween: Tween
var musicvol = 0.1
var fade = 3.0
var music_muted := false

var musictracks = [preload("res://assets/music/music1.mp3"), preload("res://assets/music/music2.mp3")]

func _ready():
	music.volume_db = -80
	start_music()
	
func set_muted(muted: bool):
	music_muted = muted
	if current_tween and current_tween.is_valid():
		current_tween.kill()
	current_tween = create_tween()
	var target_volume_db := -80.0 if music_muted else linear_to_db(musicvol)
	current_tween.tween_property(music, "volume_db", target_volume_db, 0.5)
	
func start_music():
	await get_tree().create_timer(randf_range(5.0, 20.0)).timeout
	
	while true:
		music.stream = musictracks.pick_random()
		music.play()
		
		current_tween = create_tween()
		var target_volume_db := -80.0 if music_muted else linear_to_db(musicvol)
		current_tween.tween_property(music, "volume_db", target_volume_db, fade)
		
		await music.finished
		
		current_tween = create_tween()
		current_tween.tween_property(music, "volume_db", -80, fade)
		
		await get_tree().create_timer(fade).timeout
