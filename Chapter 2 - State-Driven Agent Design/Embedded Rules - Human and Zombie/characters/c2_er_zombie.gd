extends CharacterBody2D

# -- Variables --
var wander_speed: float = 15
var chase_speed: float = 35
var human_target: CharacterBody2D = null

# -- Node References --
@onready var state_machine: C2_ER_StateMachine = $StateMachine
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D

# -- LIFE CYCLE --
func _ready() -> void:
	state_machine.change_state(C2_ER_StateWander.new())
	return

# -- SIGNALS --
func _on_area_view_body_entered(body: Node2D) -> void:
	if body.is_in_group("human") and not human_target:
		_assign_human_target(body)
	return

func _on_area_view_body_exited(body: Node2D) -> void:
	if body.is_in_group("human") and human_target:
		var same_human_target = body.get_instance_id() == human_target.get_instance_id()
		if same_human_target:
			_remove_human_target()
	return

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
	return

# -- HELPERS --
func _assign_human_target(human: Node2D) -> void:
	human_target = human
	return

func _remove_human_target() -> void:
	human_target = null
	return
