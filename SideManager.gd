extends Reference

const CassetteMaterials = preload("CassetteMaterials.gd")

const _REGULAR_BOLD: DynamicFontData = preload("fonts/regular.Neu5Land-Bold_ua.ttf")
const _ITALIC: DynamicFontData = preload("fonts/regular.Neu5Land-BoldItalic_ua.ttf")
const _ARCH: DynamicFontData = preload("fonts/archangel.vcr_osd_mono_ua.ttf")
const UA_FONTS: Dictionary = {
	preload("res://ui/fonts/regular/regular_20.tres"): _REGULAR_BOLD,
	preload("res://ui/fonts/regular/regular_24.tres"): _REGULAR_BOLD,
	preload("res://ui/fonts/regular/regular_24_bold.tres"): _REGULAR_BOLD,
	preload("res://ui/fonts/regular/regular_24_italic.tres"): _ITALIC,
	preload("res://ui/fonts/regular/regular_30.tres"): _REGULAR_BOLD,
	preload("res://ui/fonts/regular/regular_30_bold.tres"): _REGULAR_BOLD,
	preload("res://ui/fonts/regular/regular_30_italic.tres"): _ITALIC,
	preload("res://ui/fonts/regular/regular_36.tres"): _REGULAR_BOLD,
	preload("res://ui/fonts/regular/regular_36_bold.tres"): _REGULAR_BOLD,
	preload("res://ui/fonts/regular/regular_36_italic.tres"): _ITALIC,
	preload("res://ui/fonts/regular/regular_40.tres"): _REGULAR_BOLD,
	preload("res://ui/fonts/regular/regular_40_bold.tres"): _REGULAR_BOLD,
	preload("res://ui/fonts/regular/regular_40_italic.tres"): _ITALIC,
	preload("res://ui/fonts/regular/regular_50.tres"): _REGULAR_BOLD,
	preload("res://ui/fonts/regular/regular_50_bold.tres"): _REGULAR_BOLD,
	preload("res://ui/fonts/regular/regular_50_italic.tres"): _ITALIC,
	preload("res://ui/fonts/regular/regular_70.tres"): _REGULAR_BOLD,
	preload("res://ui/fonts/regular/regular_85.tres"): _REGULAR_BOLD,
	preload("res://ui/fonts/regular/regular_100.tres"): _REGULAR_BOLD,
	preload("res://ui/fonts/regular/regular_140.tres"): _REGULAR_BOLD,
	preload("res://ui/fonts/regular/regular_190.tres"): _REGULAR_BOLD,

	preload("res://ui/fonts/archangel/archangel_40.tres"): _ARCH,
	preload("res://ui/fonts/archangel/archangel_50.tres"): _ARCH,
	preload("res://ui/fonts/archangel/archangel_60.tres"): _ARCH,
	preload("res://ui/fonts/archangel/archangel_70.tres"): _ARCH,
	preload("res://ui/fonts/archangel/archangel_70_bold.tres"): _ARCH,
	preload("res://ui/fonts/archangel/archangel_100.tres"): _ARCH,
}

var _orig_fonts: Dictionary = {}
var cassette_materials = CassetteMaterials.new()

func _init():
	if not UserSettings.is_connected("locale_changed", self, "_change_locale"):
		UserSettings.connect("locale_changed", self, "_change_locale")

func _change_locale():
	var locale = UserSettings.locale
	if locale == "uk":
		_apply_ua_fonts()
	else:
		_restore_orig_fonts()

	var fusion_label = Notifications.get_node_or_null("Container/FusionMeterUI/PanelContainer/VBoxContainer/MarginContainer/Label")
	if fusion_label != null:
		fusion_label.set("text", TranslationServer.translate("UI_BATTLE_FUSION_METER"))

	var saving_label = SaveSystem.get_node_or_null("OverscanMarginContainer/SavingContainer/Label")
	if saving_label != null:
		saving_label.set("text", TranslationServer.translate("UI_SAVING"))

	self.cassette_materials.battle_hook()
	self.cassette_materials.change_cassette_material(locale)

func _apply_ua_fonts():
	for font in UA_FONTS:
		if not _orig_fonts.has(font):
			_orig_fonts[font] = font.font_data
		font.font_data = UA_FONTS[font]
		font.emit_changed()

func _restore_orig_fonts():
	if _orig_fonts.empty():
		return
	for font in _orig_fonts:
		font.font_data = _orig_fonts[font]
		font.emit_changed()
