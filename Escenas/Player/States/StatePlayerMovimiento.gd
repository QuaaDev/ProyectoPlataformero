class_name StatePlayerMovimiento extends StateBase
var gravedad = ProjectSettings.get_setting("physics/2d/default_gravity")
func aplicar_gravedad(delta : float) -> void:#Le aplica gravedad al player
	player.velocity.y += gravedad * delta
