extends Control

@export var hover_audio: AudioStreamPlayer

func _ready() -> void:
	self.mouse_entered.connect(on_mouse_entered)
	
func on_mouse_entered():
	hover_audio.play()
