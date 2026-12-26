extends Node2D

signal hit_pipe
signal scored

@export var speed: float = 250.0

func _process(delta: float) -> void:
	#move entire pipe pair left every frame
	position.x -= speed * delta
	
	#delete from RAM once completely off the left side of the screen
	if position.x < -100.0:
		queue_free()
		
func _on_top_pipe_body_entered(_body: Node2D) -> void:
	hit_pipe.emit()
		
func _on_bottom_pipe_body_entered(_body: Node2D) -> void:
	hit_pipe.emit()

func _on_score_zone_body_entered(_body: Node2D) -> void:
	scored.emit()
