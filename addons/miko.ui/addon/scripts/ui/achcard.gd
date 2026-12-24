extends Control

func assign(icon: String, title: String, desc: String):
	%achcard.position.x += 320
	set_info(icon, title, desc)
	var tw = create_tween()
	tw.tween_property(%achcard, "position:x", 0, 0.3).set_trans(Tween.TRANS_SINE)
	%AudioStreamPlayer.play()
	tw.tween_interval(2)
	tw.tween_property(%achcard, "position:x", 320, 0.2).set_trans(Tween.TRANS_SINE)
	tw.finished.connect(queue_free)

func set_info(icon, title, desc):
	%msgtext.text = "[b]%s[/b] [color=dim_gray]-[/color] [i][color=web_gray]%s[/color][/i]" % [title, desc]
