extends Node
class_name save_system
#----
var last_level_uid : String
var last_spawn_point : int

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.is_pressed():
		if event.keycode == KEY_F5:
			#create_save()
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
