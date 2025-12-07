extends Control


@onready var main_menu := $MarginContainer/MainMenu
@onready var setting_screen := $SettingScreen

@onready var start_button: Button = $MarginContainer/MainMenu/Buttons/Start
@onready var setting_button: Button = $MarginContainer/MainMenu/Buttons/Settings
@onready var credit_button: Button = $MarginContainer/MainMenu/Buttons/Credits
@onready var quit_button: Button = $MarginContainer/MainMenu/Buttons/Quit


func _ready() -> void:
	pass


func _on_start_pressed() -> void:
	pass # Replace with function body.


func _on_settings_pressed() -> void:
	main_menu.hide()
	setting_screen.show()


func _on_credits_pressed() -> void:
	pass # Replace with function body.


func _on_quit_pressed() -> void:
	get_tree().quit()


func _on_setting_screen_backed() -> void:
	setting_screen.hide()
	main_menu.show()
