extends Interactable

class_name Machine

@onready var menu: Menu = %Menu
@onready var marker_3d: Marker3D = $Marker3D
@onready var audio: AudioStreamPlayer = %Audio

var ingredient_list = []

# Signal starts a function and ice_cream_object stores a reference to which item to make
signal make_ice_cream
var ice_cream_object : PackedScene

var recipe_in_machine : String

# Variables for managing cooldown
@onready var cooldown_timer: Timer = $CooldownTimer
var cooldown_over := true

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body is Item:
		if not body.picked_up:
			# Adds the item to the ingredients list and then removes it
			ingredient_list.append(body.object_name)
			print("Added " + body.object_name)
			body.queue_free()

func _on_interacted(_body: Variant) -> void:
	# Makes ice cream
	if cooldown_over:
		# Sorts the list so it's in the same format as the recipe and then asks the menu if the ingredients can make a recipe
		ingredient_list.sort()
		recipe_in_machine = menu.recipe_match(ingredient_list)
		print("Ice Cream Machine has " + recipe_in_machine)
		
		if recipe_in_machine != "":
			menu.spawn_ice_cream(recipe_in_machine)
			ingredient_list.clear()
		else:
			print("RUh ROh...")
			audio.play_sound("wrong")
		
		cooldown_over = false
		cooldown_timer.start()
	
func get_ingredients_in_machine():
	return ingredient_list

func _on_cooldown_timer_timeout() -> void:
	cooldown_over = true
