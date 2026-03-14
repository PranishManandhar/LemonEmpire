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

var uimanage:uimanager
var savemanage:saveloadmanager

func get_ui_data() -> Dictionary:
	return {
		"coins": coins,
		"coins_per_click": coins_per_click,
		"auto_power": auto_power,
		"upgrade_level": upgrade_level,
		"requiredLevel_next_auto": requiredLevel_next_auto,
		"upgrade1_cost": upgrade1.get_cost(),
		"upgrade2_cost": upgrade2.get_cost(),
		"upgrade2_disabled": not upgrade2.check_levels(upgrade_level)
	}

func _ready():
	uimanage = get_tree().get_first_node_in_group("gameui") as uimanager
	savemanage = get_tree().get_first_node_in_group("saveloadsignal") as saveloadmanager
	uimanage.setup(self)
	savemanage.setup(self)
	
	
	upgrade1.set_data(10.0, 0)
	upgrade2.set_data(500.0, 5)

	auto_timer = Timer.new()
	auto_timer.wait_time = 1.0
	auto_timer.timeout.connect(_on_auto_tick)
	add_child(auto_timer)
	auto_timer.start()

	savemanage.load_game() 
	uimanage.update_ui(get_ui_data())
	

func _on_click_button_pressed() -> void:
	coins += coins_per_click
	uimanage.update_ui(get_ui_data())

func _on_auto_tick():
	coins += auto_power
	uimanage.update_ui(get_ui_data())
	

func _on_upgrade_1_pressed() -> void:
	if upgrade1.check_cost(coins):
		coins = upgrade1._apply(coins, upgrade_level)
		upgrade_level += 1
		coins_per_click *= 1.5
		upgrade1.set_data(10.0 * pow(1.5, upgrade_level), 0)
		uimanage.update_ui(get_ui_data())
		
func _on_upgrade_2_pressed() -> void:
	if upgrade2.check_cost(coins) and upgrade2.check_levels(upgrade_level):
		coins = upgrade2._apply(coins, upgrade_level)
		auto_power += 10.0
		requiredLevel_next_auto = upgrade_level + 5 #this still has logic error
		upgrade2.set_data(200, requiredLevel_next_auto)
		uimanage.update_ui(get_ui_data())
