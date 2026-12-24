extends Node2D

var on: bool = true

var custom_font = load("res://addons/miko.ui/addon/ui/font/IBM_Plex_Mono/IBMPlexMono-Regular.ttf")

func _draw() -> void:
	if on:
		draw_string(custom_font, Vector2(5, get_viewport_rect().size.y-32), "Using Miko.UI", HORIZONTAL_ALIGNMENT_RIGHT, -1, 16, Color(0.393, 0.393, 0.393, 1.0))
		draw_string(custom_font, Vector2(5, get_viewport_rect().size.y-5), "Miko.UI by MikoX86-64", HORIZONTAL_ALIGNMENT_RIGHT, -1, 16, Color(0.393, 0.393, 0.393, 1.0))
