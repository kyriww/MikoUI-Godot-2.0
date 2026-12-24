extends Container
@onready var http = HTTPRequest.new()
@export var github_link: String = "https://raw.githubusercontent.com/kyriww/misc/refs/heads/main/gamelinks.json"
@export var link_card: PackedScene

func _ready() -> void:
	add_child(http)
	http.request_completed.connect(request_completed)
	refresh_links()

func refresh_links():
	http.request(github_link)
	
func request_completed(result, response_code, headers, body):
	var json := JSON.new()
	json.parse(body.get_string_from_utf8())
	var response : Array = json.get_data()
	if response:
		var data = json.data
		if response:
			populate(data)
		else:
			push_error("An error occurred in the JSON parser.")
	
func populate(data):
	for child in get_children():
		if child != http:
			child.queue_free()
	for item in data:
		if item is Dictionary and link_card:
			var lc = link_card.instantiate()
			add_child(lc)
			lc.setup(item)
			
