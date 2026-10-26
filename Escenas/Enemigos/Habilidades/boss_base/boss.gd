extends CharacterBody2D
class_name base_enemy

signal aplicar_daño(cantidad : int)##Envia informacion a eventos relacionados al daño recibido
signal llego_al_suelo##Envia informacion a eventos que dependen de tocar el suelo
@export var SPEED : float =  200.0##Velocidad
@onready var procesar_habilidades: procesador_habilidades = $procesar_habilidades
#----------Movimiento-------------
@export var script_movimiento : String##Almacena el UID del script que se encarga del movimiento
var nodo_movimiento : Node ##Almacena el nodo del movimiento
var player_objetivo : Player##Objetivo player
var dir : Vector2 ##Direccion a la que se encuentra el player
@onready var agent: NavigationAgent2D = $NavigationAgent2D##Agente de navegacion
@onready var timer: Timer = $Timer##Timer de navegacion
var se_puede_mover := true##Controla cuando se puede mover el boneco
#----------Movimiento-------------
@export var vida_maxima : int##Vida maxima del boss
var vida_actual : int##Vida actual del boss
var vida_boss_hud : ProgressBar##Referencia al progress bar
func _ready() -> void:
	#nodo_movimiento = Node.new()#Crea el nuevo nodo
	#nodo_movimiento.set_script(load(script_movimiento))#Le agrega el script
	#nodo_movimiento.name = "nodo_movimiento"
	#self.add_child(nodo_movimiento)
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
	self.aplicar_daño.connect(_recibir_daño)
func _physics_process(_delta):
	#------Se encarga de actualizar el navigation y el dir--------
	#if se_puede_mover:#Si se puede mover
		#if agent.is_target_reached():#Si se alcanzo el objetivo
			#pass
		#else:#Si no
			#dir = to_local(agent.get_next_path_position()).normalized()#Obtiene la direccion al proximo nodo
	##------Se encarga de actualizar el navigation y el dir--------
	#Obtiene la fuerza final de movimiento
	#self.velocity = nodo_movimiento.aplicar_fuerzas_movimiento(dir, SPEED,delta,velocity)
	# Aplicar movimiento
	move_and_slide()

func obtener_dir() -> Vector2:##Da la direccion a la que esta player
	return to_local(agent.get_next_path_position()).normalized()

func _recibir_daño(cantidad : int):
	vida_actual -= cantidad#Pierde vida
	vida_boss_hud.value = vida_actual#Actualiza el hud de su vida
	if vida_actual <= 0:
		morir()

func timeout():
	agent.target_position = player_objetivo.global_position
	timer.start()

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
