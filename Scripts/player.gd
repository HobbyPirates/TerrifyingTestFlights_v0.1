class_name Player
extends CharacterBody2D


const FLAP_FORCE_INC_STEP: int = 4000 
const FLAP_MAX_FORCE: int = 5000
const MAX_FALL_SPEED = 1200 

@onready var particles: GPUParticles2D = $particles
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var destructable_2D: Destructable2D = $Destructable2D
@onready var flap_sound: AudioStreamPlayer2D = $FlapSound
@onready var pick_up_gem: AudioStreamPlayer2D = $PickUpGem

#will need to onready audio variables later 

#region Variables

var flap_force: float = 0 : 
	set(f): 
		if f < 0 or f > FLAP_MAX_FORCE:
			return 
		flap_force = f
		
		
var flap_activated: bool = false: 
	set(a): 
		if a == flap_activated:
			return 
		flap_activated = a 
		particles.emitting = flap_activated
		if flap_activated:
			flap_sound.play()
			pass 
		else: 
			flap_force = 0 

var grounded: bool = false: 
	set(g):
		if g == grounded: 
			return
		grounded = g 
		if grounded: 
			#walk audio here 
			pass
		else: 
			#stop walk audio here
			pass 
			
#endregion

func _ready() -> void:
	GameManager.game_changed.connect(func(game:int):
		match game:
			GameManager.Game.NEW:
				reset()
	)
	destructable_2D.destroyed.connect(func(): GameManager.game = GameManager.Game.OVER)
	GameManager.property_list_changed.connect(_on_game_manager_property_changed)

func _unhandled_input(event: InputEvent) -> void:
	if GameManager.game != GameManager.Game.PLAYING:
		return 
	
	if event.is_action("fly"):
		flap_activated = Input.is_action_pressed("fly")
		animation_player.play("Run")
	

func _process(delta: float) -> void:
	if GameManager.game == GameManager.Game.OVER:
		return 
	if flap_activated: 
		flap_force += FLAP_FORCE_INC_STEP * delta


func _physics_process(delta: float) -> void:
	if GameManager.game == GameManager.Game.OVER:
		return 
	grounded = is_on_floor()
	
	if flap_activated:
		velocity.y = -flap_force
	if !flap_activated and not is_on_floor() and velocity.y < MAX_FALL_SPEED:
		velocity.y += get_gravity().y *delta
		
	move_and_slide()
	
func reset(): 
	velocity = Vector2.ZERO
	particles.restart()
	particles.emitting = false 
	flap_activated = false 
	position = Vector2(155, 550)
	animation_player.stop(true)

func _on_game_manager_property_changed(property: String, _old_value, _new_value):
	if property == "gems":
		pick_up_gem.play()
