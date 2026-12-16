extends Node
class_name AlteracionMovimientoPlano##Afecta la velocidad de movimiento de forma plana.

var valor_alteracion : Vector2##Las estadisticas que altera
var duracion_timer : float##Duracion del efecto
func _ready() -> void:
	var new_timer = Timer.new()
	self.add_child(new_timer)
	if !new_timer.is_node_ready():
		await new_timer.ready
	new_timer.wait_time = duracion_timer
	new_timer.start()
	new_timer.timeout.connect(time_out)

func time_out() -> void:
	queue_free()
