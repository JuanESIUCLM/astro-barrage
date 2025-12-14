extends Area2D

@export var speed = 400
var direction = Vector2.ZERO  # Se asignará desde EnemyType1

@onready var sprite = $Sprite  # El sprite que rotaremos

func _process(delta):
	# Mover bala
	position += direction * speed * delta

	# Rotar sprite según dirección
	if direction != Vector2.ZERO:
		sprite.rotation = direction.angle() + deg_to_rad(90)

	# Eliminar si sale de la pantalla
	var screen_size = get_viewport().get_visible_rect().size
	if position.x < -50 or position.x > screen_size.x + 50 \
	or position.y < -50 or position.y > screen_size.y + 50:
		queue_free()

# ============================
# Detectar colisión con Player
# ============================
func _ready():
	area_entered.connect(_on_area_entered)

func _on_area_entered(area: Area2D):
	# Verifica si chocó con el jugador
	if area.name == "Player":
		GameManager.damage_player(10)  # Quita 10 de vida
		queue_free()  # Destruye la bala al impactar
