extends Control

func _ready() -> void:
	for node in get_tree().get_nodes_in_group("setting"):
		node.mouse_entered.connect(ome.bind(node))
		node.mouse_exited.connect(omex)
func ome(node):
	var tw = create_tween()
	var ht = node.get_meta("hint_text", "")
	%HintText.text = ht
	var tarcolor = %HintText.modulate
	tarcolor.a = 1.0
	tw.tween_property(%HintText, "modulate", tarcolor, 0.2)
func omex():
	var tw = create_tween()
	var tarcolor = %HintText.modulate
	tarcolor.a = 0.3
	tw.tween_property(%HintText, "modulate", tarcolor, 0.2)
