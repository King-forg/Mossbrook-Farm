extends TouchScreenButton


signal toggled(is_oN: bool)

@export var textureoff: AtlasTexture
@export var textureon: AtlasTexture

var istoggled: bool =false

func _ready() -> void:
	texture_normal = textureoff
	pressed.connect(_on_pressed)

func _process(delta: float) -> void:
	var isrunning: bool = Input.is_action_pressed("run")
	if isrunning != istoggled:
		_set_state(isrunning)
		
func _on_pressed() -> void:
	if istoggled:
		Input.action_release("run")
	else:
		Input.action_press("run")
	_set_state(!istoggled)

func _set_state(value: bool) -> void:
	istoggled = value
	if istoggled:
		texture_normal = textureon
	else:
		texture_normal = textureoff
	toggled.emit(istoggled)
