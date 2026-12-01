extends Marker3D

var default_position = Vector3(0.57, 0.25, 0.0)
var extended_position = Vector3(1, 0.25, 0.0)

@onready var player: Player = $"../.."

func _ready():
	position = default_position

func _physics_process(delta: float) -> void:
	if player.get_player_state():
		if Input.is_action_pressed("extend_arm"):
			position = extended_position

		else:
			position = default_position
