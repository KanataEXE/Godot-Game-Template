extends Control

signal backed


func _ready() -> void:
	var audio_config = ConfigFileHandler.load_audio_settings()
	
	%MusicSlider.value = audio_config.music_volume
	%SFXSlider.value = audio_config.sfx_volume

func _on_music_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(ConfigFileHandler.music_bus, linear_to_db(value))
	ConfigFileHandler.save_audio_settings("music_volume", value)


func _on_sfx_slider_value_changed(value: float) -> void:
	AudioServer.set_bus_volume_db(ConfigFileHandler.sfx_bus, linear_to_db(value))
	ConfigFileHandler.save_audio_settings("sfx_volume", value)


func _on_back_button_pressed() -> void:
	backed.emit()
