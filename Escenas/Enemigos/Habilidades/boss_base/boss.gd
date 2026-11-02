extends CharacterBody2D
class_name base_enemy

signal aplicar_daño(cantidad : int)##Envia informacion a eventos relacionados al daño recibido
signal llego_al_suelo##Envia informacion a eventos que dependen de tocar el suelo
@export var SPEED : float =  200.0##Velocidad
#----------Movimiento-------------
@export var script_movimiento : String##Almacena el UID del script que se encarga del movimiento
var nodo_movimiento : Node ##Almacena el nodo del movimiento
var player_objetivo : Player##Objetivo player
var dir : Vector2 ##Direccion a la que se encuentra el player
@onready var agent: NavigationAgent2D = $NavigationAgent2D##Agente de navegacion
@onready var timer: Timer = $Timer##Timer de navegacion
var label_state : Label
var se_puede_mover := true##Controla cuando se puede mover el boneco
#----------Movimiento-------------
@export var vida_maxima : int##Vida maxima del boss
var vida_actual : int##Vida actual del boss
var vida_boss_hud : ProgressBar##Referencia al progress bar
func _ready() -> void:
	self.process_mode = Node.PROCESS_MODE_DISABLED#Espera a la señal para activar al boss
	vida_actual = vida_maxima#Define su vida actual
	var administrador_mundo_node = search_world_administrator()#Obtiene a administrador
	if !administrador_mundo_node.is_node_ready():
		await administrador_mundo_node.ready#Espera su ready
	if self.has_node("LabelState"):
		label_state = get_node("LabelState")
	else:
		push_error("No hay ningun LabelState hijo de esta entidad")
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

func cambiar_label_state(text : String) -> void:##Cambia el label del state
	label_state.text = text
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
