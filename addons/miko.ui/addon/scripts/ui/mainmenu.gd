extends Panel
@export var newgame: Button
@export var settingsbtn: Button
@export var loadsavebtn: Button
@export var quit: Button
@export var quitConfirm: Node
@export var savesс: Control
@export var saves: Control
@export var settings: Control
@export var scrbrwс: Control
@export var scrbrw: Control
@export var scrbtn: Button
@export var gamemodeselect: Control
@export var console: Panel
@export var close: AudioStreamPlayer
@export var warning: AudioStreamPlayer
@export var open: AudioStreamPlayer
@export var gametitle: Label
@export var vertitle: Label
@export var desctitle: Label
var desclabel: String = "Default Inc."
var gamever: String = "0.1.0"
var gamename: String = "Default Game"
var currentmenu

func _ready() -> void:
	newgame.pressed.connect(func(): toggleMenu(gamemodeselect))
	settingsbtn.pressed.connect(func(): toggleMenu(settings))
	loadsavebtn.pressed.connect(func(): toggleMenu(savesс); saves.refresh_saves())
	quit.pressed.connect(func(): confirmExit())
	desclabel = ProjectSettings.get_setting("application/config/description")
	gamever = ProjectSettings.get_setting("application/config/version")
	gamename = ProjectSettings.get_setting("application/config/name")
	vertitle.text = gamever
	gametitle.text = gamename
	desctitle.text = desclabel

func confirmExit():
	Miko.info("3.0s.")
	await get_tree().create_timer(3.0).timeout
	get_tree().quit()
	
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
func toggleMenu(Menu: Node):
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


func _on_button_pressed() -> void:
	closeMenu()
