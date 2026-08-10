extends CharacterBody2D
class_name base_enemy
var gravedad = ProjectSettings.get_setting("physics/2d/default_gravity")


func _physics_process(delta):
	# Gravedad
	if not is_on_floor():
		velocity.y += gravedad * delta
	# Aplicar movimiento
	move_and_slide()
