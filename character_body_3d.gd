extends CharacterBody3D
var zivoty = 3
var spawnPoint = null

@export var speed: float = 2.5


func _ready() -> void:
	zivoty = 3
	$"../../../Label2".text = str(zivoty)
	$"../../../gameover".visible = false

func _physics_process(_delta: float) -> void:
	var input_dir := Vector2.ZERO

	# WASD
	if Input.is_key_pressed(KEY_A):
		input_dir.x -= 0.1
		$Male_Ranger/AnimationPlayer.play("PlayerAnimations/Walk")
	elif Input.is_key_pressed(KEY_D):
		input_dir.x += 0.1
		$Male_Ranger/AnimationPlayer.play("PlayerAnimations/Walk")
	elif Input.is_key_pressed(KEY_W):
		input_dir.y -= 0.1
		$Male_Ranger/AnimationPlayer.play("PlayerAnimations/Walk")
	elif Input.is_key_pressed(KEY_S):
		input_dir.y += 0.1
	else:
		$Male_Ranger/AnimationPlayer.play("PlayerAnimations/Idle")
		
	if Input.is_key_pressed(KEY_ESCAPE):
		get_tree().quit()
	
	input_dir = input_dir.normalized()

	# Movement relative to the character's rotation
	var direction := global_transform.basis * Vector3(
		input_dir.x, 0.0, input_dir.y
	)

	# Reverse direction to match your character model
	direction = -direction
	direction.y = 0.0
	direction = direction.normalized()

	if input_dir != Vector2.ZERO:
		velocity.x = direction.x * speed
		velocity.z = direction.z * speed
	else:
		velocity.x = move_toward(velocity.x, 0.0, speed)
		velocity.z = move_toward(velocity.z, 0.0, speed)

	# No gravity
	velocity.y = 0.0

	move_and_slide()
	
func uber_zivot():
	if zivoty != 1:
		zivoty = zivoty - 1
		$"../../../Label2".text = str(zivoty)
	else:
		zivoty = zivoty - 1
		$"../../../Label2".text = str(zivoty)
		$"../../../gameover".visible = true
		zivoty = 3
		$"../../../Label2".text = str(zivoty)
		await get_tree().create_timer(3).timeout
		$"../../../gameover".visible = false

func set_spawn(new_spawn: Node3D):
	spawnPoint = new_spawn
	
func move_to_spawn_point():
	global_position = spawnPoint.global_position
	
