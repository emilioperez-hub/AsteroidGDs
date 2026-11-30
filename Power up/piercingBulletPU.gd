class_name PiercingBulletPU extends APowerUp

@export var p_bullet_scene : PackedScene

func init()->void:
	pass

func activate()-> void:
	for child in GameManager.me.get_children():
		if!(child is Ship): continue
		(child as Ship).bullet = p_bullet_scene		
	pass
