extends Node
var nodo_boss : base_enemy
@onready var PrimerAtaque: habilidad_base = $"../HabilidadesCarpet/PrimerAtaque"
@onready var SegundoAtaque: habilidad_base = $"../HabilidadesCarpet/SegundoAtaque"
@onready var TercerAtaque: habilidad_base = $"../HabilidadesCarpet/TercerAtaque"
var distancia_minima_pelea : float = 300
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func spawnear_ataque(ataque : habilidad_base) -> void:
	var cargar_escena = load(ataque.escena_a_invocar)
	var nuevo_ataque = cargar_escena.instantiate()
	#nuevo_ataque.global_position = nodo_boss.global_position
	if nodo_boss.dir.x > 0:
		nuevo_ataque.orientacion_lanzamiento = true
	else:
		nuevo_ataque.orientacion_lanzamiento = false
	nodo_boss.add_child(nuevo_ataque)

func procesar_habilidades() -> void:
	if abs(abs(nodo_boss.player_objetivo.global_position.x)-abs(nodo_boss.global_position.x)) < (distancia_minima_pelea * 1):
		if !(PrimerAtaque.get_habilidad_en_enfriamiento()):
			spawnear_ataque(PrimerAtaque)
			PrimerAtaque.lanzar_habilidad()
			get_parent().castear_habilidad(PrimerAtaque)
		elif PrimerAtaque.get_se_puede_encadenar_habilidad() and !(SegundoAtaque.get_habilidad_en_enfriamiento()):
			spawnear_ataque(SegundoAtaque)
			SegundoAtaque.lanzar_habilidad()
			get_parent().castear_habilidad(SegundoAtaque)
		elif SegundoAtaque.get_se_puede_encadenar_habilidad() and !(TercerAtaque.get_habilidad_en_enfriamiento()):
			spawnear_ataque(TercerAtaque)
			TercerAtaque.lanzar_habilidad()
			get_parent().castear_habilidad(TercerAtaque)
