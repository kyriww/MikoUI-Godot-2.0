extends Panel
@export var texturerect: TextureRect
func _ready() -> void:
	var icon = ProjectSettings.get_setting("application/config/icon")
	var text = load(icon)
	texturerect.texture = text
