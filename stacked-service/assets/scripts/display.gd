extends StaticBody3D

class_name Display

@onready var label: Label = $Screen/SubViewport/Control/Label
@onready var item_list: ItemList = $Screen/SubViewport/Control/ItemList
const ICON = preload("uid://cu602brorj4gf")

func _ready():
	label.text = ""

func display(recipe_name : String, recipe : Array):
	# Clears screen to prepare for next order
	item_list.clear()
	label.text = ""
	
	# Displays the name
	label.text = recipe_name
	
	# Displays all ingredients
	for ingredient in recipe:
		item_list.add_item(ingredient, ICON, false)
