extends Node

@export var pipe_scene: PackedScene
var score: int = 0

func _ready() -> void:
	$Melanie.position = $StartPosition.position

func _on_pipe_timer_timeout() -> void:
	#create a fresh copy of PipePair
	var pipe = pipe_scene.instantiate()
	#spawn JUST off the right edge of the 720px screen, at a random safe height
	pipe.position.x = 800.0
	pipe.position.y = randf_range(280.0, 1000.0)
	
	#subscribe to this pipe's custom signals
	pipe.hit_pipe.connect(_on_pipe_hit)
	pipe.scored.connect(_on_pipe_scored)
	
	#add pipe to the active game world
	add_child(pipe)
	
	#randomize timer slightly so that players don't memorize a fixed rhythm
	$PipeTimer.wait_time = randf_range(1.5, 2.3)
	
func _on_pipe_scored() -> void:
	score += 1
	print("Score: ", score)
	
func _on_pipe_hit() -> void:
	print("Game Over! Final Score: ", score)
	get_tree().call_deferred("reload_current_scene")
