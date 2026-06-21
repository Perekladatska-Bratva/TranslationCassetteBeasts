extends Button

const _REGULAR_BOLD: DynamicFontData = preload("fonts/regular.Neu5Land-Bold_ua.ttf")
const lang = "uk"

func _init(menu):
	var ua_font = DynamicFont.new()
	ua_font.font_data = _REGULAR_BOLD
	ua_font.size = 40
	ua_font.extra_spacing_top = 8
	ua_font.extra_spacing_bottom = 4
	self.text = "Українська"
	self.name = "Btn_" + lang
	self.connect("pressed", menu, "choose_locale", [lang])
	self.set("custom_fonts/font", ua_font)
	menu.buttons.add_child(self, true)

