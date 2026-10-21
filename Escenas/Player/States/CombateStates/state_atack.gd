extends StateBase
var animacion_ataque : AnimatedSprite2D
func _ready() -> void:
	super()
	await player.ready
	animacion_ataque = player.controlador_ataque.get_node("Area2D").get_node("AnimatedSprite2D")
func start()-> void:
	player.controlador_ataque.activar_ataque()
	animacion_ataque.play("Atack")
	animacion_ataque.visible = true
func end() -> void:
	animacion_ataque.visible = false

func _physics_process(_delta: float) -> void:
	if !player.controlador_ataque.ataque_activado:
		state_machine.change_to("StateCombateIdle")
