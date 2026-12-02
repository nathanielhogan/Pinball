extends RigidBody2D

@onready var animation: AnimatedSprite2D = $AnimatedSprite2D
@export var ball: RigidBody2D
@export var launch_force: float = 1000
@export var score_amount: int = 2






var angle_vector = Vector2.ZERO
func _on_area_2d_body_entered(body: Node2D) -> void:
	
	if body == ball:
		angle_vector = (ball.global_position - global_position).normalized()
		#print(ball.global_position.x - global_position.x)
		#print(ball.global_position.y - global_position.y)
		ball.linear_velocity = ball.linear_velocity + launch_force * angle_vector # use apply central impulse??
		#ball.apply_central_impulse(launch force * angle_vector)
		animation.play("on_hit")
		# Global.score += score_amount
		# print(Global.score)
	pass # Replace with function body.
