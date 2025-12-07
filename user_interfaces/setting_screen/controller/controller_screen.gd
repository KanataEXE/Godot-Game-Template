extends Control

signal backed

const INPUT_ACTIONS = {
	"up": "Up",
	"down": "Down",
	"right": "Right",
	"left": "Left",
}


@export var focused_button: Control
@export var action_item_scene: PackedScene

var is_remapping := false
var action_to_remap: String
var remapping_button: Button


func _input(event: InputEvent) -> void:
	if is_remapping:
		if event is InputEventKey:
			InputMap.action_erase_events(action_to_remap)
			InputMap.action_add_event(action_to_remap, event)
			ConfigFileHandler.save_controller_settings(action_to_remap, event)
			update_action_list(remapping_button, action_to_remap)
			
			is_remapping = false
			action_to_remap = ""
			remapping_button = null
			%NewInputModal.hide()
			
			accept_event()


func _ready() -> void:
	load_controller_from_config()
	create_action_list()


func _on_input_button_pressed(button: Button, action: String) -> void:
	if is_remapping:
		return
	
	is_remapping = true
	action_to_remap = action
	remapping_button = button
	%NewInputModal.show()


func _on_reset_button_pressed() -> void:
	InputMap.load_from_project_settings()
	for action in INPUT_ACTIONS:
		var events = InputMap.action_get_events(action)
		if events.size() > 0:
			ConfigFileHandler.save_controller_settings(action, events[0])
	create_action_list()


func _on_back_button_pressed() -> void:
	backed.emit()


func load_controller_from_config() -> void:
	var controller_settings = ConfigFileHandler.load_controller_settings()
	for action in controller_settings.keys():
		InputMap.action_erase_events(action)
		InputMap.action_add_event(action, controller_settings[action])


func create_action_list() -> void:
	if not action_item_scene:
		return
	
	for item in %ActionList.get_children():
		item.queue_free()
	
	var first_button: Button = null
	var prev_button: Button = null
	
	for action in INPUT_ACTIONS:
		var action_item: PanelContainer = action_item_scene.instantiate()
		var action_name: Label = action_item.find_child("Label")
		var input_button: Button = action_item.find_child("Button")
		
		action_name.text = INPUT_ACTIONS[action]
		input_button.text = get_input_action_as_string(InputMap.action_get_events(action))
		
		%ActionList.add_child(action_item)
		
		input_button.pressed.connect(_on_input_button_pressed.bind(input_button, action))
		
		if action == "up":
			input_button.focus_neighbor_top = %BackButton.get_path()
			%BackButton.focus_neighbor_bottom = input_button.get_path()
			first_button = input_button
			focused_button = input_button
		elif action == "down":
			input_button.focus_neighbor_bottom = %BackButton.get_path()
		
		if prev_button:
			input_button.focus_neighbor_top = prev_button.get_path()
		
		prev_button = input_button
	
	%ResetButton.focus_neighbor_bottom = first_button.get_path()
	%BackButton.focus_neighbor_bottom = first_button.get_path()


func update_action_list(button: Button, action_name: String) -> void:
	button.text = get_input_action_as_string(InputMap.action_get_events(action_name))


func get_input_action_as_string(events: Array[InputEvent]):
	# events use InputMap.action_get_events(action_name)
	if !events.is_empty():
		#var combined_string : String = ""
		## Cycles through keys(events) for this action to add them all
		#for key in events:
			#if key is InputEventKey:
				#combined_string += OS.get_keycode_string(key.physical_keycode)
				#combined_string += ", "
		#return combined_string.trim_suffix(", ")
		
		return events[0].as_text().trim_suffix(" (Physical)")
	else:
		return tr("")
