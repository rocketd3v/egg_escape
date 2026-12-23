extends Panel
@onready var healthlabel: Label = $health_label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	healthlabel.text = "%s" % global.health
