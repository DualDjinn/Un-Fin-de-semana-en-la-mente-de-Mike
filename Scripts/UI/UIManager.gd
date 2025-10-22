extends CanvasLayer

func _ready():
	Player.gained_coins.connect(update_coin_display)

func update_coin_display(gained_coins):
	$CoinDisplay.text = str(Player.coins)
	
