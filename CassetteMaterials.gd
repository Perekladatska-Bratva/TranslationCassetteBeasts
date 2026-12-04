extends Reference

const UaCassetteText = preload("materials/cassette_player_text_uk_UA.png")
const Unfuse = preload("materials/fusion_text_mask_unfuse_uk_UA.png")
const AlreadyFusing = preload("materials/fusion_text_mask_already_fusing_uk_UA.png")
const Fuse = preload("materials/fusion_text_mask_fuse_uk_UA.png")
const NotReady = preload("materials/fusion_text_mask_not_ready_uk_UA.png")
const CasseteMaterial = preload("res://models/ui/cassette_player/materials/cassette_player_shader_mat.tres")
const FALLBACK_CASSETTE_TEXT_PATH = "res://models/ui/cassette_player/materials/cassette_player_text_en.png"
const FUSION_BUTTON_PATH = "Background/BattleCamera/BlendCamera/CassettePlayer3D/Spatial/Spatial/AnimatedPivot/InputTiltable/CassettePlayer/FocusManager3D/FusionButton"
const lang = "uk"

var _orig_cassette_tex = null

func battle_hook():
	if UserSettings.locale == lang:
		if not SceneManager.is_connected("scene_change_ending", self, "_on_scene_change_ending"):
			SceneManager.connect("scene_change_ending", self, "_on_scene_change_ending")
	else:
		if SceneManager.is_connected("scene_change_ending", self, "_on_scene_change_ending"):
			SceneManager.disconnect("scene_change_ending", self, "_on_scene_change_ending")

func _on_scene_change_ending():
	if SceneManager.current_scene is Battle:
		_change_fusion_button()

func _change_fusion_button():
	if SceneManager.current_scene == null:
		return
	var button = SceneManager.current_scene.get_node_or_null(FUSION_BUTTON_PATH)
	if button == null:
		return
	button.text_mask_not_ready = NotReady
	button.text_mask_fuse = Fuse
	button.text_mask_unfuse = Unfuse
	button.text_mask_already_fusing = AlreadyFusing

func change_cassette_material(locale):
	if _orig_cassette_tex == null:
		_orig_cassette_tex = CasseteMaterial.get_shader_param("texture_detail_albedo")

	if locale == lang:
		CasseteMaterial.set_shader_param("texture_detail_albedo", UaCassetteText)
		return

	var source = "res://models/ui/cassette_player/materials/cassette_player_text_" + str(locale) + ".png"
	if ResourceLoader.exists(source):
		CasseteMaterial.set_shader_param("texture_detail_albedo", load(source))
	elif ResourceLoader.exists(FALLBACK_CASSETTE_TEXT_PATH):
		CasseteMaterial.set_shader_param("texture_detail_albedo", load(FALLBACK_CASSETTE_TEXT_PATH))
	elif _orig_cassette_tex != null:
		CasseteMaterial.set_shader_param("texture_detail_albedo", _orig_cassette_tex)
