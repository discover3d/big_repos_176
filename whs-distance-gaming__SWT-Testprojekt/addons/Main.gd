extends Node2D

func _get_custom_rpc_methods():
	return[
		"nutzerIstBereit"
	]
# Called when the node enters the scene tree for the first time.
func _ready():
	$Control/Ready.connect("NutzerBereit" ,Callable(self, "nutzerBereit"))
	pass # Replace with function body.

func nutzerBereit():
	OnlineMatch.custom_rpc_sync(self, "nutzerIstBereit", [OnlineMatch.get_my_session_id()])
	pass

func nutzerIstBereit(id):
	print(id)
	print("Ey yo Bruder WG?")
	$Control/Ready/VBoxContainer/Bereitbildschirm/Bereit.text = "Bereit"
	$Control/Ready/Test.text = "Ey yo Bruder WG?" + id
	pass
	
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
