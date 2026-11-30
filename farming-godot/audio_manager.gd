extends Node

@onready var music = $MusicPlayer

var current_tween: Tween
var musicvol = 0.1
var fade = 3.0
var music_muted := false

var musictracks = [preload("res://assets/music/music1.mp3"), preload("res://assets/music/music2.mp3"), preload("res://assets/music/music3.mp3")]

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

func is_main_menu() -> bool:
	var scene = get_tree().current_scene
	return scene != null and scene.scene_file_path == "res://Coded/tscn_scenes/main_menu.tscn"
	
func start_music():
	await get_tree().process_frame
	await get_tree().create_timer(randf_range(5.0, 20.0)).timeout
	
	while true:
		if is_main_menu():
			await get_tree().create_timer(0.5).timeout
			continue
		
		music.stream = musictracks.pick_random()
		music.volume_db = -80
		music.play()
		
		if current_tween and current_tween.is_valid():
			current_tween.kill()
		current_tween = create_tween()
		var target_volume_db := -80.0 if music_muted else linear_to_db(musicvol)
		current_tween.tween_property(music, "volume_db", target_volume_db, fade)
		
		while music.playing and not is_main_menu():
			await get_tree().create_timer(0.5).timeout
		
		if music.playing:
			if current_tween and current_tween.is_valid():
				current_tween.kill()
			current_tween = create_tween()
			current_tween.tween_property(music, "volume_db", -80, fade)
			await current_tween.finished
			music.stop()
		
		await get_tree().create_timer(fade).timeout
