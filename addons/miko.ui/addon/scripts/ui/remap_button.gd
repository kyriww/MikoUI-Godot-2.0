extends Button
class_name RemapButton

@export var hover_audio: AudioStreamPlayer
@export var action: String

func _init() -> void:
	toggle_mode = true
	theme_type_variation = "RemapButton"
func _ready() -> void:
	set_process_unhandled_input(false)
	update_key_text()
	mouse_entered.connect(on_hovered)

func _toggled(buttonPressed) -> void:
	set_process_unhandled_input(buttonPressed)
	if buttonPressed:
		text = "...?"
		release_focus()
	else:
		update_key_text()
		grab_focus()
		
func _unhandled_input(event: InputEvent) -> void:
	if event.pressed:
		InputMap.action_erase_events(action)
		InputMap.action_add_event(action, event)
		_save_b(event, action)
		button_pressed = false
		
func update_key_text():
	var ev =  InputMap.action_get_events(action)
	if ev.size() > 0:
		text = "%s" % InputMap.action_get_events(action)[0].as_text().replace("- Physical", "")
	else:
		text = ":(=3"
func _save_b(key, action_b):
	var config = ConfigFile.new()
	var user_bindings = "user://binds.ini"
	config.load(user_bindings)
	var data = {}
	var evdata = {
		"type": key.get_class()
	}
	if key is InputEventKey:
		evdata["keycode"] = key.physical_keycode
	elif key is InputEventMouseButton:
		evdata["button_index"] = key.button_index
	elif key is InputEventJoypadButton:
		evdata["button_index"] = key.button_index
	data[action_b] = evdata
	config.set_value("_binds", action_b, evdata)
	config.save(user_bindings)

func on_hovered():
	hover_audio.play()
