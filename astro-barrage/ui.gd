extends CanvasLayer

@onready var score_label = $ScoreLabel
@onready var health_bar = $HealthBar
@onready var health_label = $HealthLabel  # Label para mostrar "Health: X"

func _ready():
	# Conectar señal de GameManager
	GameManager.game_over_signal.connect(_on_game_over)

func _process(delta):
	# Actualizar score
	score_label.text = "Score: %d" % GameManager.score

	# Actualizar barra de vida (solo número)
	health_bar.value = GameManager.player_health

	# Actualizar texto de vida con prefijo
	health_label.text = "Health: %d" % GameManager.player_health

func _on_game_over():
	# Cambiar a la escena de Game Over
	get_tree().change_scene_to_file("res://GameOver.tscn")
