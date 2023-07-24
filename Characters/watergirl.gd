extends CharacterBody2D

signal hp_changed(new_hp)

const MAX_SPEED = 100.0
const ACCELERATION = 800.0
const FRICTION = 1000.0
const JUMP_VELOCITY = -300.0

# Get the gravity from the project settings to be synced with RigidBody nodes.
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var i_frames = 30
var hp = 3

@onready var animated_sprite_2d = $AnimatedSprite2D

func _ready():
	connect("hp_changed", get_parent().get_node("UI/WaterGirlHP").on_player_hp_changed)
	emit_signal("hp_changed", hp)

func _physics_process(delta):
	apply_gravity(delta)
	handle_jump()
	var direction = Input.get_axis("wg_left", "wg_right")
	handle_movement(direction, delta)
	update_animations(direction)
	update_i_frames()
	move_and_slide()
	
func apply_gravity(delta):
	if not is_on_floor():
		velocity.y += gravity * delta

func handle_jump():
	if is_on_floor():
		if Input.is_action_just_pressed("wg_jump"):
			velocity.y = JUMP_VELOCITY
	else: 
		if Input.is_action_just_released("wg_jump") and velocity.y < JUMP_VELOCITY / 2:
			velocity.y = JUMP_VELOCITY / 2
			
func handle_movement(direction, delta):
	if direction != 0:
		velocity.x = move_toward(velocity.x, MAX_SPEED * direction, ACCELERATION * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, FRICTION * delta)

func update_animations(direction):
	if direction != 0:
		if direction < 0:
			animated_sprite_2d.flip_h = true
		else:
			animated_sprite_2d.flip_h = false
		animated_sprite_2d.play("move")
	else:
		animated_sprite_2d.play("idle")

func update_i_frames():
	if i_frames > 0:
		i_frames = i_frames - 1

func take_damage(dmg):
	if i_frames == 0:
		set_hp(hp - dmg)
		i_frames = 30

func set_hp(new_hp):
	hp = new_hp
	emit_signal("hp_changed", new_hp)
	if hp <= 0:
		die()
	
func die():
	queue_free()

func _on_hazard_detector_do_damage():
	take_damage(1)
