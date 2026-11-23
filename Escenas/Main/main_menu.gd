extends CanvasLayer
class_name main_menu
@export var new_game : Button
@export var load_game : Button
@export var load_custom_game : Button
@export var administrador_mundo_node : administrador_mundo
@export var save_system_node : save_system
func _ready() -> void:
	new_game.pressed.connect(new_game_pressed)
	load_game.pressed.connect(load_game_pressed)
	load_custom_game.pressed.connect(load_custom_game_pressed)

func new_game_pressed() -> void:
	print("new game pressed")
	save_system_node.create_save("uid://b21gm45fptl44",1)
	save_system_node.load_save(true)

func load_game_pressed() -> void:
	print("loading game")
	save_system_node.load_save(true)

func load_custom_game_pressed() -> void:
	save_system_node.load_save(true,true)
	print("loading custom game")
