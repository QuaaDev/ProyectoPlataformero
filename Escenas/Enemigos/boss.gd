extends CharacterBody2D
class_name base_enemy
var gravedad = ProjectSettings.get_setting("physics/2d/default_gravity")##Gravedad
const SPEED := 200##Velocidad
#----------Movimiento-------------
var goal_destination : Player##Objetivo player
@onready var agent: NavigationAgent2D = $NavigationAgent2D##Agente de navegacion
@onready var timer: Timer = $Timer##Timer de navegacion
@onready var timer_movimiento: Timer = $timer_movimiento##Timer que controla el movimiento del bicho
var se_puede_mover := true##Controla cuando se puede mover el boneco
#----------Movimiento-------------
@export var vida : int
func _ready() -> void:
	var administrador_mundo_node = search_world_administrator()#Obtiene a administrador
	if !administrador_mundo_node.is_node_ready():
		await administrador_mundo_node.ready#Espera su ready
	goal_destination = administrador_mundo_node.player#Obtiene referencia de player
	agent.target_position = goal_destination.global_position#Establece el objetivo del nav
	timer.timeout.connect(timeout)#Conecta el timer
	timer.start()#Lo empieza
	timer_movimiento.timeout.connect(mov_timeout)

func _physics_process(delta):
	# Gravedad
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

func timeout():
	agent.target_position = goal_destination.global_position
	timer.start()
func mov_timeout():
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
