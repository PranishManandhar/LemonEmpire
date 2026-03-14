class_name saveloadmanager

extends Node
var gm:MainGame

func setup(gamemanager: MainGame) -> void:
	gm = gamemanager
	
func save_game() -> void:
	DirAccess.make_dir_absolute("user://savedData")
	var file = FileAccess.open("user://savedData/playerdata.txt", FileAccess.WRITE)
	if file == null:
		print("Failed to save")
		return
	file.store_line(JSON.stringify({
		"coins": gm.coins,
		"coins_per_click": gm.coins_per_click,
		"auto_power": gm.auto_power,
		"upgrade_level": gm.upgrade_level,
		"requiredLevel_next_auto": gm.requiredLevel_next_auto,
		"upgrade1_cost": gm.upgrade1.get_cost(),
		"upgrade2_cost": gm.upgrade2.get_cost()
	}))
	file.close()

func load_game() -> void:
	var file = FileAccess.open("user://savedData/playerdata.txt", FileAccess.READ)
	if file == null:
		print("No save file found")
		return
	var data = JSON.parse_string(file.get_line())
	if data == null:
		print("Failed to parse")
		return
	gm.coins = data.get("coins", 0.0)
	gm.coins_per_click = data.get("coins_per_click", 1.0)
	gm.auto_power = data.get("auto_power", 0.0)
	gm.upgrade_level = data.get("upgrade_level", 0)
	gm.requiredLevel_next_auto = data.get("requiredLevel_next_auto", 5)
	gm.upgrade1.set_data(data.get("upgrade1_cost", 10.0), 0)
	gm.upgrade2.set_data(data.get("upgrade2_cost", 500.0), gm.requiredLevel_next_auto)

	file.close() 
