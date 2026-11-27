extends Control

func _on_test_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/stroop_color_word_test.tscn")

func _on_data_button_pressed() -> void:
	get_tree().change_scene_to_file("res://Scenes/data_viewer.tscn")
