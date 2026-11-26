extends StateBase
@onready var run_time_menu: CanvasLayer = $"../../RunTimeMenu"
@onready var administrador_mundo_node: administrador_mundo = $"../../Administrador_Mundo"

func _ready() -> void:
	super()
	run_time_menu.visible = false
	administrador_mundo_node.player_murio.connect(player_murio)

func start() -> void:
	run_time_menu.visible = true
	

func _input(event):
	if event.is_action_pressed("ui_cancel"):
		state_machine.change_to("MundoPaused")
	

func player_murio() -> void:
	if state_machine.current_state == self:
		state_machine.change_to("MundoPaused")
	else:
		push_error("Murio player con FocusMundo sin process")
