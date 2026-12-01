extends Label


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

var printed_score = str(0)
# probably inneficient but technically O(n), maybe try to not redo the zeros every time
func _process(delta: float) -> void:
	printed_score = str(Global.score)
	while printed_score.length() < 6:
		printed_score = "0" + printed_score
		
	set_text(printed_score)
	pass
