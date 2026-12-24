extends Panel
var can_console = false
@export var ActionsList: Array
@onready var _maxFPS = %MFPS
@onready var _IMC = %InputMapContainer
var env: Environment
var mod: CanvasModulate
func _ready() -> void:
	_load_b()
	add_volume_sliders()
	%language_selector.item_selected.connect(_select_lang)
	%Resolution.item_selected.connect(_select_res)
	_add_inp_re_items()
	match TranslationServer.get_locale_name(TranslationServer.get_locale()):
		"en":
			%language_selector.select(0)
		"ru":
			%language_selector.select(1)
	
	_maxFPS.value_changed.connect(_mfps_chan)
	%fullscreen.toggled.connect(_on_fullscreen_toggled)
	%vsync.toggled.connect(vsync)
	%scaling.value_changed.connect(scaling)
	%Sensa.value_changed.connect(set_sensitivity)
	var res = load(ProjectSettings.get_setting("miko.ui/langs"))
	for it in res.Langs:
		%LangSelect.add_item(it)
	restore_values()
	
	
	


func restore_values():
	#if !get_tree().current_scene is Node3D:
		#%sdfgi_fc.hide()
		#%vfog_fc.hide()
	#else:
		#%sdfgi_fc.show()
		#%vfog_fc.show()
		#%read_sky_light.button_pressed = Miko.get_setting("p.sdfgi.read_sky_light")
		#%sdfgi.button_pressed = Miko.get_setting("p.sdfgi")
		#%vfog.button_pressed = Miko.get_setting("p.volumetric_fog")
	%MFPS.value = Miko.get_setting("e.max_fps")
	%saturation.value = Miko.get_setting("a.saturation")
	%contrast.value = Miko.get_setting("a.contrast")
	%gamma.value = Miko.get_setting("a.gamma")
	%scaling.value = get_viewport().scaling_3d_scale
	%fullscreen.button_pressed = bool(DisplayServer.window_get_mode(0))
	%vsync.button_pressed = bool(DisplayServer.window_get_vsync_mode(0))
	%Sensa.value = Miko.sensitivity_var
	#%glow.button_pressed = Miko.get_setting("p.glow")
	#match Miko.get_setting("w.resolution"):
		#Vector2i(640, 360):
			#%Resolution.select(0)
		#Vector2i(854, 480):
			#%Resolution.select(1)
		#Vector2i(960, 540):
			#%Resolution.select(2)
		#Vector2i(1024, 576):
			#%Resolution.select(3)
		#Vector2i(1280, 720):
			#%Resolution.select(4)
		#Vector2i(1366, 768):
			#%Resolution.select(5)
		#Vector2i(1600, 900):
			#%Resolution.select(6)
		#Vector2i(1920, 1080):
			#%Resolution.select(7)
	%ResX.value = Miko.get_setting("w.resolution").x
	%ResY.value = Miko.get_setting("w.resolution").y
	
	if Miko.get_setting("l.lang") != null:
		%LangSelect.select(get_lang_index(Miko.get_setting("l.lang")))

func get_lang_index(text: String):
	for i in range (%LangSelect.item_count):
		if %LangSelect.get_item_text(i) == text:
			return i
	return -1

func _mfps_chan (value: int) -> void:
	Miko.set_setting("e.max_fps", value)

func add_volume_sliders() -> void:
	for chan in range(AudioServer.bus_count):
		var volume_slider: PackedScene = load("res://addons/miko.ui/addon/ui/elements/volume_slider.tscn")
		var bname = AudioServer.get_bus_name(chan)
		var vsinst = volume_slider.instantiate()
		vsinst.channel_name = bname
		vsinst.channel_index = chan
		%Sliders.add_child(vsinst)


func _add_inp_re_items() -> void:
	var previous_item
	if _IMC.get_child_count() > 0:
		previous_item = _IMC.get_child(_IMC.get_child_count() - 1)
	for i in range(InputMap.get_actions().size()):
		var action = InputMap.get_actions()[i]
		if action.begins_with("ui_"):
			continue
		var label = Label.new()
		var btn = RemapButton.new()
		var hbox = HBoxContainer.new()
		label.text = action
		_IMC.add_child(label)
		_IMC.add_child(hbox)
		btn.action = action
		btn.hover_audio = %Hover
		btn.custom_minimum_size = Vector2(150, 50)
		label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
		if previous_item != null and previous_item.is_inside_tree():
			btn.focus_neighbor_top = previous_item.get_path()
		previous_item = btn
		hbox.add_child(btn)

