extends Reference

const TitleMenu = preload("res://menus/title/TitleMenu.gd")
const ORIG_LOGO = preload("res://menus/title/title_logo.png")
const UK_LOGO = preload("materials/title_logo_uk_UA.png")
const LANG = "uk"
const LOGO_PATH = "LogoContainer/OverscanMarginContainer/Logo"

func attach():
	var tree = SceneManager.get_tree()
	if tree == null:
		yield(Co.pass(), "completed")
		tree = SceneManager.get_tree()
	if tree != null and not tree.is_connected("node_added", self, "_on_node_added"):
		tree.connect("node_added", self, "_on_node_added")
	if not UserSettings.is_connected("locale_changed", self, "_on_locale_changed"):
		UserSettings.connect("locale_changed", self, "_on_locale_changed")
	if SceneManager.current_scene is TitleMenu:
		call_deferred("_apply_logo", SceneManager.current_scene)

func _on_node_added(node):
	if node is TitleMenu:
		call_deferred("_apply_logo", node)

func _on_locale_changed(_locale = null):
	if SceneManager.current_scene is TitleMenu:
		call_deferred("_apply_logo", SceneManager.current_scene)

func _apply_logo(title_menu):
	if not is_instance_valid(title_menu):
		return
	var logo_rect = title_menu.get_node_or_null(LOGO_PATH)
	if logo_rect == null:
		return
	if UserSettings.locale == LANG:
		# Ensure smooth scaling even if Godot imports the PNG with pixel-art defaults.
		UK_LOGO.flags |= Texture.FLAG_FILTER
		logo_rect.texture = UK_LOGO
	else:
		logo_rect.texture = ORIG_LOGO
