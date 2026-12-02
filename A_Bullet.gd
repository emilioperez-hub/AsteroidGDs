@abstract class_name ABullet extends RigidBody2D

@export_subgroup("Bullet Base")
@export_range(0,5) var life_time : float = 1.5
@export_range(500,1000) var speed : float = 650
var _audio_player : AudioStreamPlayer2D
func _ready() -> void:
	body_entered.connect(handle_asteroid_damage)
	contact_monitor = true
	max_contacts_reported = 1
	for child in get_children():
		if child is AudioStreamPlayer2D:
			_audio_player = child
	_audio_player.play()
	pass
# Called when the node enters the scene tree for the first time.

@abstract func on_asteroid_collision(asteroid : A_Asteroid)
func handle_asteroid_damage(other : RigidBody2D) -> void:
	if !(other is A_Asteroid): return
	(other as A_Asteroid).take_dmg()
	on_asteroid_collision(other as A_Asteroid)
	pass

func _physics_process(delta: float) -> void:
	if (linear_velocity.length() != speed) : linear_velocity = linear_velocity.normalized() * speed
	
	life_time -= delta
	if life_time <= 0: queue_free() 
	pass

func shoot(dir:Vector2):
	linear_velocity = dir.normalized() * speed
	pass
