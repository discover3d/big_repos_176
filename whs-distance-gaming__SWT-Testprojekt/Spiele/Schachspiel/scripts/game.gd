extends Node3D
var schach
var Hauptmenü
var LoginSzene
func _ready() -> void:
	pass
	
func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		if event.keycode == KEY_R:
			schach = preload("res://Spiele/Schachspiel/scenes/game.tscn").instantiate()
			get_tree().root.add_child(schach)
			get_parent().remove_child(self)
	if event is InputEventKey:
		if event.keycode == KEY_ESCAPE:
			print("Jou der ESC Knopf funktioniert")
			Hauptmenü = preload("res://Menüs/Szenen/hauptmenü.tscn").instantiate()
			LoginSzene = preload("res://Menüs/Szenen/login.tscn")
			get_node("/root/Hauptmenü").show()
			get_parent().remove_child(self)
