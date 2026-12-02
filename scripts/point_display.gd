extends Label


func _ready() -> void:
	pass

var printed_score = str(0)
# probably inneficient but technically O(n), maybe try to not redo the zeros every time
func _process(_delta: float) -> void:
	printed_score = str(Global.score)
	while printed_score.length() < 6:
		printed_score = "0" + printed_score
		
	set_text(printed_score)
