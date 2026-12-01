extends Node

# How fast the player moves
@export var PLAYER_SPEED = 1
@export var SENSITIVITY := 0.002

# Gets all players
@export var player1 : CharacterBody3D
@export var player2 : CharacterBody3D
var current_player := 1

# Gets components
@export var display : Display
@export var server : Interactable

# Pausing stuff
@export var ui : Control
var is_paused := true

# Finds audio player
@onready var audio: AudioStreamPlayer = %Audio

# Variables to keep track of current order
@onready var menu: Menu = %Menu
var current_order : Array
var current_order_name : String

signal new_order

func _ready():
	player1.is_active_player = true
	new_order.emit()
	_pause()
	

func _input(event: InputEvent) -> void:
	
	# Gives the player scripts information on whether they're the active player or not
	if event.is_action_pressed("set_player_1") and not is_paused:
		print("Activate Player 1")
		player1.is_active_player = true
		player2.is_active_player = false
		current_player = 1
	
	if event.is_action_pressed("set_player_2") and not is_paused:
		print("Activate Player 2")
		player1.is_active_player = false
		player2.is_active_player = true
		current_player = 2
		
	# Pauses the game
	if event.is_action_pressed("Pause"):
		_pause()

func _on_new_order() -> void:
	# Creates a new order and displays it on the display
	current_order_name = menu.new_order()
	current_order = menu.get_recipe(current_order_name)
	display.display(current_order_name, current_order)
	print("New order: " + current_order_name + " | " + str(current_order))

func _on_server_interacted(body: Variant) -> void:
	# Gets item from server Area3D and checks whether it matches the ordered item
	var item = server.get_item()
	if item != null:
		if item.object_name == current_order_name:
			print("YIPPIE!")
			audio.play_sound("win")
			server.serve_item()
			new_order.emit()
		else:
			print("Wrong order buddy")
			audio.play_sound("fail")

func _pause():
	if is_paused:
		ui.hide()
		Engine.time_scale = 1
		is_paused = false
		if current_player != null:
			if current_player == 1:
				player1.is_active_player = true
			elif current_player == 2:
				player2.is_active_player = true
		
	else:
		ui.show()
		Engine.time_scale = 0
		is_paused = true
		player1.is_active_player = false
		player2.is_active_player = false

func _on_quit_button_pressed() -> void:
	get_tree().quit()

func _on_resume_button_pressed() -> void:
	_pause()
