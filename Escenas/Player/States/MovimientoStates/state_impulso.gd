extends StatePlayerMovimiento
var impulso_tarjet : impulso_node
@export var velocidad_en_segundos : float##Cuantos segundos demora en llegar al impulso objetivo
var tiempo_transcurrido : float

func start() -> void:
	print("Entre a state_impulso")
	tiempo_transcurrido = 0.0
	impulso_tarjet = FuncionesMiscelaneas.impulso_tarjet#Guarda referencia del impulso objetivo
	player.instanciar_StartImpulso_Animacion(player.global_position, impulso_tarjet.global_position)

func _physics_process(delta: float) -> void:
	#-------------Hecho por Claude---------------
	#Calcula la distancia entre los objetos
	var restante := impulso_tarjet.global_position - player.global_position
	#Calcula el tiempo restante
	var tiempo_restante := velocidad_en_segundos - tiempo_transcurrido
	#Actualiza el tiempo con delta
	tiempo_transcurrido += delta
	if tiempo_restante <= delta:
		#Si el tiempo se agota, teletransporta al player a la posicion
		player.global_position = impulso_tarjet.global_position
		state_machine.change_to("StateFallingFromImpulso")
		return
	#Le da la velocidad para ir al objetivo
	player.velocity = restante / tiempo_restante
	player.move_and_slide()
	#-------------Hecho por Claude--------------
func end() -> void:
	player.velocity = Vector2.ZERO
