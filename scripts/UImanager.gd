# UIManager.gd
class_name uimanager
extends Node

var gm: MainGame

func setup(gamemanager: MainGame) -> void:
	gm = gamemanager

func format_number(n: float) -> String:
	if n >= 1_000_000_000:
		return str(round(n / 1_000_000_000.0)) + "B"
	elif n >= 1_000_000:
		return str(round(n / 1_000_000.0)) + "M"
	elif n >= 1_000:
		return str(round(n / 1_000.0)) + "k"
	else:
		return str(round(n))

func update_ui(data: Dictionary) -> void:
	if gm.Coin_label:
		gm.Coin_label.text = str(data["coins"])
	if gm.button_text:
		gm.button_text.text = format_number(data["coins_per_click"]) + " coins"
	if gm.upgrade_cost_label:
		gm.upgrade_cost_label.text = "$" + format_number(data["upgrade1_cost"])
	if gm.level_label:
		gm.level_label.text = "Level: " + str(data["upgrade_level"])
	if gm.auto_power_label:
		gm.auto_power_label.text = "AutoPower:" + format_number(data["auto_power"])
	if gm.nextAutoLevelLabel:
		gm.nextAutoLevelLabel.text = "Next upgrade at " + str(data["requiredLevel_next_auto"])
	gm.upgrade2_button.disabled = data["upgrade2_disabled"]
