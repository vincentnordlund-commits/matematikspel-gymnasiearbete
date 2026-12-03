extends Control

@onready var fyra_mellan: TextureButton = $"Spel 1/Fyra_Mellan" ## Kopplar noden "TextureButton" som heter "Fyra_Mellan" till skriptet "start.gd" 
@onready var enheter_mellan: TextureButton = $"Spel 2/Enheter_Mellan" ## Kopplar noden "TextureButton" som heter "Enheter_Mellan" till skriptet "start.gd"

func _on_spel_1_pressed() -> void:	## Funktion som kallas när knappen "spel_1" klickas, om noden "fyra_mellan" är gömd så kommer "fyra_mellan" och "fyra_svår" att visas och om den visas kommer de gömmas
	if fyra_mellan.visible == false:
		$"Spel 1/Fyra_Mellan".show()
		$"Spel 1/Fyra_Svår".show()
	else:
		$"Spel 1/Fyra_Mellan".hide()
		$"Spel 1/Fyra_Svår".hide()

func _on_spel_2_pressed() -> void:	## Funktion som kallas när knappen "spel_2" klickas, om noden "enheter_mellan" är gömd så kommer "enheter_mellan" och "enheter_svår" att visas och om den visas kommer de gömmas
	if enheter_mellan.visible == false:
		$"Spel 2/Enheter_Mellan".show()
		$"Spel 2/Enheter_Svår".show()
	else:
		$"Spel 2/Enheter_Mellan".hide()
		$"Spel 2/Enheter_Svår".hide()




func _on_enheter_mellan_pressed() -> void:	## Funktion som kallas när knappen "enheter_mellan" klickas, då kommer programmet byta scen till "enheter_lätt" igenom filsökvägen
	get_tree().change_scene_to_file("res://Scenes/enheter_lätt.tscn")


func _on_fyra_mellan_pressed() -> void:	 ## Funktion som kallas när knappen "fyra_mellan" klickas, då kommer programmet byta scen till "de_fyra_räknesätten_lätt" igenom filsökvägen
	get_tree().change_scene_to_file("res://Scenes/de_fyra_räknesätten_lätt.tscn")
