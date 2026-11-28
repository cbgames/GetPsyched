extends Control

var trial_data = {}

func _ready() -> void:
	_on_load_button_pressed()

func update_view() -> void:
	%Columns.reset()
	for key in trial_data.keys():
		%Columns.add_row(key, trial_data[key])

func _on_load_button_pressed() -> void:
	Database.load_from_file()
	trial_data = Database.trial_data
	update_view()

func _on_clipboard_button_pressed() -> void:
	var data = %Columns.get_clipboard_data()
	DisplayServer.clipboard_set(data)

func _on_exit_button_pressed() -> void:
	print("exit")
	get_tree().change_scene_to_file("res://Scenes/main_menu.tscn")

func _on_clear_button_pressed() -> void:
	Database.clear_trial_data()
	Database.save_to_file()
	trial_data = Database.trial_data
	update_view()
