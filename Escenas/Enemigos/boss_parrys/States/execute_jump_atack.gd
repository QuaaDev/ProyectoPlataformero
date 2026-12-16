extends StateBaseEnemy
var finalizo_la_habilidad : bool = false
@onready var ataque_en_salto_load = load(ref_habilidad[0].escena_a_invocar)
func start() -> void:
	entidad_hostil.velocity.x = 0
	var habilidad = ataque_en_salto_load.instantiate()#Instancia la hab
	habilidad.termino_habilidad.connect(termino_la_habilidad)
	entidad_hostil.add_child(habilidad)
	ref_habilidad[0].lanzar_habilidad()
	state_machine.Node_Procesar_Habs.castear_habilidad(ref_habilidad[0])
func _physics_process(_delta: float) -> void:
	if finalizo_la_habilidad:
		state_machine.change_to("IdleMovement")
		return
func end() -> void:
	finalizo_la_habilidad = false
func termino_la_habilidad() -> void:
	finalizo_la_habilidad = true
