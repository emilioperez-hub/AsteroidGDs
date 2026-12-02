class_name NukePU extends APowerUp
func _init()->void:
	pass
func _start()->void:
	pass
func _process(delta: float) -> void:
	
	pass
func activate()-> void:
	for child in GameManager.me.get_children():
		if!(child is Ship): continue
		GameManager.get_children(NormalAsteroid) 
		queue_free()
	pass
