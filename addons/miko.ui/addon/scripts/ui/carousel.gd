extends CarouselContainer
@export var Empty: Control


func _ready() -> void:
	update_empty()
	child_order_changed.connect(update_empty)

func update_empty():
	if !Empty:
		return
	if get_child_count() < 2:
		Empty.show()
	else:
		Empty.hide()

func _update_child_position(child: Control, delta: float) -> void:
	pass
	var d = _get_wrapped_distance(selected_index, child.get_index(), true)
	_update_child_opacity(child, d, delta)
	_update_child_scale(child, d, delta)
	_update_child_rotation(child, d, delta)
	_update_child_z_index(child, d)
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_left"):
		select_previous()
	if event.is_action_pressed("ui_right"):
		select_next()
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			select_previous()
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			select_next()
