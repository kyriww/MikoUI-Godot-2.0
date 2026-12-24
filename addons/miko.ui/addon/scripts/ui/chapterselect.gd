extends Panel

@export var levels: Array[MikoLevel]
@export var levelcard: PackedScene

func _ready() -> void:
	var res = load(ProjectSettings.get_setting("miko.ui/levels"))
	levels = res.Levels
	refresh_levels()

func refresh_levels():
	if !levels.is_empty():
		for item in levels:
			var levelname = item.get("title")
			var levelpath = item.get("scene")
			var levelimg = item.get("image")
			var card = levelcard.instantiate()
			card.PreviewIMG = levelimg
			card.ChapterName = levelname
			card.ChapterStartScene = levelpath
			%Container.add_item(card)


func _on_next_pressed() -> void:
	%Container.select_next()


func _on_back_pressed() -> void:
	%Container.select_previous()
