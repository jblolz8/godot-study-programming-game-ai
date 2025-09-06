class_name C2_ER_State
extends Node

# Reference to the Zombie or Human character that owns this state
var character: CharacterBody2D
# Reference to the parent state machine
var state_machine: C2_ER_StateMachine

# This function runs once when we first enter the state.
func _enter() -> void:
	pass

# This function runs every physics frame. The core logic goes here.
func _update(_delta: float) -> void:
	pass

# This functions runs once when we exit the state. Good for cleanup.
func _exit() -> void:
	pass
