extends Node

class_name Menu

@export var machine : Machine

# A manually curated dictionary of recipes. Order elements alphabetically
var recipes = {
	"Chocolate Ice Cream": ["Chocolate", "Ice", "Sugar"],
	"Vanilla Ice Cream": ["Ice", "Sugar", "Vanilla"],
	"Strawberry Ice Cream": ["Ice", "Strawberry", "Sugar"],
	"Tiger Treat": ["Chocolate", "Ice", "Sugar", "Vanilla"],
	"Candy Cane": ["Ice", "Peppermint", "Sugar"],
	"Lemon Ice Cream": ["Ice", "Lemon", "Sugar"],
	"Pear Ice Cream": ["Ice", "Pear", "Sugar"],
	"Liquorice Ice Cream": ["Ice", "Liquorice", "Salt", "Sugar"],
	"Raspberry Ice Cream": ["Ice", "Raspberry", "Sugar"],
	"Raspberry Liquorice": ["Ice", "Liquorice", "Raspberry", "Sugar"],
	"Blueberry Ice Cream": ["Blueberry", "Ice", "Sugar"],
	"Sockerdricka": ["Ice", "Sugar"],
	"Drottningsylt": ["Blueberry", "Ice", "Raspberry", "Sugar"],
	"Salted Caramel": ["Syrup", "Ice", "Sugar", "Salt"],
	"Mint Ice Cream": ["Ice", "Mint", "Sugar"],
	"After Nine": ["Chocolate", "Ice", "Mint", "Sugar"],
	"Mango Ice Cream": ["Ice", "Mango", "Sugar"],
	"Black Currant Ice Cream": ["Black Currant", "Ice", "Sugar"],
	}
	
# References to all items for ice cream making
@export var chocolate_object : PackedScene
@export var vanilla_object : PackedScene
@export var strawberry_object : PackedScene
@export var tiger_treat_object : PackedScene
@export var candy_cane_object : PackedScene
@export var lemon_object : PackedScene
@export var pear_object : PackedScene
@export var liquorice_object : PackedScene
@export var raspberry_object : PackedScene
@export var raspberry_liquorice_object : PackedScene
@export var blueberry_object : PackedScene
@export var sockerdricka_object : PackedScene
@export var drottningsylt_object : PackedScene
@export var salted_caramel_object : PackedScene
@export var mint_object : PackedScene
@export var after_nine_object : PackedScene
@export var mango_object : PackedScene
@export var black_currant_object : PackedScene

@onready var ice_cream_objects = {
	"Chocolate Ice Cream": chocolate_object,
	"Vanilla Ice Cream": vanilla_object,
	"Strawberry Ice Cream": strawberry_object,
	"Tiger Treat": tiger_treat_object,
	"Candy Cane": candy_cane_object,
	"Lemon Ice Cream": lemon_object,
	"Pear Ice Cream": pear_object,
	"Liquorice Ice Cream": liquorice_object,
	"Raspberry Ice Cream": raspberry_object,
	"Raspberry Liquorice": raspberry_liquorice_object,
	"Blueberry Ice Cream": blueberry_object,
	"Sockerdricka": sockerdricka_object,
	"Drottningsylt": drottningsylt_object,
	"Salted Caramel": salted_caramel_object,
	"Mint Ice Cream": mint_object,
	"After Nine": after_nine_object,
	"Mango Ice Cream": mango_object,
	"Black Currant Ice Cream": black_currant_object,
}

var recipe_list = []

func _ready():
	# Creates a list of all names
	for recipe in recipes:
		recipe_list.append(recipe)

func new_order() -> String:
	# Selects a random name
	var selected_recipe = recipe_list.pick_random()
	return selected_recipe
		
func get_recipe(order) -> Array:
	# Gives the Game Manager an ingredient list
	return recipes[order]
	
func recipe_match(contents : Array) -> String:
	# Checks whether the Ice Cream Machine can make something
	for recipe in recipe_list:
		if contents == recipes[recipe]:
			print(recipe)
			return recipe
	
	return ""

func spawn_ice_cream(recipe):
	# Creates ice cream object
	print("Found object: " + str(ice_cream_objects[recipe]))
	if ice_cream_objects[recipe] != null:
		var instance = ice_cream_objects[recipe].instantiate()
		instance.global_position = machine.marker_3d.global_position
		add_child(instance)
	else:
		print("No ice cream object")
