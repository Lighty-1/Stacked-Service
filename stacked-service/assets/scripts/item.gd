extends Interactable

class_name Item

# Item size determines when it will stop falling to the floor if is_on_floor stops working
@export var item_size := 0

@onready var item_body: CharacterBody3D = $"."

var picked_up := false
var holder : Player
var old_holder : Player
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

func _on_interacted(player: Variant) -> void:
	# Sets the player as the current holder and the previous holder to the player if there is no previous holder
	holder = player
	if old_holder == null:
		old_holder = holder
	
	# If the item gets taken from the other player it needs to know this happened
	if picked_up and old_holder != holder:
		old_holder.item_removed()
		print("Told previous holder to remove item")
		old_holder = holder
	
	picked_up = true
	
func drop():
	picked_up = false
	holder = null

func _physics_process(delta: float) -> void:
	var marker_position : Vector3
	if picked_up:
		
		if Input.is_action_just_pressed("Pause"):
			drop()
			holder.item_removed()
		
		if not item_body.is_on_wall() and not item_body.is_on_ceiling():
			marker_position = holder.carry_object_marker.global_position
			
			if marker_position.y > 0:
				global_position = marker_position
				
		else:
			if marker_position != null and global_position != marker_position:
				global_position = marker_position
	
	else:
		if not item_body.is_on_floor() and global_position.y > item_size:
			item_body.global_position.y -= gravity * delta * 0.35
	
	item_body.move_and_slide()
