extends Node2D

@onready var leftflipper: CharacterBody2D = $LeftFlipper
@onready var rightflipper: CharacterBody2D = $RightFlipper
@export var turnspeed = 40

@export var target_angle_left:float = deg_to_rad(-37)
@export var target_angle_right:float = deg_to_rad(37)

var start_angle:float = deg_to_rad(12)


func _ready() -> void:
	pass


func _physics_process(delta: float) -> void:
	var weight: float = 1.0 - exp(-turnspeed * delta)
	if Input.is_action_pressed("ui_left"): #while left arrow pressed
		leftflipper.rotation = lerp_angle(leftflipper.rotation, target_angle_left, weight) #lerp from starting rotation to target
	elif(Input.is_action_just_released("ui_left")): #when left arrow released move back to starting position
		leftflipper.rotation = start_angle
		
	if Input.is_action_pressed("ui_right"):
		rightflipper.rotation = lerp_angle(rightflipper.rotation, target_angle_right, weight)
	elif(Input.is_action_just_released("ui_right")):
		rightflipper.rotation = -start_angle
