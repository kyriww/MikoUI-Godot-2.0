extends Control

func _ready() -> void:
	Miko.registerAch(self)

func achach(icon: String, name: String, description: String):
	var msg = preload("res://miko.ui/ui/elements/achcard.tscn").instantiate()
	%msgc.add_child(msg)
	msg.assign(icon, name, description)
	if %msgc.get_children().size() > 4:
		%msgc.get_child(0).queue_free()
