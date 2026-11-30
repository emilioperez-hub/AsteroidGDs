class_name PiercingBullet extends ABullet
@export var piercing : int = 3
var timer = 0.0

func _process(delta: float) -> void:
	timer -= delta
	if timer <= 0 && !get_collision_mask_value(3):
		set_collision_mask_value(3,true)
	pass

func on_asteroid_collision(asteroid : A_Asteroid):
	piercing -= 1
	if piercing == 0: queue_free()
	set_collision_mask_value(3,false)
	timer = 0.2
	pass
