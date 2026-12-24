extends Panel
@export var label: Label
@export var slider: Slider
func _ready() -> void:
	slider.value_changed.connect(on_value_changed)
	label.text = str(slider.value)
func on_value_changed(value):
	label.text = str(value)
	
