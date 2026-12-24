extends Control

@export var hover_audio: AudioStreamPlayer
var tw: Tween

func _ready() -> void:
	self.mouse_entered.connect(on_mouse_entered)
	self.mouse_exited.connect(on_mouse_exited)
	

func on_mouse_entered():
	hover_audio.play()
	#tw = create_tween()
	#tw.tween_property(self, "size:x", size.x*2, 0.2)
	#tw.tween_property(self, "size:y", size.y*2, 0.2)
	#
func on_mouse_exited():
	pass
	#tw = create_tween()
	#tw.tween_property(self, "size:x", size.x/2, 0.2)
	#tw.tween_property(self, "size:y", size.y/2, 0.2)
