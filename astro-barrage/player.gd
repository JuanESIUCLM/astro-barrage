extends Area2D

# ============================
# Configuraciones exportables
# ============================
@export var bullet_scene: PackedScene
@export var speed = 300
@export var fire_rate = 0.2

# ============================
# Variables internas
# ============================
var shoot_timer = 0.0
@onready var sprite = $Sprite  # Para rotar la nave

# ============================
# Funciones principales
# ============================
func _process(delta):
	move_player(delta)
	handle_shooting(delta)

# ----------------------------
# Movimiento con WASD
# ----------------------------
func move_player(delta):
	var dir = Vector2.ZERO
	dir.x = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	dir.y = Input.get_action_strength("move_down") - Input.get_action_strength("move_up")
	if dir != Vector2.ZERO:
		position += dir.normalized() * speed * delta

# ----------------------------
# Disparo con flechas y rotación
# ----------------------------
func handle_shooting(delta):
	shoot_timer += delta
	var shoot_dir = Vector2.ZERO
	if Input.is_action_pressed("shoot_up"):
		shoot_dir = Vector2.UP
	elif Input.is_action_pressed("shoot_down"):
		shoot_dir = Vector2.DOWN
	elif Input.is_action_pressed("shoot_left"):
		shoot_dir = Vector2.LEFT
	elif Input.is_action_pressed("shoot_right"):
		shoot_dir = Vector2.RIGHT

	if shoot_dir != Vector2.ZERO and shoot_timer >= fire_rate:
		shoot(shoot_dir)
		shoot_timer = 0.0

func shoot(direction: Vector2):
	var b = bullet_scene.instantiate()
	b.global_position = global_position
	b.direction = direction.normalized()
	get_tree().get_current_scene().get_node("PlayerBullets").add_child(b)
	sprite.rotation = direction.angle() + deg_to_rad(90)
	
	# Reproducir sonido de disparo
	$ShootSound.play()

# ----------------------------
# Colisión con enemigos o balas
# ----------------------------
func _on_Player_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemy_bullets"):
		GameManager.damage_player(10)
		area.queue_free()
	elif area.is_in_group("enemies"):
		GameManager.damage_player(20)
