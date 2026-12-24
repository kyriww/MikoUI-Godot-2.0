extends Panel
@export var resume: Button
@export var options: Button
@export var savegame: Button
@export var loadgame: Button
@export var quit: Button
@export var open: AudioStreamPlayer
@export var close: AudioStreamPlayer
@export var savelabel: Label
@export var settings: Panel
@export var consoleNode: Node
@export var saves: Node
@export var fbbtn: Button
@export var fbmenu: Control
@export var confirmExitMenu: ConfirmationDialog
@export var warning: AudioStreamPlayer
@export var gametitle: Label
@export var vertitle: Label
@export var desctitle: Label
var desclabel: String = "Default Inc."
var gamever: String = "0.1.0"
var gamename: String = "Default Game"
var currentmenu: CanvasItem = null
var mat = self.material
var paused = false
var slider: Node
func _ready() -> void:
	closeMenu()
	resume.pressed.connect(_resume_pressed)
	quit.pressed.connect(confirmExit)
	options.pressed.connect(func(): toggleMenu(settings))
	savegame.pressed.connect(func(): _close_pause_menu(); saveLabel() ;paused=false; get_tree().paused=false; await get_tree().create_timer(1).timeout; Miko.save("Save-" + Time.get_datetime_string_from_system().replace(":", "-")))
	loadgame.pressed.connect(func(): toggleMenu(saves); saves.refresh_saves())
	fbbtn.pressed.connect(func(): toggleMenu(fbmenu); fbmenu.refresh_screens())
	desclabel = ProjectSettings.get_setting("application/config/description")
	gamever = ProjectSettings.get_setting("application/config/version")
	gamename = ProjectSettings.get_setting("application/config/name")
	vertitle.text = gamever
	gametitle.text = gamename
	desctitle.text = desclabel

func toggleMenu(Menu: Node):
	var delta = get_process_delta_time()
	if currentmenu == Menu:
		closeMenu()
		return
	if currentmenu != null:
		closeMenu()
	var tw = create_tween()
	Menu.modulate.a = 0
	tw.tween_property(Menu, "modulate:a", 1.0, 0.2)
	currentmenu = Menu
	currentmenu.show()
	open.play()
func confirmExit():
	Miko.tomenu()
func closeMenu():
	if currentmenu:
		var menuclose = currentmenu
		currentmenu = null
		menuclose.modulate.a = 1
		var tw = create_tween()
		tw.tween_property(menuclose, "modulate:a", 0, 0.2)
		close.play()
		await tw.finished
		menuclose.hide()
		
func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("esc"):
		paused = !paused
		if paused:
			_open_pause_menu()
			
		else:
			_close_pause_menu()
		await get_tree().create_timer(1.0).timeout
		

func _open_pause_menu() -> void:
	#var tw = create_tween()
	#self.modulate.a = 0
	#tw.tween_property(self, "modulate:a", 1.0, 0.2)
	open.play()
	self.show()
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	Miko.toggle()
func _close_pause_menu() -> void:
	#var tw = create_tween()
	#tw.tween_property(self, "modulate:a", 0, 0.2)
	close.play()
	#await tw.finished
	self.hide()
	closeMenu()
	Miko.toggle()
func _resume_pressed():
	paused = false
	_close_pause_menu()

func saveLabel():
	savelabel.show()
	await get_tree().create_timer(2).timeout
	savelabel.hide()


func _on_button_pressed() -> void:
	closeMenu()
