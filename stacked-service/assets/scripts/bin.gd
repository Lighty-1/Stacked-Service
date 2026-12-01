extends StaticBody3D

func _on_area_3d_body_entered(body: Node3D) -> void:
		if body is Item:
			if not body.picked_up:
				body.queue_free()
