class_name DataColumns
extends HBoxContainer

var column_scene : PackedScene = preload("res://Scenes/data_column.tscn")
var max_length : int = 0

@onready var columns : Dictionary[String, DataColumn] = { "id": %Columns.get_child(0) }
var all_column_names : Array[String] = [ "id" ]

func reset() -> void:
	columns.clear()
	all_column_names = []
	while get_child_count() > 0:
		remove_child(get_child(0))
	max_length = 0
	get_or_add_column("id")

func add_row(row_id, row_data : Dictionary) -> void:
	columns["id"].add_item(row_id)
	if row_data.has("overlay"):
		var column : DataColumn = get_or_add_column("overlay")
		column.header = "overlay"
		column.add_item(str(row_data["overlay"]))
	for test_type in [ "color_matching", "word_matching", "continuous_performance" ]:
		if row_data.has(test_type):
			var test_data : Dictionary = row_data[test_type]
			for item in test_data.keys():
				var column_name : String = test_type + ":" + item
				var column : DataColumn = get_or_add_column(column_name)
				column.header = column_name
				column.add_item(str(test_data[item]))
	for column in columns.values():
		max_length = max(max_length, len(column.get_items()))
	for column in columns.values():
		while(len(column.get_items()) < max_length):
			column.add_item("")

func get_or_add_column(name : String) -> DataColumn:
	if !all_column_names.has(name):
		var new_column = column_scene.instantiate(PackedScene.GEN_EDIT_STATE_INSTANCE)
		add_child(new_column)
		columns[name] = new_column
		all_column_names.append(name)
		while(len(new_column.get_items()) < max_length):
			new_column.add_item("")
	return columns[name]

func get_clipboard_data() -> String:
	var result : Array[String] = []
	for row in len(columns["id"].get_items()):
		var row_items : Array[String] = []
		for key in columns:
			row_items.append(columns[key].get_items()[row])
		result.append("\t".join(row_items))
	return "\n".join(result)
