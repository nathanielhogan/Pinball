extends Area2D

@onready var timer: Timer = $Timer
@export var manager: gamemanager


func _on_body_entered(_body: Node2D) -> void:
	print("You Lose!")
	timer.start()


func _on_timer_timeout() -> void:
	manager.lose_ball()
