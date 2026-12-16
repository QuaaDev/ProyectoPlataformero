extends Node
var gravedad = ProjectSettings.get_setting("physics/2d/default_gravity")##Gravedad
var timer_movimiento : Timer
var nodo_boss : base_enemy
func _ready() -> void:
	nodo_boss = get_parent()#Referencia al jefazo
	instanciar_timer_movimiento()#Instancia el timer
	
func instanciar_timer_movimiento():
	timer_movimiento = Timer.new()
	timer_movimiento.wait_time = 1.0
	timer_movimiento.one_shot = false
	timer_movimiento.autostart = false
	timer_movimiento.ignore_time_scale = false
	timer_movimiento.timeout.connect(mov_timeout)
	self.add_child(timer_movimiento)

func mov_timeout():
	if !nodo_boss.procesar_habilidades.casteando_habilidad:#Si hay una habilidad casteandose no resetea el movimiento,
		#Le delega el trabajo al cast de la habilidad
		nodo_boss.se_puede_mover = true

func aplicar_fuerzas_movimiento(dir : Vector2, SPEED : float, delta : float, velocity : Vector2) -> Vector2:
	if nodo_boss.se_puede_mover:
		print("Memuevo")
		velocity.x = dir.x*SPEED#Aplica velocidad horizontal hacia el objetivo
		velocity.y = -500#Da un micro salto
		nodo_boss.se_puede_mover = false#Resetea el booleano
		timer_movimiento.start()#Empieza el contador
	if not nodo_boss.is_on_floor():#Si no esta en el piso aplica gravedad
		velocity.y += gravedad * delta
	else:#Si esta en el piso friccion
		velocity.x = velocity.x/1.2
	return velocity
