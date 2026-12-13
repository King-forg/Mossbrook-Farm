extends CharacterBody2D

enum State { Idle, Follow, Sleep, Jump}

@export var walkspeed := 35.0
@export var repathinterval := 0.3

@export_group("follow")
@export var followstop := 48.0 #stop in this
@export var followresume := 80.0 #start follow out of this

@export_group("sleep")
@export var sleepafter := 8.0 #sleeps while still for this long
@export var wakedist := 100.0 #wakes up if player further away than this

@export_group("jump")
@export var jumpchance := 0.1 #chance when idle to jump
@export var jumptime := 0.6 #time for jump to finish

@onready var navagent := $NavigationAgent2D

var sitting : bool
var state := State.Idle
var statetime  := 0.0
var repathtime := 0.0
var player: Node2D

func _ready() -> void:
	$Area2D.input_event.connect(_on_click_area)
	await get_tree().physics_frame #waitforphysics
	player = get_tree().get_first_node_in_group("player")
	idle(sitting)
	
func _on_click_area(_viewport: Node, event: InputEvent, _shape_ids: int) -> void:
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
		sitting = not sitting
		idle(sitting)

func _physics_process(delta: float) -> void:
	if sitting:
		return
	if not is_node_ready() or navagent == null or player == null:
		return
	
	var dist := global_position.distance_to(player.global_position)
	
	# start following if player moves
	if state== State.Sleep and dist > wakedist:
		follow()
	elif state == State.Idle and dist > followresume:
		follow()
	
	match state:
		State.Idle:
			statetime -= delta
			$AnimatedSprite2D.face_toward(player.global_position - global_position)
			if statetime <= 0.0:
				sleep()
			elif randf() < jumpchance * delta:
				jump()
			
		State.Follow:
			if dist <= followstop:
				idle(sitting)
			else:
				repathtime -= delta
				if repathtime <= 0.0:
					repathtime= repathinterval
					navagent.target_position = player.global_position
				if navagent.is_navigation_finished():
					velocity = Vector2.ZERO
				else:
					movepath(walkspeed)
		
		State.Sleep:
			pass
			
		State.Jump:
			statetime -= delta
			if statetime <= 0.0:
				idle(sitting)
			
	$AnimatedSprite2D.update_animation(velocity)

#state changes after this

func idle(sitting) -> void:
	state = State.Idle
	velocity = Vector2.ZERO
	if sitting == false:
		statetime = sleepafter
	$AnimatedSprite2D.change_status("Idle")

func sleep() -> void:
	if sitting:
		return
	state = State.Sleep
	velocity = Vector2.ZERO
	$AnimatedSprite2D.change_status("Sleep")

func follow() -> void:
	if sitting:
		return
	state = State.Follow
	velocity = Vector2.ZERO
	$AnimatedSprite2D.change_status("Follow")

#call this later for other ways of making it jump
func jump() -> void:
	if sitting:
		return
	state = State.Jump
	velocity = Vector2.ZERO
	statetime = jumptime
	$AnimatedSprite2D.change_status("Jump")
	
# the movement suff

func movepath(speed: float) -> void:
	var nextpos : Vector2 = navagent.get_next_path_position()
	velocity = global_position.direction_to(nextpos) * speed
	move_and_slide()
