extends C2_ER_State
class_name C2_ER_StateIdle

# -- LIFE CYCLES --
func _enter() -> void:
	character.animated_sprite.play("idle")
	return

func _update(_delta: float) -> void:
	# -- TRANSITION LOGIC --
	var has_zombie_nearby: bool = !character.zombies_nearby.is_empty()
	if has_zombie_nearby:
		state_machine.change_state(C2_ER_StateRun.new())
		pass 
	return
