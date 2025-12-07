# *************************************************
# godot3-AOW-game by INhumanity_arts
# Released under MIT License
# *************************************************
# Title Screen
# 
# The game's main title screen
# 
#
# To Do:
#(1) drawn menu button sprites
# (2) implment menu button scaling animation
# (3) design button ui in aseprite
# *************************************************


extends Control
onready var anim : AnimationPlayer = $AnimationPlayer
onready var CustomLeaderScene : PackedScene = load("res://CustomizeLeader.tscn")

# all UI buttons
onready var scenerioButton : TextureButton = $"%ScenerioButton"
onready var CampaignButton : TextureButton = $"%CampaignButton"
onready var HelpButton : TextureButton = $"%HelpButton"
onready var OptionsButton : TextureButton = $"%OptionsButton"
onready var QuitButton : TextureButton = $"%QuitButton"


onready var UI_buttons : Array = [scenerioButton, CampaignButton, HelpButton,QuitButton,OptionsButton]

func _ready():
	# play the title screen animation when available
	anim.play("SCROLL") # play the titlescreen scrolling animation
	
	print_debug(UI_buttons)
	
	# connect ui signals
	# to do:
	# (1) add audio and visual haptic feedback for button pressed
	#
	#
	
	#for i in UI_buttons:
	#	if is_instance_valid(i):
	#		i.connect("mouse_entered",self, "scale_up",[i])
	#		i.connect("mouse_exited",self,"scale_down", [i])
	#	
	#	#check is button signal is connected
	
	



func _on_ScenerioButton_pressed():
	# play sfx
	# change ui to customize leaader ui
	get_tree().change_scene_to(CustomLeaderScene)

# depreciated funtion
# usiing sprite drawing instead would optimize better
# hover animation
# (1) scales all ui buttons once the mouse hovers above the UI texture button element
#func scale_up(button : TextureButton):
#	print_debug("scaalling up")
#	button.set_size(Vector2(2,2))
#
#func scale_down(button : TextureButton):
#	
#	button.set_size(Vector2(1,1))



func _exit_tree():
	# delete all menu buttons
	for i in UI_buttons:
		i.queue_free()
	UI_buttons.clear()
