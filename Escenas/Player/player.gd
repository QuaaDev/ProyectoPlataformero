extends CharacterBody2D
class_name Player
signal player_a_muerto
signal player_recibe_daño(cantidad: int)
signal player_expiro_parry

@onready var label_state: Label = $Label
@export var vida : int = 5
@export var speed := 200.0
@export var jump_velocity: float = -400.0
@export var jump_hold_gravity_multiplier := 0.4
@export var invulnerabilidad_al_daño := 0.25##Duracion de la invulnerabilidad en segundos
@onready var invulnerabilidad: Timer = $invulnerabilidad
var _invulnerable : bool = false
var _parry : bool = false ##Controla si esta o no activo el parry
@export var cd_parry : float##Cd maximo del parry
@export var duracion_parry : float##Duracion de invulnerabilidad del parry
var contador_duracion_parry : float = 0 ##Contador
var contador_cd_parry : float = 0##Contador
@export var duracion_max_anim_parry : float##Controla durante cuanto tiempo se muestra el sprite
var contador_duracion_max_anim_parry : float = 0#Contador
var gravedad = ProjectSettings.get_setting("physics/2d/default_gravity")
var administrador_mundo_node : administrador_mundo
@onready var controlador_ataque: ataque_class = $Ataque
@onready var carpet_alteraciones: Node = $CarpetAlteraciones##Carpeta que almacena debuffs/buffs
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var contenedor_sprites_parry: Node2D = $ContenedorSpritesParry
@onready var state_machine_combate: StateMachine = $StateMachineCombate
var _velocidad_flip_collision_shape : float = 100##Controla la transicion del collisionshape cuando el sprite se le aplica flip_h
var _position_x_collision_shape : float##Controla a donde se va a reposicionar el collisionshape
var aplicar_input_movimiento : bool = true##Bandera para statemachine
var aplicar_input_combate : bool = true##Bandera para statemachine
func _ready() -> void:
	contenedor_sprites_parry.visible = false
	_position_x_collision_shape = -collision_shape.position.x
	invulnerabilidad.wait_time = invulnerabilidad_al_daño
	invulnerabilidad.timeout.connect(timeout_invulnerabilidad)
func _physics_process(delta):
	var direction = Input.get_axis("ui_left", "ui_right")
	animar_sprite_parry(delta)
	avanzar_contadores_parry(delta)
	#procesar_parry(delta)
	#if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		#if controlador_ataque.ataque_activado == false:
			##Si ya se activo el ataque, evita volver a activar la animacion
			#animated_sprite_2d.play("atack")
		#controlador_ataque.activar_ataque()
	##----------Aplica animaciones----------------
	#if animated_sprite_2d.animation != "atack" or (animated_sprite_2d.animation == "atack" and animated_sprite_2d.frame_progress == 1.0):
	##(Si NO se corre la animacion ataque) O (Se corre la animacion ataque Y ya termino de reproducirse)
		#if direction == 0 and animated_sprite_2d.animation != "idle":
			##Si no se mueve Y no se corre idle
			#animated_sprite_2d.play("idle")
			#animated_sprite_2d.offset = Vector2(0,0)
		#elif  direction != 0 and animated_sprite_2d.animation != "walk":
			##Si se mueve Y no se corre walk
			#animated_sprite_2d.play("walk")
			#animated_sprite_2d.offset = Vector2(0,0)
	#else:
	##Si se corre la animacion ataque, actualiza su offset en cada frame para mantenerlo sincronizado
		#var comodin = 1
		#if animated_sprite_2d.flip_h:
			#comodin = -1
		#animated_sprite_2d.offset = Vector2(28 * comodin,0)
	###offset atack 28 pixeles
	##----------Aplica animaciones----------------
	##-----------------Cambia la direccion a la que mira-----------------
	if direction < 0:
		if !contenedor_sprites_parry.visible:
			contenedor_sprites_parry.scale.x = -1
		controlador_ataque.scale.x = -1#Controla la direccion del ataque
		animated_sprite_2d.flip_h = true#Flipea el sprite
		if collision_shape.position.x < _position_x_collision_shape:
			#Actualiza la posicion del collisionshape de forma progresiva
			collision_shape.position.x += _velocidad_flip_collision_shape * delta
	elif direction > 0:
		if !contenedor_sprites_parry.visible:
			contenedor_sprites_parry.scale.x = 1
		controlador_ataque.scale.x = 1
		animated_sprite_2d.flip_h = false
		if collision_shape.position.x > -_position_x_collision_shape:
			#Actualiza la posicion del collisionshape de forma progresiva
			collision_shape.position.x -= _velocidad_flip_collision_shape * delta
	##-----------------Cambia la direccion a la que mira-----------------
	aplicar_alteraciones()
	# Aplicar movimiento
	move_and_slide()
