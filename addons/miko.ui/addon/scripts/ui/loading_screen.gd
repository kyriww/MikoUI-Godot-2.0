extends CanvasLayer
var value = 0.0
@export var text: Label

signal TheLoadingScreenHasAFullCoverage
func _ready() -> void:
	self.layer = 999
	if FileAccess.file_exists("user://temp_image.png"):
		%TextureRect.texture = ImageTexture.create_from_image(Image.load_from_file("user://temp_image.png"))

func FFUTPbar(nvalue: float) -> void:
	update_percentage(nvalue)
	
func update_percentage(value):
	var value_percentage = str(value)
	var progress = calc_progress(value * 100)
	
	text.text = progress + " - " + value_percentage

func calc_progress(value):
	var progress = "__________"
	if value < 10:
		progress = "__________"
	elif value >= 10 and value < 20:
		progress = "|_________"
	elif value >= 20 and value < 30:
		progress = "||________"
	elif value >= 30 and value < 40:
		progress = "|||_______"
	elif value >= 40 and value < 50:
		progress = "||||______"
	elif value >= 50 and value < 60:
		progress = "|||||_____"
	elif value >= 60 and value < 70:
		progress = "||||||____"
	elif value >= 70 and value < 80:
		progress = "|||||||___"
	elif value >= 80 and value < 90:
		progress = "||||||||__"
	elif value >= 90 and value < 100:
		progress = "|||||||||_"
	elif value >= 100:
		progress = "||||||||||"
	return progress
	
func soANI() -> void:
	self.hide()
