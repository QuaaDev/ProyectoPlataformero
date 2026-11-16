extends Node
class_name save_system

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventKey and event.is_pressed():
		if event.keycode == KEY_F5:
			create_save()


func create_save() -> void:
	print("Ola")
	var example = {
		"Campo5" : 5,
		"Campo6" : 6,
		"Campo3" : "Tres"
	}
	var save_file = FileAccess.open("user://save.sav",FileAccess.WRITE)
	save_file.store_line(JSON.stringify(example))
