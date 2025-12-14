# *************************************************
# godot3-AOW-game by INhumanity_arts
# Released under MIT License
# *************************************************
# Customize Leader UI
# 
# 
# 
#
# To Do:
# (1) set race options
# (2) set ui transition between steps 1 -4 Ui
# (3) connect scene to main scene
# (4) Customize ui to fit inside mobile screen
# *************************************************

extends Control

onready var overworld : PackedScene = load("res://main.tscn")
onready var anims : AnimationPlayer = $AnimationPlayer

func _on_startButton_pressed():
	# play the opening animation loop
	anims.play("OPENING")
	



func startGame():
	# starts the main game loop my changing the scene to the overworld scene
	get_tree().change_scene_to(overworld)
