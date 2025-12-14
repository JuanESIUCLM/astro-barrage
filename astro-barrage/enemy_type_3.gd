extends Area2D

@export var speed = 200  # Velocidad descendente

func _ready():
	add_to_group("enemies")

func _process(delta):
	# Mover hacia abajo
	position.y += speed * delta
	# Eliminar si sale de la pantalla
	if position.y > 650:
		queue_free()

func take_damage():
	die()

func die():
	GameManager.add_score(100)
	GameManager.enemy_type3_defeated()  # Notificar al GameManager
	queue_free()
