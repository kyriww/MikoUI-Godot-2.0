extends Panel

func _process(delta: float) -> void:
	self.size.y = $MarginContainer/RichTextLabel.get_line_count()*12
