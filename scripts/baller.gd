extends RigidBody2D

var velocity = Vector2.ZERO
var rng = RandomNumberGenerator.new()

@export var maximum_velocity: float

var temp = 0


# kinda backward dictionary
var valuable_collision = { "Edges": 1, "Circular_Bumper": 2}

### STARTING POSITION FOR THE FIRST LEVEL
#460, 585.0453



# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#turn off sleeping (we want it not to be able to sleep)
	can_sleep = true
	
	
	pass


func _process(_delta: float) -> void:
	# set a maximum velocity if needed
	max_velocity(9000)
	
	
	#prints launch velocity
	if(abs(linear_velocity.y) > 0 and temp < 1):
		temp += 1
		print(linear_velocity)
		#can_sleep = false

func max_velocity(maximum) -> void:
	
	var scalar_velocity = sqrt(linear_velocity.x **2 + linear_velocity.y ** 2)
	
	if scalar_velocity > maximum:
		linear_velocity.x = linear_velocity.x * maximum / scalar_velocity
		linear_velocity.y = linear_velocity.y * maximum / scalar_velocity

#func _on_body_entered(body: Node) -> void:
	#print(body.name)
	#if body.name in ["Edges"]:
		#
		#Global.score += 1
		#print(Global.score)
	###print(body.get_meta("Score"))
		
func _input(event):
	if not Global.debug:
		return
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		position = event.position




func _on_area_2d_body_entered(body: Node2D) -> void:
	#print(body.name)
	
	if body.name in valuable_collision:
		
		Global.score += valuable_collision[body.name]
		print(Global.score)
	pass # Replace with function body.
