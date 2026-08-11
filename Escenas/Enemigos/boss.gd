extends CharacterBody2D
class_name base_enemy
var gravedad = ProjectSettings.get_setting("physics/2d/default_gravity")##Gravedad
const SPEED := 100##Velocidad
var goal_destination : Player##Objetivo player
@onready var agent: NavigationAgent2D = $NavigationAgent2D##Agente de navegacion
@onready var timer: Timer = $Timer##Timer de navegacion

func _ready() -> void:
	var administrador_mundo_node = search_world_administrator()#Obtiene a administrador
	await administrador_mundo_node.ready#Espera su ready
	goal_destination = administrador_mundo_node.player#Obtiene referencia de player
	agent.target_position = goal_destination.global_position#Establece el objetivo del nav
	timer.timeout.connect(timeout)#Conecta el timer
	timer.start()#Lo empieza

func _physics_process(delta):
	# Gravedad
	if agent.is_target_reached():#Si se alcanzo el objetivo
		velocity = Vector2.ZERO#No se mueve
	else:#Si no
		var dir := to_local(agent.get_next_path_position()).normalized()#Obtiene la direccion al proximo nodo
		#print(dir)
		velocity.x = dir.x*SPEED#Aplica velocidad horizontal hacia el objetivo
	if not is_on_floor():
		velocity.y += gravedad * delta
	# Aplicar movimiento
	move_and_slide()

func timeout():
	agent.target_position = goal_destination.global_position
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
