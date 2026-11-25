class_name DataColumns
extends HBoxContainer

var column_scene : PackedScene = preload("res://Scenes/data_column.tscn")

@onready var columns : Dictionary[String, DataColumn] = { "id": %Columns.get_child(0) }
var all_column_names : Array[String] = [ "id" ]

func add_row(row_id, row_data : Dictionary) -> void:
	columns["id"].add_item(row_id)
	for test_type in [ "color_matching", "word_matching" ]:
		var test_data : Dictionary = row_data[test_type]
		for item in test_data.keys():
			var column_name : String = test_type + ":" + item
			var column : DataColumn = get_or_add_column(column_name)
			column.header = column_name
			column.add_item(str(test_data[item]))

func get_or_add_column(name : String) -> DataColumn:
	if !all_column_names.has(name):
		var new_column = column_scene.instantiate(PackedScene.GEN_EDIT_STATE_INSTANCE)
		add_child(new_column)
		columns[name] = new_column
		all_column_names.append(name)
	return columns[name]

func get_clipboard_data() -> String:
	var result : Array[String] = []
	for row in len(columns["id"].get_items()):
		var row_items : Array[String] = []
		for key in columns:
			row_items.append(columns[key].get_items()[row])
		result.append("\t".join(row_items))
	return "\n".join(result)
