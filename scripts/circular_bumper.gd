extends RigidBody2D

@onready var animation: AnimatedSprite2D = $AnimatedSprite2D
@export var ball: RigidBody2D
@export var launch_force: float = 1000


#@export var min_random: float = 0.9    # <-- Marcel's method (kinda like cartesian coordinates)
#@export var max_random: float = 1.1    # my bigges issue is the fact you multiply the vectors

# Nat's method, kinda like polar coordinates (I know whats going on with the randomness more)
@export var max_rotational_random:float = PI / 48 # in radians, between 0 and pi
@export var max_scalar_random:float = 0.1 # percentage based, 0.5 is between 50% and 150%

@export var score_amount: int = 2

func _ready() -> void:
	print(ball.name)
	#assert(ball == null, "ball has not been set in inspector for a " + name)

func _on_area_2d_body_entered(body: Node2D) -> void:
	
	if body == ball:
		
		## Slightly randomize launch direction
		#var random_launch_direction = Vector2(
			#randf_range(min_random, max_random),
			#randf_range(min_random, max_random)
		#)
		
		
		# why does this multiply by the random direction instead of adding ? @marcel
		## finds the direction from the ball position and the bumper position
		# var direction = (ball.global_position - global_position).normalized() * random_launch_direction
		# ball.apply_central_impulse(direction * launch_force)
		
		
		var direction: Vector2 = (ball.global_position - global_position).normalized() # finds direction the ball needs to go
		
		direction = direction.rotated(randf_range(-max_rotational_random, max_rotational_random)) # rotates it by random amount
		var scalar_random: float = randf_range(1 - max_scalar_random, 1 + max_scalar_random)
		
		ball.apply_central_impulse(direction * launch_force * scalar_random) # applies both scalar modifications
		
		animation.play("on_hit")
		
		Global.score += score_amount
		
