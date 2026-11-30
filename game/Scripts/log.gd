extends Node2D

var playerVelo : Vector2
var canLog = true
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_entry_entered(body: Node2D) -> void:
	if body is CharacterBody2D && canLog == true:
		playerVelo = body.velocity
		body.global_position = $exit/CollisionShape2D.global_position
		body.velocity = playerVelo * 1.2
		body.canSling = true
		body.velocity.y = -500
		canLog = false
		$ParticleR.initial_velocity_min = abs(body.velocity.x) / 6
		$ParticleR.initial_velocity_max = abs(body.velocity.x) / 5
		$ParticleR.emitting = true
		$Timer.start(0.3)


func _on_exit_entered(body: Node2D) -> void:
	if body is CharacterBody2D && canLog == true:
		var player_velo = body.velocity
		body.global_position = $entry/CollisionShape2D.global_position
		body.velocity = player_velo * 1.2
		body.canSling = true
		body.velocity.y = -500
		canLog = false
		$ParticleL.initial_velocity_min = abs(body.velocity.x) / 6
		$ParticleL.initial_velocity_max = abs(body.velocity.x) / 5
		$ParticleL.emitting = true
		$Timer.start(0.3)


func _on_timer_timeout() -> void:
	canLog = true
	$ParticleL.emitting = false
	$ParticleR.emitting = false
