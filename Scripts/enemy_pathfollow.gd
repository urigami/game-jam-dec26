extends PathFollow2D

var direction = 1

func _process(delta):
	progress_ratio +=  .005 * direction
	
	if progress_ratio == 0:
		var direction = 1
	
	
	if progress_ratio == 1:
		var direction = -1
		

	
