extends StateBase
@export var mundo_node : administrador_mundo
@export var pause_menu : Control
@export var load_last_save: Button
@export var exit_button : Button
@export var run_time_menu : CanvasLayer
@onready var save_system_node: save_system = $"../../Save_System"
var esc_presionado : bool

func _ready() -> void:
	super()
	load_last_save.pressed.connect(load_save_pressed)
	exit_button.pressed.connect(exit_button_pressed)
	pause_menu.visible = false
	
func _input(event):
	if event.is_action_pressed("ui_cancel"):
		esc_presionado = true
		state_machine.change_to("FocusMundo")

func start() -> void:
	esc_presionado = false
	mundo_node.level_carpet.set_deferred("process_mode",Node.PROCESS_MODE_DISABLED)
	#Esto puede dar problemas a futuro, tendria que hacerlo de una forma diferente
	pause_menu.visible = true

func end() -> void:
	mundo_node.level_carpet.set_deferred("process_mode",Node.PROCESS_MODE_INHERIT)
	#Esto puede dar problemas a futuro, tendria que hacerlo de una forma diferente
	pause_menu.visible = false

func load_save_pressed() -> void:
	if !esc_presionado:
		save_system_node.load_save()
		state_machine.change_to("FocusMundo")

func exit_button_pressed() -> void:
	if !esc_presionado:
		mundo_node.limpiar_escena()
		run_time_menu.visible = false
		state_machine.change_to("MainFocus")
