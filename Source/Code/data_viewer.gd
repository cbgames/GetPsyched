extends Control

var trial_data = {}

func update_view() -> void:
	for key in trial_data.keys():
		%Columns.add_row(key, trial_data[key])

func _on_load_button_pressed() -> void:
	Database.load_from_file()
	trial_data = Database.trial_data
	update_view()

func _on_clipboard_button_pressed() -> void:
	var data = %Columns.get_clipboard_data()
	DisplayServer.clipboard_set(data)
