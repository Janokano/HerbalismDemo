extends Node

var inv_items: Array[ItemData]
@export var boat_data: ItemData

signal inventory_changed(index, new_data)

func _ready() -> void:
	global.inventory = self
	for i in range(27):
		inv_items.append(null)
	set_inv_item(2, boat_data)
	set_inv_item(4, boat_data)

func set_inv_item(index, new_data):
	inv_items[index] = new_data
	inventory_changed.emit(index, new_data)

func swap_inv_items(index1, index2):
	var item1 := inv_items[index1]
	var item2 := inv_items[index2]
	set_inv_item(index1, item2)
	set_inv_item(index2, item1)
