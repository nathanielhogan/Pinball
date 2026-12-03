extends Node2D

@export var ball: RigidBody2D
@export var launch_force: float = 670
#@export var min_random: float = 0.9
#@export var max_random: float = 1.1
@export var max_rotational_random:float = PI / 48 # in radians, between 0 and pi
@export var max_scalar_random:float = 0.1 # percentage based, 0.5 is between 50% and 150%
@export var score_amount: int = 1

@onready var launch_direction: Vector2 = Vector2.from_angle(
	global_rotation - PI / 2
)


func _ready() -> void:
	#assert(ball == null, "ball has not been set in inspector for a " + name)
	pass


func _on_spring_body_entered(body: Node2D) -> void:
	if body == ball:
	
		#var random_launch_direction:Vector2 = Vector2(
			#randf_range(min_random, max_random),
			#randf_range(min_random, max_random)
		#)
		var direction:Vector2 = launch_direction.normalized()
		
		direction = direction.rotated(randf_range(-max_rotational_random, max_rotational_random))
		var scalar_random: float = randf_range(1 - max_scalar_random, 1 + max_scalar_random)
		
		ball.apply_central_impulse(direction * launch_force * scalar_random)
		
		Global.score += score_amount
