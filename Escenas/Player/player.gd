extends CharacterBody2D

@export var speed := 200.0
@export var gravity := 100.0

func _physics_process(delta):
	# Gravedad
	if not is_on_floor():
		velocity.y += gravity * delta

	# Movimiento horizontal
	var direction := Input.get_axis("ui_left", "ui_right")
	velocity.x = direction * speed

	# Aplicar movimiento
	move_and_slide()
