extends Interactable

@onready var item : Item

func _on_area_3d_body_entered(body: Node3D) -> void:
	# Checks whether any items have been placed on it
	if body is Item:
		item = body

func serve_item():
	# Removes the item if it is being served
	if item != null:
		item.queue_free()

func get_item() -> Item:
	return item
