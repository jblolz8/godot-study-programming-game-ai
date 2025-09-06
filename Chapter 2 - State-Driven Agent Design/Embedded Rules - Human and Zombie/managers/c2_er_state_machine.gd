class_name C2_ER_StateMachine
extends Node

var current_state: C2_ER_State

# -- LIFE CYCLES --
func _physics_process(_delta: float) -> void:
	if current_state:
		current_state._update(_delta)
	pass

func change_state(new_state_object: C2_ER_State) -> void:
	# Exit the old state and free it from memory
	if current_state:
		current_state._exit()
		current_state.queue_free()
	
	# Switch to the new state
	current_state = new_state_object

	
	# Update new state's awareness
	current_state.character = get_parent()
	current_state.state_machine = self

	# Add and start new state
	add_child(current_state)
	current_state._enter()
	return
