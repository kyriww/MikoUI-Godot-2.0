extends Panel
@export var screenscont: Container
@export var screencard: PackedScene



func refresh_screens():
	for child in screenscont.get_children():
		child.queue_free()
	var dir = DirAccess.open("user://screenshots/")
	if dir:
		dir.list_dir_begin()
		var file = dir.get_next()
		while file != "":
			if file.ends_with(".jpg"):
				var scrd = screencard.instantiate()
				screenscont.add_child(scrd)
				scrd.get_node("%preview").texture = ImageTexture.create_from_image(Image.load_from_file("user://screenshots/" + file))
			file = dir.get_next()
		dir.list_dir_end()
