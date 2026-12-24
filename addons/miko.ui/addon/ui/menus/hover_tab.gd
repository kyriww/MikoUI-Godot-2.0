extends TabContainer

@export var hover_audio: AudioStreamPlayer

func _ready() -> void:
	tab_hovered.connect(on_hovered)

func on_hovered(tab):
	hover_audio.play()
