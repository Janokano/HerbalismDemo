extends Control

var slot_list: Array[Slot]
var drag_preview: TextureRect
@export var inventory: GridContainer
@export var workstation: Control
@export var boat: ItemData

func _ready() -> void:
	global.slot_manager = self
	for i in inventory.get_children():
		if i is Slot:
			slot_list.append(i)
			i.index = slot_list.find(i)
	
	for l in workstation.get_children():
		if l is Slot:
			slot_list.append(l)
			l.index = slot_list.find(l)
	
	var new_boat = boat.duplicate()
	slot_list[2].update_data(new_boat, 1)

func start_drag(drag_item: ItemData):
	drag_preview = TextureRect.new()
	add_child(drag_preview)
	drag_preview.texture = drag_item.texture
	drag_preview.scale = Vector2(0.5, 0.5)
	drag_preview.mouse_filter = Control.MOUSE_FILTER_IGNORE
	drag_preview.position = get_global_mouse_position()
	print("drag started")

func end_drag():
	drag_preview.queue_free()
	drag_preview = null
	print("drag ended")

func _process(delta: float) -> void:
	if drag_preview:
		drag_preview.position = get_global_mouse_position()
