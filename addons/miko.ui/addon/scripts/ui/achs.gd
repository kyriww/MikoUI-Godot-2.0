extends Panel
@onready var ach = preload("res://miko.ui/ui/elements/achcard.tscn")
@onready var empt = preload("res://miko.ui/ui/elements/empty.tscn")
var was_shown: bool = false

func reload_achs():
	var empts = empt.instantiate()
	if %achc.get_child_count() < 1:
		%achc.add_child(empts)
	for dick in Miko.achievements:
		if dick is Dictionary:
			var achi = ach.instantiate()
			achi.set_info(dick.get("icon", ""), dick.get("name", "Undefined Achievement"), dick.get("description", "Undefined Description"))
			achi.position.x = 0
			empts.queue_free()
			%achc.add_child(achi)
