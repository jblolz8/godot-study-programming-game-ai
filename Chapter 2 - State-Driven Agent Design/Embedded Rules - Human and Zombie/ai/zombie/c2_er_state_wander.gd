extends C2_ER_State
class_name C2_ER_StateWander

@export var wander_radius: float = 128.0

var wander_target_position: Vector2
var wander_timer: Timer
var wander_timer_min_duration: float = 2.0
var wander_timer_max_duration: float = 5.0

# -- LIFE CYCLES --
func _enter() -> void:
	character.animated_sprite.play("wander")
	_create_and_start_new_timer()
	_pick_new_wander_target()
	return

func _update(_delta: float) -> void:
	# -- TRANSITION LOGIC -- 
	var has_human_target: bool = character.human_target != null
	if has_human_target:
		state_machine.change_state(C2_ER_StateChase.new())
		return
	
	# -- ACTION LOGIC --
	_move_toward_wander_target()
	var has_reached_wander_target: bool = character.global_position.distance_to(wander_target_position) < 1
	if has_reached_wander_target:
		_pick_new_wander_target()
	return

func _exit() -> void:
	wander_timer.queue_free()
	return

# -- HELPERS --
# -- Timer HELPERS --
func _create_and_start_new_timer():
	wander_timer = Timer.new()
	add_child(wander_timer)
	wander_timer.timeout.connect(_on_wander_timer_timeout)
	wander_timer.wait_time = randf_range(wander_timer_min_duration, wander_timer_max_duration)
	wander_timer.start()
	return

func _on_wander_timer_timeout():
	_pick_new_wander_target()
	wander_timer.wait_time = randf_range(wander_timer_min_duration, wander_timer_max_duration)
	return

func _pick_new_wander_target():
	var random_direction = Vector2(randf_range(-1, 1), randf_range(-1, 1)).normalized()
	wander_target_position = character.global_position + random_direction * wander_radius
	_set_sprite_flip(random_direction.x)
	return
# -- Navigation HELPERS --
func _set_sprite_flip(x_direction: float):
	character.animated_sprite.flip_h = x_direction > 0;
	return

func _move_toward_wander_target():
	var direction = character.global_position.direction_to(wander_target_position)
	character.velocity = direction * character.wander_speed
	character.move_and_slide()
	return
