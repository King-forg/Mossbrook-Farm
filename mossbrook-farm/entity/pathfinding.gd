extends CharacterBody2D
 
enum State { Idle, Wander, Flee, Sleep }
 
@export var walkspeed := 50.0
@export var runspeed := 80.0
@export var wanderradius := 300.0
@export var maxattempts := 10
@export var waitmin := 1.0
@export var waitmax := 3.0
 
@export_group("Run")
@export var fleetrigger := 80.0 	#run when within this
@export var fleesafe := 220.0 	#stop when out of this
@export var fleestep := 200.0 	#run this far every time
@export var repath_interval := 0.3
 
@export_group("Sleep")
@export var sleepchance := 0.45 	#chance of sleeping at end of idle
@export var sleepmin := 5.0
@export var sleepmax := 12.0
@export var wakedistance := 50.0 	# lower than idle
 
@onready var navagent: NavigationAgent2D = $NavigationAgent2D
 
var state := State.Idle
var statetimer := 0.0
var repathtimer := 0.0
var player: Node2D
 
func _ready() -> void:
	await get_tree().physics_frame #wait for physics
	player = get_tree().get_first_node_in_group("player")
	idle()
 
func _physics_process(delta: float) -> void:
	if not is_node_ready() or navagent == null:
		return
 
	var dist := INF
	if player:
		dist = global_position.distance_to(player.global_position)
 
	# switches to flee if player too close
	if state == State.Sleep and dist < wakedistance:
		flee()
	elif state != State.Flee and state != State.Sleep and dist < fleetrigger:
		flee()
		
	match state:
		State.Idle:
			statetimer -= delta
			if statetimer <= 0.0:
				if randf() < sleepchance:
					sleep()
				else:
					wander()
	 
		State.Wander:
			if navagent.is_navigation_finished():
				idle()
			else:
				movepath(walkspeed)
	 
		State.Flee:
			if dist > fleesafe:
				idle()
			else:
				repathtimer -= delta
				# change path when last ends or timer up
				if repathtimer <= 0.0 or navagent.is_navigation_finished():
					repathtimer = repath_interval
					fleetarget()
				if navagent.is_navigation_finished():
					velocity = Vector2.ZERO  #cornered
				else:
					movepath(runspeed)
 
		State.Sleep:
			statetimer -= delta
			if statetimer <= 0.0:
				idle()

	$AnimatedSprite2D.updateanim(velocity)
 
#state change after this line
 
func idle() -> void:
	state = State.Idle
	velocity = Vector2.ZERO
	statetimer = randf_range(waitmin, waitmax)
	$AnimatedSprite2D.changestatus("Idle")
 
func sleep() -> void:
	state = State.Sleep
	velocity = Vector2.ZERO
	statetimer = randf_range(sleepmin, sleepmax)
	$AnimatedSprite2D.changestatus("Sleep")
 
func wander() -> void:
	if wandertarget():
		state = State.Wander
		$AnimatedSprite2D.changestatus("Wander")
	else:
		idle()
 
func flee() -> void:
	state = State.Flee
	repathtimer = 0.0
	$AnimatedSprite2D.changestatus("Flee")
 
# movement stuff
 
func movepath(speed: float) -> void:
	var nextpos := navagent.get_next_path_position()
	velocity = global_position.direction_to(nextpos) * speed
	move_and_slide()
 
# random point which returns if invalid
# returns 'Vector2.INF' if not reachable

func snap(candidate: Vector2) -> Vector2:
	var map := get_world_2d().navigation_map
	var snappoint := NavigationServer2D.map_get_closest_point(map, candidate)
	var path := NavigationServer2D.map_get_path(map, global_position, snappoint, true)
	if path.is_empty() or path[-1].distance_to(snappoint) > 5.0:
		return Vector2.INF
	return snappoint
 
func wandertarget() -> bool:
	for i in maxattempts:
		var offset := Vector2.from_angle(randf() * TAU) * wanderradius * sqrt(randf())
		var point := snap(global_position + offset)
		if point == Vector2.INF:
			continue
		# stop from going out of range
		if point.distance_to(global_position) > wanderradius:
			continue
		navagent.target_position = point
		return true
	return false
 
func fleetarget() -> bool:
	if player == null:
		return false
	 
	var away := (global_position - player.global_position).normalized()
	var current_dist := global_position.distance_to(player.global_position)
	 
	for i in maxattempts:
		# go away from player and then further out
		# detect collisions too
		var spread := lerpf(0.4, PI, float(i) / maxattempts)
		var dir := away.rotated(randf_range(-spread, spread))
		var point := snap(global_position + dir * fleestep)
		if point == Vector2.INF:
			continue
		# dont allow ones towards player
		if point.distance_to(player.global_position) <= current_dist:
			continue
		navagent.target_position = point
		return true
	return false
