extends Node
# Features :
# (1) simulates the games combat
# (2) Uses sprite and image data from singletons Combat database and Skill database plus presaved .tres resources for the game database


class_name Combat

signal register_combat(combat_node) #node
signal turn_advanced(combatant) #dictionary
signal combatant_added(combatant) #dictionary
signal combatant_died(combatant) #dictionary
signal update_turn_queue(combatants, turn_queue) #array, #array
signal update_information(text) # string
signal update_combatants(combatants) #array
signal combat_finished()

var combatants = []

enum Group { PLAYERS, ENEMIES}
enum UnitClass {Melee, Ranged, Magic}
var groups = [[],[]] # [] [] is the player and enemy

var current_combatant = 0
var turn = 0
var turn_queue = []

var game_ui : Control
var controller #: CController

var skills_lists = [
	["attack_melee"], #Melee
	["attack_melee", "attack_ranged"], #Ranged
	["attack_melee", "basic_magic"] #Magic
]

func ready():
	emit_signal("register_combat", self)
	randomize()
	
	# Add players


func add_combatant(combatant: Dictionary, side : int, position : Vector2):
	# loads combatant data & data structure from the combatant singleton which contains 
	# preconfigured .tres resource files with definitions in CombatantDefinition.gd and SkillDefinition.gd
	
	combatant["position"] = position
	combatant["side"] = side
	combatants.append(combatant)
	groups[side].append(combatants.size() - 1)
	
	var new_combatant_sprite = Sprite.new()
	new_combatant_sprite.texture = combatant.sprite
	
	$"../Tilemap"
