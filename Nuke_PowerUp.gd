class_name NukePU extends APowerUp
func init() -> void:
	# Initialize nuke power-up state, radius, timer, etc.
	pass
func activate()-> void:
	for child in GameManager.me.get_children():
		if!(child is Ship): continue
		GameManager.HP += 2
	pass
