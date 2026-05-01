extends Control


# Called when the node enters the scene tree for the first time.
func _ready():
	OnlineMatch.connect("matchmaker_matched", Callable(self , "OnMatchFound"))
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

func OnMatchFound(players):
	print(players)
	self.hide()
	pass
	
	
func _on_knopf_match_making_button_down():
	$"KnopfMatchMaking".hide()
	if not Online.is_nakama_socket_connected():
		await(Online.connect_nakama_socket())
		print("Socket_connected")
	print("Suche nach Server....")
	$Text.text = "Suche..."
	var data = {
		min_count = 2
	}
	print("Hier ist der Nakama Socket vor der Suche:")
	print(Online.nakama_socket)
	OnlineMatch.start_matchmaking(Online.nakama_socket, data)
	pass # Replace with function body.
