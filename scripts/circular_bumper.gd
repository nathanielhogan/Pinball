extends RigidBody2D

@onready var animation: AnimatedSprite2D = $AnimatedSprite2D
@export var ball: RigidBody2D
@export var launch_force: float = 1000
@export var min_random: float = 0.9
@export var max_random: float = 1.1
@export var score_amount: int = 2






func _on_area_2d_body_entered(body: Node2D) -> void:
	
	if body == ball:
		
		# Slightly randomize launch direction
		var random_launch_direction = Vector2(
			randf_range(min_random, max_random),
			randf_range(min_random, max_random)
		)
		
		# finds the direction from the ball position and the bumper position
		var direction = (ball.global_position - global_position).normalized() * random_launch_direction
		ball.apply_central_impulse(direction * launch_force)
		
		animation.play("on_hit")
		
		# Global.score += score_amount # lowkey I like this place for score
