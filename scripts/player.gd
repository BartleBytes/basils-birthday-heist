extends CharacterBody2D

@export var speed := 250.0

var nearby_item = null
var held_item = null

@onready var pickup_area = $PickupArea

func _ready():
	pickup_area.area_entered.connect(_on_pickup_area_entered)
	pickup_area.area_exited.connect(_on_pickup_area_exited)

func _physics_process(_delta):
	var direction := Input.get_vector(
		"move_left",
		"move_right",
		"move_up",
		"move_down"
	)

	velocity = direction * speed
	move_and_slide()

	#if held_item:
#		held_item.global_position = global_position + Vector2(0, -60)
	
	if Input.is_action_just_pressed("interact"):
		print("E pressed")
		interact()
	
	if Input.is_action_just_pressed("interact"):
		interact()

func interact():
	print("interact called")

	var items = pickup_area.get_overlapping_areas()

	for area in items:
		if area.has_method("pick_up") and not area.picked_up:
			print("picking up:", area.item_name)
			area.pick_up(self)
			get_tree().current_scene.collect_item(area.item_name)
			return

	print("no nearby item")

func _on_pickup_area_entered(area):
	print("Entered:", area.name)
	if area.is_in_group("pick_up"):
		nearby_item = area

func _on_pickup_area_exited(area):
	if area == nearby_item:
		nearby_item = null
