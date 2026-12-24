extends Panel

@export var channel_name: String = "master"
@export var channel_index: int = 0

@export var channel_header: Label
@export var slider: HSlider

func _ready() -> void:
	slider.value = AudioServer.get_bus_volume_linear(channel_index)
	slider.value_changed.connect(value_changed)
	channel_header.text = channel_name
	self.mouse_entered.connect(on_mouse_entered)

func value_changed(value: float):
	AudioServer.set_bus_volume_db(channel_index,linear_to_db(value))
	Miko.add_volume(channel_name, value)

@export var hover_audio: AudioStreamPlayer
	
func on_mouse_entered():
	hover_audio.play()
