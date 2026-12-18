extends Area2D
class_name Hurt_Box

@export var cantidad_daño : int 
var activado : bool = true##Activa y desactiva la hurt box
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.body_entered.connect(player_entered)

func player_entered(body : Node2D) -> void:
	if activado:
		if body is Player:
			body.recibir_daño(cantidad_daño)
