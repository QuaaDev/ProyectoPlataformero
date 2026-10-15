class_name StatePlayerMovimiento extends StateBase
var gravedad = ProjectSettings.get_setting("physics/2d/default_gravity")
var direction : float##Controla a que direccion esta mirando/caminando el player
func aplicar_gravedad(delta : float) -> void:#Le aplica gravedad al player
	player.velocity.y += gravedad * delta
