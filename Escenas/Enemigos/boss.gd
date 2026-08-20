extends CharacterBody2D
class_name base_enemy
var gravedad = ProjectSettings.get_setting("physics/2d/default_gravity")##Gravedad
const SPEED := 200##Velocidad
#----------Movimiento-------------
var player_objetivo : Player##Objetivo player
@onready var agent: NavigationAgent2D = $NavigationAgent2D##Agente de navegacion
@onready var timer: Timer = $Timer##Timer de navegacion
@onready var timer_movimiento: Timer = $timer_movimiento##Timer que controla el movimiento del bicho
var se_puede_mover := true##Controla cuando se puede mover el boneco
#----------Movimiento-------------
#-----------Habilidades-------------------
var casteando_habilidad := false
var cd_casteo_habilidad_maximo : float##El tiempo que le toma al personaje canalizar algo
var cd_casteo_habilidad_actual : float ##Actua como un contador
#-------proj pegajoso----------
@onready var proyectil_pegajoso: habilidad_base = $HabilidadesCarpet/proyectil_pegajoso
#var cd_habilidad_proj_pegajosos : float = 10.0##Cd de la habilidad
#var cd_habilidad_actual_proj_pegajosos : float = 10##Actua como un contador
#var habilidad_proyectil_pegajoso = preload("uid://hjw3u5ty15qt")##Referencia a la escena
var hab_pegajoza_lanzada : bool = false
var temporizador_maximo_hab_peg_lanzada := 1.0
var contador_temporizador_maximo_hab_peg_lanzada := 0.0
#-------proj pegajoso----------
#-------explosion--------------
@onready var habilidad_explosion: habilidad_base = $HabilidadesCarpet/habilidad_explosion
#var cd_habilidad_explosion : float = 15.0
#var cd_habilidad_actual_explosion : float = 10
#var habilidad_explosion = preload("uid://bjh5eqdbf0th8")
var animacion_explosion : float = 0
var correr_animacion_explosion := false
var parpadeo_blanco := true
var color_original := Color(0.0, 1.0, 0.0)
#-------explosion--------------
 
#-----------------Habilidades------------------------
@export var vida_maxima : int##Vida maxima del boss
var vida_actual : int##Vida actual del boss
var vida_boss_hud : ProgressBar##Referencia al progress bar
func _ready() -> void:
	self.process_mode = Node.PROCESS_MODE_DISABLED#Espera a la señal para activar al boss
	vida_actual = vida_maxima#Define su vida actual
	var administrador_mundo_node = search_world_administrator()#Obtiene a administrador
	if !administrador_mundo_node.is_node_ready():
		await administrador_mundo_node.ready#Espera su ready
	administrador_mundo_node.player_entro_zona_boss.connect(player_entro_zona_boss)
	vida_boss_hud = administrador_mundo_node.vida_boss_hud#Obtiene referencia al progress bar
	vida_boss_hud.max_value = vida_maxima#Define su max value
	vida_boss_hud.value = vida_maxima#Define su value
	vida_boss_hud.visible = true
	player_objetivo = administrador_mundo_node.player#Obtiene referencia de player
	agent.target_position = player_objetivo.global_position#Establece el objetivo del nav
	timer.timeout.connect(timeout)#Conecta el timer
	timer.start()#Lo empieza
	timer_movimiento.timeout.connect(mov_timeout)
func _process(delta: float) -> void:
	if correr_animacion_explosion:
		animacion_explosion += delta
		if animacion_explosion < 3.0:
			if parpadeo_blanco:#Si hay que aumentar alfa
				self.modulate += Color(0.0, 0.05, 0.0, 0.0)#Aumenta alfa
				if self.modulate.g >= 1.0:#Si llega el limite, deja de aumentarlo
					parpadeo_blanco = false
			else:
				self.modulate -= Color(0.0, 0.05, 0.0, 0.0)#Disminuye alfa
				if self.modulate.g <= 0:#Si llega al limite, deja de disminuirlo
					parpadeo_blanco = true
		else:
			correr_animacion_explosion = false
			animacion_explosion = 0
			self.modulate = color_original
func _physics_process(delta):
	procesar_habilidades(delta)
	if se_puede_mover:#Si se puede mover
		#print("Memuevo")
		if agent.is_target_reached():#Si se alcanzo el objetivo
			pass
		else:#Si no
			var dir := to_local(agent.get_next_path_position()).normalized()#Obtiene la direccion al proximo nodo
			#print(dir)
			velocity.x = dir.x*SPEED#Aplica velocidad horizontal hacia el objetivo
			velocity.y = -500#Da un micro salto
			se_puede_mover = false#Resetea el booleano
			timer_movimiento.start()#Empieza el contador
	if not is_on_floor():#Si no esta en el piso aplica gravedad
		velocity.y += gravedad * delta
	else:#Si esta en el piso friccion
		velocity.x = velocity.x/1.2
	# Aplicar movimiento
	move_and_slide()

