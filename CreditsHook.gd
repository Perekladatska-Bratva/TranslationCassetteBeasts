extends Reference

const MainCredits = preload("res://cinematics/credits/MainCredits.gd")
const LANG = "uk"
const SECTION_NAME = "SectionUkrainianMod"

func attach():
	var tree = SceneManager.get_tree()
	if tree == null:
		yield(Co.pass(), "completed")
		tree = SceneManager.get_tree()
	if tree != null and not tree.is_connected("node_added", self, "_on_node_added"):
		tree.connect("node_added", self, "_on_node_added")
	if SceneManager.current_scene is MainCredits:
		call_deferred("_inject_credits", SceneManager.current_scene)

func _on_node_added(node):
	if node is MainCredits:
		call_deferred("_inject_credits", node)

func _inject_credits(credits):
	if not is_instance_valid(credits) or UserSettings.locale != LANG:
		return
	var vbox = credits.get_node_or_null("ScrollContainer/VBoxContainer")
	if vbox == null or vbox.has_node(SECTION_NAME):
		return
	var template = vbox.get_node_or_null("Section16")
	if template == null:
		return

	var section = template.duplicate()
	section.name = SECTION_NAME

	var heading = section.get_node_or_null("VBoxContainer/SectionHeading")
	if heading != null:
		heading.text = "Локалізація: Перекладацька Братва"

	var grid = section.get_node_or_null("VBoxContainer/GridContainer")
	if grid != null:
		var coord_label = grid.get_node_or_null("Label3")
		var coord_name = grid.get_node_or_null("Label4")
		if coord_label != null:
			grid.remove_child(coord_label)
			coord_label.free()
		if coord_name != null:
			grid.remove_child(coord_name)
			coord_name.free()

		# Keep equal 2-column width after removing the template's top row.
		var lang_label = grid.get_node_or_null("Label5")
		if lang_label != null:
			lang_label.text = "Українська (фанатська)"
			lang_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL

		var names_box = grid.get_node_or_null("VBoxContainer")
		if names_box != null:
			names_box.size_flags_horizontal = Control.SIZE_EXPAND_FILL
			var names = ["Temonchik", "ffffffff", "Inter360"]
			var labels = names_box.get_children()
			for i in range(min(labels.size(), names.size())):
				labels[i].text = names[i]

	vbox.add_child(section)
	vbox.move_child(section, template.get_index() + 1)
