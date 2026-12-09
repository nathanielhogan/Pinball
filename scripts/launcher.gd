class_name Launcher
extends CharacterBody2D

@export var ball: Node2D


#squish variables -> only keep if reused maybe?? more obvious what each is
var spring_compress: float # the percentage that the spring compresses ex: 100px -> 20 px will be .8
var plunger_start: float # the y position that the ball part of the launcher starts
var plunger_end: float # the farthest y position that you can pull the plunger ball
var plunger_distance: float # the distance over which the plunger is pulled down in pixels
var spring_offset: float # plugs in start value to find b in slope form, two negatives cancel

var can_move = false

@export var machine_edge = 480 # position of the right ball, used to check if the ball left the launch area


### Starting position for first level
#460, 600

var dragging = false
var click_radius = 8 # Size of the sprite.



func _ready() -> void:
	assert(ball != null, "ball needs to be assigned in " + name)
	spring_compress = 0.8
	plunger_start = position.y
	plunger_end = plunger_start + 80
	plunger_distance = plunger_end - plunger_start
	spring_offset = 1 + (spring_compress * plunger_start / plunger_distance)
	
	await get_tree().create_timer(.6).timeout
	can_move = true



func _input(event):
	if not can_move:
		return
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if (event.position - position).length() < click_radius:
			# Start dragging if the click is on the sprite.
			if not dragging and event.pressed:
				dragging = true
		# Stop dragging if the button is released.
		if dragging and not event.pressed:
			dragging = false
			position.y = plunger_start
			squish(1) # resets the spring
			can_move = false
			await get_tree().create_timer(1.5).timeout
			if(ball.position.x > machine_edge):
				print("You have to hit it harder")
				can_move = true
	if event is InputEventMouseMotion and dragging:
		# While dragging, move the sprite with the mouse.
		if event.position.y > plunger_start and event.position.y < plunger_end:
			position.y = event.position.y
			#this is using the puller's position but they are linked so it works
			#percentage spring shrinks
			squish((-spring_compress * position.y / plunger_distance) + spring_offset)


func _physics_process(_delta: float) -> void:
	pass

func squish(amount) -> void:
	$Spring.scale = Vector2(1, amount)

func reset_launcher() -> void:
	position.y = plunger_start
	can_move = true
