extends VBoxContainer

func _ready() -> void:
	for child: Control in get_children():
		child.modulate.a = 0
	for child: Control in get_children():
		if !child is Container:
			await get_tree().create_timer(0.5).timeout
			var tw = create_tween()
			tw.tween_property(child, "modulate:a", 1.0, 0.25)
			%Hover.play()
