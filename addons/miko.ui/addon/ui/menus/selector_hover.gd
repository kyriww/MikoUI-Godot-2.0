extends OptionButton

@export var hover_audio: AudioStreamPlayer

func _ready():
	mouse_entered.connect(on_hover)
	
func on_hover(index):
	hover_audio.play()
