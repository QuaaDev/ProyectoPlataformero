extends Node2D
class_name ataque_class
@onready var area_2d: Area2D = $Area2D
var contador_delta : float##Cuenta cuantos milisegundos esta el ataque activo
var ataque_activado : bool = false##Controla cosas
func _ready() -> void:
	area_2d.body_entered.connect(enemy_body_entered)#Conecta la señal


func enemy_body_entered(body : Node2D):
	print("ALGUIEN ENTRO!")
	body.recibir_daño(1)

func activar_ataque() -> void:
	self.visible = true
	area_2d.monitoring = true
	ataque_activado = true

func desactivar_ataque() -> void:
	self.visible = false
	area_2d.monitoring = false
	ataque_activado = false
	contador_delta = 0
func _process(delta: float) -> void:
	if ataque_activado:#Si el ataque esta activado
		contador_delta += delta#Empieza a contar el tiempo transcurrido
		if contador_delta >= .3:#Si pasa mas de 0.3 segundos
			desactivar_ataque()#Desactiva el ataque
