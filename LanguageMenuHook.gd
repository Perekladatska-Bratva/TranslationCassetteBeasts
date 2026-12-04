extends Reference

const LanguageMenu = preload("res://menus/title/LanguageMenu.gd")
const UkButton = preload("UkButton.gd")
const lang = "uk"

func attach():
	var tree = SceneManager.get_tree()
	if tree == null:
		yield(Co.pass(), "completed")
		tree = SceneManager.get_tree()
	if tree != null and not tree.is_connected("node_added", self, "_on_node_added"):
		tree.connect("node_added", self, "_on_node_added")
	if SceneManager.current_scene is LanguageMenu:
		call_deferred("_add_button", SceneManager.current_scene)

func _on_node_added(node):
	if node is LanguageMenu:
		# Defer so LanguageMenu._ready() initializes menu.buttons first.
		call_deferred("_add_button", node)

func _add_button(menu):
	if not is_instance_valid(menu) or menu.buttons == null:
		return
	if not menu.buttons.has_node("Btn_" + lang):
		UkButton.new(menu)
		menu.buttons.setup_focus()
	if UserSettings.locale == lang:
		var btn = menu.buttons.get_node_or_null("Btn_" + lang)
		if btn != null:
			menu.buttons.initial_focus = menu.buttons.get_path_to(btn)
			btn.grab_focus()
