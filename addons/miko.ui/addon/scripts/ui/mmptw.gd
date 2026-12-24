extends CanvasLayer

## Display Watermark ("Using Miko.UI")
@export var watermark_on: bool = true


func _ready() -> void:
	%Watermark.on = watermark_on
