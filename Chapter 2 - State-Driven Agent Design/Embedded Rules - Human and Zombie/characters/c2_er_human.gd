extends CharacterBody2D

var zombie = preload("res://Chapter 2 - State-Driven Agent Design/Embedded Rules - Human and Zombie/characters/c2_er_zombie.tscn")

# -- Variables --
const run_speed: float = 35
var zombies_nearby: Dictionary[int, CharacterBody2D] = {} 

# -- Node References --
@onready var state_machine: C2_ER_StateMachine = $StateMachine
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

# -- LIFE CYCLES --
func _ready() -> void:
	state_machine.change_state(C2_ER_StateIdle.new())
	return

# -- SIGNALS --
func _on_area_view_body_entered(body: Node2D) -> void: 
	if body.is_in_group("zombie"):
		_add_to_zombies_nearby(body)
	return

func _on_area_view_body_exited(body: Node2D) -> void:
	if body.is_in_group("zombie"):
		_remove_from_zombies_nearby(body)
	return

func _on_infection_detector_body_entered(body: Node2D) -> void:
	if body.is_in_group("zombie"):
		call_deferred("_turn_infected")
	return

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
	return

# -- HELPERS -- 
func _add_to_zombies_nearby(body: Node2D) -> void:
	if !is_instance_valid(body): return
	var zombie_id: int = body.get_instance_id()
	zombies_nearby[zombie_id] = body 
	return

func _remove_from_zombies_nearby(body: Node2D) -> void: 
	var zombie_id = body.get_instance_id()
	if zombies_nearby.has(zombie_id):
		zombies_nearby.erase(zombie_id)
	return

func _turn_infected() -> void:
	var new_zombie = zombie.instantiate()
	new_zombie.global_position = global_position
	get_parent().add_child(new_zombie)
	queue_free()
	return
