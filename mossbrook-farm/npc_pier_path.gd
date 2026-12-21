extends CharacterBody2D

const DIALOGUE_DATA = preload("res://Coded/Dialogue/dialoguesample.tres")
 
enum State { Idle, Wander, Talking }
 
@export var walkspeed : float = 20.0
@export var wanderradius := 300.0
@export var maxattempts := 10
@export var waitmin := 1.0
@export var waitmax := 3.0
@export var playerinside : bool 

@onready var navagent: NavigationAgent2D = $NavigationAgent2D

var randomspeech : Array = ["Random_Greetings", "Curious", "Stupid"]

var state := State.Idle
var statetimer := 0.0
var repathtimer := 0.0
var player: Node2D
var talking := false 

func _ready() -> void:
	await get_tree().physics_frame #wait for physics
	player = get_tree().get_first_node_in_group("player")
	idle()

func set_player_inside(value: bool) -> void:
	playerinside = value

func _process(delta: float) -> void:
	if playerinside:
		if Input.is_action_just_pressed("interact"):
			if state == State.Talking or Globals.typing:
				return
			var talk = get_tree().current_scene.get_node_or_null("CanvasLayer/Talking/DialogueBox")
			if talk == null:
				push_error("Could not find CanvasLayer/Talking/DialogueBox")
				return
			if not talk.call("loadfile", DIALOGUE_DATA):
				return
			var npc_id: String
			match self.name:
				"NPC Blacksmith":
					npc_id = "Blacksmith"
				"NPC Cook":
					npc_id = "Chef"
				"NPC-pirate":
					npc_id = "pirate"
				_:
					push_error("no dialogue npc id configured for " + self.name)
					return
			var groupname: String = randomspeech.pick_random()
			if not talk.groups.has(groupname):
				push_error("Dialogue group not found " + groupname)
				return
			talk.dialogueend.connect(_on_dialogue_end, CONNECT_ONE_SHOT)
			talking = true
			state = State.Talking
			velocity = Vector2.ZERO
			$AnimatedSprite2D.animation = "idle-forward"
			$AnimatedSprite2D.changestatus("Idle")
			talk.call("play", groupname, npc_id)

func _on_dialogue_end(_group: String) -> void:
	if state == State.Talking:
		idle()

func _physics_process(delta: float) -> void:
	if state == State.Talking:
		velocity = Vector2.ZERO
		$AnimatedSprite2D.updateanim(Vector2.ZERO)
		return
	if not is_node_ready() or navagent == null:
		return
 
	var dist := INF
	if player:
		dist = global_position.distance_to(player.global_position)
 
	# switches to flee if player too close
		
	match state:
		State.Idle:
			statetimer -= delta
			if statetimer <= 0.0:
				wander()
	 
		State.Wander:
			if navagent.is_navigation_finished():
				idle()
			else:
				movepath(walkspeed)

	$AnimatedSprite2D.updateanim(velocity)
 
#state change after this line
 
func idle() -> void:
	state = State.Idle
	velocity = Vector2.ZERO
	statetimer = randf_range(waitmin, waitmax)
	$AnimatedSprite2D.changestatus("Idle")
 
func wander() -> void:
	if wandertarget():
		state = State.Wander
		$AnimatedSprite2D.changestatus("Wander")
	else:
		idle()
 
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
	var path := NavigationServer2D.map_get_path(map, global_position, snappoint, true, navagent.navigation_layers)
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
