class_name StatePlayerMovimiento extends StateBase
var gravedad = ProjectSettings.get_setting("physics/2d/default_gravity")
var direction : float##Controla a que direccion esta mirando/caminando el player
@export var multiplicador_fuerza_horizontal : float = 1.0
@export var verificar_corniza : RayCast2D
@export var verificar_muro : RayCast2D

func aplicar_gravedad(delta : float) -> void:#Le aplica gravedad al player
	player.velocity.y += gravedad * delta

func aplicar_fuerza_horizontal(dir : float, fuerza : float, multiplicador : float) -> void:
	player.velocity.x = dir * (fuerza * multiplicador)

func aplicar_fuerza_direccional(dir : Vector2, fuerza : float) -> void:##Aplica fuerza en el eje X e Y
	player.velocity += Vector2((fuerza * dir.x),(fuerza*dir.y))

func verificar_si_existe_corniza(subir_corniza : bool) -> bool:##Verifica si existe una corniza, luego segun el bool la sube o no
	if player.velocity.y > 0:#Si esta cayendo
		if not verificar_corniza.is_colliding() and verificar_muro.is_colliding():
		#Si arriba de su cabeza no hay muro y adelante de su pecho hay muro
			if subir_corniza:
				var eje_x : float = player.global_position.x + (70 * verificar_corniza.scale.x)
				var eje_y = player.global_position.y - 130
				player.global_position = Vector2(eje_x, eje_y)
				player.velocity.x = 0
			return true
	return false

func mouse_interactuo_impulso(_origen : impulso_node) -> bool:##No hace nada, se remplaza en el estado cuando a de ser utilizado
	print("Informacion llega al state, devuelve false")
	return false##Informa que no debe de actuar al ser la funcion default
