extends Area2D
class_name Coin

# TODO: Add coin properties here
@export var gold_value: int = 10
@export var auto_pickup: bool = true
@export var coin_type: String = "copper"
# Hint: What information should each coin store?
# Look at HealthPotion's properties for inspiration

func _ready():
	var success = configure_coin_type()
	if success:
		print("Coin configured: " + str(coin_type) +" coin has " + str(gold_value) + " gold.")
	print("Coin created - adds " + str(gold_value) + " gold")
	# Connect the collision signal	
	body_entered.connect(_on_body_entered)
	# TODO: Fix this message
	# TODO: Connect the collision signal
	# Hint: Look at how HealthPotion connects its signal
	test_coin_type()
	
func _on_body_entered(body):
	# Check if it's the player
	if body is Player:
		print("Player found a coin!")
		
		if body.has_method("gold"):
			body.gold(gold_value)
			print("Player got " + str(gold_value) + " gold!")
			
			if auto_pickup:
				queue_free()
		else:
			print("Player doesn't have gold() method yet - coming in Lesson 2!")
	pass

func use_coin(player: Player) -> bool:
	if player.has_method("gold"):
		player.gold(gold_value)
		queue_free()
		return true
	return false

func configure_coin_type() -> bool:
	match coin_type:
		"copper":
			gold_value = 5
			return true
		"silver":
			gold_value = 25
			return true
		"gold":
			gold_value = 100
			return true
		_:
			print("Malformed coin type")
			return false
		pass

func test_coin_type() -> bool:
	match coin_type:
		"copper":
			print("Expected value: 5, actual value: " + str(gold_value))
			if gold_value == 5:
				return true
			else:
				return false
		"silver":
			print("Expected value: 25, actual value: " + str(gold_value))
			if gold_value == 25:
				return true
			else:
				return false
		"gold":
			print("Expected value: 100, actual value: " + str(gold_value))
			if gold_value == 100:
				return true
			else:
				return false
		_:
			return false
		pass
