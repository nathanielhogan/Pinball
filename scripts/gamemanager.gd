class_name gamemanager
extends Node2D

@export var ball_count: int = 3
@export var ball: Baller
@export var launcher: Launcher

func _ready() -> void:
	assert(ball != null, "ball needs to be assigned in " + name)
	assert(launcher != null, "launcher needs to be assigned in " + name)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("Reset"):
		Global.reset()
	
	if Input.is_action_just_pressed("Debug"):
		if Global.debug:
			Global.debug = false
			print("Debug Off!")
		elif not Global.debug:
			Global.debug = true
			print("Debug On!")

func lose_ball() -> void:
	ball_count -= 1
	if(ball_count <= 0):
		print("All balls lost! resetting game!")
		Global.reset()
	else:
		print("balls left: " + str(ball_count))
		ball.respawn()
		launcher.reset_launcher()
