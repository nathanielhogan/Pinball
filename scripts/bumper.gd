class_name Bumper
extends Node2D

@export var ball: RigidBody2D
@export var hit_area: Area2D
@export var launch_force: float = 1000.0
@export var max_rotational_random: float = PI / 48 # nats random method, in radians, between 0 and pi
@export var max_scalar_random: float = 0.1 # percentage based, 0.5 is between 50% and 150%
@export var score_amount: int = 1 #amount an object will score for when hit


func _ready() -> void:
	assert(ball != null, "ball needs to be assigned in " + name)
	assert(hit_area != null, "hit_area needs to be assigned in " + name)
	hit_area.body_entered.connect(_on_hit_area_body_entered) #need to link in code now since this class isnt gonna show up in the editor


func _on_hit_area_body_entered(body: Node2D) -> void:
	pass



func _get_launch_direction() -> Vector2:
	print("_get_launch_direction() not implemented in " + name)
	return Vector2.ZERO
