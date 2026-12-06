extends Button

func _on_savefile_pressed() -> void:
	var player:= get_tree().get_first_node_in_group("player") as Node2D
	var current_scene := get_tree().current_scene
	
	if player == null or current_scene == null:
		return
		
	var camera_position := Vector2.ZERO
	var camera := get_viewport().get_camera_2d()
	if camera != null:
		camera_position = camera.global_position
	
	var save_data := {
		"version": 1,
		"scene": current_scene.scene_file_path,
		"staffactive": GameState.staffactive,
		"health": GameState.health,
		"oxygen": GameState.oxygen,
		"player_position": [player.global_position.x, player.global_position.y],
		"has_saved_position": true,
		"camera_position": [camera_position.x, camera_position.y],
		"direction": [GameState.direction.x, GameState.direction.y],
		"itemsanim": GameState.itemsanim,
		"inputtype": GameState.inputtype,
		"housetype": GameState.housetype,
		"inwater": GameState.inwater,
		"under": GameState.under,
		"itemid": GameState.itemid,
		"inpselect": GameState.inpselect,
		"house_config": GameState.house_config,
		"has_house_config": GameState.has_house_config
	}
	
	var save_text := JSON.stringify(save_data)
	
	if OS.has_feature("web"):
		JavaScriptBridge.download_buffer(
			save_text.to_utf8_buffer(),
			"savefile.json",
			"application/json"
		)
	else:
		var file := FileAccess.open("user://savefile.json", FileAccess.WRITE)
		if file == null:
			return
		file.store_string(save_text)
		file.close()
