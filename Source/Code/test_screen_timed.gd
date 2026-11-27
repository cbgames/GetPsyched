class_name TestScreenTimed
extends Screen

var letters : Array[String] = [ "C", "D", "B", "G" ]

@export var prompt_count : int = 20
@export var target_count : int = 5
@export var blank_time : float = 3.0
@export var show_time : float = 0.5

@onready var Text : RichTextLabel = $Panel/VBoxContainer/RichTextLabel
@onready var Button1 = $Panel/VBoxContainer/HBoxContainer/Button1

var correct_count : int = 0
var missed_count : int = 0
var incorrect_count : int = 0
var info_lengths : Array[int] = []
var info_length : int = 1
var target_index : int = 0
var letter_index : int = 0
var times : Array[int] = []
var start_msec : int = 0
var prompt_shown : bool = false
var target_shown : bool = false

func _on_visibility_changed() -> void:
	if is_node_ready() and is_visible_in_tree():
		correct_count = 0
		missed_count = 0
		incorrect_count = 0
		times = []
		prompt_shown = false
		target_shown = false
		randomize_prompts()
		Text.text = ""
		target_index = 0
		info_length = info_lengths[target_index]
		get_tree().create_timer(blank_time).timeout.connect(show_info)

func show_info() -> void:
	letter_index = (letter_index + 1 + (randi() % (len(letters) - 1))) % len(letters)
	Text.text = "[b]" + letters[letter_index] + "[/b]"
	prompt_shown = true
	target_shown = false
	get_tree().create_timer(show_time).timeout.connect(hide_info)

func show_target() -> void:
	Text.text = "[b]" + letters[letter_index] + "[/b]"
	prompt_shown = true
	target_shown = true
	start_msec = Time.get_ticks_msec()
	get_tree().create_timer(show_time).timeout.connect(hide_target)

func hide_info() -> void:
	Text.text = ""
	info_length -= 1
	if info_length <= 0:
		get_tree().create_timer(blank_time).timeout.connect(show_target)
	else:
		get_tree().create_timer(blank_time).timeout.connect(show_info)

func hide_target() -> void:
	if prompt_shown: # button not clicked
		missed_count += 1
		prompt_shown = false
		times.append(blank_time+show_time)
	Text.text = ""
	target_index += 1
	if target_index < target_count:
		info_length = info_lengths[target_index]
		get_tree().create_timer(blank_time).timeout.connect(show_info)
	else:
		get_tree().create_timer(blank_time).timeout.connect(last_wait)

func avg(items : Array[int]) -> int:
	return items.reduce(func(accum: float, n: float) -> float: return accum + n, 0) / len(items)

func last_wait() -> void:
	var average_time = avg(times)
	var results = { "correct" : correct_count, "missed" : missed_count, "incorrect" : incorrect_count, "avg_time" : average_time }
	emit_signal("screen_complete", results)

func randomize_prompts() -> void:
	var info_count = prompt_count - target_count
	info_lengths.resize(target_count)
	info_lengths.fill(1)
	var i : int = 0
	while info_lengths.reduce(func(accum: int, n: int) -> int: return accum + n, 0) < info_count:
		info_lengths[i] += 1
		i = (i+randi()) % target_count

func update_debug_info() -> void:
	$Panel/DebugLayer/DebugText.text = "Correct: " + str(correct_count) + "\nTime: "
	$Panel/DebugLayer/DebugText.text += str(avg(times))
	$Panel/DebugLayer/DebugText.text += "s\nMissed: " + str(missed_count) + "\nIncorrect: " + str(incorrect_count)

func button_test(value: int) -> void:
	if prompt_shown:
		prompt_shown = false
		if target_shown:
			correct_count += 1
			times.append(Time.get_ticks_msec() - start_msec)
		else:
			incorrect_count += 1
	update_debug_info()

func _on_button_1_pressed() -> void:
	button_test(0)
