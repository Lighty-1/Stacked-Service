extends RayCast3D

@onready var prompt: Label = $Prompt
@onready var timer: Timer = $Timer
@onready var audio: AudioStreamPlayer = $"../../../../../../Audio"

var holding_item := false

@export var player : Player

func _physics_process(_delta: float) -> void:
	prompt.text = ""
	
	# Only displays prompt if ray belong to active player
	if player.get_player_state():
		# If the ray hits something
		if is_colliding():
			var collider = get_collider()
				
			# You can only interact with Interactables
			if collider is Interactable or collider is Item:
				if not holding_item:
					prompt.text = collider.get_prompt()
				else:
					prompt.text = "Drop " + collider.object_name + "\n[Q]"
				
				# Handles item interaction
				if collider is Item:
					if Input.is_action_just_pressed("Pause") and holding_item:
						holding_item = false
						collider.drop()
						owner.item_removed()
						owner.release_mouse()
					
					# If no item is held and the player interacts interaction happens
					if Input.is_action_just_pressed("interact") and not holding_item:
						collider.interact(owner)
						holding_item = true
						audio.play_sound("item")
					
					if Input.is_action_just_pressed("drop_item") and holding_item:
						collider.drop()
						holding_item = false
						audio.play_sound("item")

				# Handles interaction with other interactables
				else:
					if Input.is_action_pressed("interact"):
						collider.interact(owner)
