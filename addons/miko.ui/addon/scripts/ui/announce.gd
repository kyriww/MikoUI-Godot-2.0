extends Control
@export var head: Label
@export var desc: Label
@export var anim: AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Miko.registerAnnounce(self)
	Miko.info("")

func announce(header: String, description: String):
	head.text = header
	desc.text = description
	anim.play("announce")
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if !anim.is_playing():
		self.hide()
	else:
		self.show()
