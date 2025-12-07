extends Control

signal backed

@onready var setting_panel: PanelContainer = $PanelContainer
@onready var display_screen: Control = $DisplayScreen
@onready var audio_screen: Control = $AudioScreen
@onready var controller_screen: Control = $ControllerScreen
@onready var focused_button: Button = %DisplayButton


func _on_display_pressed() -> void:
	setting_panel.hide()
	display_screen.show()


func _on_audio_pressed() -> void:
	setting_panel.hide()
	audio_screen.show()


func _on_controller_pressed() -> void:
	setting_panel.hide()
	controller_screen.show()


func _on_back_pressed() -> void:
	backed.emit()


func _on_display_screen_backed() -> void:
	display_screen.hide()
	setting_panel.show()


func _on_audio_screen_backed() -> void:
	audio_screen.hide()
	setting_panel.show()


func _on_controller_screen_backed() -> void:
	controller_screen.hide()
	setting_panel.show()
