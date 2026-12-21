class_name Slot
extends Button

var amount: int
var max_stack: int = 64
var item: ItemData:
	set(new_item):
		item = new_item
		if item == null:
			max_stack = 0
			itemTexture.texture = null
		else:
			max_stack = new_item.max_stack
			itemTexture.texture = new_item.texture
var clicking: bool = false
@export var index: int
@export var slotTexture: Texture2D
@export var itemTexture: TextureRect

func _ready() -> void:
	button_down.connect(_on_button_down)

func update_data(new_item, new_amount):
	item = new_item
	amount = new_amount


func _on_button_down() -> void:
	if not global.dragged_item:
		if not item:
			return
		global.dragged_item = item
		global.slot_manager.start_drag(item)
		item = null
	elif global.dragged_item:
		item = global.dragged_item
		global.dragged_item = null
		global.slot_manager.end_drag()
