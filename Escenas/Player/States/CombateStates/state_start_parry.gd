extends StateBase
var player_recibio_daño : bool = false
var player_expiro_parry : bool = false
func _physics_process(_delta: float) -> void:
	if player_recibio_daño:
		state_machine.change_to("StateSuccessfulParry")
		return
	if player_expiro_parry:
		state_machine.change_to("StateFailedParry")
		return
func start() -> void:
	player.player_recibe_daño.connect(on_player_recibe_daño)
	player.player_expiro_parry.connect(on_player_expiro_parry)
	player.usar_parry()
func end():
	player_expiro_parry = false
	player_recibio_daño = false
	player.player_recibe_daño.disconnect(on_player_recibe_daño)
	player.player_expiro_parry.disconnect(on_player_expiro_parry)
func on_player_recibe_daño(_cantidad : int) -> void:
	player_recibio_daño = true

func on_player_expiro_parry() -> void:
	player_expiro_parry = true
