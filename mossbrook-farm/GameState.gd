extends Node

const HOUSE_CONFIG_PATH := "user://house_config.json"
const LEGACY_HOUSE_CONFIG_PATH := "res://saved.bin"

# IF YOU ARE EDITING ANY OF THESE SETTINGS YOU ARE CHEATING!!!!!!!!!!!!!!!!!!!
# However you are playing the game and you can play however you want to. Don't be limited by me lol.

signal house_config_changed

var staffactive := false
var health := 10
var oxygen := 10
var player_position := Vector2.ZERO
var has_saved_position := false
var camera_position := Vector2.ZERO
var direction := Vector2.ZERO
var itemsanim := false
var inputtype : bool = false 
var housetype : bool = false # Has big house?
var inwater := false
var under := false
var itemid : String
var inpselect := false
var typing := false

var house_config: Dictionary = {}
var has_house_config := false


signal itemanimsignal(direction ,itemid)

func _ready() -> void:
	load_house_config()

func load_house_config() -> void:
	house_config = {}
	has_house_config = false

	if FileAccess.file_exists(HOUSE_CONFIG_PATH):
		var file := FileAccess.open(HOUSE_CONFIG_PATH, FileAccess.READ)
		if file == null:
			push_error("Could not open %s" % HOUSE_CONFIG_PATH)
			return

		var parsed = JSON.parse_string(file.get_as_text())
		file.close()
		if parsed is Dictionary:
			house_config = parsed
			has_house_config = true
			return

	if FileAccess.file_exists(LEGACY_HOUSE_CONFIG_PATH):
		var legacy_file := FileAccess.open(LEGACY_HOUSE_CONFIG_PATH, FileAccess.READ)
		if legacy_file == null:
			push_error("Could not open %s" % LEGACY_HOUSE_CONFIG_PATH)
			return

		var legacy_data = JSON.parse_string(legacy_file.get_as_text())
		legacy_file.close()
		if legacy_data is Dictionary:
			house_config = legacy_data
			if not house_config.has("Walls"):
				var legacy_wall := int(house_config.get("wall", 1)) - 1
				house_config["Walls"] = clampi(legacy_wall, 0, 23)
			has_house_config = true

func save_house_config() -> void:
	var file := FileAccess.open(HOUSE_CONFIG_PATH, FileAccess.WRITE)
	if file == null:
		push_error("Could not save house configuration to %s" % HOUSE_CONFIG_PATH)
		return

	file.store_string(JSON.stringify(house_config))
	file.close()
	has_house_config = true
	house_config_changed.emit()

func load_from_dict(data: Dictionary) -> void:
	if int(data.get("version", 0)) != 1:
		push_error("Unsupported save version")
		return

	# JSON has no int type, so numbers arrive as floats and need casting
	staffactive = bool(data.get("staffactive", staffactive))
	health = int(data.get("health", health))
	oxygen = int(data.get("oxygen", oxygen))
	itemsanim = bool(data.get("itemsanim", itemsanim))
	inputtype = bool(data.get("inputtype", inputtype))
	housetype = bool(data.get("housetype", housetype))
	inwater = bool(data.get("inwater", inwater))
	under = bool(data.get("under", under))
	itemid = str(data.get("itemid", itemid))
	inpselect = bool(data.get("inpselect", inpselect))

	direction = _to_vec2(data.get("direction"), direction)
	has_saved_position = bool(data.get("has_saved_position", false))
	player_position = _to_vec2(data.get("player_position"), player_position)
	camera_position = _to_vec2(data.get("camera_position"), camera_position)

	var incoming = data.get("house_config", {})
	house_config = incoming if incoming is Dictionary else {}
	if bool(data.get("has_house_config", false)):
		save_house_config()  # persists to user:// and emits house_config_changed
	else:
		has_house_config = false
		house_config_changed.emit()

	# Load the saved scene (or reload the current one) so everything re-reads GameState
	var scene_path := str(data.get("scene", ""))
	var tree := get_tree()
	if scene_path.begins_with("res://") and ResourceLoader.exists(scene_path):
		tree.change_scene_to_file(scene_path)
	else:
		tree.reload_current_scene()

	await tree.process_frame
	await tree.process_frame  # let the new scene's _ready() finish
	_apply_saved_positions()

func _apply_saved_positions() -> void:
	if not has_saved_position:
		return

	var player := get_tree().get_first_node_in_group("player") as Node2D
	if player != null:
		player.global_position = player_position

	var camera := get_viewport().get_camera_2d()
	if camera != null:
		camera.global_position = camera_position
		camera.reset_smoothing()

func _to_vec2(value, fallback: Vector2) -> Vector2:
	if value is Array and value.size() >= 2:
		return Vector2(float(value[0]), float(value[1]))
	return fallback
