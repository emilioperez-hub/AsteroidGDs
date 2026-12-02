@abstract class_name A_Asteroid extends RigidBody2D

@export_range (0 ,500) var reward : int = 10
@export_range(20,300) var min_speed : float = 120
@export_range(20,300) var max_speed : float = 200
var on_dmg_tkn_signal :Signal

func _ready() -> void:
	body_entered.connect(damage_ship)
	add_to_group("Enemies")
	
	gravity_scale = 0
	linear_damp_mode = RigidBody2D.DAMP_MODE_REPLACE
	linear_damp = 0
	angular_damp = RigidBody2D.DAMP_MODE_REPLACE
	angular_damp = 0
	var AsteroidDir = Vector2.RIGHT.rotated(randf() * TAU)
	linear_velocity = AsteroidDir * randf_range(min_speed, max_speed)
	angular_velocity = randf_range(-1, 1)
	pass

func _physics_process(delta: float) -> void:
	pass
func damage_ship(other:RigidBody2D) -> void:
	if !(other is Ship): return
	(other as Ship)._take_dmg()
	pass

func take_dmg() -> void:
	GameManager.score += 10
	on_dmg_tkn()
	on_dmg_tkn_signal.emit()
	pass
			
@abstract func on_dmg_tkn() -> void
