extends Control

signal backed

const RESOLUTIONS = [
	Vector2(640, 360),
	Vector2(1280, 720),
	Vector2(1920, 1080)
]


func _ready() -> void:
	for resolution in RESOLUTIONS:
		%ResolutionOptionButton.add_item("%dx%d" % [resolution.x, resolution.y])
	
	var display_config: Dictionary = ConfigFileHandler.load_display_settings()
	
	%ResolutionOptionButton.selected = display_config.resolution_index
	%FullscreenCheckBox.button_pressed = display_config.fullscreen
	%BorderlessCheckBox.button_pressed = display_config.borderless


func _on_option_button_item_selected(index: int) -> void:
	DisplayServer.window_set_size(RESOLUTIONS[index])
	
	set_game_window_to_center()
	
	ConfigFileHandler.save_display_settings("resolution", RESOLUTIONS[index])
	ConfigFileHandler.save_display_settings("resolution_index", index)


func _on_fullscreen_check_box_toggled(toggled_on: bool) -> void:
	if toggled_on:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	
	ConfigFileHandler.save_display_settings("fullscreen", toggled_on)


func _on_borderless_check_box_toggled(toggled_on: bool) -> void:
	if toggled_on:
		DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_BORDERLESS, toggled_on)
	else:
		DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_BORDERLESS, false)
	
	set_game_window_to_center()
	
	ConfigFileHandler.save_display_settings("borderless", toggled_on)


func _on_back_button_pressed() -> void:
	backed.emit()


func set_game_window_to_center() -> void:
	var display_config: Dictionary = ConfigFileHandler.load_display_settings()
	
	if display_config.fullscreen:
		return
	
	DisplayServer.window_set_position(
		DisplayServer.screen_get_size()/2 - DisplayServer.window_get_size()/2
		)
