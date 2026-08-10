extends CharacterBody2D
class_name base_enemy
var gravedad = ProjectSettings.get_setting("physics/2d/default_gravity")
const SPEED := 50
var goal_destination : Player
@onready var agent: NavigationAgent2D = $NavigationAgent2D
@onready var timer: Timer = $Timer

func _ready() -> void:
	var administrador_mundo_node = search_world_administrator()
	await administrador_mundo_node.ready
	goal_destination = administrador_mundo_node.player
	agent.target_position = goal_destination.global_position
	timer.timeout.connect(timeout)
	timer.start()

func _physics_process(delta):
	# Gravedad
	if agent.is_target_reached():
		velocity = Vector2.ZERO
	else:
		var dir := to_local(agent.get_next_path_position()).normalized()
		velocity = dir*SPEED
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
