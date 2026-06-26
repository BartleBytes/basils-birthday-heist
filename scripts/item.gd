extends Area2D

@export var item_name := "Birthday Card"

var picked_up := false
var holder = null

func pick_up(player):
	print("item picked up:", item_name)
	picked_up = true
	holder = player
	visible = false
	monitoring = false


func drop():
	print("item dropped:", item_name)
	picked_up = false
	visible = true
	monitoring = true

	if holder:
		global_position = holder.global_position + Vector2(40, 0)

	holder = null
