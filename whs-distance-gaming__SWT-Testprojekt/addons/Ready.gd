extends Control

var Bereitbildschirm = preload("res://Bereitbildschirm.tscn")
signal NutzerBereit
# Called when the node enters the scene tree for the first time.
func _ready():
	OnlineMatch.connect("player_joined", Callable(self, "PlayerJoined"))
	OnlineMatch.connect("player_left", Callable(self, "PlayerLeft"))
	OnlineMatch.connect("player_status_changed", Callable(self, "PlayerStatusChanged"))
	OnlineMatch.connect("match_ready", Callable(self, "MatchReady"))
	OnlineMatch.connect("match_not_ready", Callable(self, "MatchNotReady"))
	OnlineMatch.connect("matchmaker_matched", Callable(self, "AddPlayers"))
	pass # Replace with function body.

func AddPlayers(players):
	for id in players:
		var status = Bereitbildschirm.instantiate()
		$VBoxContainer.add_child(status)
		status.setNutzerName(players[id]["username"])
	pass
	
func PlayerJoined(player):
	pass
	
func PlayerLeft(player):
	pass
	
func PlayerStatusChanged(player, status):
	pass
	
func PlayerMatchReady(player):
	pass
	
func PlayerNotReady(player):
	pass
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func _on_bereit_nein_button_down():
		$BistDuBereit.text = "Ich frage nicht noch einmal!
Bist du bereit?"
		$BereitNein.hide()


func _on_bereit_ja_button_down():
	emit_signal("NutzerBereit")
	pass # Replace with function body.
