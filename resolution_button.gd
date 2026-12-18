extends Button

var is_1080 : bool = true
@onready var game_play_window: SubViewportContainer = $"../../Game Play Window"

func _on_button_down() -> void:
	if is_1080:
		is_1080 = !is_1080
		get_tree().root.content_scale_size = Vector2i(320,200) #set our new resolutoin
		game_play_window.position = Vector2(-80,-34)#edit our subviewports position to reflect the new aspect ratio's center
		text = "1280x800 - Change"
	else:
		is_1080 = !is_1080
		get_tree().root.content_scale_size = Vector2i(480,270) #set our new resolutoin
		game_play_window.position = Vector2(0,0) #edit our subviewports position to reflect the new aspect ratio's center
		text = "1920x1080 - Change"
