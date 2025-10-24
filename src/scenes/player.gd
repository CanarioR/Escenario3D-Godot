extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 4.5
var sens := 0.4
@onready var cam = $pivote
@onready var footstep_audio = $FootstepAudio

# Variables para control de pasos
var is_walking := false
var footstep_timer := 0.0
const FOOTSTEP_INTERVAL = 0.2 # Tiempo entre pasos en segundos

func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED

func _physics_process(delta: float) -> void:
	movimiento(delta)
	move_and_slide()
	handle_footsteps(delta)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		rotate_y(deg_to_rad(-event.relative.x * sens))
		cam.rotate_x(deg_to_rad(-event.relative.y * sens))
		cam.rotation.x = clamp(cam.rotation.x, deg_to_rad(-90), deg_to_rad(30))

func movimiento(delta:float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	var input_dir := Input.get_vector("a", "d", "w", "s")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
		is_walking = true
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
		is_walking = false

func handle_footsteps(delta: float) -> void:
	# Solo reproducir pasos si está en el suelo y caminando
	if is_on_floor() and is_walking:
		footstep_timer += delta
		
		# Reproducir sonido cada FOOTSTEP_INTERVAL segundos
		if footstep_timer >= FOOTSTEP_INTERVAL:
			play_footstep()
			footstep_timer = 0.0
	else:
		# Resetear el timer si no está caminando
		footstep_timer = 0.0

func play_footstep() -> void:
	# Solo reproducir si hay un audio asignado y no se está reproduciendo
	if footstep_audio and footstep_audio.stream and not footstep_audio.playing:
		# Variar ligeramente el pitch para más realismo
		footstep_audio.pitch_scale = randf_range(0.9, 1.1)
		footstep_audio.play()
		
