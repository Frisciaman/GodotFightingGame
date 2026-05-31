extends Camera2D

var overlapping_bodies: Array[SGCharacterBody2D]

func _ready() -> void:
	Signals.connect("player_enter", _enter_player)
	Signals.connect("player_exit", _exit_player)

func _physics_process(_delta: float) -> void:
	if !overlapping_bodies.is_empty():
		_move_camera()	
		
func _move_camera() -> void:
	var camera_velocity_x: int
	for player: Fighter in overlapping_bodies:
		camera_velocity_x = clamp(camera_velocity_x + player.velocity.x, -player.speed_x, player.speed_x)
		
		if overlapping_bodies.size() < 2 || (overlapping_bodies.size() > 1 && sign(player.velocity.x)/player.fixed_scale_x == 1):
			if !player.is_on_wall():
				global_position.x = clamp(global_position.x + (camera_velocity_x/Globals.multiplyer)/2, 310, 330)
				
			#Globals.StageCamera.global_position.x = clamp(Globals.StageCamera.global_position.x + (camera_velocity_x/Globals.multiplyer)/5, -27, 27)
#region Enter/Exit Functions		
func _enter_player(player: SGCharacterBody2D) -> void:
	overlapping_bodies.append(player)
	
func _exit_player(player: SGCharacterBody2D) -> void:
	_move_camera()
	overlapping_bodies.erase(player)
#endregion
