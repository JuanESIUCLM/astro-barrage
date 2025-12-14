extends Area2D

# ============================
# Configuración del enemigo
# ============================
@export var bullet_scene: PackedScene
@export var fire_rate = 1.0
@export var speed = 100  # Velocidad de entrada al spawn

var shoot_timer = 0.0
var player_node: Node2D = null
var initial_direction: Vector2 = Vector2.ZERO
var moved_in = false

@onready var sprite = $Sprite
var sprite_size = Vector2.ZERO

func _ready():
	# Agregar al grupo de enemigos
	add_to_group("enemies")
	
	# Obtener referencia al jugador
	player_node = get_tree().get_root().get_node("EnemiesStage/Player")

	# Obtener tamaño del sprite
	if sprite.texture:
		sprite_size = sprite.texture.get_size()

	# Rotar sprite según dirección inicial
	if initial_direction != Vector2.ZERO:
		sprite.rotation = initial_direction.angle() - deg_to_rad(90)

func _process(delta):
	var screen_size = get_viewport().get_visible_rect().size

	# Entrada inicial desde el borde
	if initial_direction != Vector2.ZERO and not moved_in:
		position += initial_direction * speed * delta

		# Comprobar si entró completamente
		if initial_direction == Vector2.DOWN and position.y - sprite_size.y/2 >= 0:
			moved_in = true
		elif initial_direction == Vector2.UP and position.y + sprite_size.y/2 <= screen_size.y:
			moved_in = true
		elif initial_direction == Vector2.RIGHT and position.x - sprite_size.x/2 >= 0:
			moved_in = true
		elif initial_direction == Vector2.LEFT and position.x + sprite_size.x/2 <= screen_size.x:
			moved_in = true
	else:
		# Comportamiento normal: disparar al jugador
		shoot_timer += delta
		if shoot_timer >= fire_rate and player_node:
			shoot()
			shoot_timer = 0.0

# ============================
# Disparo de balas
# ============================
func shoot():
	var b = bullet_scene.instantiate()
	b.position = position

	# Dirección hacia el jugador
	if player_node:
		b.direction = (player_node.position - position).normalized()

	# Añadir bala al nodo EnemyBullets
	get_parent().get_parent().get_node("EnemyBullets").add_child(b)
	
	# Reproducir sonido de disparar
	$ShootSound.play()

# ============================
# Recibir daño del jugador
# ============================
func take_damage():
	die()

func die():
	GameManager.add_score(100)
	queue_free()
	

func _on_area_entered(area: Area2D):
	# Verifica si chocó con el jugador
	if area.name == "Player":
		GameManager.damage_player(10)  # Quita 10 de vida
		queue_free()  # Destruye la bala al impactar
