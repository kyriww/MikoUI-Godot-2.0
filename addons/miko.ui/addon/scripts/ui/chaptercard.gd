extends Panel
@export var PreviewIMG: Texture2D
@export var ChapterName: String
@export var Description: String
@export var ChapterStartScene: String
@export var LoadButton: Button
@export var ChapterNameLabel: Label
@export var DescriptionLabel: Label
@export var warning: AudioStreamPlayer
@export var Preview: TextureRect
func _ready() -> void:
	LoadButton.pressed.connect(popc)
	Preview.texture = PreviewIMG
	ChapterNameLabel.text = ChapterName
	
func popc():
	load_chapter()
func load_chapter():
	if ChapterStartScene != "":
		Miko.scene(ChapterStartScene)
	else:
		Miko.alert("Error.")
