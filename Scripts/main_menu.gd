extends Control


func _on_playbutton_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")


func _on_optionsbutton_pressed() -> void:
	pass # Replace with function body.


func _on_creditsbutton_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/credits.tscn")


func _on_quitbutton_pressed() -> void:
	get_tree().quit()
