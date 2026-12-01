extends CharacterBody3D

class_name Player

@onready var parent = get_parent() as PathFollow3D
@onready var SPEED = %"Game Manager".PLAYER_SPEED
@onready var SENSITIVITY = %"Game Manager".SENSITIVITY
@onready var head: Node3D = $Head
@onready var player_camera: Camera3D = $Head/PlayerCamera
@onready var carry_object_marker: Marker3D = $Head/CarryObjectMarker
@onready var interact_ray: RayCast3D = $Head/CarryObjectMarker/InteractRay

# Variables for camera movement
var look_rotation : Vector3
var mouse_captured : bool = false

# Assigns a value to the player
var is_active_player := false

# Adds a disable camera option 
var sec_cam_on := false

func _physics_process(delta: float) -> void:
	
	# Moves the PathFollow along the path with left and right inputs
	if is_active_player:
		if Input.is_action_pressed("move_left"):
			parent.set_progress(parent.get_progress() + SPEED * delta)
		if Input.is_action_pressed("move_right"):
			parent.set_progress(parent.get_progress() - SPEED * delta)
		
		# Sets the right camera
		player_camera.current = true
	
	else:
		player_camera.current = false
		
	# Interpolates head position
		
# Sets mouse mode
func _ready() -> void:
	look_rotation.y = rotation.y
	look_rotation.z = head.rotation.z

# Checks mouse movement to update where the camera and head should look
func _unhandled_input(event: InputEvent) -> void:
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		capture_mouse()
	if Input.is_key_pressed(KEY_ESCAPE):
		release_mouse()
		
	# Look around
	if is_active_player:
		if mouse_captured and event is InputEventMouseMotion:
			look_rotation.z -= event.relative.y * SENSITIVITY
			look_rotation.z = clamp(look_rotation.z, deg_to_rad(-60), deg_to_rad(20))
			look_rotation.y -= event.relative.x * SENSITIVITY
			transform.basis = Basis()
			rotate_y(look_rotation.y)
			head.transform.basis = Basis()
			head.rotate_z(look_rotation.z)

		
func capture_mouse():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	mouse_captured = true

func release_mouse():
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	mouse_captured = false
	
func get_player_state() -> bool:
	return is_active_player
	
func item_removed():
	interact_ray.holding_item = false
	print("Removed item")
