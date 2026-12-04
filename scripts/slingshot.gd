class_name Slingshot
extends Bumper

func _get_launch_direction() -> Vector2:
	return Vector2.from_angle(global_rotation - PI / 2)

func _on_hit_area_body_entered(body: Node2D) -> void:
		if body == ball:
			#gets launch direction and adds slight variation
			var direction := _get_launch_direction().rotated(
				randf_range(-max_rotational_random, max_rotational_random)
			)
			var scalar_random := randf_range(1 - max_scalar_random, 1 + max_scalar_random)

			#launches ball and increases score
			ball.apply_central_impulse(direction * launch_force * scalar_random)
			Global.score += score_amount
