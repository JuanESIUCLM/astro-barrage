extends Area2D

@export var speed = 600
var direction = Vector2.UP
@onready var sprite = $Sprite2D  # Asegúrate que el nodo se llame Sprite2D

func _ready():
	# Rotar el sprite hacia la dirección de movimiento
	if sprite:
		sprite.rotation = direction.angle() + deg_to_rad(90)

	# Conectar colisión con enemigos
	area_entered.connect(_on_area_entered)

func _process(delta):
	position += direction * speed * delta

	# Obtener tamaño real de la ventana/viewport
	var screen_size = get_viewport().get_visible_rect().size

	# Eliminar si sale de la pantalla
	if position.x < -50 or position.x > screen_size.x + 50 \
	or position.y < -50 or position.y > screen_size.y + 50:
		queue_free()

func _on_area_entered(area):
	if area.is_in_group("enemies"):
		area.take_damage()
		queue_free()
