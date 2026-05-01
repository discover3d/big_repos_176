extends Node2D

var username
var registrierungszene
var ticker = 0
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	registrierungszene = preload("res://Menüs/Szenen/registrierung.tscn").instantiate()
	$Passwort.set_secret(false)
	print("Ready Funktion ausgeführt")
	pass # Replace with function body.
	
	#Diese wunderschöne Funktion gibt den eingegebenen Nutzernamen zurück
func getUsername():
	print("Jou die Funktion getUsername wird ausgeführt")
	print("Hier ist der Username:")
	username = "Emil"
	return username

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.keycode == KEY_ESCAPE:
			get_node("/root/Hauptmenü").show()
			get_parent().remove_child(self)

func _on_einlogen_button_down() -> void:
	username = $Nutzername.text.strip_edges()
	var passwort = $Passwort.text.strip_edges()
	var email = ""
	var sitzung = await(Online.get_nakama_client().authenticate_email_async(email, passwort , username , false , null))
	if sitzung.is_exception():
		print("Ein Fehler ist aufgetreten:")
		print("Nutzername oder Passwort falsch")
		$Fehlermeldung.text = "Ein Fehler ist aufgetreten:
		Nutzername oder Passwort falsch"
		print(Online.nakama_session)
	else:
		get_node("/root/Hauptmenü").show()
		get_parent().remove_child(self)
		#self.hide()
		Online.nakama_session = sitzung
	pass # Replace with function body.


func _on_debug_knopf_button_down() -> void:
	username = "Emil1234"
	var passwort = "Emil1234"
	var email = "Emil@gmail.com"
	var sitzung = await(Online.get_nakama_client().authenticate_email_async(email, passwort , null , false , null))
	if sitzung.is_exception():
		print("Ein Fehler ist aufgetreten:")
		print("Nutzername oder Passwort falsch")
	else:
		Online.nakama_session = sitzung
		print("Hier der Nutzername:")
		print(sitzung.username)
		get_node("/root/Hauptmenü").show()
		get_parent().remove_child(self)
		#self.hide()
	pass # Replace with function body.


func _on_weiterleiten_registrieren_button_down() -> void:
	get_node("/root").add_child(registrierungszene)
	get_parent().remove_child(self)
	pass # Replace with function body.


func _on_passwort_sichtbarkeit_knopf_button_down() -> void:
	print(ticker)
	if ticker == 0:
		$Passwort.set_secret(true)
		$Passwort.set_secret(false)
		print ("Ja, du kommst hier rein")
		ticker = 1
	if ticker == 1:
		$Passwort.secret = true
		ticker = 0
	pass # Replace with function body.
