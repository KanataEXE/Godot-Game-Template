extends Node

const CONFIG_FILE_PATH = "user://config.ini"

@onready var music_bus := AudioServer.get_bus_index("Music")
@onready var sfx_bus := AudioServer.get_bus_index("SFX")

var config = ConfigFile.new()


func _ready() -> void:
	load_config_file()
	set_display_settings()
	set_audio_settings()


func load_config_file() -> void:
	if !FileAccess.file_exists(CONFIG_FILE_PATH):
		config.set_value("display", "resolution", Vector2(1280, 720))
		config.set_value("display", "resolution_index", 1)
		config.set_value("display", "fullscreen", false)
		config.set_value("display", "borderless", false)
		
		config.set_value("audio", "music_volume", 0.7)
		config.set_value("audio", "sfx_volume", 0.7)
		
		config.set_value("controller", "up", "Up")
		config.set_value("controller", "down", "Down")
		config.set_value("controller", "right", "Right")
		config.set_value("controller", "left", "Left")
		
		config.save(CONFIG_FILE_PATH)
	else:
		config.load(CONFIG_FILE_PATH)


func set_display_settings() -> void:
	var display_config = load_display_settings()
	
	DisplayServer.window_set_size(display_config.resolution)
	
	if display_config.fullscreen:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	
	if display_config.borderless:
		DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_BORDERLESS, true)
	else:
		DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_BORDERLESS, false)


func set_audio_settings() -> void:
	var audio_config = load_audio_settings()
	
	AudioServer.set_bus_volume_db(music_bus, linear_to_db(audio_config.music_volume))
	AudioServer.set_bus_volume_db(sfx_bus, linear_to_db(audio_config.sfx_volume))


func save_display_settings(key: String, value) -> void:
	config.set_value("display", key, value)
	config.save(CONFIG_FILE_PATH)


func load_display_settings() -> Dictionary:
	var display_settings = {}
	for key in config.get_section_keys("display"):
		display_settings[key] = config.get_value("display", key)
	return display_settings


func save_audio_settings(key: String, value) -> void:
	config.set_value("audio", key, value)
	config.save(CONFIG_FILE_PATH)


func load_audio_settings() -> Dictionary:
	var audio_settings = {}
	for key in config.get_section_keys("audio"):
		audio_settings[key] = config.get_value("audio", key)
	return audio_settings


func save_controller_settings(action: StringName, event: InputEvent) -> void:
	var event_str: String
	if event is InputEventKey:
		event_str = OS.get_keycode_string(event.physical_keycode)
	
	config.set_value("controller", action, event_str)
	config.save(CONFIG_FILE_PATH)


func load_controller_settings() -> Dictionary:
	var controller_settings = {}
	var keys = config.get_section_keys("controller")
	for key in keys:
		var input_event: InputEvent
		var event_str: String = config.get_value("controller", key)
		
		input_event = InputEventKey.new()
		input_event.keycode = OS.find_keycode_from_string(event_str)
		
		controller_settings[key] = input_event
	
	return controller_settings
