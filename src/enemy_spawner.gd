extends Node

@export var enemy_type1_scene: PackedScene
@export var enemy_type2_scene: PackedScene
@export var enemy_type3_scene: PackedScene

@export var spawn_interval = 0.5
var spawn_timer = 0.0

var enemy3_spawned = 0
var max_enemy3 = 10
var next_enemy3_score = 0

@onready var enemies_container = get_parent().get_node("Enemies")

func _process(delta):
	if GameManager.game_over:
		return

	spawn_timer += delta

	if spawn_timer >= spawn_interval:
		spawn_common_enemy()
		spawn_timer = 0.0

	check_enemy3_spawn()

func spawn_common_enemy():
	var enemy
	if randi() % 2 == 0:
		enemy = enemy_type1_scene.instantiate()
	else:
		enemy = enemy_type2_scene.instantiate()

	var buffer = Vector2(50, 50)
	if enemy.has_node("Sprite"):
		var tex = enemy.get_node("Sprite").texture
		if tex:
			buffer = tex.get_size() / 2

	var spawn_data = get_spawn_position_and_direction(buffer)
	enemy.position = spawn_data.position
	enemy.initial_direction = spawn_data.direction

	if enemy.has_node("Sprite"):
		enemy.get_node("Sprite").rotation = spawn_data.direction.angle() + deg_to_rad(-90)

	enemies_container.add_child(enemy)

func check_enemy3_spawn():
	if enemy3_spawned >= max_enemy3:
		return

	if GameManager.score >= next_enemy3_score:
		spawn_enemy_type3()
		enemy3_spawned += 1
		next_enemy3_score += 1000

func spawn_enemy_type3():
	var enemy = enemy_type3_scene.instantiate()
	var screen_size = get_viewport().get_visible_rect().size
	enemy.position = Vector2(randf() * screen_size.x, -50)
	enemies_container.add_child(enemy)

func get_spawn_position_and_direction(buffer: Vector2) -> Dictionary:
	var screen_size = get_viewport().get_visible_rect().size
	var side = randi() % 4

	match side:
		0: # Arriba
			return {
				"position": Vector2(randf() * screen_size.x, -buffer.y),
				"direction": Vector2.DOWN
			}
		1: # Abajo
			return {
				"position": Vector2(randf() * screen_size.x, screen_size.y + buffer.y),
				"direction": Vector2.UP
			}
		2: # Izquierda
			return {
				"position": Vector2(-buffer.x, randf() * screen_size.y),
				"direction": Vector2.RIGHT
			}
		3: # Derecha
			return {
				"position": Vector2(screen_size.x + buffer.x, randf() * screen_size.y),
				"direction": Vector2.LEFT
			}

	# 🔐 RETURN DE SEGURIDAD (nunca debería usarse)
	return {
		"position": Vector2.ZERO,
		"direction": Vector2.DOWN
	}
