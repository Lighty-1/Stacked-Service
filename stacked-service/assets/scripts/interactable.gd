extends CollisionObject3D
class_name Interactable

signal interacted(body)

var interactable := true

@export var prompt_message = "Interact"
@export var object_name := ""

func interact(body):
	if interactable:
		interacted.emit(body)

func get_prompt():
	if interactable:
		return prompt_message + " " + object_name + "\n[E]"
	else:
		return ""
