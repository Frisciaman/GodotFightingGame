extends SGArea2D

var overlapping_bodies: Array[SGCharacterBody2D]

func _physics_process(_delta: float) -> void:
	_compare_overlap()
			
func _compare_overlap() -> void:
	if overlapping_bodies != get_overlapping_bodies():
		if !get_overlapping_bodies().is_empty():
			for player: SGCharacterBody2D in get_overlapping_bodies():
				if !overlapping_bodies.has(player):
					overlapping_bodies.append(player)
					Signals.player_enter.emit(player)
			for player: SGCharacterBody2D in overlapping_bodies:
					if !get_overlapping_bodies().has(player):
						overlapping_bodies.clear()
						overlapping_bodies.assign(get_overlapping_bodies())
						Signals.player_exit.emit(player)
		else:
			for player: SGCharacterBody2D in overlapping_bodies:
				Signals.player_exit.emit(player)
			overlapping_bodies.clear()
