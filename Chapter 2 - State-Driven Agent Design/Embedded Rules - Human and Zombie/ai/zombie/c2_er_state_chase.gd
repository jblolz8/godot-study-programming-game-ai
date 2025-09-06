extends C2_ER_State
class_name C2_ER_StateChase

# -- LIFE CYCLES --
func _enter() -> void:
	character.animated_sprite.play("chase")
	return

func _update(_delta: float) -> void:
	# -- TRANSITION LOGIC -- Check if we should switch to a different state.
	if character.human_target == null:
		state_machine.change_state(C2_ER_StateWander.new())
		return
	
	# -- ACTION LOGIC --
	var direction = character.global_position.direction_to(character.human_target.global_position)
	_move_towards_human_target(direction)
	_set_sprite_flip(direction.x)
	return

# -- HELPERS --
# -- Navigation HELPERS --
func _set_sprite_flip(x_direction: float):
	character.animated_sprite.flip_h = x_direction > 0;
	return

func _move_towards_human_target(direction_towards_human: Vector2):
	character.velocity = direction_towards_human * character.chase_speed
	character.move_and_slide()
	return
