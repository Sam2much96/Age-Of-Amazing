extends Resource

# Custom sprite resource for defining player characteristics
# used for creating custom .tres resource files to be used by the global combat database singleton

class_name CombatantDefinition

export (String) var name = ""

# Enums
export(int, "Melee", "Ranged", "Magic") var class_t = 0
export(int, "Ground", "Flying", "Mounted") var class_m = 0

# Stats
export(int, 1, 999) var max_hp = 1
export(int, 1, 999) var movement = 3
export(int, 1, 999) var initiative = 1

# Visual
export(Texture) var icon
export(Texture) var map_sprite

# Skills
export(Array) var skills = []
