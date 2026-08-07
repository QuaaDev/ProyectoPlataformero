extends CharacterBody2D
class_name Player
signal player_a_muerto

@export var vida : int = 5
@export var speed := 200.0
@export var gravity := 100.0
@export var jump_velocity: float = -400.0
@export var jump_hold_gravity_multiplier := 0.4
var administrador_mundo_node : administrador_mundo

func _physics_process(delta):
	# Gravedad
	if not is_on_floor():
		if Input.is_action_pressed("ui_accept") and velocity.y < 0:
			velocity.y += gravity * jump_hold_gravity_multiplier * delta
		else:
			velocity.y += gravity * delta
	# Saltar
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = jump_velocity
	# Movimiento horizontal
	var direction := Input.get_axis("ui_left", "ui_right")
	velocity.x = direction * speed

	# Aplicar movimiento
	move_and_slide()

func recibir_daño(cantidad : int) -> void:
	print("Recibo daño! ",cantidad)
	vida -= cantidad
	administrador_mundo_node.vida_hud_node.nueva_vida_actual_player(vida)#Actualiza el HUD
	if vida <= 0:
		morir()

func morir() -> void:
	player_a_muerto.emit()
	self.visible = false
	self.process_mode = Node.PROCESS_MODE_DISABLED
