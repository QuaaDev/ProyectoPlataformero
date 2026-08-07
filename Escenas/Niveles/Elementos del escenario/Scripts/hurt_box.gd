extends Area2D
class_name Hurt_Box

@export var cantidad_daño : int 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	self.body_entered.connect(player_entered)

func player_entered(body : Node2D) -> void:
	if body is Player:
		body.recibir_daño(cantidad_daño)
