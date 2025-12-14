extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$GameOverSound.play()

	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_restart_button_pressed() -> void:
	GameManager.reset_game()          # Reinicia variables globales
	get_tree().change_scene_to_file("res://EnemiesStage.tscn")


func _on_exit_button_pressed() -> void:
	get_tree().quit()
