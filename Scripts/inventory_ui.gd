extends GridContainer

@export var inventory_node: Node
var slot_grid: Array[Slot]

func _ready() -> void:
	inventory_node.connect("inventory_changed", _update_inventory_item)
	for i in get_children():
		if i is Slot:
			slot_grid.append(i)
			i.index = slot_grid.find(i)
	
func _update_inventory_item(index, new_item: ItemData):
	if new_item == null:
		slot_grid[index].update_data(null, 1, 1)
		return
	var new_texture = new_item.item_texture
	var new_amount = new_item.amount
	var new_stack = new_item.max_stack
	slot_grid[index].update_data(new_texture, new_amount, new_stack )
