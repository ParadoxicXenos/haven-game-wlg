extends Node2D
@export var nextLevel: PackedScene
@export var respawn : Vector2

@onready var pathFollow = $Path2D/PathFollow2D
@onready var pathCam = $Path2D/PathFollow2D/Camera2D
@onready var playerCam = $Player/CharacterBody2D/Camera2D
var pathPos = 0
var hasFaded = false
var running = true

func _on_finish_new_level() -> void:
	get_tree().change_scene_to_packed(nextLevel)
	
func _ready() -> void:
	RenderingServer.global_shader_parameter_set("player_move_dir", Vector2(0, 0))
	pathFollow.progress_ratio = 1
	playerCam.enabled = false
	pathCam.enabled = true
	$Player/CharacterBody2D.set_physics_process(false)
	$Player/CharacterBody2D/AnimatedSprite2D.visible = false
	$Player/CharacterBody2D/arrow.visible = false
	
	$Path2D/PathFollow2D/Camera2D/ColorRect.modulate.a = 1.0
	var tween := create_tween()
	tween.tween_property($Path2D/PathFollow2D/Camera2D/ColorRect, "modulate:a", 0.0, 0.3)

func _process(_delta: float) -> void:
	pathFollow.progress_ratio = smoothstep(1, 0, pathPos)
	if pathCam.is_enabled() :
		pathCam.make_current()
	
	if (running) :
		hasFaded = false
		pathPos += 0.003
		if (Input.is_action_just_pressed("AlterIntro") || pathPos > 1.2) :
			running = false
	else :
		if (!hasFaded) :
			hasFaded = true
			var tweenIn := create_tween()
			tweenIn.tween_property($Path2D/PathFollow2D/Camera2D/ColorRect, "modulate:a", 1.0, 0.3)
			await tweenIn.finished
			
			$Path2D/PathFollow2D/Camera2D/ColorRect.modulate.a = 0.0
			$Player/CharacterBody2D.set_physics_process(true)
			$Player/CharacterBody2D/AnimatedSprite2D.visible = true
			$Player/CharacterBody2D/arrow.visible = true
			playerCam.enabled = true
			pathCam.enabled = false
		
		if Input.is_action_just_pressed("AlterIntro") :
			running = true
			pathPos = 0
			pathFollow.progress_ratio = 1
			playerCam.enabled = false
			pathCam.enabled = true
			$Player/CharacterBody2D.set_physics_process(false)
			$Player/CharacterBody2D/AnimatedSprite2D.visible = false
			$Player/CharacterBody2D/arrow.visible = false
			$Player/CharacterBody2D.global_position = respawn
			$Player/CharacterBody2D.velocity = Vector2(0, 0)
			RenderingServer.global_shader_parameter_set("player_move_dir", Vector2(0, 0))
			
			$Path2D/PathFollow2D/Camera2D/ColorRect.modulate.a = 1.0
			var tweenOut := create_tween()
			tweenOut.tween_property($Path2D/PathFollow2D/Camera2D/ColorRect, "modulate:a", 0.0, 0.3)
