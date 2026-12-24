# Miko god object
@icon("res://addons/miko.ui/addon/images/logo.svg")
extends Node
signal on_progress_changed(progress)
signal load_done
var settings: Dictionary = {
	"m.sensitivity": 1.0,
	"w.fullscreen": true,
	"w.vsync": true,
	"w.resolution": Vector2i(1920, 1080),
	"a.gamma": 1.0,
	"a.contrast": 1.0,
	"a.saturation": 1.0,
	"r.render_scale": 1.0,
	"e.max_fps": 128,
	"p.tonemap": "ACES",
	"p.glow": true,
	"p.glow.strength": 1.33,
	"p.glow.bloom": 0.25,
	"p.glow.intensity": 0.5,
	"p.sdfgi": false,
	"p.sdfgi.read_sky_light": true,
	"p.volumetric_fog": false,
	"l.lang": ""
}
var audio_config: Dictionary = {
	"Master": 1.0,
}
var config_path:String="user://settings"
var audio_config_path:String="user://audio"
var lscene_path:String ="res://addons/miko.ui/addon/ui/screens/loading_screen.tscn"
var loading_screen=load(lscene_path)
var game_ui=load("res://addons/miko.ui/addon/ui/menus/game_ui.tscn")
var scene_path:String
var p:Array=[0.0]
var fp:float=0.0
var ust:bool=false
var instantiated_loading_screen
var instantiated_game_ui: CanvasLayer
var paused := false
var cc_body: Control
var msg_body: Control
var ann_body: Control
var ach_body: Control
var bri_body: Control
var sensitivity_var: float
var player: Node
var cheats: int = 0
var world_environment: WorldEnvironment = null
var environment: Environment
static var path = "user://exec/"
signal on_brightness_changed

func _ready() -> void:
	get_worldenvironment()
	apply_cfg()
	load_cfg_file()
	self.process_mode = Node.PROCESS_MODE_ALWAYS
	if !get_tree().current_scene.scene_file_path == ResourceUID.uid_to_path(ProjectSettings.get_setting("application/run/main_scene")):
		instantiated_game_ui = game_ui.instantiate()
		instantiated_game_ui.visible = true
		get_tree().get_root().add_child.call_deferred(instantiated_game_ui)


func registerBri(node):
	bri_body = node
	

func registerMsg(node):
	msg_body = node
	print(msg_body)

func show_msg(text, type):
	if msg_body:
		msg_body.message(str(text), str(type))

func registerCC(node: Node):
	cc_body = node

func registerAnnounce(node: Node):
	ann_body = node

func show_caption(text):
	if cc_body:
		if cc_body.has_method("show_caption"):
			cc_body.show_caption(str(text))

func announce(header, description):
	if ann_body:
		if ann_body.has_method("announce"):
			ann_body.announce(header, description)


func save(slot_name: String):
	if slot_name != "":
		if !FileAccess.file_exists("user://saves/%s.scn" % slot_name):
			if !get_tree().paused:
				var bpath = "user://saves/" + slot_name
				var dpath = "user://saves/"
				if not DirAccess.dir_exists_absolute(dpath):
					DirAccess.make_dir_recursive_absolute(dpath)
				var img = get_viewport().get_texture().get_image()
				img.resize(640, 360)
				var filename = bpath + ".jpg"
				var err = img.save_jpg(filename, 0.7)
				var pscene = PackedScene.new()
				pscene.pack(get_tree().current_scene)
				var save_scene = ResourceSaver.save(pscene, bpath + ".scn")
				var meta = SMData.new()
				meta.datetime = Time.get_datetime_string_from_system()
				meta.scenepath = bpath + ".scn"
				meta.screen = filename
				var cfg = ConfigFile.new()
				cfg.set_value("_savemeta", "datetime", meta.datetime)
				cfg.set_value("_savemeta", "scenepath", meta.scenepath)
				cfg.set_value("_savemeta", "screen", meta.screen)
				cfg.save(bpath + ".ini")

func toggle():
	if paused:
		resume()
	else:
		pause()

func resume():
	paused = false
	get_tree().paused = false

func pause():
	paused = true
	get_tree().paused = true

func forceresume():
	paused = false
	resume()

func scene(_scene_path:String)->void:
	if _scene_path != "" and ResourceLoader.exists(_scene_path):
		if ResourceLoader.exists(_scene_path):
			if instantiated_game_ui:
				instantiated_game_ui.hide()
			await RenderingServer.frame_post_draw
			var img = get_viewport().get_texture().get_image()
			var err = img.save_png("user://temp_image.png")
			scene_path =_scene_path
			instantiated_loading_screen = loading_screen.instantiate()
			get_tree().get_root().add_child(instantiated_loading_screen)
			self.on_progress_changed.connect(instantiated_loading_screen.FFUTPbar)
			start_load()

func start_load():
	var s = ResourceLoader.load_threaded_request(scene_path, "", ust)
	if s == OK:
		set_process(true)

