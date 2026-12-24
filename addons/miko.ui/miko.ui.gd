@tool
extends EditorPlugin


func _enable_plugin() -> void:
	add_autoload_singleton("Miko", "res://addons/miko.ui/addon/scripts/managers/miko.gd")
	if !ProjectSettings.has_setting("miko.ui/levels"):
		ProjectSettings.set_setting("miko.ui/levels", "")
	ProjectSettings.add_property_info({
		"name": "miko.ui/levels",
		"type": TYPE_STRING,
		"hint": PROPERTY_HINT_FILE,
		"hint_string":"*.tres, *.res"
	})
	if !ProjectSettings.has_setting("miko.ui/langs"):
		ProjectSettings.set_setting("miko.ui/langs", "")
	ProjectSettings.add_property_info({
		"name": "miko.ui/langs",
		"type": TYPE_STRING,
		"hint": PROPERTY_HINT_FILE,
		"hint_string":"*.tres, *.res"
	})
	ProjectSettings.save()



func _disable_plugin() -> void:
	if ProjectSettings.has_setting("autoload/" + "Miko"):
		remove_autoload_singleton("Miko")
	if ProjectSettings.has_setting("miko.ui/levels"):
		ProjectSettings.clear("miko.ui/levels")
	if ProjectSettings.has_setting("miko.ui/langs"):
		ProjectSettings.clear("miko.ui/langs")
	ProjectSettings.save()


func _enter_tree() -> void:
	# Initialization of the plugin goes here.
	pass


func _exit_tree() -> void:
	# Clean-up of the plugin goes here.
	pass
