extends CharacterBody2D

enum states {Idle, Wander, Eat, Sleep, StartEat, Clean, Startled, Think}

var statevar := ["Idle", "Wander", "Eat", "Sleep", "Starteat", "Clean", "Startled", "Think"]

@export_group("Cat Behaviour")
@export var Aggressiveness : float = randf_range(0.0,1.0)
@export var adhdmode : bool = false
@export_range(0.0,1.0) var adhdchance : float = 0.05

@export_group("Movement")
@export var walkspeed : float = 25.0
@export var runspeed : float= 90.0
@export var wanderradius: float = 120.0

@export_group("Idle")
@export var idletime : float = randf_range(0.0,10.0)

@export_group("Think")
@export var thinktime : float =randf_range(2.0,4.0)

@export_group("Wander")
@export var wandertime : float = randf_range(5.0,30.0)

@export_group("Eat")
@export var eattime : float = randf_range(10.0,20.0)

@export_group("Sleep")
@export var sleeptime : float = randf_range(10.0,50.0)

@export_group("StartEat")
@export var starteats : bool = true
@export var starteattime : float = 2.0

@export_group("Clean")
@export var cleantime : float = randf_range(10.0,30.0)

@export_group("Startled")
@export var startledtime : float = randf_range(5.0,20.0)


@onready var navagent := $NavigationAgent2D
@onready var thoughtbubble = $Emotions


var state := states.Idle
var pendingstate := states.Idle # thoughts
var thinkingtime := 5.0
var started := false
var timer := 0.0
var travelling := false
var movespeed := 0.0
var scareorigin = null
var hunger := 0.0
var tiredness := 0.0

var thoughts := {
	states.StartEat: "Food",
	states.Eat: "Food",
	states.Sleep: "Sleep",
	states.Startled: "Startled",
	states.Wander: "Cat",
}

#adhd mode :D
var daydreams := [states.StartEat, states.Sleep, states.Wander]

func _ready() -> void:
	await get_tree().physics_frame #waitforphysics
	started = true
	picknext()

func _physics_process(delta: float) -> void:
	if not started or navagent == null:
		return
	
	hunger = minf(hunger + delta / 120.0, 1.0)
	tiredness = minf(tiredness + delta / 200.0, 1.0)
	timer -= delta
	
	if travelling:
		movepath(movespeed)
		if state == states.Wander and timer <= 0.0:
			changestate(states.Idle) #bored of walking
	else:
		match state:
			states.Idle:
				idle()
			states.Eat:
				eat()
			states.Sleep:
				sleep()
			states.StartEat:
				starteat()
			states.Clean:
				clean()
			states.Startled:
				startled()
			states.Think:
				think()
	$AnimatedSprite2D.update_animation(velocity)

#state changes after this

func idle() -> void:
	if timer <= 0.0:
		picknext()

func eat() -> void:
	if timer <= 0.0:
		changestate(states.Clean) #cats wash after eating
		
func sleep() -> void:
	if timer <= 0.0:
		changestate(states.Idle)

func starteat() -> void:
	if timer <= 0.0:
		changestate(states.Eat)

func clean() -> void:
	if timer <= 0.0:
		picknext()
		
func startled() -> void:
	if timer <= 0.0:
		changestate(states.Clean) #stress licks

func think() -> void:
	if timer > 0.0:
		return
	if adhdmode and randf() > adhdchance:
		#procrastinating
		var options := daydreams.duplicate()
		options.erase(pendingstate)
		startthinking(options.pick_random())
	else:
		changestate(pendingstate)

# state changes after this

func changestate(newstate: states) -> void:
	state = newstate
	thoughtbubble.current = thoughts.get(state, "")
	
	match state:
		states.Idle:
			stopmoving("Idle", idletime)
		states.Wander:
			walkto(randomnavpoint(), walkspeed, "Wander")
			timer = wandertime
		states.StartEat:
			walktospot("food_spot", walkspeed, "Wander")
		states.Eat:
			hunger = 0.0
			stopmoving("Eat", eattime)
		states.Sleep:
			walktospot("sleep_spot", walkspeed, "Wander")
		states.Clean:
			stopmoving("Clean", cleantime)
		states.Startled:
			walktospot("hide_spot", runspeed, "Startled")

func arrived() -> void:
	match state:
		states.Wander:
			changestate(states.Idle)
		states.StartEat:
			stopmoving("StartEat", starteattime if starteats else 0.0)
		states.Sleep:
			tiredness = 0.0
			stopmoving("Sleep", sleeptime)
		states.Startled:
			stopmoving("Idle", startledtime)
			

func picknext() -> void:
	var weights := {
		states.Idle: 3.0,
		states.Wander: 3.0,
		states.Clean: 1.0,
		states.StartEat:hunger * 8.0,
		states.Sleep: tiredness * 8.0,
	}
	startthinking(weightedpick(weights))
	
func startthinking(choice :states) -> void:
	if not thoughts.has(choice):
		changestate(choice)
		return
		
	pendingstate = choice
	state = states.Think
	travelling = false
	velocity = Vector2.ZERO
	thoughtbubble.current = thoughts[choice]
	$AnimatedSprite2D.change_status("Idle")
	timer = thinktime
	if adhdmode:
		timer *= 0.6 #attention lower
		
#can be called
func startle(source: Vector2) -> void:
	scareorigin = source
	changestate (states.Startled)
	
# the movement suff

func movepath(speed: float) -> void:
	if navagent.is_navigation_finished():
		travelling = false
		velocity = Vector2.ZERO
		arrived()
		return
	var nextpos : Vector2 = navagent.get_next_path_position()
	velocity = global_position.direction_to(nextpos) * speed
	move_and_slide()

func walkto(pos: Vector2, speed: float, anim: String) -> void:
	navagent.target_position = pos
	movespeed = speed
	travelling = true
	$AnimatedSprite2D.change_status(anim)
	
func walktospot(group :String, speed: float, anim: String) -> void:
	var spots := get_tree().get_nodes_in_group(group)
	if spots.is_empty():
		changestate(states.Idle)#give up
		return
	var spot : Node2D = spots.pick_random()
	if state == states.Startled and scareorigin != null:
		#run to hiding spot far away
		for s in spots:
			if s.global_position.distance_to(scareorigin) > spot.global_position.distance_to(scareorigin):
				spot = s
	walkto(spot.global_position, speed,anim)
	
func stopmoving(anim : String, time :float) -> void:
	travelling = false
	velocity = Vector2.ZERO
	$AnimatedSprite2D.change_status(anim)
	timer = time

func randomnavpoint() -> Vector2:
	var p := global_position + Vector2.from_angle(randf() * TAU) * randf_range(30.0, wanderradius)
	return NavigationServer2D.map_get_closest_point(get_world_2d().navigation_map, p)
	
func weightedpick(weights: Dictionary) -> states:
	var total := 0.0
	for w in weights.values():
		total += w
	var roll := randf() * total
	for s in weights:
		roll -= weights[s]
		if roll <= 0:
			return s
	return states.Idle