func _process(delta) -> void:
	var loading_status = ResourceLoader.load_threaded_get_status(scene_path, p)
	match loading_status:
		0, 2:
			set_process(false)
			return
		1:
			emit_signal("on_progress_changed", p[0])
		3:
			var lsoaded = ResourceLoader.load_threaded_get(scene_path) as PackedScene
			get_tree().change_scene_to_packed(lsoaded)
			if instantiated_loading_screen:
				pause()
				emit_signal("on_progress_changed", 1.0)
				await get_tree().create_timer(0.5).timeout
				emit_signal("load_done")
				resume()
				get_worldenvironment()
				instantiated_loading_screen.queue_free()
				
			if !get_tree().current_scene.scene_file_path == ResourceUID.uid_to_path(ProjectSettings.get_setting("application/run/main_scene")):
				if is_instance_valid(instantiated_game_ui):
					instantiated_game_ui.queue_free()
					instantiated_game_ui = null
				instantiated_game_ui = game_ui.instantiate()
				instantiated_game_ui.visible = true
				get_tree().get_root().add_child.call_deferred(instantiated_game_ui)
			else:
				if is_instance_valid(instantiated_game_ui):
					instantiated_game_ui.queue_free()
					instantiated_game_ui = null

func msg(text: String):
	var raw = str(text)
	var parts = raw.split(":", true, 1)
	if parts.size() == 2:
		var type = parts[0].strip_edges()
		var message = parts[1].strip_edges()
		if type == "info" or type == "alert":
			show_msg(message, type)
	else:
		show_msg(raw, "info")
func alert(text):
	show_msg(str(text), "alert")
func info(text):
	show_msg(str(text), "info")
func tomenu():
	var menu = ProjectSettings.get_setting("application/run/main_scene")
	Miko.scene(menu)

func save_exec_cmd(cmd: String):
	if !DirAccess.dir_exists_absolute(path):
		DirAccess.make_dir_absolute(path)
	if !FileAccess.file_exists(path+"autoexec.gd"):
		var cfile = FileAccess.open(path+"autoexec.gd", FileAccess.WRITE)
		cfile.close()
	var file = FileAccess.open(path+"autoexec.gd", FileAccess.READ_WRITE)
	if !file or file.get_length()==0:
		file.store_string("extends Node\n\nfunc run():\n")
		file.store_line("\t"+cmd)
	else:
		file.seek_end()
		file.store_line("\t"+cmd)
	

func load_exec():
	pass
	var file = FileAccess.open(path+"autoexec.gd", FileAccess.READ)
	if file:
		var script_text = file.get_as_text()
		var ds = GDScript.new()
		ds.source_code = script_text
		var err = ds.reload()
		if err == OK:
			var inst = ds.new()
			add_child(inst)
			inst.run()
		else:
			Miko.alert("Failed to compile autoexec: " + err)

func set_player(nplayer: Node):
	player = nplayer

func set_setting(setting_name: String, value: Variant):
	settings.set(setting_name, value)
	save_settings()
	apply_cfg()

func save_settings():
	var file = FileAccess.open(config_path, FileAccess.WRITE)
	file.store_string(var_to_str(settings))
	file.close()
	var file2 = FileAccess.open(audio_config_path, FileAccess.WRITE)
	file2.store_string(var_to_str(audio_config))
	file2.close()
	apply_volume()
	apply_cfg()

func load_cfg_file():
	if FileAccess.file_exists(config_path):
		var file = FileAccess.open(config_path, FileAccess.READ)
		settings = str_to_var(file.get_as_text())
		apply_cfg()
		file.close()
	else:
		return
	if FileAccess.file_exists(audio_config_path):
		var file = FileAccess.open(audio_config_path, FileAccess.READ)
		audio_config = str_to_var(file.get_as_text())
		apply_volume()
		file.close()
	else:
		return

func get_setting(setting_name: String):
	return settings.get(setting_name, null)

func apply_volume():
	for item in audio_config:
		var index = AudioServer.get_bus_index(item)
		var value = audio_config[item]
		if index >= 0 and index < AudioServer.bus_count:
			AudioServer.set_bus_volume_db(index,linear_to_db(value))

func apply_cfg():
	# engine
	Engine.max_fps = Miko.get_setting("e.max_fps")
	# render
	RenderingServer.viewport_set_scaling_3d_scale(get_viewport().get_viewport_rid(), Miko.get_setting("r.render_scale"))
	# window
	DisplayServer.window_set_vsync_mode(Miko.get_setting("w.vsync"))
	DisplayServer.window_set_size(Miko.get_setting("w.resolution"))
	if Miko.get_setting("w.fullscreen"):
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN, 0)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED, 0)
	# postprocessing
	environment.adjustment_brightness = Miko.get_setting("a.gamma")
	environment.adjustment_contrast = Miko.get_setting("a.contrast")
	environment.adjustment_saturation = Miko.get_setting("a.saturation")
	Miko.select_language()


func get_worldenvironment():
	var temporary_we: Array[Node] = get_tree().current_scene.find_children("*", "WorldEnvironment", true)
	if temporary_we.size() > 0:
		world_environment = temporary_we[0]
		environment = temporary_we[0].environment
	elif temporary_we.is_empty():
		var to_create_we: WorldEnvironment = WorldEnvironment.new()
		to_create_we.name = "WorldEnvironment"
		to_create_we.environment = Environment.new()
		world_environment = to_create_we
		environment = to_create_we.environment
		get_tree().current_scene.call_deferred("add_child", to_create_we)
	environment.adjustment_enabled = true

func add_volume(channel_name: String, value: float):
	audio_config.set(channel_name, value)
	save_settings()

func select_language():
	var lang = Miko.get_setting("l.lang")
	if TranslationServer.has_translation_for_locale(lang, true):
		TranslationServer.set_locale(lang)
	
