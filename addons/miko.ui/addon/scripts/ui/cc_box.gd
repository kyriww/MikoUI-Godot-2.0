class_name CCBox
extends RichTextLabel
@export var max_caps = 5
var queue := []
func _ready() -> void:
	Miko.registerCC(self)
	self.hide()
func show_caption(text: String):
	var entry = {"text": text}
	queue.append(entry)
	updateL()
	if queue.size() > max_caps:
		queue.pop_front()
		updateL()
	get_tree().create_timer(3).timeout.connect(func(): on_timeout(entry))
func on_timeout(line):
	if line in  queue:
		queue.erase(line)
		updateL()
func updateL():
	if queue.is_empty():
		self.hide()
	else:
		self.show()
	var lines = queue.map(func(i): return tr(i.text))
	self.text = "\n".join(lines)
