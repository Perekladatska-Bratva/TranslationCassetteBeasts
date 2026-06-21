extends ContentInfo

const LanguageMenuHook = preload("LanguageMenuHook.gd")
const SideManager = preload("SideManager.gd")

func init_content():
	.init_content()
	LanguageMenuHook.new()
	SideManager.new()
	if UserSettings.locale == "uk":
		UserSettings.emit_signal("locale_changed")
