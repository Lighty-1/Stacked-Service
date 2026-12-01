extends AudioStreamPlayer

var item_sound = preload("res://assets/sound/ClickSound.wav")
var spawn_sound = preload("res://assets/sound/WaterBottle.wav")
var wrong_sound = preload("res://assets/sound/Explosion.wav")
var win_sound = preload("res://assets/sound/Win.wav")
var fail_sound = preload("res://assets/sound/Fail.wav")

func _ready():
	stop()

func play_sound(sound_name: String):
	match sound_name:
		"item":
			stream = item_sound
		"fail":
			stream = fail_sound
		"win":
			stream = win_sound
		"spawn":
			stream = spawn_sound
		"wrong":
			stream = wrong_sound
		_:
			return
		
	play()

func _on_finished() -> void:
	stop()
