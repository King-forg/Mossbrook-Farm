extends CharacterBody2D

@export var speed: float = 10.0
var move_direction: Vector2 = Vector2.ZERO

@onready var timer: Timer = $Timer
@onready var audio : AudioStreamPlayer2D = $oom
@onready var mootimer : Timer = $toomer
@onready var sprite = $AnimatedSprite2D

@export var min_delay := 2.0
@export var max_delay := 9.0
@export var min_radius := 150.0
@export var max_radius := 600.0
@export var wait_for_finish := true

@export var rarechance := 0.01
@export var rarepitch := 0.5
@export var rarevol := 10
@export var min_pitch := 0.9
@export var max_pitch := 1.1

func _ready() -> void:
	mootimer.one_shot = true
	mootimer.timeout.connect(_on_mootimer_timeout)
	audio.finished.connect(_on_audio_finished)
	schedulenext()
	pickrandomdirection()

func schedulenext() -> void:
	mootimer.wait_time = randf_range(min_delay, max_delay)
	mootimer.start()

func pickpitch() -> float:
	if randf() < rarechance:
		return rarepitch
	return randf_range(min_pitch, max_pitch)

func _on_mootimer_timeout() -> void:
	var angle := randf_range(0.0, TAU)
	var distance := randf_range(min_radius, max_radius)
	audio.position = Vector2.from_angle(angle) * distance
	audio.pitch_scale = pickpitch()
	if audio.pitch_scale == rarepitch:
		audio.volume_db = rarevol
	else:
		audio.volume_db = 0.0
	audio.play()
	if not wait_for_finish:
		schedulenext()

func _on_audio_finished() -> void:
	if wait_for_finish:
		schedulenext()

func _physics_process(delta):
	var direction = Input.get_vector("move_left","move_right","move_up","move_down")
	
	sprite.update_animation(move_direction)
	
	velocity = move_direction * speed
	move_and_slide()
	
	if get_slide_collision_count() > 0:
		pickrandomdirection()
		
func pickrandomdirection() -> void:
	var randomx = randf_range(-1.0, 1.0)
	var randomy = randf_range(-1.0, 1.0)
	move_direction = Vector2(randomx, randomy).normalized()
	
	if randf() < 0.3:
		move_direction = Vector2.ZERO
		
	timer.wait_time = randf_range(1.0, 3.0)
	timer.start()

func _on_timer_timeout() -> void:
	pickrandomdirection()
