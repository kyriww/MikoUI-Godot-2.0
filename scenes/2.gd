extends Panel

func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("ui_up"):
		_submit()
	if Input.is_action_just_pressed("ui_cancel"):
		Miko.tomenu()
	
func _submit():
	var text = str(%LineEdit.text)
	Miko.show_caption(text)
