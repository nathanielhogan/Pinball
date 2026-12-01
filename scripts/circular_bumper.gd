extends RigidBody2D

@onready var animation: AnimatedSprite2D = $AnimatedSprite2D
@onready var baller: RigidBody2D = $"../Baller"
@export var launch_force: float = 1000


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



var angle_vector = Vector2.ZERO
func _on_area_2d_body_entered(body: Node2D) -> void:
	
	if body.name == "Baller":
		angle_vector = (baller.global_position - global_position).normalized()
		#print(baller.global_position.x - global_position.x)
		#print(baller.global_position.y - global_position.y)
		baller.linear_velocity = baller.linear_velocity + launch_force * angle_vector
		animation.play("on_hit")
		
	pass # Replace with function body.
