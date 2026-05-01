extends Node2D

var hover
var loginszene
var schach
var ticker = 0


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	loginszene = preload("res://Menüs/Szenen/login.tscn").instantiate()
	schach = preload("res://Spiele/Schachspiel/scenes/game.tscn").instantiate()
	hover = false
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
		if Online.nakama_session == null :
			$"Test".text = ""
		else:
			$"Test".text = "[color=White][font_size=40]Willkommen zurück, " + Online.nakama_session.username + "[/font_size]"
			ticker = 1
		if Online.nakama_session != null :
			$"LoginKnopf".hide()
			$"AbmeldenKnopf".show()
pass




func _on_button_mouse_entered() -> void:
	hover = true
	$"RichTextLabel".text = "Drücke bloß nicht diesen Knopf!!!1111elf"
	pass # Replace with function body.


func _on_button_mouse_exited() -> void:
	$"RichTextLabel".text = ""
	hover == false
	pass # Replace with function body.


func _on_button_2_button_down() -> void:
	get_tree().root.add_child(schach)
	self.hide()
	pass # Replace with function body.


func _on_login_knopf_button_down() -> void:
	print("es funktioniert")
	#self.hide()
	get_node("/root").add_child(loginszene)
	self.hide()
	pass # Replace with function body.
	pass # Replace with function body.


func _on_abmelden_knopf_button_down() -> void:
	Online.nakama_client = null
	Online.nakama_session = null
	$"LoginKnopf".show()
	$"AbmeldenKnopf".hide()
	print("Erfolgreich abgemeldet")
	pass # Replace with function body.
