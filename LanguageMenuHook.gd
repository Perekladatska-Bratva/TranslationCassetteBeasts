extends Control

const _REGULAR_BOLD: DynamicFontData = preload("fonts/regular.Neu5Land-Bold_ua.ttf")
const TitleMenu = preload("res://menus/title/TitleMenu.gd")
const LanguageMenu = preload("res://menus/title/LanguageMenu.gd")
const UkButton = preload("UkButton.gd")
const lang = "uk"

func _init():
	yield (Co.pass(), "completed")
	SceneManager.connect("scene_change_ending", self, "_on_scene_change_ending")

func _on_scene_change_ending():
	var hooked_menu = false
	while SceneManager.current_scene is TitleMenu:
		if SceneManager.current_scene.menu != null && SceneManager.current_scene.menu is LanguageMenu:
			yield (Co.pass(), "completed")
			if !hooked_menu:
				print("[Language] Adding title hook")
				hooked_menu = true
				_add_button(SceneManager.current_scene.menu)
		else:
			yield (Co.pass(), "completed")
			hooked_menu = false

func _add_button(menu):
	UkButton.new(menu)
	if UserSettings.locale == lang:
		menu.buttons.get_node("Btn_" + lang).grab_focus()
