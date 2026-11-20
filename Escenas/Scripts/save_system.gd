extends Node
class_name save_system
#----
@onready var administrador_mundo_node: administrador_mundo = $"../Administrador_Mundo"
var last_level_uid : String
var last_spawn_point : int


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.is_pressed():
		if event.keycode == KEY_F5:
			load_save()
			pass

func create_save(new_level : String, var_spawn_point : int) -> void:
	print("Creo un save")
	if !(last_level_uid == null):
		var data = {
			"level_UID" : new_level,
			"spawn_point" : var_spawn_point
		}
		var save_file = FileAccess.open("user://save.sav",FileAccess.WRITE)
		#Abri el archivo en modo escritura
		save_file.store_line(JSON.stringify(data))#Escribe en el archivo
	last_level_uid = new_level
	last_spawn_point = var_spawn_point

func load_save() -> void:
	if not FileAccess.file_exists("user://save.sav"):#Verifica si existe
		push_error("No existe el archivo user://save.sav")
		return
	var save_file = FileAccess.open("user://save.sav", FileAccess.READ)
	#Abre el archivo en modo lectura
	var save_data = JSON.parse_string(save_file.get_line())#Carga el diccionario
	var nivel_uid : String = save_data.get("level_UID")#Saca la informacion de cada clave
	var var_spawn_objetivo : int = save_data.get("spawn_point")
	administrador_mundo_node.load_new_level(var_spawn_objetivo, nivel_uid)#Carga el siguiente nivel
	
