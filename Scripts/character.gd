extends Node3D

@onready var animation_player: AnimationPlayer = $AnimationPlayer

var number : int = 0;
var currentCount : float = 0;
var animState : int = 0;


func _ready():
	print("Available animations:")
	print(animation_player.get_animation_list())
	Engine.max_fps = 0
	DisplayServer.window_set_vsync_mode(
	DisplayServer.VSYNC_DISABLED
)
	var idle = animation_player.get_animation("idle");
	
	idle.loop_mode = Animation.LOOP_LINEAR;
	animation_player.play("idle");
	
	
func _process(delta: float):
	
	
	currentCount += delta;
	number += 1;
	
	if currentCount >= 1:
		print(number);
		animState = (animState + 1) % 4;
		number = 0;
		
		currentCount = 0;
		
		match animState:
			0:
				animation_player.play("idle");
			1:
				animation_player.play("run");
			2: animation_player.play("walk");
			3: animation_player.play("dance");
			
			
	
	
