extends Node2D
@export var nextLevel: PackedScene
@export var respawn : Vector2

@onready var pathFollow = $Path2D/PathFollow2D
@onready var pathCam = $Path2D/PathFollow2D/Camera2D
@onready var playerCam = $Player/CharacterBody2D/Camera2D
var pathPos = 0

func _on_finish_new_level() -> void:
	get_tree().change_scene_to_packed(nextLevel)
	
func _ready() -> void:
	pathFollow.progress_ratio = 1
	playerCam.enabled = false
	pathCam.enabled = true
	$Player/CharacterBody2D.set_physics_process(false)
	$Player/CharacterBody2D/AnimatedSprite2D.visible = false
	$Player/CharacterBody2D/arrow.visible = false

func _process(_delta: float) -> void:
	pathFollow.progress_ratio = smoothstep(1, 0, pathPos)
	if pathCam.is_enabled() :
		pathCam.make_current()
	
	if (pathPos < 1.2) :
		pathPos += 0.003
		if Input.is_action_just_pressed("AlterIntro") :
			pathPos = 1.5
	else :
		playerCam.enabled = true
		pathCam.enabled = false
		$Player/CharacterBody2D.set_physics_process(true)
		$Player/CharacterBody2D/AnimatedSprite2D.visible = true
		$Player/CharacterBody2D/arrow.visible = true
		if Input.is_action_just_pressed("AlterIntro") :
			pathPos = 0
			pathFollow.progress_ratio = 1
			playerCam.enabled = false
			pathCam.enabled = true
			$Player/CharacterBody2D.set_physics_process(false)
			$Player/CharacterBody2D/AnimatedSprite2D.visible = false
			$Player/CharacterBody2D/arrow.visible = false
