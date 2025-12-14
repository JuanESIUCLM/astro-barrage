extends Node

var score = 0
var player_health = 100
var game_over = false

signal game_over_signal

# ----------------------------
# EnemyType3
# ----------------------------
var enemy_type3_counter = 0
@onready var special_enemy_sound: AudioStreamPlayer2D

# ============================
# Funciones públicas
# ============================
func add_score(amount: int):
	if game_over:
		return
	score += amount

func damage_player(amount: int):
	var scene = get_tree().current_scene
	if scene.has_node("PlayerGetDamage"):
		scene.get_node("PlayerGetDamage").play()
	if game_over:
		return

	player_health -= amount
	player_health = max(player_health, 0)

	if player_health <= 0:
		trigger_game_over()

func enemy_type3_defeated():
	var scene = get_tree().current_scene
	enemy_type3_counter += 1
	if enemy_type3_counter >= 10:
		if scene.has_node("EasterEgg"):
			scene.get_node("EasterEgg").play()

func trigger_game_over():
	if game_over:
		return
	game_over = true
	emit_signal("game_over_signal")

func is_player_dead() -> bool:
	return game_over

func reset_game():
	score = 0
	player_health = 100
	game_over = false
	enemy_type3_counter = 0

func _ready():
	var scene = get_tree().current_scene
	if scene.has_node("PlayerGetDamage"):
		scene.get_node("PlayerGetDamage").play()
	
	if scene.has_node("EasterEgg"):
		special_enemy_sound = scene.get_node("EasterEgg")