func _load_b():
	if not FileAccess.file_exists("user://binds.ini"):
		return
	var config = ConfigFile.new()
	if config.load("user://binds.ini") != OK:
		return
	for action in config.get_section_keys("_binds"):
		var d = config.get_value("_binds", action)
		var ev
		match d.get("type"):
			"InputEventKey":
				ev = InputEventKey.new()
				ev.physical_keycode = d.get("keycode", 0)
			"InputEventMouseButton":
				ev = InputEventMouseButton.new()
				ev.button_index = d.get("button_index")
			"InputEventJoypadButton":
				ev = InputEventJoypadButton.new()
				ev.button_index = d.get("button_index")
		if ev:
			InputMap.action_erase_events(action)
			InputMap.action_add_event(action, ev)

func _on_fullscreen_toggled(toggled) -> void:
	if toggled:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN, 0)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED, 0)
	#Miko.save_exec_cmd("DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED, %s)" % int(toggled))
	Miko.set_setting("w.fullscreen", toggled)


func scaling(value: float):
	RenderingServer.viewport_set_scaling_3d_scale(get_viewport().get_viewport_rid(), value)
	#Miko.save_exec_cmd("RenderingServer.viewport_set_scaling_3d_scale(get_viewport().get_viewport_rid(), %s)" % value)
	Miko.set_setting("r.render_scale", value)



func vsync(toggled):
	var state
	if toggled:
		state = DisplayServer.VSYNC_ENABLED
	else:
		state = DisplayServer.VSYNC_DISABLED
	DisplayServer.window_set_vsync_mode(state)
	Miko.set_setting("w.vsync", toggled)


func _select_res(index: int) -> void:
	match index:
		0:
			set_res(Vector2i(640, 360))
		1:
			set_res(Vector2i(854, 480))
		2:
			set_res(Vector2i(960, 540))
		3:
			set_res(Vector2i(1024, 576))
		4:
			set_res(Vector2i(1280, 720))
		5:
			set_res(Vector2i(1366, 768))
		6:
			set_res(Vector2i(1600, 900))
		7:
			set_res(Vector2i(1920, 1080))

func select_res_upd():
	var resx = %ResX.value
	var resy = %ResY.value
	set_res(Vector2i(resx, resy))

func set_res(res: Vector2i):
	DisplayServer.window_set_size(res)
	#Miko.save_exec_cmd("DisplayServer.window_set_size(Vector2i%v)" % res)
	Miko.set_setting("w.resolution", res)

func _select_lang(index: int) -> void:
	match index:
		0:
			set_lang("en")
		1:
			set_lang("ru")
		2:
			set_lang("ja")

func set_lang(lang: String):
	TranslationServer.set_locale(lang)
	Miko.save_exec_cmd("TranslationServer.set_locale('%s')" % lang)

func set_sensitivity(value: float):
	Miko.set_setting("m.sensitivity", value)

func _on_apply_pressed() -> void:
	Miko.save_settings()



func _on_vfog_toggled(toggled_on: bool) -> void:
	Miko.set_setting("p.volumetric_fog", toggled_on)


func _on_glow_toggled(toggled_on: bool) -> void:
	Miko.set_setting("p.glow", toggled_on)
	


func _on_intensity_value_changed(value: float) -> void:
	Miko.set_setting("p.glow.intensity", value)


func _on_strength_value_changed(value: float) -> void:
	Miko.set_setting("p.glow.strength", value)

func _on_bloom_value_changed(value: float) -> void:
	Miko.set_setting("p.glow.bloom", value)


func _on_read_sky_light_toggled(toggled_on: bool) -> void:
	Miko.set_setting("p.sdfgi.read_sky_light", toggled_on)


func _on_gamma_value_changed(value: float) -> void:
	Miko.set_setting("a.gamma", value)


func _on_contrast_value_changed(value: float) -> void:
	Miko.set_setting("a.contrast", value)


func _on_saturation_value_changed(value: float) -> void:
	Miko.set_setting("a.saturation", value)


func _on_apply_res_pressed() -> void:
	select_res_upd()


func _on_lang_select_item_selected(index: int) -> void:
	Miko.set_setting("l.lang", %LangSelect.get_item_text(index))
	Miko.select_language()
	Miko.save_settings()