func procesar_habilidades(delta : float) -> void: ##Procesa todas las tareas relacionadas a habilidades
	if hab_pegajoza_lanzada:
		contador_temporizador_maximo_hab_peg_lanzada += delta
		if contador_temporizador_maximo_hab_peg_lanzada >= temporizador_maximo_hab_peg_lanzada:
			hab_pegajoza_lanzada = false
			contador_temporizador_maximo_hab_peg_lanzada = 0.0
	if casteando_habilidad:#Avanza el contador
		cd_casteo_habilidad_actual += delta
	if cd_casteo_habilidad_actual > cd_casteo_habilidad_maximo:
	#Si el contador llego al maximo, termina de castear y libera al personaje
		casteando_habilidad = false
		se_puede_mover = true
		print("Termino casteo de habilidad, tiempo pasado: ",cd_casteo_habilidad_actual)
		cd_casteo_habilidad_maximo = 0
		cd_casteo_habilidad_actual = 0
	if !casteando_habilidad:#Si no esta casteando ninguna habilidad
		if !(proyectil_pegajoso.get_habilidad_en_enfriamiento()):
			#Verifica si paso el tiempo necesario para volver a usar la habilidad
			var player_position_x = player_objetivo.global_position.x
			if abs(self.global_position.x - player_position_x)<200:#Mide la distancia entre self y player
				print("Casteo habilidad!!")
				spawnear_proyectil_pegajoso(Vector2(400,-750))
				spawnear_proyectil_pegajoso(Vector2(150,-750))
				spawnear_proyectil_pegajoso(Vector2(-150,-750))
				spawnear_proyectil_pegajoso(Vector2(-400,-750))
				proyectil_pegajoso.lanzar_habilidad()
				castear_habilidad(proyectil_pegajoso)
				hab_pegajoza_lanzada = true
		if !(habilidad_explosion.get_habilidad_en_enfriamiento()) and hab_pegajoza_lanzada:
			print("Casteo explosion!!!")
			var cargar_escena = load(habilidad_explosion.escena_a_invocar)
			var nueva_explosion = cargar_escena.instantiate()
			nueva_explosion.global_position = self.global_position
			get_parent().add_child(nueva_explosion)
			habilidad_explosion.lanzar_habilidad()
			castear_habilidad(habilidad_explosion)
			correr_animacion_explosion = true
			hab_pegajoza_lanzada = false
			self.modulate = Color(1.0, 1.0, 0.678, 1.0)

func castear_habilidad(habilidad : habilidad_base) -> void:##Actualiza los parametros relacionados a castear una habilidad
	se_puede_mover = false#No permite que se mueva
	casteando_habilidad = true#Activa el casteo de habilidad
	cd_casteo_habilidad_maximo = habilidad.enfriamiento_casteo_habilidad#Obtiene el cd de casteo de la habilidad
	cd_casteo_habilidad_actual = 0.0#Reinicia el contador

func spawnear_proyectil_pegajoso(impulso : Vector2) -> void:
	var cargar_escena = load(proyectil_pegajoso.escena_a_invocar)
	var nuevo_proyectil : proyectil_pegajoso_class = cargar_escena.instantiate()#instancia la hab
	nuevo_proyectil.global_position = self.global_position#Lo coloca en la posicion
	get_parent().add_child(nuevo_proyectil)#Lo agrega al scene tree
	nuevo_proyectil.apply_impulse(impulso)#Le aplica impulso
	
func recibir_daño(cantidad : int):
	vida_actual -= cantidad#Pierde vida
	vida_boss_hud.value = vida_actual#Actualiza el hud de su vida
	if vida_actual <= 0:
		morir()

func timeout():
	agent.target_position = player_objetivo.global_position
	timer.start()
func mov_timeout():
	if !casteando_habilidad:#Si hay una habilidad casteandose no resetea el movimiento,
		#Le delega el trabajo al cast de la habilidad
		se_puede_mover = true
func search_world_administrator() -> administrador_mundo:
	#Busca al nodo administrador mundo
	var current_parent = self.get_parent()
	while true:
		if current_parent is Window:
			push_error("Se llego a root sin resultado, devolviendo error")
			break
		if current_parent is administrador_mundo:
			return current_parent
		current_parent = current_parent.get_parent()
	return null
func player_entro_zona_boss() -> void:
	self.process_mode = Node.PROCESS_MODE_INHERIT
func morir() -> void:
	vida_boss_hud.visible = false
	self.visible = false
	self.process_mode = Node.PROCESS_MODE_DISABLED
