extends Node2D

var is_dragging: bool = false
var mouse_pos: Vector2i = DisplayServer.mouse_get_position()

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_close_button_button_down() -> void:
	get_tree().quit()


func _on_restore_button_button_down() -> void:
	if DisplayServer.window_get_mode() == DisplayServer.WINDOW_MODE_MAXIMIZED:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_MAXIMIZED)

func _on_minimize_button_button_down() -> void:
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_MINIMIZED)


func _on_question_button_button_down() -> void:
	pass # Replace with function body.


func _on_move_bar_gui_input(event: InputEvent) -> void:
	#turn on and off dragging based on mouse button
	if (event is InputEventMouseButton) and (event.button_index == MOUSE_BUTTON_LEFT):
		is_dragging = event.pressed
		mouse_pos = DisplayServer.mouse_get_position()
	elif (event is InputEventMouseMotion) and is_dragging:
		var current_mouse_pos: Vector2i = DisplayServer.mouse_get_position()
		var mouse_delta_pos: Vector2i = mouse_pos - current_mouse_pos
		mouse_pos = current_mouse_pos
		
		get_window().position -= mouse_delta_pos
