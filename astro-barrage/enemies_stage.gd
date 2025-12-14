extends Node2D

@onready var background = $Background
@onready var enemies_container = $Enemies
@onready var player = $Player
@onready var ui_layer = $CanvasLayer  # opcional, para score/vida

var last_viewport_size = Vector2.ZERO

func _ready():
	# Ajustar tamaño inicial del fondo
	resize_background()
	last_viewport_size = get_viewport().get_visible_rect().size

func _process(delta):
	# Detectar cambio de tamaño de la ventana
	var screen_size = get_viewport().get_visible_rect().size
	if screen_size != last_viewport_size:
		resize_background()
		last_viewport_size = screen_size

func resize_background():
	var screen_size = get_viewport().get_visible_rect().size
	background.size = screen_size
