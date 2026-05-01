extends Control

var bereit
var NutzerName
# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass
	
func setBereit(bereittext):
	$Bereit.text = bereittext
	bereit = bereittext
	pass

func setNutzerName(Name):
	$Nutzername.text = Name
	NutzerName = Name
