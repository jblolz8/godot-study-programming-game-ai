extends C2_ER_State
class_name C2_ER_StateRun

@export var run_radius: float = 64.0

var run_target_position: Vector2

# -- LIFE CYCLES --
func _enter() -> void:
	character.animated_sprite.play("run")
	return

func _update(_delta: float) -> void:
	# -- TRANSITION LOGIC --
	if character.zombies_nearby.is_empty():
		state_machine.change_state(C2_ER_StateIdle.new())
		return
	
	# -- ACTION LOGIC --
	var flee_direction = _calculate_flee_direction_v2()
	_run_away_from_nearby_zombies(flee_direction)
	_set_sprite_facing_from(flee_direction)
	return

# -- HELPERS --
# -- Navigation HELPERS --
func _set_sprite_facing_from(direction: Vector2) -> void:
	character.animated_sprite.flip_h = direction.x > 0.0
	return

func _run_away_from_nearby_zombies(direction: Vector2) -> void:
	character.velocity = direction * character.run_speed
	character.move_and_slide()
	return

# Calculates the best direction to run from zombies.
func _calculate_flee_direction() -> Vector2:
	# If there are no zombies, return a zero vector.
	if character.zombies_nearby.is_empty(): return Vector2.ZERO

	# Get the average position of all threatening zombies.
	var average_zombie_position = Vector2.ZERO
	for zombie in character.zombies_nearby.values():
		average_zombie_position += zombie.global_position
	
	average_zombie_position /= character.zombies_nearby.size()

	# Calculate the direction vector FROM the average zombie position TO the human.
	# This is the direction of escape.
	var flee_vector = average_zombie_position.direction_to(character.global_position)
	
	return flee_vector.normalized()

# Improved flee direction with closest zombie having the biggest weight of danger.
func _calculate_flee_direction_v2() -> Vector2:
	# If there are no zombies, return a zero vector.
	if character.zombies_nearby.is_empty(): return Vector2.ZERO
	
	var threat_sum: Vector2 = Vector2.ZERO
	var weight_sum: float = 0.0
	
	# Calculate Thread Level from Each Nearby Zombie
	for zombie in character.zombies_nearby.values():
		var to_human: Vector2 = character.global_position - zombie.global_position
		var distance: float = max(to_human.length(), 1.0)
		 # Zombie that is closer to the human has a bigger weight.
		var weight: float = 1.0 / distance
		
		# Threat Direction, Weighted by Closeness of Threat
		threat_sum += to_human.normalized() * weight
		weight_sum += weight
	
	var weighted_average_threat_vector: Vector2 =  (threat_sum / max(weight_sum, 0.0001))
	return weighted_average_threat_vector.normalized()
