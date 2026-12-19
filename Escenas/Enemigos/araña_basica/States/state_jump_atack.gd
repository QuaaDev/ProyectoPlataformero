extends StateBaseEnemy
@export var hurt_box : Hurt_Box
var contador_expirado : bool = false
var saltar : bool = false



func start() -> void:
	animation.play("JumpAtack")
	hurt_box.activado = true
	entidad_hostil.velocity.x = 0
	await get_tree().create_timer(.5).timeout
	contador_expirado = true
	saltar = true

func _physics_process(delta: float) -> void:
	aplicar_gravedad(delta)
	if not saltar and contador_expirado and entidad_hostil.is_on_floor():
		state_machine.change_to("StateIdle")
		contador_expirado = false
		return
	if saltar and entidad_hostil.is_on_floor():
		actualizar_dir()
		print(dir)
		entidad_hostil.velocity = Vector2(750*dir.x,-450)
		saltar = false
	

func _process(_delta: float) -> void:
	if animation.frame == 4 and not contador_expirado:
		animation.pause()
	elif animation.frame == 4 and contador_expirado:
		animation.play()
		
