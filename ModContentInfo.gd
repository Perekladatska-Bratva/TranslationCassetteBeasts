extends ContentInfo

const LanguageMenuHook = preload("LanguageMenuHook.gd")
const CreditsHook = preload("CreditsHook.gd")
const TitleLogoHook = preload("TitleLogoHook.gd")
const SideManager = preload("SideManager.gd")

var _language_menu_hook
var _credits_hook
var _title_logo_hook
var _side_manager

func init_content():
	.init_content()
	_language_menu_hook = LanguageMenuHook.new()
	_language_menu_hook.attach()
	_credits_hook = CreditsHook.new()
	_credits_hook.attach()
	_title_logo_hook = TitleLogoHook.new()
	_title_logo_hook.attach()
	_side_manager = SideManager.new()
	if UserSettings.locale == "uk":
		UserSettings.emit_signal("locale_changed")
