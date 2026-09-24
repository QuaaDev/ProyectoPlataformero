extends Node
var nodo_boss : base_enemy
@onready var PrimerAtaque: habilidad_base = $"../HabilidadesCarpet/PrimerAtaque"
@onready var SegundoAtaque: habilidad_base = $"../HabilidadesCarpet/SegundoAtaque"
@onready var TercerAtaque: habilidad_base = $"../HabilidadesCarpet/TercerAtaque"
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func procesar_habilidades() -> void:
	pass
