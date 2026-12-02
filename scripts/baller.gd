extends RigidBody2D

var velocity = Vector2.ZERO
var rng = RandomNumberGenerator.new()

@export var maximum_velocity: float

var has_launched = 0

### STARTING POSITION FOR THE FIRST LEVEL
#460, 585.0453



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#turn off sleeping (we want it not to be able to sleep)
	can_sleep = true
	
	
	pass


func _process(_delta: float) -> void:
	# set a maximum velocity if needed
	max_velocity(maximum_velocity)
	
	
	#prints launch velocity
	if(abs(linear_velocity.y) > 0 and has_launched < 1):
		has_launched += 1
		print(linear_velocity)
		#can_sleep = false

func max_velocity(maximum) -> void:
	
	var scalar_velocity = sqrt(linear_velocity.x **2 + linear_velocity.y ** 2)
	
	if scalar_velocity > maximum:
		linear_velocity.x = linear_velocity.x * maximum / scalar_velocity
		linear_velocity.y = linear_velocity.y * maximum / scalar_velocity



var teleport_target = null  # Vector2 or null

func _input(event):
	if not Global.debug:
		return
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		teleport_target = get_global_mouse_position()
		sleeping = false  # make sure the ball is awake so that it can teleport

func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	if teleport_target != null:
		#force ball to move to the specified spot by the physics directly
		state.transform = Transform2D(0.0, teleport_target)
		state.linear_velocity = Vector2.ZERO
		state.angular_velocity = 0.0
		teleport_target = null

func _on_area_2d_body_entered(body: Node2D) -> void:
	#not useful I don't think, use area for everything
	#check for collisionobeject2d that are in the scoreable group and scores them
	#if body.is_in_group("scoreable"):
		#Global.score += body.score_amount
		#print(body.score_amount)
		pass

func _on_area_2d_area_entered(area: Area2D) -> void:
	#checks for area2d and area2d parent objects in the scoreable group and scores them
	#print(area.name)
	#if area.is_in_group("scoreable"): #don't need because all areas are child nodes
		#Global.score += area.score_amount
		#print(area.score_amount)
	if area.get_parent().is_in_group("scoreable"):
		var parent = area.get_parent()
		Global.score += parent.score_amount
		#print(parent.score_amount)
