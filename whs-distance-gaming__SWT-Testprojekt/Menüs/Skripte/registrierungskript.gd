extends Node2D

var loginszene
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	loginszene = preload("res://Menüs/Szenen/login.tscn").instantiate()
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	
func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.keycode == KEY_ESCAPE:
			get_node("/root/Hauptmenü").show()
			get_parent().remove_child(self)


func _on_registrieren_knopf_button_down() -> void:
	var username = $Nutzername.text.strip_edges()
	var passwort = $Passwort.text.strip_edges()
	var email =    $Email.text.strip_edges()
	if $Passwort.text.strip_edges() == $"PasswortBestätigen".text.strip_edges():
		var sitzung = await(Online.get_nakama_client().authenticate_email_async(email, passwort , username , false , null))
		if sitzung.is_exception():
			print("Ein Fehler ist aufgetreten:")
			print(sitzung.get_exception().message)
		else:
			get_parent().remove_child(self)
			#self.hide()
			Online.nakama_session = sitzung
	else:
		$Fehleranzeige.text = "Fehler : Passwörter stimmen nicht überein!!!!!1111elf"
		print("Passwörter stimmen nicht überein!!!!11111elf")
pass # Replace with function body.
