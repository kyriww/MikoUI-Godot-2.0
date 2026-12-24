extends Control
func _ready() -> void:
	Miko.registerMsg(self)
func message(text, type):
	var msg = preload("res://addons/miko.ui/addon/ui/elements/message.tscn").instantiate()
	%msgc.add_child(msg)
	msg.assign(text, type)
	if %msgc.get_children().size() > 4:
		%msgc.get_child(0).queue_free()
