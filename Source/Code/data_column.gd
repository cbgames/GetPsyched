class_name DataColumn
extends VBoxContainer

@export var header : String = "Header":
	set(value):
		header = value
		get_child(0).text = header

func _init() -> void:
	if len(get_children()) == 0:
		add_item(header)
	else:
		get_child(0).text = header

func add_item(item : String) -> void:
	var line_edit : LineEdit = LineEdit.new()
	line_edit.text = str(item)
	add_child(line_edit)

func get_items() -> Array[String]:
	var result : Array[String] = []
	for child in get_children():
		result.append(child.text)
	return result
