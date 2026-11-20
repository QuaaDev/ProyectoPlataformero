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

func load_game_pressed() -> void:
	print("new load game")
	save_system_node.load_save(true)

func load_custom_game_pressed() -> void:
	print("new load custom game")
