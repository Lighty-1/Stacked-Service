extends Interactable

# Variables for nodes needed
@export var item : PackedScene
@export var image : CompressedTexture2D
@onready var cooldown_timer: Timer = $CooldownTimer
@onready var spawn_point: Marker3D = $SpawnPoint
@onready var name_label: Label = $Screen/SubViewport/NameLabel
@onready var texture_rect: TextureRect = $Screen/SubViewport/TextureRect
@onready var screen: MeshInstance3D = $Screen
@onready var sub_viewport: SubViewport = $Screen/SubViewport
@onready var audio: AudioStreamPlayer = %Audio

# Sets a limit to many items from the dispenser that can exist in the scene at a time
@export var item_limit = 10

var cooldown_over = true

func _ready() -> void:
	if item != null:
		name_label.text = object_name
	if image != null:
		texture_rect.texture = load(image.load_path)
	
	# A failsafe in case the subviewport texture doesn't load properly


func _on_interacted(_body: Variant) -> void:
	var dispensed_items = dispensed_count()
	
	# Creates an item unless there are too many in the scene at one time
	if dispensed_items < item_limit:
		if item != null and cooldown_over:
			var instance = item.instantiate()
			add_child(instance)
			instance.position = spawn_point.position
			audio.play_sound("spawn")
			cooldown_over = false
			cooldown_timer.start()

func _on_timer_timeout() -> void:
	cooldown_over = true

func dispensed_count():
	# Counts how many items are currently loaded in the scene by counting children
	var dispensed_items := 0
	
	for child in self.get_children():
		if child is Item:
			dispensed_items += 1
	
	return dispensed_items
