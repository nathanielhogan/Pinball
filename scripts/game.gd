extends Node2D


func _ready() -> void:
	pass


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
