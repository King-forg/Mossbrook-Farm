extends AudioStreamPlayer

@onready var Music: AudioStreamPlayer = $"."

var fading: bool = false
var tween: Tween
var fadeoutpoint: float

func _ready() -> void:
	fadeoutpoint = Music.stream.get_length() - 5
	Music.finished.connect(_on_finished)
	fadein(4, 0, -100)
	
func _process(delta: float) -> void:
	if Music.playing and not fading and Music.get_playback_position() >= fadeoutpoint:
		fadeout(4, -100, 0, true)

func _on_finished() -> void:
	if not fading:
		fadein(4, 0, -100)
	
func fadein(duration: float, finaldb: float, startdb: float) -> void:
	fading = false
	Music.volume_db = startdb
	if not Music.playing:
		Music.play()
	
	if tween:
		tween.kill()
	tween = create_tween()
	tween.tween_property(Music, "volume_db", finaldb, duration)
	
func fadeout(duration: float, finaldb: float, startdb: float, repeat: bool) -> void:
	fading = true
	Music.volume_db = startdb
	
	if tween:
		tween.kill()
	tween = create_tween()
	tween.tween_property(Music, "volume_db", finaldb, duration)
	await tween.finished
	
	Music.stop()
	
	if repeat == true:
		fadein(4, 0, -100)
