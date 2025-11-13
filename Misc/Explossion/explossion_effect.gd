extends GPUParticles2D

func play():
	restart()
	emitting = true

func _on_finished() -> void:
	queue_free()
