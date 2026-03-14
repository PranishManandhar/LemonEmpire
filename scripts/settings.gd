extends Button

@export var settings_panel: Panel
var setting_toggle: bool = false
var gamemanager:MainGame

func _ready() -> void:
	gamemanager = get_tree().get_first_node_in_group("maingame")

func _on_settings_btn_pressed() -> void:
	setting_toggle = !setting_toggle
	settings_panel.visible = setting_toggle

func _on_save_pressed() -> void:
	gamemanager.save_game()
	print("save pressed")

func _on_load_pressed() -> void:
	gamemanager.load_game()
	print("load pressed")
