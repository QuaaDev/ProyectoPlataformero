extends Node2D
class_name explosion_boss_class
var tiempo_cd_explosion : float = 3.0
var tiempo_cd_explosion_actual : float = 0
var explosion_ejecutada = false
var scale_objetivo := 9.0
@onready var hurt_box: Hurt_Box = $Hurt_Box

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if !explosion_ejecutada:
		tiempo_cd_explosion_actual += delta
		if tiempo_cd_explosion_actual >= tiempo_cd_explosion:
			ejecutar_explosion()
	elif self.scale.x < scale_objetivo:
		self.modulate -= Color(0,0.15,0.15,0)
		self.scale += Vector2(0.4,0.4)
	else:
		queue_free()
		pass
func ejecutar_explosion():
	hurt_box.monitorable = true
	hurt_box.monitoring = true
	self.visible = true
	explosion_ejecutada = true
	print("BLOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOOM")
