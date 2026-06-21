extends Spatial

const UaCassetteText = preload("materials/cassette_player_text_uk_UA.png")
const Unfuse = preload("materials/fusion_text_mask_unfuse_uk_UA.png")
const AlreadyFusing = preload("materials/fusion_text_mask_already_fusing_uk_UA.png")
const Fuse = preload("materials/fusion_text_mask_fuse_uk_UA.png")
const NotReady = preload("materials/fusion_text_mask_not_ready_uk_UA.png")
const CasseteMaterial = preload("res://models/ui/cassette_player/materials/cassette_player_shader_mat.tres")
const lang = "uk"

func battle_hook():
	if UserSettings.locale == lang:
		SceneManager.connect("scene_change_ending", self, "_on_scene_change_ending")
	else:
		if SceneManager.is_connected("scene_change_ending", self, "_on_scene_change_ending"):
			SceneManager.disconnect("scene_change_ending", self, "_on_scene_change_ending")
	
func _on_scene_change_ending():
	if SceneManager.current_scene is Battle:
		print("[Cassette] Changing Materials")
		_change_fusion_button()

func _change_fusion_button():
	var button = SceneManager.current_scene.get_node(
		"Background/BattleCamera/BlendCamera/CassettePlayer3D/Spatial/Spatial/AnimatedPivot/InputTiltable/CassettePlayer/FocusManager3D/FusionButton")
	button.text_mask_not_ready = NotReady
	button.text_mask_fuse = Fuse
	button.text_mask_unfuse = Unfuse
	button.text_mask_already_fusing = AlreadyFusing

func change_cassette_material(locale):
	if locale == lang:
		CasseteMaterial.set_shader_param("texture_detail_albedo", UaCassetteText)
	else:
		var source = "res://models/ui/cassette_player/materials/cassette_player_text_" + locale + ".png"
		var StandardCassetteText = load(source)
		CasseteMaterial.set_shader_param("texture_detail_albedo", StandardCassetteText)
