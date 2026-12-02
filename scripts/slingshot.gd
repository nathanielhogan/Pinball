extends Node2D

@export var ball: RigidBody2D
@export var launch_force: float = 670
@export var min_random: float = 0.9
@export var max_random: float = 1.1
@export var score_amount: int = 1

@onready var spring: Area2D = $Spring # make export? its just a child node

@onready var launch_direction: Vector2 = Vector2.from_angle(
	global_rotation - PI / 2
)


func _ready() -> void:
	pass


func _on_spring_body_entered(body: Node2D) -> void:
	
	if body == ball:
	
		var random_launch_direction = Vector2(
			randf_range(min_random, max_random),
			randf_range(min_random, max_random)
		)
		var direction = launch_direction.normalized() * random_launch_direction
		
		ball.apply_central_impulse(direction * launch_force)
		
		# Global.score += score_amount
