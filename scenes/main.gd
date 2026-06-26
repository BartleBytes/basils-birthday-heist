extends Node2D

@onready var checklist = $UI/Checklist
@onready var final_message = $UI/FinalMessage

var items_found := {
	"Birthday Card": false,
	"Romantasy Book": false,
	"Ghost Vinyl": false,
	"Plant Cutting": false,
	"Dog Treat": false
}

var game_complete := false

func _ready():
	final_message.visible = false
	update_checklist()

func collect_item(item_name):
	if items_found.has(item_name):
		items_found[item_name] = true
		print("Collected:", item_name)

	update_checklist()

func all_items_found():
	for found in items_found.values():
		if not found:
			return false
	return true

func try_complete_game():
	if all_items_found():
		game_complete = true
		final_message.visible = true
		final_message.text = "Happy Birthday ❤️\n\nBasil found all your surprises!\n\nLove, Dylan"
		checklist.text += "\n\nAll items delivered!"
	else:
		checklist.text += "\n\nFind everything before returning to the rug!"

func update_checklist():
	checklist.text = "Basil's Birthday Heist\n\n"

	for item_name in items_found.keys():
		var mark = "[x]" if items_found[item_name] else "[ ]"
		checklist.text += mark + " " + item_name + "\n"

	checklist.text += "\nBring everything back to the rug."