#Al usar el parry, se es inmune a TODO el daño.
#Al recibir daño en el parry, desactiva el parry junto a la invulnerabilidad.
#Al realizar un parry, los cd se resetean para permitir otro parry.
func procesar_parry(_delta : float) -> void:##Se encarga de administrar el parry
	if Input.is_action_just_pressed("click_derecho"):
		if puedo_usar_parry():##Si se puede usar el parry, lo utiliza
			usar_parry()
		else:
			print("Aun no se puede usar el Parry!")
func animar_sprite_parry(delta : float) -> void:
	if contenedor_sprites_parry.visible:
		contador_duracion_max_anim_parry += delta
		if contador_duracion_max_anim_parry > duracion_max_anim_parry:
			contenedor_sprites_parry.visible = false
			contador_duracion_max_anim_parry = 0
func avanzar_contadores_parry(delta : float) -> void:
	contador_duracion_parry += delta
	contador_cd_parry += delta
	if contador_duracion_parry > duracion_parry: #Termina la vulnerabilidad al pasar el tiempo
		_parry = false
		player_expiro_parry.emit()
func usar_parry() -> void:
	print("Uso Parry!")
	contador_cd_parry = 0#resetea el contador
	contador_duracion_parry = 0#resetea el contador
	_parry = true#activa el parry
func puedo_usar_parry() -> bool:
	if contador_cd_parry > cd_parry:
		return true
	else:
		return false
func parry_exitoso() -> void:
	_parry = false #Desactiva el parry
	contador_duracion_parry = 100##Permite otra activacion de parry
	contador_cd_parry = 100##Permite otra activacion de parry
	print("Parry exitoso! Permitiendo Parry extra.")
	contenedor_sprites_parry.visible = true
func aplicar_alteraciones() -> void:##Se encarga de aplicar todos los efectos en la carpeta de efectos
	var efectos_aplicados : Array#Almacena que efectos fueron aplicados
	for i in carpet_alteraciones.get_children():#Explora la carpeta de efectos
		if (i is AlteracionMovimientoPlano) and !(comprobar_clase_en_array(efectos_aplicados, AlteracionMovimientoPlano)):
			#If es de la clase AlteracionMovimientoPlano y no se a aplicado dicho efecto aun, lo aplica
			efectos_aplicados.append(AlteracionMovimientoPlano.new())#Almacena que efecto se aplico
			var valor_es_positivo : bool##Recuerda si el valor era positivo o negativo
			if !(velocity.x == 0.0):#Configura a valor_es_positivo
				if velocity.x > 0:
					valor_es_positivo = true
				else:
					valor_es_positivo = false
				velocity.x = abs(velocity.x) + i.valor_alteracion.x#Aplica el cambio de estadistica
				if !valor_es_positivo:#Devuelve la orientacion original del movimiento
					velocity.x = velocity.x * -1

func comprobar_clase_en_array(lista : Array, clase : Variant) -> bool:##Recibe un array y una clase, si esa clase esta en el array devuelve true
	for i in lista:
		if is_instance_of(i,clase):
			return true
	return false

func recibir_daño(cantidad : int) -> void:
	player_recibe_daño.emit(cantidad)
	if state_machine_combate.current_state.name != "StateStartParry":#Si esta activo el parry
		if !_invulnerable:#Si es vulnerable
			print("Recibo daño! ",cantidad)
			invulnerabilidad.start()#Activa el timer de invulnerabilidad
			_invulnerable = true#Lo vuelve invulnerable
			vida -= cantidad
			administrador_mundo_node.vida_hud_node.nueva_vida_actual_player(vida)#Actualiza el HUD
			if vida <= 0:
				morir()
		else:
			print("Jeje soy invulnerable")

func cambiar_label_state(valor : String) -> void:
	label_state.text = valor
	
func timeout_invulnerabilidad() -> void:
	_invulnerable = false
	
func morir() -> void:
	player_a_muerto.emit()
	self.visible = false
	self.process_mode = Node.PROCESS_MODE_DISABLED
