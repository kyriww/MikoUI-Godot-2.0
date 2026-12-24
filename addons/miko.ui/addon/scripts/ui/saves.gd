extends Panel
@export var confirmdialog: ConfirmationDialog
@export var savescont: Node

var slot_to_delete = ""
func _ready() -> void:
	confirmdialog.confirmed.connect(func(): deleteSave(slot_to_delete))

func refresh_saves():
	for child in savescont.get_children():
		child.queue_free()
	var dir = DirAccess.open("user://saves/")
	if dir:
		dir.list_dir_begin()
		var file = dir.get_next()
		while file != "":
			if file.ends_with(".ini"):
				var config = ConfigFile.new()
				var fpath = "user://saves/" + file
				config.load(fpath)
				var card = preload("res://addons/miko.ui/addon/ui/cards/save_card.tscn").instantiate()
				savescont.add_child(card)
				var img = Image.load_from_file(config.get_value("_savemeta", "screen"))
				var tex = ImageTexture.create_from_image(img)
				var datetime = str(config.get_value("_savemeta", "datetime", "1970-01-01 - 00:00:00")).replace("T", " - ")
				card.get_node("%preview").texture = tex
				card.get_node("%chaname").text = datetime
				card.get_node("%load").pressed.connect(func(): loadSaveBTN(config.get_value("_savemeta", "scenepath")))
				card.get_node("%delete").pressed.connect(func(): deleteConf(config.get_value("_savemeta", "scenepath")); refresh_saves())
				await get_tree().process_frame
			file = dir.get_next()
		dir.list_dir_end()
func loadSaveBTN(meta):
	if meta and meta != "":
		Miko.scene(meta)
	else:
		return
	pass
func deleteSave(slot: String):
	if FileAccess.file_exists(slot):
		DirAccess.remove_absolute(slot)
		var config = slot.replace(".scn", ".ini")
		if FileAccess.file_exists(config):
			DirAccess.remove_absolute(config)
			var image = slot.replace(".scn", ".jpg")
			if FileAccess.file_exists(image):
				DirAccess.remove_absolute(image)
				if !FileAccess.file_exists(slot) and !FileAccess.file_exists(config) and !FileAccess.file_exists(image):
					refresh_saves()
func deleteConf(slot):
	confirmdialog.popup_centered()
	slot_to_delete = slot
	#Miko.alert("slot_to_delete")


func _on_button_pressed() -> void:
	hide()
