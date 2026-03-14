class_name Upgrades

extends Resource

var _cost:float
var _required_level:int

func set_data(cost:float, required_level:int):
	_cost = cost
	_required_level = required_level
	
func get_cost() -> float:
	return _cost

func get_required_level() -> int:
	return _required_level

func check_cost(coins:float):
	return coins>=_cost

func check_levels(player_level:int):
	return player_level>=_required_level

func _apply(coins:float,player_level:int):
	if check_cost(coins) and check_levels(player_level):
		coins -=_cost
	else:
		print("not enough money")
		
	return coins
	
