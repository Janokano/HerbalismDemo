extends GridContainer

var contents: Array
@export var slot_blueprint: PackedScene


func _ready() -> void:
	for i in range(27):
		var new_slot = slot_blueprint.instantiate()
		add_child(new_slot)
