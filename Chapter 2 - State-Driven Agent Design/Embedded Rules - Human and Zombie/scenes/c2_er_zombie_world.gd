extends Node2D

var human = preload("res://Chapter 2 - State-Driven Agent Design/Embedded Rules - Human and Zombie/characters/c2_er_human.tscn")
var zombie = preload("res://Chapter 2 - State-Driven Agent Design/Embedded Rules - Human and Zombie/characters/c2_er_zombie.tscn")
var mouse_position: Vector2

func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		mouse_position = get_viewport().get_mouse_position()
		# Left Click: Spawn Zombie
		if event.button_index == MOUSE_BUTTON_LEFT and event.is_pressed():
			var new_zombie: CharacterBody2D = zombie.instantiate()
			new_zombie.global_position = mouse_position
			add_child(new_zombie)
			print("Spawned Zombie at: ", mouse_position)
		
		# Right Click: Spawn Human
		if event.button_index == MOUSE_BUTTON_RIGHT and event.is_pressed():
			var new_human: CharacterBody2D = human.instantiate()
			new_human.global_position = mouse_position
			add_child(new_human)
			print("Spawned Human at: ", mouse_position)
