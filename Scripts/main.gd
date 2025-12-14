# *************************************************
# godot3-Dystopia-game by INhumanity_arts
# Released under MIT License
# *************************************************
# Overworld Map
# 
# 
# 
#
# To Do:
# (1) implement camera movement
# (2) implement character movement
# (3) implement overworld ui
# (4) implement enemy ai
# (5) implement 3d close range battles
# (6) port controls from godot 4 tactical strategy implementation
# *************************************************
extends Node2D

class_name CController

signal movement_changed(movement)
signal finished_move


var controlled_node : Node2D
var combat
var tile_map : TileMap

var movement = 3 setget set_movement, get_movement 
var _astargrid = AStar2D

var player_turn = true
var _attack_target_position
var _blocked_target_position
var _skill_selected = false


var _occupied_spaces = []

var _blocking_spaces = [
	[],#Ground
	[],#Flying
	[]#Mounted
]

func _unhandled_input(event):
	if player_turn == false:
		return
	pass
	
	if event is InputEventMouseButton:
		if event.button_index == BUTTON_LEFT:
			if event.is_released() :
				
				if _skill_selected == true:
					var mouse_position = get_global_mouse_position()
					var mouse_position_i = tile_map.world_to_map(mouse_position)
					var comb = get_combatant_at_position(mouse_position_i)
			
	


func _ready():
	tile_map = get_node("/root/OverworldMap/TileMap")
	
	# configure the navigation mesh
	# to do: 
	# (1) rewrite mesh configuration in godot 3d
	#_astargrid.region = Rect2(0,0,36,21)
	#_astargrid.cell_size = Vector2(32,32)
	#_astargrid.offset = Vector2(16,16)
	#_astargrid.default_compute_heuristic = AStar2D.HEURISTIC_MANHATTAN
	#_astargrid.diagonal_mode = AStar2D.DIAGONAL_MODE_NEVER
	#_astargrid.update()




# movement set / get function
func set_movement(value : int):
	movement = value
	emit_signal("movement_changed", movement)

func get_movement():
	return movement


func get_combatant_at_position(target_position: Vector2):
	for comb in combat.combatants:
		if comb.position == target_position and comb.alive:
			return comb
	return null

