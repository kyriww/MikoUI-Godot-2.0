extends Panel
var fading = false
func assign(mtext: String, type: String):
	var tw = create_tween()
	tw.tween_property($Panel, "position:x", 0, 0.3).set_trans(Tween.TRANS_SINE)
	match type:
		"info":
			%info.show()
			%alert.hide()
			%sfx.play()
		"alert":
			%alert.show()
			%info.hide()
			%warn.play()
	%msgtext.text = mtext
	tw.tween_interval(2)
	tw.tween_property($Panel, "position:x", -400, 0.2).set_trans(Tween.TRANS_SINE)
	tw.finished.connect(queue_free)
