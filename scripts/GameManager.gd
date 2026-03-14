class_name MainGame

extends Control
@export var Coin_button: Button
@export var Coin_label: Label
@export var button_text: Label
@export var upgrade_cost_label: Label
@export var upgrade2_button: Button
@export var level_label: Label
@export var auto_power_label:Label
@export var nextAutoLevelLabel:Label

var coins: float = 0.0
var coins_per_click: float = 1.0
var auto_power: float = 0.0
var upgrade_level: int = 0
var auto_timer: Timer
var upgrade1: Upgrades = Upgrades.new()
var upgrade2: Upgrades = Upgrades.new()
var requiredLevel_next_auto: int = 5

func _ready():
	upgrade1.set_data(10.0, 0)
	upgrade2.set_data(500.0, 5)

	auto_timer = Timer.new()
	auto_timer.wait_time = 1.0
	auto_timer.timeout.connect(_on_auto_tick)
	add_child(auto_timer)
	auto_timer.start()

	load_game()  # handles missing file gracefully already
	update_ui()
	

func _on_click_button_pressed() -> void:
	coins += coins_per_click
	update_ui()

func _on_auto_tick():
	coins += auto_power
	update_ui()
	
func format_number(n: float) -> String:
	if n >= 1_000_000_000:
		return str(round(n / 1_000_000_000.0)) + "B"
	elif n >= 1_000_000:
		return str(round(n / 1_000_000.0)) + "M"
	elif n >= 1_000:
		return str(round(n / 1_000.0)) + "k"
	else:
		return str(round(n))

func update_ui():
	if Coin_label:
		Coin_label.text = str(coins)
	if button_text:
		button_text.text = format_number(coins_per_click) + " coins"
	if upgrade_cost_label:
		upgrade_cost_label.text = "$" + format_number(upgrade1.get_cost())
	if level_label:
		level_label.text = "Level: " + str(upgrade_level)
	if auto_power_label:
		auto_power_label.text = "AutoPower:" + format_number(auto_power)
	if nextAutoLevelLabel:
		nextAutoLevelLabel.text = "Next upgrade at " + str(requiredLevel_next_auto)
	upgrade2_button.disabled = not upgrade2.check_levels(upgrade_level)

func _on_upgrade_1_pressed() -> void:
	if upgrade1.check_cost(coins):
		coins = upgrade1._apply(coins, upgrade_level)
		upgrade_level += 1
		coins_per_click *= 1.5
		upgrade1.set_data(10.0 * pow(1.5, upgrade_level), 0)
		update_ui()
		
func _on_upgrade_2_pressed() -> void:
	if upgrade2.check_cost(coins) and upgrade2.check_levels(upgrade_level):
		coins = upgrade2._apply(coins, upgrade_level)
		auto_power += 10.0
		requiredLevel_next_auto = upgrade_level + 5 #this still has logic error
		upgrade2.set_data(200, requiredLevel_next_auto)
		update_ui()

func save_game() -> void:
	DirAccess.make_dir_absolute("user://savedData")
	var file = FileAccess.open("user://savedData/playerdata.txt", FileAccess.WRITE)
	if file == null:
		print("Failed to save")
		return
	file.store_line(JSON.stringify({
		"coins": coins,
		"coins_per_click": coins_per_click,
		"auto_power": auto_power,
		"upgrade_level": upgrade_level,
		"requiredLevel_next_auto": requiredLevel_next_auto,
		"upgrade1_cost": upgrade1.get_cost(),
		"upgrade2_cost": upgrade2.get_cost()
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
	coins = data.get("coins", 0.0)
	coins_per_click = data.get("coins_per_click", 1.0)
	auto_power = data.get("auto_power", 0.0)
	upgrade_level = data.get("upgrade_level", 0)
	requiredLevel_next_auto = data.get("requiredLevel_next_auto", 5)
	upgrade1.set_data(data.get("upgrade1_cost", 10.0), 0)
	upgrade2.set_data(data.get("upgrade2_cost", 500.0), requiredLevel_next_auto)

	file.close() 
	
