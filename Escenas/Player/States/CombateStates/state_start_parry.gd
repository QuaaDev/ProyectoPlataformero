extends StateBase
enum Resultado {PENDIENTE, EXITOSO, FALLIDO}
var _resultado_actual : Resultado
func _physics_process(_delta: float) -> void:
	match _resultado_actual:
		Resultado.EXITOSO:
			state_machine.change_to("StateSuccessfulParry")
		Resultado.FALLIDO:
			state_machine.change_to("StateFailedParry")
func start() -> void:
	_resultado_actual = Resultado.PENDIENTE
	player.player_recibe_daño.connect(on_player_recibe_daño)
	player.player_expiro_parry.connect(on_player_expiro_parry)
	player.usar_parry()
func end() -> void:
	player.player_recibe_daño.disconnect(on_player_recibe_daño)
	player.player_expiro_parry.disconnect(on_player_expiro_parry)
func on_player_recibe_daño(_cantidad : int) -> void:
	_resultado_actual = Resultado.EXITOSO

func on_player_expiro_parry() -> void:
	if _resultado_actual == Resultado.PENDIENTE:
		_resultado_actual = Resultado.FALLIDO
