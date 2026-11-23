extends StateBase
@onready var administrador_mundo_node: administrador_mundo = $"../../Administrador_Mundo"
@onready var new_game: Button = $"../../MainMenu/VContainer/New Game"
@onready var load_game: Button = $"../../MainMenu/VContainer/Load Game"
@onready var load_custom_game: Button = $"../../MainMenu/VContainer/Load Custom Game"
@onready var main_menu_node: main_menu = $"../../MainMenu"

func _ready() -> void:
	super()
	new_game.pressed.connect(cargando_nivel)
	load_game.pressed.connect(cargando_nivel)
	load_custom_game.pressed.connect(cargando_nivel)

func start() -> void:
	main_menu_node.visible = true

func cargando_nivel() -> void:
	state_machine.change_to("FocusMundo")

func end() -> void:
	main_menu_node.visible = false
