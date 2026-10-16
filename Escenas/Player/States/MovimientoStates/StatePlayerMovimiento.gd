class_name StatePlayerMovimiento extends StateBase
var gravedad = ProjectSettings.get_setting("physics/2d/default_gravity")
var direction : float##Controla a que direccion esta mirando/caminando el player
@export var multiplicador_fuerza_horizontal : float = 1.0
func aplicar_gravedad(delta : float) -> void:#Le aplica gravedad al player
	player.velocity.y += gravedad * delta

func aplicar_fuerza_horizontal(dir : float, fuerza : float, multiplicador : float) -> void:
	player.velocity.x = dir * (fuerza * multiplicador)
