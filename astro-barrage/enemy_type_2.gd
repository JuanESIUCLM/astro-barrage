extends Area2D

# ============================
# Configuración del enemigo
# ============================
@export var speed = 250  # Velocidad de embestida

var player_node: Node2D = null
var direction = Vector2.ZERO
var initial_direction: Vector2 = Vector2.ZERO
var moved_in = false

@onready var sprite = $Sprite

func _ready():
	# Agregar al grupo "enemies"
	add_to_group("enemies")
	
	# Obtener referencia al jugador
	player_node = get_tree().get_root().get_node("EnemiesStage/Player")

	# Si hay initial_direction desde spawn, usarla
	if initial_direction != Vector2.ZERO:
		direction = initial_direction
		sprite.rotation = direction.angle() + deg_to_rad(90)
	elif player_node:
		direction = (player_node.position - position).normalized()
		sprite.rotation = direction.angle() + deg_to_rad(90)

	# Conectar colisión con jugador
	area_entered.connect(_on_area_entered)

func _process(delta):
	var screen_size = get_viewport().get_visible_rect().size

	# Entrada inicial desde el borde
	if initial_direction != Vector2.ZERO and not moved_in:
		position += direction * speed * delta
		if position.x >= 0 and position.x <= screen_size.x \
		and position.y >= 0 and position.y <= screen_size.y:
			moved_in = true
	else:
		# Movimiento normal: embestida hacia jugador
		position += direction * speed * delta
		sprite.rotation = direction.angle() - deg_to_rad(90)

	# Salida de pantalla
	if position.x < -50 or position.x > screen_size.x + 50 \
	or position.y < -50 or position.y > screen_size.y + 50:
		queue_free()

# ============================
# Detectar colisión con Player
# ============================
func _on_area_entered(area: Area2D):
	if area.name == "Player":
		GameManager.damage_player(20)  # Quita 20 de vida al jugador
		queue_free()  # Destruye el enemigo al tocar al jugador

# ============================
# Recibir daño del jugador
# ============================
func take_damage():
	die()

func die():
	GameManager.add_score(100)
	queue_free()
