extends LinkButton
@onready var http = HTTPRequest.new()
var texturka: ImageTexture


func _ready() -> void:
	http.request_completed.connect(image_request_completed)
	add_child(http)

func setup(data: Dictionary):
	var url = data.get("icon", "")
	http.request(url)
	uri = data.get("link", "https://example.com")

func image_request_completed(result, response_code, headers, body):
	var picture = Image.new()
	var error: Error
	error = picture.load_svg_from_buffer(body)
	var texture = ImageTexture.create_from_image(picture)
	%Preview.texture = texture
