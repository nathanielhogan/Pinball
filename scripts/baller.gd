class_name Baller
extends RigidBody2D


var rng = RandomNumberGenerator.new()

@export var maximum_velocity: float

var has_launched: bool = false

# the position of the mouse click during debug mode
var teleport_target = null  # Vector2 or null

### STARTING POSITION FOR THE FIRST LEVEL
#460, 585.0453
@onready var spawn_point: Vector2 = global_position  # where the ball is when game starts



func _ready() -> void:
	#sleeping is on for launch functionality currently
	can_sleep = true
	
	pass


func _process(_delta: float) -> void:
	# set a maximum velocity if needed
	max_velocity(maximum_velocity)
	
	
	#prints launch velocity
	if(abs(linear_velocity.y) > 0 and !has_launched):
		has_launched = true
		can_sleep = false
		print(linear_velocity)


# sets the velocity to the max if it ever excedes it
func max_velocity(maximum) -> void:
	# finds the current velocity using length function of vector2
	var scalar_velocity: float = linear_velocity.length()
	#sets velocity to the highest value we want
	if scalar_velocity > maximum:
		linear_velocity = linear_velocity * maximum / scalar_velocity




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

func _on_area_2d_body_entered(_body: Node2D) -> void:
	#not useful I don't think, use area for everything
	#check for collisionobeject2d that are in the scoreable group and scores them
	#if body.is_in_group("scoreable"):
		#Global.score += body.score_amount
		#print(body.score_amount)
		pass

func _on_area_2d_area_entered(_area: Area2D) -> void:
	#checks for area2d and area2d parent objects in the scoreable group and scores them
	
	#if area.is_in_group("scoreable"): #don't need because all areas are child nodes
		#Global.score += area.score_amount
		#print(area.score_amount)
	#if area.get_parent().is_in_group("scoreable"):
		#var parent = area.get_parent()
		#Global.score += parent.score_amount
		##print(parent.score_amount)
	
	pass

func respawn() -> void:
	teleport_target = spawn_point + Vector2(0, -20) 
	self.linear_velocity = Vector2.ZERO
	can_sleep = true
	sleeping = true
	has_launched = false
	
